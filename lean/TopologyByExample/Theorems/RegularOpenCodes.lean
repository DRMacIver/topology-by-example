/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ContinuumPartitions
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PartitionHulls
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import Mathlib.Tactic.TypeStar

/-!
# Short sequences determining regular open sets

The partition principle of Dow and Juhász rules out long strongly left
separated sequences in spaces of countable spread. It follows that each
regular open set is determined by a short sequence chosen in any prescribed
set meeting all its nonempty regular open subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ContinuumPartition

open Cardinals CardinalFunctions.CountableSpread

universe u

variable {X : Type u} [TopologicalSpace X] {I : Type} [LinearOrder I]

/-- A space of countable spread admits no long strongly left separated sequence. -/
theorem no_left_sequence [CountableSpread X]
    (hp : ∀ U : I → Set I,
      (∃ S : Set I, ¬S.Countable ∧ ∀ i ∈ S, ∀ j ∈ S, i < j → j ∉ U i) ∨
      ∃ S : Set I, (∀ i, ∃ j ∈ S, i < j) ∧ ∀ A ⊆ S, A.Countable →
        ∃ j : I, ∀ i ∈ A, i < j ∧ j ∈ U i)
    (x : I → X) (V : I → Set X) (ho : ∀ i, IsOpen (V i)) (hv : ∀ i, x i ∈ V i)
    (hl : ∀ i, ∀ j < i, x j ∉ closure (V i)) : False := by
  classical
  rcases hp (fun i ↦ x ⁻¹' closure (V i)) with ⟨S, hs, hS⟩ | ⟨S, hs, hS⟩
  · refine hs (countable_coe_iff.mp (CountableSpread.countable_index
      (fun i : S ↦ x i) (fun i ↦ V i) (fun _ ↦ ho _) ?_))
    intro i j
    refine ⟨fun hij ↦ ?_, by rintro rfl; exact hv _⟩
    apply Subtype.ext
    rcases lt_trichotomy i.val j.val with h | h | h
    · exact (hS _ i.property _ j.property h (subset_closure hij)).elim
    · exact h
    · exact (hl _ _ h (subset_closure hij)).elim
  have : Nonempty I := (hS ∅ (empty_subset _) countable_empty).nonempty
  have hidx (p : X) (h : p ∈ range x) : ∃ i ∈ S, ∃ j < i, x j = p := by
    obtain ⟨j, rfl⟩ := h
    obtain ⟨i, hi, hj⟩ := hs j
    exact ⟨i, hi, j, hj, rfl⟩
  choose! r hr hm using hidx
  have hmiss (p : X) (h : p ∈ range x) : p ∉ closure (V (r p)) := by
    obtain ⟨j, hj, he⟩ := hm p h
    exact fun hx ↦ hl _ _ hj (he.symm ▸ hx)
  obtain ⟨C, hc, hct, hcov⟩ := exists_countable_cover CountableSpread.out
    (range x) (fun p ↦ (closure (V (r p)))ᶜ)
    (fun p h ↦ ⟨isClosed_closure.isOpen_compl, hmiss p h⟩)
  obtain ⟨k, hk⟩ := hS (r '' C) (image_subset_iff.mpr (fun p h ↦ hr p (hc h))) (hct.image _)
  rcases hcov (mem_range_self k) with h | h
  · obtain ⟨p, hpv, hp⟩ := mem_closure_iff.mp h _ (ho k) (hv k)
    obtain ⟨j, hjr, hj⟩ := hm p (hc hp)
    exact hl k j (hjr.trans (hk _ (mem_image_of_mem _ hp)).1) (hj.symm ▸ subset_closure hpv)
  obtain ⟨p, hp, hmiss⟩ := mem_iUnion₂.mp h
  exact hmiss (hk _ (mem_image_of_mem _ hp)).2

/-- A short sequence inside an open set detects each regular open set
containing it. One may prescribe a set of allowed points for the sequence. -/
theorem small_code [WellFoundedLT I]
    (hs : ∀ x : I → X, ∀ V : I → Set X, (∀ i, IsOpen (V i)) → (∀ i, x i ∈ V i) →
      (∀ i, ∀ j < i, x j ∉ closure (V i)) → False)
    {D U : Set X} (hu : IsOpen U)
    (hd : ∀ V : Set X, IsRegularOpen V → (U \ closure V).Nonempty →
      ((U \ closure V) ∩ D).Nonempty) :
    ∃ i : I, ∃ f : Iio i → D, (∀ a, (f a).val ∈ U) ∧
      ∀ V : Set X, IsRegularOpen V → (∀ a, (f a).val ∈ V) → U ⊆ V := by
  classical
  by_contra hn
  let A := {x : D // x.val ∈ U}
  have step (i : I) (f : Iio i → A) :
      ∃ p : A, ∃ W : Set X, IsOpen W ∧ p.val.val ∈ W ∧
        ∀ a, (f a).val.val ∉ closure W := by
    have h : ¬ ∀ V : Set X, IsRegularOpen V → (∀ a, (f a).val.val ∈ V) → U ⊆ V :=
      fun h ↦ hn ⟨i, fun a ↦ (f a).val, fun a ↦ (f a).property, h⟩
    push Not at h
    obtain ⟨V, hv, hf, hfail⟩ := h
    have hne : (U \ closure V).Nonempty := by
      apply sdiff_nonempty.mpr
      exact fun hsub ↦ hfail (hv ▸ interior_maximal hsub hu)
    have hw := hu.sdiff isClosed_closure (s := U) (t := closure V)
    obtain ⟨x, hx, hxd⟩ := hd V hv hne
    refine ⟨⟨⟨x, hxd⟩, hx.1⟩, _, hw, hx, fun a hc ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc _ hv.isOpen (hf a)
    exact hy'.2 (subset_closure hy)
  let f : I → A := wellFounded_lt.fix fun i old ↦
    (step i fun a ↦ old a a.property).choose
  have witness (i : I) : ∃ W : Set X, IsOpen W ∧ (f i).val.val ∈ W ∧
      ∀ j < i, (f j).val.val ∉ closure W := by
    have he : f i = (step i fun a ↦ f a).choose := WellFounded.fix_eq _ _ _
    obtain ⟨W, ho, hx, hh⟩ := (step i fun a ↦ f a).choose_spec
    exact ⟨W, ho, he.symm ▸ hx, fun j hj ↦ hh ⟨j, hj⟩⟩
  choose V ho hx hl using witness
  exact hs (fun i ↦ (f i).val.val) V ho hx hl

/-- The exterior of an open set is regular open. -/
theorem regular_exterior {V : Set X} (hv : IsOpen V) : IsRegularOpen (closure V)ᶜ := by
  have he : closure (interior (closure V)) = closure V :=
    Subset.antisymm (closure_minimal interior_subset isClosed_closure)
      (closure_mono (interior_maximal subset_closure hv))
  rw [IsRegularOpen, closure_compl, interior_compl, he]

variable [CountableSpread X]

/-- A small set meeting all nonempty regular opens suffices for counting them. -/
theorem regular_opens_of_meets (hp : ContinuumPartition) {D : Set X} (hc : #D ≤ 𝔠)
    (hd : ∀ W : Set X, IsRegularOpen W → W.Nonempty → (W ∩ D).Nonempty) :
    #{U : Set X | IsRegularOpen U} ≤ 𝔠 := by
  classical
  obtain ⟨I, lo, wf, hi, hb, hp⟩ := hp
  let L := {U : Set X | IsRegularOpen U}
  have codes (U : L) : ∃ c : Σ i : I, Iio i → D,
      (∀ a, (c.2 a).val ∈ U.val) ∧ ∀ V : L, (∀ a, (c.2 a).val ∈ V.val) → U.val ⊆ V.val := by
    have hu : IsRegularOpen U.val := U.property
    obtain ⟨i, f, hm, hs⟩ := small_code (no_left_sequence hp) hu.isOpen
      (fun _ hv ↦ hd _ (hu.inter (regular_exterior hv.isOpen)))
    exact ⟨⟨i, f⟩, hm, fun V ↦ hs V.val V.property⟩
  choose c hm hs using codes
  refine (mk_le_of_injective (f := c) ?_).trans (code_bound hi hb hc)
  intro U V he
  exact Subtype.ext (Subset.antisymm (hs U V (he.symm ▸ hm V)) (hs V U (he ▸ hm U)))

end TopologyByExample.ContinuumPartition
