/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Components

/-!
# Partitioning a clopen patch at a singular cardinal

Split the members of a cover into a cofinal sequence of smaller families.
Within the patch, enlarge each family and take the partitions provided by
induction. Each piece meets at most cf κ times ℵ₀ pieces. The overlap
components can thus be partitioned using the induction hypothesis again.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {X : Type} [TopologicalSpace X] {Y Z : Set X} {κ : Cardinal.{0}}

private theorem partition_union (hκ : ℵ₁ < κ) (ih : Below Y κ) (hz : Patch Y Z)
    {A : Type} (ha : #A < κ) {U : A → Set X} (hu : ∀ a, Divided Y κ (U a))
    (he : ⋃ a, U a = Z) : Divided Y κ Z := by
  choose J hj Q hq hs hd hcov using fun a ↦ (hu a).2
  let I := Σ a, J a
  have hi : #I ≤ κ := by
    unfold I
    rw [mk_sigma]
    refine (sum_le_sum _ (fun _ ↦ κ) hj).trans ?_
    rw [sum_const']
    exact (mul_le_mul' ha.le le_rfl).trans_eq (mul_eq_self (aleph0_lt_aleph_one.trans hκ).le)
  let μ := max ℵ₁ #A
  let P (i : I) := Q i.1 i.2
  have hm : ℵ₀ ≤ μ := aleph0_lt_aleph_one.le.trans (le_max_left _ _)
  refine divide_by_degree ih hz (le_max_left _ _) (max_lt hκ ha) hi (Q := P)
    (fun i ↦ (hq _ _).isOpen) (fun i ↦ (hs _ _).isLindelof) ?_ ?_
  · unfold I P
    rw [iUnion_sigma]
    exact (iUnion_congr hcov).trans he
  intro i
  let D (a : A) := {j | (P i ∩ Q a j).Nonempty}
  let T (a : A) : Set I := Sigma.mk a '' D a
  have ht (a) : #(T a) ≤ μ := by
    have hc : (D a).Countable := count_hits (hu a).1 (fun j ↦ (hq a j).isOpen)
      (hd a) (hcov a) (hs i.1 i.2).isLindelof (hq i.1 i.2).sub
    exact mk_image_le.trans ((le_aleph0_iff_set_countable.mpr hc).trans hm)
  refine (mk_le_mk_of_subset ?_).trans (family_bound hm (le_max_right _ _) ht)
  rintro ⟨a, j⟩ h
  exact mem_iUnion.mpr ⟨a, j, h, rfl⟩

/-- Partition a relatively clopen patch with a cover of singular size. -/
theorem divide_singular (hκ : ℵ₁ < κ) (hs : κ.IsSingular) (ih : Below Y κ)
    (hz : Patch Y Z) (hc : Covered Y κ Z) : Divided Y κ Z := by
  let J := κ.ord.ToType
  obtain ⟨K, hk, hcov⟩ := hc.index (mk_ord_toType κ).ge
  obtain ⟨A, ha, hA⟩ := exists_cof_eq J
  have hsize : #A < κ := hA.trans_lt ((Ordinal.cof_toType _).trans_lt hs.cof_ord_lt)
  have step (a : A) : ∃ U, Divided Y κ U ∧ U ⊆ Z ∧ ∀ b ≤ a.val, Z ∩ K b ⊆ U := by
    let μ := max ℵ₁ #(Iic a.val)
    have hm : μ < κ := max_lt hκ (initial_lt hs.aleph0_le a.val)
    have hc' : Covered Y μ (⋃ b : Iic a.val, K b.val) :=
      ⟨Iic a.val, le_max_right _ _, fun b ↦ K b.val, fun b ↦ hk b, Subset.rfl⟩
    obtain ⟨V, hv, hsub⟩ := ih μ (le_max_left _ _) hm _ hc'
    refine ⟨Z ∩ V, (hv.restrict (hz.inter hv.1) inter_subset_right).raise hm.le,
      inter_subset_left, fun b hb x hx ↦ ⟨hx.1, hsub ?_⟩⟩
    exact mem_iUnion.mpr ⟨⟨b, hb⟩, hx.2⟩
  choose U hu hsub hmem using step
  refine partition_union hκ ih hz hsize hu (Subset.antisymm (iUnion_subset hsub) ?_)
  intro x hx
  obtain ⟨b, hb⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨a, ha, hba⟩ := ha b
  exact mem_iUnion.mpr ⟨⟨a, ha⟩, hmem ⟨a, ha⟩ b hba ⟨hx, hb⟩⟩

end TopologyByExample.TightReflection
