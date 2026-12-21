/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Nat.Pairing
public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Spaces.OmegaOne

/-!
# Labelled interval partitions under constructibility

Partition each countable ordinal into bounded clopen blocks. A natural number
can label several blocks, but only finitely many. For each unbounded set of
ordinals, on a club of stages it meets a block of every sufficiently large
label. Jensen's diamond-star supplies the countable list of guesses at each
stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Order OnePoint Function
open scoped Cardinal Ordinal

namespace TopologyByExample.EfimovResolution

noncomputable section

/-- The ordinal space with one point at infinity. -/
public abbrev Height := OnePoint OmegaOne

/-- The compact initial segment ending at a countable ordinal. -/
@[expose] public def cut (a : OmegaOne) : Set Height := OnePoint.some '' Iic a

/-- Initial segments are clopen. -/
public theorem cut_clopen (a : OmegaOne) : IsClopen (cut a) :=
  ⟨((OmegaOne.isCompact_Iic a).image OnePoint.continuous_coe).isClosed,
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic a)⟩

/-- Membership in an initial segment. -/
public theorem cut_mem {a b : OmegaOne} : OnePoint.some b ∈ cut a ↔ b ≤ a :=
  OnePoint.coe_injective.mem_set_image

/-- Intersecting clubs works on the countable ordinals. -/
public theorem cof_ne : Order.cof OmegaOne ≠ ℵ₀ := by
  change Order.cof (ω₁ : Ordinal.{0}).ToType ≠ ℵ₀
  rw [Ordinal.cof_toType, Cardinal.cof_omega_one]
  exact Cardinal.aleph0_lt_aleph_one.ne'

/-- The diagonal enumeration repeats every label only finitely often. -/
@[expose] public def label (n : ℕ) : ℕ := max n.unpair.1 n.unpair.2

/-- An explicit bound on the last occurrence of each label. -/
public theorem label_bound (n : ℕ) : n < (label n + 1) ^ 2 := by
  simpa only [Nat.pair_unpair, label] using Nat.pair_lt_max_add_one_sq n.unpair.1 n.unpair.2

/-- A partition of every countable initial segment whose labels hit every unbounded
set on a club of stages. -/
public structure Scheme where
  /-- The lower blocks at each stage. -/
  block : OmegaOne → ℕ → Set Height
  /-- The blocks are clopen in the compact ordinal. -/
  clopen : ∀ b n, IsClopen (block b n)
  /-- A height belongs to at most one block at a given stage. -/
  unique : ∀ {b n m t}, t ∈ block b n → t ∈ block b m → n = m
  /-- Every nonempty block is bounded strictly below its stage. -/
  below : ∀ {b n}, (block b n).Nonempty → ∃ a < b, block b n ⊆ cut a
  /-- Every earlier height belongs to a block. -/
  cover : ∀ {a b : OmegaOne}, a < b → ∃ n, OnePoint.some a ∈ block b n
  /-- Every unbounded set meets all sufficiently large labels at club many stages. -/
  guesses : ∀ A : Set OmegaOne, ¬ BddAbove A →
    ∃ C : Set OmegaOne, IsClub C ∧ ∀ b ∈ C, ∃ k : ℕ, ∀ m ≥ k,
      ∃ n ≥ m, label n = m ∧ ∃ a ∈ A, OnePoint.some a ∈ block b n

open Forcing

private theorem countable_family {D : ZFSet.{0}}
    (hD : IsCountableIn (univ : Set ZFSet.{0}) D) :
    {A : Set OmegaOne | codeSpaceClub A ∈ D}.Countable := by
  have hc : (D : Set ZFSet.{0}).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    change #D ≤ ℵ₀
    rw [ZFSet.cardinalMk_coe_sort]
    simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{1}.mpr
      (isCountableIn_univ_iff.mp hD)
  have hin : Injective codeSpaceClub := by
    intro A B h
    ext a
    rw [← spaceOmegaOneIso_mem_codeSpaceClub_iff, h, spaceOmegaOneIso_mem_codeSpaceClub_iff]
  exact hc.preimage hin

