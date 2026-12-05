import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- The pointwise supremum over a compact factor is continuous in the remaining variable. -/
private theorem continuous_fiberSup {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace Y] {g : X × Y → ℝ} (hg : Continuous g) :
    Continuous fun x : X => sSup ((fun y : Y => g (x, y)) '' univ) :=
  isCompact_univ.continuous_sSup (f := fun (x : X) (y : Y) => g (x, y)) hg

/-- A continuous real function on `X × Y` is bounded above, provided every continuous real function
on `X` is bounded, and `Y` is compact. -/
private theorem bddAbove_range_of_bounded {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace Y] (hXb : ∀ f : X → ℝ, Continuous f → IsBoundedFunction f)
    {g : X × Y → ℝ} (hg : Continuous g) : BddAbove (range g) := by
  set F : X → ℝ := fun x => sSup ((fun y : Y => g (x, y)) '' univ) with hF
  have hFb : BddAbove (range F) := (isBoundedFunction_iff.1 (hXb F (continuous_fiberSup hg))).1
  obtain ⟨C, hC⟩ := hFb
  refine ⟨C, ?_⟩
  rintro _ ⟨p, rfl⟩
  have hle : g p ≤ F p.1 := le_csSup
    ((isCompact_univ.image (hg.comp (continuous_const.prodMk continuous_id))).bddAbove)
    ⟨p.2, mem_univ _, rfl⟩
  exact hle.trans (hC ⟨p.1, rfl⟩)

/-- Engelking 3.10.27. The Cartesian product of a pseudocompact space and a compact space is
pseudocompact. -/
theorem isPseudocompactSpace_prod_of_isPseudocompactSpace_of_isCompactSpace
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPseudocompactSpace X) (hY : IsCompactSpace Y) :
    IsPseudocompactSpace (X × Y) := by
  unfold IsPseudocompactSpace at hX ⊢
  obtain ⟨hXT, hXb⟩ := hX
  obtain ⟨hT2, hcpt⟩ := hY
  have : T2Space Y := hT2
  have : CompactSpace Y := hcpt
  have hYT : IsTychonoff Y := isTychonoff_iff_t35Space.2 inferInstance
  refine ⟨isTychonoff_iff_t35Space.2 ?_, ?_⟩
  · have := isTychonoff_iff_t35Space.1 hXT
    have := isTychonoff_iff_t35Space.1 hYT
    infer_instance
  · intro g hg
    refine isBoundedFunction_iff.2 ⟨bddAbove_range_of_bounded hXb hg, ?_⟩
    obtain ⟨C, hC⟩ := bddAbove_range_of_bounded hXb hg.neg
    refine ⟨-C, ?_⟩
    rintro _ ⟨p, rfl⟩
    have : -g p ≤ C := hC ⟨p, rfl⟩
    linarith

end Engelking
