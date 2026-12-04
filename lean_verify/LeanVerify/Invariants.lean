import LeanVerify.Transitions
namespace LeanVerify
def siegeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= siegeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
