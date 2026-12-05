import LeanVerify.Transitions
namespace LeanVerify
def hydra_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hydra_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
