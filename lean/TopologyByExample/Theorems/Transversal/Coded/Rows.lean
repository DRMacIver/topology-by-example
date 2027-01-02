/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Coded.Basic
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Incompatible splitting codes on disjoint sets of rows

Split an array at the first coordinate where each side leaves infinitely
many infinite rows. Set aside one child and continue on the other.
The codes of the arrays set aside disagree in pairs. Selecting distinct
active indices for all of them preserves each earlier decision.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Coded

namespace Subrows

/-- The active indices of an array. Finite rows play no role in a split. -/
private def active (V : ℕ → Set ℕ) : Set ℕ := {n | (V n).Infinite}

/-- An array with infinitely many active rows. -/
private abbrev Rows := {V : ℕ → Set ℕ // (active V).Infinite}

/-- Restrict all rows to one side of a partition. -/
private def branch (V : Rows) (T : Set ℕ) (b : Bool) (n : ℕ) : Set ℕ :=
  V.val n ∩ side T b

/-- Each side keeps infinitely many rows active, possibly at different indices. -/
private def Splits (V : Rows) (T : Set ℕ) : Prop :=
  ∀ b, (active (branch V T b)).Infinite

/-- Changing the bit exchanges the sides. -/
private theorem compl_side (T : Set ℕ) (b : Bool) : (side T b)ᶜ = side T (!b) := by
  cases b
  · exact compl_compl T
  · rfl

variable {ι : Type} [LinearOrder ι] {S : ι → Set ℕ}

/-- The first splitting coordinate and the decisions before it. -/
private def Code (S : ι → Set ℕ) (V : Rows) (a : ι) (d : ι → Bool) : Prop :=
  IsLeast {j | Splits V (S j)} a ∧
    ∀ j < a, ∀ᶠ n in atTop, (V.val n \ side (S j) (d j)).Finite

/-- A simultaneous splitter for the active rows is a splitter for the array.
Before the least split, one side has only finitely many active intersections. -/
private theorem exists_code [WellFoundedLT ι] (h : SplitsAll S) (V : Rows) :
    ∃ a d, Code S V a d := by
  classical
  have hex : {j | Splits V (S j)}.Nonempty := by
    obtain ⟨f, hf, hm⟩ := choose_distinct (fun _ ↦ active V.val) fun _ ↦ V.property
    obtain ⟨j, hj⟩ := h (fun n ↦ V.val (f n)) hm
    refine ⟨j, fun b ↦ (infinite_range_of_injective hf).mono ?_⟩
    rintro _ ⟨n, rfl⟩
    exact hj n b
  let a := wellFounded_lt.min _ hex
  have ha : IsLeast {j | Splits V (S j)} a :=
    ⟨wellFounded_lt.min_mem _ hex, fun _ hj ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ hj)⟩
  have before (j) (hj : j < a) : ∃ b, ∀ᶠ n in atTop, (V.val n \ side (S j) b).Finite := by
    have hn : ¬Splits V (S j) := fun h' ↦ hj.not_ge (ha.2 h')
    obtain ⟨b, hb⟩ := not_forall.mp hn
    refine ⟨!b, ?_⟩
    rw [active, ← Nat.frequently_atTop_iff_infinite, not_frequently] at hb
    filter_upwards [hb] with n hfin
    rw [Set.sdiff_eq, compl_side, Bool.not_not]
    exact not_infinite.mp hfin
  choose! d hd using before
  exact ⟨a, d, ha, hd⟩

/-- Thinning inside one branch forces the next split to come later.
The new code records the chosen side at the old split. -/
private theorem extension {V W : Rows} {a c : ι} {d f : ι → Bool} {b : Bool}
    (hv : Code S V a d) (hw : Code S W c f) (h : W.val ≤ branch V (S a) b) :
    a < c ∧ f a = b := by
  have hle : a ≤ c := by
    apply hv.1.2
    intro t
    refine (hw.1.1 t).mono ?_
    intro n hn
    change (W.val n ∩ side (S c) t).Infinite at hn
    change (V.val n ∩ side (S c) t).Infinite
    exact hn.mono (inter_subset_inter_left _ fun _ hx ↦ (h n hx).1)
  have hlt : a < c := by
    apply hle.lt_of_ne
    rintro rfl
    obtain ⟨n, hn⟩ := (hw.1.1 (!b)).nonempty
    change (W.val n ∩ side (S a) (!b)).Infinite at hn
    obtain ⟨x, hx, hx'⟩ := hn.nonempty
    rw [← compl_side] at hx'
    exact hx' (h n hx).2
  refine ⟨hlt, ?_⟩
  by_contra hne
  have hi := Nat.frequently_atTop_iff_infinite.mpr W.property
  obtain ⟨n, hn, hf⟩ := (hi.and_eventually (hw.2 a hlt)).exists
  apply hn
  rw [Set.sdiff_eq, compl_side, ← Bool.eq_not_of_ne (Ne.symm hne)] at hf
  exact hf.subset fun _ hx ↦ ⟨hx, (h n hx).2⟩

