/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Schedules

/-!
# One universal family for each countable incidence rank

Choose numerical codes for the ordinals below κ. A finite set of
labels is allowed when we can assign decreasing ordinals, each coded
at or below its label. This realizes rank κ on every infinite set
of labels.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {κ : Ordinal.{0}} {R S : Family}

/-- A hereditary family of rank exactly κ on every infinite set
of labels. -/
structure Universal (κ : Ordinal.{0}) (R : Family) : Prop where
  /-- Subsets of allowed faces are allowed. -/
  hereditary : Antitone R
  /-- The empty set is allowed. -/
  empty : R ∅
  /-- An upper bound on the whole family. -/
  upper : NerveRank κ R
  /-- A lower bound on every infinite restriction. -/
  lower : Lower R univ κ

/-- Canonical family given an assignment of codes. -/
def coded (e : Iio κ → ℕ) : Family := fun F ↦
  ∃ r : ℕ → Ordinal.{0}, (∀ n ∈ F, ∃ a : Iio κ, a.val = r n ∧ e a ≤ n) ∧
    ∀ i ∈ F, ∀ j ∈ F, i < j → r j < r i

private theorem coded_upper {e : Iio κ → ℕ} (he : Injective e) : NerveRank κ (coded e) := by
  let s := members (coded e)
  suffices hs : Ranked κ s from nerveRank_antitone κ
    (fun F hf ↦ ⟨F, fun _ hi ↦ ⟨hi, hf⟩⟩) (ranked_iff_nerve.mp hs)
  have ex (F : Finset ℕ) (h : coded e F) :
      ∃ r : ℕ → Ordinal.{0}, (∀ n ∈ F, ∃ a : Iio κ, a.val = r n ∧ e a ≤ n) ∧
        ∀ i ∈ F, ∀ j ∈ F, i < j → r j < r i := h
  choose! r hr using ex
  refine ⟨r, ?_, ?_, fun F i j hi hj ↦ (hr F hi.2).2 i hi.1 j hj.1⟩
  · intro n
    have hf : (e ⁻¹' Iic n).Finite := (finite_Iic n).preimage he.injOn
    refine (hf.image Subtype.val).subset ?_
    rintro _ ⟨F, hF, rfl⟩
    obtain ⟨a, ha, he'⟩ := (hr _ hF.2).1 _ hF.1
    exact ⟨a, he', ha⟩
  intro n F hF
  obtain ⟨a, ha, -⟩ := (hr _ hF.2).1 _ hF.1
  exact ha ▸ a.property

private theorem impossible {e : Iio κ → ℕ} {L : Set ℕ} {ρ : Finset ℕ → Ordinal.{0}}
    (hi : L.Infinite) (hd : ∀ F G, F ⊂ G → within (coded e) L G → ρ G < ρ F)
    (F : Finset ℕ) (hF : ↑F ⊆ L) (hb : ρ F < κ) (r : ℕ → Ordinal.{0})
    (hm : ∀ n ∈ F, ∃ a : Iio κ, a.val = r n ∧ e a ≤ n)
    (hl : ∀ i ∈ F, ∀ j ∈ F, i < j → r j < r i) (hr : ∀ i ∈ F, ρ F < r i) : False := by
  let a : Iio κ := ⟨ρ F, hb⟩
  obtain ⟨n, hn, ht⟩ := hi.exists_gt (max (F.sup id) (e a))
  have hh (i : ℕ) (hi : i ∈ F) : i < n :=
    (Finset.le_sup (f := id) hi).trans_lt ((le_max_left _ _).trans_lt ht)
  have hne (i : ℕ) (hi : i ∈ F) : i ≠ n := (hh i hi).ne
  let u := update r n (ρ F)
  have hu (i : ℕ) (hi : i ∈ F) : u i = r i := update_of_ne (hne i hi) _ _
  have he : u n = ρ F := update_self _ _ _
  have hm' (i) (hi : i ∈ insert n F) : ∃ b : Iio κ, b.val = u i ∧ e b ≤ i := by
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact ⟨a, he.symm, (le_max_right _ _).trans ht.le⟩
    rw [hu i hi]
    exact hm i hi
  have hl' (i) (hi : i ∈ insert n F) (j) (hj : j ∈ insert n F) (h : i < j) : u j < u i := by
    have hj' : j ≤ n := (Finset.mem_insert.mp hj).elim Eq.le fun hj ↦ (hh j hj).le
    have hi' := (Finset.mem_insert.mp hi).resolve_left (h.trans_le hj').ne
    rw [hu i hi']
    rcases Finset.mem_insert.mp hj with rfl | hj
    · rw [he]
      exact hr i hi'
    rw [hu j hj]
    exact hl i hi' j hj h
  have hsub : (↑(insert n F) : Set ℕ) ⊆ L := by
    rw [Finset.coe_insert]
    exact insert_subset hn hF
  have hd' := hd F (insert n F) ⟨Finset.subset_insert _ _,
    fun h ↦ (hh n (h (Finset.mem_insert_self _ _))).false⟩ ⟨hsub, u, hm', hl'⟩
  refine impossible hi hd _ hsub (hd'.trans hb) u hm' hl' ?_
  intro i h
  rcases Finset.mem_insert.mp h with rfl | h
  · rwa [he]
  rw [hu i h]
  exact hd'.trans (hr i h)
termination_by ρ F
decreasing_by exact hd'

/-- The family obtained by this simple coding is universal. -/
theorem universal_coded {e : Iio κ → ℕ} (he : Injective e) : Universal κ (coded e) := by
  refine ⟨?_, ⟨fun _ ↦ 0, by simp⟩, coded_upper he, ?_⟩
  · rintro F G hf ⟨r, hm, hl⟩
    exact ⟨r, fun i hi ↦ hm i (hf hi), fun i hi j hj ↦ hl i (hf hi) j (hf hj)⟩
  rintro L _ hi β hb ⟨ρ, hr, hd⟩
  exact impossible hi hd ∅ (by simp) (hr.trans_lt hb) (fun _ ↦ 0)
    (by simp) (by simp) (by simp)

/-- There is a universal family at each countable rank. -/
theorem exists_universal (hk : κ < ω₁) : ∃ R, Universal κ R := by
  have : Countable (Iio κ) := (Cardinal.countable_Iio_of_lt_omega_one hk).to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Iio κ)
  exact ⟨coded e, universal_coded he⟩

/-- A single universal family tests the full incidence rank. -/
theorem Universal.onFamily {X : Type*} {s : ℕ → Set X} (h : Universal κ R) :
    OnFamily R s ↔ Ranked κ s :=
  ⟨fun hs ↦ hs.ranked h.upper, fun hs ↦
    Persistent.onFamily ⟨_, infinite_univ, h.lower⟩ h.hereditary h.empty hs⟩

/-- Persistence is equivalent to containing an increasing copy of
a universal family, allowing additional faces in the image. -/
theorem Universal.persistent_iff (h : Universal κ R) (hs : Antitone S) (h0 : S ∅) :
    Persistent S κ ↔ ∃ b : ℕ → ℕ, StrictMono b ∧ ∀ F, R F → S (F.image b) := by
  constructor
  · rintro ⟨M, hi, hm⟩
    obtain ⟨b, hb, -, he⟩ := hm.embeds hi hs h0 h.hereditary h.upper
    exact ⟨b, hb, he⟩
  rintro ⟨b, hb, he⟩
  refine ⟨_, infinite_range_of_injective hb.injective, ?_⟩
  intro N hn hi β hl hr
  refine h.lower _ (subset_univ _) (hi.preimage hn) β hl (hr.pullback hb.injective ?_)
  rintro F ⟨hf, hF⟩
  refine ⟨?_, he F hF⟩
  intro n hn
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hn
  exact hf hi

end TopologyByExample.Alpha.Overlap
