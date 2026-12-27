/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Frame.Rank.Boolean
public import TopologyByExample.Forcing.Capture.Frame.Rank.Borel
public import TopologyByExample.Forcing.Capture.Steps.Fan.Centred

/-!
# Preservation of Borel pure truth at one step

A name for a Borel test in the extension has a Borel pure value at every
stem. Countable joins use the rank argument, while the other operations
use just finite pure decisions. No bound on the Borel complexity of the
original name is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m n l f g t A B C D σ α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
open CaptureFan CaptureEvents

variable {G : System V} {T E D F s p q : ZFSet.{u}}

variable {M : CTM.{u}} {L : System M.carrier}

/-- Translation of a literal union of codes to a join of predicates. -/
theorem at_union :
    At (ZFSet.sUnion D) = fun p t ↦ ∃ E ∈ D, At E p t :=
  funext fun _ ↦ funext fun _ ↦ propext ZFSet.mem_sUnion

/-- Pure truth sends names for Borel tests on a finite power back to Borel tests. -/
theorem successor (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hc : TraceCCC M.carrier X) (hl : Limits L X m)
    (he : CaptureEvents.Borel L.poset X m E) (hs : s ∈ finSeqs ZFSet.omega) :
    Test M.carrier X m (Value L (At E) s) := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  have hcc := isSigmaCentredIn_implies_hasCCC _ L.isSigmaCentred
  suffices h : ∀ s ∈ finSeqs ZFSet.omega, Test M.carrier X m (Value L (At E) s) from h _ hs
  refine Named.induction (Q := fun E ↦ ∀ s ∈ finSeqs ZFSet.omega,
    Test M.carrier X m (Value L (At E) s)) he hcc (cylinders_basis hx hv) ?_ ?_ ?_ ?_ ?_
  · intro A ha s hs
    exact (Test.of_borel hx hv (cylinder_borel hx hv ha)).of_iff fun _ _ ↦ (value_const L hs).symm
  · intro D hd F hf ih s hs
    exact ((Test.const hx hv (Chosen L D s)).and (ih s hs) hx hv).of_iff fun _ _ ↦
      (value_mask hf.toCode hd).symm
  · intro F hf ih s hs
    exact ((ih s hs).not hx hv).of_iff fun _ ht' ↦
      (value_opposite ht hf.toCode ht' hs).symm
  · intro C hC hcnt hf ih s hs
    rw [at_union]
    exact value_join hx hm hc hl hC hcnt def_at
      (fun _ hi _ _ h _ _ ha ↦ (hf _ hi).down h ha) ih hs
  · intro F _ he ih s hs
    exact (ih _ hs).of_iff fun _ ht ↦ (value_same he ht).symm

end TopologyByExample.Forcing.CaptureRank
