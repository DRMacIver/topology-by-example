/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedTree.Principle

/-!
# Chains and record positions in a tree of injections

A cofinal chain would have as its union an injection of the first uncountable
ordinal into the natural numbers. At limit heights a mark can always be followed
by a later one, by taking the least value on the remaining interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MarkedTree

open Set Order Cardinal

theorem card_height : #Height = ℵ₁ := by
  simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

theorem countable_Iic (a : Height) : (Iic a).Countable := by
  obtain ⟨b, hb⟩ := exists_gt a
  exact (Set.countable_coe_iff.mp (inferInstance : Countable (Iio b))).mono
    fun _ hx ↦ lt_of_le_of_lt hx hb

namespace Labels

variable {T : Labels} {a b e i j : Height} {n : ℕ}

theorem prefix_refl (T : Labels) (a : Height) : T.Prefix a a := ⟨le_rfl, fun _ _ ↦ rfl⟩

theorem Prefix.trans (h : T.Prefix a b) (h' : T.Prefix b e) : T.Prefix a e :=
  ⟨h.1.trans h'.1, fun i hi ↦ (h.2 i hi).trans (h'.2 i (hi.trans_le h.1))⟩

theorem Prefix.compare (h : T.Prefix a e) (h' : T.Prefix b e) (hab : a ≤ b) :
    T.Prefix a b :=
  ⟨hab, fun i hi ↦ (h.2 i hi).trans (h'.2 i (hi.trans_le hab)).symm⟩

theorem Prefix.total (h : T.Prefix a e) (h' : T.Prefix b e) : T.Prefix a b ∨ T.Prefix b a :=
  (le_total a b).imp (h.compare h') (h'.compare h)

theorem countable_chain {P : Set Height} (h : ∀ a ∈ P, ∀ b ∈ P, T.Prefix a b ∨ T.Prefix b a) :
    P.Countable := by
  by_contra hno
  have hc (i : Height) : ∃ e ∈ P, i < e := by
    by_contra! hle
    exact hno ((countable_Iic i).mono fun e he ↦ hle e he)
  choose c hc hlt using hc
  have hi : Function.Injective (fun i ↦ T.val (c i) i) := by
    intro i j he
    rcases h _ (hc i) _ (hc j) with hij | hji
    · exact T.inj _ ((hlt i).trans_le hij.1) (hlt j) ((hij.2 i (hlt i)).symm.trans he)
    · exact T.inj _ (hlt i) ((hlt j).trans_le hji.1) (he.trans (hji.2 j (hlt j)))
  exact aleph0_lt_aleph_one.not_ge (by
    rw [← card_height, ← mk_nat]
    exact mk_le_of_injective hi)

theorem Mark.unique (h : T.Mark e i n) (h' : T.Mark e j n) : i = j :=
  T.inj e h.1 h'.1 (h.2.1.trans h'.2.1.symm)

theorem Mark.restrict (h : T.Mark e i n) (ha : T.Prefix a e) (hi : i < a) : T.Mark a i n :=
  ⟨hi, (ha.2 i hi).trans h.2.1, fun j hj hj' ↦ h.2.2 j (hj.trans_le ha.1)
    (by rwa [← ha.2 j hj])⟩

theorem Mark.before (h : T.Mark e i n) (hj : j < e) (hne : i < j) : n < T.val e j := by
  rcases lt_trichotomy (T.val e j) n with hlt | heq | hgt
  · exact (hne.not_ge (h.2.2 j hj hlt).le).elim
  · exact (hne.ne (T.inj e h.1 hj (h.2.1.trans heq.symm))).elim
  exact hgt

theorem mark_above (T : Labels) (hi : i < e) :
    ∃ n j, i ≤ j ∧ T.Mark e j n := by
  classical
  have hex : ∃ n, ∃ j ∈ Ico i e, T.val e j = n := ⟨_, i, ⟨le_rfl, hi⟩, rfl⟩
  obtain ⟨j, hj, he⟩ := Nat.find_spec hex
  refine ⟨_, j, hj.1, hj.2, he, fun k hk hk' ↦ ?_⟩
  exact lt_of_not_ge fun hjk ↦ Nat.find_min hex hk' ⟨k, ⟨hj.1.trans hjk, hk⟩, rfl⟩

theorem unbounded_marks (T : Labels) (he : IsSuccLimit e) (k : ℕ) :
    ∃ n ≥ k, ∃ i, T.Mark e i n := by
  induction k with
  | zero =>
    obtain ⟨_, hi⟩ := he.nonempty_Iio
    obtain ⟨n, i, -, h⟩ := T.mark_above hi
    exact ⟨n, Nat.zero_le _, i, h⟩
  | succ k ih =>
    obtain ⟨n, hn, i, h⟩ := ih
    obtain ⟨a, hia, ha⟩ := he.lt_iff_nonempty_Ioo.mp h.1
    obtain ⟨m, j, haj, hm⟩ := T.mark_above ha
    have hnm := h.before hm.1 (hia.trans_le haj)
    rw [hm.2.1] at hnm
    exact ⟨m, Nat.succ_le_of_lt (hn.trans_lt hnm), j, hm⟩

end Labels

end TopologyByExample.MarkedTree
