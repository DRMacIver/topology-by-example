/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Unindexed
public import TopologyByExample.Forcing.Model.Expressions

/-!
# Corson families as relations

Represent a family by its set of distinct closed-open pairs. Point
countability survives this quotient because a definable image of a
countable set is countable in ZF. Both projections of a set of pairs
give internal functions. This removes the unbounded index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ I F U R : ZFSet.{u}}

/-- The pairs whose open side contains the point. -/
def incident (R x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z ↦ x ∈ pairRight z) R

theorem incident_mem (hr : R ∈ M) {x : ZFSet.{u}} (hx : x ∈ M) : incident R x ∈ M :=
  sep_mem_of_definable (by zfdef) hr

/-- The intrinsic condition on the relation, without a parametrisation. -/
def CorsonRelation (M : Set ZFSet.{u}) (X τ R : ZFSet.{u}) : Prop :=
  (∀ z ∈ R, X \ pairLeft z ∈ τ ∧ pairRight z ∈ τ ∧ pairLeft z ⊆ pairRight z) ∧
    (∀ x ∈ X, IsCountableIn M (incident R x)) ∧
    ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ z ∈ R,
      (x ∈ pairLeft z ∧ y ∉ pairRight z) ∨ (y ∈ pairLeft z ∧ x ∉ pairRight z)

/-- Only subsets of the square of the power set have to be considered. -/
def HasCorsonRelation (M : Set ZFSet.{u}) [TransitiveZF M] (X τ : ZFSet.{u}) : Prop :=
  ∃ R ∈ powersetIn M (ZFSet.prod (powersetIn M X) (powersetIn M X)), CorsonRelation M X τ R

theorem CorsonFamily.relation (h : CorsonFamily M X τ I F U) (hx : X ∈ M) (hi : I ∈ M)
    (hf : F ∈ funsIn M I (powersetIn M X)) (hu : U ∈ funsIn M I (powersetIn M X)) :
    HasCorsonRelation M X τ := by
  have hp := powersetIn_mem hx
  obtain ⟨hf, hfn⟩ := (mem_funsIn hi hp).mp hf
  obtain ⟨hu, hun⟩ := (mem_funsIn hi hp).mp hu
  let c (i : ZFSet.{u}) := ZFSet.pair (apply F i) (apply U i)
  let R := imageOf I c
  have hr : R ∈ M := by unfold R c; zfmem
  refine ⟨R, (mem_powersetIn (prod_mem hp hp)).mpr ⟨hr, fun z hz ↦ ?_⟩, ?_, ?_, ?_⟩
  · obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hfn hi, apply_mem_codomain hun hi⟩
  · intro z hz
    obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hz
    simpa only [c, pairLeft_pair, pairRight_pair] using h.1 i hi
  · intro x hxx
    obtain ⟨J, hj, hc, hs⟩ := h.2.1 x hxx
    have hjm := trans (powersetIn_mem hi) hj
    obtain ⟨hk, hk'⟩ := (SizeBound.countable M).image (f := c) hjm hc
      (fun i h ↦ pair_mem (apply_mem hf (trans hjm h)) (apply_mem hu (trans hjm h)))
      (by unfold c; zfdef)
    refine isCountableIn_of_subset (incident_mem hr (trans hx hxx)) hk (fun z hz ↦ ?_) hk'
    obtain ⟨hz, h'⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hz
    exact mem_imageOf.mpr ⟨i, hs i hi (by simpa only [c, pairRight_pair] using h'), rfl⟩
  · intro x hx y hy hne
    obtain ⟨i, hi, he⟩ := h.2.2 x hx y hy hne
    exact ⟨_, mem_imageOf.mpr ⟨i, hi, rfl⟩,
      by simpa only [c, pairLeft_pair, pairRight_pair] using he⟩

theorem CorsonRelation.family (h : CorsonRelation M X τ R) (hx : X ∈ M)
    (hr : R ∈ powersetIn M (ZFSet.prod (powersetIn M X) (powersetIn M X))) :
    HasCorsonFamily M X τ := by
  have hp := powersetIn_mem hx
  obtain ⟨hr, hs⟩ := (mem_powersetIn (prod_mem hp hp)).mp hr
  obtain ⟨F, hf, hfn, hf'⟩ := exists_graph_of_definable hr hp
    (P := fun z A ↦ A = pairLeft z) (by zfdef) (fun z hz ↦ by
      obtain ⟨A, ha, B, _, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
      exact ⟨A, ha, (pairLeft_pair _ _).symm⟩) (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  obtain ⟨U, hu, hun, hu'⟩ := exists_graph_of_definable hr hp
    (P := fun z B ↦ B = pairRight z) (by zfdef) (fun z hz ↦ by
      obtain ⟨A, _, B, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
      exact ⟨B, hb, (pairRight_pair _ _).symm⟩) (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  refine ⟨R, hr, F, (mem_funsIn hr hp).mpr ⟨hf, hfn⟩, U,
    (mem_funsIn hr hp).mpr ⟨hu, hun⟩, ?_, ?_, ?_⟩
  · intro z hz
    rw [hf' z hz, hu' z hz]
    exact h.1 z hz
  · intro x hxx
    refine ⟨_, (mem_powersetIn hr).mpr ⟨incident_mem hr (trans hx hxx), ZFSet.sep_subset⟩,
      h.2.1 x hxx, fun z hz hv ↦ ZFSet.mem_sep.mpr ⟨hz, ?_⟩⟩
    rwa [← hu' z hz]
  · intro x hx y hy hne
    obtain ⟨z, hz, he⟩ := h.2.2 x hx y hy hne
    exact ⟨z, hz, by rw [hf' z hz, hu' z hz]; exact he⟩

theorem hasCorsonFamily_iff_relation (hx : X ∈ M) :
    HasCorsonFamily M X τ ↔ HasCorsonRelation M X τ := by
  constructor
  · rintro ⟨I, hi, F, hf, U, hu, h⟩
    exact h.relation hx hi hf hu
  · rintro ⟨R, hr, h⟩
    exact h.family hx hr

end TopologyByExample.Forcing.Internal
