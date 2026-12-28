/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Submodel.Functor
public import TopologyByExample.Forcing.Boolean.Algebra.NestedSubalgebras

/-!
# Collapsing a diagram of complete subalgebras

For every countable family of complete subalgebras, almost every elementary
hull contains the parameters for all their positive cones and all inclusion
maps. The collapsed cones and embeddings form a commuting diagram, with
the collapsed ambient cone as a common target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

open Filter

namespace TopologyByExample.Forcing.Reflection

open BooleanForcing CompleteSubalgebra

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B] {I : Type v}

/-- A diagram over a single collapsed ground, retaining all the original
parameters needed to read conditions and compare the collapsed forcings. -/
structure ConeDiagram (s : Hull.{u}) (F : I → CompleteSubalgebra B) where
  /-- The collapsed positive cone of the ambient Boolean algebra. -/
  full : Copy s (poset B)
  /-- One collapsed forcing for each chosen subalgebra. -/
  step : ∀ i, Copy s (poset (F i))
  /-- Graphs for all maps to the ambient algebra belong to the hull. -/
  topVis : ∀ i, (F i).toAmbient.fn ∈ s.carrier
  /-- The hull contains the graph of every inclusion. -/
  edgeVis : ∀ i j (h : F i ≤ F j), (toLarger h).fn ∈ s.carrier

theorem eventually_diagram [Countable I] (F : I → CompleteSubalgebra B) :
    ∀ᶠ s in hulls, Nonempty (ConeDiagram s F) := by
  have he (i j : I) :
      ∀ᶠ s in hulls, ∀ h : F i ≤ F j, (toLarger h).fn ∈ s.carrier := by
    by_cases h : F i ≤ F j
    · filter_upwards [eventually_mem (toLarger h).fn] with s hs _
      exact hs
    · exact Eventually.of_forall fun _ hh ↦ (h hh).elim
  filter_upwards [eventually_copy (poset B),
    eventually_countable_forall.mpr (fun i ↦ eventually_copy (poset (F i))),
    eventually_countable_forall.mpr (fun i ↦ eventually_mem (F i).toAmbient.fn),
    eventually_countable_forall.mpr (fun i ↦ eventually_countable_forall.mpr (he i))]
    with s ha hb ht hv
  exact ⟨⟨Classical.choice ha, fun i ↦ Classical.choice (hb i), ht, hv⟩⟩

namespace ConeDiagram

variable {s : Hull.{u}} {F : I → CompleteSubalgebra B} (D : ConeDiagram s F)

/-- Embed a collapsed positive cone into the common target. -/
def toTop (i : I) : CompleteEmbedding (D.step i).poset D.full.poset :=
  (D.step i).arrow D.full _ (D.topVis i)

/-- The collapsed inclusion between two subalgebras. -/
def edge (i j : I) (h : F i ≤ F j) : CompleteEmbedding (D.step i).poset (D.step j).poset :=
  (D.step i).arrow (D.step j) _ (D.edgeVis i j h)

theorem triangle (i j : I) (h : F i ≤ F j) :
    (D.toTop j).comp (D.edge i j h) = D.toTop i :=
  (D.step i).arrow_triangle (D.step j) D.full (D.edgeVis i j h) (D.topVis j) (D.topVis i)
    (toAmbient_comp h)

theorem edge_comp (i j k : I) (h : F i ≤ F j) (h' : F j ≤ F k) :
    (D.edge j k h').comp (D.edge i j h) = D.edge i k (h.trans h') :=
  (D.step i).arrow_triangle (D.step j) (D.step k) (D.edgeVis i j h) (D.edgeVis j k h')
    (D.edgeVis i k (h.trans h')) (toLarger_comp h h')

theorem edge_id (i : I) : D.edge i i le_rfl = CompleteEmbedding.id (D.step i).poset := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨x, hx, hxP, rfl⟩ := (D.step i).lift hp
  rw [edge, Copy.arrow_apply _ _ _ _ hx hxP, toLarger_id,
    CompleteEmbedding.id_apply hxP, CompleteEmbedding.id_apply hp]

theorem full_ccc (hc : BooleanCCC B) : HasCCC s.model.carrier D.full.poset :=
  D.full.ccc (BooleanForcing.hasCCC hc)

theorem step_ccc (hc : BooleanCCC B) (i : I) : HasCCC s.model.carrier (D.step i).poset :=
  (D.step i).ccc (BooleanForcing.hasCCC ((F i).ccc hc))

end ConeDiagram

end TopologyByExample.Forcing.Reflection
