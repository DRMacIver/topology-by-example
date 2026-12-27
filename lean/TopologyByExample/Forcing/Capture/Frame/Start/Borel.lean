/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Extension
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Capture.Frame.Traces.Sections

/-!
# Borel traces do not change

An extension preserving all countable subsets of old sets cannot add
any members to an old generated σ-algebra. The induction passes back
through a countable union once its family of terms is known to consist
of members of the old algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {T G X m A : ZFSet.{u}} {P : ZFSet.{u} → Prop}

namespace FixedCounts

variable (h : FixedCounts V W)
include h

/-- The same family generates exactly the same σ-algebra in both models. -/
theorem generated_eq (hb : CaptureEvents.Basis V T G) :
    generated W T G = generated V T G := by
  have hw := hb.mono h.sub
  have hv := generated_mem _ hb.domain _ hb.mem
  have hc := generated_closed hb.domain G
  refine ZFSet.ext fun A ↦ ⟨?_, fun ha ↦ hb.extend h.sub ha⟩
  refine hw.induction (P := fun A ↦ A ∈ generated V T G) (fun _ ↦ hb.starts)
    (fun _ _ ↦ hc.compl _) ?_
  intro C hC _ hcnt ih
  have hs : C ⊆ generated V T G := fun _ h ↦ ih _ h
  have hcv := h.old _ hv _ hC hs hcnt
  exact hc.join _ hcv hs (h.down hcv hcnt)

/-- The Borel algebra on a finite power does not change. -/
theorem borel_eq (hx : X ∈ V) (hm : m ∈ ZFSet.omega) : borel W X m = borel V X m := by
  unfold borel
  rw [CaptureEvents.tuples_ext h.sub hx hm, CaptureEvents.cylinders_ext h.sub hx hm]
  exact h.generated_eq (CaptureEvents.cylinders_basis hx (trans omega_mem hm))

/-- Borel measurability of a fixed predicate is absolute. -/
theorem test_iff (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    Test W X m P ↔ Test V X m P := by
  unfold Test
  rw [CaptureEvents.tuples_ext h.sub hx hm, h.borel_eq hx hm]

/-- Positivity is absolute, since both the tuples and the allowed exclusions are. -/
theorem positive_iff (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    Positive W X m A ↔ Positive V X m A := by
  unfold Positive
  rw [CaptureEvents.tuples_ext h.sub hx hm]
  refine ⟨fun hp _ hd hs hc ↦ hp _ (h.sub hd) hs (h.up hc), fun hp D hd hs hc ↦ ?_⟩
  have hv := h.old _ hx _ hd hs hc
  exact hp _ hv hs (h.down hv hc)

/-- The old section witnesses still suffice. -/
theorem sections (hx : X ∈ V) (hs : CaptureTraces.Sections V X) :
    CaptureTraces.Sections W X := by
  intro n hn A ha
  have hmore : more n ∈ ZFSet.omega := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact zfNat_mem_omega (k + 1)
  rw [h.borel_eq hx hmore] at ha
  obtain ⟨D, hd, hd', hc, he⟩ := hs _ hn _ ha
  exact ⟨_, h.sub hd, hd', h.up hc, he⟩

end FixedCounts

end TopologyByExample.Forcing.CaptureStart
