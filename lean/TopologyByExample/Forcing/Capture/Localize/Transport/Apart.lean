/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Cone

/-!
# A ground sequence of disjoint Borel events

After restricting the rows to the common cone, the events are Borel
and disjoint independently of the filter. On the original filter their
interpretations are unchanged.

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

/-- A sequence with disjoint witnesses at every condition. -/
structure Apart (P : ForcingPoset M.carrier) (X m g : ZFSet.{u}) : Prop where
  mem : g ∈ M.carrier
  test : ∀ α ∈ aleph1In M.carrier, Borel P X m (apply g α)
  disjoint : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ p ∈ P.P,
    ∀ t ∈ tuples M.carrier X m, At (apply g α) p t → At (apply g β) p t → α = β

/-- The rows of a sequence on the common cone form a sequence with disjoint witnesses. -/
theorem Separated.name (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hH : IsGeneric P H) (h : Separated (M.extend _ hH).carrier X m f) :
    ∃ g, Apart P X m g ∧ ∀ α ∈ aleph1In M.carrier,
      eval (tuples M.carrier X m) (apply g α) H = apply f α := by
  obtain ⟨J, hj, he⟩ := h.read hc hx hm hH
  obtain ⟨p, hp, hh⟩ := h.cone hc hx hm hH hj he
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hrow (α) (hα : α ∈ aleph1In M.carrier) :=
    row_code ht hj (trans aleph1In_mem hα)
  obtain ⟨g, hg, heq⟩ := masked_rows aleph1In_mem ht hj (hH.subset hp)
  refine ⟨_, ⟨hg, fun α hα ↦ ?_, fun α hα β hβ q hq t ht h₁ h₂ ↦ ?_⟩, fun α hα ↦ ?_⟩
  · rw [heq _ hα]
    exact borel_mask hc hx hm (hrow _ hα) (hH.subset hp) fun _ hq hqp ↦
      (hh _ hq hqp).1 _ hα
  · rw [heq _ hα, at_mask (hrow _ hα), at_row hj] at h₁
    rw [heq _ hβ, at_mask (hrow _ hβ), at_row hj] at h₂
    exact (hh _ hq (ZFSet.mem_sep.mp h₁.1).2).2 _ hα _ hβ _ ht h₁.2 h₂.2
  rw [heq _ hα, mask_eq hH hp (hrow _ hα), he _ hα]

/-- Two compatible conditions cannot force the same tuple into different rows. -/
theorem Apart.unique (h : Apart P X m g) (hα : α ∈ aleph1In M.carrier)
    (hβ : β ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m) (hc : P.Compat p q)
    (hp : CaptureEvents.Forces P (apply g α) p t) (hq : CaptureEvents.Forces P (apply g β) q t) :
    α = β := by
  obtain ⟨r, hr, hrp, hrq⟩ := hc
  obtain ⟨s, hs, hsr, hsa⟩ := hp _ hr hrp
  obtain ⟨u, hu, hus, hub⟩ := hq _ hs (hsr.trans hrq)
  exact h.disjoint _ hα _ hβ _ hu _ ht ((h.test _ hα).down hus hsa) hub

end TopologyByExample.Forcing.CaptureTransport
