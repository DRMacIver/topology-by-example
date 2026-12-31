/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Diagonal
public import TopologyByExample.Theorems.SparseTwin070

/-!
# Scheduling small families of sequences

There are at most twice iterated continuum many families of continuum
many sequences in the countably supported part of the cube. Repeat every
such family cofinally often, keeping those below the desired threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Submodule

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

open scoped Cardinal

variable {B : Type}

/-- The initial ordinal of cardinality `2 ^ 𝔠`. -/
abbrev Time := total.ord.ToType

theorem time_size : #Time = total := mk_ord_toType _

theorem time_nonempty : Nonempty Time := mk_ne_zero_iff.mp
  ((aleph0_pos.trans_le aleph0_le_total).trans_eq time_size.symm).ne'

/-- Any collection of size at most `2 ^ 𝔠` can be scheduled cofinally often. -/
theorem repeat_cofinally (Q : Type) [Nonempty Q] (hQ : #Q ≤ total) :
    ∃ f : Time → Q, ∀ q t, ∃ i ≥ t, f i = q := by
  have : Nonempty Time := time_nonempty
  have hm : #(Q × Time) ≤ #Time := by
    rw [mk_prod, lift_id, lift_id, time_size]
    exact mul_le_of_le aleph0_le_total hQ le_rfl
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hm
  refine ⟨fun i ↦ (invFun e i).1, fun q t ↦ ?_⟩
  have hex : ∃ j, t ≤ e (q, j) := by
    by_contra! h
    have hle : #Time ≤ #(Iio t) := mk_le_of_injective
      (f := fun j ↦ (⟨e (q, j), h j⟩ : Iio t))
      fun _ _ eq ↦ congrArg Prod.snd (e.injective (congrArg Subtype.val eq))
    exact (KappaDowker.mk_Iio_ord_toType_lt total t).not_ge (time_size.ge.trans hle)
  obtain ⟨j, hj⟩ := hex
  exact ⟨_, hj, congrArg Prod.fst (leftInverse_invFun e.injective _)⟩

/-- Every small enough family of sequences has a place after any given stage. -/
theorem schedule {a : Cardinal} (ha : ℵ₀ ≤ a) (hB : #B ≤ total) :
    ∃ F : Time → Set (ℕ → Cube B), (∀ i, #(F i) < a) ∧
      ∀ (K : Type) (s : K → ℕ → supported B), #K ≤ 𝔠 → #K < a →
        ∀ t, ∃ i ≥ t, ∀ k, (fun n ↦ (s k n).val) ∈ F i := by
  classical
  let Q := {S : Set (ℕ → supported B) // #S ≤ 𝔠}
  have hQ : #Q ≤ total := by
    have hs : #(ℕ → supported B) ≤ total := by
      rw [mk_arrow, lift_id, lift_id, mk_nat]
      exact power_le_total (mk_supported hB) aleph0_le_continuum
    exact (mk_bounded_set_le _ _).trans
      (power_le_total (max_le hs aleph0_le_total) le_rfl)
  have : Nonempty Q := ⟨⟨∅, by simp⟩⟩
  obtain ⟨f, hf⟩ := repeat_cofinally Q hQ
  let val (s : ℕ → supported B) := fun n ↦ (s n).val
  let F (i : Time) := if #((f i).val) < a then val '' (f i).val else ∅
  refine ⟨F, fun i ↦ ?_, fun K s hK hK' t ↦ ?_⟩
  · unfold F
    split
    · exact mk_image_le.trans_lt ‹_›
    · simpa using aleph0_pos.trans_le ha
  · let q : Q := ⟨range s, mk_range_le.trans hK⟩
    obtain ⟨i, hi, he⟩ := hf q t
    refine ⟨i, hi, fun k ↦ ?_⟩
    have hq : #q.val < a := mk_range_le.trans_lt hK'
    unfold F
    rw [he, ite_eq_left hq]
    exact mem_image_of_mem val (mem_range_self k)

/-- Every family below the threshold admits simultaneous limits at a
stage label. -/
def Plan.Ready (A : Plan Time B) (a : Cardinal) : Prop :=
  ∀ (K : Type), #K < a → ∀ s : K → ℕ → Cube B, (∀ k n, s k n ∈ A.group) →
    ∃ i, ∀ k, ulim (A.P.p i) (s k) ∈ A.group

theorem exists_plan {a : Cardinal} (P : Labels Time) (ha : ℵ₀ ≤ a)
    (hsmall : ∀ b, b < a → b ≤ 𝔠) (hB : #B ≤ total) :
    ∃ A : Plan Time B, (∀ i, #(A.family i) < a) ∧ A.Ready a := by
  have : Nonempty Time := time_nonempty
  obtain ⟨F, hF, hs⟩ := schedule ha hB
  let A : Plan Time B := ⟨P, F⟩
  refine ⟨A, hF, fun K hK s hs' ↦ ?_⟩
  choose t ht using fun k n ↦ (mem_iSup_of_directed A.stage A.monotone.directed_le).mp (hs' k n)
  let u (k : K) (n : ℕ) : supported B := ⟨s k n, A.stage_supported _ (ht k n)⟩
  have hbound : #(K × ℕ) < total.ord.cof := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_of_le aleph0_le_continuum (hsmall _ hK) aleph0_le_continuum).trans_lt
      (lt_cof_ord_power aleph0_le_continuum one_lt_two)
  obtain ⟨j, hj⟩ := KappaDowker.exists_toType_above_of_lt_cof hbound (uncurry t)
  obtain ⟨i, hi, hf⟩ := hs K u (hsmall _ hK) hK j
  refine ⟨i, fun k ↦ le_iSup A.stage i ?_⟩
  rw [A.stage_eq]
  refine mem_sup_right (subset_span ?_)
  exact ⟨s k, ⟨hf k, fun n ↦ A.le_prior ((hj (k, n)).trans_le hi) (ht k n)⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
