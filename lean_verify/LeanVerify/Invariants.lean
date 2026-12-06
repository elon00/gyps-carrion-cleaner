import LeanVerify.Transitions
namespace LeanVerify
def gyps_carrion_cleanerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gyps_carrion_cleanerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
