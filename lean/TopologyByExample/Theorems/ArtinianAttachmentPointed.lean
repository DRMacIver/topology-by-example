/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachment
public import TopologyByExample.Theorems.ArtinianFiniteUnit
import all TopologyByExample.Theorems.PointedContractionLaws
import TopologyByExample.Theorems.ArtinianDeformationUnit
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions of a finite chain attachment

All the chains can be collapsed to their marks by a two-step homotopy.
For a basepoint in a chain leave that chain untouched, contract the old
space to its mark and finish within the chain and its mark.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap
open scoped unitInterval

namespace TopologyByExample.ChainAttachment

variable {X ι : Type*} {a : ι → X} {n : ℕ} {m : Fin (n + 1)} [TopologicalSpace X]

/-- A continuous map out of the attachment is specified by a continuous map
on the old space and monotone maps on the chains satisfying the links. -/
theorem continuous_of_parts {B : Type*} [TopologicalSpace B] {f : ChainAttachment a m → B}
    (hx : Continuous (f ∘ old)) (ht : ∀ i j k, j ≤ k → f (arm i j) ⤳ f (arm i k))
    (hc : ∀ i, f (arm i m) ⤳ f (old (a i))) : Continuous f :=
  continuous_def.mpr fun _ ho ↦ ⟨ho.preimage hx, fun i j k h ↦ (ht i j k h).mem_open ho,
    fun i ↦ (hc i).mem_open ho⟩

/-- The inclusion of the original space. -/
@[expose] def inclusion : C(X, ChainAttachment a m) := ⟨old, old_closed.continuous⟩

/-- The retraction to the original space. -/
@[expose] def retraction : C(ChainAttachment a m, X) := ⟨project, continuous_project⟩

/-- The projection is inverse to the inclusion on original points. -/
theorem retraction_inclusion (x : X) : retraction (a := a) (m := m) (inclusion x) = x := rfl

private def clamp : ChainAttachment a m → ChainAttachment a m
  | old x => old x
  | arm i j => arm i (min j m)

private def clampMap : C(ChainAttachment a m, ChainAttachment a m) :=
  ⟨clamp, continuous_of_parts old_closed.continuous
    (fun _ _ _ h ↦ arm_spec.mpr ⟨rfl, min_le_min_right _ h⟩)
    (fun i ↦ below i (min_le_right _ _))⟩

private theorem clamp_id (x : ChainAttachment a m) : clampMap x ⤳ x := by
  cases x with
  | old => exact specializes_rfl
  | arm => exact arm_spec.mpr ⟨rfl, min_le_left _ _⟩

private theorem clamp_ret (x : ChainAttachment a m) : clampMap x ⤳ inclusion (retraction x) := by
  cases x with
  | old => exact specializes_rfl
  | arm i => exact below i (min_le_right _ _)

/-- Collapsing all chains is homotopic to the identity. -/
theorem homotopic :
    (ContinuousMap.id (ChainAttachment a m)).Homotopic (inclusion.comp retraction) :=
  (SpecializationContractions.homotopic_of_specializes
    (g := ContinuousMap.id _) clamp_id).symm.trans
    (SpecializationContractions.homotopic_of_specializes clamp_ret)

open PointedContractions

private theorem pointed_old (x : X)
    (h : HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) :
    HomotopicRel (ContinuousMap.id (ChainAttachment a m)) (ContinuousMap.const _ (old x))
      {old x} := by
  apply ArtinianSpace.lift_pointed retraction inclusion (fun _ ↦ rfl)
    (D := {old x}) _ x (mem_singleton _) h
  exact (relative_of_specializes (g := ContinuousMap.id _) _ clamp_id rfl).symm.trans
    (relative_of_specializes _ clamp_ret rfl)

section Selected

attribute [local simp] specializes_rfl

variable [DecidableEq ι]

private def select {B : Type*} (i : ι) (F : X → B) (g : Fin (n + 1) → B) :
    ChainAttachment a m → B
  | old x => F x
  | arm k j => if k = i then g j else F (a k)

private theorem continuous_select {B : Type*} [TopologicalSpace B] (i : ι)
    {F : X → B} {g : Fin (n + 1) → B} (hf : Continuous F)
    (hg : ∀ j k, j ≤ k → g j ⤳ g k) (hl : g m ⤳ F (a i)) :
    Continuous (select (a := a) (m := m) i F g) := by
  refine continuous_of_parts hf ?_ ?_
  · intro k j l h
    by_cases he : k = i <;> simp only [select, he, ite_true, ite_false]
    · exact hg _ _ h
    exact specializes_rfl
  intro k
  by_cases he : k = i
  · subst k; simpa [select] using hl
  simp [select, he]

private def partialClamp (i : ι) : ChainAttachment a m → ChainAttachment a m
  | old x => old x
  | arm k j => if k = i then arm k j else arm k (min j m)

private def partialMap (i : ι) : C(ChainAttachment a m, ChainAttachment a m) := by
  refine ⟨partialClamp i, continuous_of_parts old_closed.continuous ?_ ?_⟩
  · intro k j l h
    by_cases he : k = i
    · simp [partialClamp, he, h]
    simp [partialClamp, he, min_le_min_right _ h]
  intro k
  simp [partialClamp]

