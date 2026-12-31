/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.Stationary
public import TopologyByExample.Axioms.Diamond
import Mathlib.Tactic

/-!
# A coherent labelling of two-point fibres under diamond

For each countable ordinal, label the two points over each member of
its initial segment by a bit. The change of labels is locally constant.
Every unbounded set of ordinals has a limit where both labels occur
cofinally on this set. At a correct guess we use an increasing cofinal
sequence from the guess and alternate the labels along this sequence.

The alternating labels along ladders follow Construction 2.6 and Theorem 2.7 of
P. Nyikos, *Closed 2-1 preimages of ω₁ and coherent 2-coloring systems* (draft, 2007).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Order Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileTwist

local notation "Ω" => OmegaOne

/-- A set approaches a nonzero ordinal from the left. -/
def Approaches (S : Set Ω) (a : Ω) : Prop :=
  ⊥ < a ∧ ∀ b < a, ∃ x ∈ S, b < x ∧ x < a

private theorem ladder {S : Set Ω} {a : Ω} (h : Approaches S a) :
    ∃ t : ℕ → Ω, StrictMono t ∧ (∀ n, t n ∈ S) ∧
      (∀ n, t n < a) ∧ ∀ x < a, ∃ n, x ≤ t n := by
  have step (n : ℕ) (b : Iio a) : ∃ c : Iio a, c.val ∈ S ∧
      max b.val (OmegaOne.enumIio a n) < c.val := by
    obtain ⟨c, hc, hlt, hca⟩ := h.2 _ (max_lt b.property
      (OmegaOne.enumIio_lt ⟨⊥, h.1⟩ n))
    exact ⟨⟨c, hca⟩, hc, hlt⟩
  choose f hf hlt using step
  let u : ℕ → Iio a := Nat.rec ⟨⊥, h.1⟩ f
  refine ⟨fun n ↦ (u (n+1)).val, strictMono_nat_of_lt_succ (fun n ↦
    (le_max_left _ _).trans_lt (hlt (n+1) (u (n+1)))), fun n ↦ hf n (u n),
      fun n ↦ (u (n+1)).property, ?_⟩
  intro x hx
  obtain ⟨n, rfl⟩ := OmegaOne.exists_enumIio_eq hx
  exact ⟨n, (le_max_right _ _).trans (hlt n (u n)).le⟩

private theorem choose_seq (S : Set Ω) (a : Ω) :
    ∃ t : ℕ → Ω, ((⊥ < a) → ∀ n, t n < a) ∧
      (∀ x < a, ∃ n, x ≤ t n) ∧ (Approaches S a → StrictMono t ∧ ∀ n, t n ∈ S) := by
  by_cases h : Approaches S a
  · obtain ⟨t, m, ht, hl, hc⟩ := ladder h
    exact ⟨t, fun _ ↦ hl, hc, fun _ ↦ ⟨m, ht⟩⟩
  refine ⟨OmegaOne.enumIio a, fun h ↦ OmegaOne.enumIio_lt ⟨⊥, h⟩,
    fun x hx ↦ ?_, fun he ↦ (h he).elim⟩
  obtain ⟨i, rfl⟩ := OmegaOne.exists_enumIio_eq hx
  exact ⟨i, le_rfl⟩

private noncomputable def idx (t : ℕ → Ω) (x : Ω) : ℕ :=
  open Classical in if h : ∃ n, x ≤ t n then Nat.find h else 0

private theorem idx_spec {t : ℕ → Ω} {x : Ω} (h : ∃ n, x ≤ t n) :
    x ≤ t (idx t x) ∧ ∀ j < idx t x, t j < x := by
  classical
  rw [idx, dite_eq_left_of_eq_true (eq_true h)]
  exact ⟨Nat.find_spec h, fun _ hj ↦ lt_of_not_ge (Nat.find_min h hj)⟩


private theorem idx_eq {t : ℕ → Ω} {n : ℕ} {x : Ω} (h : x ≤ t n)
    (hm : ∀ j < n, t j < x) : idx t x = n := by
  obtain ⟨ha, hb⟩ := idx_spec (t := t) (x := x) ⟨n, h⟩
  exact le_antisymm (le_of_not_gt fun he ↦ h.not_gt (hb _ he))
    (le_of_not_gt fun he ↦ ha.not_gt (hm _ he))

private theorem locally_idx {t : ℕ → Ω} {x : Ω} (h : ∃ n, x ≤ t n) :
    ∀ᶠ y in 𝓝 x, idx t y = idx t x := by
  obtain ⟨ha, hb⟩ := idx_spec h
  have hm : ∀ᶠ y in 𝓝 x, ∀ j ∈ Iio (idx t x), t j < y :=
    (eventually_all_finite (finite_Iio _)).mpr fun j hj ↦ Ioi_mem_nhds (hb j hj)
  filter_upwards [(OmegaOne.isOpen_Iic x).mem_nhds (mem_Iic.mpr le_rfl), hm]
    with y hy he
  exact idx_eq (le_trans hy ha) he

private structure System where
  seq : Ω → ℕ → Ω
  lt : ∀ a, ⊥ < a → ∀ n, seq a n < a
  cover : ∀ a x, x < a → ∃ n, x ≤ seq a n

