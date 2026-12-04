import LeanVerify.Transitions
namespace LeanVerify
def prunexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prunexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
