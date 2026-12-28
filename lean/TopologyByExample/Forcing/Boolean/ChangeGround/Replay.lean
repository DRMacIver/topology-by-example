/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Names
public import TopologyByExample.Forcing.Boolean.ChangeGround.Naturality
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality
public import TopologyByExample.Forcing.Boolean.Equality

/-!
# Replaying names through the comparison

A generic over the new completion restricts to its intersection with
the old ground. Pushing this trace forward recovers the entire filter.
Every old Boolean name is still a valid name, and evaluating it on the
new generic agrees with evaluating it on the old trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q : ForcingPoset M} {s : ZFSet.{u}}

open CompleteEmbedding

variable (h : M ⊆ N) {G H : Set ZFSet.{u}} {τ : ZFSet.{u}}

theorem recompletion_preimage_iff (H : Set ZFSet.{u}) :
    s ∈ (P.recompletion h).preimage H ↔ s ∈ P.positive ∧ s ∈ H := by
  refine ⟨fun ⟨hs, he⟩ => ⟨hs, ?_⟩, fun ⟨hs, he⟩ => ⟨hs, ?_⟩⟩
  · rwa [recompletion_apply (P := P) h hs] at he
  · rwa [recompletion_apply h hs]

theorem recompletion_generic (hh : IsGeneric (P.over h).booleanPoset H) :
    IsGeneric P.booleanPoset ((P.recompletion h).preimage H) :=
  ((P.recompletion h).preimage_isGeneric hh).ground

/-- Pulling a new generic back to old opens is the same as retaining
just those elements of the filter that belong to the original ground. -/
theorem recompletion_trace (hh : IsGeneric (P.over h).booleanPoset H) :
    (P.recompletion h).preimage H = H ∩ M := by
  ext s
  rw [recompletion_preimage_iff h]
  exact ⟨fun ⟨hs, he⟩ => ⟨he, TransitiveModel.trans P.positive_mem hs⟩,
    fun ⟨he, hs⟩ => ⟨(mem_over_positive h).mpr ⟨hh.subset he, hs⟩, he⟩⟩

theorem recompletion_recover (hh : IsGeneric (P.over h).booleanPoset H) :
    (P.recompletion h).push (H ∩ M) = H := by
  rw [← recompletion_trace h hh, (P.recompletion_dense h).push_preimage hh]

theorem recompletion_push (hg : IsGeneric (P.over h) G) :
    (P.recompletion h).preimage ((P.over h).booleanEmbedding.push G) =
      P.booleanEmbedding.push G := by
  ext s
  rw [recompletion_preimage_iff h]
  constructor
  · rintro ⟨hs, he⟩
    exact (mem_boolean_push hg.ground hs).mpr ((mem_boolean_push hg (over_positive h hs)).mp he)
  · intro he
    have hs : s ∈ P.positive := (P.booleanEmbedding_dense.push_isGeneric hg.ground).subset he
    exact ⟨hs, (mem_boolean_push hg (over_positive h hs)).mpr
      ((mem_boolean_push hg.ground hs).mp he)⟩

theorem recompletion_mapName (ht : IsName P.booleanPoset.P τ) :
    (P.recompletion h).mapName τ = τ :=
  (P.recompletion h).mapName_fixed (fun _ hs => recompletion_apply (P := P) h hs) ht

theorem recompletion_isName (ht : IsName P.booleanPoset.P τ) :
    IsName (P.over h).booleanPoset.P τ :=
  recompletion_mapName h ht ▸ (P.recompletion h).isName_mapName ht

theorem recompletion_val (ht : IsName P.booleanPoset.P τ) (H : Set ZFSet.{u}) :
    val H τ = val ((P.recompletion h).preimage H) τ := by
  rw [← (P.recompletion h).val_mapName ht, recompletion_mapName h ht]

/-- Re-evaluating any old Boolean name on the new generic uses only its trace. -/
theorem recompletion_val_trace (ht : IsName P.booleanPoset.P τ)
    (hh : IsGeneric (P.over h).booleanPoset H) : val H τ = val (H ∩ M) τ := by
  rw [recompletion_val h ht H, recompletion_trace h hh]

theorem over_unit_mapName (ht : IsName P.P τ) :
    (P.over h).booleanEmbedding.mapName τ = P.booleanEmbedding.mapName τ := by
  rw [← recompletion_unit, mapName_comp, over_mapName,
    recompletion_mapName h (P.booleanEmbedding.isName_mapName ht)]

/-- The corresponding square on positive-poset names also commutes exactly. -/
theorem over_onPositive_mapName (i : CompleteEmbedding P Q) (ht : IsName P.booleanPoset.P τ) :
    (i.over h).onPositive.mapName τ = i.onPositive.mapName τ := by
  have he := congrArg (fun j => CompleteEmbedding.mapName j τ) (i.recompletion_naturality h)
  rw [mapName_comp, mapName_comp, over_mapName, recompletion_mapName h ht,
    recompletion_mapName h (i.onPositive.isName_mapName ht)] at he
  exact he.symm

end TopologyByExample.Forcing.ForcingPoset
