/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Median

/-!
# Closed ends and discreteness of branching

A maximal point above any prescribed point in a rooted dendrite is a leaf.
Compactness of the leaf set gives a finite list of directions controlling a
neighborhood of a nonleaf. All nearby branch points other than the root
are medians of the root and two points of this list.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {p q x y z : X}

/-- The part above x with respect to the root p. -/
def above (p x : X) := {y | x ∈ arcHull p y}

section Rooted

variable [Tree X]

/-- Rooted upper cones are closed because the opposite direction is open. -/
theorem closed_above (p x : X) : IsClosed (above p x) := by
  have he : above p x = (side x p)ᶜ := by
    ext y
    simp only [above, mem_ofPred_eq, mem_compl_iff, side_iff, not_not]
  exact he.symm ▸ (side_open x p).isClosed_compl

/-- Moving farther from the root shrinks the upper cone. -/
theorem above_subset (h : x ∈ arcHull p y) : above p y ⊆ above p x :=
  fun z hz ↦ subarc (left_mem_arcHull p z) hz h

/-- The rooted order is antisymmetric. -/
theorem above_antisymm (h : x ∈ arcHull p y) (h' : y ∈ arcHull p x) : x = y :=
  (first_last h h' (right_mem_arcHull _ _)).symm

/-- Every point can be extended away from a root as far as some leaf. -/
theorem exists_leaf (p x : X) : ∃ e, Leaf e ∧ x ∈ arcHull p e := by
  let S := range (above p)
  obtain ⟨D, hd, hmin⟩ := zorn_superset_nonempty S (fun c hc hch hne ↦ by
    have : Nonempty c := hne.to_subtype
    have hcl (d) (h : d ∈ c) : IsClosed d := by
      obtain ⟨y, rfl⟩ := hc h
      exact closed_above p y
    have hnon (d) (h : d ∈ c) : d.Nonempty := by
      obtain ⟨y, rfl⟩ := hc h
      exact ⟨y, right_mem_arcHull p y⟩
    have hdir : DirectedOn (· ⊇ ·) c := by
      intro u hu v hv
      rcases hch.total hu hv with h | h
      · exact ⟨u, hu, subset_rfl, h⟩
      · exact ⟨v, hv, h, subset_rfl⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      hdir hnon (fun d h ↦ (hcl d h).isCompact) hcl
    refine ⟨above p y, mem_range_self y, fun d h ↦ ?_⟩
    obtain ⟨z, rfl⟩ := hc h
    exact above_subset (hy _ h)) (above p x) (mem_range_self x)
  obtain ⟨e, rfl⟩ := hmin.prop
  have he (z : X) (hz : e ∈ arcHull p z) : e = z :=
    above_antisymm hz (hmin.2 (mem_range_self z) (above_subset hz) (right_mem_arcHull p e))
  refine ⟨e, fun a b h ↦ ?_, hd (right_mem_arcHull _ _)⟩
  rcases arc_via a p b h with h | h
  · rw [arcHull_comm] at h
    exact Or.inl (he a h)
  · exact Or.inr (he b h)

/-- Every nonempty direction contains a leaf. -/
theorem leaf_in_side (h : x ≠ p) : ∃ e ∈ side p x, Leaf e := by
  obtain ⟨e, he, hs⟩ := exists_leaf p x
  exact ⟨e, forward hs h, he⟩

/-- A nonempty open subset of a nondegenerate dendrite cannot be a singleton. -/
theorem another [Nontrivial X] {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ y ∈ U, y ≠ x := by
  by_contra! h
  have he : U = {x} := Subset.antisymm (fun y hy ↦ h y hy) (singleton_subset_iff.mpr hx)
  have hc : IsClosed U := by rw [he]; exact isClosed_singleton
  have hu := IsClopen.eq_univ (show IsClopen U from ⟨hc, ho⟩) ⟨x, hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (h _ (hu.symm ▸ mem_univ y))

/-- Every open subset containing a point contains an open connected neighborhood. -/
theorem connected_inside {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ IsConnected V :=
  ⟨connectedComponentIn U x, connectedComponentIn_subset _ _, ho.connectedComponentIn,
    mem_connectedComponentIn hx, isConnected_connectedComponentIn_iff.mpr hx⟩

end Rooted

variable [ClosedEnds X]

/-- A nonleaf has a neighborhood all of whose other points are regular. -/
theorem regular_near (hp : ¬ Leaf p) :
    ∃ V, IsOpen V ∧ p ∈ V ∧ ∀ x ∈ V, x ≠ p → x ∈ regular X := by
  classical
  let E := {e : X | Leaf e}
  have hc : IsCompact E := ClosedEnds.closed.isCompact
  choose v hv hvp hve using fun e : E ↦
    exists_between (show p ≠ e.val from fun h ↦ hp (h.symm ▸ e.property))
  let D (e : E) := side (v e) e.val
  have hD : E ⊆ ⋃ e, D e := fun e he ↦ mem_iUnion.mpr
    ⟨⟨e, he⟩, side_self (Ne.symm (hve ⟨e, he⟩))⟩
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover D (fun e ↦ side_open _ _) hD
  let U := ⋂ e : s, side (v e) p
  have hu : IsOpen U := isOpen_iInter_of_finite fun _ ↦ side_open _ _
  have hpu : p ∈ U := mem_iInter.mpr fun e ↦ side_self (Ne.symm (hvp e))
  let A := range fun t : s × s ↦ median p (v t.1) (v t.2)
  have hA : (A \ {p}).Finite := (finite_range _).subset sdiff_subset
  let V := U \ (A \ {p})
  have ho : IsOpen V := hu.sdiff hA.isClosed
  have hV : ∀ x ∈ V, x ≠ p → x ∉ branches X := by
    intro x hx hne hb
    have find (a : X) (ha : a ≠ x) (hpa : x ∈ arcHull p a) :
        ∃ i : s, x ∈ arcHull p (v i) ∧ v i ∈ side x a := by
      obtain ⟨e, he, hel⟩ := leaf_in_side ha
      obtain ⟨i, hi, he'⟩ := mem_iUnion₂.mp (hs hel)
      have hxe := separates hpa he
      have hvi := separates (hv i) he'
      have hxs : x ∈ side (v i) p := mem_iInter.mp hx.1 ⟨i, hi⟩
      have hxv := before hxe hvi hxs
      have hve' : v i ∈ side x e := by
        have hy : x ∉ arcHull (v i) e := fun h ↦
          disjoint_left.mp (side_disjoint hvi) hxs (side_swap (forward h (side_ne hxs)))
        exact side_swap (side_iff.mpr hy)
      exact ⟨⟨i, hi⟩, hxv, (side_eq he).symm ▸ hve'⟩
    obtain ⟨a, b, ha, hb, hab, hpa, hpb⟩ := two_away hb p
    obtain ⟨i, hi, hia⟩ := find a ha hpa
    obtain ⟨j, hj, hjb⟩ := find b hb hpb
    have hij : x ∈ arcHull (v i) (v j) := by
      have h := separates hab hjb
      rw [arcHull_comm] at h ⊢
      exact separates h hia
    exact hx.2 ⟨⟨(i, j), (eq_median hi hj hij).symm⟩, hne⟩
  refine ⟨V, ho, ⟨hpu, fun h ↦ h.2 rfl⟩, ?_⟩
  intro x hx hne hcl
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hcl (V \ {p}) (ho.sdiff isClosed_singleton)
    ⟨hx, hne⟩
  exact hV y hy.1 hy.2 hy'

/-- A nonleaf which is not a branch point is regular. -/
theorem regular_of_nonleaf (hp : ¬ Leaf p) (hb : p ∉ branches X) : p ∈ regular X := by
  obtain ⟨V, ho, hv, he⟩ := regular_near hp
  intro hcl
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hcl V ho hv
  exact he x hx (fun e ↦ hb (e ▸ hx')) (subset_closure hx')

/-- Ordinary points, away from branches and leaves, are dense. -/
theorem ordinary [Nontrivial X] {U : Set X} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, ¬ Leaf x ∧ x ∈ regular X := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨V, hs, hv, hpv, hc⟩ := connected_inside ho hp
  obtain ⟨q, hq, hqp⟩ := another hv hpv
  obtain ⟨x, hx, hxp, hxq⟩ := exists_between (Ne.symm hqp)
  have hu := hs (arcHull_subset hc.isPreconnected hpv hq hx)
  have hn := nonleaf hx hxp hxq
  obtain ⟨W, hw, hxw, hr⟩ := regular_near hn
  obtain ⟨y, ⟨hy, hy', hyl⟩, hne⟩ := another
    (ho.inter (hw.inter (ClosedEnds.closed (X := X)).isOpen_compl)) ⟨hu, hxw, hn⟩
  exact ⟨y, hy, hyl, hr y hy' hne⟩

end TopologyByExample.DendriteC2
