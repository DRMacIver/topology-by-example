/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.MeasuredSets
public import Mathlib.Logic.Equiv.Fintype
public import TopologyByExample.Forcing.FilterMiller.Calculus
public import TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import Mathlib.Probability.ProductMeasure
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Finite readings of functions of coin tosses

Let a random variable with values in the natural numbers depend on a sequence of coins. Up to a
small error its value is determined by finitely many of these coins, so it is given by a finite
table. The measure does not change when the coins are permuted. So the joint distribution of the
approximation with sets which do not depend on the permuted coins only depends on the table and on
the coins which are not permuted.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoinReading

open MeasureTheory FilterMiller

/-- The set of the indices below `m` at which the sequence is `true`. -/
@[expose] def word (m : ℕ) (y : ℕ → Bool) : Finset ℕ := (Finset.range m).filter fun i ↦ y i = true

theorem mem_word {m i : ℕ} {y : ℕ → Bool} : i ∈ word m y ↔ i < m ∧ y i = true := by simp [word]

theorem word_mem_powerset (m : ℕ) (y : ℕ → Bool) : word m y ∈ (Finset.range m).powerset :=
  Finset.mem_powerset.mpr (Finset.filter_subset _ _)

theorem word_inter {m n : ℕ} (h : m ≤ n) (y : ℕ → Bool) :
    word n y ∩ Finset.range m = word m y := by
  ext i
  simp only [Finset.mem_inter, mem_word, Finset.mem_range]
  exact ⟨fun h ↦ ⟨h.2, h.1.2⟩, fun h' ↦ ⟨⟨h'.1.trans_le h, h'.2⟩, h'.1⟩⟩

theorem word_congr {m : ℕ} {y z : ℕ → Bool} (h : ∀ i < m, y i = z i) : word m y = word m z := by
  ext i
  simp only [mem_word]
  exact and_congr_right fun hi ↦ by rw [h i hi]

/-- The sets of sequences determined by finitely many coins. -/
private def cylinders : Set (Set (ℕ → Bool)) :=
  {B | ∃ m, ∃ S : Set (Finset ℕ), B = {y | word m y ∈ S}}

private theorem mem_cylinders_mono {B : Set (ℕ → Bool)} {m n : ℕ} {S : Set (Finset ℕ)}
    (h : B = {y | word m y ∈ S}) (hmn : m ≤ n) :
    B = {y | word n y ∈ {s | s ∩ Finset.range m ∈ S}} := by
  rw [h]
  ext y
  simp only [Set.mem_ofPred, word_inter hmn]

private theorem isSetRing_cylinders : IsSetRing cylinders where
  empty_mem := ⟨0, ∅, by simp⟩
  union_mem := by
    rintro A B ⟨m, S, hS⟩ ⟨n, T, hT⟩
    rw [mem_cylinders_mono hS (le_max_left m n), mem_cylinders_mono hT (le_max_right m n)]
    exact ⟨_, {s | s ∩ Finset.range m ∈ S} ∪ {s | s ∩ Finset.range n ∈ T}, rfl⟩
  sdiff_mem := by
    rintro A B ⟨m, S, hS⟩ ⟨n, T, hT⟩
    rw [mem_cylinders_mono hS (le_max_left m n), mem_cylinders_mono hT (le_max_right m n)]
    exact ⟨_, {s | s ∩ Finset.range m ∈ S} \ {s | s ∩ Finset.range n ∈ T}, rfl⟩

