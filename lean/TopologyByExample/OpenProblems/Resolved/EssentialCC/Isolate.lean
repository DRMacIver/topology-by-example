/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EssentialCC.Branches

/-!
# Isolating one coordinate in a closed subgroup

Doubling kills the second coordinate off a countable exceptional set.
On each finite set of remaining active coordinates the first coordinates
are independent modulo one. Kronecker approximation and compactness of
the ambient group let us isolate a nonzero entry up to countable support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EssentialCC

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

variable {X : OmegaOne → Dual}

private theorem finite_tests (hX : Good X) (b : OmegaOne → B) (hb : (range b).Countable) :
    ∃ β : OmegaOne, ∀ a : Finset OmegaOne, (∀ i ∈ a, β ≤ i ∧ b i ≠ 0) →
      ∀ k : ↥a → ℤ, torusChar k (fun i ↦ (2 : ℤ) • char (X i) (b i)) = 1 → k = 0 := by
  classical
  let D := ⋃ m : ℤ, (fun x : B ↦ m • x) '' range b
  have hd : D.Countable := countable_iUnion (fun m ↦ hb.image _)
  obtain ⟨β, hβ⟩ := hX.indep D hd
  refine ⟨β, fun a ha k hk ↦ ?_⟩
  rw [torusChar_apply, ← Circle.coe_one, Circle.coe_inj, ← AddCircle.toCircle_zero] at hk
  have hz := AddCircle.injective_toCircle one_ne_zero hk
  let d (i : OmegaOne) := if hi : i ∈ a then (k ⟨i, hi⟩ * 2) • b i else 0
  have hs : ∑ i ∈ a, char (X i) (d i) = 0 := by
    rw [← Finset.sum_attach]
    refine Eq.trans (Finset.sum_congr rfl ?_) hz
    intro i _
    simp only [d, dite_eq_left i.property, map_zsmul, mul_smul]
  have hm (i) (hi : i ∈ a) : d i ∈ D := by
    rw [show d i = (k ⟨i,hi⟩ * 2) • b i by simp [d, hi]]
    exact mem_iUnion.mpr ⟨_, mem_image_of_mem _ (mem_range_self _)⟩
  funext i
  have he := hβ a (fun j hj ↦ (ha j hj).1) d hm hs i i.property
  simp only [d, dite_eq_left i.property] at he
  by_contra hn
  exact multiple_ne (ha _ i.property).2 (mul_ne_zero hn two_ne_zero) he

private def cut (E : Set OmegaOne) (x : K) : K := Eᶜ.indicator x

private theorem continuous_cut (E : Set OmegaOne) : Continuous (cut E) := by
  refine continuous_pi fun i ↦ ?_
  by_cases h : i ∈ E
  · simpa only [cut, indicator_of_notMem (show i ∉ Eᶜ from fun hi ↦ hi h)]
      using (continuous_const (y := (0 : UnitAddCircle × UnitAddCircle)) (X := K))
  · simp only [cut, indicator_of_mem (show i ∈ Eᶜ from h)]
    exact continuous_apply i

