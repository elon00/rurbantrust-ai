import LeanVerify.Transitions
namespace LeanVerify
def rurbantrust_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= rurbantrust_aiQuotaCap
end LeanVerify
