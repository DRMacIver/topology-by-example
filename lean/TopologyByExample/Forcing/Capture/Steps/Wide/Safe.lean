/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Accurate
public import TopologyByExample.Forcing.Capture.Steps.Wide.Suffix
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Suffix
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Commute

/-!
# Chain conditions in the extensions by the remaining patterns

A prefix is chosen in a smaller ground model. The whole preparation and
the preparation with a generic tail are both closed extensions of that
model, and the prefix is ccc there. This gives both the chain condition
after adding the tail and the converse preservation of countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {i j k f g p q r s t A X Y B E D Z : ZFSet.{u}}

open CaptureIteration CaptureStart

variable {C : Plan M.carrier true} {I : C.Iter f i} {J : C.Iter f j}

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {P : ForcingPoset V}

/-- Descending a chain condition when countability is absolute. -/
theorem down_ccc (h : FixedCounts V W) (hc : HasCCC W (P.lift h.sub)) : HasCCC V P :=
  fun _ ha ht ↦ h.down ha (hc _ (h.sub ha) ht)

/-- The closed presentations needed at a cut. -/
def Prepared (I : C.Iter f i) : Prop :=
  ∃ N : CTM.{u}, ∃ h : ClosedOver N M, ∃ P : ForcingPoset N.carrier,
    I.poset = P.lift h.fixed.sub ∧
      ∀ H (hH : IsGeneric (C.sys.tail I.mem) H), ClosedOver N (M.extend _ hH)

/-- A prepared prefix with the chain condition. -/
structure Safe (I : C.Iter f i) : Prop where
  /-- The closed presentations of the prefix. -/
  prepared : Prepared I
  /-- Its chain condition in the full preparation. -/
  ccc : HasCCC M.carrier I.poset

/-- The remaining patterns add no countable subsets of old sets. -/
theorem Prepared.noNew (h : Prepared I) : NoNewReals.NoNew (C.sys.tail I.mem) := by
  obtain ⟨_, h, _, -, ht⟩ := h
  exact fun _ hH ↦
    (fixed_middle h (ht _ hH) (subset_genericExtension _ hH.one_mem)).old

/-- Countability between the full preparation and the tail extension. -/
theorem Prepared.fixed (h : Prepared I) (hH : IsGeneric (C.sys.tail I.mem) H) :
    FixedCounts M.carrier (M.extend _ hH).carrier :=
  ⟨subset_genericExtension _ hH.one_mem, h.noNew _ hH⟩

/-- The earlier forcing is still ccc with a generic remaining pattern. -/
theorem Safe.stays (h : Safe I) (hH : IsGeneric (C.sys.tail I.mem) H) :
    HasCCC (M.extend _ hH).carrier (I.poset.lift (subset_genericExtension _ hH.one_mem)) := by
  obtain ⟨⟨N, h, P, he, ht⟩, hc⟩ := h
  rw [he] at hc ⊢
  exact (ht _ hH).ccc (down_ccc h.fixed hc)

/-- Conversely the remaining pattern is distributive over the prefix extension. -/
theorem Safe.after (h : Safe I) (hG : IsGeneric I.poset G) :
    NoNewReals.NoNew (M := M.extend _ hG)
      ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem)) :=
  noNew_after h.prepared.noNew (fun _ hH ↦ h.stays hH) hG

end TopologyByExample.Forcing.CaptureWide
