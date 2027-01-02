/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.FirstFibres

/-!
# Replacing a point by a space of labels

The first coordinate records the original point. The second
labels every ordinary point and replaces one distinguished
point by the whole parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.Alpha.Labels

variable {Y K : Type*}

/-- A graph with one full vertical section. -/
def graph (y : Y) (r : Y → K) : Set (Y × K) := {a | a.1 = y ∨ a.2 = r a.1}

/-- The total space of the replacement. -/
abbrev Source (y : Y) (r : Y → K) := ↥(graph y r)

variable (y : Y) (r : Y → K)

/-- Projection onto the original space. -/
def project (a : Source y r) : Y := a.val.1

/-- Second coordinate. -/
def label (a : Source y r) : K := a.val.2

/-- The original graph section. -/
def node (a : Y) : Source y r := ⟨(a, r a), .inr rfl⟩

/-- The vertical section at the distinguished point. -/
def edge (t : K) : Source y r := ⟨(y, t), .inl rfl⟩

theorem node_injective : Injective (node y r) :=
  LeftInverse.injective (g := project y r) fun _ ↦ rfl

theorem edge_injective : Injective (edge y r) :=
  LeftInverse.injective (g := label y r) fun _ ↦ rfl

theorem off_edge {a : Source y r} (ha : project y r a ≠ y) :
    node y r (project y r a) = a :=
  Subtype.ext (Prod.ext rfl (a.property.resolve_left ha).symm)

theorem on_edge {a : Source y r} (ha : project y r a = y) :
    edge y r (label y r a) = a :=
  Subtype.ext (Prod.ext ha.symm rfl)

theorem injective_away : InjOn (project y r) (project y r ⁻¹' {y})ᶜ :=
  fun _ ha _ hb he ↦ (off_edge y r ha).symm.trans
    ((congrArg (node y r) he).trans (off_edge y r hb))

theorem onto : Surjective (project y r) := fun a ↦ ⟨node y r a, rfl⟩

theorem fibre : project y r ⁻¹' {y} = range (edge y r) :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨_, on_edge y r h⟩, by rintro ⟨_, rfl⟩; rfl⟩

theorem singleton {a : Source y r} (ha : project y r a ≠ y) :
    project y r ⁻¹' {project y r a} = {a} := by
  ext b
  refine ⟨fun h ↦ injective_away y r ?_ ha h, ?_⟩
  · exact fun e ↦ ha ((show project y r b = project y r a from h).symm.trans e)
  exact fun h ↦ congrArg _ h

variable [TopologicalSpace Y] [TopologicalSpace K]

theorem continuous_edge : Continuous (edge y r) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

theorem continuous_project : Continuous (project y r) :=
  continuous_fst.comp continuous_subtypeVal

theorem continuous_label : Continuous (label y r) :=
  continuous_snd.comp continuous_subtypeVal

theorem embedding : IsEmbedding (edge y r) :=
  IsEmbedding.of_comp (continuous_edge _ _) (continuous_label _ _) IsEmbedding.id

variable {y}

theorem isolated (ho : ∀ a ≠ y, IsOpen ({a} : Set Y))
    {a : Source y r} (ha : project y r a ≠ y) : IsOpen {a} := by
  rw [← singleton y r ha]
  exact (ho _ ha).preimage (continuous_project _ _)

theorem closed [T1Space K] (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) : IsClosed (graph y r) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨a, t⟩ ha
  have he : a ≠ y := fun h ↦ ha (.inl h)
  refine ⟨{a} ×ˢ ({r a} : Set K)ᶜ, ?_, (ho _ he).prod isClosed_singleton.isOpen_compl,
    rfl, fun h ↦ ha (.inr h)⟩
  rintro ⟨b, s⟩ ⟨hb, hs⟩ (h | h)
  · exact he ((show b = a from hb).symm.trans h)
  obtain rfl : b = a := hb
  exact hs h

theorem proper [CompactSpace K] [T1Space K] (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) :
    IsProperMap (project y r) :=
  isProperMap_fst_of_compactSpace.comp (closed r ho).isClosedEmbedding_subtypeVal.isProperMap

theorem first [CompactSpace K] [T1Space K] [FirstCountableTopology K]
    (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) : FirstFibres (project y r) := by
  refine ⟨proper r ho, onto y r, fun b ↦ ?_⟩
  by_cases he : b = y
  · rw [he, fibre]
    exact (embedding y r).toHomeomorph.symm.isEmbedding.isInducing.firstCountableTopology
  have hs := singleton y r (a := node y r b) he
  rw [show project y r ⁻¹' {b} = {node y r b} from hs]
  infer_instance

end TopologyByExample.Alpha.Labels
