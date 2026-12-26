/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Order
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Countable fusion with finite protections

A duty is a set of pairs of a condition and a finite set of protected
paths. A descending run visits each duty cofinally. Every protection
introduced along this run holds for the whole run.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The marks of a condition avoid all indicated paths. -/
def Clear (p B : ZFSet.{u}) : Prop :=
  ∃ t u, p = ZFSet.pair t u ∧ ∃ a F, u = ZFSet.pair a F ∧ Free B a

/-- Bounded formula for protection. -/
theorem pure_clear (i j : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Clear (ρ i) (ρ j) :=
  (PureDelta0.bex_pair i (PureDelta0.bex_pair 0 (pureDelta0_free (j + 4) 1))).of_iff
    fun _ ↦ Iff.rfl

/-- Protection on a packed condition. -/
theorem clear_pack : Clear (pack P A a F) B ↔ Free B a := by
  refine ⟨fun ⟨_, _, h, _, _, h', hf⟩ ↦ ?_, fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact hf

/-- A protection remains valid for fewer paths. -/
theorem Clear.mono (h : Clear p B) (hs : C ⊆ B) : Clear p C := by
  obtain ⟨_, _, rfl, _, _, rfl, hf⟩ := h
  exact ⟨_, _, rfl, _, _, rfl, fun d hd ↦ hf d (hs hd)⟩

/-- A protection holds retrospectively. -/
theorem Clear.earlier (h : Clear p B) (he : Further p q) : Clear q B := by
  obtain ⟨_, _, rfl, _, _, rfl, hf⟩ := h
  obtain ⟨_, _, h, _, _, rfl, _, _, h', _, _, rfl, hs, -⟩ := he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact ⟨_, _, rfl, _, _, rfl, fun d hd c hc ↦ hf d hd c (hs hc)⟩

/-- A condition with clear paths has the form required for reflexivity. -/
theorem Clear.refl (h : Clear p B) : Further p p := by
  obtain ⟨_, _, rfl, _, _, rfl, -⟩ := h
  exact ⟨_, _, rfl, _, _, rfl, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩

/-- Legal stages from the specified pools of conditions and paths. -/
def stages (V : Set ZFSet.{u}) [TransitiveModel V] (K X : ZFSet.{u}) :=
  ZFSet.pairSep Clear K (b3FinSubsetsIn V X)

/-- The stages form a set in the model. -/
theorem stages_mem (hk : K ∈ V) (hx : X ∈ V) : stages V K X ∈ V :=
  pairSep_mem (pure_clear 0 1).toDefinablePred hk (b3FinSubsetsIn_mem hx)

/-- A duty can be met by strengthening the condition and enlarging the protections. -/
def Dense (V : Set ZFSet.{u}) [TransitiveModel V] (K X d : ZFSet.{u}) :=
  ∀ p ∈ K, ∀ B ∈ b3FinSubsetsIn V X, Clear p B →
    ∃ q ∈ K, Further q p ∧ ∃ C ∈ b3FinSubsetsIn V X, B ⊆ C ∧ Clear q C ∧ ZFSet.pair q C ∈ d

private def Advance (d x y : ZFSet.{u}) :=
  ∃ p B, x = ZFSet.pair p B ∧ ∃ q C, y = ZFSet.pair q C ∧ Further q p ∧ B ⊆ C ∧ y ∈ d

private theorem advance_def : Definable3 V Advance :=
  (show PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Advance (ρ 0) (ρ 1) (ρ 2) from
    (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 4 ((pure_further 1 3).and
      ((PureDelta0.subset 2 0).and (PureDelta0.mem 6 4))))).of_iff
      fun _ ↦ Iff.rfl).toDefinablePred

/-- A directed run with all protections preserved, meeting each duty cofinally. -/
structure Run (V : Set ZFSet.{u}) [TransitiveModel V] (K X D p B Q : ZFSet.{u}) : Prop where
  mem : Q ∈ V
  sub : Q ⊆ K
  start : p ∈ Q
  directed : ∀ a ∈ Q, ∀ b ∈ Q, ∃ c ∈ Q, Further c a ∧ Further c b
  protects : ∀ q ∈ Q, Clear q B
  visits : ∀ d ∈ D, ∀ a ∈ Q, ∃ q ∈ Q, Further q a ∧
    ∃ C ∈ b3FinSubsetsIn V X, ZFSet.pair q C ∈ d ∧ ∀ r ∈ Q, Clear r C

