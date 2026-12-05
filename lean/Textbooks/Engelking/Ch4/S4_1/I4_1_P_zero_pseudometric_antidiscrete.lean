import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.zero-pseudometric-antidiscrete. On a set with more than one point, the constant
zero function is a pseudometric. -/
theorem isPseudometric_const_zero (X : Type u) [Nontrivial X] :
    IsPseudometric (fun _ _ : X => (0 : ℝ)) := by
  refine ⟨fun _ => rfl, fun _ _ => le_rfl, fun _ _ => rfl, fun _ _ _ => ?_⟩
  norm_num

/-- Engelking 4.1.P.zero-pseudometric-antidiscrete. On a set with more than one point, the constant
zero pseudometric induces the anti-discrete topology. -/
theorem metricTopology_const_zero_eq_top (X : Type u) [Nontrivial X] :
    metricTopology (fun _ _ : X => (0 : ℝ)) = (⊤ : TopologicalSpace X) := by
  ext U
  rw [TopologicalSpace.isOpen_top_iff, isOpen_metricTopology_iff]
  constructor
  · intro hU
    by_cases hne : U.Nonempty
    · obtain ⟨x, hx⟩ := hne
      right
      apply Set.eq_univ_of_forall
      intro y
      obtain ⟨r, hr, h⟩ := hU x hx
      exact h y hr
    · left
      exact Set.not_nonempty_iff_eq_empty.mp hne
  · rintro (rfl | rfl)
    · intro x hx
      exact absurd hx (Set.notMem_empty x)
    · intro x _
      exact ⟨1, one_pos, fun y _ => trivial⟩

end Engelking
