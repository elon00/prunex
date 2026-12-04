import LeanVerify.Invariants
namespace LeanVerify
theorem prunex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prunexMint st amt val = none := by
  simp [prunexMint, hLock]

theorem prunex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prunexUnitCostWei) : prunexMint st amt val = none := by
  unfold prunexMint
  simp [Nat.not_le_of_lt hUnder]

theorem prunex_zero_owner_rejected (st : ContractState) :
    prunexAcceptOwner st 0 = none := by
  simp [prunexAcceptOwner]
end LeanVerify
