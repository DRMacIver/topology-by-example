/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Subtree

/-!
# The obstruction to meeting a product dense set

For a tuple at height `β` ask whether the given dense set has a
refinement with marks at most that high which leaves the tuple free.
The obstruction consists of tuples where no such witness is possible
below the current pattern condition.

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

/-- A candidate from the product dense set meets the requirements.
The last argument is the pair of marking and pattern conditions. -/
def Works (L p q β t e : ZFSet.{u}) :=
  ∃ r v, e = ZFSet.pair r v ∧ Further r p ∧ ZFSet.pair q v ∈ L ∧
    ∃ z u, r = ZFSet.pair z u ∧ ∃ b H, u = ZFSet.pair b H ∧ Bound b β ∧ Free t b

/-- A tuple on the indicated level admits a witness. -/
def Admits (L D p q β t : ZFSet.{u}) := ∃ e ∈ D, Works L p q β t e

/-- The height bound is a bounded formula. -/
theorem pure_bound (i j : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Bound (ρ i) (ρ j) :=
  (PureDelta0.ball i (pureDelta0_levLe 0 (j + 1))).of_iff fun _ ↦ Iff.rfl

/-- Belonging to a common level is a bounded formula. -/
theorem pure_level (i j : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Level (ρ i) (ρ j) :=
  (PureDelta0.ball i (pureDelta0_lev 0 (j + 1))).of_iff fun _ ↦ Iff.rfl

/-- The witness predicate uses only bounded quantification. -/
theorem pure_works (L p q β t e : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Works (ρ L) (ρ p) (ρ q) (ρ β) (ρ t) (ρ e) :=
  (PureDelta0.bex_pair e ((pure_further 1 (p + 2)).and
    ((PureDelta0.pair_mem (q + 2) 0 (L + 2)).and
      (.bex_pair 1 (.bex_pair 0 ((pure_bound 1 (β + 6)).and (pureDelta0_free (t + 6) 1))))))).of_iff
    fun _ ↦ Iff.rfl

/-- The existence of a witness uses only bounded quantification. -/
theorem pure_admits (L D p q β t : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Admits (ρ L) (ρ D) (ρ p) (ρ q) (ρ β) (ρ t) :=
  (PureDelta0.bex D (pure_works (L + 1) (p + 1) (q + 1) (β + 1) (t + 1) 0)).of_iff
    fun _ ↦ Iff.rfl

/-- The existence of a witness is first-order. -/
theorem def_admits (P : ForcingPoset V) (hd : D ∈ V) (hp : p ∈ V) :
    Definable3 V (Admits P.le D p) :=
  ((pure_admits 3 4 5 0 1 2).toDefinable3 (M := V) [P.le, D, p]
    (by simp [P.le_mem, hd, hp])).of_iff fun _ _ ↦ Iff.rfl

/-- A witness remains valid on any refinement to a higher level. -/
theorem Admits.raise (h : Admits L D p q β t) (hl : Level t β)
    (hβγ : β ⊆ γ) (hu : u ⊆ nodes V) (hut : Above u t) : Admits L D p q γ u := by
  obtain ⟨e, he, r, v, rfl, hrp, hqv, z, w, rfl, b, H, rfl, hb, ht⟩ := h
  exact ⟨_, he, _, _, rfl, hrp, hqv, _, _, rfl, _, _, rfl, hb.raise hβγ,
    ht.above hb hl hu hut⟩

/-- At the prescribed tuple there is no available witness. -/
def Blocked (P : ForcingPoset V) (D p q β t : ZFSet.{u}) :=
  ∀ r ∈ P.P, P.Le r q → ¬ Admits P.le D p r β t

/-- The conditional obstruction above the initial tuple. -/
def obstruction (P : ForcingPoset V) (D p α s : ZFSet.{u}) :=
  ZFSet.pairSep (fun q z ↦ ∃ β ∈ aleph1In V, ∃ t ∈ fins V, z = ZFSet.pair β t ∧
    α ⊆ β ∧ Level t β ∧ Above t s ∧ Blocked P D p q β t) P.P (space V)

/-- Pointwise description of the obstruction. -/
theorem gives_obstruction :
    Gives (obstruction P D p α s) q β t ↔ q ∈ P.P ∧ β ∈ aleph1In V ∧ t ∈ fins V ∧
      α ⊆ β ∧ Level t β ∧ Above t s ∧ Blocked P D p q β t := by
  rw [Gives, At, obstruction, pair_mem_sep, space, ZFSet.pair_mem_prod]
  refine ⟨fun ⟨hq, ⟨hβ, ht⟩, _, _, _, _, he, hh⟩ ↦ ?_,
    fun ⟨hq, hβ, ht, hh⟩ ↦ ⟨hq, ⟨hβ, ht⟩, _, hβ, _, ht, rfl, hh⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hq, hβ, ht, hh⟩

/-- The obstruction is an open name for a collection of tuples. -/
theorem obstruction_code (P : ForcingPoset V) (hd : D ∈ V) (hp : p ∈ V)
    (hα : α ∈ aleph1In V) (hs : s ∈ fins V) : Code P (space V) (obstruction P D p α s) := by
  have hf := fins_mem (V := V)
  have hw := aleph1In_mem (M := V)
  have hαv := trans hw hα
  have hsv := trans hf hs
  have hv := P.P_mem
  unfold obstruction
  refine Code.of_pred space_mem ?_ ?_
  · unfold Blocked
    zfdef [def_level, def_above, definable_le P, def_admits P hd hp]
  rintro q _ r _ hrq z _ ⟨β, hβ, t, ht, rfl, hle, hl, ha, hh⟩
  exact ⟨β, hβ, t, ht, rfl, hle, hl, ha, fun u hu hur ↦ hh _ hu (hur.trans hrq)⟩

end TopologyByExample.Forcing.CaptureMarks
