/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Ladder
public import TopologyByExample.Forcing.Internal.Reachability

/-!
# Mixing a succession of choices in an inverse limit

At a sequence of cuts a label records a pending requirement. A
regular open set at each cut specifies the choices available to a
generic. The transition relation need only offer a possible move
densely below each such choice. The first available label in a
fixed well-order will remove any ambiguity between compatible
conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFlow

open TransitiveModel CaptureMixed

open CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {G J : Set ZFSet.{u}}
  {A C D F H I K L S T X Y Z a b c d e f i j k l p q r s t u v w x y z α β γ δ κ : ZFSet.{u}}
  {U : ℕ → ForcingPoset V} {B : ℕ → ZFSet.{u} → ZFSet.{u}}
  {E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} {m n : ℕ}

/-- Coding of a sequence of binary relations. -/
def Stored (V : Set ZFSet.{u}) (E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∃ F ∈ V, ∀ n x y, triple (zfNat n) x y ∈ F ↔ E n x y

/-- An instruction for making successive choices. -/
structure Scheme (P : ForcingPoset V) (D X : ZFSet.{u}) (U : ℕ → ForcingPoset V)
    (B : ℕ → ZFSet.{u} → ZFSet.{u}) (E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- All labels come from one set. -/
  labels : X ∈ V
  /-- A sequence of complete cuts of the direct union. -/
  early : ∀ n, Earlier (U n) P D
  /-- The cuts increase. -/
  step : ∀ n, Cut (U n) (U (n + 1))
  /-- They are cofinal among earlier cuts. -/
  cofinal : ∀ Q, Earlier Q P D → ∃ n, Cut Q (U n)
  /-- The list of underlying sets is internal. -/
  orders : Series V fun n ↦ (U n).P
  /-- Available choices are recorded in the model. -/
  choices : Stored V fun n x p ↦ x ∈ X ∧ p ∈ B n x
  /-- Permitted moves are recorded in the model. -/
  moves : Stored V fun n x y ↦ x ∈ X ∧ y ∈ X ∧ E n x y
  /-- The available sets are regular open. -/
  value : ∀ n, ∀ x ∈ X, Value (U n) (B n x)
  /-- Every condition allowing a choice can be extended at the next cut. -/
  advance : ∀ n, ∀ x ∈ X, ∀ p ∈ B n x,
    ∃ y ∈ X, E n x y ∧ ∃ q ∈ B (n + 1) y, P.Le q p

/-- An ordering of all the labels, recorded in the model. -/
structure Ranking (V : Set ZFSet.{u}) (X f : ZFSet.{u}) : Prop where
  /-- The ordering is internal. -/
  mem : f ∈ V
  /-- The labels have distinct ordinal ranks. -/
  inj : ∃ α, ZFSet.IsOrdinal α ∧ IsInjection X α f

/-- Choose ordinal ranks. -/
theorem ranking (hx : X ∈ V) : ∃ f, Ranking V X f := by
  obtain ⟨α, _, ho, f, hf, hi⟩ := exists_ordinal_hasInjectionIn hx
  exact ⟨_, hf, _, ho, hi⟩

omit [TransitiveModel V] in
/-- Trichotomy of the chosen ranks. -/
theorem Ranking.compare (h : Ranking V X f) (hx : x ∈ X) (hy : y ∈ X) :
    apply f x ∈ apply f y ∨ x = y ∨ apply f y ∈ apply f x := by
  obtain ⟨α, ho, hi⟩ := h.inj
  exact ((ho.mem (apply_mem_codomain hi.1 hx)).mem_trichotomous
    (ho.mem (apply_mem_codomain hi.1 hy))).imp_right (Or.imp_left (hi.apply_inj hx hy))

/-- A legal move which excludes all earlier alternatives. -/
def Arrow (P : ForcingPoset V) (X : ZFSet.{u}) (B : ℕ → ZFSet.{u} → ZFSet.{u})
    (E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop) (f : ZFSet.{u}) (n : ℕ)
    (x p y q : ZFSet.{u}) :=
  x ∈ X ∧ y ∈ X ∧ E n x y ∧ q ∈ B (n + 1) y ∧ P.Le q p ∧
    ∀ z ∈ X, E n x z → apply f z ∈ apply f y → ¬Over P q (B (n + 1) z)

/-- An admissible successor exists below any strengthening at the current cut. -/
theorem Scheme.arrow (h : Scheme P D X U B E) (f : ZFSet.{u}) (hx : x ∈ X)
    (hp : p ∈ B n x) (hr : (U n).Le r p) :
    ∃ y q, Arrow P X B E f n x p y q ∧ P.Le q r := by
  let Good y := y ∈ X ∧ E n x y ∧ ∃ q ∈ B (n + 1) y, P.Le q r
  let R : Set Ordinal.{u} := {o | ∃ y, Good y ∧ o = (apply f y).rank}
  obtain ⟨y, hy⟩ : ∃ y, Good y := h.advance n x hx r ((h.value n x hx).down hr hp)
  have hn : R.Nonempty := ⟨_, y, hy, rfl⟩
  obtain ⟨a, ⟨ha, he, q, hq, hl⟩, hv⟩ := WellFounded.min_mem
    (wellFounded_lt (α := Ordinal.{u})) R hn
  refine ⟨a, q, ⟨hx, ha, he, hq, hl.trans ((h.early n).mono hr), ?_⟩, hl⟩
  rintro z hz hE hm ⟨v, hb, w, hw, hwq, hwv⟩
  have c := (h.early (n + 1)).toCut
  have hs := (h.step n).sub hr.mem_left
  obtain ⟨s, hs', hsv, hsr⟩ := c.reflect ((h.value _ z hz).sub hb) hs
    ⟨_, hw, hwv, hwq.trans hl⟩
  have hz' : Good z := ⟨hz, hE, _, (h.value _ z hz).down hsv hb, c.mono hsr⟩
  have hlt := ZFSet.rank_lt_of_mem hm
  rw [← hv] at hlt
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R ⟨z, hz', rfl⟩ hlt

end TopologyByExample.Forcing.CaptureFlow
