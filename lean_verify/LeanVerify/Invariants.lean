import LeanVerify.Transitions
namespace LeanVerify
def demis_hassabis_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= demis_hassabis_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