end Subrows

open Subrows

variable {ι : Type} [LinearOrder ι] [WellFoundedLT ι] {S : ι → Set ℕ}

/-- Disjoint infinite sets of indices admit infinite subrows with pairwise
incompatible codes. Each coordinate of a code is followed modulo finite sets
by all but finitely many of its subrows. -/
theorem split_rows (h : SplitsAll S) {s : ℕ → Set ℕ} (hs : ∀ n, (s n).Infinite) :
    ∃ (a : ℕ → ι) (d : ℕ → ι → Bool) (e : ℕ → ℕ → ℕ) (Z : ℕ → ℕ → Set ℕ),
      (∀ k l, k ≠ l → ∃ j, j < a k ∧ j < a l ∧ d k j ≠ d l j) ∧
      (∀ k l m n, e k m = e l n → k = l ∧ m = n) ∧
      (∀ k m, Z k m ⊆ s (e k m) ∧ (Z k m).Infinite) ∧
      ∀ k j, j < a k → ∀ᶠ m in atTop, (Z k m \ side (S j) (d k j)).Finite := by
  choose a d hc using exists_code h
  let child (V : Rows) (b : Bool) : Rows := ⟨branch V (S (a V)) b, (hc V).1.1 b⟩
  let root : Rows := ⟨s, infinite_univ.mono fun n _ ↦ hs n⟩
  let v : ℕ → Rows := Nat.rec root fun _ V ↦ child V true
  let w (k : ℕ) := child (v k) false
  have hanti : Antitone v := antitone_nat_of_succ_le fun _ _ ↦ inter_subset_left
  have hw (k) : w k ≤ v k := fun _ ↦ inter_subset_left
  have apart (k l : ℕ) (hkl : k < l) :
      ∃ j, j < a (w k) ∧ j < a (w l) ∧ d (w k) j ≠ d (w l) j := by
    obtain ⟨hk, hk'⟩ := extension (b := false) (hc (v k)) (hc (w k)) le_rfl
    have hl : w l ≤ v (k + 1) := (hw l).trans (hanti hkl)
    obtain ⟨hl, hl'⟩ := extension (b := true) (hc (v k)) (hc (w l)) hl
    exact ⟨a (v k), hk, hl, by rw [hk', hl']; exact Bool.false_ne_true⟩
  obtain ⟨u, hu, hm⟩ := choose_distinct (fun i ↦ active (w (Nat.unpair i).1).val)
    fun _ ↦ (w _).property
  let e (k m : ℕ) := u (Nat.pair k m)
  refine ⟨fun k ↦ a (w k), fun k ↦ d (w k), e, fun k m ↦ (w k).val (e k m),
    fun k l hne ↦ ?_, fun _ _ _ _ he ↦ Nat.pair_eq_pair.mp (hu he), fun k m ↦ ?_, ?_⟩
  · rcases lt_or_gt_of_ne hne with hkl | hlk
    · exact apart k l hkl
    obtain ⟨j, hl, hk, hd⟩ := apart l k hlk
    exact ⟨j, hk, hl, hd.symm⟩
  · have hsub : w k ≤ v 0 := (hw k).trans (hanti (Nat.zero_le _))
    refine ⟨hsub (e k m), ?_⟩
    have hm' := hm (Nat.pair k m)
    rw [Nat.unpair_pair] at hm'
    exact hm'
  intro k j hj
  have he : Injective (e k) := fun _ _ eq ↦ (Nat.pair_eq_pair.mp (hu eq)).2
  have ht := he.tendsto_cofinite
  rw [Nat.cofinite_eq_atTop] at ht
  exact ht.eventually ((hc (w k)).2 j hj)

end TopologyByExample.Alpha.Transversal.Coded
