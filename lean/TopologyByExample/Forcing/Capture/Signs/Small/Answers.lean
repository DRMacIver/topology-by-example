/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Path

/-!
# The number of answers along a path

For an input from the finite configuration, each homogeneous ticket gives at
most one answer at every earlier coordinate. At a later coordinate it gives
at most the length of the ticket. Combining this with the thinning step
bounds the contributions at every coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}


open CreatureQSet Thinning

variable {L e H r s y p u : ZFSet.{u}} {q d n j k Q : ℕ} {b f : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {K : ZFSet.{u} → ZFSet.{u} → Prop}

theorem w_mono (q : ℕ) : Monotone (w q) := by
  intro j k hjk
  have hh : 2 ^ Num.k j ≤ 2 ^ Num.k k := Num.P_mono hjk
  exact Nat.pow_le_pow_right two_pos (Nat.div_le_div_right
    ((Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hh))

/-- Possible answers at one coordinate and one place. -/
def replies (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y u : ZFSet.{u}) (k j : ℕ) : Set ZFSet.{u} :=
  {p | p ∈ ZFSet.omega ∧ Response S L e G y (zfNat j) u (zfNat k) p}

omit [TransitiveModel V] in
theorem replies_bound (ha : Domain S) (hL : Letters V L) (he : Matrix S B b e)
    (hg : Picks S B (Piece S L e H K) G) (hr : r ∈ S) (hs : s ∈ S) (hu : u ∈ s)
    (hq : Q ≤ q) (n d k j : ℕ) :
    (replies S L e G (key (ZFSet.pair r s) n q d) u k j).encard ≤
      ((if k < j then 1 else w Q k : ℕ) : ℕ∞) := by
  let y := key (ZFSet.pair r s) n q d
  have hy : y ∈ S := args_mem ha (ha.pair hr hs) (zfNat_mem_omega _)
    (zfNat_mem_omega _) (zfNat_mem_omega _)
  have hu' := ha.trans hs hu
  rcases (replies S L e G y u k j).eq_empty_or_nonempty with hz | hz
  · change (replies S L e G y u k j).encard ≤ _
    simp [hz]
  obtain ⟨_, _, _, _, ⟨t, ht, hj, -⟩, -⟩ := hz
  obtain ⟨-, ⟨v, rfl, hv, -⟩, hn⟩ := hg.sound_at ha hL hr hs ht hj
  have hh (l) (hl : rowAt S L G y (zfNat j) l) : ListedAt S L (zfNat j) v.encode l := by
    obtain ⟨t', ht', hj', hh⟩ := hl
    obtain rfl := hg.unique y hy _ (ha.nat (zfNat_mem_omega _)) t' ht' _ ht hj' hj
    exact hh
  split
  next h =>
    rw [Nat.cast_one]
    refine Set.encard_le_one_iff.mpr ?_
    rintro p p' ⟨hp, l, hl, hr, h₁⟩ ⟨hp', l', hl', hr', h₂⟩
    exact he.unique u hu' l' hl' _ (zfNat_mem_omega _) p hp p' hp'
      ((hn u hu l hl l' hl' (hh l hr) (hh l' hr') _ (zfNat_mem_iff.mpr h) p hp).mp h₁) h₂
  next h =>
    have hcard : (v.live : Set (Index q j)).encard ≤ w Q k := by
      rw [Set.encard_coe_eq_coe_finsetCard]
      refine Nat.cast_le.mpr ((Finset.card_le_univ _).trans ?_)
      simpa [Index] using (w_anti hq j).trans (w_mono Q (not_lt.mp h))
    let R (a : Index q j) (p : ZFSet.{u}) :=
      p ∈ ZFSet.omega ∧ entry e u (letter L j (v.row a)) (zfNat k) p
    have hR (a) (_ : a ∈ (v.live : Set (Index q j))) :
        {p | R a p}.encard ≤ ((1 : ℕ) : ℕ∞) := by
      rw [Nat.cast_one]
      exact Set.encard_le_one_iff.mpr fun p p' hp hp' ↦ he.unique _ hu' _ (hL.nat _)
        _ (zfNat_mem_omega _) p hp.1 p' hp'.1 hp.2 hp'.2
    refine (Set.encard_le_encard ?_).trans ((collect_bound hcard hR).trans (by rw [Nat.mul_one]))
    rintro p ⟨hp, l, hl, hr, h₁⟩
    obtain ⟨a, ha, rfl⟩ := (listed_iff ha hL hv).mp (hh l hr)
    exact ⟨a, ha, hp, h₁⟩

/-- Answers from all selected places on the path. -/
def results (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y u : ZFSet.{u}) (k : ℕ) : Set ZFSet.{u} :=
  {p | ∃ j : ℕ, Keep S L e G y (zfNat j) ∧ p ∈ replies S L e G y u k j}

theorem results_bound (ha : Domain S) (h : Path S L e G y f)
    (hu : u ∈ params y) (k W : ℕ)
    (hh : ∀ j, (replies S L e G y u k j).encard ≤ ((if k < j then 1 else W : ℕ) : ℕ∞)) :
    (results S L e G y u k).encard ≤ (((k + 1) * W + 2 : ℕ) : ℕ∞) := by
  let Z := replies S L e G y u k
  have hcards : ((Finset.range (k + 1)) : Set ℕ).encard ≤ ((k + 1 : ℕ) : ℕ∞) := by
    rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
  have hshort := collect_bound (R := fun j p ↦ p ∈ Z j) (m := W) hcards (by
    intro j hj
    have hj' : j ≤ k := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
    change (Z j).encard ≤ _
    simpa only [ite_eq_right (not_lt.mpr hj')] using hh j)
  obtain ⟨a, b, ha, hb, ht⟩ := h.two ha k
  have hlong : (Z a ∪ Z b).encard ≤ ((2 : ℕ) : ℕ∞) := by
    refine (Set.encard_union_le _ _).trans ?_
    simpa only [ite_eq_left ha, ite_eq_left hb, ← Nat.cast_add] using add_le_add (hh a) (hh b)
  refine (Set.encard_le_encard ?_).trans ((Set.encard_union_le _ _).trans
    ((add_le_add hshort hlong).trans (by rw [Nat.cast_add])))
  rintro p ⟨j, hj, hp⟩
  rcases lt_or_ge k j with hk | hk
  · right
    rcases ht j hk hj with rfl | hs
    · exact .inl hp
    exact .inr ⟨hp.1, (hs _ hu _ (zfNat_mem_iff.mpr (Nat.lt_succ_self _)) _ hp.1).mp hp.2⟩
  exact .inl ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hk), hp⟩

end TopologyByExample.Forcing.CaptureSmall
