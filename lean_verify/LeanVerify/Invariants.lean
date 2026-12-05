import LeanVerify.Transitions
namespace LeanVerify
def cloakx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cloakx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
