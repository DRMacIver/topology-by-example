/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Resolved.MoorePlaneAtAlephTwo
import TopologyByExample.Theorems.SparseTwin059

/-!
# Star refinements of covers in separable normal Moore spaces

The stars of a countable dense set suffice for the countable paracompactness
argument. A model with a separable nonmetrizable normal Moore space therefore
gives the negative consistency direction of TBE-OP-4076.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.StarRefinement

open SuslinLine SetTheory

private theorem perfect {X : Type} [TopologicalSpace X] [NormalSpace X]
    (h : IsMooreSpace X) : PerfectlyNormalSpace X where
  closed_gdelta := by
    obtain ⟨-, -, G, hG, hs⟩ := h
    intro F hf
    let V (n : ℕ) := ⋃₀ {U ∈ G n | (F ∩ U).Nonempty}
    have ho (n : ℕ) : IsOpen (V n) := isOpen_sUnion fun _ hu ↦ (hG n).1 _ hu.1
    have he : F = ⋂ n, V n := by
      ext x
      rw [mem_iInter]
      constructor
      · intro hx n
        obtain ⟨U, hu, hxU⟩ := mem_sUnion.mp ((hG n).2.symm ▸ mem_univ x : x ∈ ⋃₀ G n)
        exact mem_sUnion.mpr ⟨U, ⟨hu, x, hx, hxU⟩, hxU⟩
      · intro hx
        by_contra hn
        obtain ⟨n, hsub⟩ := hs x _ hf.isOpen_compl hn
        obtain ⟨U, ⟨hu, y, hy, hyU⟩, hxU⟩ := mem_sUnion.mp (hx n)
        exact hsub (mem_sUnion.mpr ⟨U, ⟨hu, hxU⟩, hyU⟩) hy
    rw [he]
    exact IsGδ.iInter fun n ↦ (ho n).isGδ

/-- The universal metrizability statement fails in Model 7a. -/
public theorem op4076 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = ℵ₁) ∧ continuum.{0} = aleph 2) :
    ¬ Opit1SetTheoretic.ReedSrParacompactMooreMetrizable := by
  obtain ⟨-, X, t, hs, hm, hn, he⟩ := MoorePlaneAtAlephTwo.counterexample h
  have : PerfectlyNormalSpace X := perfect hm
  intro H
  apply he
  apply H X hm
  intro 𝒰 ho hu
  obtain ⟨D, hd, hD⟩ := hs.exists_countable_dense
  let S (x : X) := starPoint x 𝒰
  have hso : ∀ U ∈ S '' D, IsOpen U := by
    rintro _ ⟨x, -, rfl⟩
    exact isOpen_sUnion fun _ hv ↦ ho _ hv.1
  have hsc : ⋃₀ (S '' D) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
    obtain ⟨y, hy, hd'⟩ := hD.inter_open_nonempty U (ho U hU) ⟨x, hx⟩
    exact mem_sUnion.mpr ⟨S y, mem_image_of_mem S hd', mem_sUnion.mpr ⟨U, ⟨hU, hy⟩, hx⟩⟩
  obtain ⟨V, hv, hV, hl, hr⟩ := CountablyParacompactSpace.locallyFinite_refinement
    _ (hd.image S) hso hsc
  refine ⟨V, Subtype.val, hl, fun i ↦ ⟨hv _ i.property, ?_⟩, ?_⟩
  · obtain ⟨_, ⟨y, -, rfl⟩, hiy⟩ := hr _ i.property
    exact ⟨y, hiy⟩
  · rw [iUnion_subtype]
    rw [sUnion_eq_biUnion] at hV
    exact hV

end TopologyByExample.OpenProblems.Resolved.StarRefinement
