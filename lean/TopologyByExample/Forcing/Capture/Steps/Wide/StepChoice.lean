/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.StepFormula
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Mix
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideRows

/-!
# Choosing and recovering a guide table

The choice of forcing is local to each intermediate model. It suffices
to present a cover with nonempty guides of size at most the continuum.
The maximum principle and enumeration of names turn those local choices
into a single row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns


open CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D W : ZFSet.{u}}

/-- A cover whose guides are nonempty and small enough to enumerate. -/
structure SmallCover (V : Set ZFSet.{u}) [TransitiveModel V] (D W : ZFSet.{u}) : Prop where
  /-- The covered poset may vary with the model. -/
  order : ∃ Q : ForcingPoset V, GuideCover Q D W
  /-- Each guide has an element. -/
  inhabited : ∀ d ∈ D, ∃ p, p ∈ apply W d
  /-- The members of each guide admit real codes. -/
  size : ∀ d ∈ D, HasInjectionIn V (apply W d) (powersetIn V ZFSet.omega)

theorem SmallCover.of_order {Q : ForcingPoset V} (hd : D ∈ V) (hw : W ∈ V)
    (h : GuideCover Q D W) (hi : ∀ d ∈ D, ∃ p, p ∈ apply W d)
    (hs : HasInjectionIn V Q.P (powersetIn V ZFSet.omega)) :
    SmallCover V D W :=
  ⟨⟨Q, h⟩, hi, fun _ hh ↦ h.small hw hh (trans hd hh) hs⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Z i r y : ZFSet.{u}}
  {R : Requirement.{u}}

/-- Smallness in each extension, with the same ground set of indices. -/
def Covers (W : P.Name) : Prop :=
  ∀ H (hh : IsGeneric P H),
    SmallCover (M.extend _ hh).carrier (aleph1In M.carrier) (W.eval hh)

theorem Covers.small {W : P.Name} (h : Covers W) : W.SmallRows (aleph1In M.carrier) :=
  fun d hd H hh ↦ ⟨(h H hh).inhabited d hd, (h H hh).size d hd⟩

/-- Choose an admissible row from a family of local witnesses. -/
theorem choose_row (hc : HasCCC M.carrier P) (hch : CHIn M.carrier)
    (hb : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hz : Z ∈ M.carrier) (hi : i ∈ M.carrier) (hr : Name P r)
    (choose : ∀ H (hh : IsGeneric P H), ∃ w ∈ (M.extend _ hh).carrier,
      R.test (M.extend _ hh).carrier w Z i (val H r))
    (small : ∀ W : P.Name, Serves R W Z i r → Covers W) :
    ∃ y ∈ M.carrier, y ⊆ triples M.carrier P.P true ∧ PresentsRow R P Z i r y := by
  obtain ⟨W, hW⟩ := R.witness (P.checkName hz) (P.checkName hi) ⟨r, hr.mem, hr.isName⟩
    fun H hh ↦ by
      rw [ForcingPoset.Name.eval_checkName, ForcingPoset.Name.eval_checkName]
      exact choose H hh
  simp only [ForcingPoset.Name.eval_checkName] at hW
  obtain ⟨X, ht⟩ := W.enumeration_aleph1 hc hch hb aleph1In_mem (small W hW).small
  exact ⟨_, row_mem P.P_mem P.le_mem ht.mem true, fun _ h ↦ (ZFSet.mem_sep.mp h).1,
    W, X, hW, ht, rfl⟩

/-- Pass from the syntax of acceptance to the common guide interface. -/
theorem PresentsRow.guides (h : PresentsRow R P Z i r y)
    (small : ∀ W : P.Name, Serves R W Z i r → Covers W) :
    ∃ W : P.Name, ∃ X, Serves R W Z i r ∧ GuideTable P W X true ∧
      W.SmallRows (letters M.carrier true) ∧ y = row M.carrier P.P P.le X true := by
  obtain ⟨W, X, hs, ht, he⟩ := h
  have hc := small W hs
  exact ⟨W, X, hs, ⟨ht, fun H hh ↦ (hc H hh).order⟩, hc.small, he⟩

end TopologyByExample.Forcing.CaptureWide
