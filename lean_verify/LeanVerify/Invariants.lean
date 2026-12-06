import LeanVerify.Transitions
namespace LeanVerify
def melanocetus_black_anglerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= melanocetus_black_anglerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
