import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.13. If an open cover of a space has a refinement that is a closed locally finite cover,
then the open cover also has an open barycentric refinement. -/
theorem exists_isOpenCover_isBarycentricRefinement_of_isClosedCover_locallyFinite_refinement
    {X : Type u} [TopologicalSpace X] {S T : Type u} {U : S → Set X} {F : T → Set X}
    (hU : IsOpenCover U) (hF : IsClosedCover F) (hFlf : LocallyFiniteFamily F)
    (hFref : IsRefinement F U) :
    ∃ (R : Type u) (V : R → Set X), IsOpenCover V ∧ IsBarycentricRefinement V U := by
  -- For each `t`, pick an `s t` with `F t ⊆ U (s t)`.
  have hFref' : ∀ t, ∃ s, F t ⊆ U s := hFref
  choose s hs using hFref'
  have hlf : LocallyFinite F := locallyFiniteFamily_iff.1 hFlf
  -- `V x` is the intersection of the `U (s t)` over the `F t` containing `x`, with the
  -- complement of the (closed, by local finiteness) union of the `F t` not containing `x`.
  refine ⟨X, fun x => (⋂ t ∈ {t | x ∈ F t}, U (s t)) ∩ (⋃ t : {t // x ∉ F t}, F t.1)ᶜ, ⟨?_, ?_⟩, ?_⟩
  · refine eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, ?_, ?_⟩
    · exact mem_iInter₂.2 fun t ht => hs t ht
    · intro hmem
      obtain ⟨t, ht⟩ := mem_iUnion.1 hmem
      exact t.2 ht
  · intro x
    refine IsOpen.inter ((hlf.point_finite x).isOpen_biInter fun t _ => hU.2 (s t)) ?_
    have hc : IsClosed (⋃ t : {t // x ∉ F t}, F t.1) :=
      (hlf.comp_injective Subtype.val_injective).isClosed_iUnion fun i => hF.2 i.1
    exact hc.isOpen_compl
  · intro x0
    have h0 : x0 ∈ ⋃ t, F t := by
      rw [hF.1]
      exact mem_univ x0
    obtain ⟨t0, ht0⟩ := mem_iUnion.1 h0
    refine ⟨s t0, fun y hy => ?_⟩
    obtain ⟨x, hx0, hyx⟩ := mem_starOfPoint_iff.1 hy
    -- If `x0 ∈ V x`, then `x ∈ F t0`, since otherwise `x0 ∈ F t0` would lie in the removed union.
    have hxt : x ∈ F t0 := by
      by_contra hn
      exact hx0.2 (mem_iUnion.2 ⟨⟨t0, hn⟩, ht0⟩)
    exact mem_iInter₂.1 hyx.1 t0 hxt

end Engelking
