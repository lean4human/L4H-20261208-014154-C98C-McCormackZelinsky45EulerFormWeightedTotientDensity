import Mathlib

/-!
Definitions adapted from trureturing (Apache-2.0), revision
5946c2135a8058501e3e5253290a7f766ae1443c.
-/

open Finset Filter
open scoped BigOperators Topology

/-- A positive integer is pseudoperfect if a subset of its proper divisors sums to it.
The counting interval in the target restricts this predicate to positive integers. -/
def McCormackZelinskyQ45.Pseudoperfect (n : ℕ) : Prop :=
  ∃ S₀ : Finset ℕ, S₀ ⊆ n.properDivisors ∧ ∑ d ∈ S₀, d = n

/-- The weighted logarithmic totient mean, equation (12). -/
noncomputable def McCormackZelinskyQ45.weightA (S : Finset ℕ) (n : ℕ) : ℝ :=
  ∑ d ∈ S, ((d : ℝ) / (2 * n)) * Real.log (Nat.totient d)

/-- The logarithm of the complementary totient sum, equation (14). -/
noncomputable def McCormackZelinskyQ45.weightC (S : Finset ℕ) (n : ℕ) : ℝ :=
  Real.log (∑ d ∈ S, (Nat.totient (n / d) : ℝ) / (2 * d))

open McCormackZelinskyQ45 in
def McCormackZelinskyQ45.D1 (n : ℕ) : Prop :=
  Pseudoperfect n ∧ ∃ S₁ : Finset ℕ, S₁ ⊆ n.divisors ∧
    ∑ d ∈ S₁, d = 2 * n ∧ weightA S₁ n ≤ weightC S₁ n

/-- Euler forms as defined in the source. The positive square factor may be even or odd. -/
def McCormackZelinskyQ45.EulerForm (n : ℕ) : Prop :=
  ∃ q s m : ℕ, q.Prime ∧ q % 4 = 1 ∧ s % 4 = 1 ∧ 0 < m ∧
    Nat.Coprime q m ∧ n = q ^ s * m ^ 2

open McCormackZelinskyQ45 in
noncomputable def McCormackZelinskyQ45.eulerCount (X : ℕ) : ℕ :=
  (@Finset.filter ℕ EulerForm (fun n => Classical.propDecidable (EulerForm n)) (Icc 1 X)).card

open McCormackZelinskyQ45 in
noncomputable def McCormackZelinskyQ45.eulerD1Count (X : ℕ) : ℕ :=
  (@Finset.filter ℕ (fun n => EulerForm n ∧ D1 n)
    (fun n => Classical.propDecidable (EulerForm n ∧ D1 n)) (Icc 1 X)).card

open McCormackZelinskyQ45 in
/-- Question 45, the strong-property direction of the classification. -/
def wishpool_target_prop : Prop :=
  Tendsto (fun X : ℕ => (eulerD1Count X : ℝ) / eulerCount X) atTop (𝓝 0)
