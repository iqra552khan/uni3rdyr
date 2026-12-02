from dataclasses import dataclass
from decimal import Decimal

# @dataclass generates standard methods such as initialisation
# frozen=True prevents reassignment of the fields after creation
@dataclass(frozen=True)
class WithdrawCashRequest:
    card_id: str
    amount: Decimal

class WithdrawCashUseCase:
    # one fully dressed use case = one application service
    
    def __init__(self, session, bank, dispenser):
        self.session, self.bank, self.dispenser = session, bank, dispenser

        def execute(self, req: WithdrawCashRequest) -> "WithdrawCashResponse":
            if not self.session.logged_in():  #PRECONDITION
                return(WithdrawCashResponse(ok=False, reason="Not logged in"))
            if req.amount % 20 != 0:  #Extension, the machine only gives multiples of 20s
                return WithdrawCashResponse(ok=False, reason="multiples of 20 only")
            if req.amount > Decimal(500): #Extension, each person can only withdraw 500 in a day
                return WithdrawCashResponse(ok=False, reason="Daily limit is $500")
            balance = self.bank.authorise(req.card_id, req.amount)
            if balance is None:
                return WithdrawCashResponse(ok=False, reason="Bank declined")
            self.dispenser.dispense(req.amount)
            return WithdrawCashResponse(ok=True, dispensed=req.amount, new_balance-req.amount)
        



#test case - extensions become tests
def test_extension_2a_not_multiple_of_20(uc):
    request = WithdrawCashRequest(
        "card-1",
        Decimal("50")
    )

    result = uc.execute(request)

    assert not result.ok
    assert "Multiples" in result.reason