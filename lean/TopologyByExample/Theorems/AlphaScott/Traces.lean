/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Limits
public import TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Convergence at the apex of the Scott model

On removing the stages, a set converges to the apex exactly when it fails
each individual test only finitely often. With uncountably many tests, a
countable converging set at the apex has only finitely many stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.Alpha.ScottModel

open Point

variable {X J : Type*} {V : J → Set X} {k : Kind}

/-- Remove the finite stages. -/
def remainder (V : J → Set X) : Set (Point V) := {q | ∀ F, q ≠ stage F}

/-- The apex in the subspace with the stages removed. -/
def tip (V : J → Set X) : remainder V := ⟨apex, fun _ h ↦ by cases h⟩

/-- The copy of the underlying set in that subspace. -/
def copy (V : J → Set X) (y : X) : remainder V := ⟨leaf y, fun _ h ↦ by cases h⟩

/-- Each input point is recorded separately. -/
theorem copy_injective (V : J → Set X) : Injective (copy V) :=
  fun _ _ he ↦ leaf.inj (congrArg Subtype.val he)

/-- Only the leaves can contribute infinitely many failures of a test. -/
theorem converges_tip (A : Set (remainder V)) :
    Converges (tip V) A ↔ ∀ j, (copy V ⁻¹' A \ V j).Finite := by
  constructor
  · intro hc j
    have hm : Subtype.val ⁻¹' cone V {j} ∈ 𝓝 (tip V) :=
      ((isOpen_cone V {j}).preimage continuous_subtypeVal).mem_nhds (apex_mem V _)
    exact ((hc _ hm).preimage (copy_injective V).injOn).subset fun _ hh ↦
      ⟨hh.1, fun he ↦ hh.2 (mem_cone_singleton.mp he)⟩
  intro ht U hu
  rw [IsEmbedding.subtypeVal.isInducing.nhds_eq_comap] at hu
  obtain ⟨W, hw, hw'⟩ := mem_comap.mp hu
  obtain ⟨O, he, ho, hp⟩ := mem_nhds_iff.mp hw
  obtain ⟨F, hf⟩ := ho.2 hp
  have finite (j : J) : {q ∈ A | j ∉ support q.val}.Finite := by
    let b : remainder V := ⟨miss j, fun _ h ↦ by cases h⟩
    refine (((ht j).image (copy V)).union (finite_singleton b)).subset ?_
    rintro ⟨q, hq⟩ ⟨ha, hn⟩
    cases q with
    | stage G => exact (hq G rfl).elim
    | apex => exact (hn (mem_univ j)).elim
    | leaf y => exact Or.inl ⟨y, ⟨ha, hn⟩, rfl⟩
    | miss i =>
      have hji : j = i := by
        by_contra h
        exact hn h
      exact Or.inr (Subtype.ext (congrArg miss hji.symm))
  refine (F.finite_toSet.biUnion (fun j _ ↦ finite j)).subset ?_
  rintro q ⟨hq, hn⟩
  have hsub : ¬(F : Set J) ⊆ support q.val := fun h ↦ hn (hw' (he (hf h)))
  obtain ⟨j, hj, hj'⟩ := not_subset.mp hsub
  exact mem_iUnion₂.mpr ⟨j, hj, hq, hj'⟩

/-- A countable set cannot see all tests in the finite supports of its stages. -/
theorem few_stages [Uncountable J] {S : Set (Point V)} (hs : S.Countable)
    (hc : Converges apex S) : (S \ remainder V).Finite := by
  let A := {F : Finset J | stage F ∈ S}
  have ha : A.Countable :=
    hs.preimage (show Injective (stage : Finset J → Point V) from fun _ _ he ↦ stage.inj he)
  have hb : (⋃ F ∈ A, (F : Set J)).Countable := ha.biUnion fun F _ ↦ F.finite_toSet.countable
  obtain ⟨j, hj⟩ := ne_univ_iff_exists_notMem _ |>.mp
    (show (⋃ F ∈ A, (F : Set J)) ≠ univ from fun h ↦ not_countable_univ (h ▸ hb))
  refine (hc _ ((isOpen_cone V {j}).mem_nhds (apex_mem V _))).subset ?_
  rintro q ⟨hq, hn⟩
  refine ⟨hq, fun he ↦ hn (fun F hF ↦ ?_)⟩
  subst q
  exact hj (mem_iUnion₂.mpr ⟨F, hq, mem_cone_singleton.mp he⟩)

variable [TopologicalSpace X] {x : X}

/-- When the tests are a neighbourhood base at `x`, the leaf trace detects convergence. -/
theorem converges_copy (h : (𝓝 x).HasBasis (fun _ : J ↦ True) V) (A : Set (remainder V)) :
    Converges (tip V) A ↔ Converges x (copy V ⁻¹' A) := by
  rw [converges_tip]
  refine ⟨fun ha U hu ↦ ?_, fun ha j ↦ ha _ (h.mem_of_mem (i := j) trivial)⟩
  obtain ⟨j, -, hj⟩ := h.mem_iff.mp hu
  exact (ha j).subset (sdiff_subset_sdiff Subset.rfl hj)

/-- All five local properties at `x` become global properties of the remainder. -/
theorem remainder_iff (h : (𝓝 x).HasBasis (fun _ : J ↦ True) V) :
    Space k (remainder V) ↔ Selects k x := by
  have ht : Selects k (tip V) ↔ Selects k x :=
    selects_iff (copy_injective V) (converges_copy h)
  refine ⟨fun hc ↦ ht.mp (hc.out _), fun hc ↦ ⟨?_⟩⟩
  rintro ⟨q, hq⟩
  by_cases he : q = apex
  · subst q
    exact ht.mpr hc
  have ho : IsOpen {q} := by
    rcases cases_point q with ⟨F, hF⟩ | rfl | h'
    · exact (hq F hF).elim
    · exact (he rfl).elim
    exact h'
  have hi : IsOpen ({⟨q, hq⟩} : Set (remainder V)) := by
    have eq : ({⟨q, hq⟩} : Set (remainder V)) = Subtype.val ⁻¹' {q} :=
      Set.ext fun _ ↦ Subtype.ext_iff
    rw [eq]
    exact ho.preimage continuous_subtypeVal
  apply selects_of_countable
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp hi]
  exact isCountablyGenerated_pure _

end TopologyByExample.Alpha.ScottModel
