/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.Graph
public import TopologyByExample.Theorems.CWFixedPoints.Blocks.SingleFiber

/-!
# A finite graph in an ambient space

The graph can be a proper subset. Edge paths and the vertex set are given
directly in the ambient space. Restricting to their union gives a graph
with the topology needed for the deformation construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- A graph embedded in X. -/
structure Skeleton (X : Type) [TopologicalSpace X] where
  /-- Vertex set. -/
  points : Set X
  /-- There are finitely many vertices. -/
  finite : points.Finite
  /-- Edge labels. -/
  E : Type
  /-- Finite edge set. -/
  [edges : Fintype E]
  /-- Edge paths. -/
  edge : E → C(ℝ, X)
  /-- Left endpoints are vertices. -/
  left : ∀ e, edge e 0 ∈ points
  /-- Right endpoints are vertices. -/
  right : ∀ e, edge e 1 ∈ points
  /-- Open edges miss the vertices. -/
  away : ∀ e t, t ∈ Ioo (0 : ℝ) 1 → edge e t ∉ points
  /-- Injectivity on each open edge. -/
  inj : ∀ e, InjOn (edge e) (Ioo 0 1)
  /-- Distinct open edges are disjoint. -/
  separate : Pairwise fun e f ↦ Disjoint (edge e '' Ioo 0 1) (edge f '' Ioo 0 1)

attribute [instance] Skeleton.edges

namespace Skeleton

variable {X : Type} [TopologicalSpace X] (G : Skeleton X)

/-- The underlying set of this graph. -/
def space : Set X := G.points ∪ ⋃ e, G.edge e '' I

theorem compact : IsCompact G.space :=
  G.finite.isCompact.union (isCompact_iUnion fun e ↦ isCompact_Icc.image (G.edge e).continuous)

theorem point {x : X} (h : x ∈ G.points) : x ∈ G.space := Or.inl h

theorem on_edge (e : G.E) {t : ℝ} (ht : t ∈ I) : G.edge e t ∈ G.space :=
  Or.inr (mem_iUnion.mpr ⟨e, t, ht, rfl⟩)

theorem interior {e : G.E} {t : ℝ} (ht : t ∈ I) (h : G.edge e t ∉ G.points) :
    t ∈ Ioo (0 : ℝ) 1 :=
  ⟨ht.1.lt_of_ne fun he ↦ h (he ▸ G.left _), ht.2.lt_of_ne fun he ↦ h (he.symm ▸ G.right _)⟩

theorem cases {x : X} (hx : x ∈ G.space) :
    x ∈ G.points ∨ ∃ e, x ∈ G.edge e '' Ioo 0 1 := by
  by_cases h : x ∈ G.points
  · exact Or.inl h
  obtain ⟨e, t, ht, rfl⟩ := mem_iUnion.mp (hx.resolve_left h)
  exact Or.inr ⟨e, t, G.interior ht h, rfl⟩

theorem unique {e f : G.E} {s t : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) (ht : t ∈ I)
    (h : G.edge e s = G.edge f t) : e = f ∧ s = t := by
  have ht' := G.interior ht (h ▸ G.away e s hs)
  have he : e = f := by
    by_contra hn
    exact disjoint_left.mp (G.separate hn) (mem_image_of_mem _ hs) ⟨t, ht', h.symm⟩
  subst f
  exact ⟨rfl, G.inj _ hs ht' h⟩

theorem embedding [T2Space X] (e : G.E) :
    IsEmbedding (fun t : Ioo (0 : ℝ) 1 ↦ G.edge e t.val) :=
  embedding_on_unique isCompact_Icc Ioo_subset_Icc_self (G.edge e).continuous
    (fun _ ht _ hs he ↦ (G.unique ht hs he.symm).2.symm)

/-- A graph with the subspace topology. -/
def graph : EdgeSpace G.space where
  V := G.points
  vertices := G.finite.fintype
  E := G.E
  vertex v := ⟨v.val, G.point v.property⟩
  inj := fun _ _ h ↦ Subtype.ext (congrArg (fun z : G.space ↦ z.val) h)
  edge e := ⟨fun t ↦ ⟨G.edge e (clamp t), G.on_edge e (clamp t).property⟩, by fun_prop⟩
  left e := ⟨⟨_, G.left e⟩, Subtype.ext (congrArg (G.edge e)
    (show (0 : ℝ) = (clamp 0 : ℝ) by rw [clamp_zero le_rfl]; rfl))⟩
  right e := ⟨⟨_, G.right e⟩, Subtype.ext (congrArg (G.edge e)
    (show (1 : ℝ) = (clamp 1 : ℝ) by rw [clamp_one le_rfl]; rfl))⟩
  away := by
    rintro e t ht ⟨x, he⟩
    have h : x.val = G.edge e (clamp t) := congrArg Subtype.val he
    rw [clamp_val ⟨t, Ioo_subset_Icc_self ht⟩] at h
    exact G.away e t ht (h ▸ x.property)
  injective := by
    intro e s hs t ht he
    have h : G.edge e (clamp s) = G.edge e (clamp t) := congrArg Subtype.val he
    rw [clamp_val ⟨s, Ioo_subset_Icc_self hs⟩,
      clamp_val ⟨t, Ioo_subset_Icc_self ht⟩] at h
    exact G.inj _ hs ht h
  separate := by
    intro e f hef
    apply disjoint_left.mpr
    rintro _ ⟨s, hs, rfl⟩ ⟨t, ht, he⟩
    have h : G.edge f (clamp t) = G.edge e (clamp s) := congrArg Subtype.val he
    rw [clamp_val ⟨s, Ioo_subset_Icc_self hs⟩,
      clamp_val ⟨t, Ioo_subset_Icc_self ht⟩] at h
    exact hef (G.unique hs (Ioo_subset_Icc_self ht) h.symm).1
  cover := by
    intro x
    rcases G.cases x.property with h | ⟨e, t, ht, he⟩
    · exact Or.inl ⟨⟨_, h⟩, rfl⟩
    refine Or.inr ⟨e, t, ht, Subtype.ext ?_⟩
    change G.edge e (clamp t) = x.val
    rw [clamp_val ⟨t, Ioo_subset_Icc_self ht⟩]
    exact he

end Skeleton

end TopologyByExample.FixedPointIndex
