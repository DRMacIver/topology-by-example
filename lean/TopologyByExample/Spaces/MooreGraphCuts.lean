/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphTopology

/-!
# Disjoint expansions and cutoffs

An edge belongs to both of its endpoint stars when it meets
both cutoffs. For a subspace only its retained edges matter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set

/-- Pairwise disjoint open neighbourhoods of the points of a set. -/
def Expands {X : Type} [TopologicalSpace X] (D : Set X) : Prop :=
  ∃ U : D → Set X, (∀ p, IsOpen (U p) ∧ p.val ∈ U p) ∧
    Pairwise (fun p q ↦ Disjoint (U p) (U q))

namespace Data

open Space

variable {V : Type} (A : Data V)

/-- Labels of the vertices in a set of graph points. -/
def labels (Y : Set A.Space) : Set V := vertex ⁻¹' Y

/-- A choice of thresholds eliminating simultaneous incidence on a vertex set. -/
def Cuts (S : Set V) (f : V → ℕ) : Prop :=
  ∀ e : A.Edge, e.left ∈ S → e.right ∈ S → e.l < f e.left ∨ e.r < f e.right

/-- All vertices in the set can be separated by thresholds. -/
def Separated (S : Set V) : Prop :=
  ∃ f, A.Cuts S f

/-- The analogous test for a subspace, counting only its own edges. -/
def CutsWithin (Y : Set A.Space) (f : V → ℕ) : Prop :=
  ∀ e : A.Edge, edge e ∈ Y → vertex e.left ∈ Y → vertex e.right ∈ Y →
    e.l < f e.left ∨ e.r < f e.right

theorem labels_vertices : A.labels A.vertices = univ :=
  eq_univ_of_forall (A.vertex_mem_vertices)

theorem labels_image (S : Set V) : A.labels (vertex '' S) = S :=
  preimage_image_eq _ (fun _ _ ↦ vertex.inj)

variable {A} {f : V → ℕ} {S : Set V} {Y : Set A.Space}

theorem Cuts.within (h : A.Cuts (A.labels Y) f) : A.CutsWithin Y f :=
  fun e _ ↦ h e

theorem Cuts.mono {T : Set V} (h : A.Cuts S f) (ht : T ⊆ S) : A.Cuts T f :=
  fun e hx hy ↦ h e (ht hx) (ht hy)

theorem Separated.mono {T : Set V} (h : A.Separated S) (ht : T ⊆ S) : A.Separated T :=
  h.imp fun _ hf ↦ hf.mono ht

theorem CutsWithin.disjoint (h : A.CutsWithin Y f) {x y : V}
    (hx : vertex x ∈ Y) (hy : vertex y ∈ Y) (hne : x ≠ y)
    {p : A.Space} (hp : p ∈ Y) (hp' : p ∈ A.star x (f x)) (hq : p ∈ A.star y (f y)) :
    False := by
  cases p with
  | vertex z => exact hne ((vertex_mem_star.mp hp').symm.trans (vertex_mem_star.mp hq))
  | edge e =>
    rcases Edge.ends hne (edge_mem_star.mp hp') (edge_mem_star.mp hq) with
      ⟨rfl, rfl, hl, hr⟩ | ⟨rfl, rfl, hl, hr⟩
    · exact (h e hp hx hy).elim hl.not_gt hr.not_gt
    exact (h e hp hy hx).elim hl.not_gt hr.not_gt

theorem Cuts.disjoint (h : A.Cuts S f) {x y : V}
    (hx : x ∈ S) (hy : y ∈ S) (hne : x ≠ y) :
    Disjoint (A.star x (f x)) (A.star y (f y)) := by
  apply disjoint_left.mpr
  rintro (z | e) hp hq
  · exact hne ((vertex_mem_star.mp hp).symm.trans (vertex_mem_star.mp hq))
  rcases Edge.ends hne (edge_mem_star.mp hp) (edge_mem_star.mp hq) with
    ⟨rfl, rfl, hl, hr⟩ | ⟨rfl, rfl, hl, hr⟩
  · exact (h e hx hy).elim hl.not_gt hr.not_gt
  exact (h e hy hx).elim hl.not_gt hr.not_gt

/-- A disjoint expansion supplies a cutoff on every vertex it contains. -/
theorem separated_of_expands (h : Expands Y) : A.Separated (A.labels Y) := by
  classical
  obtain ⟨U, hu, hd⟩ := h
  have choose (x : V) : ∃ k, ∀ hx : vertex x ∈ Y, A.star x k ⊆ U ⟨vertex x, hx⟩ := by
    by_cases hx : vertex x ∈ Y
    · obtain ⟨k, hk⟩ := star_of_open (hu ⟨_, hx⟩).1 (hu ⟨_, hx⟩).2
      exact ⟨k, fun _ ↦ hk⟩
    exact ⟨0, fun h ↦ (hx h).elim⟩
  choose f hf using choose
  refine ⟨f, fun e hx hy ↦ ?_⟩
  by_contra! he
  have hn : (⟨vertex e.left, hx⟩ : Y) ≠ ⟨vertex e.right, hy⟩ :=
    fun h ↦ e.ne (vertex.inj (congrArg Subtype.val h))
  exact disjoint_left.mp (hd hn) (hf _ hx (edge_mem_star.mpr (.inl ⟨rfl, he.1⟩)))
    (hf _ hy (edge_mem_star.mpr (.inr ⟨rfl, he.2⟩)))

end Data

end TopologyByExample.MooreGraphs
