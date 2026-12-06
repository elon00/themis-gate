import LeanVerify.Transitions
namespace LeanVerify
def themis_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= themis_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
