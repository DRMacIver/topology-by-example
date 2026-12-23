/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Chain
public import TopologyByExample.Forcing.CapturePure.Rules

/-!
# Passing a successor event to the forcing of regions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

open CaptureEvents

/-- A region is below the last region of a condition witnessing the event. -/
def PullAt (hG : IsGeneric I.prev.poset G) (E a t : ZFSet.{u}) :=
  ∃ p ∈ (I.quotient I.prev hG).P, At E p t ∧ (B.system hG).poset.Le a (lastRegion M G X j p)

/-- The predicate defining the event on tree conditions belongs to the prefix extension. -/
theorem pullAt_def (hG : IsGeneric I.prev.poset G) (hE : E ∈ M.carrier) :
    Definable2 (M.extend _ hG).carrier (B.PullAt hG E) := by
  let V := (M.extend _ hG).carrier
  have he : E ∈ V := subset_genericExtension _ hG.one_mem hE
  have hp := (I.quotient I.prev hG).P_mem
  have hq := (B.system hG).poset.P_mem
  have h : Definable2 V (fun a t ↦ ∃ p ∈ (I.quotient I.prev hG).P, At E p t ∧
      ∃ b ∈ (B.system hG).poset.P, (p ∈ (I.quotient I.prev hG).P ∧ b = lastRegion M G X j p) ∧
        (B.system hG).poset.Le a b) := by
    zfdef [B.graph hG, le_def (B.system hG).poset, def_at]
  refine h.of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨p, hp, ha, b, -, ⟨-, rfl⟩, hl⟩
    exact ⟨p, hp, ha, hl⟩
  rintro ⟨p, hp, ha, hl⟩
  exact ⟨p, hp, ha, _, hl.mem_right, ⟨hp, rfl⟩, hl⟩

/-- The event on the last forcing, over a fixed prefix generic. -/
def pull (hG : IsGeneric I.prev.poset G) (T E : ZFSet.{u}) :=
  ZFSet.pairSep (B.PullAt hG E) (B.system hG).poset.P T

/-- Reading the pullback by a condition. -/
theorem at_pull (hG : IsGeneric I.prev.poset G) :
    At (B.pull hG T E) a t ↔ a ∈ (B.system hG).poset.P ∧ t ∈ T ∧ B.PullAt hG E a t :=
  Filling.pair_mem_pairSep

/-- The pullback is open. -/
theorem pull_code (hG : IsGeneric I.prev.poset G) (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) :
    Code (B.system hG).poset T (B.pull hG T E) := by
  refine Code.of_pred (subset_genericExtension _ hG.one_mem hT) (B.pullAt_def hG hE) ?_
  rintro _ - _ - h _ - ⟨p, hp, ha, hl⟩
  exact ⟨p, hp, ha, h.trans hl⟩

/-- Interpretation of the pulled event is interpretation at the assembled generic. -/
theorem happens_pull (hG : IsGeneric I.prev.poset G) (hK : IsGeneric (B.system hG).poset K)
    (ht : t ∈ T) :
    Happens (B.pull hG T E) K t ↔ Happens E (B.assemble hG K) t := by
  constructor
  · rintro ⟨a, ha, he⟩
    obtain ⟨-, -, p, hp, h, hl⟩ := (B.at_pull hG).mp he
    exact ⟨p, ⟨hp, hK.upward ha hl.mem_right hl⟩, h⟩
  rintro ⟨p, ⟨hp, h⟩, ha⟩
  have hh := hK.subset h
  exact ⟨_, h, (B.at_pull hG).mpr ⟨hh, ht, p, hp, ha, .refl hh⟩⟩

end Link


end TopologyByExample.Forcing.CaptureBranch
