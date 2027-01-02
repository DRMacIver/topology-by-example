/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreeCcc

/-!
# A first-countable ccc Corson test

The patch gives a nonmetrizable concrete compactum with the
approximate upper bound property, and already has a distinguished
height coordinate. There are no game hypotheses in this test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

open Columns CorsonCcc

variable {H : CoverFamilies}

/-- The compact family in the pointwise topology. -/
def imageK (H : CoverFamilies) : Set (Option OmegaOne → ℝ) :=
  range (vector (P := system H))

theorem unit (H : CoverFamilies) : UnitFamily (imageK H) where
  compact := isCompact_range (embedding H).continuous
  unit := by
    rintro _ ⟨x, rfl⟩ (_ | i)
    · exact ⟨x.val.pos, x.val.bound⟩
    exact ⟨(vector_le x i).1, (vector_le x i).2.trans x.val.bound⟩
  small := by
    rintro _ ⟨x, rfl⟩
    exact support x

theorem first_image (H : CoverFamilies) : FirstCountableTopology (imageK H) := by
  let e : K H ≃ₜ imageK H := (embedding H).toHomeomorph
  refine ⟨fun x ↦ ?_⟩
  rw [e.symm.isInducing.nhds_eq_comap]
  infer_instance

theorem ccc_image (H : CoverFamilies) : TopologicalCcc (imageK H) := by
  let e : K H ≃ₜ imageK H := (embedding H).toHomeomorph
  intro S ho hd
  apply (CoverFamilies.count_hits (patch_ccc H) e e.continuous ho hd).mono
  intro V hv
  obtain ⟨x, hx⟩ := (ho V hv).2
  exact ⟨hv, e.symm x, by simpa⟩

theorem patch_not_separable (H : CoverFamilies) : ¬SeparableSpace (K H) := by
  intro h
  obtain ⟨S, hs, hd⟩ := exists_countable_dense (K H)
  have he := hs.biUnion fun x _ ↦ support x
  let r (a) := some (code (root, a))
  have hr : Function.Injective r := fun _ _ h ↦
    congrArg Prod.snd (code.injective (Option.some.inj h))
  apply not_countable_univ ((he.preimage hr).mono ?_)
  intro a _
  let U := {x : K H | vector x (r a) ≠ 0}
  have ho : IsOpen U := isOpen_ne_fun
    ((continuous_apply (r a)).comp (embedding H).continuous) continuous_const
  have hv : code (root, a) ∈ (full H a).E := (mem_full H a a _).mpr (by simp [root, assign])
  have hu : (⟨full H a⟩ : K H) ∈ U := by
    simp only [U, r, vector, hv, ite_true, mem_ofPred_eq]
    exact one_ne_zero
  obtain ⟨x, hx, hm⟩ := hd.exists_mem_open ho ⟨_, hu⟩
  exact mem_iUnion₂.mpr ⟨x, hx, hm⟩

theorem nonmetric (H : CoverFamilies) : ¬MetrizableSpace (imageK H) := by
  intro h
  let e : K H ≃ₜ imageK H := (embedding H).toHomeomorph
  have : MetrizableSpace (K H) := e.isEmbedding.metrizableSpace
  exact patch_not_separable H inferInstance

theorem patch_nonmetric (H : CoverFamilies) : ¬MetrizableSpace (K H) :=
  fun _ ↦ patch_not_separable H inferInstance

private theorem upper {x d : Space H} (hd : d ≤ x) {ε : ℝ} (he : 0 ≤ ε)
    (hh : x.ht ≤ d.ht + ε) (i : Option OmegaOne) :
    vector (Patch.mk x) i ≤ vector (Patch.mk d) i + ε := by
  cases i with
  | none => exact hh
  | some a =>
    by_cases h : a ∈ x.E
    · simpa [vector, h, hd.2 h] using hh
    rw [show vector (Patch.mk x) (some a) = 0 by simp [vector, h]]
    exact add_nonneg (vector_le _ _).1 he

theorem approx (H : CoverFamilies) : ApproxUpper (imageK H) := by
  intro ε he x hx
  have hx' := hx
  choose z hz using hx'
  let u n := (z n).val
  have hh (n) : (u n).ht ∈ Icc (0 : ℝ) 1 := ⟨(u n).pos, (u n).bound⟩
  obtain ⟨a, ha, b, hb, ht⟩ := isCompact_Icc.isSeqCompact hh
  by_cases hl : a < ε
  · let S := {n | (u n).ht < ε}
    have hi : S.Infinite := infinite_of_forall_exists_gt fun n ↦ by
      obtain ⟨i, h, he⟩ := (((tendsto_order.mp ht).2 _ hl).and (eventually_gt_atTop n)).exists
      exact ⟨b i, h, he.trans_le (hb.id_le _)⟩
    refine ⟨x 0, hx 0, S, hi, fun n hn i ↦ ?_⟩
    have hr : x n i ≤ (u n).ht := by
      rw [← hz n]
      cases i with
      | none => exact le_rfl
      | some i => exact (vector_le _ i).2
    exact hr.trans ((show (u n).ht < ε from hn).le.trans
      (le_add_of_nonneg_left ((unit H).unit _ (hx 0) _).1))
  obtain ⟨s, hs, hs'⟩ := exists_rat_btwn (show a - ε < a from sub_lt_self _ he)
  have hp : 0 < (s : ℝ) := (sub_nonneg.mpr (le_of_not_gt hl)).trans_lt hs
  obtain ⟨t, hst, ht'⟩ := exists_rat_btwn hs'
  have hev : ∀ᶠ n in atTop, (t : ℝ) < (u (b n)).ht ∧ (u (b n)).ht < (s : ℝ) + ε :=
    ((tendsto_order.mp ht).1 _ ht').and ((tendsto_order.mp ht).2 _ (sub_lt_iff_lt_add.mp hs))
  obtain ⟨m, hm⟩ := eventually_atTop.mp hev
  let g (n : ℕ) := b (m + n)
  have hg n := hm (m + n) (Nat.le_add_right _ _)
  obtain ⟨d, hd, hd'⟩ := low_point H hp (Rat.cast_lt.mp hst) (ht'.le.trans ha.2)
    (u ∘ g) (fun n ↦ (hg n).1.le)
  let S := {n | d ≤ u n ∧ (u n).ht < (s : ℝ) + ε}
  have hi : S.Infinite := infinite_of_forall_exists_gt fun n ↦ by
    obtain ⟨j, hj, he⟩ := hd' (n + 1)
    exact ⟨g j, ⟨he, (hg j).2⟩, lt_of_lt_of_le (show n < j from hj)
      ((Nat.le_add_left j m).trans (hb.id_le _))⟩
  refine ⟨vector ⟨d⟩, mem_range_self _, S, hi, fun n hn i ↦ ?_⟩
  rw [← hz n]
  exact upper hn.1 he.le (hn.2.le.trans (add_le_add_left hd.le _)) i

/-- The test needs only first-countable compacta satisfying ccc. -/
theorem first_corson_iff : Sobriety ↔
    ∀ (I : Type) (C : Set (I → ℝ)), UnitFamily C → ApproxUpper C →
      FirstCountableTopology C → TopologicalCcc C → MetrizableSpace C := by
  refine ⟨fun h _ _ hu ha _ _ ↦ hu.metric (corson_iff.1.mp h _ _ hu ha), fun h ↦ ?_⟩
  by_contra hn
  obtain ⟨H⟩ := failure_iff_families.mp hn
  exact nonmetric H (h _ _ (unit H) (approx H) (first_image H) (ccc_image H))

end TopologyByExample.ScottGame.Tower
