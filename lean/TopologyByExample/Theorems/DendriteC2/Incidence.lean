/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Edges

/-!
# The edges incident to a branch point

Every direction from a branch point begins with an edge. Distinct directions
there give distinct edges. The family of closed edges is null, in the sense
that only finitely many edges reaching a sufficiently small neighborhood
can also leave a prescribed larger one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {p q x y : X}

section Tree

variable [Tree X]

/-- A regular arc approaching an exceptional point stays in one open edge. -/
theorem arc_approach (hx : x ∈ regular X)
    (hr : ∀ y ∈ arcHull p x, y ≠ p → y ∈ regular X) :
    p ∈ closure (edgeAt hx).val := by
  apply closure_of_punctured (arc_connected p x).isPreconnected (left_mem_arcHull p x)
    ⟨x, right_mem_arcHull p x, mem_edgeAt hx⟩
  intro y hy hyp
  have hs : arcHull y x ⊆ regular X := by
    intro z hz
    exact hr z (subarc hy (right_mem_arcHull p x) hz)
      (fun e ↦ side_iff.mp (forward hy hyp) (e ▸ hz))
  exact Edge.contains (mem_edgeAt hx) (arc_connected y x).isPreconnected
    (right_mem_arcHull y x) hs (left_mem_arcHull y x)

/-- The family of closed edges is null. -/
theorem null_edges (x : X) {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ ∃ s : Set (Edge X), s.Finite ∧
      ∀ e ∉ s, (closure e.val ∩ V).Nonempty → closure e.val ⊆ U := by
  classical
  choose z hz hzx hzy using fun y : ↥(Uᶜ : Set X) ↦
    exists_between (show x ≠ y.val from fun e ↦ y.property (e ▸ hx))
  let D (y : ↥(Uᶜ : Set X)) := side (z y) y.val
  have hs : Uᶜ ⊆ ⋃ y, D y := fun y hy ↦ mem_iUnion.mpr
    ⟨⟨y, hy⟩, side_self (Ne.symm (hzy ⟨y, hy⟩))⟩
  obtain ⟨s, hs⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover D
    (fun _ ↦ side_open _ _) hs
  let V := ⋂ y : s, side (z y) x
  have hv : IsOpen V := isOpen_iInter_of_finite fun _ ↦ side_open _ _
  have hxv : x ∈ V := mem_iInter.mpr fun y ↦ side_self (Ne.symm (hzx y))
  let A (y : s) := {e : Edge X | z y ∈ e.val}
  have hA (y : s) : (A y).Subsingleton := fun _ he _ hf ↦ Edge.eq he hf
  refine ⟨V, hv, hxv, ⋃ y, A y, finite_iUnion fun y ↦ (hA y).finite, ?_⟩
  rintro e he ⟨a, ha, hav⟩ b hb
  by_contra hn
  obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp (hs hn)
  have hax : a ∈ side (z y) x := mem_iInter.mp hav ⟨y, hy⟩
  have h := separates (hz y) hy'
  rw [arcHull_comm] at h
  exact he (mem_iUnion.mpr ⟨⟨y, hy⟩, Edge.interior hb ha (separates h hax)
    (side_ne hy').symm (side_ne hax).symm⟩)

end Tree

variable [ClosedEnds X]

/-- There is an incident edge in every direction from a branch point. -/
theorem incident_side (hp : p ∈ branches X) (hx : x ≠ p) :
    ∃ e : Edge X, p ∈ closure e.val ∧ e.val ⊆ side p x := by
  obtain ⟨V, ho, hv, hr⟩ := regular_near (branch_nonleaf hp)
  obtain ⟨W, hs, hw, hpw, hc⟩ := connected_inside ho hv
  obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp (side_closure hx) W hw hpw
  have har := hr a (hs ha) (side_ne ha')
  let e := edgeAt har
  have hs' : e.val ⊆ {p}ᶜ := fun _ hu he ↦ regular_not_branch (e.subset hu) (he.symm ▸ hp)
  have he : e.val ⊆ side p a :=
    e.connected.isPreconnected.subset_connectedComponentIn (mem_edgeAt har) hs'
  refine ⟨e, arc_approach (p := p) har ?_, (side_eq ha').symm ▸ he⟩
  exact fun _ hy hne ↦ hr _ (hs (arcHull_subset hc.isPreconnected hpw ha hy)) hne

/-- At least three edges issue from a branch point. -/
theorem incident_three (hp : p ∈ branches X) :
    ∃ e : Fin 3 → Edge X, Injective e ∧ ∀ i, p ∈ closure (e i).val := by
  obtain ⟨z, hz, hz'⟩ := hp
  have hp : p ∈ branches X := ⟨z, hz, hz'⟩
  choose e he hs using fun i ↦ incident_side hp (hz i)
  refine ⟨e, ?_, he⟩
  intro i j h
  obtain ⟨x, hx⟩ := (e i).connected.nonempty
  by_contra hne
  exact disjoint_left.mp (side_disjoint (hz' hne)) (hs i hx) (hs j (h ▸ hx))

/-- Choose two different incident edges. -/
theorem incident_two (hp : p ∈ branches X) :
    ∃ e f : Edge X, e ≠ f ∧ p ∈ closure e.val ∧ p ∈ closure f.val := by
  obtain ⟨e, hi, he⟩ := incident_three hp
  exact ⟨e 0, e 1, hi.ne (by decide), he 0, he 1⟩

/-- One can avoid a prescribed edge and a prescribed second point. -/
theorem alternative (hp : p ∈ branches X) (hpq : p ≠ q) (e : Edge X) :
    ∃ f : Edge X, f ≠ e ∧ p ∈ closure f.val ∧ q ∉ closure f.val := by
  obtain ⟨d, hi, hd⟩ := incident_three hp
  have aux (i j : Fin 3) (hij : i ≠ j) (hi' : d i ≠ e) (hj' : d j ≠ e) :
      ∃ f : Edge X, f ≠ e ∧ p ∈ closure f.val ∧ q ∉ closure f.val := by
    by_cases h : q ∈ closure (d i).val
    · exact ⟨d j, hj', hd j, fun h' ↦ hpq (Edge.common (hi.ne hij) (hd i) (hd j) h h')⟩
    · exact ⟨d i, hi', hd i, h⟩
  by_cases h₀ : d 0 = e
  · subst e
    exact aux 1 2 (by decide) (hi.ne (by decide)) (hi.ne (by decide))
  by_cases h₁ : d 1 = e
  · subst e
    exact aux 0 2 (by decide) h₀ (hi.ne (by decide))
  exact aux 0 1 (by decide) h₀ h₁

end TopologyByExample.DendriteC2
