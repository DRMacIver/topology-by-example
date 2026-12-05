import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.4. A connected Tychonoff space with at least two points has cardinality at least
the continuum `𝔠`. -/
theorem continuum_le_mk_of_preconnected_tychonoff {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hc : PreconnectedSpace X) (h2 : ∃ x₁ x₂ : X, x₁ ≠ x₂) :
    Cardinal.continuum ≤ Cardinal.mk X := by
  obtain ⟨x₁, x₂, hne⟩ := h2
  have : T1Space X := hT.1
  -- a Tychonoff function separating the two points
  obtain ⟨f, hf, hf0, hf1⟩ := hT.2 x₁ {x₂} isClosed_singleton (by simpa using hne)
  have h1 : f x₂ = 1 := hf1 x₂ (mem_singleton x₂)
  -- the composite with the inclusion into `ℝ` is continuous and its range is connected
  set g : X → ℝ := fun x => ((f x : unitInterval) : ℝ) with hg_def
  have hg : Continuous g := continuous_subtype_val.comp hf
  have hrange : IsPreconnected (Set.range g) := isPreconnected_range hg
  have h0mem : (0 : ℝ) ∈ Set.range g := ⟨x₁, by simp [hg_def, hf0]⟩
  have h1mem : (1 : ℝ) ∈ Set.range g := ⟨x₂, by simp [hg_def, h1]⟩
  have hIcc : Icc (0 : ℝ) 1 ⊆ Set.range g := hrange.Icc_subset h0mem h1mem
  -- hence `f` is surjective onto the unit interval
  have hsurj : Function.Surjective (fun x => f x) := by
    intro u
    obtain ⟨y, hy⟩ := hIcc u.2
    refine ⟨y, Subtype.ext ?_⟩
    exact hy
  have hle := Cardinal.lift_mk_le_lift_mk_of_surjective hsurj
  have key : Cardinal.continuum.{u} = Cardinal.lift.{u} (Cardinal.mk unitInterval) := by
    rw [Cardinal.mk_unitInterval, Cardinal.lift_continuum]
  rw [key]
  exact hle.trans (le_of_eq (Cardinal.lift_id' _))

end Engelking
