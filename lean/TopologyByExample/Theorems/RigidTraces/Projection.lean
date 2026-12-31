/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Game
public import TopologyByExample.Theorems.BooleanLuzin.Category
import TopologyByExample.Theorems.MeasureInterval.Diagonal

/-!
# Strongly Choquet subspaces via category in the original topology

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin

variable {A : Type} [TopologicalSpace A] {q : Direction A} {S : Set A}

/-- Forget the restriction on the allowed set of points. -/
def includeTrace (x : Space q S) : Space q univ := ⟨⟨project x, trivial⟩⟩

/-- At a given point exactly the same tests are accepted before and
after restricting to a subset. -/
theorem embedding (q : Direction A) (S : Set A) :
    IsEmbedding (includeTrace (q := q) (S := S)) := by
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ ?_, fun _ _ h ↦
    project_injective (congrArg (project (q := q) (S := univ)) h)⟩
  ext U
  constructor
  · intro h
    obtain ⟨V, hv, hh, hs⟩ := (model q S).isOpen_iff.mp isOpen_interior _
      (mem_interior_iff_mem_nhds.mpr h)
    have hh' : includeTrace x ∈ (model q univ).trace V := hh
    refine mem_comap.mpr ⟨_, ((model q univ).isOpen_trace hv).mem_nhds hh', ?_⟩
    exact fun z hz ↦ interior_subset (hs hz)
  intro h
  obtain ⟨O, ho, hs⟩ := mem_comap.mp h
  obtain ⟨V, hv, hh, hr⟩ := (model q univ).isOpen_iff.mp isOpen_interior _
    (mem_interior_iff_mem_nhds.mpr ho)
  have hh' : x ∈ (model q S).trace V := hh
  exact mem_of_superset (((model q S).isOpen_trace hv).mem_nhds hh')
    (fun z hz ↦ hs (show includeTrace z ∈ O from interior_subset (hr hz)))

theorem diagonal_gdelta [MetrizableSpace A] (q : Direction A) (S : Set A) :
    IsGδ (diagonal (Space q S)) := by
  have h : diagonal (Space q S) = (Prod.map project project) ⁻¹' diagonal A := by
    ext p
    exact project_injective.eq_iff.symm
  rw [h]
  exact isClosed_diagonal.isGδ.preimage (continuous_project.prodMap continuous_project)

variable {Y : Type*} [TopologicalSpace Y]

/-- Projecting the dense open tests of a winning strategy gives the
necessary category condition, for arbitrary directions. -/
theorem meagre_of_strong [MetrizableSpace A] [StronglyChoquetSpace Y]
    {e : Y → Space q univ} (he : IsEmbedding e) :
    IsMeagre (closure (range (project ∘ e)) \ range (project ∘ e)) := by
  obtain ⟨D, hd, hs⟩ := MeasureInterval.dense_tests he.isInducing (diagonal_gdelta q univ)
  let R := project '' range e
  have hf : IsNowhereDense (frontier (closure R)) :=
    isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier isClosed_closure)
  have hm (n) : IsMeagre (project '' (D n)ᶜ) :=
    (nowhereDense_image q dense_univ
      (isClosed_compl_and_isNowhereDense_compl.mpr (hd n)).2).isMeagre
  rw [range_comp]
  refine (hf.isMeagre.union (isMeagre_iUnion hm)).mono ?_
  intro a ha
  by_cases h : a ∈ interior (closure R)
  · let x : Space q univ := ⟨⟨a, trivial⟩⟩
    have hx : x ∈ closure (range e) := (hasOpenShadows q univ).mem_closure h
    have hn : x ∉ ⋂ n, D n := fun hx' ↦ ha.2 (mem_image_of_mem project (hs ⟨hx, hx'⟩))
    obtain ⟨n, hn⟩ := not_forall.mp (hn ∘ mem_iInter.mpr)
    exact .inr (mem_iUnion.mpr ⟨n, x, hn, rfl⟩)
  exact .inl ⟨subset_closure ha.1, h⟩

/-- For the directions controlling boundaries the condition is also
sufficient, on every chosen subset and every embedded space. -/
theorem strong_iff [IsCompletelyMetrizableSpace A] (hq : AvoidsBoundaries q)
    {e : Y → Space q S} (he : IsEmbedding e) :
    StronglyChoquetSpace Y ↔ IsMeagre (closure (range (project ∘ e)) \ range (project ∘ e)) :=
  ⟨fun _ ↦ meagre_of_strong ((embedding q S).comp he), strong_of_meagre hq he⟩

/-- In particular this characterizes the lift of each subset. -/
theorem strong_space [IsCompletelyMetrizableSpace A] (hq : AvoidsBoundaries q) (S : Set A) :
    StronglyChoquetSpace (Space q S) ↔ IsMeagre (closure S \ S) := by
  have h : range (project (q := q) (S := S)) = S :=
    Set.ext fun a ↦ ⟨by rintro ⟨x, rfl⟩; exact x.val.property, fun ha ↦ ⟨⟨⟨a, ha⟩⟩, rfl⟩⟩
  simpa only [comp_id, h] using strong_iff hq (.id (X := Space q S))

end TopologyByExample.RigidTraces
