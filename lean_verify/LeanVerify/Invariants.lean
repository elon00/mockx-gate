import LeanVerify.Transitions
namespace LeanVerify
def mockx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mockx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
