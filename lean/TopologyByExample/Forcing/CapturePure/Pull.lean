/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePure.Slice

/-!
# Passing an event at a successor to the forcing of trees at the last coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c U ξ e : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G H K : Set ZFSet.{u}} {I : C.Iter f (insert j j)}

namespace Link

variable (L : Link I m U X)

/-- A tree condition is below the last tree of a condition witnessing the event. -/
def PullAt (hG : IsGeneric I.prev.poset G) (E a t : ZFSet.{u}) :=
  ∃ p ∈ (remaining I hG).P, At E p t ∧ (L.system hG).poset.Le a (lastTree G X j p)

/-- The predicate defining the event on tree conditions belongs to the prefix extension. -/
theorem pullAt_def (hG : IsGeneric I.prev.poset G) (hE : E ∈ M.carrier) :
    Definable2 (M.extend _ hG).carrier (L.PullAt hG E) := by
  let V := (M.extend _ hG).carrier
  have he : E ∈ V := subset_genericExtension _ hG.one_mem hE
  have hp := (remaining I hG).P_mem
  have hq := (L.system hG).poset.P_mem
  have h : Definable2 V (fun a t ↦ ∃ p ∈ (remaining I hG).P, At E p t ∧
      ∃ b ∈ (L.system hG).poset.P, (p ∈ (remaining I hG).P ∧ b = lastTree G X j p) ∧
        (L.system hG).poset.Le a b) := by
    zfdef [L.graph hG, le_def (L.system hG).poset, def_at]
  refine h.of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨p, hp, ha, b, -, ⟨-, rfl⟩, hl⟩
    exact ⟨p, hp, ha, hl⟩
  rintro ⟨p, hp, ha, hl⟩
  exact ⟨p, hp, ha, _, hl.mem_right, ⟨hp, rfl⟩, hl⟩

/-- The event on the last forcing, over a fixed prefix generic. -/
def pull (hG : IsGeneric I.prev.poset G) (T E : ZFSet.{u}) :=
  ZFSet.pairSep (L.PullAt hG E) (L.system hG).poset.P T

/-- Reading the pullback by a condition. -/
theorem at_pull (hG : IsGeneric I.prev.poset G) :
    At (L.pull hG T E) a t ↔ a ∈ (L.system hG).poset.P ∧ t ∈ T ∧ L.PullAt hG E a t :=
  Filling.pair_mem_pairSep

/-- The pullback is open. -/
theorem pull_code (hG : IsGeneric I.prev.poset G) (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) :
    Code (L.system hG).poset T (L.pull hG T E) := by
  refine Code.of_pred (subset_genericExtension _ hG.one_mem hT) (L.pullAt_def hG hE) ?_
  rintro _ - _ - h _ - ⟨p, hp, ha, hl⟩
  exact ⟨p, hp, ha, h.trans hl⟩

/-- Interpretation of the pulled event is interpretation at the assembled generic. -/
theorem happens_pull (hG : IsGeneric I.prev.poset G) (hK : IsGeneric (L.system hG).poset K)
    (ht : t ∈ T) :
    Happens (L.pull hG T E) K t ↔ Happens E (L.assemble hG K) t := by
  constructor
  · rintro ⟨a, ha, he⟩
    obtain ⟨-, -, p, hp, h, hl⟩ := (L.at_pull hG).mp he
    exact ⟨p, ⟨hp, hK.upward ha hl.mem_right hl⟩, h⟩
  rintro ⟨p, ⟨hp, h⟩, ha⟩
  have hh := hK.subset h
  exact ⟨_, h, (L.at_pull hG).mpr ⟨hh, ht, p, hp, ha, .refl hh⟩⟩

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
