import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.17. For a regular space `Y`, the closure of an evenly continuous family `F` of
maps `X → Y` (with `F ⊂ Y^X`), taken in the product topology on `X → Y`, is again evenly continuous. -/
theorem isEvenlyContinuous_closure_of_regular (X Y : Type u) [TopologicalSpace X]
    [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set (X → Y))
    (hFc : ∀ f ∈ F, Continuous f) (hF : IsEvenlyContinuous F) :
    IsEvenlyContinuous (closure F) := by
  -- `hFc` is redundant: continuity of the members follows from `hF`.
  have _hFc' : ∀ f ∈ F, Continuous f := hFc
  have : RegularSpace Y := (isRegularSpace_iff.1 hY).2
  intro x0 y0 V hV
  -- a closed neighbourhood `t` of `y0` inside `V`
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hV.1.mem_nhds hV.2)
  have ht' : IsNbhd y0 (interior t) := ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 ht⟩
  -- evenly continuity of `F` at `(x0, y0, interior t)`
  obtain ⟨U, W, hU, hW, hcond⟩ := hF x0 y0 (interior t) ht'
  -- the set `S`, closed in the product topology, contains `F`
  have hS : IsClosed ({g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t) := by
    refine IsClosed.union ?_ ?_
    · have hc : IsClosed ((fun g : X → Y => g x0) ⁻¹' Wᶜ) :=
        hW.1.isClosed_compl.preimage (continuous_apply x0)
      exact hc
    · exact isClosed_biInter fun u _ => htc.preimage (continuous_apply u)
  have hFS : F ⊆ {g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t := by
    intro f hf
    by_cases h : f x0 ∈ W
    · right
      simp only [mem_iInter, mem_preimage]
      intro u hu
      exact interior_subset (hcond f hf h u hu)
    · left
      exact h
  refine ⟨U, W, hU, hW, fun f hf hfx u hu => ?_⟩
  rcases closure_minimal hFS hS hf with h | h
  · exact absurd hfx h
  · have hu' : f u ∈ t := mem_iInter₂.1 h u hu
    exact htV hu'

/-- Engelking 3.4.17 (consequence). Under the same hypotheses, the closure of an evenly continuous
family of maps `X → Y` consists of continuous maps, so it lies in `Y^X`. -/
theorem closure_subset_continuous_of_regular (X Y : Type u) [TopologicalSpace X]
    [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set (X → Y))
    (hFc : ∀ f ∈ F, Continuous f) (hF : IsEvenlyContinuous F) :
    closure F ⊆ {f : X → Y | Continuous f} := by
  intro f hf
  exact (isEvenlyContinuous_closure_of_regular X Y hY F hFc hF).continuous hf

end Engelking
