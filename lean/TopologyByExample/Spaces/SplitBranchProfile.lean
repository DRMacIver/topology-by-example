/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranchCompact
public import TopologyByExample.Spaces.SplitBranchCore
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Baire.Lemmas

/-!
# Geometry of split branch spaces

The origin can be restored to any nonempty open set. Its complement is a
proper dense retract. If compact sets cannot approach the origin then some
branch must have infinitely many lower points, forcing failure of coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SplitBranch

variable {X : Type*} [Levels X] [Family X]

/-- The open punctured rays shrink to the empty set. -/
theorem not_baireSpace : ¬BaireSpace X := by
  intro _
  have : Nonempty X := ⟨origin⟩
  let a (n : ℕ) := 1 / (n + 1 : ℝ)
  let U (n : ℕ) := {x : X | height x < a n} ∩ {origin}ᶜ
  have ho (n) : IsOpen (U n) := (isOpen_ray _).inter isClosed_singleton.isOpen_compl
  have hd (n) : Dense (U n) := by
    obtain ⟨x, hx, hx'⟩ := Levels.between (X := X) le_rfl
      (show 0 < a n by unfold a; positivity)
    exact (ho n).dense ⟨x, hx', fun he ↦ hx.ne ((congrArg height he).trans height_origin).symm⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  have hpos : 0 < height x := height_pos (mem_iInter.mp hx 0).2
  have ht : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨n, hn⟩ := (ht.eventually_lt_const hpos).exists
  exact hn.not_ge (mem_iInter.mp hx n).1.le

/-- Every nonempty open set remains open after adjoining the origin. -/
theorem insert_origin {U : Set X} (ho : IsOpen U) (hne : U.Nonempty) :
    IsOpen (insert origin U) := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨_, ⟨a, s, F, rfl⟩, h, hs⟩ := basis.exists_subset_of_mem_open hx ho
  have he : insert origin U = U ∪ basic a s (F.erase origin) := by
    ext y
    constructor
    · rintro (rfl | hy)
      · exact .inr ⟨height_origin.trans_lt ((height_nonneg _).trans_lt h.1),
          Finset.notMem_erase _ _, fun d _ e ↦ (d.branch.origin_notMem e).elim⟩
      exact .inl hy
    rintro (hy | hy)
    · exact .inr hy
    by_cases he : y = origin
    · exact .inl he
    exact .inr (hs ⟨hy.1, fun hF ↦ hy.2.1 (Finset.mem_erase.mpr ⟨he, hF⟩), hy.2.2⟩)
  rw [he]
  exact ho.union (isOpen_basic _ _ _)

/-- Collapsing the origin to any other point retracts the space onto its
nonclosed punctured subspace. -/
theorem not_closedRetracts : ¬ClosedRetracts X := by
  classical
  intro _
  obtain ⟨z, hz, -⟩ := Levels.between (X := X) le_rfl zero_lt_one
  have hz' : z ≠ origin := fun he ↦ hz.ne ((congrArg height he).trans height_origin).symm
  let f (x : X) := if x = origin then z else x
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U ho
    by_cases hu : z ∈ U
    · have he : f ⁻¹' U = insert origin U := by
        ext x
        by_cases hx : x = origin <;> simp [f, hx, hu]
      rw [he]
      exact insert_origin ho ⟨z, hu⟩
    have he : f ⁻¹' U = U \ {origin} := by
      ext x
      by_cases hx : x = origin <;> simp [f, hx, hu]
    rw [he]
    exact ho.sdiff isClosed_singleton
  have hr : IsClosed ({origin}ᶜ : Set X) := by
    refine ClosedRetracts.out _ f hf (fun x ↦ ?_)
      (fun x hx ↦ ite_eq_right (show x ≠ origin from hx))
    by_cases hx : x = origin <;> simp [f, hx, hz']
  exact not_isOpen_origin (X := X) (isClosed_compl_iff.mp hr)

variable {B : Branch X}

/-- Adjoining any upper point to any subset of its branch yields a compact set. -/
theorem isCompact_insert_upper (hB : B ∈ branches) {x : X} (hx : x ∈ B.upper)
    {K : Set X} (hK : K ⊆ B.support) : IsCompact (insert x K) := by
  have ht : Tendsto (Subtype.val : K → X) cofinite (𝓝 x) := by
    refine tendsto_nhds.mpr fun U ho hxU ↦ ?_
    rw [mem_cofinite]
    exact ((branch_tail hB ho hx hxU).preimage Subtype.val_injective.injOn).subset
      fun y hy ↦ ⟨hK y.property, hy⟩
  simpa only [Subtype.range_coe] using ht.isCompact_insert_range_of_cofinite

/-- Each branch has compact support. -/
theorem compact_support (hB : B ∈ branches) : IsCompact B.support := by
  obtain ⟨x, hx⟩ := B.upper_infinite.nonempty
  have he : x ∈ B.support := .inr hx
  simpa only [insert_eq_of_mem he] using isCompact_insert_upper hB hx subset_rfl

/-- Any branch with infinite lower part witnesses the failure of coherence. -/
theorem not_coherent_of_branch (hB : B ∈ branches) (hi : B.lower.Infinite) :
    ¬CoherentSpace X := by
  intro _
  obtain ⟨x, hx⟩ := B.upper_infinite.nonempty
  obtain ⟨y, hy, hne⟩ := B.upper_infinite.exists_notMem_finite (finite_singleton x)
  have hxy : x ≠ y := Ne.symm hne
  have hl : B.lower ⊆ B.support := subset_union_left
  have hc := CoherentSpace.isCompact_inter _ _ (isCompact_insert_upper hB hx hl)
    (CoherentTotallyDisconnected.isSaturated_of_t1 _) (isCompact_insert_upper hB hy hl)
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have he : insert x B.lower ∩ insert y B.lower = B.lower := by
    ext z
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  exact hi (hc.finite (isDiscrete_of_subset_lower hB subset_rfl))

/-- If no compact set is positive then some branch has infinitely many lower
points. Otherwise a height cap would be a compact neighbourhood of the origin. -/
theorem not_coherentSpace (h : ∀ K : Set X, IsCompact K → ¬Positive branches K) :
    ¬CoherentSpace X := by
  intro _
  obtain ⟨x, hx, -⟩ := Levels.between (X := X) le_rfl zero_lt_one
  let K := {y : X | height y ≤ height x}
  have hc : IsCompact K := by
    apply isCompact_of_upper (K := K) ⟨x, show height x ≤ height x from le_rfl, fun _ hy ↦ hy⟩
    intro B hB hi
    by_contra hn
    apply not_coherent_of_branch hB _ (by assumption)
    apply Set.Infinite.mono _ hi
    exact fun y hy ↦ hy.1.resolve_right fun he ↦ hn ⟨y, he, hy.2⟩
  apply h K hc
  intro a ha s _
  obtain ⟨y, hy, hy', _, hav⟩ := fresh le_rfl (lt_min ha hx) s ∅
  exact ⟨y, (lt_min_iff.mp hy').2.le, hy, (lt_min_iff.mp hy').1, hav⟩

end TopologyByExample.SplitBranch
