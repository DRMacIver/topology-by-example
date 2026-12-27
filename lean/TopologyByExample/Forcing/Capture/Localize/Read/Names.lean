/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Names
public import TopologyByExample.Forcing.Capture.Localize.Read.Cone
public import TopologyByExample.Forcing.Capture.Localize.Read.Outside
public import TopologyByExample.Forcing.Capture.Localize.Read.Total
public import TopologyByExample.Forcing.Capture.Localize.Transport.Cone

/-!
# A word name valid in every extension

Mask the individual rows and add the default letters to obtain a
Borel word name which reads the original word on the chosen cone.
This gives the name required by uniform localization arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRead

open TransitiveModel CaptureTraces CaptureLists CaptureVertices
open CaptureTransport CaptureEvents PartitionForcing
open Capture.Trace (Alphabet Budget)
open Filter (atTop)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- Complete a raw code on a cone, adding the default letters outside. -/
theorem complete (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (ha : Alphabet M.carrier Y H) (he : Code P (ZFSet.prod H (tuples M.carrier X m)) E)
    (hp : p ∈ P.P) (hv : ∀ q ∈ P.P, P.Le q p → ValidAt P X m Y H E q) :
    ∃ D, Names P X m H D ∧ ∀ G, IsGeneric P G → p ∈ G → ∀ a ∈ H, ∀ t ∈ tuples M.carrier X m,
      Happens (apply D a) G t ↔ Happens E G (ZFSet.pair a t) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨B, hb, hb'⟩ := masked_rows ha.mem ht he hp
  have hB (a) (ha' : a ∈ H) : Borel P X m (apply B a) := by
    rw [hb' _ ha']
    exact borel_mask hc hx hm (row_code ht he (trans ha.mem ha')) hp
      (fun _ hq hqp ↦ (hv _ hq hqp).1 _ ha')
  obtain ⟨Z, hz, hz'⟩ := defaults ha
  obtain ⟨D, hd, hD, hh⟩ := add hx hm ha.mem hb hz (outside_borel hp hx hm) hB
  have h (G) (hG : IsGeneric P G) (a) (ha' : a ∈ H) (t) (ht' : t ∈ tuples M.carrier X m) :
      Happens (apply D a) G t ↔ (p ∈ G ∧ Happens E G (ZFSet.pair a t)) ∨ a ∈ Z ∧ p ∉ G := by
    rw [hh _ ha', hb' _ ha', masked hG hp (row_code ht he (trans ha.mem ha')),
      happens_row he, outside_iff hG hp ht ht']
  refine ⟨D, ⟨hd, hD, fun G hG t ht' j hj ↦ ?_⟩, fun G hG hp a ha t ht ↦ ?_⟩
  · by_cases hpg : p ∈ G
    · obtain ⟨y, ⟨hy, hy'⟩, hu⟩ := partition ha hx hm he hv hG hpg ht' hj
      refine ⟨y, ⟨hy, (h _ hG _ hy _ ht').mpr (.inl ⟨hpg, hy'⟩)⟩, fun z hz ↦ hu z ⟨hz.1, ?_⟩⟩
      exact (((h _ hG _ hz.1 _ ht').mp hz.2).resolve_right (fun he ↦ he.2 hpg)).2
    obtain ⟨-, -, -, y, -, hy, -⟩ := ((hv _ hp (.refl hp)).2 _ ht' _ hj).1
    obtain ⟨z, ⟨hz, hz'⟩, hu⟩ := hz' j ⟨y, hy⟩
    refine ⟨z, ⟨hz, (h _ hG _ hz _ ht').mpr (.inr ⟨hz', hpg⟩)⟩, fun w hw ↦ hu w ⟨hw.1, ?_⟩⟩
    exact (((h _ hG _ hw.1 _ ht').mp hw.2).resolve_left (fun he ↦ hpg he.1)).1
  rw [h _ hG _ ha _ ht]
  simp [hp]

/-- Every Borel word in a ccc extension has a ground-model name for a Borel
word valid in every generic extension. -/
theorem names (hc : HasCCC M.carrier P) (hG : IsGeneric P G) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (ha : Alphabet M.carrier Y H)
    (hf : Words (M.extend _ hG).carrier X m Y H F) :
    ∃ E, Names P X m H E ∧ ∀ a ∈ H, ∀ t ∈ tuples M.carrier X m,
      Happens (apply E a) G t ↔ a ∈ apply F t := by
  obtain ⟨E, he⟩ := raw hG ha.mem hx hm hf.mem
  obtain ⟨p, hp, hv⟩ := he.valid hc ha hx hm hf
  obtain ⟨D, hd, hh⟩ := complete hc hx hm ha he.code (hG.subset hp) hv
  exact ⟨D, hd, fun _ ha _ ht ↦ (hh _ hG hp _ ha _ ht).trans (he.value _ ha _ ht)⟩

end TopologyByExample.Forcing.CaptureRead
