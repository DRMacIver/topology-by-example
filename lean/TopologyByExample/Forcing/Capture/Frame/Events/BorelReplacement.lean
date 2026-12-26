/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Replacement
public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Frame.Start.Borel

/-!
# Replacement rules for all Borel tests of a given arity

The assertion in all generic extensions can be checked on names using
only old sets of constants and old sets of exclusions. When countable
subsets of old sets stay fixed the assertion is absolute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier} {X m E : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- All Borel tests in a given power admit replacements according to the rule. -/
def BorelReplacement (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ B ∈ borel V X m, Replaces V X R B

/-- If countable subsets of old sets do not change then the assertion is absolute. -/
theorem BorelReplacement.fixed (h : FixedCounts V W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    BorelReplacement W X m R ↔ BorelReplacement V X m R := by
  unfold BorelReplacement Replaces
  rw [h.borel_eq hx hm, h.countable_subsets hx]

/-- A criterion for replacements on all Borel tests in all generic extensions. -/
theorem Replacement.borel_iff_uniform (hr : Replacement M.carrier R) (hc : HasCCC M.carrier P)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) :
    (∀ G, ∀ hg : IsGeneric P G, BorelReplacement (M.extend _ hg).carrier X m R) ↔
      ∀ E, Borel P X m E → ∃ D ∈ cntSubsetsIn M.carrier X,
        ∀ p ∈ P.P, Replies P X (tuples M.carrier X m) E R D p := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  constructor
  · intro h E he
    exact hr.uniform hc hx ht he.toCode fun _ hg ↦ h _ hg _ (((borel_iff hx hm).mp he).2 _ hg)
  intro h G hg B hb
  obtain ⟨E, he, rfl⟩ := borel_name hc hg hx hm hb
  obtain ⟨D, hd, hh⟩ := h _ he
  exact hr.of_uniform hc hx ht he.toCode hd hh hg

end TopologyByExample.Forcing.CaptureEvents
