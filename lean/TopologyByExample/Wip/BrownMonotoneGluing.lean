/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Gluing stabilized open embeddings

Open embeddings defined on one source space can stabilize on increasing open
subsets. If those subsets cover the source and their stabilized images cover
the target, the stabilized map is a homeomorphism. This is the final gluing
step in the monotone union argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings that stabilize on an increasing open exhaustion of their source. -/
structure StabilizingEmbeddings (X : Type*) (Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The open subsets on which the maps have already stabilized. -/
  core : ℕ → Set X
  /-- Each stabilizing subset is open. -/
  isOpen_core : ∀ n, IsOpen (core n)
  /-- The stabilized regions increase. -/
  monotone_core : Monotone core
  /-- Every point eventually lies in a stabilized region. -/
  cover_core : ⋃ n, core n = univ
  /-- The sequence of open embeddings. -/
  map : ℕ → X → Y
  /-- Every map embeds the source as an open subspace of the target. -/
  isOpenEmbedding_map : ∀ n, IsOpenEmbedding (map n)
  /-- Later maps agree on every earlier stabilized region. -/
  agree : ∀ n m, n ≤ m → EqOn (map m) (map n) (core n)
  /-- The stabilized images cover the target. -/
  cover_image : ⋃ n, map n '' core n = univ

namespace StabilizingEmbeddings

variable (D : StabilizingEmbeddings X Y)

/-- The restrictions of the maps agree whenever their domains overlap. -/
theorem compatible (n m : ℕ) {x : X} (hn : x ∈ D.core n) (hm : x ∈ D.core m) :
    D.map n x = D.map m x := by
  rcases le_total n m with h | h
  · exact (D.agree n m h hn).symm
  · exact D.agree m n h hm

/-- The stabilized map, glued from the restrictions to the open cores. -/
def limitMap : C(X, Y) :=
  ContinuousMap.liftCover D.core
    (fun n ↦ ⟨fun x ↦ D.map n x, (D.isOpenEmbedding_map n).continuous.comp
      continuous_subtypeVal⟩)
    (fun n m _ hn hm ↦ D.compatible n m hn hm)
    (fun x ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
      exact ⟨n, (D.isOpen_core n).mem_nhds hn⟩)

/-- The glued map equals every stabilized restriction. -/
theorem limitMap_eq {n : ℕ} {x : X} (hx : x ∈ D.core n) :
    D.limitMap x = D.map n x :=
  ContinuousMap.liftCover_coe (S := D.core) ⟨x, hx⟩

/-- The stabilized map is injective because two points occur in a common core. -/
theorem injective_limitMap : Function.Injective D.limitMap := by
  intro x y hxy
  obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
  obtain ⟨m, hm⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ y)
  rw [D.limitMap_eq (D.monotone_core (le_max_left n m) hn),
    D.limitMap_eq (D.monotone_core (le_max_right n m) hm)] at hxy
  exact (D.isOpenEmbedding_map (max n m)).injective hxy

/-- Exhaustion by stabilized images makes the glued map surjective. -/
theorem surjective_limitMap : Function.Surjective D.limitMap := by
  intro y
  obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.1 (D.cover_image.symm ▸ mem_univ y)
  exact ⟨x, D.limitMap_eq hx⟩

/-- The image of a set is the union of its images on the stabilized cores. -/
theorem image_limitMap (A : Set X) :
    D.limitMap '' A = ⋃ n, D.map n '' (A ∩ D.core n) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n, x, ⟨hx, hn⟩, (D.limitMap_eq hn).symm⟩
  · intro hy
    obtain ⟨n, x, ⟨hx, hn⟩, rfl⟩ := mem_iUnion.1 hy
    exact ⟨x, hx, D.limitMap_eq hn⟩

/-- The glued map is open because it locally agrees with an open embedding. -/
theorem isOpenMap_limitMap : IsOpenMap D.limitMap := by
  intro A hA
  rw [D.image_limitMap]
  exact isOpen_iUnion fun n ↦ (D.isOpenEmbedding_map n).isOpenMap _
    (hA.inter (D.isOpen_core n))

/-- Stabilized open embeddings with exhaustive source cores and target images glue to a
homeomorphism. -/
def homeomorph : X ≃ₜ Y :=
  (Equiv.ofBijective D.limitMap ⟨D.injective_limitMap, D.surjective_limitMap⟩)
    |>.toHomeomorphOfContinuousOpen D.limitMap.continuous D.isOpenMap_limitMap

/-- The resulting homeomorphism agrees with a given map on its stabilized core. -/
theorem homeomorph_eq {n : ℕ} {x : X} (hx : x ∈ D.core n) :
    D.homeomorph x = D.map n x := D.limitMap_eq hx

end StabilizingEmbeddings

end TopologyByExample.BrownMonotone
