/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Theorems.EdgeGraph.Eliminate

/-!
# The two-skeleton and the edge-path presentation

For any partial order with a rooted spanning tree, the two-skeleton
of the order complex is homotopy equivalent to the ordinary presentation
complex of the edge-path group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EdgeGraph

/-! ## The graph of strict comparisons

The graph realization of a partial order admits a spanning tree collapse
for every parent function with strictly decreasing rank toward the root.
Attaching all strict triangle disks therefore yields the presentation
complex on the complementary edges.
-/

section

open Function

open FinitePoset.EdgePath PresentationMoves
open scoped ContinuousMap

/-- The directed graph of all strict comparable pairs. -/
abbrev order (X : Type*) [PartialOrder X] : Graph X (Edge X) :=
  ⟨fun e ↦ e.val.1, fun e ↦ e.val.2⟩

variable {X : Type*} [PartialOrder X]

/-- Traverse two consecutive edges of a triangle and return along
the third. -/
def triangle (s : Triangle X) :
    Path ((order X).vertex s.val.1) ((order X).vertex s.val.1) :=
  (((order X).edge ⟨(s.val.1, s.val.2.1), s.property.1⟩).trans
    ((order X).edge ⟨(s.val.2.1, s.val.2.2), s.property.2⟩)).trans
      ((order X).edge ⟨(s.val.1, s.val.2.2), s.property.1.trans s.property.2⟩).symm

/-- The topological two-skeleton of the order complex. -/
abbrev Skeleton (X : Type*) [PartialOrder X] :=
  ConeFamily.Space (fun s : Triangle X ↦ loop (triangle s))

theorem triangle_element (T : Edge X → Prop) (s : Triangle X) :
    element ((order X).project T (triangle s)) =
      read Bouquet.generator (projection T (triangleRelator s)) := by
  rcases s with ⟨⟨a, b, c⟩, h, g⟩
  simp [triangleRelator, triangle, element_turn]

namespace Tree

variable {o : X} (R : RootedTree o) [DecidableLT X]

