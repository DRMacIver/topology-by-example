/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileLift
import Mathlib.Tactic

/-!
# Limits of chains of Boolean subgroups

At a limit read each coordinate of each generator once both have
appeared. Coherence makes this independent of the chosen stage.
Each individual finite sum has already appeared at a single stage,
so the distinguished ultrafilter limit still lies outside the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileEscape

open SpecialAronszajn CountableStages

/-- The lifting condition holds on unchanged coordinates and generators. -/
theorem lifts_self (C : Set B) (P : Row) : Lifts C P P :=
  ⟨fun _ _ _ _ _ ↦ rfl, fun _ _ _ _ _ h ↦ h⟩

private theorem pair {J : Type} [LinearOrder J] {C : Set B}
    {S : J → Set B} (hm : Monotone S) (hc : ∀ b ∈ C, ∃ j, b ∈ S j)
    (b : B) (hb : b ∈ C) (c : B) (h : c ∈ C) :
    ∃ j, b ∈ S j ∧ c ∈ S j := by
  obtain ⟨i, hi⟩ := hc b hb
  obtain ⟨j, hj⟩ := hc c h
  exact ⟨max i j, hm (le_max_left _ _) hi, hm (le_max_right _ _) hj⟩

private theorem single {J : Type} [LinearOrder J] [Nonempty J] {C : Set B}
    {S : J → Set B} (hm : Monotone S) (hc : ∀ b ∈ C, ∃ j, b ∈ S j)
    (w : Word) (hw : Valid C w) : ∃ j, Valid (S j) w := by
  induction w with
  | nil => exact ⟨Classical.arbitrary _, by simp [Valid]⟩
  | cons a w ih =>
    obtain ⟨ha, ht⟩ := (valid_cons _ _ _).mp hw
    obtain ⟨i, hi⟩ := hc _ ha
    obtain ⟨j, hj⟩ := ih ht
    exact ⟨max i j, (valid_cons _ _ _).mpr ⟨hm (le_max_left _ _) hi,
      hj.mono (hm (le_max_right _ _))⟩⟩

