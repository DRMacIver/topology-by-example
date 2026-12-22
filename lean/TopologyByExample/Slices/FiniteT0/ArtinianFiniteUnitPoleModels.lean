/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleBody

/-!
# Moving marks on pairs of poles

If an abelian action must fix all unmarked points, either the two
poles themselves are the whole moving set, or the added leaves over
them must move as well. In the latter case choose the dimension-free
leaf operation and optionally a product to remove the cuts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Moving FrameOrder

/-- Only the fixed-point property of the source is left unspecified
among the coordinates of the underlying target. -/
def unpack (w : ℕ) (f : Bool) : Slices.Row 32 :=
  fun i ↦ if i = 19 then f else w.testBit i

/-- Compare the coordinates at both possible fixed-point values. -/
abbrev Matches (t : Target) (w : ℕ) (p : Bool) :=
  t.pointed = p ∧ ∀ (f : Bool) (i : Fin 32), t.row f i = unpack w f i

/-- A quotient with a motion moving all singleton fibres, with prescribed
pointed contractions, semiregularity, isolation, D-space, cut points and
commutation. There is a closed point and collectionwise Hausdorffness fails. -/
def Output (w : ℕ) (p s a d c l : Bool) : Prop :=
  ∃ f : Bool, Moving.Model (unpack w f) p s (a = true) True False (d = true) (c = true) (l = true)

/-- The same tests expressed in terms of a target. -/
def Emits (t : Target) (s a d c l : Bool) : Prop :=
  ∃ f : Bool, Moving.Model (t.row f) t.pointed s (a = true) True False (d = true)
    (c = true) (l = true)

variable {s a d c l p : Bool} {w : ℕ} {t : Target}

theorem Emits.output (h : Emits t s a d c l) (ht : Matches t w p) : Output w p s a d c l := by
  obtain ⟨f, h⟩ := h
  have e : t.row f = unpack w f := funext (ht.2 f)
  exact ⟨f, e ▸ ht.1 ▸ h⟩

/-- Initial data for one moving connected component or two disjoint ones. -/
def Prepared (t : Target) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X) (_ : Topology.IsUpperSet X)
    (_ : Finite X) (P : X → Prop), Fits X t ∧ Nonempty (Action P True) ∧
      Marks P False True False True ∧ NoBeat X ∧ ¬ Cuts P

theorem connected (k : Kind) : Prepared k.target := by
  obtain ⟨X, _, _, _, h, -⟩ := prepare k 0
  exact ⟨Suspension X, inferInstance, inferInstance, inferInstance, inferInstance, IsMin,
    h.fits, ⟨h.action⟩, minima, h.noBeatSuspension, no_cuts⟩

/-- Remove the control requirement on the unmarked points if desired. -/
def relax {X : Type} [PartialOrder X] {P : X → Prop} {L : Prop}
    (e : Action P True) : Action P L where
  e := e.e
  order := e.order
  twice := e.twice
  keep := e.keep
  move := e.move
  support _ := e.support trivial
  orbit _ := e.orbit trivial

theorem Prepared.realize (h : Prepared t) (hc : c = true → t.connected = true)
    (hl : l = true → a = false → s = false ∧ c = false) : Emits t s a true c l := by
  obtain ⟨X, _, _, _, _, P, h, ⟨e⟩, hm, hb, hn⟩ := h
  have : T0Space X := t0Space_of_isUpperSet
  obtain ⟨f, hf⟩ := h.body
  have hd : (true = true) = True := propext (iff_true_intro rfl)
  refine ⟨f, ?_⟩
  rw [hd]
  by_cases k : l = true → a = true
  · exact hf.leaves (relax e) hm False.elim (fun _ ↦ hb) k hc s
  push Not at k
  have ha : a = false := by simpa using k.2
  obtain ⟨hs, hc⟩ := hl k.1 ha
  rw [hs, hc, ha, show (false = true) = False from propext (iff_false_intro Bool.false_ne_true)]
  exact hf.model (relax e) hm (iff_false_intro hn)

/-- The connected recipe. -/
theorem connectedWord (k : Kind)
    (h : Matches k.target w p ∧ (l = true → a = false → s = false ∧ c = false)) :
    Output w p s a true c l :=
  ((connected k).realize (fun _ ↦ rfl) h.2).output h.1

end TopologyByExample.FinitePoset.Extended.Poles
