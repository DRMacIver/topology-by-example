/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.System.Dense
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality

/-!
# Completing a whole diagram

The canonical dense embeddings into the positive parts of the
internal completions commute with all comparison maps. In particular
the same families of intermediate models are obtained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

universe v

namespace ForcingDiagram

open CompleteEmbedding

variable {I : Type v} [Preorder I] {M : CTM.{u}} (D : ForcingDiagram M I)

/-- Complete at every vertex and on the common target. -/
def boolean : ForcingDiagram M I where
  full := D.full.booleanPoset
  obj i := (D.obj i).booleanPoset
  map h := (D.map h).onPositive
  incl i := (D.incl i).onPositive
  map_id i := by rw [D.map_id, onPositive_id]
  map_comp h k := by rw [← onPositive_comp, D.map_comp]
  comm h := by rw [← onPositive_comp, D.comm]

/-- The comparison with the Boolean diagram is natural and dense. -/
def toBoolean : DenseMap D D.boolean where
  full := D.full.booleanEmbedding
  app i := (D.obj i).booleanEmbedding
  dense := D.full.booleanEmbedding_dense
  dense_app i := (D.obj i).booleanEmbedding_dense
  naturality h := (D.map h).naturality
  comm i := (D.incl i).naturality

theorem boolean_ccc_iff : D.boolean.CCC ↔ D.CCC := D.toBoolean.ccc_iff

theorem boolean_iff (φ : (I → CTM.{u}) → Prop) :
    (∀ H, ∀ hh : IsGeneric D.boolean.full H, φ (D.boolean.model hh)) ↔
      ∀ G, ∀ hg : IsGeneric D.full G, φ (D.model hg) :=
  (D.toBoolean.forall_iff (fun _ => φ)).symm

end ForcingDiagram

end TopologyByExample.Forcing
