/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranches
public import TopologyByExample.Theorems.ArtinianFiniteUnit
import all TopologyByExample.Theorems.PointedContractionLaws
import TopologyByExample.Theorems.ArtinianDeformationUnit
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.TypeStar

/-!
# Relative contractions with branches

Each branch first collapses to its joining point, then to the mark.
We may leave one selected branch untouched and contract the original
space to the corresponding mark. The joining point is now a generic
point of the remaining subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap
open scoped unitInterval

namespace TopologyByExample.Branches

variable {X ι T : Type*} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

/-- The original closed subspace. -/
@[expose] def inclusion : C(X, Branches a T) := ⟨old, old_closed.continuous⟩

/-- The projection onto the original space. -/
@[expose] def retraction : C(Branches a T, X) := ⟨project, continuous_project⟩

private def clamp : Branches a T → Branches a T
  | old x => old x
  | joint i | tip i _ => joint i

private def clampMap : C(Branches a T, Branches a T) :=
  ⟨clamp, continuous_of_parts old_closed.continuous (fun _ ↦ continuous_const)
    (fun _ ↦ to_mark _) (fun _ _ ↦ specializes_rfl)⟩

private theorem clamp_id (x : Branches a T) : clampMap x ⤳ x := by
  cases x with
  | old | joint => exact specializes_rfl
  | tip => exact to_tip _ _

private theorem clamp_ret (x : Branches a T) : clampMap x ⤳ inclusion (retraction x) := by
  cases x with
  | old => exact specializes_rfl
  | joint | tip => exact to_mark _

/-- Collapsing every branch is homotopic to the identity. -/
theorem homotopic :
    (ContinuousMap.id (Branches a T)).Homotopic (inclusion.comp retraction) :=
  (SpecializationContractions.homotopic_of_specializes
    (g := ContinuousMap.id _) clamp_id).symm.trans
    (SpecializationContractions.homotopic_of_specializes clamp_ret)

open PointedContractions

private theorem pointed_old (x : X)
    (h : HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) :
    HomotopicRel (ContinuousMap.id (Branches a T)) (ContinuousMap.const _ (old x))
      {old x} := by
  apply ArtinianSpace.lift_pointed retraction inclusion (fun _ ↦ rfl)
    (D := {old x}) _ x (mem_singleton _) h
  exact (relative_of_specializes (g := ContinuousMap.id _) _ clamp_id rfl).symm.trans
    (relative_of_specializes _ clamp_ret rfl)

section Selected

attribute [local simp] specializes_rfl

variable [DecidableEq ι]

private def select {B : Type*} (i : ι) (F : X → B) (p : B) (g : T → B) :
    Branches a T → B
  | old x => F x
  | joint k => if k = i then p else F (a k)
  | tip k t => if k = i then g t else F (a k)

private theorem continuous_select {B : Type*} [TopologicalSpace B] (i : ι)
    {F : X → B} {g : T → B} {p : B} (hf : Continuous F) (hg : Continuous g)
    (hl : p ⤳ F (a i)) (hp : ∀ t, p ⤳ g t) :
    Continuous (select (a := a) i F p g) := by
  refine continuous_of_parts hf ?_ ?_ ?_
  · intro k
    by_cases he : k = i <;> simp only [Function.comp_def, select, he, ite_true, ite_false]
    · exact hg
    exact continuous_const
  · intro k
    by_cases he : k = i <;> simp [select, he, hl]
  intro k t
  by_cases he : k = i <;> simp [select, he, hp]

private def partialClamp (i : ι) : Branches a T → Branches a T
  | old x => old x
  | joint k => joint k
  | tip k t => if k = i then tip k t else joint k

private def partialMap (i : ι) : C(Branches a T, Branches a T) := by
  refine ⟨partialClamp i, continuous_of_parts old_closed.continuous ?_ (fun k ↦ to_mark k) ?_⟩
  · intro k
    by_cases he : k = i <;> simp only [Function.comp_def, partialClamp, he, ite_true, ite_false]
    · exact (tip_closed _).continuous
    exact continuous_const
  intro k t
  by_cases he : k = i <;> simp [partialClamp, he, to_tip]

private def leave (i : ι) : C(Branches a T, Branches a T) :=
  ⟨select i old (joint i) (tip i), continuous_select i old_closed.continuous
    (tip_closed _).continuous (to_mark i) (to_tip i)⟩

private def stop (i : ι) : C(Branches a T, Branches a T) :=
  ⟨select i (fun _ ↦ old (a i)) (joint i) (tip i),
    continuous_select i continuous_const (tip_closed _).continuous (to_mark i) (to_tip i)⟩

private theorem collapse_others {i : ι} {z : Branches a T} (hz : z ∈ branch a T i) :
    HomotopicRel (ContinuousMap.id _) (leave i) {z} := by
  refine (relative_of_specializes (f := partialMap i) (g := ContinuousMap.id _)
    _ ?_ ?_).symm.trans (relative_of_specializes _ ?_ ?_)
  · rintro (x | k | ⟨k, t⟩)
    · exact specializes_rfl
    · exact specializes_rfl
    by_cases he : k = i <;> simp [partialMap, partialClamp, he, to_tip]
  · rcases hz with (rfl | ⟨t, rfl⟩) <;> simp [partialMap, partialClamp]
  · rintro (x | k | ⟨k, t⟩)
    · exact specializes_rfl
    · by_cases he : k = i <;> simp [partialMap, partialClamp, leave, select, he, to_mark]
    by_cases he : k = i <;> simp [partialMap, partialClamp, leave, select, he, to_mark]
  rcases hz with (rfl | ⟨t, rfl⟩) <;> simp [partialMap, partialClamp, leave, select]

