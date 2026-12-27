/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Span

/-!
# Open edges and their endpoints

The open edges are the connected components away from all branching and
its accumulation points. Their closures are arcs, and every added endpoint
is a branch point as soon as the set of leaves is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {x y p : X}

/-- The regular part is open. -/
theorem regular_open : IsOpen (regular X) := isClosed_closure.isOpen_compl

/-- A regular point cannot branch. -/
theorem regular_not_branch (hx : x ∈ regular X) : x ∉ branches X :=
  fun h ↦ hx (subset_closure h)

/-- Components of the open set of regular points. An isolated leaf of X
may belong to such a component. -/
abbrev Edge (X : Type*) [TopologicalSpace X] :=
  {U : Set X // ∃ x ∈ regular X, U = connectedComponentIn (regular X) x}

/-- The edge through a regular point. -/
def edgeAt (hx : x ∈ regular X) : Edge X :=
  ⟨connectedComponentIn (regular X) x, x, hx, rfl⟩

/-- A point on its own edge. -/
theorem mem_edgeAt (hx : x ∈ regular X) : x ∈ (edgeAt hx).val :=
  mem_connectedComponentIn hx

namespace Edge

variable {e f : Edge X}

/-- An edge is contained in the regular part. -/
theorem subset (e : Edge X) : e.val ⊆ regular X := by
  obtain ⟨x, -, h⟩ := e.property
  rw [h]
  exact connectedComponentIn_subset _ _

/-- Each edge is connected. -/
theorem connected (e : Edge X) : IsConnected e.val := by
  obtain ⟨x, hx, h⟩ := e.property
  rw [h]
  exact isConnected_connectedComponentIn_iff.mpr hx

/-- Any point on an edge determines it. -/
theorem eq_component (h : x ∈ e.val) : e.val = connectedComponentIn (regular X) x := by
  obtain ⟨p, -, he⟩ := e.property
  rw [he] at h ⊢
  exact connectedComponentIn_eq h

/-- Edges with a common point coincide. -/
theorem eq (he : p ∈ e.val) (hf : p ∈ f.val) : e = f :=
  Subtype.ext ((eq_component he).trans (eq_component hf).symm)

/-- Distinct edges are disjoint. -/
theorem disjoint (h : e ≠ f) : Disjoint e.val f.val :=
  disjoint_left.mpr fun _ he hf ↦ h (eq he hf)

/-- A connected set of regular points meeting an edge lies in it. -/
theorem contains {S : Set X} (he : x ∈ e.val) (hs : IsPreconnected S)
    (hx : x ∈ S) (h : S ⊆ regular X) : S ⊆ e.val := by
  rw [eq_component he]
  exact hs.subset_connectedComponentIn hx h

variable [Tree X]

/-- Edges are open in the dendrite. -/
theorem isOpen (e : Edge X) : IsOpen e.val := by
  obtain ⟨x, -, h⟩ := e.property
  rw [h]
  exact regular_open.connectedComponentIn

/-- A regular point in the closure of an edge belongs to that edge. -/
theorem of_regular (h : x ∈ closure e.val) (hx : x ∈ regular X) : x ∈ e.val := by
  obtain ⟨_, hy, hy'⟩ := mem_closure_iff.mp h _ (edgeAt hx).isOpen (mem_edgeAt hx)
  exact eq hy hy' ▸ mem_edgeAt hx

/-- An interior point between points of the closed edge lies on the open edge. -/
theorem interior (hx : x ∈ closure e.val) (hy : y ∈ closure e.val)
    (hp : p ∈ arcHull x y) (hpx : p ≠ x) (hpy : p ≠ y) : p ∈ e.val :=
  interior_mem e.connected.isPreconnected hx hy hp hpx hpy

/-- The closed edge is an arc, with a singleton allowed for now. -/
theorem arc (e : Edge X) : ∃ a b, closure e.val = arcHull a b :=
  span e.connected (fun _ hx ↦ regular_not_branch (e.subset hx))

/-- In a nontrivial dendrite every closed edge has an interval parametrization. -/
theorem param [Nontrivial X] (e : Edge X) :
    ∃ g : unitInterval → X, IsEmbedding g ∧ range g = closure e.val := by
  obtain ⟨a, b, he⟩ := e.arc
  have hne : a ≠ b := by
    intro hab
    rw [hab, arcHull_self] at he
    obtain ⟨x, hx⟩ := e.connected.nonempty
    obtain ⟨y, hy, hyx⟩ := another e.isOpen hx
    have hs : e.val ⊆ {b} := subset_closure.trans he.subset
    exact hyx ((show y = b from hs hy).trans (show x = b from hs hx).symm)
  obtain ⟨g, hg, -, -, hr⟩ := parametrize hne
  exact ⟨g, hg, hr.trans he.symm⟩

/-- Different closed edges meet in at most one point. -/
theorem common (hne : e ≠ f) (hx : x ∈ closure e.val) (hx' : x ∈ closure f.val)
    (hy : y ∈ closure e.val) (hy' : y ∈ closure f.val) : x = y := by
  by_contra h
  obtain ⟨_, hp, hpx, hpy⟩ := exists_between h
  exact hne (eq (interior hx hy hp hpx hpy) (interior hx' hy' hp hpx hpy))

/-- A leaf in a closed edge is already on the open edge. -/
theorem of_leaf (hx : x ∈ closure e.val) (hl : Leaf x) : x ∈ e.val := by
  by_contra hn
  obtain ⟨y, hy⟩ := e.connected.nonempty
  have hy' := subset_closure hy
  have hxy : x ≠ y := fun h ↦ hn (h.symm ▸ hy)
  have hfree : ∀ z ∈ side y x, z ∉ branches X := by
    intro z hz hb
    have he : z ∈ arcHull x y := by
      obtain ⟨h₁, h₂, h₃⟩ := median_mem x y z
      by_cases hx' : x = median x y z
      · have h' : x ∈ arcHull y z := hx'.symm ▸ h₃
        rcases hl y z h' with h | h
        · exact (hxy h).elim
        · exact h ▸ left_mem_arcHull x y
      have hy'' : y ≠ median x y z := fun h ↦ side_iff.mp hz (h.symm ▸ h₂)
      by_cases h : z = median x y z
      · exact h.symm ▸ h₁
      exact (regular_not_branch (e.subset (interior hx hy' h₁ (Ne.symm hx') (Ne.symm hy'')))
        (branch_of_three hx' hy'' h h₁ h₂ h₃)).elim
    by_cases h : z = x
    · exact branch_nonleaf hb (h.symm ▸ hl)
    exact regular_not_branch (e.subset (interior hx hy' he h (side_ne hz))) hb
  apply hn
  apply of_regular hx
  intro hcl
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hcl _ (side_open y x) (side_self hxy)
  exact hfree z hz hz'

/-- Every edge has an endpoint in the closed skeleton if branching occurs. -/
theorem meets_skeleton (e : Edge X) (h : (branches X).Nonempty) :
    ∃ p ∈ closure (branches X), p ∈ closure e.val := by
  by_contra! hn
  have hc : IsClosed e.val := isClosed_of_closure_subset fun p hp ↦
    Edge.of_regular hp (fun h' ↦ hn p h' hp)
  have he := IsClopen.eq_univ ⟨hc, e.isOpen⟩ e.connected.nonempty
  obtain ⟨p, hp⟩ := h
  exact regular_not_branch (e.subset (he.symm ▸ mem_univ p)) hp

end Edge

namespace Edge

variable [ClosedEnds X] {e f : Edge X}

/-- Every boundary point of an edge branches. -/
theorem boundary_branch (hx : x ∈ closure e.val) (hn : x ∉ e.val) : x ∈ branches X := by
  by_contra hb
  exact hn (of_regular hx (regular_of_nonleaf (fun h ↦ hn (of_leaf hx h)) hb))

/-- Distinct closed edges meet only at branch points. -/
theorem common_branch (hne : e ≠ f) (hx : x ∈ closure e.val) (hy : x ∈ closure f.val) :
    x ∈ branches X :=
  boundary_branch hx (fun he ↦ hne (eq he (of_regular hy (e.subset he))))

/-- When there is branching, every edge is incident to a branch point. -/
theorem incident (e : Edge X) (h : (branches X).Nonempty) :
    ∃ p ∈ branches X, p ∈ closure e.val := by
  by_contra! hn
  have hc : IsClosed e.val := isClosed_of_closure_subset fun x hx ↦
    by_contra fun he ↦ hn x (boundary_branch hx he) hx
  have he := IsClopen.eq_univ ⟨hc, e.isOpen⟩ e.connected.nonempty
  obtain ⟨x, hx⟩ := h
  exact regular_not_branch (e.subset (he.symm ▸ mem_univ x)) hx

end Edge

end TopologyByExample.DendriteC2
