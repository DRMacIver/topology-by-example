/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Patches
public import TopologyByExample.OpenProblems.Resolved.TightModel.Cuts
import all TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider

/-!
# Cardinal bounds for relatively clopen partitions

We organize the induction by the number of Lindelöf sets being enlarged.
The output covers the input with a relatively clopen set and partitions it
into relatively clopen σ-compact sets.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {X I : Type} [TopologicalSpace X] {Y Z V : Set X} {κ μ : Cardinal.{0}}

/-- A cover inside Y with at most κ Lindelöf members. -/
def Covered (Y : Set X) (κ : Cardinal.{0}) (V : Set X) : Prop :=
  ∃ I : Type, #I ≤ κ ∧ ∃ K : I → Set X,
    (∀ i, IsLindelof (K i) ∧ K i ⊆ Y) ∧ V ⊆ ⋃ i, K i

/-- A relatively clopen union of at most κ disjoint σ-compact patches. -/
def Divided (Y : Set X) (κ : Cardinal.{0}) (Z : Set X) : Prop :=
  Patch Y Z ∧ ∃ I : Type, #I ≤ κ ∧ ∃ Q : I → Set X, (∀ i, Patch Y (Q i)) ∧
    (∀ i, IsSigmaCompact (Q i)) ∧ Pairwise (Disjoint on Q) ∧ (⋃ i, Q i) = Z

/-- Enlargement at a fixed cardinal. -/
def Enlarge (Y : Set X) (κ : Cardinal.{0}) : Prop :=
  ∀ V, Covered Y κ V → ∃ Z, Divided Y κ Z ∧ V ⊆ Z

/-- Inductive hypothesis for all uncountable cardinals below κ. -/
def Below (Y : Set X) (κ : Cardinal.{0}) : Prop :=
  ∀ μ, ℵ₁ ≤ μ → μ < κ → Enlarge Y μ

/-- The underlying union has a small cover. -/
theorem Divided.covered (h : Divided Y κ Z) : Covered Y κ Z := by
  obtain ⟨-, I, hi, Q, hq, hs, -, he⟩ := h
  exact ⟨I, hi, Q, fun i ↦ ⟨(hs i).isLindelof, (hq i).sub⟩, he.symm.subset⟩

/-- Increase the bound or decrease the set being covered. -/
theorem Covered.mono (h : Covered Y κ Z) (hm : κ ≤ μ) (hs : V ⊆ Z) :
    Covered Y μ V := by
  obtain ⟨I, hi, K, hk, he⟩ := h
  exact ⟨I, hi.trans hm, K, hk, hs.trans he⟩

/-- One Lindelöf set needs only one cover member. -/
theorem covered_one (hκ : ℵ₀ ≤ κ) (hv : IsLindelof V) (hy : V ⊆ Y) :
    Covered Y κ V :=
  ⟨ℕ, mk_nat.trans_le hκ, fun _ ↦ V, fun _ ↦ ⟨hv, hy⟩, subset_iUnion (fun _ : ℕ ↦ V) 0⟩

/-- A union of at most κ small covers is small. -/
theorem covered_union (hκ : ℵ₀ ≤ κ) (hi : #I ≤ κ) {F : I → Set X}
    (hf : ∀ i, Covered Y κ (F i)) : Covered Y κ (⋃ i, F i) := by
  choose J hj K hk he using hf
  have h : #(Σ i, J i) ≤ κ := by
    rw [mk_sigma]
    refine (sum_le_sum _ (fun _ ↦ κ) hj).trans ?_
    rw [sum_const']
    exact (mul_le_mul' hi le_rfl).trans_eq (mul_eq_self hκ)
  refine ⟨_, h, fun p ↦ K p.1 p.2, fun p ↦ hk _ _, iUnion_subset fun i ↦ (he i).trans ?_⟩
  exact iUnion_subset fun j ↦ subset_iUnion (fun p : Σ i, J i ↦ K p.1 p.2) ⟨i, j⟩

/-- The union of two small covers. -/
theorem Covered.union (h : Covered Y κ Z) (hκ : ℵ₀ ≤ κ) (hv : Covered Y κ V) :
    Covered Y κ (Z ∪ V) := by
  obtain ⟨I, hi, K, hk, he⟩ := h
  obtain ⟨J, hj, L, hl, he'⟩ := hv
  refine ⟨I ⊕ J, ?_, Sum.elim K L, ?_, union_subset ?_ ?_⟩
  · rw [mk_sum, lift_id, lift_id]
    exact (add_le_add hi hj).trans_eq (add_eq_self hκ)
  · rintro (i|j)
    · exact hk i
    · exact hl j
  · exact he.trans (iUnion_subset fun i ↦ subset_iUnion (Sum.elim K L) (Sum.inl i))
  · exact he'.trans (iUnion_subset fun i ↦ subset_iUnion (Sum.elim K L) (Sum.inr i))

/-- Present a cover with a designated index type, padding it with empty sets. -/
theorem Covered.index (h : Covered Y κ V) (hi : κ ≤ #I) :
    ∃ K : I → Set X, (∀ i, IsLindelof (K i) ∧ K i ⊆ Y) ∧ V ⊆ ⋃ i, K i := by
  classical
  obtain ⟨J, hj, L, hl, he⟩ := h
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hj.trans hi)
  let K := Function.extend e L (fun _ ↦ ∅)
  refine ⟨K, fun i ↦ ?_, he.trans (iUnion_subset fun j ↦ ?_)⟩
  · by_cases hm : ∃ j, e j = i
    · obtain ⟨j, rfl⟩ := hm
      rw [show K (e j) = _ from e.injective.extend_apply _ _ _]
      exact hl j
    rw [show K i = _ from Function.extend_apply' _ _ _ hm]
    exact ⟨isLindelof_empty, empty_subset _⟩
  · exact (show K (e j) = L j from e.injective.extend_apply _ _ _).symm.subset.trans
      (subset_iUnion K (e j))

/-- A cardinal bound on a closed initial segment of an infinite initial ordinal. -/
theorem initial_lt (hκ : ℵ₀ ≤ κ) (a : κ.ord.ToType) : #(Iic a) < κ :=
  mk_Iic_ord_lt hκ a

/-- Establish the initial case of the induction. -/
theorem enlarge_one [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    [CountablyTightSpace X] (h : SmallInputs) (hy : IsOpen Y) : Enlarge Y ℵ₁ := by
  intro V hv
  obtain ⟨K, hk, hcov⟩ := hv.index card_index.ge
  obtain ⟨Z, ⟨hz, D, hd⟩, hs⟩ := small_patch h hy (fun a ↦ (hk a).1) (fun a ↦ (hk a).2)
  exact ⟨Z, ⟨hz, Idx, card_index.le, D, hd⟩, hcov.trans hs⟩

end TopologyByExample.TightReflection
