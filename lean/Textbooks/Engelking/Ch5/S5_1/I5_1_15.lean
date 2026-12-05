import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.15. If a cover `A` of a set `X` is a barycentric refinement of a cover `B` of `X`, and `B`
is a barycentric refinement of a cover `C` of `X`, then `A` is a star refinement of `C`. The covers are
indexed families (decision D1). The hypothesis `[Nonempty X]` is added (decision D7): for empty `X` the
conclusion fails when the index set of `A` is nonempty and the index set of `C` is empty, and the book's
proof tacitly assumes a point of `X` (it picks a point of `A_{s₀}`). -/
theorem isStarRefinement_of_barycentric_barycentric
    {X : Type u} {S T Z : Type u} {A : S → Set X} {B : T → Set X} {C : Z → Set X} [Nonempty X]
    (hA : IsCover A) (hB : IsCover B) (hC : IsCover C)
    (hAB : IsBarycentricRefinement A B) (hBC : IsBarycentricRefinement B C) :
    IsStarRefinement A C := by
  -- The covers `A` and `B` being covers is not needed for this argument.
  have _hA' : IsCover A := hA
  have _hB' : IsCover B := hB
  unfold IsStarRefinement
  intro s0
  by_cases h : (A s0).Nonempty
  · -- Fix a point `x0` of `A s0`; the cover `B` refined by the star of `x0` gives the target member of `C`.
    obtain ⟨x0, hx0⟩ := h
    obtain ⟨z, hz⟩ := hBC x0
    refine ⟨z, fun y hy => ?_⟩
    obtain ⟨s, ⟨x, hxs0, hxs⟩, hys⟩ := mem_starOfSet_iff.1 hy
    obtain ⟨t, ht⟩ := hAB x
    have hyB : y ∈ B t := ht (mem_starOfPoint_iff.2 ⟨s, hxs, hys⟩)
    have hx0B : x0 ∈ B t := ht (mem_starOfPoint_iff.2 ⟨s0, hxs0, hx0⟩)
    exact hz (mem_starOfPoint_iff.2 ⟨t, hx0B, hyB⟩)
  · -- `A s0` is empty, so its star is empty and any member of `C` works; `C` has one since `X` is nonempty.
    obtain ⟨x⟩ := ‹Nonempty X›
    have hxC : x ∈ ⋃ z, C z := by
      rw [show (⋃ z, C z) = univ from hC]
      exact mem_univ x
    obtain ⟨z, -⟩ := mem_iUnion.1 hxC
    refine ⟨z, fun y hy => ?_⟩
    obtain ⟨s, ⟨x', hx's0, -⟩, -⟩ := mem_starOfSet_iff.1 hy
    exact absurd ⟨x', hx's0⟩ h

end Engelking
