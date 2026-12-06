import LeanVerify.Transitions
namespace LeanVerify
def surakshaledger_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= surakshaledger_aiQuotaCap
end LeanVerify
