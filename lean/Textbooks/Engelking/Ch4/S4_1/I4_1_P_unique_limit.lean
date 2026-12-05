import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.unique-limit. In a metric space, a sequence has at most one limit:
if the sequence converges to `p` and to `q`, then `p = q`. -/
theorem isMetric_sequence_limit_unique {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {s : ℕ → X} {p q : X} (hp : ConvergesTo ρ s p) (hq : ConvergesTo ρ s q) :
    p = q := by
  -- Both `ρ(p, s i)` and `ρ(q, s i)` tend to `0`, so by (M3) the distance `ρ(p, q)` is
  -- bounded above by a quantity tending to `0`; by (M1) it then vanishes, forcing `p = q`.
  have hpq : ρ p q ≤ 0 := by
    have hsum : Filter.Tendsto (fun i => ρ p (s i) + ρ q (s i)) Filter.atTop (𝓝 0) := by
      unfold ConvergesTo at hp hq
      have h := Filter.Tendsto.add hp hq
      rwa [add_zero] at h
    refine ge_of_tendsto hsum (Filter.Eventually.of_forall fun i => ?_)
    have h := hρ.1.2.2.2 p (s i) q
    rw [hρ.1.2.2.1 (s i) q] at h
    exact h
  have hnn : 0 ≤ ρ p q := hρ.1.2.1 p q
  exact hρ.2 p q (le_antisymm hpq hnn)

end Engelking
