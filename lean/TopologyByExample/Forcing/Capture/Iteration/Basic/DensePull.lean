/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseMap
public import TopologyByExample.Forcing.Capture.Frame.Events.Code

/-!
# Event codes along a dense map

To test an event on the inverse image of a generic, take the downward
closure of the image of each column. This works also for a code from a
larger forcing restricted to a quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CaptureEvents CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
  {π : ZFSet.{u} → ZFSet.{u}} {i j f T E t a : ZFSet.{u}} {G H : Set ZFSet.{u}}

namespace DenseMap

variable (D : DenseMap P Q π)

/-- The lower closure of the image of an event column. -/
def PullAt (_D : DenseMap P Q π) (E a t : ZFSet.{u}) :=
  ∃ p ∈ P.P, At E p t ∧ Q.Le a (π p)

/-- The relation is definable uniformly in the event. -/
theorem pullAt_def : Definable3 V D.PullAt := by
  have hp := P.P_mem
  have hq := Q.P_mem
  have h : Definable3 V (fun E a t ↦ ∃ p ∈ P.P, At E p t ∧
      ∃ b ∈ Q.P, (p ∈ P.P ∧ b = π p) ∧ Q.Le a b) := by
    zfdef [D.graph, definable_le Q, def_at]
  refine h.of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨p, hp, ha, b, -, ⟨-, rfl⟩, hl⟩
    exact ⟨p, hp, ha, hl⟩
  rintro ⟨p, hp, ha, hl⟩
  exact ⟨p, hp, ha, _, hl.mem_right, ⟨hp, rfl⟩, hl⟩

/-- The event interpreted on the inverse image of the generic. -/
def pull (T E : ZFSet.{u}) :=
  ZFSet.pairSep (D.PullAt E) Q.P T

/-- Reading a pulled event at a condition and parameter. -/
theorem at_pull : At (D.pull T E) a t ↔ a ∈ Q.P ∧ t ∈ T ∧ D.PullAt E a t :=
  Filling.pair_mem_pairSep

/-- No openness assumption is needed on the original relation. -/
theorem pull_code (hT : T ∈ V) (hE : E ∈ V) : Code Q T (D.pull T E) := by
  have hd : Definable2 V (D.PullAt E) := by zfdef [D.pullAt_def]
  refine Code.of_pred hT hd ?_
  rintro _ - _ - h _ - ⟨p, hp, ha, hl⟩
  exact ⟨p, hp, ha, h.trans hl⟩

/-- Truth is preserved by this operation. -/
theorem happens_pull (hH : IsGeneric Q H) (ht : t ∈ T) :
    Happens (D.pull T E) H t ↔ Happens E (D.inverse H) t := by
  constructor
  · rintro ⟨a, ha, he⟩
    obtain ⟨-, -, p, hp, h, hl⟩ := D.at_pull.mp he
    exact ⟨p, ⟨hp, hH.upward ha hl.mem_right hl⟩, h⟩
  rintro ⟨p, ⟨hp, h⟩, ha⟩
  have hh := hH.subset h
  exact ⟨_, h, D.at_pull.mpr ⟨hh, ht, p, hp, ha, .refl hh⟩⟩

/-- The inverse filter gives the same extension. -/
theorem inverse_extension {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (D : DenseMap P Q π) (hH : IsGeneric Q H) :
    (M.extend _ (D.inverse_generic hH)).carrier = (M.extend _ hH).carrier := by
  refine (D.extension (D.inverse_generic hH)).trans ?_
  change genericExtension M.carrier Q.P (D.image (D.inverse H)) = genericExtension M.carrier Q.P H
  rw [D.image_inverse hH]

end DenseMap

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}

/-- The extension from a quotient generic over a fixed prefix is the
extension by that same filter on the longer order. -/
theorem Plan.Iter.from_quotient_extension (J : C.Iter f j) (I : C.Iter f i)
    (hi : i ⊆ j) (hg : IsGeneric I.poset G) (hh : IsGeneric (J.quotient I hg) H) :
    (M.extend _ (J.from_quotient I hi hg hh)).carrier = ((M.extend _ hg).extend _ hh).carrier := by
  have same (G' : Set ZFSet.{u}) (hg' : IsGeneric I.poset G')
      (hh' : IsGeneric (J.quotient I hg') H) (eq : G' = G) :
      ((M.extend _ hg').extend _ hh').carrier = ((M.extend _ hg).extend _ hh).carrier := by
    subst G'
    rfl
  exact (J.quotient_extension I hi (J.from_quotient I hi hg hh)).trans
    (same _ _ _ (J.project_from_quotient I hi hg hh))

end TopologyByExample.Forcing.CaptureIteration
