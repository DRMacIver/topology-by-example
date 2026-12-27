/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Core
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Lifting symmetries of the clopen tests

A permutation of points and a permutation of labels preserving incidence
lift to a homeomorphism. Two finite lists of representatives then suffice
to control the number of orbits of the resulting space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.CubeBeta

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

/-- A simultaneous permutation preserving the incidence relation. -/
structure Symmetry (D : Diagram K L) where
  /-- Permutation of the core. -/
  move : Equiv.Perm K
  /-- Permutation of the labels. -/
  labels : Equiv.Perm L
  /-- The result of each test is unchanged. -/
  compat : ∀ l x, move x ∈ D.test (labels l) ↔ x ∈ D.test l

namespace Symmetry

variable (a : Symmetry D)

/-- Invert both permutations. -/
def symm : Symmetry D where
  move := a.move.symm
  labels := a.labels.symm
  compat l x := by simpa using (a.compat (a.labels.symm l) (a.move.symm x)).symm

/-- Act on all five kinds of points. -/
def act : Space D → Space D
  | hub => hub
  | tip => tip
  | leaf l => leaf (a.labels l)
  | joint l => joint (a.labels l)
  | core x => core (a.move x)

private theorem act_blocks (l : L) (z : Space D) :
    blocks l (a.act z) ↔ blocks (a.labels.symm l) z := by
  cases z with
  | hub | tip => exact Iff.rfl
  | leaf m | joint m => exact a.labels.eq_symm_apply.symm
  | core x =>
    change a.move x ∈ D.test l ↔ _
    simpa [blocks] using a.compat (a.labels.symm l) x

private theorem pre_wing [DecidableEq L] (z : Space D) (G : Finset L) :
    a.act z ∈ wing D G ↔ z ∈ wing D (G.image a.labels.symm) := by
  constructor
  · intro h m hm
    obtain ⟨l, hl, rfl⟩ := Finset.mem_image.mp hm
    exact fun hb ↦ h l hl ((a.act_blocks l z).mpr hb)
  exact fun h l hl hb ↦ h _ (Finset.mem_image_of_mem _ hl) ((a.act_blocks _ _).mp hb)

theorem continuous : Continuous a.act := by
  classical
  refine continuous_def.mpr fun U ho ↦ open_iff.mpr ?_
  intro z hz
  obtain ⟨G, hg, hs⟩ := open_iff.mp ho (a.act z) hz
  cases z with
  | leaf l | hub => exact ⟨∅, rfl, singleton_subset_iff.mpr hz⟩
  | joint l =>
    refine ⟨∅, basic_empty _, ?_⟩
    rintro _ (rfl | rfl | rfl)
    · exact hz
    · exact hs (by simp [basic, act, fork])
    exact hs (by simp [basic, act, fork])
  | tip | core _ =>
    exact ⟨_, (a.pre_wing _ G).mp hg, fun _ h ↦ hs ((a.pre_wing _ _).mpr h)⟩

/-- Homeomorphism induced by a symmetry of the tests. -/
def homeo : Space D ≃ₜ Space D where
  toFun := a.act
  invFun := a.symm.act
  left_inv := by intro z; cases z <;> simp [act, symm]
  right_inv := by intro z; cases z <;> simp [act, symm]
  continuous_toFun := a.continuous
  continuous_invFun := a.symm.continuous

end Symmetry

/-- Two finite lists of representatives, one for core points and one for labels. -/
def Few (D : Diagram K L) : Prop :=
  ∃ (A : Set K) (B : Set L), A.Finite ∧ B.Finite ∧
    (∀ x, ∃ a : Symmetry D, a.move x ∈ A) ∧ (∀ l, ∃ a : Symmetry D, a.labels l ∈ B)

theorem finite_orbits (h : Few D) : FinitelyManyOrbitsSpace (Space D) := by
  obtain ⟨A, B, ha, hb, hk, hl⟩ := h
  let S : Set (Space D) := insert hub (insert tip (core '' A ∪ leaf '' B ∪ joint '' B))
  have hc : S.Finite :=
    (((ha.image _).union (hb.image _)).union (hb.image _)).insert _ |>.insert _
  let q := Quotient.mk (homeoOrbitSetoid (Space D))
  have heq (a : Symmetry D) (z : Space D) : q (a.homeo z) = q z :=
    Eq.symm (Quotient.sound (s := homeoOrbitSetoid (Space D)) ⟨a.homeo, rfl⟩)
  have hs : ∀ z, q z ∈ q '' S := by
    rintro (⟨⟩ | ⟨⟩ | l | l | x)
    · exact mem_image_of_mem _ (Or.inl rfl)
    · exact mem_image_of_mem _ (Or.inr (Or.inl rfl))
    · obtain ⟨a, he⟩ := hl l
      exact ⟨_, Or.inr (Or.inr (Or.inl (Or.inr (mem_image_of_mem _ he)))),
        heq a (leaf l)⟩
    · obtain ⟨a, he⟩ := hl l
      exact ⟨_, Or.inr (Or.inr (Or.inr (mem_image_of_mem _ he))),
        heq a (joint l)⟩
    obtain ⟨a, he⟩ := hk x
    exact ⟨_, Or.inr (Or.inr (Or.inl (Or.inl (mem_image_of_mem _ he)))),
      heq a (core x)⟩
  have he : q '' S = univ := eq_univ_of_forall fun z ↦ Quotient.inductionOn z hs
  exact ⟨finite_univ_iff.mp (he ▸ hc.image q)⟩

end TopologyByExample.CubeBeta
