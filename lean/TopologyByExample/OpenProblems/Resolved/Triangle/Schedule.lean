/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Limit
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Scheduling neighborhood decisions

A task asks for a finite neighborhood of one row. A timetable lists all tasks
on each support, assigning them to later stages of the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

open CoverRows (stage slot timetable)

variable {p τ n s f G H q u : ZFSet.{u}}

/-- A finite neighborhood from the given assignment, decided on this square. -/
def Serves (M : Set ZFSet.{u}) [TransitiveModel M] (τ p s : ZFSet.{u}) : Prop :=
  ∃ u ∈ finSubsetsIn M (bits (labels p)),
    ForcesMem (poset M) p (check (poset M).one (pair s u)) τ

theorem serves_def (ht : τ ∈ M) : Definable2 M (Serves M τ) := by
  have hf := definable1_isFiniteIn (M := M)
  have h := definable3_forcesCheckPairMem (poset M) ht
  unfold Serves bits labels left finSubsetsIn
  zfdef [hf, h]

theorem Serves.mono (h : Serves M τ p s) (he : (poset M).Le q p) : Serves M τ q s := by
  obtain ⟨u, hu, hv⟩ := h
  exact ⟨_, fin_mono (bits_mem (lm he.mem_right)) (bits_mem (lm he.mem_left))
    (bits_mono (inc he)) hu, ForcesMem.mono hv he⟩

/-- Decisions can be made for all current rows. -/
def Reaches (M : Set ZFSet.{u}) [TransitiveModel M] (τ p : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSubsetsIn M (labels p), ∃ q ∈ pool M, Extends M q p ∧ Serves M τ q s

/-- All the rows of p have already been served. -/
def Ready (M : Set ZFSet.{u}) [TransitiveModel M] (τ p : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSubsetsIn M (labels p), Serves M τ p s

theorem reaches_def (ht : τ ∈ M) : Definable1 M (Reaches M τ) := by
  have hp := pool_mem M
  have hf := definable1_isFiniteIn (M := M)
  unfold Reaches labels left finSubsetsIn
  zfdef [hf, serves_def ht, extends_def (M := M)]

theorem ready_def (ht : τ ∈ M) : Definable1 M (Ready M τ) := by
  have hf := definable1_isFiniteIn (M := M)
  unfold Ready labels left finSubsetsIn
  zfdef [hf, serves_def ht]

theorem list_rows :
    ∃ G ∈ M, ∀ p ∈ pool M, IsSurjection omega (finSubsetsIn M (labels p)) (apply G p) := by
  have ht := finSubsetsIn_mem (km M)
  have hf := definable1_isFiniteIn (M := M)
  obtain ⟨g, hg, _, hs⟩ := exists_selector_of_definable (pool_mem M) (funsIn_mem omega_mem ht)
    (P := fun p f ↦ IsSurjection omega (finSubsetsIn M (labels p)) f)
    (by unfold IsSurjection finSubsetsIn labels left; zfdef [hf])
    fun p hp ↦ by
      obtain ⟨f, hm, he⟩ := hasSurjectionIn_of_hasInjectionIn
        (finSubsetsIn_mem (lm hp)) omega_mem (empty_mem_finSubsetsIn (lm hp))
        (isCountableIn_finSubsetsIn (lm hp) (small hp))
      refine ⟨f, (mem_funsIn omega_mem ht).mpr ⟨hm, ?_, he.1.2⟩, he⟩
      intro z hz
      obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp (he.1.1 hz)
      exact pair_mem_prod.mpr ⟨hx, fin_mono (lm hp) (km M) (sub hp) hy⟩
  exact ⟨_, hg, hs⟩

/-- The row to consider at stage n. -/
def ask (G H f n : ZFSet.{u}) :=
  apply (apply G (apply f (stage H n))) (slot H n)

/-- Each move extends all earlier moves and serves the specified row, when present. -/
def Move (M : Set ZFSet.{u}) [TransitiveModel M] (τ p G H n f q : ZFSet.{u}) : Prop :=
  Extends M q p ∧ (∀ k ∈ n, Extends M q (apply f k)) ∧
    (stage H n ∈ n → ask G H f n ∈ finSubsetsIn M (labels (apply f (stage H n))) →
      Serves M τ q (ask G H f n))

theorem move_def (ht : τ ∈ M) (hp : p ∈ M) (hg : G ∈ M) (hh : H ∈ M) :
    Definable3 M (Move M τ p G H) := by
  have hf := definable1_isFiniteIn (M := M)
  unfold Move ask finSubsetsIn labels stage slot left right
  zfdef [hf, serves_def ht, extends_def (M := M)]

theorem next_move (hp : p ∈ pool M)
    (h : ∀ q ∈ pool M, Extends M q p → Reaches M τ q)
    (G H : ZFSet.{u}) (hn : n ∈ omega) (hf : IsFunc n (pool M) f)
    (hi : ∀ k ∈ n, Move M τ p G H k (restrict f k) (apply f k)) :
    ∃ q ∈ pool M, Move M τ p G H n f q := by
  have prev : ∃ r, (poset M).Le r p ∧ ∀ k ∈ n, (poset M).Le r (apply f k) := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    cases m with
    | zero => exact ⟨p, (poset M).le_refl _ hp, fun _ h ↦ (notMem_empty _ h).elim⟩
    | succ m =>
      have hlast : zfNat.{u} m ∈ zfNat (m + 1) := mem_insert _ _
      have hh := hi _ hlast
      have hr := apply_mem_codomain hf hlast
      refine ⟨_, le_iff.mpr ⟨hr, hp, hh.1⟩, fun k hk ↦ ?_⟩
      rcases mem_insert_iff.mp hk with rfl | hkm
      · exact (poset M).le_refl _ hr
      have e := hh.2.1 _ hkm
      rw [apply_restrict (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hk) hkm] at e
      exact le_iff.mpr ⟨hr, apply_mem_codomain hf hk, e⟩
  obtain ⟨r, hrp, hr'⟩ := prev
  have hr := hrp.mem_left
  have e := (le_iff.mp hrp).2.2
  by_cases he : stage H n ∈ n ∧ ask G H f n ∈ finSubsetsIn M (labels (apply f (stage H n)))
  case neg => exact ⟨r, hr, e, fun _ hk ↦ (le_iff.mp (hr' _ hk)).2.2,
    fun h₁ h₂ ↦ (he ⟨h₁, h₂⟩).elim⟩
  obtain ⟨q, hq, hqr, hv⟩ := h _ hr e _ (inc_fin (hr' _ he.1) he.2)
  have hl := le_iff.mpr ⟨hq, hr, hqr⟩
  exact ⟨q, hq, (le_iff.mp (hl.trans hrp)).2.2, fun _ hk ↦
    (le_iff.mp (hl.trans (hr' _ hk))).2.2, fun _ _ ↦ hv⟩

end TopologyByExample.Forcing.Triangle
