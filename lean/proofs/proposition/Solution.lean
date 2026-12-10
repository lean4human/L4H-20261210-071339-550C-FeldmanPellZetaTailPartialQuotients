-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Arith.ContinuedFractions.FeldmanZetaTail.SourceQuestion

open D5.S1.Recurrence.PellCompanionGcd (Q)
open D5.S3.Arith.ContinuedFractions.FeldmanZetaTail (pellIndex zetaTailSqrt pell_zeta_tail_prefix)

private theorem feldmanCompanionPell_eq_Q : ∀ n : ℕ, feldmanCompanionPell n = Q n
  | 0 => rfl
  | 1 => rfl
  | n + 2 => by
      rw [feldmanCompanionPell, Q, feldmanCompanionPell_eq_Q (n + 1),
        feldmanCompanionPell_eq_Q n]

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk
  simpa only [feldmanPellIndex, feldmanZetaTailSqrt, feldmanCompanionPell_eq_Q,
    pellIndex, zetaTailSqrt] using pell_zeta_tail_prefix k hk