theorem join {J : Type} [LinearOrder J] [Nonempty J] {C : Set B} {p : Ultrafilter ℕ}
    (P : J → Row) (S : J → Set B)
    (hm : Monotone S) (hs : ∀ j, S j ⊆ C) (hc : ∀ b ∈ C, ∃ j, b ∈ S j)
    (hp : ∀ j, Sound p (P j) (S j))
    (hl : ∀ i j, i < j → Lifts (S i) (P i) (P j)) :
    ∃ Q, Sound p Q C ∧ ∀ j, Lifts (S j) (P j) Q := by
  classical
  have pick (b c : B) : ∃ j, b ∈ C → c ∈ C → b ∈ S j ∧ c ∈ S j := by
    by_cases h : b ∈ C ∧ c ∈ C
    · obtain ⟨j, hj⟩ := pair hm hc b h.1 c h.2
      exact ⟨j, fun _ _ ↦ hj⟩
    exact ⟨Classical.arbitrary _, fun hb h' ↦ (h ⟨hb, h'⟩).elim⟩
  choose j hj using pick
  let Q : Row := fun b ↦ LinearMap.pi fun k ↦
    (LinearMap.proj k).comp (P (j b k.1) b)
  have coord (a : J) (b : B) (hb : b ∈ S a) (d : D) (k : I) (hk : k.1 ∈ S a) :
      Q b d k = P a b d k := by
    change P (j b k.1) b d k = P a b d k
    rcases lt_trichotomy a (j b k.1) with h | h | h
    · exact (hl _ _ h).coord _ hb _ _ hk
    · rw [h]
    obtain ⟨hb', hk'⟩ := hj _ _ (hs a hb) (hs a hk)
    exact ((hl _ _ h).coord _ hb' _ _ hk').symm
  -- Outside C all values must be zero, independently of the choice.
  let T : Row := fun b ↦ LinearMap.pi fun k ↦
    if k.1 ∈ C then (LinearMap.proj k).comp (Q b) else 0
  have ct (b : B) (d : D) (k : I) :
      T b d k = if k.1 ∈ C then Q b d k else 0 := by
    simp only [T, LinearMap.pi_apply]
    split <;> rfl
  have agree (a : J) (b : B) (hb : b ∈ S a) (d : D) (k : I) (hk : k.1 ∈ S a) :
      T b d k = P a b d k := by rw [ct, ite_eq_left (hs a hk), coord a b hb d k hk]
  refine ⟨T, ⟨fun n ↦ hs _ ((hp (Classical.arbitrary J)).base n), ?_, ?_⟩,
    fun a ↦ ⟨agree a, ?_⟩⟩
  · intro b hb
    refine continuous_pi fun k ↦ ?_
    simp_rw [ct]
    by_cases h : k.1 ∈ C
    · simp only [h, ↓reduceIte]
      exact (continuous_apply k).comp (f := P (j b k.1) b)
        ((hp _).cont _ (hj _ _ hb h).1)
    simp only [h, ↓reduceIte]
    exact continuous_const
  · intro w hw
    obtain ⟨a, ha⟩ := single hm hc w hw
    obtain ⟨k, hk, he⟩ := (hp a).avoid w ha
    refine ⟨k, hs a hk, he.mono fun n hn ↦ ?_⟩
    rw [term, agree a _ ((hp a).base n) _ k hk,
      val_coord (P := P a) (fun _ hb d ↦ agree a _ hb d k hk) ha]
    exact hn
  intro w hw b hb d hd
  ext k
  by_cases h : k.1 ∈ C
  · obtain ⟨m, hm'⟩ := hc _ h
    let l := max a m
    have hal : a ≤ l := le_max_left _ _
    have hk : k.1 ∈ S l := hm (le_max_right a _) hm'
    have hl' : Lifts (S a) (P a) (P l) :=
      hal.eq_or_lt.elim (fun e ↦ by rw [← e]; exact lifts_self _ _) (hl _ _)
    rw [agree l _ (hm hal hb) _ k hk,
      val_coord (P := P l) (fun _ hb d ↦ agree l _ hb d k hk) (hw.mono (hm hal)),
      hl'.rel _ hw _ hb _ hd]
  have hz (c : B) (y : D) : T c y k = 0 := by simp [ct, h]
  rw [hz]
  clear hd
  induction w with
  | nil => rfl
  | cons u w ih =>
    rw [val_cons, Pi.add_apply, hz, zero_add]
    exact ih ((valid_cons _ _ _).mp hw).2

private def base : Row := fun b ↦ LinearMap.pi fun k ↦
  match b, k.1 with
  | .inl n, .inl m => if m ≤ n then LinearMap.proj 0 else 0
  | _, _ => 0

private theorem initial (p : Ultrafilter ℕ) (hf : (p : Filter ℕ) ≤ atTop) (i : Stage) :
    Sound p base (below i) := by
  refine ⟨inl_below i, ?_, ?_⟩
  · intro b _
    refine continuous_pi fun k ↦ ?_
    rcases k with ⟨a, m⟩
    cases b <;> cases a <;> simp only [base, LinearMap.pi_apply]
    · split
      · exact continuous_apply _
      exact continuous_const
    all_goals exact continuous_const
  intro w hw
  clear hw
  have bound : ∃ k : ℕ, ∀ m ≥ k, val base w (.inl m, 0) = 0 := by
    induction w with
    | nil => exact ⟨0, fun _ _ ↦ rfl⟩
    | cons a w ih =>
      obtain ⟨k, hk⟩ := ih
      rcases a with ⟨n | b, d⟩
      · refine ⟨max k (n + 1), fun m hm ↦ ?_⟩
        simp only [val_cons, Pi.add_apply, hk m (le_of_max_le_left hm), add_zero]
        simp [base, show ¬ m ≤ n from Nat.not_le.mpr (le_of_max_le_right hm)]
      exact ⟨k, fun m hm ↦ by simp [val_cons, base, hk m hm]⟩
  obtain ⟨k, hk⟩ := bound
  refine ⟨(.inl k, 0), inl_below i k, ?_⟩
  filter_upwards [(eventually_ge_atTop k).filter_mono hf] with n hn
  rw [hk k le_rfl]
  simp [term, base, hn]

/-- One extension step after all the earlier stages. -/
private theorem step (p : Ultrafilter ℕ) (hf : (p : Filter ℕ) ≤ atTop)
    (x : Stage → ℕ → Word) (hx : ∀ i n, Valid (below i) (x i n)) (i : Stage)
    (P : Iio i → Row)
    (hp : ∀ j, Sound p (P j) (through j))
    (hl : ∀ j k : Iio i, j < k → Lifts (through j) (P j) (P k)) :
    ∃ Q, Sound p Q (through i) ∧ Hit (x i) Q (.inr i) ∧
      ∀ j : Iio i, Lifts (through j) (P j) Q := by
  have prev : ∃ R, Sound p R (below i) ∧ ∀ j : Iio i, Lifts (through j) (P j) R := by
    cases isEmpty_or_nonempty (Iio i) with
    | inl he => exact ⟨base, initial p hf i, isEmptyElim⟩
    | inr hn =>
      apply join P (fun j ↦ through j.val) (fun _ _ h ↦ through_mono h)
        (fun j ↦ through_below j.property) _ hp hl
      rintro (n | j) h
      · exact ⟨Classical.arbitrary _, inl_through _ n⟩
      exact ⟨⟨j, inr_below.mp h⟩, inr_through.mpr le_rfl⟩
  obtain ⟨R, hr, hrl⟩ := prev
  obtain ⟨Q, hq, hq', h⟩ := extend hr (x i) (hx i)
  exact ⟨Q, hq, h, fun j ↦ (hrl j).trans hq' (through_below j.property)⟩

theorem build (p : Ultrafilter ℕ) (hf : (p : Filter ℕ) ≤ atTop)
    (x : Stage → ℕ → Word) (hx : ∀ i n, Valid (below i) (x i n)) :
    ∃ Q, Sound p Q univ ∧ ∀ i, Hit (x i) Q (.inr i) := by
  classical
  let R (i : Stage) (u : Iio i → Row) (Q : Row) :=
    Sound p Q (through i) ∧ Hit (x i) Q (.inr i) ∧
      ∀ j : Iio i, Lifts (through j) (u j) Q
  let next (i : Stage) (u : ∀ j : Stage, j < i → Row) : Row :=
    Classical.epsilon (R i (fun j ↦ u j j.property))
  let P : Stage → Row := wellFounded_lt.fix (C := fun _ ↦ Row) next
  have h (i : Stage) : R i (fun j ↦ P j) (P i) := by
    refine wellFounded_lt.induction (C := fun i : Stage ↦ R i (fun j ↦ P j) (P i)) i ?_
    · intro i ih
      have he : P i = Classical.epsilon (R i (fun j ↦ P j)) :=
        wellFounded_lt.fix_eq (C := fun _ ↦ Row) next i
      rw [he]
      apply Classical.epsilon_spec
      exact step p hf x hx i (fun j ↦ P j) (fun j ↦ (ih j.val (mem_Iio.mp j.property)).1)
        (fun j k hj ↦ (ih k.val (mem_Iio.mp k.property)).2.2 ⟨j, hj⟩)
  have : Nonempty Stage := by
    by_contra hn
    have hc := Cardinal.mk_eq_zero_iff.mpr (not_nonempty_iff.mp hn)
    rw [stages] at hc
    exact (Cardinal.aleph_pos _).ne' hc
  have all (b : B) (_ : b ∈ (univ : Set B)) : ∃ i, b ∈ through i := by
    rcases b with (n | j)
    · exact ⟨Classical.arbitrary _, inl_through _ n⟩
    exact ⟨j, inr_through.mpr le_rfl⟩
  obtain ⟨Q, hq, hl⟩ := join P through (fun _ _ hij ↦ through_mono hij)
    (fun _ ↦ subset_univ _) all (fun i ↦ (h i).1)
    (fun i j hij ↦ (h j).2.2 ⟨i, hij⟩)
  exact ⟨Q, hq, fun i ↦ (h i).2.1.lift (inr_through.mpr le_rfl)
    (fun n ↦ (hx i n).mono (below_through i)) (hl i)⟩

end TopologyByExample.OpenProblems.Resolved.ProfileEscape
