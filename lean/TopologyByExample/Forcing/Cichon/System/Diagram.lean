/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.System.Over
public import TopologyByExample.Forcing.Boolean.History
public import TopologyByExample.Forcing.Boolean.ChainCondition

/-!
# Diagrams of complete embeddings with a common target

A vertex is a ground poset. Arrows record how its generic is read
at later vertices. The maps to the ambient order make it possible to
read even incomparable vertices from a single filter. No universal
property is required of this ambient order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

universe v

/-- A diagram of posets in one ground, with a specified cocone. -/
structure ForcingDiagram (M : CTM.{u}) (I : Type v) [Preorder I] where
  /-- The master forcing. -/
  full : ForcingPoset M.carrier
  /-- The individual forcings. -/
  obj : I → ForcingPoset M.carrier
  /-- The complete embedding along a comparison. -/
  map : ∀ {i j : I}, i ≤ j → CompleteEmbedding (obj i) (obj j)
  /-- The cocone maps. -/
  incl : ∀ i, CompleteEmbedding (obj i) full
  /-- Identity law for the diagram. -/
  map_id : ∀ i, map (le_refl i) = CompleteEmbedding.id (obj i)
  /-- Functoriality along chains. -/
  map_comp : ∀ {i j k : I} (h : i ≤ j) (l : j ≤ k), (map l).comp (map h) = map (h.trans l)
  /-- The same filter is read along any route. -/
  comm : ∀ {i j : I} (h : i ≤ j), (incl j).comp (map h) = incl i

namespace ForcingDiagram

variable {I : Type v} [Preorder I] {M N : CTM.{u}} (D : ForcingDiagram M I)

/-- Use the old diagram in a larger model. -/
def over (h : M.carrier ⊆ N.carrier) : ForcingDiagram N I where
  full := D.full.over h
  obj i := (D.obj i).over h
  map e := (D.map e).over h
  incl i := (D.incl i).over h
  map_id i := by rw [D.map_id, CompleteEmbedding.over_id]
  map_comp e f := by rw [← CompleteEmbedding.over_comp, D.map_comp]
  comm e := by rw [← CompleteEmbedding.over_comp, D.comm]

/-- Restriction along a monotone map keeps the same ambient order. -/
def reindex {J : Type*} [Preorder J] (f : J →o I) : ForcingDiagram M J where
  full := D.full
  obj i := D.obj (f i)
  map h := D.map (f.monotone h)
  incl i := D.incl (f i)
  map_id i := D.map_id (f i)
  map_comp _ _ := D.map_comp _ _
  comm _ := D.comm _

/-- The countable chain condition on the full order and each vertex. -/
def CCC : Prop := HasCCC M.carrier D.full

theorem CCC.vertex {D : ForcingDiagram M I} (h : D.CCC) (i : I) :
    HasCCC M.carrier (D.obj i) := (D.incl i).hasCCC h

/-- Restrict an ambient filter to a vertex. -/
def part (G : Set ZFSet.{u}) (i : I) : Set ZFSet.{u} := (D.incl i).preimage G

theorem part_map (G : Set ZFSet.{u}) {i j : I} (h : i ≤ j) :
    (D.map h).preimage (D.part G j) = D.part G i := by
  rw [part, part, ← CompleteEmbedding.preimage_comp, D.comm]

variable {G : Set ZFSet.{u}} (hg : IsGeneric D.full G)

/-- The corresponding intermediate model. -/
def model (i : I) : CTM.{u} := M.extend (D.obj i) ((D.incl i).preimage_isGeneric hg)

theorem ground_subset (i : I) : M.carrier ⊆ (D.model hg i).carrier :=
  ((D.incl i).preimage_isGeneric hg).base_subset

theorem subset_full (i : I) : (D.model hg i).carrier ⊆ (M.extend D.full hg).carrier :=
  (D.incl i).genericExtension_subset G

theorem mono : Monotone fun i => (D.model hg i).carrier := by
  intro i j hij
  have hs := (D.map hij).genericExtension_subset (D.part G j)
  rw [D.part_map G hij] at hs
  exact hs

/-- A vertex model obtained using some generic for its own forcing. -/
def Reachable (i : I) (K : CTM.{u}) : Prop :=
  ∃ H, ∃ hh : IsGeneric (D.obj i) H, M.extend (D.obj i) hh = K

theorem reachable (i : I) : D.Reachable i (D.model hg i) :=
  ⟨D.part G i, (D.incl i).preimage_isGeneric hg, rfl⟩

end ForcingDiagram

end TopologyByExample.Forcing
