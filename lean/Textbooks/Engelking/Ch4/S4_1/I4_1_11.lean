import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_1
import Engelking.Ch4.S4_1.I4_1_10
open Set Topology
namespace Engelking

universe u

/-- Helper: a point is in the closure of `A` iff every `ρ`-ball of positive radius about it meets
`A`. The ball `{y | ρ x y < r}` is open in the metric topology by the triangle inequality. -/
private theorem mem_closure_iff_forall_ball_lt {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (A : Set X) (x : X) :
    x ∈ @closure X (metricTopology ρ) A ↔ ∀ r : ℝ, 0 < r → ∃ a ∈ A, ρ x a < r := by
  constructor
  · intro hx r hr
    have hO : @IsOpen X (metricTopology ρ) {y | ρ x y < r} := by
      intro y hy
      refine ⟨r - ρ x y, by linarith [show ρ x y < r from hy], fun z hz => ?_⟩
      show ρ x z < r
      have htri := hρ.1.2.2.2 x y z
      linarith [show ρ y z < r - ρ x y from hz]
    have hxO : x ∈ {y | ρ x y < r} := by
      show ρ x x < r
      rw [hρ.1.1 x]
      exact hr
    obtain ⟨a, haO, haA⟩ := (@mem_closure_iff X (metricTopology ρ) x A).1 hx _ hO hxO
    exact ⟨a, haA, haO⟩
  · intro h
    rw [@mem_closure_iff X (metricTopology ρ) x A]
    intro o hoO hxo
    obtain ⟨r, hr, hball⟩ := hoO x hxo
    obtain ⟨a, haA, hlt⟩ := h r hr
    exact ⟨a, hball a hlt, haA⟩

/-- Engelking 4.1.11. In a metric space `(X, ρ)`, the closure of a set `A` (in the topology
induced by `ρ`) is exactly the set of points whose distance from `A` is zero. -/
theorem closure_metricTopology_eq_setOf_distPtSet_eq_zero {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (A : Set X) :
    @closure X (metricTopology ρ) A = {x : X | distPtSet ρ x A = 0} := by
  ext x
  show x ∈ @closure X (metricTopology ρ) A ↔ distPtSet ρ x A = 0
  rw [mem_closure_iff_forall_ball_lt ρ hρ A x]
  by_cases hA : A.Nonempty
  · simp only [distPtSet, hA, ↓reduceIte]
    have hbdd : BddBelow (ρ x '' A) := ⟨0, by rintro _ ⟨y, _, rfl⟩; exact hρ.1.2.1 x y⟩
    have hne : (ρ x '' A).Nonempty := hA.image _
    constructor
    · intro h
      have hle : sInf (ρ x '' A) ≤ 0 := by
        by_contra hc
        push Not at hc
        obtain ⟨a, ha, hlt⟩ := h _ hc
        exact (not_le.2 hlt) (csInf_le hbdd ⟨a, ha, rfl⟩)
      exact le_antisymm hle (le_csInf hne fun y hy => by
        obtain ⟨a, _, rfl⟩ := hy
        exact hρ.1.2.1 x a)
    · intro h r hr
      have hlt : sInf (ρ x '' A) < r := by rw [h]; exact hr
      obtain ⟨y, ⟨a, ha, rfl⟩, hy⟩ := exists_lt_of_csInf_lt hne hlt
      exact ⟨a, ha, hy⟩
  · simp only [distPtSet, hA, ↓reduceIte]
    constructor
    · intro h
      obtain ⟨a, ha, _⟩ := h 1 one_pos
      exact absurd ⟨a, ha⟩ hA
    · intro h
      norm_num at h

end Engelking