private theorem isolate_entry (x : K) {E : Set OmegaOne} (he : E.Countable)
    {b : OmegaOne → B} (hx : ∀ i ∉ E, x i = cell X i (b i))
    (hi : ∀ a : Finset OmegaOne, (∀ i ∈ a, i ∉ E ∧ b i ≠ 0) →
      ∀ k : ↥a → ℤ, torusChar k (fun i ↦ (2 : ℤ) • char (X i) (b i)) = 1 → k = 0)
    {j : OmegaOne} (hj : j ∉ E ∧ b j ≠ 0)
    {W : Set K} (hw : IsClosed W) (hm : ∀ m : ℕ, m • ((2 : ℤ) • x) ∈ W) :
    ∃ w ∈ W, (support w).Countable ∧ w ≠ 0 := by
  classical
  obtain ⟨u, hu⟩ := exists_bit
  let y (i : OmegaOne) : UnitAddCircle × UnitAddCircle :=
    if i = j then (bit u, 0) else 0
  have hy (i : OmegaOne) : (y i).2 = 0 := by by_cases h : i = j <;> simp [y, h]
  have hc : y ∈ cut E '' W := by
    rw [← (hw.isCompact.image (continuous_cut E)).isClosed.closure_eq]
    apply mem_closure_iff.mpr
    intro U ho hu'
    obtain ⟨s, v, hv, hs⟩ := isOpen_pi_iff.mp ho y hu'
    let a := s.filter (fun i ↦ i ∉ E ∧ b i ≠ 0)
    let V : Set (↥a → UnitAddCircle) := univ.pi fun i ↦
      (fun z ↦ (z, (0 : UnitAddCircle))) ⁻¹' v i
    have hop : IsOpen V := isOpen_set_pi finite_univ fun i _ ↦
      (hv i (Finset.mem_filter.mp i.property).1).1.preimage (continuous_id.prodMk continuous_const)
    have hne : V.Nonempty := by
      refine ⟨fun i ↦ (y i).1, fun i _ ↦ ?_⟩
      change ((y i).1, (0 : UnitAddCircle)) ∈ v i
      rw [← hy]
      exact (hv i (Finset.mem_filter.mp i.property).1).2
    obtain ⟨m, -, hm'⟩ := exists_nsmul_mem_of_isOpen
      (hi a (fun _ h ↦ (Finset.mem_filter.mp h).2)) hop hne 0
    refine ⟨_, hs ?_, _, hm m, rfl⟩
    intro i his
    by_cases h : i ∈ a
    · obtain ⟨-, hie, -⟩ := Finset.mem_filter.mp h
      have heq : cut E (m • (2 : ℤ) • x) i =
          (m • (2 : ℤ) • char (X i) (b i), 0) := by
        rw [cut, indicator_of_mem (show i ∈ Eᶜ from hie), Pi.smul_apply, Pi.smul_apply, hx i hie]
        apply Prod.ext
        · rfl
        · change m • (2 : ℤ) • bit (b i) = 0
          rw [two_zsmul, bit_two, smul_zero]
      rw [heq]
      exact hm' ⟨i,h⟩ (mem_univ _)
    · have hij : i ≠ j := fun h' ↦ h (Finset.mem_filter.mpr ⟨his, h' ▸ hj⟩)
      have hz : (0 : UnitAddCircle × UnitAddCircle) ∈ v i := by
        simpa [y, hij] using (hv _ his).2
      by_cases hie : i ∈ E
      · rwa [cut, indicator_of_notMem (show i ∉ Eᶜ from fun he ↦ he hie)]
      · have hb : b i = 0 := by_contra fun hb ↦ h (Finset.mem_filter.mpr ⟨his, hie, hb⟩)
        rwa [cut, indicator_of_mem (show i ∈ Eᶜ from hie), Pi.smul_apply, Pi.smul_apply,
          hx i hie, hb, map_zero, smul_zero, smul_zero]
  obtain ⟨w, hW, hw⟩ := hc
  refine ⟨w, hW, (he.insert j).mono ?_, ?_⟩
  · intro i hi
    by_contra h
    obtain ⟨hij, hie⟩ := not_or.mp h
    have hh := congrFun hw i
    rw [cut, indicator_of_mem (show i ∈ Eᶜ from hie), show y i = 0 by simp [y,hij]] at hh
    exact hi hh
  · intro hz
    have hh := congrFun hw j
    rw [cut, indicator_of_mem (show j ∈ Eᶜ from hj.1), hz, Pi.zero_apply] at hh
    rw [show y j = (bit u, 0) by simp [y]] at hh
    exact hu (congrArg Prod.fst hh.symm)

/-- Any closed subset containing all even multiples of a nonsparse element
contains a nonzero element with countable support. -/
theorem isolate {L : Family} (hX : Good X) (x : group L X)
    (hn : ¬ (support x.val).Countable) {W : Set K} (hw : IsClosed W)
    (hm : ∀ m : ℕ, m • ((2 : ℤ) • x.val) ∈ W) :
    ∃ w ∈ W, (support w).Countable ∧ w ≠ 0 := by
  obtain ⟨p, s, E, he, hx, -⟩ := code_sequence L X (fun _ ↦ x)
  let b (i) := s 0 (p i)
  have hb : (range b).Countable :=
    (countable_range (s 0)).mono (range_comp_subset_range p (s 0))
  obtain ⟨β, hi⟩ := finite_tests hX b hb
  let D := E ∪ Iio β
  have hd : D.Countable := he.union (OmegaOne.countable_Iio β)
  have hg (i) (hi : i ∉ D) : x.val i = cell X i (b i) := hx 0 i (fun h ↦ hi (.inl h))
  obtain ⟨j, hj⟩ : ∃ j, j ∉ D ∧ b j ≠ 0 := by
    by_contra! h
    apply hn
    apply hd.mono
    intro i hi
    by_contra hie
    exact hi ((hg i hie).trans ((congrArg _ (h i hie)).trans (map_zero _)))
  exact isolate_entry x.val hd hg (fun a ha ↦ hi a fun i h ↦
    ⟨le_of_not_gt (fun hb ↦ (ha i h).1 (.inr hb)), (ha i h).2⟩) hj hw hm

end TopologyByExample.OpenProblems.Resolved.EssentialCC
