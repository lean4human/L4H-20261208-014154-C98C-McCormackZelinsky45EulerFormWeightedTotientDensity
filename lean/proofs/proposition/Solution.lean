-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.Abundancy.WeightedTotientEulerDensity

open D5.S3.Arith.Abundancy

theorem wishpool_solution : wishpool_target_prop := by
  have numerator :
      McCormackZelinskyQ45.eulerD1Count = WeightedTotientEulerDensity.eulerD1Count := by
    funext X
    unfold McCormackZelinskyQ45.eulerD1Count WeightedTotientEulerDensity.eulerD1Count
    congr 1
    ext n
    simp only [Finset.mem_filter]
    rfl
  have denominator :
      McCormackZelinskyQ45.eulerCount = StrongPseudoperfectEulerDensity.eulerCount := by
    funext X
    unfold McCormackZelinskyQ45.eulerCount StrongPseudoperfectEulerDensity.eulerCount
    congr 1
  unfold wishpool_target_prop
  rw [numerator, denominator]
  exact WeightedTotientEulerDensity.result
