/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCharacter.Derivative
public import TopologyByExample.Theorems.AlphaDisjoint
public import TopologyByExample.Spaces.WideDiscreteBounds
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The bounding number and the first derivative

Small bases modulo finite suffice for α₁. The errors in refining a
neighbourhood only appear once in the union of the selected tails.
In a Hausdorff space of pointwise countable type this gives a criterion
in terms of the pseudocharacter of the first derivative.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Cardinals CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] {x : X} {κ : Cardinal.{u}}

/-- A basis modulo finite with fewer than 𝔟 members suffices at the
point, even for spaces with no separation properties. -/
theorem HasBaseModFinite.one (h : HasBaseModFinite x κ)
    (hk : κ < Cardinal.lift.{u} boundingNumber) : Selects .one x := by
  obtain ⟨B, hb, hc⟩ := h
  have hB := hc.trans_lt hk
  have : _root_.Small.{0} B := small_of_lift_mk_le_lift (c := boundingNumber)
    (by rw [Cardinal.lift_uzero]; exact hB.le)
  have hs : #(Shrink.{0} B) < boundingNumber := by
    apply Cardinal.lift_lt.{0, u}.mp
    rwa [Cardinal.lift_mk_shrink'']
  let e := equivShrink.{0} B
  apply selects_iff_disjoint.mpr
  intro s ht _
  obtain ⟨A, -, hf, ha⟩ := WideDiscrete.thin (s := s) (fun i ↦ (ht i).1)
    (fun i ↦ (e.symm i).val) (fun i n ↦ (ht n).2.2 _ (hb.1 _ (e.symm i).property)) hs
  refine ⟨A, fun U hu ↦ ?_, hf⟩
  obtain ⟨V, hv, he⟩ := hb.2 U hu
  have hm : (A \ V).Finite := by simpa only [Equiv.symm_apply_apply] using ha (e ⟨V, hv⟩)
  exact (hm.union he).subset fun _ h ↦ or_iff_not_imp_right.mpr fun hn ↦
    ⟨h.1, fun hh ↦ hn ⟨hh, h.2⟩⟩

variable [T2Space X]

/-- The compact sets and their derivative traces can have different
bounds at different points. -/
theorem one_of_outer_bases (h : ∀ x : X, ∃ (K : Set X) (κ : Cardinal.{u}),
    x ∈ K ∧ IsCompact K ∧ OuterBase K κ ∧
    pseudocharacter ↥(K ∩ cbDerivedSet univ) ≤ κ ∧ κ < Cardinal.lift.{u} boundingNumber) :
    Space .one X := by
  constructor
  intro x
  obtain ⟨K, κ, hx, hc, hb, hp, hk⟩ := h x
  exact (baseModFinite_of_psi ((aleph0_le_pseudocharacter _).trans hp)
    hx hc hb Subset.rfl hp).one hk

/-- For a space of pointwise countable type one may measure just the
pseudocharacter on the entire derivative. -/
theorem one_of_type_derived_psi (h : PointwiseCountableType X)
    (hp : pseudocharacter ↥(cbDerivedSet (univ : Set X)) <
      Cardinal.lift.{u} boundingNumber) : Space .one X := by
  obtain ⟨he, hb⟩ := derived_character h
  exact ⟨fun x ↦ ((hb _ (aleph0_le_pseudocharacter _)).mpr he.le x).one hp⟩

end TopologyByExample.Alpha
