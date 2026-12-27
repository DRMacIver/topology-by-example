/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Tactic.TypeStar

/-!
# Products and intersections of closures

Replace each open set by a nonempty open box. Choose common
points of the closures in every coordinate and assemble the points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]

private theorem rectangle {U : Set (X × Y)} (h : IsOpen U ∧ U.Nonempty) :
    ∃ s t, IsOpen s ∧ s.Nonempty ∧ IsOpen t ∧ t.Nonempty ∧ closure s ×ˢ closure t ⊆ closure U := by
  obtain ⟨ho, ⟨⟨x, y⟩, hp⟩⟩ := h
  obtain ⟨s, hs, t, ht, hst⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hp)
  refine ⟨interior s, interior t, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hs⟩,
    isOpen_interior, ⟨y, mem_interior_iff_mem_nhds.mpr ht⟩, ?_⟩
  rw [← closure_prod_eq]
  exact closure_mono ((Set.prod_mono interior_subset interior_subset).trans hst)

private theorem box {U : Set (∀ i, A i)} (h : IsOpen U ∧ U.Nonempty) :
    ∃ S : ∀ i, Set (A i), (∀ i, IsOpen (S i) ∧ (S i).Nonempty) ∧
      ∀ x, (∀ i, x i ∈ closure (S i)) → x ∈ closure U := by
  obtain ⟨ho, x, hx⟩ := h
  obtain ⟨I, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  have ht (i : ι) : ∃ s : Set (A i), (IsOpen s ∧ s.Nonempty) ∧ (i ∈ I → s ⊆ V i) := by
    by_cases hi : i ∈ I
    · exact ⟨V i, ⟨(hv i hi).1, x i, (hv i hi).2⟩, fun _ ↦ Subset.rfl⟩
    exact ⟨univ, ⟨isOpen_univ, x i, trivial⟩, fun h ↦ (hi h).elim⟩
  choose S hS hsub using ht
  exact ⟨S, hS, fun y hy ↦ closure_mono hs (mem_closure_pi.mpr fun i hi ↦
    closure_mono (hsub i hi) (hy i))⟩

/-- A binary product preserves the two-set condition. -/
theorem AntiUrysohnSpace.prod [AntiUrysohnSpace X] [AntiUrysohnSpace Y] :
    AntiUrysohnSpace (X × Y) := by
  constructor
  intro U V hu hn hv hm
  obtain ⟨s, t, hs, hns, ht, hnt, hst⟩ := rectangle ⟨hu, hn⟩
  obtain ⟨a, b, ha, hna, hb, hnb, hab⟩ := rectangle ⟨hv, hm⟩
  obtain ⟨x, hxs, hxa⟩ := AntiUrysohnSpace.meet s a hs hns ha hna
  obtain ⟨y, hyt, hyb⟩ := AntiUrysohnSpace.meet t b ht hnt hb hnb
  exact ⟨(x, y), hst ⟨hxs, hyt⟩, hab ⟨hxa, hyb⟩⟩

/-- A binary product preserves superconnectedness. -/
theorem SuperconnectedSpace.prod [SuperconnectedSpace X] [SuperconnectedSpace Y] :
    SuperconnectedSpace (X × Y) := by
  constructor
  intro S hf hn ho
  have := hf.to_subtype
  have := hn.to_subtype
  choose U V hu hnu hv hnv hs using fun i : S ↦ rectangle (ho i.val i.property)
  obtain ⟨x, hx⟩ := SuperconnectedSpace.elim U hu hnu
  obtain ⟨y, hy⟩ := SuperconnectedSpace.elim V hv hnv
  exact ⟨(x, y), fun s h ↦ hs ⟨s, h⟩ ⟨hx _, hy _⟩⟩

/-- An arbitrary product preserves the two-set condition. -/
theorem AntiUrysohnSpace.pi [∀ i, AntiUrysohnSpace (A i)] :
    AntiUrysohnSpace (∀ i, A i) := by
  constructor
  intro U V hu hn hv hm
  obtain ⟨s, hs, ha⟩ := box ⟨hu, hn⟩
  obtain ⟨t, ht, hb⟩ := box ⟨hv, hm⟩
  choose x hx using fun i ↦ AntiUrysohnSpace.meet _ _ (hs i).1 (hs i).2 (ht i).1 (ht i).2
  exact ⟨x, ha x (fun i ↦ (hx i).1), hb x (fun i ↦ (hx i).2)⟩

/-- An arbitrary product preserves superconnectedness. -/
theorem SuperconnectedSpace.pi [∀ i, SuperconnectedSpace (A i)] :
    SuperconnectedSpace (∀ i, A i) := by
  constructor
  intro S hf hn ho
  have := hf.to_subtype
  have := hn.to_subtype
  choose U hu hs using fun i : S ↦ box (ho i.val i.property)
  choose x hx using fun j ↦ SuperconnectedSpace.elim (fun i ↦ U i j)
    (fun i ↦ (hu i j).1) fun i ↦ (hu i j).2
  exact ⟨x, fun s h ↦ hs ⟨s, h⟩ x fun j ↦ hx j _⟩

end TopologyByExample