/-- Simultaneous countable fusion. -/
theorem run (hk : K ∈ V) (hx : X ∈ V) (hd : D ∈ V) (hc : IsCountableIn V D) (hi : i ∈ D)
    (hp : p ∈ K) (hb : B ∈ b3FinSubsetsIn V X) (h : Clear p B)
    (ht : ∀ d ∈ D, Dense V K X d) : ∃ Q, Run V K X D p B Q := by
  have h0 : ZFSet.pair p B ∈ stages V K X := pair_mem_sep.mpr ⟨hp, hb, h⟩
  obtain ⟨f, hf, -, r, v, hran, hs, he, ht', hv⟩ :=
    TreePoset.exists_run (stages_mem hk hx) h0 hd hc hi advance_def fun d hd' x h ↦ by
      obtain ⟨a, ha, b, hb, rfl, hf⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨q, hq, hqa, C, hC, hbC, hh, hqC⟩ := ht d hd' a ha b hb hf
      exact ⟨_, pair_mem_sep.mpr ⟨hq, hC, hh⟩, _, _, rfl, _, _, rfl, hqa, hbC, hqC⟩
  choose a ha b hb hr hh using fun n ↦ ZFSet.mem_pairSep.mp (hs n)
  have step (n : ℕ) :
      Further (a (n + 1)) (a n) ∧ b n ⊆ b (n + 1) ∧ ZFSet.pair (a (n + 1)) (b (n + 1)) ∈ v n := by
    have h := ht' n
    rw [hr n, hr (n + 1)] at h
    obtain ⟨_, _, h, _, _, h', hh⟩ := h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact hh
  have mono {i j : ℕ} (hij : i ≤ j) : Further (a j) (a i) ∧ b i ⊆ b j := by
    induction hij with
    | refl => exact ⟨(hh _).refl, fun _ h ↦ h⟩
    | @step j _ ih => exact ⟨(step j).1.trans ih.1, fun _ h ↦ (step j).2.1 (ih.2 h)⟩
  have free (i j : ℕ) : Clear (a i) (b j) := by
    rcases le_total i j with h | h
    · exact (hh j).earlier (mono h).1
    · exact (hh i).mono (mono h).2
  have spec (x) : x ∈ dom (ran f) ↔ ∃ n, x = a n := by
    rw [mem_dom]
    refine ⟨fun ⟨y, h⟩ ↦ ?_, fun ⟨n, h⟩ ↦ ⟨b n, (hran _).mpr ⟨n, by rw [h, hr n]⟩⟩⟩
    obtain ⟨n, he⟩ := (hran _).mp h
    exact ⟨n, (ZFSet.pair_inj.mp (he.trans (hr n))).1⟩
  have mem (n) := (spec (a n)).mpr ⟨n, rfl⟩
  obtain ⟨hp', hb'⟩ := ZFSet.pair_inj.mp (he.symm.trans (hr 0))
  refine ⟨_, ⟨dom_mem (ran_mem hf), ?_, (spec p).mpr ⟨0, hp'⟩, ?_, ?_, ?_⟩⟩
  · intro x hx
    obtain ⟨n, rfl⟩ := (spec _).mp hx
    exact ha n
  · intro x hx y hy
    obtain ⟨i, rfl⟩ := (spec _).mp hx
    obtain ⟨j, rfl⟩ := (spec _).mp hy
    exact ⟨_, mem (max i j), (mono (le_max_left _ _)).1, (mono (le_max_right _ _)).1⟩
  · intro x hx
    obtain ⟨n, rfl⟩ := (spec _).mp hx
    rw [hb']
    exact free n 0
  · intro d hd' x hx
    obtain ⟨m, rfl⟩ := (spec _).mp hx
    obtain ⟨n, hn, rfl⟩ := hv d hd' m
    refine ⟨_, mem (n + 1), (mono (le_trans hn.le (Nat.le_succ _))).1,
      _, hb (n + 1), (step n).2.2, fun y hy ↦ ?_⟩
    obtain ⟨i, rfl⟩ := (spec _).mp hy
    exact free i (n + 1)

end TopologyByExample.Forcing.CaptureMarks
