/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionGDelta
public import TopologyByExample.Spaces.ThinDeletionLargeGDelta

/-!
# The Gδ obstruction at smaller bounds

A countable relatively dense subset of a nowhere dense Cantor
copy is closed but cannot be a countable intersection of opens.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [Uncountable X]
  {κ : Cardinal.{0}}

theorem small_not_gdelta (h : κ < 𝔠) :
    ∃ D : Set X, D ∈ ideal X κ ∧ D.Countable ∧
      ¬IsGδ (toBase (J := ideal X κ) ⁻¹' D) := by
  obtain ⟨f, hf, hi, hn⟩ := cantor_test X
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Cantor
  have he : f '' D ∈ ideal X κ :=
    countable_mem (hn.mono (image_subset_range _ _)) (hc.image _)
  refine ⟨_, he, hc.image f, fun hg ↦ ?_⟩
  obtain ⟨U, hu, hU⟩ := hg.eq_iInter_nat
  choose V E hv hm hs using fun n ↦ represent (hu n)
  let W := ⋂ n, f ⁻¹' V n
  have hw : Dense W := by
    refine hd.mono fun x hx ↦ mem_iInter.mpr fun n ↦ ?_
    have hy : toBase.symm (f x) ∈ U n :=
      mem_iInter.mp (hU.le (show toBase.symm (f x) ∈ toBase ⁻¹' (f '' D) from
        mem_image_of_mem f hx)) n
    rw [hs n] at hy
    exact hy.1
  have hW : IsGδ W := IsGδ.iInter_of_isOpen fun n ↦ (hv n).preimage hf
  have hsub : f '' W ⊆ (f '' D) ∪ ⋃ n, E n := by
    rintro _ ⟨x, hx, rfl⟩
    refine or_iff_not_imp_right.mpr fun hy ↦ ?_
    change toBase.symm (f x) ∈ toBase (J := ideal X κ) ⁻¹' (f '' D)
    rw [hU]
    refine mem_iInter.mpr fun n ↦ ?_
    rw [hs n]
    exact ⟨mem_iInter.mp hx n, fun h ↦ hy (mem_iUnion.mpr ⟨n, h⟩)⟩
  have hsize : #(f '' W) = 𝔠 := (mk_image_eq hi).trans (dense_gdelta hw hW)
  have hκ : ℵ₀ ≤ max ℵ₀ κ := le_max_left _ _
  exact (max_lt aleph0_lt_continuum h).not_ge (hsize.ge.trans
    ((mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans
      (Cardinal.add_le_of_le hκ (mem_ideal.mp he).2 ((mk_iUnion_le E).trans
        (Cardinal.mul_le_of_le hκ (mk_nat.trans_le hκ)
          (ciSup_le' fun n ↦ (mem_ideal.mp (hm n)).2)))))))

theorem no_gdelta (h : κ < 𝔠) : ¬GDeltaSpace (Space X κ) := by
  intro hg
  obtain ⟨_, he, -, hn⟩ := small_not_gdelta (X := X) h
  exact hn (GDeltaSpace.out (isClosed_of_mem he))

theorem gdelta_bound : GDeltaSpace (Space X κ) ↔ 𝔠 ≤ κ := by
  have := GDeltaSpace.of_perfectlyNormal (X := X)
  exact ⟨fun h ↦ le_of_not_gt fun hn ↦ no_gdelta hn h,
    fun h ↦ gdelta_full ((polish_size X).trans_le h)⟩

end TopologyByExample.ThinDeletion
