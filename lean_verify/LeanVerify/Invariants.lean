import LeanVerify.Transitions
namespace LeanVerify
def fhex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
