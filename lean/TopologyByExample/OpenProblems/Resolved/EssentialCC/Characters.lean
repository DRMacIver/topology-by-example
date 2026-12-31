/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EssentialCC.WeakChars
public import TopologyByExample.OpenProblems.Resolved.FinallyDense
public import Mathlib.Analysis.Real.Cardinality
import all TopologyByExample.OpenProblems.Resolved.GenericCube

/-!
# Coordinating characters along the first uncountable ordinal

Under CH, prescribe simultaneous approximation for the tails of all null
arrays, and exclude vanishing finite sums on tails for each countable
selection of coefficients. At each stage only countably many tests and
forbidden values have arisen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EssentialCC

open FinallyDense

/-- Simultaneous tail approximation and tail independence. -/
structure Good (X : OmegaOne → Dual) : Prop where
  arrays : ∀ s : Array, Null s → ∃ β : OmegaOne, ∀ a : Finset OmegaOne, (∀ i ∈ a, β ≤ i) →
    ∀ r, {n | ∀ i ∈ a, Pass (X i) s r n}.Infinite
  indep : ∀ D : Set B, D.Countable → ∃ β : OmegaOne, ∀ a : Finset OmegaOne,
    (∀ i ∈ a, β ≤ i) → ∀ d : OmegaOne → B, (∀ i ∈ a, d i ∈ D) →
    ∑ i ∈ a, char (X i) (d i) = 0 → ∀ i ∈ a, d i = 0

theorem circle_size : #UnitAddCircle = 𝔠 := by
  rw [mk_congr (AddCircle.equivIco (1 : ℝ) 0)]
  exact mk_Ico_real (by simp)

