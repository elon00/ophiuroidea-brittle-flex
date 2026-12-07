import LeanVerify.Transitions
namespace LeanVerify
def ophiuroidea_brittle_flexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ophiuroidea_brittle_flexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