private noncomputable def label (s : System) : Ω → Ω → Bool :=
  wellFounded_lt.fix fun a rec x ↦
    if h : x < a then
      let n := idx (s.seq a) x
      (decide (n % 2 = 1)) ^^ (rec (s.seq a n) (s.lt a (bot_le.trans_lt h) n) x)
    else false

private theorem label_eq (s : System) {a x : Ω} (h : x < a) :
    label s a x = ((decide (idx (s.seq a) x % 2 = 1)) ^^
      label s (s.seq a (idx (s.seq a) x)) x) := by
  rw [label, WellFounded.fix_eq, dite_eq_left_of_eq_true (eq_true h)]

private theorem label_self (s : System) (a : Ω) : label s a a = false := by
  rw [label, WellFounded.fix_eq]
  simp only [lt_self_iff_false, dite_false]

private theorem compatible (s : System) (a : Ω) :
    ∀ b ≤ a, ∀ᶠ x in 𝓝 b, (label s a b ^^ label s b x) = label s a x := by
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    intro b h
    obtain rfl | h := h.eq_or_lt
    · simp [label_self]
    have he := s.cover a b h
    have hi := ih _ (s.lt _ (bot_le.trans_lt h) (idx (s.seq a) b)) b (idx_spec he).1
    filter_upwards [hi, locally_idx he, Iio_mem_nhds h] with x hx hj hl
    rw [label_eq s h, label_eq s (show x < a from hl), hj, Bool.xor_assoc, hx]

private theorem reaches (s : System) {a : Ω} (hm : StrictMono (s.seq a))
    (ha : ⊥ < a) (b : Bool) (x : Ω) (hx : x < a) :
    ∃ n, x < s.seq a n ∧ label s a (s.seq a n) = b := by
  obtain ⟨i, hi⟩ := s.cover a x hx
  obtain ⟨n, hn, hb⟩ : ∃ n : ℕ, i < n ∧ (decide (n % 2 = 1)) = b := by
    cases b
    · exact ⟨2 * i + 2, by omega, by simp only [decide_eq_false_iff_not]; omega⟩
    · exact ⟨2 * i + 1, by omega, by simp only [decide_eq_true_eq]; omega⟩
  have he : idx (s.seq a) (s.seq a n) = n := idx_eq le_rfl fun j hj ↦ hm hj
  refine ⟨n, hi.trans_lt (hm hn), ?_⟩
  rw [label_eq s (s.lt _ ha n), he, label_self, Bool.xor_false, hb]

/-- Local labellings, with the change of labels and reflection properties. -/
structure Atlas where
  /-- Toggling the raw label by this bit gives the local label. -/
  f : Ω → Ω → Bool
  /-- Labels at the last ordinal are unchanged. -/
  self : ∀ a, f a a = false
  /-- Change of labels is locally constant on earlier segments. -/
  compat : ∀ a b, b ≤ a → ∀ᶠ x in 𝓝 b, (f a b ^^ f b x) = f a x
  /-- Both labels occur cofinally on an unbounded set at a suitable limit ordinal. -/
  twist : ∀ S : Set Ω, ¬BddAbove S → ∀ g : Ω → Ω,
    ∃ a, (∀ b < a, g b < a) ∧ ∀ c, Approaches {x ∈ S | f a x = c} a

private theorem predictor (h : OrdinalCombinatorics.Diamond) :
    ∃ d : Ω → Set Ω, ∀ B, IsStationary {a | d a = B ∩ Iio a} := by
  let P (a : Ordinal.{0}) := ∃ g : a.ToType → Set a.ToType,
    ∀ B, IsStationary {i | g i = B ∩ Iio i}
  obtain ⟨d⟩ := h
  have he : P (Ordinal.omega ((0 : ℕ) + 1)) := ⟨d.guess, d.stationary⟩
  have hp : P (Ordinal.omega 1) := by simpa only [Nat.cast_zero, zero_add, Nat.cast_one] using he
  exact hp

/-- Diamond supplies the required labellings. -/
theorem exists_atlas (h : OrdinalCombinatorics.Diamond) : Nonempty Atlas := by
  obtain ⟨d, hd⟩ := predictor h
  choose t ht hc hm using fun a ↦ choose_seq (d a) a
  let s : System := ⟨t, ht, hc⟩
  refine ⟨⟨label s, label_self s, compatible s, ?_⟩⟩
  intro S hS g
  choose u hu hgt using not_bddAbove_iff.mp hS
  obtain ⟨a, he, ha, hcl⟩ := hd S (CountableStationary.isClub_closed fun x ↦ max (g x) (u x))
  have he' : d a = S ∩ Iio a := he
  have hg : Approaches (d a) a := by
    rw [he']
    refine ⟨ha, fun x hx ↦ ?_⟩
    have hu' := (le_max_right _ _).trans_lt (hcl x hx).2
    exact ⟨u x, ⟨hu x, hu'⟩, hgt x, hu'⟩
  refine ⟨a, fun x hx ↦ (le_max_left _ _).trans_lt (hcl x hx).2,
    fun c ↦ ⟨ha, fun x hx ↦ ?_⟩⟩
  obtain ⟨n, hn, hcn⟩ := reaches s (hm a hg).1 ha c x hx
  have hd' : s.seq a n ∈ d a := (hm a hg).2 n
  rw [he'] at hd'
  exact ⟨s.seq a n, ⟨hd'.1, hcn⟩, hn, hd'.2⟩

end TopologyByExample.OpenProblems.Resolved.ProfileTwist
