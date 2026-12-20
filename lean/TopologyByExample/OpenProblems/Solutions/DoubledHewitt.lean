/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.LiphamDoubledWitnesses
import TopologyByExample.Theorems.HewittBaseCondensation

/-!
# A nonclosed retract of a locally arc connected F-space

Double a point of a Hewitt condensation. Each chart is open and locally arc connected,
and folding the twin retracts the space onto the first chart. That chart is strongly
connected and dense, so every continuous real-valued function is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DoubledHewitt

open BaireMiller DoubledPoint LiphamDoubled

private theorem doubled {X : Type} [TopologicalSpace X] [T1Space X] [Nontrivial X]
    [StronglyConnectedSpace X] [PreconnectedSpace X] [LocallyArcConnectedSpace X] (p : X) :
    ¬ClosedRetracts (DoubledPoint X p) ∧ LocallyArcConnectedSpace (DoubledPoint X p) ∧
      ZeroSetFSpace (DoubledPoint X p) := by
  have hd : DenseRange (of : X → DoubledPoint X p) :=
    denseRange_of (not_isOpen_singleton_of_preconnectedSpace p)
  refine ⟨fun hc ↦ ?_, ⟨fun z U hu hz ↦ ?_⟩, ?_⟩
  · have hcl := hc.out (range of) (of ∘ proj) (continuous_of.comp continuous_proj)
      (fun y ↦ ⟨proj y, rfl⟩) (by rintro _ ⟨x, rfl⟩; rfl)
    obtain ⟨x, hx⟩ := hcl.closure_subset (hd twin)
    exact of_ne_twin x hx
  · obtain ⟨f, hf, x, rfl⟩ :
        ∃ f : X → DoubledPoint X p, IsOpenEmbedding f ∧ ∃ x, f x = z := by
      cases z with
      | of x => exact ⟨of, isOpenEmbedding_of, x, rfl⟩
      | twin => exact ⟨twinMap p, isOpenEmbedding_twinMap, p, twinMap_self⟩
    obtain ⟨V, hv, hx, hs, ha⟩ :=
      LocallyArcConnectedSpace.exists_open x _ (hu.preimage hf.continuous) hz
    exact ⟨f '' V, hf.isOpenMap _ hv, ⟨x, hx, rfl⟩, image_subset_iff.mpr hs,
      arcConnectedSpace_of_homeomorph (hf.isEmbedding.homeomorphImage V) ha⟩
  · have : StronglyConnectedSpace (DoubledPoint X p) := by
      refine ⟨fun f x y ↦ ?_⟩
      have he : ⇑f = fun _ ↦ f (of p) :=
        hd.equalizer f.continuous continuous_const <| funext fun t ↦
          StronglyConnectedSpace.apply_eq_apply ⟨f ∘ of, f.continuous.comp continuous_of⟩ t p
      exact (congrFun he x).trans (congrFun he y).symm
    have := stronglyConnected_basicallyDisconnected (X := DoubledPoint X p)
    exact basicallyDisconnected_zeroSetF

/-- TBE-OP-11285 has an affirmative answer. -/
public theorem op11285 : FrontierMined.RankedTriple0108 := by
  let X := HewittBaseCondensation Unit
  have : LocallyInjectivelyPathConnectedSpace X :=
    HewittBaseCondensation.locallyInjectivelyPathConnectedSpace
  let p : X := Classical.arbitrary _
  exact ⟨DoubledPoint X p, inferInstance, doubled p⟩

end TopologyByExample.OpenProblems.Resolved.DoubledHewitt