private theorem enumerate (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ E : OmegaOne → Array, Surjective E := by
  have hb : #B ≤ 𝔠 := by
    refine (mk_le_of_injective (Subtype.val_injective (p := (· ∈ base)))).trans ?_
    rw [mk_arrow, lift_id, lift_id, circle_size]
    exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq
      continuum_power_aleph0
  have ha : #Array ≤ #OmegaOne := by
    rw [mk_arrow, lift_id, lift_id, mk_arrow, lift_id, lift_id, mk_nat,
      mk_omegaOne, ← hCH]
    exact (power_le_power_right ((power_le_power_right hb).trans_eq
      continuum_power_aleph0)).trans_eq continuum_power_aleph0
  obtain ⟨e⟩ := ha
  exact ⟨invFun e, invFun_surjective e.injective⟩

private def forbid (ν : OmegaOne) (D : Set B) (X : OmegaOne → Dual) :
    Set UnitAddCircle :=
  ⋃ a ∈ {a : Finset OmegaOne | ∀ i ∈ a, i < ν},
    range (fun d : ↥a → D ↦ -∑ i : ↥a, char (X i) (d i).val)

private theorem forbid_countable (ν : OmegaOne) (D : Set B) (hD : D.Countable)
    (X : OmegaOne → Dual) : (forbid ν D X).Countable := by
  have : Countable D := hD.to_subtype
  exact (countable_below ν).biUnion fun a _ ↦ countable_range _

private theorem forbid_eq (ν : OmegaOne) (D : Set B) (X Y : OmegaOne → Dual)
    (h : ∀ i < ν, X i = Y i) : forbid ν D X = forbid ν D Y := by
  unfold forbid
  apply iUnion_congr
  intro a
  apply iUnion_congr
  intro ha
  congr 1
  funext d
  congr 1
  exact Finset.sum_congr rfl fun i _ ↦ by rw [h i (ha i i.property)]

/-- Under CH there is a family of characters meeting all tail tests. -/
theorem exists_good (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ X, Good X := by
  classical
  obtain ⟨E, hE⟩ := enumerate hCH
  let p (η : OmegaOne) := E η 0 0
  let D (ν) := p '' Iio ν
  have hD (ν) : (D ν).Countable := (OmegaOne.countable_Iio ν).image p
  let Q (ν) : Set (OmegaOne × Finset OmegaOne × ℕ) :=
    {q | q.1 < ν ∧ (∀ i ∈ q.2.1, i < ν) ∧ Null (E q.1)}
  let T (X : OmegaOne → Dual) (q : OmegaOne × Finset OmegaOne × ℕ) :=
    {n | ∀ i ∈ q.2.1, Pass (X i) (E q.1) q.2.2 n}
  let R (ν) (X : OmegaOne → Dual) (χ : Dual) :=
    (∀ b ∈ D ν, b ≠ 0 → char χ b ∉ forbid ν (D ν) X) ∧
      ∀ q ∈ Q ν, (T X q).Infinite → {n ∈ T X q | Pass χ (E q.1) q.2.2 n}.Infinite
  obtain ⟨X, hX⟩ : ∃ X, ∀ ν, R ν X (X ν) := by
    refine GenericCube.exists_rec R (fun ν X Y χ h hR ↦ ?_) fun ν X ↦ ?_
    · constructor
      · rw [← forbid_eq ν _ X Y h]
        exact hR.1
      · intro q hq
        have : T Y q = T X q := by
          ext n
          exact forall₂_congr fun i hi ↦ by rw [h i (hq.2.1 i hi)]
        rw [this]
        exact hR.2 q hq
    · have hQ : (Q ν).Countable := by
        apply ((OmegaOne.countable_Iio ν).prod
          ((countable_below ν).prod (countable_univ (α := ℕ)))).mono
        intro q hq
        exact ⟨hq.1, hq.2.1, mem_univ _⟩
      have : Countable (Q ν) := hQ.to_subtype
      let ι := {q : Q ν // (T X q).Infinite}
      obtain ⟨χ, hc, ht⟩ := choose_char (ι := ι) (fun q ↦ E q.val.val.1)
        (fun q ↦ q.val.property.2.2) (fun q ↦ T X q.val) (fun q ↦ q.property)
        ((D ν \ {0}) ×ˢ forbid ν (D ν) X)
        (((hD ν).mono sdiff_subset).prod (forbid_countable ν _ (hD ν) X))
        (fun _ hp ↦ hp.1.2)
      exact ⟨χ, fun b hb hne hf ↦ hc (b, char χ b) ⟨⟨hb, hne⟩, hf⟩ rfl,
        fun q hq hi ↦ ht ⟨⟨q, hq⟩, hi⟩ q.2.2⟩
  refine ⟨X, ?_, ?_⟩
  · intro s hs
    obtain ⟨η, rfl⟩ := hE s
    obtain ⟨β, hβ⟩ := exists_gt η
    refine ⟨β, fun a ha r ↦ ?_⟩
    induction a using Finset.induction_on_max with
    | empty => simpa using infinite_univ (α := ℕ)
    | insert ν a hlt ih =>
      have hq : (η,a,r) ∈ Q ν := ⟨hβ.trans_le (ha ν (by simp)), hlt, hs⟩
      refine ((hX ν).2 _ hq (ih (fun i hi ↦ ha i (Finset.mem_insert_of_mem hi)))).mono ?_
      exact fun _ hn _ hi ↦ (Finset.mem_insert.mp hi).elim (by rintro rfl; exact hn.2)
        (fun h ↦ hn.1 _ h)
  · intro A hA
    choose f hf using (show Surjective p from fun b ↦ by
      obtain ⟨η, he⟩ := hE (fun _ _ ↦ b)
      exact ⟨η, by simp [p, he]⟩)
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hA.image f)
    obtain ⟨β, hβ⟩ := exists_gt α
    refine ⟨β, fun a ha d hd he ↦ ?_⟩
    induction a using Finset.induction_on_max with
    | empty => simp
    | insert ν a hlt ih =>
      have hn : ν ∉ a := fun h ↦ lt_irrefl ν (hlt _ h)
      have hsub : A ⊆ D ν := fun b hb ↦ ⟨f b,
        ((hα (mem_image_of_mem f hb)).trans_lt hβ).trans_le (ha ν (by simp)), hf b⟩
      rw [Finset.sum_insert hn] at he
      have hd' (i) (hi : i ∈ a) := hd i (Finset.mem_insert_of_mem hi)
      have hz : d ν = 0 := by
        by_contra hh
        refine (hX ν).1 _ (hsub (hd ν (by simp))) hh ?_
        refine mem_iUnion₂.mpr ⟨a, hlt, fun i ↦ ⟨d i, hsub (hd' i i.property)⟩, ?_⟩
        rw [eq_neg_of_add_eq_zero_left he]
        exact congrArg Neg.neg (Finset.sum_attach a fun i ↦ char (X i) (d i))
      have hm := ih (fun i hi ↦ ha i (Finset.mem_insert_of_mem hi)) hd'
        (by simpa [hz] using he)
      exact fun i hi ↦ (Finset.mem_insert.mp hi).elim (fun h ↦ h ▸ hz) (hm i)

end TopologyByExample.OpenProblems.Resolved.EssentialCC
