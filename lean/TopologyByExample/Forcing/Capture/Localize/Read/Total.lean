/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Read.Outside

/-!
# Borel events on the whole forcing

Mask the raw rows on the chosen cone and add the default letters
on its complement. The resulting sequence belongs to the ground
model, and each event is Borel in all interpretations.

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

/-- Add a common Borel event to the rows selected by a given set. -/
theorem add (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hh : H ∈ M.carrier)
    (hb : B ∈ M.carrier) (hz : Z ∈ M.carrier) (he : Borel P X m E)
    (hB : ∀ a ∈ H, Borel P X m (apply B a)) :
    ∃ D ∈ M.carrier, (∀ a ∈ H, Borel P X m (apply D a)) ∧ ∀ a ∈ H, ∀ G : Set ZFSet.{u}, ∀ t,
      Happens (apply D a) G t ↔ Happens (apply B a) G t ∨ a ∈ Z ∧ Happens E G t := by
  have hev := he.mem
  have hv := prod_mem P.P_mem (tuples_mem _ hx _ (trans omega_mem hm))
  have hd : Definable2 M.carrier fun a U ↦ ∀ y ∈ M.carrier,
      y ∈ U ↔ y ∈ apply B a ∨ a ∈ Z ∧ y ∈ E := by zfdef [def_app, app_mem]
  obtain ⟨D, hd, hdf, hh'⟩ := exists_selector_of_definable hh (powersetIn_mem hv) hd (by
    intro a ha
    have h := hB _ ha
    by_cases hz : a ∈ Z
    · have h' := h.or he hx hm
      exact ⟨_, (mem_powersetIn hv).mpr ⟨h'.mem, h'.sub⟩,
        fun _ _ ↦ ZFSet.mem_union.trans (by rw [and_iff_right hz])⟩
    exact ⟨_, (mem_powersetIn hv).mpr ⟨h.mem, h.sub⟩, fun _ _ ↦ by simp [hz]⟩)
  have h (a) (ha : a ∈ H) : apply D a = apply B a ∪ ZFSet.sep (fun _ ↦ a ∈ Z) E := by
    have h₁ := ((mem_powersetIn hv).mp (apply_mem_codomain hdf ha)).1
    have hav := trans hh ha
    have h₂ := union_mem (hB _ ha).mem (sep_mem_of_definable
      (P := fun _ ↦ a ∈ Z) (by zfdef) he.mem)
    apply ZFSet.ext
    intro y
    by_cases hy : y ∈ M.carrier
    · rw [hh' _ ha _ hy, ZFSet.mem_union, ZFSet.mem_sep, @and_comm (y ∈ E)]
    exact iff_of_false (fun h ↦ hy (trans h₁ h)) (fun h ↦ hy (trans h₂ h))
  refine ⟨D, hd, fun a ha ↦ ?_, fun a ha G t ↦ ?_⟩
  · by_cases hz : a ∈ Z
    · have heq : ZFSet.sep (fun _ ↦ a ∈ Z) E = E := ZFSet.ext fun _ ↦
        ZFSet.mem_sep.trans (and_iff_left hz)
      rw [h _ ha, heq]
      exact (hB _ ha).or he hx hm
    have heq : ZFSet.sep (fun _ ↦ a ∈ Z) E = ∅ := ZFSet.ext fun _ ↦ by simp [hz]
    rw [h _ ha, heq, show apply B a ∪ ∅ = apply B a from ZFSet.ext fun _ ↦ by simp]
    exact hB _ ha
  rw [h _ ha, happens_or]
  refine or_congr Iff.rfl ⟨fun ⟨p, hp, h⟩ ↦ ?_, fun ⟨hz, p, hp, h⟩ ↦ ?_⟩
  · exact ⟨(ZFSet.mem_sep.mp h).2, p, hp, (ZFSet.mem_sep.mp h).1⟩
  exact ⟨p, hp, ZFSet.mem_sep.mpr ⟨h, hz⟩⟩

end TopologyByExample.Forcing.CaptureRead
