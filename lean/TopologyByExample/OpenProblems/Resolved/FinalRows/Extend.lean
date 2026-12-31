/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Cyclic

/-!
# Embedding the essential cyclic sum in a divisible direct sum

Match the orders of independent generators on distinct coordinates. The
resulting map on their span is injective, so every extension remains
injective by essentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

variable {G J A I : Type} [AddCommGroup G] [AddCommGroup A]

theorem Independent.trivial [LinearOrder J] {f : J → G} (hf : Independent f)
    (c : J → ℤ) (S : Finset J)
    (hs : ∑ j ∈ S, c j • f j = 0) : ∀ i ∈ S, c i • f i = 0 := by
  classical
  let T := S.filter fun j ↦ c j • f j ≠ 0
  by_contra! h
  obtain ⟨i, hi, hni⟩ := h
  have hne : T.Nonempty := ⟨i, Finset.mem_filter.mpr ⟨hi, hni⟩⟩
  let k := T.max' hne
  have hk := T.max'_mem hne
  have ht : ∑ j ∈ T, c j • f j = 0 := by
    refine Eq.trans (Finset.sum_subset (Finset.filter_subset _ _) ?_) hs
    intro j hj hn
    exact by_contra fun h ↦ hn (Finset.mem_filter.mpr ⟨hj, h⟩)
  have he := (T.sum_erase_add (fun j ↦ c j • f j) hk).trans ht
  apply (Finset.mem_filter.mp hk).2
  apply hf
  rw [eq_neg_of_add_eq_zero_right he]
  apply AddSubgroup.neg_mem
  apply AddSubgroup.sum_mem
  intro j hj
  obtain ⟨hne, hj⟩ := Finset.mem_erase.mp hj
  apply AddSubgroup.zsmul_mem
  exact AddSubgroup.subset_closure ⟨⟨j, lt_of_le_of_ne (T.le_max' j hj) hne⟩, rfl⟩

/-- Integer combinations of the family. -/
def total (f : J → G) := (Finsupp.linearCombination ℤ f).toAddMonoidHom

theorem total_apply (f : J → G) (c : J →₀ ℤ) :
    total f c = ∑ j ∈ c.support, c j • f j := by
  simp [total, Finsupp.linearCombination_apply, Finsupp.sum]

theorem total_single (f : J → G) (i : J) :
    total f (Finsupp.single i 1) = f i := by simp [total]

theorem single_ker (u : J ↪ I) (v : J → A) (c : J →₀ ℤ) :
    total (fun i ↦ Finsupp.single (u i) (v i)) c = 0 ↔
      ∀ i ∈ c.support, c i • v i = 0 := by
  classical
  rw [total_apply]
  constructor
  · intro h i hi
    have ht := congrArg (fun x : I →₀ A ↦ x (u i)) h
    rw [Finsupp.finsetSum_apply, Finset.sum_eq_single_of_mem i hi] at ht
    · simpa [Finsupp.smul_apply] using ht
    · intro j _ hji
      rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne (u.injective.ne hji.symm), smul_zero]
  · exact fun h ↦ Finset.sum_eq_zero fun i hi ↦ by
      rw [Finsupp.smul_single, h i hi, Finsupp.single_zero]

theorem equal_kernels [LinearOrder J] {f : J → G} (hf : Independent f)
    (u : J ↪ I) (v : J → A) (hv : ∀ i, addOrderOf (f i) = addOrderOf (v i)) :
    (total f).ker = (total (fun i ↦ Finsupp.single (u i) (v i))).ker := by
  ext c
  rw [AddMonoidHom.mem_ker, AddMonoidHom.mem_ker, single_ker, total_apply]
  simp only [← addOrderOf_dvd_iff_zsmul_eq_zero, ← hv]
  simp only [addOrderOf_dvd_iff_zsmul_eq_zero]
  exact ⟨hf.trivial c c.support, Finset.sum_eq_zero⟩


/-- Direct sums of divisible groups are divisible. -/
@[instance_reducible]
def divisibleSum (I A : Type) [AddCommGroup A] [DivisibleBy A ℤ] :
    DivisibleBy (I →₀ A) ℤ :=
  divisibleByOfSMulRightSurj _ _ (by
    intro q hq x
    refine ⟨∑ i ∈ x.support, Finsupp.single i (DivisibleBy.div (x i) q), ?_⟩
    dsimp only
    rw [Finset.smul_sum]
    simp_rw [Finsupp.smul_single, DivisibleBy.div_cancel _ hq]
    exact Finsupp.sum_single x)

theorem extend_total {M : Type} [AddCommGroup M] [DivisibleBy A ℤ]
    (F : M →+ G) (T : M →+ A) (h : F.ker = T.ker) :
    ∃ e : G →+ A, ∀ c, e (F c) = T c := by
  have hi : F.rangeRestrict.ker ≤ T.ker := by rw [AddMonoidHom.ker_rangeRestrict, h]
  let u := surjInv F.rangeRestrict_surjective
  have hu := rightInverse_surjInv F.rangeRestrict_surjective
  let v := F.rangeRestrict.liftOfRightInverse u hu ⟨T, hi⟩
  have hv : v.comp F.rangeRestrict = T :=
    F.rangeRestrict.liftOfRightInverse_comp u hu ⟨T, hi⟩
  obtain ⟨e, he⟩ := (Module.Baer.of_divisible A).extension_property_addMonoidHom
    F.range.subtype F.range.subtype_injective v
  refine ⟨e, fun c ↦ ?_⟩
  exact (DFunLike.congr_fun he (F.rangeRestrict c)).trans (DFunLike.congr_fun hv c)

/-- Sending the members of an essential independent family to elements of the
same additive order on distinct coordinates extends to an embedding. -/
theorem embed [LinearOrder J] [DivisibleBy A ℤ] {f : J → G}
    (hf : Independent f) (he : Essential f) (u : J ↪ I) (v : J → A)
    (hv : ∀ i, addOrderOf (f i) = addOrderOf (v i)) :
    ∃ e : G →+ (I →₀ A), Injective e ∧ ∀ j, e (f j) = Finsupp.single (u j) (v j) := by
  let T := total (fun i ↦ Finsupp.single (u i) (v i))
  let := divisibleSum I A
  obtain ⟨e, h⟩ := extend_total (total f) T (equal_kernels hf u v hv)
  have hsub : AddSubgroup.closure (range f) ≤ (total f).range := by
    apply (AddSubgroup.closure_le _).mpr
    rintro _ ⟨i, rfl⟩
    exact ⟨_, total_single f i⟩
  refine ⟨e, ?_, fun j ↦ ?_⟩
  · intro x y hxy
    by_contra hn
    obtain ⟨q, hq, hmem⟩ := he (x - y) (sub_ne_zero.mpr hn)
    obtain ⟨c, hc⟩ := hsub hmem
    have hc' : T c = 0 := by rw [← h, hc, map_zsmul, map_sub, hxy, sub_self, smul_zero]
    have hm : c ∈ (total f).ker := by
      rw [equal_kernels hf u v hv]
      exact hc'
    exact hq (hc.symm.trans hm)
  · simpa only [T, total_single] using h (Finsupp.single j 1)

end TopologyByExample.OpenProblems.Resolved.FinalRows
