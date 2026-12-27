/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpSeparable
public import TopologyByExample.Theorems.ParacompactRealcompactness
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Realcompactness from countable tightness of the domain

A real-convergent ultrafilter on the function space has a pointwise
limit. The limits on countable restrictions are continuous. Countable
tightness ensures that the full limit is continuous too.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable subspaces detect continuity on a domain of countable tightness. -/
theorem continuous_on_countable [CountablyTightSpace X] {f : X → Y}
    (h : ∀ C : Set X, C.Countable → Continuous fun x : C ↦ f x.val) :
    Continuous f := by
  refine continuous_iff_isClosed.mpr fun P hp ↦ isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨C, hs, hc, hh⟩ := CountablyTightSpace.out (f ⁻¹' P) x hx
  let R := insert x C
  have hxR : (⟨x, mem_insert _ _⟩ : R) ∈ closure (((↑) : R → X) ⁻¹' C) := by
    rw [closure_subtype]
    have hh' : C ⊆ ((↑) : R → X) '' (((↑) : R → X) ⁻¹' C) :=
      fun y hy ↦ ⟨⟨y, mem_insert_of_mem x hy⟩, hy, rfl⟩
    exact closure_mono hh' hh
  have hcl := hp.preimage (h R (hc.insert x))
  have hsub : (((↑) : R → X) ⁻¹' C) ⊆ (fun y : R ↦ f y.val) ⁻¹' P :=
    fun _ hy ↦ hs hy
  exact closure_minimal hsub hcl hxR

private theorem limit_continuous [CountablyTightSpace X]
    [T35Space Y] [SecondCountableTopology Y]
    {F : Ultrafilter (PointwiseFunctionSpace X Y)}
    (hF : RealConvergent (F : Filter (PointwiseFunctionSpace X Y)))
    {f : X → Y} (hf : ∀ x, Tendsto (fun g : PointwiseFunctionSpace X Y ↦ g.toFun x)
      (F : Filter (PointwiseFunctionSpace X Y)) (𝓝 (f x))) : Continuous f := by
  apply continuous_on_countable
  intro C hc
  have := hc.to_subtype
  have : SecondCountableTopology (PointwiseFunctionSpace C Y) :=
    isEmbedding_toFun.isInducing.secondCountableTopology
  have := t1Space (X := C) (Y := Y) inferInstance
  have := completelyRegularSpace (X := C) (Y := Y) inferInstance
  have : RealcompactSpace (PointwiseFunctionSpace C Y) := realcompactSpace_of_lindelofSpace
  let i : C(C, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨g, hg⟩ := hF.exists_tendsto_of_realcompactSpace
    (continuous_precomp (Y := Y) i)
  have he : (fun x : C ↦ f x.val) = g.toFun := by
    funext x
    exact tendsto_nhds_unique (hf x.val) ((continuous_eval x).continuousAt.tendsto.comp hg)
  rw [he]
  exact g.toContinuousMap.continuous

/-- Realcompactness for arbitrary pointwise maps from a countably tight
domain to a second countable Tychonoff target. -/
theorem realcompact_transfer (hx : CountablyTightSpace X) (hr : CompletelyRegularSpace Y)
    (ht : T1Space Y) (hy : SecondCountableTopology Y) :
    RealcompactSpace (PointwiseFunctionSpace X Y) := by
  have : T35Space Y := ⟨⟩
  have : RealcompactSpace Y := realcompactSpace_of_lindelofSpace
  have : T35Space (PointwiseFunctionSpace X Y) := by
    have := t1Space (X := X) ht
    have := completelyRegularSpace (X := X) hr
    exact ⟨⟩
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  choose f hf using fun x : X ↦
    hF.exists_tendsto_of_realcompactSpace (continuous_eval (Y := Y) x)
  let g : PointwiseFunctionSpace X Y := ⟨⟨f, limit_continuous hF hf⟩⟩
  refine ⟨g, ?_⟩
  have h : Tendsto id (F : Filter (PointwiseFunctionSpace X Y)) (𝓝 g) :=
    isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr hf)
  exact tendsto_id'.mp h

end TopologyByExample.PrueferFunction