/-- Include the non-root vertices among the oriented edges. -/
def label (v : {v // v ≠ o}) := R.edge v.val v.property

theorem label_injective : Injective (label R) := by
  rintro ⟨v, hv⟩ ⟨w, hw⟩ h
  have he := congrArg Subtype.val h
  have hd := R.depth_lt v hv
  have hd' := R.depth_lt w hw
  apply Subtype.ext
  simp only [label, RootedTree.edge] at he
  split_ifs at he
  · exact (Prod.mk.inj he).2
  · obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
    rw [h₁, h₂] at hd
    exact (lt_asymm hd hd').elim
  · obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
    rw [h₂, h₁] at hd
    exact (lt_asymm hd hd').elim
  exact (Prod.mk.inj he).1

/-- The subtree consisting of the parent edges. -/
abbrev edges (e : Edge X) : Prop := e ∈ Set.range (label R)

theorem mem (v : X) (hv : v ≠ o) : edges R (R.edge v hv) := ⟨⟨v, hv⟩, rfl⟩

/-- Go from the parent to a non-root vertex. -/
def step (v : X) (hv : v ≠ o) :
    Path ((order X).vertex (R.parent v)) ((order X).vertex v) :=
  if h : R.parent v < v then (order X).edge ⟨(R.parent v, v), h⟩
  else ((order X).edge ⟨(v, R.parent v), (R.comparable v hv).resolve_left h⟩).symm

open Classical in
/-- The tree path from the root to a given vertex. -/
def stem (v : X) : Path ((order X).vertex o) ((order X).vertex v) :=
  if h : v = o then (Path.refl _).cast rfl (congrArg (order X).vertex h)
  else (stem (R.parent v)).trans (step R v h)
termination_by R.depth v
decreasing_by exact R.depth_lt v h

@[simp] theorem stem_root : stem R o = Path.refl _ := by
  rw [stem, dite_eq_left rfl]
  rfl

theorem stem_ne (v : X) (h : v ≠ o) :
    stem R v = (stem R (R.parent v)).trans (step R v h) := by
  rw [stem, dite_eq_right h]

theorem along (e : Edge X) (h : edges R e) :
    ((stem R e.val.1).trans ((order X).edge e)).Homotopic (stem R e.val.2) := by
  obtain ⟨⟨v, hv⟩, rfl⟩ := h
  by_cases h : R.parent v < v
  · have he : label R ⟨v, hv⟩ = ⟨(R.parent v, v), h⟩ := by
      change R.edge v hv = _
      rw [RootedTree.edge, dite_eq_left h]
    rw [he]
    have hs : stem R v =
        (stem R (R.parent v)).trans ((order X).edge ⟨(R.parent v, v), h⟩) := by
      rw [stem_ne R v hv, step, dite_eq_left h]
    exact Path.Homotopic.Quotient.eq.mp (congrArg Path.Homotopic.Quotient.mk hs.symm)
  have he : label R ⟨v, hv⟩ =
      ⟨(v, R.parent v), (R.comparable v hv).resolve_left h⟩ := by
    change R.edge v hv = _
    rw [RootedTree.edge, dite_eq_right h]
  rw [he]
  change ((stem R v).trans ((order X).edge
      ⟨(v, R.parent v), (R.comparable v hv).resolve_left h⟩)).Homotopic
    (stem R (R.parent v))
  rw [stem_ne R v hv, step, dite_eq_right h]
  let p := stem R (R.parent v)
  let q := (order X).edge ⟨(v, R.parent v), (R.comparable v hv).resolve_left h⟩
  exact (Path.Homotopic.trans_assoc p q.symm q).trans
    (((Path.Homotopic.refl p).hcomp (.symm_trans q)).trans (.trans_refl p))

theorem step_trivial (v : X) (hv : v ≠ o) :
    element ((order X).project (edges R) (step R v hv)) = 1 := by
  have h₀ := turn_tree (edges R) (mem R v hv)
  unfold step
  unfold RootedTree.edge at h₀
  split_ifs at * with h
  · rw [Graph.project_edge, h₀, element_refl]
  rw [Graph.project_symm, Graph.project_edge, h₀, element_symm, element_refl, inv_one]

theorem stem_trivial (v : X) :
    element ((order X).project (edges R) (stem R v)) = 1 := by
  by_cases hv : v = o
  · subst v
    rw [stem_root, Graph.project_refl, element_refl]
  rw [stem_ne R v hv, Graph.project_trans, element_trans, step_trivial, mul_one]
  exact stem_trivial (R.parent v)
termination_by R.depth v
decreasing_by exact R.depth_lt v hv

/-- Stem data for collapsing the tree. -/
def routes : (order X).Routes (edges R) o :=
  ⟨stem R, along R, stem_trivial R⟩

/-- The graph realization is homotopy equivalent to the bouquet on
the non-tree edges. -/
def bouquet : (order X).Space ≃ₕ PresentationMoves.Bouquet (Letters (edges R)) :=
  (routes R).equivalence

/-- The relators remaining after the collapse. -/
def relator : Triangle X → FreeGroup (Letters (edges R)) :=
  projection (edges R) ∘ triangleRelator

/-- The two-skeleton is homotopy equivalent to a presentation complex
on the non-tree edges, with one relator per triangle. -/
theorem skeleton : Nonempty (Skeleton X ≃ₕ Complex (relator R)) :=
  (routes R).attach (fun s : Triangle X ↦ s.val.1) triangle _ (triangle_element _)

/-- The edge-path presentation uses all edges as generators and adds
one defining single-letter relation for each parent edge. -/
theorem delete_tree :
    Nonempty (Complex R.relator ≃ₕ Complex (relator R)) := by
  have h : R.relator = Sum.elim triangleRelator (FreeGroup.of ∘ label R) := by
    funext i
    cases i <;> rfl
  rw [h]
  exact Eliminate.eliminate _ (label_injective R) _

/-- The two-skeleton is homotopy equivalent to the entire indexed
edge-path presentation complex, retaining all the parent letters. -/
theorem presentation : Nonempty (Skeleton X ≃ₕ Complex R.relator) := by
  obtain ⟨f⟩ := skeleton R
  obtain ⟨g⟩ := delete_tree R
  exact ⟨f.trans g.symm⟩

end Tree

end

end TopologyByExample.EdgeGraph
