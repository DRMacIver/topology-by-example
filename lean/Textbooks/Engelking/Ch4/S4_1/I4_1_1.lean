import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.1. In a metric space `(X, ρ)`, a point `x` lies in the closure of `A` (with
respect to the topology induced by `ρ`) if and only if some sequence of points of `A`
converges to `x`. -/
theorem mem_closure_metricTopology_iff_exists_seq {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (A : Set X) (x : X) :
    x ∈ @closure X (metricTopology ρ) A ↔
      ∃ s : ℕ → X, (∀ n, s n ∈ A) ∧ ConvergesTo ρ s x := by
  constructor
  · intro hx
    -- Every ball of radius `r > 0` about `x` meets `A`.
    have hball : ∀ r : ℝ, 0 < r → ∃ a ∈ A, ρ x a < r := by
      intro r hr
      -- The open ball `{y | ρ x y < r}` is open in the metric topology: use the triangle
      -- inequality to shrink the radius around each of its points.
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
    have hsel : ∀ n : ℕ, ∃ a ∈ A, ρ x a < 1 / ((n : ℝ) + 1) := fun n =>
      hball _ (by positivity)
    choose s hsA hs using hsel
    refine ⟨s, hsA, ?_⟩
    unfold ConvergesTo
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (fun n => hρ.1.2.1 x (s n)) (fun n => (hs n).le)
  · rintro ⟨s, hsA, hs⟩
    rw [@mem_closure_iff X (metricTopology ρ) x A]
    intro o hoO hxo
    obtain ⟨r, hr, hball⟩ := hoO x hxo
    obtain ⟨n, hn⟩ := (hs.eventually (gt_mem_nhds hr)).exists
    exact ⟨s n, hball (s n) hn, hsA n⟩

end Engelking