private theorem collapse_old {i : ι} {z : Branches a T} (hz : z ∈ branch a T i)
    (h : HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X (a i)) {a i}) :
    HomotopicRel (leave i) (stop i) {z} := by
  obtain ⟨H⟩ := h
  let G : C(X × I, Branches a T) :=
    ⟨fun x ↦ old (H (x.2, x.1)), old_closed.continuous.comp (H.continuous.comp continuous_swap)⟩
  let F (x : Branches a T) := ContinuousMap.const I x
  have hs : F (joint i) ⤳ G.curry (a i) := by
    have he : G.curry (a i) = F (old (a i)) := by
      refine ContinuousMap.ext fun t ↦ ?_
      change old (H (t, a i)) = old (a i)
      rw [H.eq_fst t (mem_singleton _)]
      rfl
    rw [he]
    exact (to_mark i).map ContinuousMap.continuous_const'
  let L : C(Branches a T, C(I, Branches a T)) :=
    ⟨select i G.curry (F (joint i)) (F ∘ tip i), continuous_select i G.curry.continuous
      (ContinuousMap.continuous_const'.comp (tip_closed i).continuous) hs
      (fun t ↦ (to_tip i t).map ContinuousMap.continuous_const')⟩
  refine ⟨{
    toFun := fun x ↦ L x.2 x.1
    continuous_toFun := (L.continuous.comp continuous_snd).eval continuous_fst
    map_zero_left := ?_
    map_one_left := ?_
    prop' := ?_ }⟩
  · rintro (x | k | ⟨k, y⟩)
    · exact congrArg old (H.apply_zero x)
    · by_cases he : k = i <;> simp [L, G, F, leave, select, he]
    by_cases he : k = i <;> simp [L, G, F, leave, select, he]
  · rintro (x | k | ⟨k, y⟩)
    · exact congrArg old (H.apply_one x)
    · by_cases he : k = i <;> simp [L, G, F, stop, select, he]
    by_cases he : k = i <;> simp [L, G, F, stop, select, he]
  rintro t _ rfl
  rcases hz with (rfl | ⟨u, rfl⟩) <;> simp [L, F, leave, select]

private theorem collapse_mark {i : ι} {z : Branches a T} (hz : z ∈ branch a T i) :
    HomotopicRel (stop i) (ContinuousMap.const _ z) {z} := by
  classical
  have hz' : stop i z = z := by
    rcases hz with (rfl | ⟨u, rfl⟩) <;> simp [stop, select]
  have hs (x : Branches a T) : joint i ⤳ stop i x := by
    cases x with
    | old => exact to_mark i
    | joint k | tip k => by_cases he : k = i <;> simp [stop, select, he, to_mark, to_tip]
  have hj : joint i ⤳ z := hz' ▸ hs z
  let S := stop i ⁻¹' closure ({z} : Set (Branches a T))
  have hc : IsClosed S := isClosed_closure.preimage (stop i).continuous
  let K : C(Branches a T, Branches a T) :=
    ⟨S.piecewise (fun _ ↦ z) (fun _ ↦ joint i),
      hc.continuous_piecewise_of_specializes continuous_const continuous_const (fun _ ↦ hj)⟩
  have hm : z ∈ S := show stop i z ∈ closure {z} by rw [hz']; exact subset_closure (mem_singleton _)
  have he : K z = z := by simp [K, Set.piecewise, hm]
  refine (relative_of_specializes (f := K) (g := stop i) z ?_ (he.trans hz'.symm)).symm.trans
    (relative_of_specializes z ?_ he)
  · intro x
    by_cases hx : x ∈ S
    · simpa only [K, coe_mk, piecewise_eq_of_mem _ _ _ hx] using
        (show z ⤳ stop i x from specializes_iff_mem_closure.mpr hx)
    simpa only [K, coe_mk, piecewise_eq_of_notMem _ _ _ hx] using hs x
  intro x
  by_cases hx : x ∈ S <;> simp [K, Set.piecewise, hx, hj]

end Selected

/-- All pointed contractions exist in the extension precisely when they
exist in the original space. -/
theorem pointed_iff :
    (∀ z : Branches a T, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}) ↔
      ∀ x : X, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ x) {x} := by
  classical
  refine ⟨all_of_retract inclusion retraction (fun _ ↦ rfl), fun h ↦ ?_⟩
  have hp (i : ι) (z : Branches a T) (hz : z ∈ branch a T i) :
      HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z} :=
    (collapse_others hz).trans ((collapse_old hz (h _)).trans (collapse_mark hz))
  rintro (x | i | ⟨i, t⟩)
  · exact pointed_old x (h x)
  · exact hp i _ (by simp)
  exact hp i _ (by simp)

end TopologyByExample.Branches
