/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Model.Sections

/-!
# Memory and label incidences in a transitive ground model

The distinguished labels are the ordinals below aleph omega. Auxiliary labels
allow every countable incidence pattern to occur, including the pattern
avoiding a countable family of rows covering all distinguished labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing

/-- A homogeneous two-sorted structure of indices and labels in the ground model. -/
structure Memory (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- Index set. -/
  I : ZFSet.{u}
  /-- Full label set, including auxiliary labels. -/
  L : ZFSet.{u}
  /-- Directed memory of the indices. -/
  R : ZFSet.{u}
  /-- Incidence between indices and labels. -/
  A : ZFSet.{u}
  /-- The indices belong to the ground model. -/
  memI : I ∈ V
  /-- The labels belong to the ground model. -/
  memL : L ∈ V
  /-- The memory relation belongs to the ground model. -/
  memR : R ∈ V
  /-- The incidence relation belongs to the ground model. -/
  memA : A ∈ V
  /-- All distinguished labels are available. -/
  labels : alephOmegaIn V ⊆ L
  /-- The two edge directions are exclusive. -/
  asymm : ∀ i j, ZFSet.pair i j ∈ R → ZFSet.pair j i ∉ R
  /-- Each row uses fewer than aleph omega distinguished labels. -/
  small : ∀ k ∈ I, ∃ a ∈ alephOmegaIn V,
    HasInjectionIn V (sectionIn A (alephOmegaIn V) k) a
  /-- Adjoin an index with specified incidences on countable sets of both sorts. -/
  vertex : ∀ h l p q t : ZFSet.{u},
    h ∈ V → h ⊆ I → IsCountableIn V h →
    l ∈ V → l ⊆ L → IsCountableIn V l →
    p ∈ V → p ⊆ h → q ∈ V → q ⊆ h → (∀ i ∈ p, i ∉ q) →
    t ∈ V → t ⊆ l →
    ∃ k ∈ I, k ∉ h ∧ (∀ i ∈ h, ZFSet.pair k i ∈ R ↔ i ∈ p) ∧
      (∀ i ∈ h, ZFSet.pair i k ∈ R ↔ i ∈ q) ∧ (∀ b ∈ l, ZFSet.pair k b ∈ A ↔ b ∈ t)
  /-- Adjoin a label with a specified incidence pattern on countably many indices. -/
  point : ∀ h l t : ZFSet.{u},
    h ∈ V → h ⊆ I → IsCountableIn V h →
    l ∈ V → l ⊆ L → IsCountableIn V l → t ∈ V → t ⊆ h →
    ∃ b ∈ L, b ∉ l ∧ ∀ i ∈ h, ZFSet.pair i b ∈ A ↔ i ∈ t
  /-- One index accommodates any two sets of size less than aleph omega. -/
  cover : ∀ z l : ZFSet.{u},
    z ∈ V → z ⊆ I → (∃ a ∈ alephOmegaIn V, HasInjectionIn V z a) →
    l ∈ V → l ⊆ L → (∃ a ∈ alephOmegaIn V, HasInjectionIn V l a) →
    ∃ k ∈ I, k ∉ z ∧ (∀ i ∈ z, ZFSet.pair k i ∈ R) ∧ (∀ b ∈ l, ZFSet.pair k b ∈ A)

namespace Memory

variable {V : Set ZFSet.{u}} [TransitiveModel V] (D : Memory V) {k i b : ZFSet.{u}}

/-- Index k remembers i. -/
def rem (k i : ZFSet.{u}) : Prop := ZFSet.pair k i ∈ D.R

/-- Index k uses label b. -/
def label (k b : ZFSet.{u}) : Prop := ZFSet.pair k b ∈ D.A

/-- Indices remembered by k. -/
def memIndices (k : ZFSet.{u}) : ZFSet.{u} := sectionIn D.R D.I k

/-- Labels active at k. -/
def active (k : ZFSet.{u}) : ZFSet.{u} := sectionIn D.A D.L k

/-- Membership in the memory of an index. -/
theorem mem_memIndices : i ∈ D.memIndices k ↔ i ∈ D.I ∧ D.rem k i := mem_sectionIn

/-- Membership among the active labels. -/
theorem mem_active : b ∈ D.active k ↔ b ∈ D.L ∧ D.label k b := mem_sectionIn

/-- The memory of each index belongs to the ground model. -/
theorem memIndices_mem (hk : k ∈ D.I) : D.memIndices k ∈ V :=
  sectionIn_mem D.memR D.memI (TransitiveModel.trans D.memI hk)

/-- The active labels of each index belong to the ground model. -/
theorem active_mem (hk : k ∈ D.I) : D.active k ∈ V :=
  sectionIn_mem D.memA D.memL (TransitiveModel.trans D.memI hk)

/-- Indices do not remember themselves. -/
theorem irrefl (k : ZFSet.{u}) : ¬ D.rem k k := fun h ↦ D.asymm k k h h

end Memory

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
