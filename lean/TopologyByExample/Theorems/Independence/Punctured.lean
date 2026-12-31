/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CccComplexSpace
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.Subspaces.Compacta
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Deleting the origin from an adequate compactum

Singleton faces become a closed discrete set in the punctured space. In a
ccc complex the space retains the chain condition and embeds in a W-group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} (C : Set (Finset E))

/-- All nonempty supports in the adequate family determined by `C`. -/
abbrev Space := {x : CccComplexSpace C // ∃ i, x.val i = true}

variable {C}

/-- The characteristic function attached to a point. -/
abbrev bits (x : Space C) : E → Bool := x.val.val

/-- The basic clopen set where one coordinate is present. -/
def hit (i : E) : Set (Space C) := {x | bits x i = true}

theorem clopen_hit (i : E) : IsClopen (hit (C := C) i) :=
  (isClopen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal))

theorem isOpen : IsOpen {x : CccComplexSpace C | ∃ i, x.val i = true} := by
  rw [ofPred_exists]
  refine isOpen_iUnion fun i ↦ ?_
  have hc : Continuous (fun x : CccComplexSpace C ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  exact (isClopen_discrete ({true} : Set Bool)).isOpen.preimage hc

instance : LocallyCompactSpace (Space C) := isOpen.locallyCompactSpace

/-- Each open neighbourhood contains a finite cylinder about the given point. -/
theorem cylinder {U : Set (Space C)} (hu : IsOpen U) {x : Space C} (hx : x ∈ U) :
    ∃ I : Finset E, ∀ y : Space C, (∀ i ∈ I, bits y i = bits x i) → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨I, hi⟩ := CccComplexSpace.exists_finset_of_isOpen hv hx
  exact ⟨I, fun y ↦ hi y.val⟩

theorem ccc (h : IsCccComplex C) : TopologicalCcc (Space C) :=
  ccc_of_isOpenEmbedding isOpen.isOpenEmbedding_subtypeVal h.ccc_space

theorem wgroup (h : IsCccComplex C) : EmbedsInWGroup (Space C) := by
  have := h.corsonCompactSpace
  have : EmbedsInWGroup (CccComplexSpace C) := PointGames.corson_group
  exact EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal

theorem metalindelof (h : IsCccComplex C) : MetaLindelofSpace (Space C) := by
  have := h.corsonCompactSpace
  exact Subspaces.metaLindelof_of_corson IsEmbedding.subtypeVal

variable (h : IsCccComplex C)

/-- The singleton face supported at the vertex `i`. -/
def vertex (h : IsCccComplex C) (i : E) : Space C := by
  classical
  let f (j : E) := decide (j = i)
  have hf : f ∈ cccComplexCarrier C :=
    indicator_mem_cccComplexCarrier h.hereditary (h.singleton_mem i)
      fun j hj ↦ Finset.mem_singleton.mpr (of_decide_eq_true hj)
  exact ⟨⟨f, hf⟩, i, decide_eq_true rfl⟩

@[simp] theorem bits_vertex (i j : E) : bits (vertex h i) j = true ↔ j = i := by
  simp [bits, vertex]

theorem injective_vertex : Injective (vertex h) := fun i j hij ↦
  (bits_vertex h j i).mp (by rw [← hij]; simp)

/-- Every subset of the vertices has no accumulation point after puncturing. -/
theorem not_accPt_vertices {S : Set (Space C)} (hs : S ⊆ range (vertex h)) (x : Space C) :
    ¬ AccPt x (𝓟 S) := by
  intro hx
  obtain ⟨i, hi⟩ := x.property
  have hf : hit i ∩ S ⊆ {vertex h i} := by
    rintro y ⟨hy, hys⟩
    obtain ⟨j, rfl⟩ := hs hys
    rw [(bits_vertex h j i).mp hy]
    exact mem_singleton _
  have hn := accPt_iff_nhds.mp hx
  have hxi : x = vertex h i := by
    by_contra he
    obtain ⟨y, ⟨⟨hy, hne⟩, hys⟩, _⟩ := hn _
      (((clopen_hit i).isOpen.inter isClosed_singleton.isOpen_compl).mem_nhds ⟨hi, he⟩)
    exact hne (hf ⟨hy, hys⟩)
  obtain ⟨y, hy, hne⟩ := hn _ ((clopen_hit i).isOpen.mem_nhds hi)
  exact hne ((mem_singleton_iff.mp (hf hy)).trans hxi.symm)

theorem closed_vertices {S : Set (Space C)} (hs : S ⊆ range (vertex h)) : IsClosed S :=
  isClosed_iff_accPt.mpr fun x hx ↦ (not_accPt_vertices h hs x hx).elim

include h in
/-- An uncountable vertex set rules out countable extent. -/
theorem not_countableExtent [Uncountable E] :
    ¬ ∀ s : Set (Space C), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro he
  have hn : ¬(range (vertex h)).Countable := fun hc ↦ not_countable_univ
    (countable_of_injective_of_countable_image (injective_vertex h).injOn
      (by simpa only [image_univ] using hc))
  obtain ⟨x, hx⟩ := he _ hn
  exact not_accPt_vertices h subset_rfl x hx

include h in
/-- The space of a ccc complex is a ccc Corson compactum. On an uncountable vertex set,
deleting its origin destroys countable extent. -/
theorem corson_ccc_extent :
    CorsonCompactSpace (CccComplexSpace C) ∧ TopologicalCcc (CccComplexSpace C) ∧
      (Uncountable E → ¬ ∀ s : Set (Space C), ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  ⟨h.corsonCompactSpace, h.ccc_space, fun _ ↦ not_countableExtent h⟩

end Punctured

end TopologyByExample.Independence
