/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Borel
public import TopologyByExample.Forcing.Capture.Localize.Transport.Apart
public import TopologyByExample.Forcing.Capture.Localize.Transport.Projection

/-!
# Uniform names for the projected events

Use the open event on patterns consisting of matches to conditions
forcing membership in the original event. Its generic interpretations
agree with the assumed Borel projection. This provides a uniformly
definable choice for each row of any ground sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The open event consisting of matching patterns. -/
def image (P Q : ForcingPoset V) (D : ZFSet.{u} → ZFSet.{u} → Prop) (T E : ZFSet.{u}) :=
  ZFSet.pairSep (fun q t ↦ ∃ p ∈ P.P, CaptureEvents.Forces P E p t ∧ D p q) Q.P T

/-- Membership in the projected event. -/
theorem at_image : At (image P Q D T E) q t ↔ q ∈ Q.P ∧ t ∈ T ∧
    ∃ p ∈ P.P, CaptureEvents.Forces P E p t ∧ D p q :=
  pair_mem_pairSep

/-- Generic truth of the projected event is matching along the filter. -/
theorem happens_image (hG : IsFilter Q G) (ht : t ∈ T) :
    Happens (image P Q D T E) G t ↔
      ∃ p ∈ P.P, CaptureEvents.Forces P E p t ∧ ∃ q ∈ G, D p q := by
  constructor
  · rintro ⟨q, hq, he⟩
    obtain ⟨-, -, p, hp, hh, hd⟩ := at_image.mp he
    exact ⟨_, hp, hh, _, hq, hd⟩
  rintro ⟨p, hp, hh, q, hq, hd⟩
  exact ⟨_, hq, at_image.mpr ⟨hG.subset hq, ht, _, hp, hh, hd⟩⟩

namespace Projection

variable (h : Projection P Q X D)
include h

/-- The image is an open code. -/
theorem image_code (ht : T ∈ M.carrier) (he : E ∈ M.carrier) : Code Q T (image P Q D T E) := by
  have hp := P.P_mem
  refine Code.of_pred ht (by zfdef [h.definable, def_forces P]) ?_
  rintro q - r - hr t - ⟨p, hp, hh, hd⟩
  exact ⟨_, hp, hh, h.down hp hr hd⟩

/-- The image is Borel whenever the original code is. -/
theorem image_borel (hm : m ∈ ZFSet.omega) (he : Borel P X m E) :
    Borel Q X m (image P Q D (tuples M.carrier X m) E) := by
  have ht := tuples_mem _ h.mem _ (trans omega_mem hm)
  obtain ⟨F, hf, hh⟩ := h.project _ hm _ he
  refine Borel.of_happens (h.image_code ht he.mem) h.mem hm fun G hG ↦ ?_
  refine (hf.happens h.mem hm hG).of_iff fun t ht ↦ ?_
  rw [tuples_ext (h.fixed _ hG).sub h.mem hm] at ht
  exact (hh _ hG _ ht).trans (happens_image hG.toIsFilter ht).symm

/-- Projection along a sequence is definable. -/
theorem def_image (ht : T ∈ M.carrier) (hg : g ∈ M.carrier) :
    Definable2 M.carrier fun Y α ↦ Y = image P Q D T (apply g α) := by
  have hp := P.P_mem
  have hq := Q.P_mem
  refine definable_op₁ _ (fun _ hα ↦ (h.image_code ht (app_mem _ hg _ hα)).mem) ?_
  have hd : Definable2 M.carrier fun y α ↦ ∃ q ∈ Q.P, ∃ t ∈ T, y = ZFSet.pair q t ∧
      ∃ p ∈ P.P, CaptureEvents.Forces P (apply g α) p t ∧ D p q := by
    zfdef [def_forces P, def_app, app_mem, h.definable]
  exact hd.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- Disjoint Borel events project to disjoint events in every pattern extension. -/
theorem unique (ha : Apart P X m g) (hG : IsGeneric Q G)
    (hα : α ∈ aleph1In M.carrier) (hβ : β ∈ aleph1In M.carrier)
    (ht : t ∈ tuples M.carrier X m)
    (h₁ : Happens (image P Q D (tuples M.carrier X m) (apply g α)) G t)
    (h₂ : Happens (image P Q D (tuples M.carrier X m) (apply g β)) G t) : α = β := by
  obtain ⟨p, hp, hp', hd⟩ := (happens_image hG.toIsFilter ht).mp h₁
  obtain ⟨q, hq, hq', hd'⟩ := (happens_image hG.toIsFilter ht).mp h₂
  exact ha.unique hα hβ ht (h.compatible hG.toIsFilter hp hq hd hd') hp' hq'

end Projection

end TopologyByExample.Forcing.CaptureTransport