private theorem guesses_of_axL (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ G : OmegaOne → ℕ → Set OmegaOne, ∀ A : Set OmegaOne,
      ∃ C : Set OmegaOne, IsClub C ∧ ∀ b ∈ C, ∃ k, G b k = A ∩ Iio b := by
  obtain ⟨D, -, -, hd, hguess⟩ := diamondStarIn_of_satisfies_axL hL
  choose G hG using fun b : OmegaOne ↦ countable_iff_exists_subset_range.mp
    (countable_family (hd _ (spaceOmegaOneIso b).property).1)
  refine ⟨G, fun A ↦ ?_⟩
  obtain ⟨C, -, hC, hCA⟩ := hguess (codeSpaceClub A)
    (by rw [powersetIn_univ]; exact ZFSet.mem_powerset.mpr (codeSpaceClub_subset_aleph1In A))
  let E := {b : OmegaOne | (spaceOmegaOneIso b : ZFSet.{0}) ∈ C}
  have hc : codeSpaceClub E = C := by
    ext x
    by_cases hx : x ∈ aleph1In (univ : Set ZFSet.{0})
    · obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hx
      exact spaceOmegaOneIso_mem_codeSpaceClub_iff
    exact iff_of_false (fun h ↦ hx (codeSpaceClub_subset_aleph1In E h)) (fun h ↦ hx (hC.1 h))
  refine ⟨E, isClubIn_univ_codeSpaceClub_iff.mp (hc.symm ▸ hC), fun b hb ↦ hG b ?_⟩
  have he : codeSpaceClub (A ∩ Iio b) = codeSpaceClub A ∩ (spaceOmegaOneIso b : ZFSet.{0}) := by
    ext x
    rw [ZFSet.mem_inter]
    by_cases hx : x ∈ aleph1In (univ : Set ZFSet.{0})
    · obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hx
      rw [spaceOmegaOneIso_mem_codeSpaceClub_iff, spaceOmegaOneIso_mem_codeSpaceClub_iff,
        spaceOmegaOneIso_mem_iff]
      rfl
    exact iff_of_false (fun h ↦ hx (codeSpaceClub_subset_aleph1In _ h))
      (fun h ↦ hx (codeSpaceClub_subset_aleph1In _ h.1))
  change codeSpaceClub (A ∩ Iio b) ∈ Forcing.apply D (spaceOmegaOneIso b)
  rw [he]
  exact hCA _ hb

private def Reaches (b : OmegaOne) (A : Set OmegaOne) : Prop :=
  ∀ a < b, ∃ t ∈ A, a < t ∧ t < b

private theorem endpoints (b : OmegaOne) (G : ℕ → Set OmegaOne) :
    ∃ r : ℕ → OmegaOne, (∀ n, ⊥ < b → r n < b) ∧
      (∀ a < b, ∃ n, a ≤ r n) ∧
      ∀ n, ⊥ < b → Reaches b (G n.unpair.1) →
        r n ∈ G n.unpair.1 ∧ ∀ i < n, r i < r n := by
  by_cases hb : ⊥ < b
  · obtain ⟨e, he⟩ := (OmegaOne.countable_Iio b).exists_eq_range ⟨⊥, hb⟩
    have step (n : ℕ) (a : Iio b) :
        ∃ t : Iio b, e n ≤ t.val ∧ a ≤ t ∧
          (Reaches b (G n.unpair.1) → t.val ∈ G n.unpair.1 ∧ a < t) := by
      have hm : max (e n) a.val < b :=
        max_lt (show e n ∈ Iio b from he.symm ▸ mem_range_self n) a.property
      by_cases h : Reaches b (G n.unpair.1)
      · obtain ⟨t, ht, hlt, htb⟩ := h _ hm
        obtain ⟨het, hat⟩ := max_lt_iff.mp hlt
        exact ⟨⟨t, htb⟩, het.le, hat.le, fun _ ↦ ⟨ht, hat⟩⟩
      exact ⟨⟨_, hm⟩, le_max_left _ _, le_max_right (e n) a.val, fun h' ↦ (h h').elim⟩
    choose f hf using step
    let s : ℕ → Iio b := Nat.rec ⟨⊥, hb⟩ f
    have hmono : Monotone s := monotone_nat_of_le_succ fun i ↦ (hf i (s i)).2.1
    refine ⟨fun n ↦ (s (n+1)).val, fun n _ ↦ (s (n+1)).property, ?_, ?_⟩
    · intro a ha
      obtain ⟨n, rfl⟩ := show a ∈ range e from he ▸ (show a ∈ Iio b from ha)
      exact ⟨n, (hf n (s n)).1⟩
    · intro n _ h
      obtain ⟨ht, hlt⟩ := (hf n (s n)).2.2 h
      exact ⟨ht, fun i hi ↦ lt_of_le_of_lt (hmono hi) hlt⟩
  exact ⟨fun _ ↦ ⊥, fun _ h ↦ (hb h).elim, fun a ha ↦ (hb (bot_le.trans_lt ha)).elim,
    fun _ h ↦ (hb h).elim⟩

