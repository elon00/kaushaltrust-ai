import LeanVerify.Transitions
namespace LeanVerify
def kaushaltrust_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= kaushaltrust_aiQuotaCap
end LeanVerify
