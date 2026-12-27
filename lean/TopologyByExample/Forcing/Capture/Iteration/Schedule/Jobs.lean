/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Stage
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Chain
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Calendar
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Stage

/-!
# The generic functions at prediction and coding stages

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

open CaptureFormula

variable {G : Set ZFSet.{u}} {L : Auxiliary.{u}}

/-- The iteration requirement imposing the prediction and auxiliary tasks. -/
def jobs (L : Auxiliary.{u}) : Requirement.{u} := ⟨Stage L, stage L⟩

/-- Each such stage uses the same ultrafilter at every node. -/
theorem jobs_ultra {V : Set ZFSet.{u}} [TransitiveModel V]
    (h : (jobs L).test V X Z j Y) : Narrow.IsUltra V X := by
  obtain ⟨_, _, _, _, _, _, _, h, _⟩ := h
  obtain ⟨_, _, _, _, _, _, _, _, _, h⟩ := h
  exact h.1

/-- The filter on trees is generic for the ordinary fixed-ultrafilter forcing. -/
theorem Built.at_constant (B : C.Built (jobs L) Z d f i)
    (hG : IsGeneric B.iter.poset G) (hj : j ∈ i) :
    let N := B.iter.before hG hj
    ∃ U, ∃ hU : U ∈ N.carrier, ∃ hu : Narrow.IsUltra N.carrier U,
      Stage L N.carrier U Z j (val (C.project j G) (apply d j)) ∧
        ∃ K, ∃ hK : IsGeneric (CaptureFan.poset hU hu) K,
          (N.extend _ hK).carrier ⊆ (M.extend _ hG).carrier := by
  obtain ⟨U, hU, hf, h, he⟩ := B.at_fan hG hj
  have hu := jobs_ultra h
  rw [family_const hU hf hu] at he
  exact ⟨_, hU, hu, h, he⟩

/-- At a scheduled subset, extract the filter and its generic branch. -/
theorem Built.scheduled (B : C.Built (jobs L) Z d f C.κ)
    (hκ : C.κ = aleph2In M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hG : IsGeneric B.iter.poset G) (K : C.Calendar T d)
    (hY : Y ∈ (M.extend _ hG).carrier) (hs : Y ⊆ T) :
    ∃ j, ∃ hj : j ∈ C.κ, let N := B.iter.before hG hj
      ∃ U, ∃ hU : U ∈ N.carrier, ∃ hu : Narrow.IsUltra N.carrier U,
        Stage L N.carrier U Z j Y ∧
          ∃ H, ∃ hH : IsGeneric (CaptureFan.poset hU hu) H,
            (N.extend _ hH).carrier ⊆ (M.extend _ hG).carrier := by
  have h₀ : (∅ : ZFSet.{u}) ∈ C.κ := hκ.symm ▸ omega_subset_alephNatIn 2 ZFSet.omega_zero
  obtain ⟨j, hj, -, he⟩ := K.exhaust B.iter hκ (B.iter.ccc hc) hG hY hs _ h₀
  refine ⟨j, hj, ?_⟩
  rw [← he]
  exact B.at_constant hG hj

end Plan

end TopologyByExample.Forcing.CaptureIteration
