/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Theorems.DeltaSetSpacePower
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Countable metacompactness in a nowhere dense refinement

On a Baire almost P-space, if refined open sets have empty intersection,
then so do their original open supersets before deletion. Apply this to
sequences of subsets of a nowhere dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An embedded Cantor set always has a smaller Cantor copy nowhere dense
in the ambient space. -/
theorem ContainsCantorSet.nowhereDense_copy (h : ContainsCantorSet X) :
    ∃ f : (ℕ → Bool) → X, IsEmbedding f ∧ IsNowhereDense (range f) := by
  obtain ⟨g, hg⟩ := h
  let C := ℕ → Bool
  let e : C × C ≃ₜ C := Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Equiv.natSumNatEquivNat)
  let p : C := fun _ ↦ false
  let f : C → C × C := fun a ↦ (a, p)
  have he : IsEmbedding (g ∘ e) := hg.comp e.isEmbedding
  have hd : IsNowhereDense (range f) := by
    have hs : range f = Prod.snd ⁻¹' ({p} : Set C) := by
      ext ⟨a, b⟩
      simp [f, eq_comm]
    rw [hs]
    exact ((isClosed_singleton.preimage continuous_snd).isNowhereDense_iff).mpr
      (interior_eq_empty_iff_dense_compl.mpr ((dense_compl_singleton p).preimage isOpenMap_snd))
  refine ⟨(g ∘ e) ∘ f, he.comp (isEmbedding_prodMkLeft p), ?_⟩
  rw [range_comp]
  exact he.isInducing.isNowhereDense_image hd

namespace NowhereDenseRefinement

variable [BaireSpace X] [CountablyMetacompactSpace (NowhereDenseRefinement X)]

/-- Under countable metacompactness of the refinement the original
nowhere dense subspaces are Δ-spaces. -/
theorem delta_of_nowhereDense (ha : AlmostPSpace X) {f : Y → X}
    (hf : IsEmbedding f) (hn : IsNowhereDense (range f)) : DeltaSetSpace Y := by
  intro S hm he
  let F (n : ℕ) : Set (NowhereDenseRefinement X) := forget ⁻¹' (f '' S n)
  have hc (n : ℕ) : IsClosed (F n) :=
    nodec _ (nowhereDense_iff.mpr (hn.mono (image_subset_range _ _)))
  have hi : (⋂ n, F n) = ∅ := by
    unfold F
    rw [← preimage_iInter, ← (hf.injective.injOn (s := ⋃ n, S n)).image_iInter_eq
      (s := S), he, image_empty, preimage_empty]
  obtain ⟨A, ho, hs, hh⟩ := exists_open_supersets_of_countablyMetacompactSpace F hc
    (fun _ _ h ↦ preimage_mono (image_mono (hm h))) hi
  choose U E hu hd hA using fun n ↦
    isOpen_iff_diff (A := forget.symm ⁻¹' A n) |>.mp (ho n)
  have hU : (⋂ n, U n) = ∅ := by
    refine not_nonempty_iff_eq_empty.mp fun hx ↦ ?_
    have hD : Dense (⋂ n, (closure (E n))ᶜ) :=
      dense_iInter_of_isOpen (fun _ ↦ isClosed_closure.isOpen_compl)
        fun n ↦ interior_eq_empty_iff_dense_compl.mp (hd n)
    obtain ⟨x, hx, hxe⟩ := hD.inter_open_nonempty _ isOpen_interior
      (ha _ (IsGδ.iInter_of_isOpen hu) hx)
    apply not_nonempty_iff_eq_empty.mpr hh
    refine ⟨forget.symm x, mem_iInter.mpr fun n ↦ ?_⟩
    change x ∈ forget.symm ⁻¹' A n
    rw [hA]
    exact ⟨mem_iInter.mp (interior_subset hx) n, fun hn ↦ mem_iInter.mp hxe n (subset_closure hn)⟩
  refine ⟨fun n ↦ f ⁻¹' U n, fun n ↦ ⟨(hu n).preimage hf.continuous, ?_⟩,
    by rw [← preimage_iInter, hU, preimage_empty]⟩
  intro y hy
  have hy' : f y ∈ forget.symm ⁻¹' A n := hs n (mem_image_of_mem f hy)
  rw [hA] at hy'
  exact hy'.1

/-- Countable metacompactness in the refinement precludes Cantor sets
in the original Baire almost P-space. -/
theorem not_containsCantorSet (ha : AlmostPSpace X) : ¬ContainsCantorSet X := by
  intro h
  obtain ⟨_, hf, hn⟩ := h.nowhereDense_copy
  exact DeltaSetSpace.not_cantor (delta_of_nowhereDense ha hf hn)

end NowhereDenseRefinement

end TopologyByExample
