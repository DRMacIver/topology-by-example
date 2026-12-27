/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversNetwork
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.PrivateExtension
import Mathlib.Tactic.TypeStar

/-!
# Locally finite π-base layers in private extensions

A π-base must contain every leaf singleton. Local finiteness of such
a family can be tested in the original space using the root singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrivateExtension
variable {X : Type*} [TopologicalSpace X]

private theorem locally_finite_leaves {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (i : Bool) : LocallyFinite (fun d : D ↦ ({leaf d.val i} : Set (PrivateExtension X))) :=
  ((locallyFinite_closed_discrete hc hd).preimage_continuous continuous_proj).subset
    fun _ ↦ singleton_subset_iff.mpr rfl

/-- Closed discrete layers on the base give locally finite singleton layers upstairs. -/
theorem sigmaLocallyFinitePiBase [SigmaClosedDiscreteSpace X] :
    SigmaLocallyFinitePiBase (PrivateExtension X) := by
  obtain ⟨D, he, hd⟩ := SigmaClosedDiscreteSpace.out (X := X)
  let F (n : ℕ) : D n ⊕ D n → Set (PrivateExtension X) :=
    Sum.elim (fun d ↦ {leaf d.val false}) (fun d ↦ {leaf d.val true})
  refine SigmaLocallyFinitePiBase.of_indexed (F := F) ?_
    (fun n ↦ (locally_finite_leaves (hd n).1 (hd n).2 false).sumElim
      (locally_finite_leaves (hd n).1 (hd n).2 true)) ?_
  · rintro n (d | d) <;> exact open_leaf _ _
  rintro U hu ⟨a, ha⟩
  obtain ⟨x, i, hi⟩ : ∃ x i, leaf x i ∈ U := by
    cases a with
    | leaf x i => exact ⟨x, i, ha⟩
    | base x => exact ⟨x, true, hu.2 x ha true⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp he x
  cases i
  · exact ⟨n, .inl ⟨x, hn⟩, singleton_nonempty _, singleton_subset_iff.mpr hi⟩
  exact ⟨n, .inr ⟨x, hn⟩, singleton_nonempty _, singleton_subset_iff.mpr hi⟩

private theorem locally_finite_roots {D : Set X}
    (hl : LocallyFinite (fun d : D ↦ ({leaf d.val true} : Set (PrivateExtension X)))) :
    LocallyFinite (fun d : D ↦ ({d.val} : Set X)) := by
  intro x
  obtain ⟨U, hu, hs⟩ := hl (base x)
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  refine ⟨_, ho.1.mem_nhds hx, hs.subset ?_⟩
  rintro d ⟨_, rfl, hd⟩
  exact ⟨_, rfl, hv (ho.2 d.val hd true)⟩

/-- Over a T₁ space every locally finite π-base layer gives a closed discrete
set of roots, and all the layers together cover the original space. -/
theorem sigmaClosedDiscrete_of_piBase [T1Space X]
    (h : SigmaLocallyFinitePiBase (PrivateExtension X)) : SigmaClosedDiscreteSpace X := by
  obtain ⟨B, hb, hl⟩ := h
  let D (n : ℕ) := {x : X | {leaf x true} ∈ B n}
  refine ⟨D, iUnion_eq_univ_iff.mpr fun x ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨U, hu, hs⟩ := hb.2 _ (open_leaf x true) (singleton_nonempty _)
    obtain ⟨y, hy⟩ := (hb.1 U hu).2
    have hy' : y = leaf x true := hs hy
    have he : U = {leaf x true} := Subset.antisymm hs (singleton_subset_iff.mpr (hy' ▸ hy))
    rw [he] at hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact ⟨n, hn⟩
  let g (d : D n) : B n := ⟨{leaf d.val true}, d.property⟩
  have hi : Function.Injective g := by
    intro x y e
    exact Subtype.ext (leaf.inj (singleton_injective (congrArg Subtype.val e))).1
  exact closed_discrete_of_locallyFinite (locally_finite_roots ((hl n).comp_injective hi))

end TopologyByExample.PrivateExtension
