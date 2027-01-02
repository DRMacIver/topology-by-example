/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Category.LightProfinite.Sequence
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.Condensed.LightComparison

/-!
# Sequential and compact metrizable tests for light condensed isomorphisms

A light condensed isomorphism induced by a continuous map gives unique lifts for maps
from every sequential space. The one-point compactification of the discrete natural
numbers tests convergence to each specified limit, including in non-Hausdorff targets.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open CategoryTheory TopologicalSpace

namespace TopologyByExample.CondensedTopology.Light

universe u v

variable {Y X : Type u} [TopologicalSpace Y] [TopologicalSpace X]

/-- Light profinite probes detect sequential continuity at any universe of tests. -/
theorem seqContinuous_iff (g : X → Y) :
    SeqContinuous g ↔
      ∀ (K : LightProfinite.{v}) (f : C(K, X)), Continuous (g ∘ f) := by
  constructor
  · intro h K f
    exact SeqContinuous.continuous fun _ _ hlim ↦ h (f.continuous.seqContinuous hlim)
  · intro h a x ha
    have : TotallyDisconnectedSpace (ULift.{v} (OnePoint ℕ)) :=
      Homeomorph.ulift.symm.totallyDisconnectedSpace
    have : SecondCountableTopology (ULift.{v} (OnePoint ℕ)) :=
      Topology.IsEmbedding.uliftDown.secondCountableTopology
    let f := OnePoint.continuousMapMkNat a x ha
    have hg := h (LightProfinite.of (ULift.{v} (OnePoint ℕ)))
      ⟨f ∘ ULift.down, f.continuous.comp continuous_uliftDown⟩
    exact (OnePoint.continuous_iff_from_nat (g ∘ f)).mp (hg.comp continuous_uliftUp)

/-- The test on a point makes the original continuous map bijective. -/
theorem bijective_of_isIso (e : C(Y, X))
    (h : IsIso (topCatToLightCondSet.map (TopCat.ofHom e))) : Function.Bijective e := by
  have hp := (isIso_iff e).mp h (LightProfinite.of PUnit.{u + 1})
  constructor
  · intro y z hyz
    have heq : e.comp (ContinuousMap.const PUnit.{u + 1} y) =
        e.comp (ContinuousMap.const _ z) := ContinuousMap.ext fun _ ↦ hyz
    exact DFunLike.congr_fun (hp.1 heq) PUnit.unit
  · intro x
    obtain ⟨f, hf⟩ := hp.2 (ContinuousMap.const _ x)
    exact ⟨f PUnit.unit, DFunLike.congr_fun hf PUnit.unit⟩

/-- The inverse function of a continuous bijection is sequentially continuous exactly
when the map induces a light condensed isomorphism. -/
theorem isIso_iff_seqContinuous_symm (e : Y ≃ X) (he : Continuous e) :
    IsIso (topCatToLightCondSet.map (TopCat.ofHom (⟨e, he⟩ : C(Y, X)))) ↔
      SeqContinuous e.symm := by
  rw [seqContinuous_iff.{u, u}]
  constructor
  · intro h K f
    obtain ⟨g, hg⟩ := ((isIso_iff (⟨e, he⟩ : C(Y, X))).mp h K).2 f
    rw [← hg]
    exact g.continuous.congr fun x ↦ (e.symm_apply_apply (g x)).symm
  · intro h
    exact (isoOfLift e he h).isIso_hom

/-- Unique lifting of light profinite probes implies unique lifting of all sequential probes,
even in a different universe. -/
theorem bijective_comp_of_sequential (e : C(Y, X))
    (h : IsIso (topCatToLightCondSet.map (TopCat.ofHom e)))
    (K : Type v) [TopologicalSpace K] [SequentialSpace K] :
    Function.Bijective (fun f : C(K, Y) ↦ e.comp f) := by
  let b := Equiv.ofBijective e (bijective_of_isIso e h)
  have hb := (isIso_iff_seqContinuous_symm b e.continuous).mp h
  constructor
  · intro f g hfg
    exact ContinuousMap.ext fun k ↦ b.injective (DFunLike.congr_fun hfg k)
  · intro f
    have hf : Continuous (b.symm ∘ f) :=
      SeqContinuous.continuous fun _ _ hlim ↦ hb (f.continuous.seqContinuous hlim)
    exact ⟨⟨_, hf⟩, ContinuousMap.ext fun k ↦ b.apply_symm_apply (f k)⟩

/-- Compact metrizable tests give the same criterion as light profinite tests. -/
theorem isIso_iff_compact_metrizable (e : C(Y, X)) :
    IsIso (topCatToLightCondSet.map (TopCat.ofHom e)) ↔
      ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [MetrizableSpace K],
        Function.Bijective (fun f : C(K, Y) ↦ e.comp f) := by
  constructor
  · intro h K _ _ _
    exact bijective_comp_of_sequential e h K
  · intro h
    exact (isIso_iff e).mpr fun K ↦ h K

end TopologyByExample.CondensedTopology.Light