theorem measurable_word (m : ℕ) (S : Set (Finset ℕ)) : MeasurableSet {y | word m y ∈ S} := by
  have he : {y | word m y ∈ S} = ⋃ s ∈ {s ∈ S | s ⊆ Finset.range m}, {y | word m y = s} := by
    ext y
    simp only [Set.mem_ofPred, Set.mem_iUnion]
    exact ⟨fun h ↦ ⟨_, ⟨h, Finset.filter_subset _ _⟩, rfl⟩, fun ⟨s, h, he⟩ ↦ he ▸ h.1⟩
  rw [he]
  refine .biUnion (Set.to_countable _) fun s hs ↦ ?_
  have : {y | word m y = s} = ⋂ i ∈ Finset.range m, {y | y i = true ↔ i ∈ s} := by
    ext y
    simp only [Set.mem_ofPred, Set.mem_iInter, Finset.mem_range]
    constructor
    · rintro rfl i hi
      simp [mem_word, hi]
    · intro h
      ext i
      rw [mem_word]
      exact ⟨fun h' ↦ (h i h'.1).mp h'.2, fun h' ↦
        have := Finset.mem_range.mp (hs.2 h')
        ⟨this, (h i this).mpr h'⟩⟩
  rw [this]
  refine Finset.measurableSet_biInter _ fun i _ ↦ ?_
  exact measurable_pi_apply (X := fun _ : ℕ ↦ Bool) i
    (MeasurableSet.of_discrete (s := {b : Bool | b = true ↔ i ∈ s}))

private theorem generateFrom_cylinders :
    (inferInstance : MeasurableSpace (ℕ → Bool)) = MeasurableSpace.generateFrom cylinders := by
  refine le_antisymm (iSup_le fun i ↦ ?_) (MeasurableSpace.generateFrom_le ?_)
  · rintro _ ⟨S, -, rfl⟩
    have h1 : MeasurableSet[MeasurableSpace.generateFrom cylinders] {y : ℕ → Bool | y i = true} :=
      MeasurableSpace.measurableSet_generateFrom ⟨i + 1, {s | i ∈ s}, by ext y; simp [mem_word]⟩
    have h2 : (fun y : ℕ → Bool ↦ y i) ⁻¹' S =
        ({y | y i = true} ∩ {_y | true ∈ S}) ∪ ({y | y i = true}ᶜ ∩ {_y | false ∈ S}) := by
      ext y
      cases h : y i <;> simp [h]
    have hc (p : Prop) : MeasurableSet[MeasurableSpace.generateFrom cylinders]
        {_y : ℕ → Bool | p} := @MeasurableSet.const _ (.generateFrom cylinders) p
    rw [h2]
    exact (h1.inter (hc _)).union (h1.compl.inter (hc _))
  · rintro _ ⟨m, S, rfl⟩
    exact measurable_word m S

/-- A measurable set of sequences is determined by finitely many coins up to a small error. -/
theorem exists_word_approx (ν : Measure (ℕ → Bool)) [IsProbabilityMeasure ν]
    {B : Set (ℕ → Bool)} (hB : MeasurableSet B) {ε : ℝ} (hε : 0 < ε) :
    ∃ m, ∃ S : Set (Finset ℕ), ν.real (symmDiff {y | word m y ∈ S} B) < ε := by
  obtain ⟨_, ⟨m, S, rfl⟩, h⟩ := exists_measure_symmDiff_lt_of_generateFrom_isSetRing (μ := ν)
    isSetRing_cylinders ⟨{Set.univ}, Set.countable_singleton _, by
      rintro _ rfl
      exact ⟨0, Set.univ, by simp⟩, by simp⟩ generateFrom_cylinders hB
      (ε := ENNReal.ofReal ε) (by simpa using hε)
  refine ⟨m, S, ?_⟩
  rw [measureReal_def]
  exact (ENNReal.toReal_lt_of_lt_ofReal h)

/-- **Finite tables.** Let the sets `V j` be determined almost everywhere by the coins with the
indices `a i`, and let almost every point of `A` lie in exactly one of them. Up to a small error the
index `j` with `x ∈ V j` is given on `A` by a finite table for the coins `a i`, `i < m`. -/
theorem exists_table (a : ℕ → ZFSet.{u}) {V : ℕ → Set (ZFSet.{u} → Bool)}
    (hV : ∀ j, ∃ B : Set (ℕ → Bool), MeasurableSet B ∧
      ∀ᵐ x ∂coinMeasure.{u}, x ∈ V j ↔ (fun i ↦ x (a i)) ∈ B)
    {A : Set (ZFSet.{u} → Bool)} (hc : ∀ᵐ x ∂coinMeasure.{u}, x ∈ A → ∃ j, x ∈ V j)
    (hd : ∀ᵐ x ∂coinMeasure.{u}, x ∈ A → ∀ i j, x ∈ V i → x ∈ V j → i = j)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ m, ∃ d : Finset ℕ, (∀ s i j, Nat.pair s i ∈ d → Nat.pair s j ∈ d → i = j) ∧
      coinMeasure.real (A \ {x | ∃ j, Nat.pair (code (word m fun i ↦ x (a i))) j ∈ d ∧
        x ∈ V j}) < ε := by
  classical
  choose B hB hVB using hV
  have hVB : ∀ᵐ x ∂coinMeasure.{u}, ∀ j, x ∈ V j ↔ (fun i ↦ x (a i)) ∈ B j := ae_all_iff.mpr hVB
  have hr : Measurable fun (x : ZFSet.{u} → Bool) i ↦ x (a i) :=
    Measurable.of_eval fun i ↦ measurable_pi_apply (a i)
  let ν := coinMeasure.{u}.map fun x i ↦ x (a i)
  have : IsProbabilityMeasure ν :=
    (Measure.isProbabilityMeasure_map_iff hr.aemeasurable).mpr inferInstance
  -- finitely many of the sets suffice
  obtain ⟨J, hJ⟩ : ∃ J, ν.real (⋃ j ≥ J, B j \ ⋃ i < j, B i) < ε / 2 := by
    let D (J : ℕ) : Set (ℕ → Bool) := ⋃ j ≥ J, B j \ ⋃ i < j, B i
    have hDm (J : ℕ) : MeasurableSet (D J) :=
      .iUnion fun j ↦ .iUnion fun _ ↦ (hB j).diff (.iUnion fun i ↦ .iUnion fun _ ↦ hB i)
    have hanti : Antitone D := fun i j hij x hx ↦ by
      obtain ⟨k, hk, hx⟩ := Set.mem_iUnion₂.mp hx
      exact Set.mem_iUnion₂.mpr ⟨k, hij.trans hk, hx⟩
    have hne : ⋂ J, D J = ∅ := by
      refine Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      obtain ⟨i, -, hi, -⟩ := Set.mem_iUnion₂.mp (Set.mem_iInter.mp hx 0)
      obtain ⟨j, hj, -, hj'⟩ := Set.mem_iUnion₂.mp (Set.mem_iInter.mp hx (i + 1))
      exact hj' (Set.mem_iUnion₂.mpr ⟨i, hj, hi⟩)
    have h := tendsto_measure_iInter_atTop (μ := ν) (fun J ↦ (hDm J).nullMeasurableSet) hanti
      ⟨0, measure_ne_top _ _⟩
    rw [hne, measure_empty] at h
    have h := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp h
    exact ((tendsto_order.mp h).2 _ (by simpa using hε)).exists
  have hδ : 0 < ε / (2 * (J + 1)) := by positivity
  choose m S hS using fun j ↦ exists_word_approx ν (hB j) hδ
  let n := (Finset.range J).sup m
  have hmn {j : ℕ} (hj : j < J) : m j ≤ n := Finset.le_sup (Finset.mem_range.mpr hj)
  let Q (j : ℕ) (s : Finset ℕ) : Prop := j < J ∧ s ∩ Finset.range (m j) ∈ S j
  have hQ {j : ℕ} (hj : j < J) (y : ℕ → Bool) : Q j (word n y) ↔ word (m j) y ∈ S j := by
    simp only [Q, hj, true_and, word_inter (hmn hj)]
  let d : Finset ℕ := ((Finset.range n).powerset ×ˢ Finset.range J).image
    (fun p ↦ Nat.pair (code p.1) p.2) |>.filter fun c ↦
      Q c.unpair.2 (fs c.unpair.1) ∧ ∀ i < c.unpair.2, ¬ Q i (fs c.unpair.1)
  have hdm (y : ℕ → Bool) (j : ℕ) : Nat.pair (code (word n y)) j ∈ d ↔
      Q j (word n y) ∧ ∀ i < j, ¬ Q i (word n y) := by
    simp only [d, Finset.mem_filter, Nat.unpair_pair, fs_code]
    refine and_iff_right_of_imp fun h ↦ Finset.mem_image.mpr ⟨(word n y, j), ?_, rfl⟩
    exact Finset.mem_product.mpr ⟨word_mem_powerset n y, Finset.mem_range.mpr h.1.1⟩
  refine ⟨n, d, fun s i j hi hj ↦ ?_, ?_⟩
  · simp only [d, Finset.mem_filter, Nat.unpair_pair] at hi hj
    rcases lt_trichotomy i j with h | h | h
    · exact (hj.2.2 i h hi.2.1).elim
    · exact h
    · exact (hi.2.2 j h hj.2.1).elim
  let E : Set (ℕ → Bool) := (⋃ j ≥ J, B j \ ⋃ i < j, B i) ∪
    ⋃ j ∈ Finset.range J, symmDiff {y | word (m j) y ∈ S j} (B j)
  have hE : ν.real E < ε := by
    refine (measureReal_union_le _ _).trans_lt ?_
    have h1 : ν.real (⋃ j ∈ Finset.range J, symmDiff {y | word (m j) y ∈ S j} (B j)) ≤
        J * (ε / (2 * (J + 1))) := by
      refine (measureReal_biUnion_finset_le _ _).trans ((Finset.sum_le_card_nsmul _ _ _
        fun j _ ↦ (hS j).le).trans ?_)
      simp
    have h2 : (J : ℝ) * (ε / (2 * (J + 1))) ≤ ε / 2 := by
      rw [← mul_div_assoc, div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    linarith
  have hEm : MeasurableSet E := by
    refine .union (.iUnion fun j ↦ .iUnion fun _ ↦ (hB j).diff (.iUnion fun i ↦ .iUnion
      fun _ ↦ hB i)) (Finset.measurableSet_biUnion _ fun j _ ↦ ?_)
    exact (measurable_word _ _).symmDiff (hB j)
  refine lt_of_le_of_lt ?_ hE
  rw [map_measureReal_apply hr hEm]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hVB, hc, hd] with x hx hc hd h
  obtain ⟨hxA, hno⟩ := h
  obtain ⟨j, hj⟩ := hc hxA
  have hu (i : ℕ) (hi : (fun i ↦ x (a i)) ∈ B i) : i = j := hd hxA _ _ ((hx i).mpr hi) hj
  by_contra hxE
  have hxE : ¬ ((fun i ↦ x (a i)) ∈ E) := hxE
  rw [Set.mem_union, not_or] at hxE
  have hjJ : j < J := by
    by_contra h
    refine hxE.1 (Set.mem_iUnion₂.mpr ⟨j, not_lt.mp h, (hx j).mp hj, fun h' ↦ ?_⟩)
    obtain ⟨i, hi, h'⟩ := Set.mem_iUnion₂.mp h'
    exact hi.ne (hu i h')
  have hiff {i : ℕ} (hi : i < J) :
      word (m i) (fun i ↦ x (a i)) ∈ S i ↔ (fun i ↦ x (a i)) ∈ B i := by
    by_contra h
    refine hxE.2 (Set.mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hi, ?_⟩)
    rw [Set.mem_symmDiff]
    simp only [Set.mem_ofPred]
    tauto
  refine hno ⟨j, (hdm _ _).mpr ⟨(hQ hjJ _).mpr ((hiff hjJ).mpr ((hx j).mp hj)),
    fun i hi h ↦ ?_⟩, hj⟩
  exact hi.ne (hu i ((hiff (hi.trans hjJ)).mp ((hQ (hi.trans hjJ) _).mp h)))

/-- Permuting the coins preserves the measure. -/
theorem measurePreserving_perm (π : Equiv.Perm ZFSet.{u}) :
    MeasurePreserving (fun (x : ZFSet.{u} → Bool) z ↦ x (π z)) coinMeasure coinMeasure := by
  refine ⟨Measurable.of_eval fun z ↦ measurable_pi_apply (π z), ?_⟩
  have h := Measure.infinitePi_map_piCongrLeft (X := fun _ : ZFSet.{u} ↦ Bool)
    (fun _ : ZFSet.{u} ↦ fairCoin) π.symm
  refine Eq.trans (congrArg (Measure.map · coinMeasure) ?_) h
  funext x z
  simp [MeasurableEquiv.coe_piCongrLeft, Equiv.piCongrLeft_apply]

/-- A finite partial injection extends to a permutation which only moves points of its domain and
its range. -/
theorem exists_perm {a b : ℕ → ZFSet.{u}} (ha : Function.Injective a) (hb : Function.Injective b)
    (m : ℕ) : ∃ π : Equiv.Perm ZFSet.{u}, (∀ i < m, π (a i) = b i) ∧
      ∀ y, π y ≠ y → ∃ i < m, y = a i ∨ y = b i := by
  classical
  let F : Finset ZFSet.{u} := (Finset.range m).image a ∪ (Finset.range m).image b
  have hF {y : ZFSet.{u}} : y ∈ F ↔ ∃ i < m, y = a i ∨ y = b i := by
    simp only [F, Finset.mem_union, Finset.mem_image, Finset.mem_range]
    constructor
    · rintro (⟨i, hi, rfl⟩ | ⟨i, hi, rfl⟩)
      exacts [⟨i, hi, .inl rfl⟩, ⟨i, hi, .inr rfl⟩]
    · rintro ⟨i, hi, rfl | rfl⟩
      exacts [.inl ⟨i, hi, rfl⟩, .inr ⟨i, hi, rfl⟩]
  let A (i : Fin m) : F := ⟨a i, hF.mpr ⟨i, i.isLt, .inl rfl⟩⟩
  let B (i : Fin m) : F := ⟨b i, hF.mpr ⟨i, i.isLt, .inr rfl⟩⟩
  have hA : Function.Injective A := fun i j h ↦ Fin.ext (ha (congrArg Subtype.val h))
  have hB : Function.Injective B := fun i j h ↦ Fin.ext (hb (congrArg Subtype.val h))
  let e : {x // x ∈ Set.range A} ≃ {x // x ∈ Set.range B} :=
    (Equiv.ofInjective A hA).symm.trans (Equiv.ofInjective B hB)
  let σ : Equiv.Perm F := e.extendSubtype
  refine ⟨Equiv.Perm.ofSubtype σ, fun i hi ↦ ?_, fun y hy ↦ ?_⟩
  · have h1 : σ (A ⟨i, hi⟩) = B ⟨i, hi⟩ := by
      rw [e.extendSubtype_apply_of_mem _ ⟨_, rfl⟩]
      simp only [e, Equiv.trans_apply]
      have : (Equiv.ofInjective A hA).symm ⟨A ⟨i, hi⟩, ⟨_, rfl⟩⟩ = ⟨i, hi⟩ :=
        (Equiv.symm_apply_eq _).mpr rfl
      rw [this]
      rfl
    have h2 := Equiv.Perm.ofSubtype_apply_coe σ (A ⟨i, hi⟩)
    exact h2.trans (congrArg Subtype.val h1)
  · by_contra h
    exact hy (Equiv.Perm.ofSubtype_apply_of_not_mem σ fun h' ↦ h (hF.mp h'))

end TopologyByExample.Forcing.CoinReading