/-- Constructibility supplies a system of labelled clopen blocks. -/
public theorem scheme_of_axL (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    Nonempty Scheme := by
  classical
  obtain ⟨G, hG⟩ := guesses_of_axL hL
  choose r hr hc hh using fun b ↦ endpoints b (G b)
  let B (b : OmegaOne) (n : ℕ) : Set Height :=
    if ⊥ < b then cut (r b n) \ ⋃ i ∈ Iio n, cut (r b i) else ∅
  have pos {b n} (h : (B b n).Nonempty) : ⊥ < b := by
    by_contra hn
    rw [show B b n = ∅ from ite_eq_right hn] at h
    exact not_nonempty_empty h
  have desc {b n t} (h : t ∈ B b n) : t ∈ cut (r b n) \ ⋃ i ∈ Iio n, cut (r b i) := by
    rwa [show B b n = _ from ite_eq_left (pos ⟨t, h⟩)] at h
  refine ⟨⟨B, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro b n
    by_cases hb : ⊥ < b
    · rw [show B b n = _ from ite_eq_left hb]
      exact ⟨(cut_clopen _).isClosed.sdiff
          (isOpen_biUnion fun i _ ↦ (cut_clopen _).isOpen),
        (cut_clopen _).isOpen.sdiff
          ((finite_Iio _).isClosed_biUnion fun i _ ↦ (cut_clopen _).isClosed)⟩
    rw [show B b n = ∅ from ite_eq_right hb]
    exact isClopen_empty
  · intro b n m t hn hm
    exact le_antisymm (le_of_not_gt fun h ↦ (desc hn).2 (mem_iUnion₂.mpr ⟨m, h, (desc hm).1⟩))
      (le_of_not_gt fun h ↦ (desc hm).2 (mem_iUnion₂.mpr ⟨n, h, (desc hn).1⟩))
  · intro b n h
    exact ⟨r b n, hr b n (pos h), fun _ hx ↦ (desc hx).1⟩
  · intro a b hab
    obtain ⟨n, hn, hmin⟩ := wellFounded_lt.has_min {n | a ≤ r b n} (hc b a hab)
    refine ⟨n, ?_⟩
    rw [show B b n = _ from ite_eq_left (bot_le.trans_lt hab)]
    refine ⟨cut_mem.mpr hn, fun h ↦ ?_⟩
    obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp h
    exact hmin _ (cut_mem.mp ha) hi
  · intro A hA
    obtain ⟨C, hC, hg⟩ := hG A
    choose f hf hlt using not_bddAbove_iff.mp hA
    let : IsRegularCardinalOrder OmegaOne := ⟨by
      change typeLT (ω₁ : Ordinal.{0}).ToType ≤ (Order.cof (ω₁ : Ordinal.{0}).ToType).ord
      rw [Ordinal.type_toType, Ordinal.cof_toType, Cardinal.cof_omega_one]
      simp⟩
    have hd : IsClub {b : OmegaOne | ∀ a < b, f a < b} :=
      IsClub.diag cof_ne fun a ↦ isClub_Ioi (f a)
    refine ⟨_, (hC.inter cof_ne hd).inter_Ioi ⊥, fun b hb ↦ ?_⟩
    obtain ⟨k, hk⟩ := hg b hb.1.1
    refine ⟨k, fun m hm ↦ ?_⟩
    have hreach : Reaches b (G b (Nat.pair k m).unpair.1) := by
      rw [Nat.unpair_pair, hk]
      exact fun a ha ↦ ⟨f a, ⟨hf a, hb.1.2 a ha⟩, hlt a, hb.1.2 a ha⟩
    obtain ⟨hmem, hprev⟩ := hh b (Nat.pair k m) hb.2 hreach
    rw [Nat.unpair_pair, hk] at hmem
    refine ⟨Nat.pair k m, Nat.right_le_pair k m, ?_, _, hmem.1, ?_⟩
    · rw [label, Nat.unpair_pair, max_eq_right hm]
    rw [show B b (Nat.pair k m) = _ from ite_eq_left hb.2]
    refine ⟨cut_mem.mpr le_rfl, fun h ↦ ?_⟩
    obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp h
    exact (hprev i hi).not_ge (cut_mem.mp ha)

end

end TopologyByExample.EfimovResolution