private def leave (i : ι) : C(ChainAttachment a m, ChainAttachment a m) :=
  ⟨select i old (arm i), continuous_select i old_closed.continuous
    (fun _ _ h ↦ arm_spec.mpr ⟨rfl, h⟩) (below i le_rfl)⟩

private def stop (i : ι) : C(ChainAttachment a m, ChainAttachment a m) :=
  ⟨select i (fun _ ↦ old (a i)) (arm i), continuous_select i continuous_const
    (fun _ _ h ↦ arm_spec.mpr ⟨rfl, h⟩) (below i le_rfl)⟩

private theorem collapse_others (i : ι) (p : Fin (n + 1)) :
    HomotopicRel (ContinuousMap.id (ChainAttachment a m)) (leave i) {arm i p} := by
  refine (relative_of_specializes (f := partialMap i) (g := ContinuousMap.id _)
    _ ?_ ?_).symm.trans (relative_of_specializes _ ?_ ?_)
  · rintro (x | ⟨k, j⟩)
    · exact specializes_rfl
    by_cases he : k = i <;> simp [partialMap, partialClamp, he]
  · simp [partialMap, partialClamp]
  · rintro (x | ⟨k, j⟩)
    · exact specializes_rfl
    by_cases he : k = i <;> simp [partialMap, partialClamp, leave, select, he]
  simp [partialMap, partialClamp, leave, select]

private theorem collapse_old (i : ι) (p : Fin (n + 1))
    (h : HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X (a i)) {a i}) :
    HomotopicRel (leave i : C(ChainAttachment a m, _)) (stop i) {arm i p} := by
  obtain ⟨H⟩ := h
  let G : C(X × I, ChainAttachment a m) :=
    ⟨fun z ↦ old (H (z.2, z.1)), old_closed.continuous.comp (H.continuous.comp continuous_swap)⟩
  let F (j) : C(I, ChainAttachment a m) := ContinuousMap.const I (arm i j)
  have hs : F m ⤳ G.curry (a i) := by
    have he : G.curry (a i) = ContinuousMap.const I (old (a i)) := by
      refine ContinuousMap.ext fun t ↦ ?_
      change old (H (t, a i)) = old (a i)
      rw [H.eq_fst t (mem_singleton _)]
      rfl
    rw [he]
    exact (below i le_rfl).map ContinuousMap.continuous_const'
  let L : C(ChainAttachment a m, C(I, ChainAttachment a m)) :=
    ⟨select i G.curry F, continuous_select i G.curry.continuous
      (fun j k hj ↦ (arm_spec.mpr ⟨rfl, hj⟩).map ContinuousMap.continuous_const') hs⟩
  refine ⟨{
    toFun := fun z ↦ L z.2 z.1
    continuous_toFun := (L.continuous.comp continuous_snd).eval continuous_fst
    map_zero_left := ?_
    map_one_left := ?_
    prop' := ?_ }⟩
  · rintro (x | ⟨k, j⟩)
    · exact congrArg old (H.apply_zero x)
    by_cases he : k = i <;> simp [L, G, F, leave, select, he]
  · rintro (x | ⟨k, j⟩)
    · exact congrArg old (H.apply_one x)
    by_cases he : k = i <;> simp [L, G, F, stop, select, he]
  rintro t _ rfl
  simp [L, F, leave, select]

private theorem collapse_mark (i : ι) (p : Fin (n + 1)) :
    HomotopicRel (stop i : C(ChainAttachment a m, _)) (ContinuousMap.const _ (arm i p))
      {arm i p} := by
  let K : C(ChainAttachment a m, ChainAttachment a m) :=
    ⟨select i (fun _ ↦ arm i (min m p)) (fun j ↦ arm i (min j p)),
      continuous_select i continuous_const
        (fun _ _ h ↦ arm_spec.mpr ⟨rfl, min_le_min_right _ h⟩) specializes_rfl⟩
  refine (relative_of_specializes (f := K) (g := stop i) _ ?_ ?_).symm.trans
    (relative_of_specializes _ ?_ ?_)
  · rintro (x | ⟨k, j⟩)
    · exact below i (min_le_left _ _)
    by_cases he : k = i <;> simp [K, stop, select, he]
  · simp [K, stop, select]
  · rintro (x | ⟨k, j⟩)
    · exact arm_spec.mpr ⟨rfl, min_le_right _ _⟩
    by_cases he : k = i <;> simp [K, select, he]
  simp [K, select]

end Selected

/-- Every point admits a contraction fixing that point in the extension
if and only if the original space has the same property. -/
theorem pointed_iff :
    (∀ z : ChainAttachment a m, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}) ↔
      ∀ x : X, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ x) {x} := by
  classical
  refine ⟨all_of_retract inclusion retraction (fun _ ↦ rfl), ?_⟩
  rintro h (x | ⟨i, p⟩)
  · exact pointed_old x (h x)
  exact (collapse_others i p).trans ((collapse_old i p (h _)).trans (collapse_mark i p))

end TopologyByExample.ChainAttachment
