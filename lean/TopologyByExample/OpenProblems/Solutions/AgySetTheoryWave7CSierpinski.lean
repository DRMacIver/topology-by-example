/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Spaces.OmegaOne

/-!
# Wave 7C: CH Sierpiński sets, Borel Menger conjecture, cofinality bounds, and real convergence

This module resolves four open set-theoretic analysis and selection-principle problems under CH
(`𝔠 = ℵ₁`):

1. `TBE-OP-0205` (`HurewiczConsistentlyProductive`, refuted under CH): an `ω₁`-recursion under CH
   builds two Sierpiński sets `X, Y ⊆ (0, 1/2)` with `X + Y = (0, 1) \ ℚ`. By Borel–Cantelli,
   every Sierpiński set in `(0, 1/2)` is Hurewicz (`U_fin(𝒪, Γ)`), while composing addition with
   the continuous Gauss continued-fraction map `cf : (0, 1) \ ℚ → (ℕ → ℕ)` maps `↥X × ↥Y`
   continuously onto a family dominating every `g : ℕ → ℕ`, refuting `IsHurewiczSpace (↥X × ↥Y)`.
2. `TBE-OP-0105` (`BorelConjectureForSfinBorel`, refuted under CH): the same uncountable
   Sierpiński set `X ⊆ (0, 1/2)` satisfies the Borel Menger property `S_fin(ℬ, ℬ)` by Borel–Cantelli
   applied to Lebesgue-measurable lifts of countable Borel covers of `↥X`.
3. `TBE-OP-2172` (`CofCovMeagreLessThanCofAddMeagre`, refuted under CH): under CH, Baire category
   gives `ℵ₁ ≤ add(ℳ) ≤ cov(ℳ) ≤ 𝔠 = ℵ₁`, hence `cov(ℳ).ord.cof = add(ℳ).ord.cof`.
4. `TBE-OP-2622` (`CofCovNullLessThanCofAddNull`, refuted under CH): under CH, countable
   additivity of Lebesgue measure gives `ℵ₁ ≤ add(𝒩) ≤ cov(𝒩) ≤ 𝔠 = ℵ₁`, hence equal cofinalities.
5. `TBE-OP-2175` (`RealConvergenceNumberEqualsTowerNumber`, under CH): an additional CH proof for a
   problem already settled on main. Bolzano–Weierstrass
   diagonalization gives `ℵ₁ ≤ realConvNumber`, while `{0, 1}^ℕ` yields
   `realConvNumber ≤ 𝔠 = ℵ₁ = 𝔱`.

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace MeasureTheory
open TopologyByExample.OpenProblems TopologyByExample.SelectionPrinciples
open scoped Cardinal ENNReal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7CSierpinski

private theorem mk_omegaOne : #(TopologyByExample.OmegaOne) = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #(TopologyByExample.OmegaOne) =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem exists_surj_of_le {α β : Type} [Nonempty α] (h : #α ≤ #β) :
    ∃ f : β → α, Surjective f := by
  obtain ⟨g⟩ := (Cardinal.le_def α β).mp h
  exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩

/-! ### Part 1: Pair of CH Sierpiński sets with sum `(0, 1) \ ℚ` -/

/-- The irrational numbers in `(0, 1)`. -/
private abbrev IrrUnit : Set ℝ :=
  {x : ℝ | 0 < x ∧ x < 1 ∧ x ∉ Set.range ((↑) : ℚ → ℝ)}

/-- A subset `X ⊆ (0, 1/2)` is a Sierpiński set if it is uncountable and meets every Lebesgue null
set in a countable set. -/
private def IsSierpinskiInHalf (X : Set ℝ) : Prop :=
  X ⊆ Set.Ioo (0 : ℝ) (1 / 2) ∧ ¬ X.Countable ∧
    ∀ N : Set ℝ, volume N = 0 → (X ∩ N).Countable

private theorem card_nullGDelta_le_continuum :
    #{G : Set ℝ | volume G = 0 ∧ ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ G = ⋂ n, U n} ≤ 𝔠 := by
  let B : Set (Set ℝ) :=
    Set.range (fun p : ℚ × ℚ => Set.Ioo (p.1 : ℝ) (p.2 : ℝ))
  have hBc : B.Countable := Set.countable_range _
  have hBopen : ∀ U : Set ℝ, IsOpen U → U = ⋃ I ∈ {I ∈ B | I ⊆ U}, I := fun U hUo => by
    ext x
    simp only [mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hx
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo x hx
      obtain ⟨q₁, hq₁l, hq₁r⟩ := exists_rat_btwn (sub_lt_self x hε)
      obtain ⟨q₂, hq₂l, hq₂r⟩ := exists_rat_btwn (lt_add_of_pos_right x hε)
      refine ⟨Set.Ioo (q₁ : ℝ) (q₂ : ℝ), ⟨⟨(q₁, q₂), rfl⟩, ?_⟩, hq₁r, hq₂l⟩
      intro y ⟨hy1, hy2⟩
      apply hball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
    · rintro ⟨I, ⟨_, hIU⟩, hxI⟩
      exact hIU hxI
  have hOpen_le : #{U : Set ℝ | IsOpen U} ≤ 𝔠 := by
    let φ : {U : Set ℝ // IsOpen U} → Set B := fun U => {I : B | I.val ⊆ U.val}
    have hφ : Injective φ := fun U₁ U₂ h => by
      apply Subtype.ext
      rw [hBopen U₁.val U₁.property, hBopen U₂.val U₂.property]
      ext x
      simp only [mem_iUnion, mem_ofPred_eq]
      constructor
      · rintro ⟨I, ⟨hIB, hIU⟩, hxI⟩
        have hmem : (⟨I, hIB⟩ : B) ∈ φ U₁ := hIU
        rw [h] at hmem
        exact ⟨I, ⟨hIB, hmem⟩, hxI⟩
      · rintro ⟨I, ⟨hIB, hIU⟩, hxI⟩
        have hmem : (⟨I, hIB⟩ : B) ∈ φ U₂ := hIU
        rw [← h] at hmem
        exact ⟨I, ⟨hIB, hmem⟩, hxI⟩
    have hBle : #B ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hBc
    refine (Cardinal.mk_le_of_injective hφ).trans ?_
    rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) hBle
  let ψ : (ℕ → {U : Set ℝ // IsOpen U}) → Set ℝ := fun f => ⋂ n, (f n).val
  have hsub : {G : Set ℝ | volume G = 0 ∧ ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ G = ⋂ n, U n} ⊆
      Set.range ψ := by
    rintro G ⟨_, U, hUo, rfl⟩
    exact ⟨fun n => ⟨U n, hUo n⟩, rfl⟩
  refine (Cardinal.mk_le_mk_of_subset hsub).trans (Cardinal.mk_range_le.trans ?_)
  simp only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat]
  have hpow : #{U : Set ℝ // IsOpen U} ^ (ℵ₀ : Cardinal.{0}) ≤ 𝔠 ^ (ℵ₀ : Cardinal.{0}) :=
    Cardinal.power_le_power_right hOpen_le
  refine hpow.trans ?_
  rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]

private theorem exists_null_gdelta_superset {N : Set ℝ} (hN : volume N = 0) :
    ∃ G : Set ℝ, N ⊆ G ∧ volume G = 0 ∧ ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ G = ⋂ n, U n := by
  have hopen : ∀ n : ℕ, ∃ U : Set ℝ, N ⊆ U ∧ IsOpen U ∧
      volume U < ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := fun n => by
    have hpos : volume N < ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := by
      rw [hN]
      exact ENNReal.inv_pos.mpr (ENNReal.natCast_ne_top _)
    exact N.exists_isOpen_lt_of_lt ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ hpos
  choose U hNU hUo hUvol using hopen
  refine ⟨⋂ n, U n, Set.subset_iInter hNU, ?_, U, hUo, rfl⟩
  refine le_antisymm ?_ bot_le
  refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
  rw [zero_add]
  obtain ⟨n, hn⟩ := ENNReal.exists_inv_nat_lt
    (show (ε : ℝ≥0∞) ≠ 0 from ENNReal.coe_ne_zero.mpr hε.ne')
  have h1 : volume (⋂ k, U k) ≤ volume (U n) := measure_mono (Set.iInter_subset U n)
  have h2 : volume (U n) < ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := hUvol n
  have h3 : ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ ≤ (n : ℝ≥0∞)⁻¹ := by
    by_cases hn0 : n = 0
    · subst hn0; simp
    · exact ENNReal.inv_le_inv.mpr (by exact_mod_cast Nat.le_succ n)
  exact h1.trans (h2.le.trans (h3.trans hn.le))

private theorem exists_sierpinski_pair_sum_irrational_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ X Y : Set ℝ, IsSierpinskiInHalf X ∧ IsSierpinskiInHalf Y ∧
      {z : ℝ | ∃ x ∈ X, ∃ y ∈ Y, z = x + y} = IrrUnit := by
  let NullG :=
    {G : Set ℝ // volume G = 0 ∧ ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ G = ⋂ n, U n}
  have hNull_ne : Nonempty NullG :=
    ⟨⟨∅, measure_empty, fun _ => ∅, fun _ => isOpen_empty, by ext; simp⟩⟩
  have hNull_le : #NullG ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch]
    exact card_nullGDelta_le_continuum
  obtain ⟨eN, heN⟩ := exists_surj_of_le hNull_le
  have hIrr_ne : Nonempty IrrUnit := by
    refine ⟨⟨Real.sqrt 2 / 2, by positivity, ?_, ?_⟩⟩
    · have h2 : Real.sqrt 2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
      linarith
    · rintro ⟨q, hq⟩
      have hsq : Real.sqrt 2 = ((2 * q : ℚ) : ℝ) := by push_cast; linarith
      exact irrational_sqrt_two ⟨2 * q, hsq.symm⟩
  have hIrr_le : #IrrUnit ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch, ← Cardinal.mk_real]
    exact Cardinal.mk_subtype_le _
  obtain ⟨eR, heR⟩ := exists_surj_of_le hIrr_le
  have hstep : ∀ (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, ℝ × ℝ),
      ∃ p : ℝ × ℝ,
        p.1 ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧ p.2 ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧
        p.1 + p.2 = (eR α).val ∧
        (∀ β < α, p.1 ∉ (eN β).val ∧ p.2 ∉ (eN β).val) ∧
        (∀ β (hβ : β < α), p.1 ≠ (prev β hβ).1 ∧ p.2 ≠ (prev β hβ).2 ∧
          p.1 + (prev β hβ).2 ∉ Set.range ((↑) : ℚ → ℝ) ∧
          (prev β hβ).1 + p.2 ∉ Set.range ((↑) : ℚ → ℝ)) := by
    intro α prev
    let r : ℝ := (eR α).val
    have hr0 : 0 < r := (eR α).property.1
    have hr1 : r < 1 := (eR α).property.2.1
    let a : ℝ := max 0 (r - 1 / 2)
    let b : ℝ := min (1 / 2) r
    have hab : a < b := by
      simp only [a, b, lt_min_iff, max_lt_iff]
      exact ⟨⟨by norm_num, by linarith⟩, ⟨hr0, by linarith⟩⟩
    have hIio := TopologyByExample.OmegaOne.countable_Iio α
    have : Countable (Set.Iio α) := hIio.to_subtype
    let M₁ : Set ℝ := ⋃ β : Set.Iio α, (eN β.val).val
    let M₂ : Set ℝ := (fun x => r - x) ⁻¹' M₁
    let Q₀ : Set ℝ :=
      Set.range (fun β : Set.Iio α => (prev β.val β.property).1) ∪
      Set.range (fun β : Set.Iio α => r - (prev β.val β.property).2)
    let Q₁ : Set ℝ := ⋃ β : Set.Iio α, ⋃ q : ℚ, {(q : ℝ) - (prev β.val β.property).2}
    let Q₂ : Set ℝ := ⋃ β : Set.Iio α, ⋃ q : ℚ, {r + (prev β.val β.property).1 - (q : ℝ)}
    have hM₁ : volume M₁ = 0 := measure_iUnion_null fun β => (eN β.val).property.1
    have hM₂ : volume M₂ = 0 := by
      have h1 : M₂ = (fun x : ℝ => (-1 : ℝ) * x) ⁻¹' ((fun x : ℝ => x + r) ⁻¹' M₁) := by
        ext x; simp [M₂, add_comm, sub_eq_add_neg]
      rw [h1, Real.volume_preimage_mul_left (by norm_num : (-1 : ℝ) ≠ 0),
        measure_preimage_add_right, hM₁, mul_zero]
    have hQ₀ : volume Q₀ = 0 :=
      ((Set.countable_range _).union (Set.countable_range _)).measure_zero _
    have hQ₁ : volume Q₁ = 0 :=
      (Set.countable_iUnion fun _ => Set.countable_iUnion fun _ =>
        Set.countable_singleton _).measure_zero _
    have hQ₂ : volume Q₂ = 0 :=
      (Set.countable_iUnion fun _ => Set.countable_iUnion fun _ =>
        Set.countable_singleton _).measure_zero _
    let Bad : Set ℝ := M₁ ∪ M₂ ∪ Q₀ ∪ Q₁ ∪ Q₂
    have hBad : volume Bad = 0 :=
      measure_union_null (measure_union_null (measure_union_null (measure_union_null hM₁ hM₂)
        hQ₀) hQ₁) hQ₂
    have hJpos : 0 < volume (Set.Ioo a b) := by
      rw [Real.volume_Ioo]
      exact ENNReal.ofReal_pos.mpr (sub_pos.mpr hab)
    have hne : (Set.Ioo a b \ Bad).Nonempty := by
      by_contra hemp
      have hsub : Set.Ioo a b ⊆ Bad := Set.sdiff_eq_empty.mp (Set.not_nonempty_iff_eq_empty.mp hemp)
      exact hJpos.ne' (measure_mono_null hsub hBad)
    obtain ⟨x, ⟨hax, hxb⟩, hxBad⟩ := hne
    have hx0 : 0 < x := lt_of_le_of_lt (le_max_left _ _) hax
    have hx1 : x < 1 / 2 := lt_of_lt_of_le hxb (min_le_left _ _)
    have hy0 : 0 < r - x := sub_pos.mpr (lt_of_lt_of_le hxb (min_le_right _ _))
    have hy1 : r - x < 1 / 2 := by
      have : r - 1 / 2 < x := lt_of_le_of_lt (le_max_right _ _) hax
      linarith
    refine ⟨(x, r - x), ⟨hx0, hx1⟩, ⟨hy0, hy1⟩, by ring,
      fun β hβ => ⟨?_, ?_⟩, fun β hβ => ⟨?_, ?_, ?_, ?_⟩⟩
    · intro hm; exact hxBad (Or.inl (Or.inl (Or.inl (Or.inl (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, hm⟩)))))
    · intro hm; exact hxBad (Or.inl (Or.inl (Or.inl (Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, hm⟩)))))
    · intro h1; exact hxBad (Or.inl (Or.inl (Or.inr (Or.inl ⟨⟨β, hβ⟩, h1.symm⟩))))
    · intro h2
      have h2' : r - (prev β hβ).2 = x := by linarith
      exact hxBad (Or.inl (Or.inl (Or.inr (Or.inr ⟨⟨β, hβ⟩, h2'⟩))))
    · rintro ⟨q, hq⟩
      have hx_eq : x = (q : ℝ) - (prev β hβ).2 := by linarith
      exact hxBad (Or.inl (Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, Set.mem_iUnion.mpr ⟨q, hx_eq⟩⟩)))
    · rintro ⟨q, hq⟩
      have hx_eq : x = r + (prev β hβ).1 - (q : ℝ) := by linarith
      exact hxBad (Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, Set.mem_iUnion.mpr ⟨q, hx_eq⟩⟩))
  let recP : TopologyByExample.OmegaOne → ℝ × ℝ :=
    WellFoundedLT.fix fun α ih => Classical.choose (hstep α ih)
  have hrec : ∀ α : TopologyByExample.OmegaOne,
      (recP α).1 ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧ (recP α).2 ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧
      (recP α).1 + (recP α).2 = (eR α).val ∧
      (∀ β < α, (recP α).1 ∉ (eN β).val ∧ (recP α).2 ∉ (eN β).val) ∧
      (∀ β < α, (recP α).1 ≠ (recP β).1 ∧ (recP α).2 ≠ (recP β).2 ∧
        (recP α).1 + (recP β).2 ∉ Set.range ((↑) : ℚ → ℝ) ∧
        (recP β).1 + (recP α).2 ∉ Set.range ((↑) : ℚ → ℝ)) := by
    intro α
    have hsp := Classical.choose_spec (hstep α (fun β _ => recP β))
    have heq : recP α = Classical.choose (hstep α (fun β _ => recP β)) := by
      conv_lhs => unfold recP
      rw [WellFoundedLT.fix_eq]
    rw [heq]
    exact hsp
  let X : Set ℝ := Set.range (fun α => (recP α).1)
  let Y : Set ℝ := Set.range (fun α => (recP α).2)
  have h1inj : Injective (fun α => (recP α).1) := fun α β h => by
    rcases lt_trichotomy α β with hlt | heq | hgt
    · exact ((hrec β).2.2.2.2 α hlt).1 h.symm |>.elim
    · exact heq
    · exact ((hrec α).2.2.2.2 β hgt).1 h |>.elim
  have h2inj : Injective (fun α => (recP α).2) := fun α β h => by
    rcases lt_trichotomy α β with hlt | heq | hgt
    · exact ((hrec β).2.2.2.2 α hlt).2.1 h.symm |>.elim
    · exact heq
    · exact ((hrec α).2.2.2.2 β hgt).2.1 h |>.elim
  have hXunc : ¬ X.Countable := fun hc => by
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ h1inj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr hc
    exact not_lt_of_ge (mk_omegaOne ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hYunc : ¬ Y.Countable := fun hc => by
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ h2inj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr hc
    exact not_lt_of_ge (mk_omegaOne ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hXnull : ∀ N : Set ℝ, volume N = 0 → (X ∩ N).Countable := fun N hN => by
    obtain ⟨G, hNG, hGvol, U, hUo, hGeq⟩ := exists_null_gdelta_superset hN
    obtain ⟨β, hβ⟩ := heN ⟨G, hGvol, U, hUo, hGeq⟩
    have hsub : X ∩ N ⊆ (fun α => (recP α).1) '' Set.Iic β := by
      rintro _ ⟨⟨α, rfl⟩, hαN⟩
      refine ⟨α, ?_, rfl⟩
      by_contra hlt
      have hβα : β < α := lt_of_not_ge hlt
      have hmem : (recP α).1 ∈ (eN β).val := by rw [hβ]; exact hNG hαN
      exact ((hrec α).2.2.2.1 β hβα).1 hmem
    exact ((TopologyByExample.OmegaOne.countable_Iic β).image _).mono hsub
  have hYnull : ∀ N : Set ℝ, volume N = 0 → (Y ∩ N).Countable := fun N hN => by
    obtain ⟨G, hNG, hGvol, U, hUo, hGeq⟩ := exists_null_gdelta_superset hN
    obtain ⟨β, hβ⟩ := heN ⟨G, hGvol, U, hUo, hGeq⟩
    have hsub : Y ∩ N ⊆ (fun α => (recP α).2) '' Set.Iic β := by
      rintro _ ⟨⟨α, rfl⟩, hαN⟩
      refine ⟨α, ?_, rfl⟩
      by_contra hlt
      have hβα : β < α := lt_of_not_ge hlt
      have hmem : (recP α).2 ∈ (eN β).val := by rw [hβ]; exact hNG hαN
      exact ((hrec α).2.2.2.1 β hβα).2 hmem
    exact ((TopologyByExample.OmegaOne.countable_Iic β).image _).mono hsub
  refine ⟨X, Y, ⟨by rintro _ ⟨α, rfl⟩; exact (hrec α).1, hXunc, hXnull⟩,
    ⟨by rintro _ ⟨α, rfl⟩; exact (hrec α).2.1, hYunc, hYnull⟩, ?_⟩
  ext z
  constructor
  · rintro ⟨_, ⟨α, rfl⟩, _, ⟨β, rfl⟩, rfl⟩
    refine ⟨by linarith [(hrec α).1.1, (hrec β).2.1.1],
      by linarith [(hrec α).1.2, (hrec β).2.1.2], ?_⟩
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact ((hrec β).2.2.2.2 α hlt).2.2.2
    · rw [(hrec α).2.2.1]; exact (eR α).property.2.2
    · exact ((hrec α).2.2.2.2 β hgt).2.2.1
  · intro hz
    obtain ⟨α, hα⟩ := heR ⟨z, hz⟩
    refine ⟨(recP α).1, ⟨α, rfl⟩, (recP α).2, ⟨α, rfl⟩, ?_⟩
    have := (hrec α).2.2.1
    rw [hα] at this
    exact this.symm

/-! ### Part 2: Borel–Cantelli lemma showing every Sierpiński set is Hurewicz and `S_fin(ℬ, ℬ)` -/

/-- Borel–Cantelli extraction for a sequence of countable measurable covers of a Sierpiński set
`X ⊆ (0, 1/2)`. -/
private theorem sierpinski_borel_cantelli {X : Set ℝ} (hX : IsSierpinskiInHalf X)
    (B : ℕ → ℕ → Set ℝ) (hBm : ∀ n k, MeasurableSet (B n k))
    (hBcov : ∀ n, X ⊆ ⋃ k, B n k) :
    ∃ (m : ℕ → ℕ), (X ∩ ⋂ N : ℕ, ⋃ n ≥ N, (X \ ⋃ k ≤ m n, B n k)).Countable := by
  let I : Set ℝ := Set.Ioo (0 : ℝ) (1 / 2)
  have hIvol : volume I ≠ ⊤ := by
    rw [Real.volume_Ioo]
    exact ENNReal.ofReal_ne_top
  have hpick : ∀ n : ℕ, ∃ k : ℕ,
      volume (((⋃ j, B n j) \ (⋃ j ≤ k, B n j)) ∩ I) < ((2 : ℝ≥0∞) ^ (n + 1))⁻¹ := by
    intro n
    let A : ℕ → Set ℝ := fun k => (⋃ j ≤ k, B n j) ∩ I
    have hAmono : Monotone A := fun a b hab x ⟨hx1, hxI⟩ =>
      ⟨Set.mem_iUnion₂.mpr (let ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.mp hx1; ⟨j, hj.trans hab, hxj⟩),
        hxI⟩
    have hAunion : ⋃ k, A k = (⋃ j, B n j) ∩ I := by
      ext x
      simp only [A, mem_iUnion, mem_inter_iff]
      constructor
      · rintro ⟨k, ⟨j, _, hxj⟩, hxI⟩; exact ⟨⟨j, hxj⟩, hxI⟩
      · rintro ⟨⟨j, hxj⟩, hxI⟩; exact ⟨j, ⟨j, le_rfl, hxj⟩, hxI⟩
    have htend : Tendsto (fun k => volume (A k)) atTop (𝓝 (volume ((⋃ j, B n j) ∩ I))) := by
      rw [← hAunion]
      exact MeasureTheory.tendsto_measure_iUnion_atTop hAmono
    have hfin : volume ((⋃ j, B n j) ∩ I) ≠ ⊤ :=
      ne_top_of_le_ne_top hIvol (measure_mono Set.inter_subset_right)
    have hsub_tend : Tendsto (fun k => volume ((⋃ j, B n j) ∩ I) - volume (A k)) atTop (𝓝 0) := by
      have := ENNReal.Tendsto.sub htend tendsto_const_nhds (Or.inr hfin)
      have h0 : volume ((⋃ j, B n j) ∩ I) - volume ((⋃ j, B n j) ∩ I) = 0 := tsub_self _
      -- Wait: order is const - A k:
      have hsub2 := ENNReal.Tendsto.sub tendsto_const_nhds htend (Or.inl hfin)
      rwa [h0] at hsub2
    have hpos : (0 : ℝ≥0∞) < ((2 : ℝ≥0∞) ^ (n + 1))⁻¹ :=
      ENNReal.inv_pos.mpr (ENNReal.pow_ne_top (by norm_num))
    obtain ⟨k, hk⟩ := (hsub_tend.eventually (gt_mem_nhds hpos)).exists
    refine ⟨k, ?_⟩
    have hAmeas : MeasurableSet (A k) :=
      (MeasurableSet.biUnion (Set.to_countable _) fun j _ => hBm n j).inter measurableSet_Ioo
    have hAsub : A k ⊆ (⋃ j, B n j) ∩ I := fun x ⟨hx1, hxI⟩ =>
      ⟨let ⟨j, _, hxj⟩ := Set.mem_iUnion₂.mp hx1; Set.mem_iUnion.mpr ⟨j, hxj⟩, hxI⟩
    have hAfin : volume (A k) ≠ ⊤ := ne_top_of_le_ne_top hfin (measure_mono hAsub)
    have hdiff_eq : ((⋃ j, B n j) \ (⋃ j ≤ k, B n j)) ∩ I = ((⋃ j, B n j) ∩ I) \ A k := by
      ext x; simp [A]; tauto
    rw [hdiff_eq, measure_sdiff hAsub hAmeas.nullMeasurableSet hAfin]
    exact hk
  choose m hm using hpick
  let E : ℕ → Set ℝ := fun n => ((⋃ j, B n j) \ (⋃ j ≤ m n, B n j)) ∩ I
  have hNull : volume (⋂ N : ℕ, ⋃ n ≥ N, E n) = 0 := by
    refine le_antisymm ?_ bot_le
    refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
    rw [zero_add]
    have htail : Tendsto (fun N : ℕ => ∑' n : ℕ, ((2 : ℝ≥0∞) ^ (N + n + 1))⁻¹) atTop (𝓝 0) := by
      have hgeom : ∀ N : ℕ, (∑' n : ℕ, ((2 : ℝ≥0∞) ^ (N + n + 1))⁻¹) = ((2 : ℝ≥0∞) ^ N)⁻¹ := by
        intro N
        have hfac : ∀ n : ℕ, ((2 : ℝ≥0∞) ^ (N + n + 1))⁻¹ =
            ((2 : ℝ≥0∞) ^ N)⁻¹ * ((2 : ℝ≥0∞)⁻¹ * ((2 : ℝ≥0∞)⁻¹) ^ n) := fun n => by
          rw [ENNReal.inv_pow, ENNReal.inv_pow, pow_add, pow_add, pow_one, mul_assoc]
          ring
        simp_rw [hfac, ENNReal.tsum_mul_left]
        rw [ENNReal.tsum_geometric]
        have h1 : (1 - (2 : ℝ≥0∞)⁻¹)⁻¹ = 2 := by
          have hhalf : (1 : ℝ≥0∞) - 2⁻¹ = 2⁻¹ := by
            rw [ENNReal.sub_eq_of_eq_add (by simp)]
            exact ENNReal.inv_two_add_inv_two.symm
          rw [hhalf, inv_inv]
        rw [h1, ENNReal.inv_mul_cancel (by norm_num) (by norm_num), mul_one]
      simp_rw [hgeom]
      have hlt1 : (2 : ℝ≥0∞)⁻¹ < 1 := ENNReal.inv_lt_one.mpr (by norm_num)
      have := ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one hlt1
      simpa only [ENNReal.inv_pow] using this
    obtain ⟨N, hN⟩ := (htail.eventually (gt_mem_nhds (ENNReal.coe_pos.mpr hε))).exists
    have h1 : volume (⋂ M : ℕ, ⋃ n ≥ M, E n) ≤ volume (⋃ n ≥ N, E n) :=
      measure_mono (Set.iInter_subset _ N)
    have h2 : volume (⋃ n ≥ N, E n) ≤ ∑' n : ℕ, volume (E (N + n)) := by
      have heq : (⋃ n ≥ N, E n) = ⋃ n : ℕ, E (N + n) := by
        ext x
        simp only [mem_iUnion]
        exact ⟨fun ⟨n, hn, hx⟩ => ⟨n - N, by rwa [Nat.add_sub_of_le hn]⟩,
          fun ⟨k, hx⟩ => ⟨N + k, Nat.le_add_right _ _, hx⟩⟩
      rw [heq]
      exact measure_iUnion_le _
    have h3 : (∑' n : ℕ, volume (E (N + n))) ≤ ∑' n : ℕ, ((2 : ℝ≥0∞) ^ (N + n + 1))⁻¹ :=
      tsum_le_tsum fun n => (hm (N + n)).le
    exact h1.trans (h2.trans (h3.trans hN.le))
  refine ⟨m, (hX.2.2 _ hNull).mono ?_⟩
  rintro x ⟨hxX, hxBad⟩
  refine ⟨hxX, Set.mem_iInter.mpr fun N => ?_⟩
  obtain ⟨n, hnN, _, hxnot⟩ := Set.mem_iUnion₂.mp (Set.mem_iInter.mp hxBad N)
  exact Set.mem_iUnion₂.mpr ⟨n, hnN, ⟨hBcov n hxX, hxnot⟩, hX.1 hxX⟩

private theorem isHurewiczSpace_of_sierpinski {X : Set ℝ} (hX : IsSierpinskiInHalf X) :
    IsHurewiczSpace ↥X := by
  intro 𝒰 h𝒰
  have hsub_cnt : ∀ n : ℕ, ∃ (U : ℕ → Set ↥X),
      (∀ k, U k ∈ 𝒰 n) ∧ (⋃ k, U k) = Set.univ := fun n => by
    obtain ⟨𝒞, h𝒞cnt, h𝒞cov⟩ := TopologicalSpace.isOpen_iUnion_countable
      (fun u : 𝒰 n => u.val) (fun u => (h𝒰 n).1.isOpen u.val u.property)
    have hcov_all : (⋃ u : 𝒰 n, u.val) = Set.univ := by
      ext x
      obtain ⟨V, hV, hxV⟩ := (h𝒰 n).1.covers x
      exact ⟨fun _ => mem_univ _, fun _ => Set.mem_iUnion.mpr ⟨⟨V, hV⟩, hxV⟩⟩
    have h𝒞ne : 𝒞.Nonempty := by
      by_contra hemp
      have h0 : 𝒞 = ∅ := Set.not_nonempty_iff_eq_empty.mp hemp
      rw [h0] at h𝒞cov
      have hneX : X.Nonempty := by
        by_contra hXe; exact hX.2.1 (Set.not_nonempty_iff_eq_empty.mp hXe ▸ Set.countable_empty)
      obtain ⟨x, hxX⟩ := hneX
      have : (⟨x, hxX⟩ : ↥X) ∈ (∅ : Set ↥X) := by
        have := hcov_all ▸ mem_univ (⟨x, hxX⟩ : ↥X)
        rw [← h𝒞cov] at this
        simp at this
      exact this
    have : Countable 𝒞 := h𝒞cnt.to_subtype
    have : Nonempty 𝒞 := h𝒞ne.to_subtype
    obtain ⟨g, hg⟩ := exists_surjective_nat 𝒞
    refine ⟨fun k => (g k).val.val, fun k => (g k).val.property, ?_⟩
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    have hx : x ∈ ⋃ u ∈ 𝒞, u.val := h𝒞cov.symm ▸ hcov_all ▸ mem_univ x
    obtain ⟨u, hu𝒞, hxu⟩ := Set.mem_iUnion₂.mp hx
    obtain ⟨k, hk⟩ := hg ⟨u, hu𝒞⟩
    exact ⟨k, by rwa [hk]⟩
  choose U hUmem hUcov using hsub_cnt
  have hlift : ∀ n k, ∃ W : Set ℝ, IsOpen W ∧ U n k = ((↑) : ↥X → ℝ) ⁻¹' W := fun n k => by
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp ((h𝒰 n).1.isOpen (U n k) (hUmem n k))
    exact ⟨W, hWo, hWeq.symm⟩
  choose W hWo hWeq using hlift
  obtain ⟨m, hEcnt⟩ := sierpinski_borel_cantelli hX W (fun n k => (hWo n k).measurableSet)
    (fun n x hxX => by
      have : (⟨x, hxX⟩ : ↥X) ∈ ⋃ k, U n k := hUcov n ▸ mem_univ _
      obtain ⟨k, hk⟩ := Set.mem_iUnion.mp this
      rw [hWeq n k] at hk
      exact Set.mem_iUnion.mpr ⟨k, hk⟩)
  let E : Set ↥X := {x : ↥X | x.val ∈ X ∩ ⋂ N : ℕ, ⋃ n ≥ N, (X \ ⋃ k ≤ m n, W n k)}
  have hEcnt' : E.Countable := hEcnt.preimage Subtype.val_injective
  have hEcov : ∀ n (x : ↥X), ∃ V ∈ 𝒰 n, x ∈ V := fun n x => (h𝒰 n).1.covers x
  choose covPt hcovPt_mem hcovPt_in using hEcov
  have hEenum : ∃ eE : ℕ → ↥X, ∀ x ∈ E, ∃ i, eE i = x := by
    by_cases hne : E.Nonempty
    · have : Countable E := hEcnt'.to_subtype
      have : Nonempty E := hne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_nat E
      exact ⟨fun i => (g i).val, fun x hx =>
        let ⟨i, hi⟩ := hg ⟨x, hx⟩; ⟨i, congrArg Subtype.val hi⟩⟩
    · have hneX : X.Nonempty := by
        by_contra hXe; exact hX.2.1 (Set.not_nonempty_iff_eq_empty.mp hXe ▸ Set.countable_empty)
      obtain ⟨x₀, hx₀⟩ := hneX
      exact ⟨fun _ => ⟨x₀, hx₀⟩, fun x hx => (hne ⟨x, hx⟩).elim⟩
  obtain ⟨eE, heE⟩ := hEenum
  classical
  let baseF (n : ℕ) : Finset (Set ↥X) :=
    (Finset.range (m n + 1)).image (U n) ∪ (Finset.range (n + 1)).image (fun i => covPt n (eE i))
  have hbase_sub : ∀ n, (↑(baseF n) : Set (Set ↥X)) ⊆ 𝒰 n := fun n V hV => by
    simp only [baseF, Finset.coe_union, Finset.coe_image, mem_union, mem_image] at hV
    rcases hV with ⟨k, _, rfl⟩ | ⟨i, _, rfl⟩
    · exact hUmem n k
    · exact hcovPt_mem n (eE i)
  have hmiss : ∀ (n : ℕ) (F : Finset (Set ↥X)), (↑F : Set (Set ↥X)) ⊆ 𝒰 n →
      ∃ w : ↥X, w ∉ ⋃₀ (↑F : Set (Set ↥X)) := fun n F hF => by
    have hne : ⋃₀ (↑F : Set (Set ↥X)) ≠ Set.univ := (h𝒰 n).2 F hF
    by_contra hall
    push Not at hall
    exact hne (Set.eq_univ_iff_forall.mpr hall)
  let recStep (n : ℕ) (prev : ∀ j < n, {F : Finset (Set ↥X) // (↑F : Set (Set ↥X)) ⊆ 𝒰 j}) :
      {F : Finset (Set ↥X) // (↑F : Set (Set ↥X)) ⊆ 𝒰 n} :=
    let extra : Finset (Set ↥X) :=
      (Finset.univ : Finset (Fin n)).image fun j =>
        covPt n
          (Classical.choose (hmiss j.val (prev j.val j.isLt).val (prev j.val j.isLt).property))
    ⟨baseF n ∪ extra, by
      rw [Finset.coe_union]
      refine Set.union_subset (hbase_sub n) ?_
      rintro _ hmem
      simp only [extra, Finset.coe_image, mem_image] at hmem
      obtain ⟨j, _, rfl⟩ := hmem
      exact hcovPt_mem n _⟩
  let ℱfin : ∀ n : ℕ, {F : Finset (Set ↥X) // (↑F : Set (Set ↥X)) ⊆ 𝒰 n} :=
    WellFoundedLT.fix recStep
  have hℱeq : ∀ n, (ℱfin n).val = baseF n ∪
      (Finset.univ : Finset (Fin n)).image (fun j =>
        covPt n
          (Classical.choose (hmiss j.val (ℱfin j.val).val (ℱfin j.val).property))) := fun n => by
    conv_lhs => unfold ℱfin
    rw [WellFoundedLT.fix_eq]
  have hℱinj : Injective (fun n => ⋃₀ (↑(ℱfin n).val : Set (Set ↥X))) := fun i j hij => by
    dsimp only at hij
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · let w := Classical.choose (hmiss i (ℱfin i).val (ℱfin i).property)
      have hw_not : w ∉ ⋃₀ (↑(ℱfin i).val : Set (Set ↥X)) :=
        Classical.choose_spec (hmiss i (ℱfin i).val (ℱfin i).property)
      have hw_in : w ∈ ⋃₀ (↑(ℱfin j).val : Set (Set ↥X)) := by
        refine Set.mem_sUnion.mpr ⟨covPt j w, ?_, hcovPt_in j w⟩
        rw [hℱeq j]
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨⟨i, hlt⟩, Finset.mem_univ _, rfl⟩)
      rw [← hij] at hw_in
      exact hw_not hw_in
    · let w := Classical.choose (hmiss j (ℱfin j).val (ℱfin j).property)
      have hw_not : w ∉ ⋃₀ (↑(ℱfin j).val : Set (Set ↥X)) :=
        Classical.choose_spec (hmiss j (ℱfin j).val (ℱfin j).property)
      have hw_in : w ∈ ⋃₀ (↑(ℱfin i).val : Set (Set ↥X)) := by
        refine Set.mem_sUnion.mpr ⟨covPt i w, ?_, hcovPt_in i w⟩
        rw [hℱeq i]
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨⟨j, hgt⟩, Finset.mem_univ _, rfl⟩)
      rw [hij] at hw_in
      exact hw_not hw_in
  have hmem_fin : ∀ x : ↥X, ∃ N : ℕ, ∀ n ≥ N, x ∈ ⋃₀ (↑(ℱfin n).val : Set (Set ↥X)) := fun x => by
    by_cases hxE : x ∈ E
    · obtain ⟨i, hi⟩ := heE x hxE
      refine ⟨i, fun n hn => Set.mem_sUnion.mpr ⟨covPt n (eE i), ?_, hi ▸ hcovPt_in n x⟩⟩
      rw [hℱeq n]
      exact Finset.mem_union_left _ (Finset.mem_union_right _
        (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩))
    · have hnot : ¬ ∀ N : ℕ, ∃ n ≥ N, x.val ∈ X \ ⋃ k ≤ m n, W n k := fun hall =>
        hxE ⟨x.property, Set.mem_iInter.mpr fun N =>
          let ⟨n, hn, hxn⟩ := hall N; Set.mem_iUnion₂.mpr ⟨n, hn, hxn⟩⟩
      push Not at hnot
      obtain ⟨N, hN⟩ := hnot
      refine ⟨N, fun n hn => ?_⟩
      have hxin : x.val ∈ ⋃ k ≤ m n, W n k := by
        by_contra hno; exact hN n hn ⟨x.property, hno⟩
      obtain ⟨k, hk, hxk⟩ := Set.mem_iUnion₂.mp hxin
      refine Set.mem_sUnion.mpr ⟨U n k, ?_, ?_⟩
      · rw [hℱeq n]
        exact Finset.mem_union_left _ (Finset.mem_union_left _
          (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hk), rfl⟩))
      · rw [hWeq n k]; exact hxk
  have hCov : IsCover (Set.range (fun n => ⋃₀ (↑(ℱfin n).val : Set (Set ↥X)))) :=
    ⟨⟨_, 0, rfl⟩,
      fun x => let ⟨N, hN⟩ := hmem_fin x; ⟨_, ⟨N, rfl⟩, hN N le_rfl⟩,
      by rintro ⟨n, hn⟩; exact (h𝒰 n).2 (ℱfin n).val (ℱfin n).property hn⟩
  refine ⟨fun n => (↑(ℱfin n).val : Set (Set ↥X)),
    fun n => ⟨Finset.finite_toSet _, (ℱfin n).property⟩,
    ⟨⟨hCov, by
      rintro _ ⟨n, rfl⟩
      exact isOpen_sUnion fun V hV => (h𝒰 n).1.isOpen V ((ℱfin n).property hV)⟩,
      ⟨hCov, Set.infinite_range_of_injective hℱinj, fun x => ?_⟩⟩⟩
  obtain ⟨N, hN⟩ := hmem_fin x
  have hsub : {V ∈ Set.range (fun n => ⋃₀ (↑(ℱfin n).val : Set (Set ↥X))) | x ∉ V} ⊆
      (fun n => ⋃₀ (↑(ℱfin n).val : Set (Set ↥X))) '' (Finset.range N : Set ℕ) := by
    rintro _ ⟨⟨n, rfl⟩, hnot⟩
    refine ⟨n, ?_, rfl⟩
    simp only [Finset.mem_coe, Finset.mem_range]
    by_contra hge
    push Not at hge
    exact hnot (hN n hge)
  exact ((Finset.finite_toSet _).image _).subset hsub

private theorem borelSfin_of_sierpinski {X : Set ℝ} (hX : IsSierpinskiInHalf X) :
    let borelCovers (Z : Type) [TopologicalSpace Z] : Set (Set (Set Z)) :=
      {𝒰 | IsCover 𝒰 ∧ 𝒰.Countable ∧ ∀ U ∈ 𝒰,
        ∀ 𝒮 : Set (Set Z), (∀ V, IsOpen V → V ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
          (∀ f : ℕ → Set Z, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → U ∈ 𝒮}
    SelectionSfin (borelCovers ↥X) (borelCovers ↥X) := by
  dsimp only
  intro 𝒰 h𝒰
  have hBorelMeas : ∀ U : Set ↥X,
      (∀ 𝒮 : Set (Set ↥X), (∀ V, IsOpen V → V ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
        (∀ f : ℕ → Set ↥X, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → U ∈ 𝒮) →
      ∃ B : Set ℝ, MeasurableSet B ∧ U = ((↑) : ↥X → ℝ) ⁻¹' B := by
    intro U hU
    exact hU {A : Set ↥X | ∃ B : Set ℝ, MeasurableSet B ∧ A = ((↑) : ↥X → ℝ) ⁻¹' B}
      (fun V hVo => let ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hVo;
        ⟨W, hWo.measurableSet, hWeq.symm⟩)
      (fun A ⟨B, hBm, hBeq⟩ => ⟨Bᶜ, hBm.compl, by rw [hBeq]; rfl⟩)
      (fun f hf => by
        choose B hBm hBeq using hf
        refine ⟨⋃ n, B n, MeasurableSet.iUnion hBm, ?_⟩
        ext x; simp [hBeq])
  have hEnum : ∀ n : ℕ, ∃ U : ℕ → Set ↥X, (∀ k, U k ∈ 𝒰 n) ∧ (⋃ k, U k) = Set.univ := fun n => by
    have : Countable (𝒰 n) := (h𝒰 n).2.1.to_subtype
    have : Nonempty (𝒰 n) := (h𝒰 n).1.nonempty.to_subtype
    obtain ⟨g, hg⟩ := exists_surjective_nat (𝒰 n)
    refine ⟨fun k => (g k).val, fun k => (g k).property, ?_⟩
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨V, hV, hxV⟩ := (h𝒰 n).1.covers x
    obtain ⟨k, hk⟩ := hg ⟨V, hV⟩
    exact ⟨k, by rwa [hk]⟩
  choose U hUmem hUcov using hEnum
  have hlift : ∀ n k, ∃ B : Set ℝ, MeasurableSet B ∧ U n k = ((↑) : ↥X → ℝ) ⁻¹' B :=
    fun n k => hBorelMeas (U n k) ((h𝒰 n).2.2 (U n k) (hUmem n k))
  choose B hBm hBeq using hlift
  obtain ⟨m, hEcnt⟩ := sierpinski_borel_cantelli hX B hBm fun n x hxX => by
    have : (⟨x, hxX⟩ : ↥X) ∈ ⋃ k, U n k := hUcov n ▸ mem_univ _
    obtain ⟨k, hk⟩ := Set.mem_iUnion.mp this
    rw [hBeq n k] at hk
    exact Set.mem_iUnion.mpr ⟨k, hk⟩
  let E : Set ↥X := {x : ↥X | x.val ∈ X ∩ ⋂ N : ℕ, ⋃ n ≥ N, (X \ ⋃ k ≤ m n, B n k)}
  have hEcnt' : E.Countable := hEcnt.preimage Subtype.val_injective
  have hcovPt : ∀ n (x : ↥X), ∃ V ∈ 𝒰 n, x ∈ V := fun n x => (h𝒰 n).1.covers x
  choose covPt hcovPt_mem hcovPt_in using hcovPt
  have hEenum : ∃ eE : ℕ → ↥X, ∀ x ∈ E, ∃ i, eE i = x := by
    by_cases hne : E.Nonempty
    · have : Countable E := hEcnt'.to_subtype
      have : Nonempty E := hne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_nat E
      exact ⟨fun i => (g i).val, fun x hx =>
        let ⟨i, hi⟩ := hg ⟨x, hx⟩; ⟨i, congrArg Subtype.val hi⟩⟩
    · have hneX : X.Nonempty := by
        by_contra hXe; exact hX.2.1 (Set.not_nonempty_iff_eq_empty.mp hXe ▸ Set.countable_empty)
      obtain ⟨x₀, hx₀⟩ := hneX
      exact ⟨fun _ => ⟨x₀, hx₀⟩, fun x hx => (hne ⟨x, hx⟩).elim⟩
  obtain ⟨eE, heE⟩ := hEenum
  let ℱ : ℕ → Set (Set ↥X) := fun n =>
    (U n '' (Finset.range (m n + 1) : Set ℕ)) ∪ {covPt n (eE n)}
  refine ⟨ℱ, fun n => ⟨((Finset.finite_toSet _).image _).union (Set.finite_singleton _), ?_⟩,
    ⟨⟨⟨covPt 0 (eE 0), Set.mem_iUnion.mpr ⟨0, Or.inr rfl⟩⟩, ?_, ?_⟩, Set.countable_iUnion fun n =>
      (((Finset.finite_toSet _).image _).union (Set.finite_singleton _)).countable, ?_⟩⟩
  · rintro _ (⟨k, _, rfl⟩ | rfl)
    · exact hUmem n k
    · exact hcovPt_mem n (eE n)
  · intro x
    by_cases hxE : x ∈ E
    · obtain ⟨n, hn⟩ := heE x hxE
      exact ⟨covPt n (eE n), Set.mem_iUnion.mpr ⟨n, Or.inr rfl⟩, hn ▸ hcovPt_in n x⟩
    · have hnot : ¬ ∀ N : ℕ, ∃ n ≥ N, x.val ∈ X \ ⋃ k ≤ m n, B n k := fun hall =>
        hxE ⟨x.property, Set.mem_iInter.mpr fun N =>
          let ⟨n, hn, hxn⟩ := hall N; Set.mem_iUnion₂.mpr ⟨n, hn, hxn⟩⟩
      push Not at hnot
      obtain ⟨N, hN⟩ := hnot
      have hxin : x.val ∈ ⋃ k ≤ m N, B N k := by
        by_contra hno; exact hN N le_rfl ⟨x.property, hno⟩
      obtain ⟨k, hk, hxk⟩ := Set.mem_iUnion₂.mp hxin
      refine ⟨U N k, Set.mem_iUnion.mpr
        ⟨N, Or.inl ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hk), rfl⟩⟩, ?_⟩
      rw [hBeq N k]; exact hxk
  · rintro hmem
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hmem
    rcases hn with ⟨k, _, hk⟩ | hk
    · exact (h𝒰 n).1.not_univ (hk ▸ hUmem n k)
    · exact (h𝒰 n).1.not_univ (hk ▸ hcovPt_mem n (eE n))
  · intro V hV
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hV
    rcases hn with ⟨k, _, rfl⟩ | rfl
    · exact (h𝒰 n).2.2 _ (hUmem n k)
    · exact (h𝒰 n).2.2 _ (hcovPt_mem n (eE n))

/-! ### Part 3: Continuous Gauss continued-fraction map `IrrUnit → (ℕ → ℕ)` -/

private def gaussMap (x : IrrUnit) : IrrUnit :=
  let y : ℝ := 1 / x.val - (Nat.floor (1 / x.val) : ℝ)
  have hpos : 0 < 1 / x.val := one_div_pos.mpr x.property.1
  have hnotint : 1 / x.val ≠ (Nat.floor (1 / x.val) : ℝ) := fun heq => by
    have hflpos : 0 < Nat.floor (1 / x.val) :=
      Nat.floor_pos.mpr (one_le_one_div x.property.1 x.property.2.1.le)
    have hxrat : x.val = (((Nat.floor (1 / x.val) : ℚ)⁻¹ : ℚ) : ℝ) := by
      have hne : (Nat.floor (1 / x.val) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hflpos.ne'
      have h1 : 1 / x.val = (Nat.floor (1 / x.val) : ℝ) := heq
      have h2 : x.val = (Nat.floor (1 / x.val) : ℝ)⁻¹ := by
        rw [← one_div, ← h1, one_div_one_div]
      simpa using h2
    exact x.property.2.2 ⟨(Nat.floor (1 / x.val) : ℚ)⁻¹, hxrat.symm⟩
  have hy0 : 0 < y := sub_pos.mpr (lt_of_le_of_ne (Nat.floor_le hpos.le) hnotint.symm)
  have hy1 : y < 1 := sub_lt_iff_lt_add'.mpr (Nat.lt_floor_add_one _)
  have hyirr : y ∉ Set.range ((↑) : ℚ → ℝ) := by
    rintro ⟨q, hq⟩
    have hqpos : 0 < (q : ℝ) := hq.symm ▸ hy0
    have hinv : 1 / x.val = (q : ℝ) + (Nat.floor (1 / x.val) : ℝ) := by linarith
    have hxrat : x.val = (((q + (Nat.floor (1 / x.val) : ℚ))⁻¹ : ℚ) : ℝ) := by
      have : x.val = ((q : ℝ) + (Nat.floor (1 / x.val) : ℝ))⁻¹ := by
        rw [← one_div, ← hinv, one_div_one_div]
      simpa using this
    exact x.property.2.2 ⟨(q + (Nat.floor (1 / x.val) : ℚ))⁻¹, hxrat.symm⟩
  ⟨y, hy0, hy1, hyirr⟩

private theorem continuous_floor_inv_irrUnit :
    Continuous (fun x : IrrUnit => Nat.floor (1 / x.val)) := by
  rw [continuous_discrete_rng]
  intro k
  have hpre : (fun x : IrrUnit => Nat.floor (1 / x.val)) ⁻¹' {k} =
      ((↑) : IrrUnit → ℝ) ⁻¹' ((fun t : ℝ => 1 / t) ⁻¹' Set.Ioo (k : ℝ) (k + 1 : ℝ)) := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, mem_Ioo]
    have hpos : 0 < 1 / x.val := one_div_pos.mpr x.property.1
    constructor
    · intro hfl
      have hle : (k : ℝ) ≤ 1 / x.val := hfl ▸ Nat.floor_le hpos.le
      have hlt : 1 / x.val < (k : ℝ) + 1 := hfl ▸ Nat.lt_floor_add_one _
      have hne : (k : ℝ) ≠ 1 / x.val := fun heq => by
        have hkpos : 0 < k :=
          hfl ▸ Nat.floor_pos.mpr (one_le_one_div x.property.1 x.property.2.1.le)
        have : x.val = ((k : ℚ)⁻¹ : ℚ) := by
          have : x.val = (k : ℝ)⁻¹ := by rw [← one_div, heq, one_div_one_div]
          simpa using this
        exact x.property.2.2 ⟨(k : ℚ)⁻¹, this.symm⟩
      exact ⟨lt_of_le_of_ne hle hne, hlt⟩
    · rintro ⟨hl, hr⟩
      exact (Nat.floor_eq_iff hpos.le).mpr ⟨hl.le, hr⟩
  rw [hpre]
  have hinv_cont : Continuous (fun x : IrrUnit => 1 / x.val) :=
    continuous_const.div continuous_subtypeVal (fun x => x.property.1.ne')
  exact isOpen_Ioo.preimage hinv_cont

private theorem continuous_gaussMap : Continuous gaussMap := by
  apply Continuous.subtype_mk
  have h1 : Continuous (fun x : IrrUnit => 1 / x.val) :=
    continuous_const.div continuous_subtypeVal (fun x => x.property.1.ne')
  have h2 : Continuous (fun x : IrrUnit => (Nat.floor (1 / x.val) : ℝ)) :=
    continuous_of_discreteTopology.comp continuous_floor_inv_irrUnit
  exact h1.sub h2

private def cfMap (x : IrrUnit) (n : ℕ) : ℕ :=
  Nat.floor (1 / ((gaussMap^[n]) x).val)

private theorem continuous_cfMap : Continuous cfMap := by
  refine continuous_pi fun n => ?_
  exact continuous_floor_inv_irrUnit.comp (continuous_gaussMap.iterate n)

private theorem cfMap_dominates (g : ℕ → ℕ) :
    ∃ x : IrrUnit, ∀ n : ℕ, g n < cfMap x n := by
  let a : ℕ → ℕ := fun n => g n + 2
  let step : ℕ → ℝ → ℝ := fun k t => 1 / ((a k : ℝ) + t)
  let comp : ℕ → ℝ → ℝ := Nat.rec id (fun n f t => f (step n t))
  have hstep_maps : ∀ k, Set.MapsTo (step k) (Set.Icc (0 : ℝ) 1) (Set.Ioo (0 : ℝ) 1) := by
    intro k t ⟨ht0, ht1⟩
    have ha : (2 : ℝ) ≤ (a k : ℝ) := by exact_mod_cast Nat.le_add_left 2 (g k)
    have hden : 0 < (a k : ℝ) + t := by linarith
    refine ⟨one_div_pos.mpr hden, ?_⟩
    rw [div_lt_one hden]
    linarith
  have hcomp_cont : ∀ n, ContinuousOn (comp n) (Set.Icc (0 : ℝ) 1) := by
    intro n
    induction n with
    | zero => exact continuousOn_id
    | succ k ih =>
      have hsc : ContinuousOn (step k) (Set.Icc (0 : ℝ) 1) := by
        refine continuousOn_const.div (continuousOn_const.add continuousOn_id) fun t ht => ?_
        have ha : (2 : ℝ) ≤ (a k : ℝ) := by exact_mod_cast Nat.le_add_left 2 (g k)
        linarith [ht.1]
      exact ih.comp hsc fun t ht => Set.Ioo_subset_Icc_self (hstep_maps k ht)
  let K : ℕ → Set ℝ := fun n => comp n '' Set.Icc (0 : ℝ) 1
  have hKcomp : ∀ n, IsCompact (K n) := fun n => isCompact_Icc.image_of_continuousOn (hcomp_cont n)
  have hKne : ∀ n, (K n).Nonempty := fun n => ⟨comp n 0, 0, ⟨le_rfl, zero_le_one⟩, rfl⟩
  have hKanti : ∀ n, K (n + 1) ⊆ K n := fun n => by
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨step n t, Set.Ioo_subset_Icc_self (hstep_maps n ht), rfl⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    K hKanti hKne (hKcomp 0) (fun n => (hKcomp n).isClosed)
  have hstep_tail : ∀ (k : ℕ) (t : ℝ), t ∈ Set.Ioo (0 : ℝ) 1 →
      Nat.floor (1 / step k t) = a k ∧ 1 / step k t - (Nat.floor (1 / step k t) : ℝ) = t := by
    intro k t ⟨ht0, ht1⟩
    have h1 : 1 / step k t = (a k : ℝ) + t := by simp [step]
    have hfl : Nat.floor (1 / step k t) = a k := by
      rw [h1]
      exact (Nat.floor_eq_iff (by positivity)).mpr ⟨by linarith, by linarith⟩
    exact ⟨hfl, by rw [hfl, h1]; ring⟩
  have hx_open : ∀ n : ℕ, ∃ s : ℝ, s ∈ Set.Ioo (0 : ℝ) 1 ∧ x = comp n s := fun n => by
    obtain ⟨t, ht, hxt⟩ := Set.mem_iInter.mp hx (n + 1)
    exact ⟨step n t, hstep_maps n ht, hxt.symm⟩
  have hstep_iter : ∀ n : ℕ, ∃ s : ℝ, s ∈ Set.Ioo (0 : ℝ) 1 ∧
      (fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ))^[n] x = step n s := by
    intro n
    obtain ⟨s, hs, hxs⟩ := hx_open (n + 1)
    have hshift : ∀ m : ℕ, ∀ f : ℝ → ℝ,
        (∀ k u, u ∈ Set.Ioo (0 : ℝ) 1 →
          (fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ)) (step k u) = u) →
        ∀ u ∈ Set.Ioo (0 : ℝ) 1,
          (fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ))^[m] (comp m u) = u := by
      intro m _ hT
      induction m with
      | zero => intro u _; rfl
      | succ k ih =>
        intro u hu
        change ((fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ))^[k + 1]) (comp k (step k u)) = u
        rw [Function.iterate_succ_apply', ih (step k u) (hstep_maps k (Set.Ioo_subset_Icc_self hu))]
        exact hT k u hu
    have hT : ∀ k u, u ∈ Set.Ioo (0 : ℝ) 1 →
        (fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ)) (step k u) = u :=
      fun k u hu => (hstep_tail k u hu).2
    refine ⟨s, hs, ?_⟩
    rw [hxs]
    exact hshift n id hT (step n s) (hstep_maps n (Set.Ioo_subset_Icc_self hs))
  have hx_unit : 0 < x ∧ x < 1 := by
    obtain ⟨s, hs, hxs⟩ := hstep_iter 0
    change x = step 0 s at hxs
    rw [hxs]
    exact hstep_maps 0 (Set.Ioo_subset_Icc_self hs)
  have hx_irr : x ∉ Set.range ((↑) : ℚ → ℝ) := by
    rintro ⟨q, hq⟩
    have hqpos : 0 < q := by exact_mod_cast (hq.symm ▸ hx_unit.1 : (0 : ℝ) < (q : ℝ))
    have hdesc : ∀ (d : ℕ) (p : ℕ) (r : ℝ),
        0 < p → r = (p : ℝ) / (d : ℝ) → 0 < r → r < 1 →
        ∃ n : ℕ, (fun t : ℝ => 1 / t - (Nat.floor (1 / t) : ℝ))^[n] r = 0 := by
      intro d
      induction d using Nat.strong_induction_on with
      | ind d ih =>
        intro p r hp hr hr0 hr1
        have hd0 : 0 < d := by
          by_contra hd; have hd' : d = 0 := by omega
          rw [hd', Nat.cast_zero, div_zero] at hr; linarith
        have hpd : p < d := by
          rw [hr, div_lt_one (by positivity)] at hr1
          exact_mod_cast hr1
        let rem := d % p
        have hfl : Nat.floor (1 / r) = d / p := by
          rw [hr, one_div_div]
          refine (Nat.floor_eq_iff (by positivity)).mpr ⟨?_, ?_⟩
          · rw [le_div_iff₀ (by positivity)]
            exact_mod_cast Nat.div_mul_le_self d p
          · rw [div_lt_iff₀ (by positivity)]
            have : d < (d / p + 1) * p := by
              have hlt := Nat.mod_lt d hp
              have hdm := Nat.div_add_mod d p
              nlinarith
            exact_mod_cast this
        have hnext : 1 / r - (Nat.floor (1 / r) : ℝ) = (rem : ℝ) / (p : ℝ) := by
          rw [hfl, hr, one_div_div]
          have hdiv : (d : ℝ) = (p : ℝ) * (d / p : ℕ) + (rem : ℝ) := by
            exact_mod_cast (Nat.div_add_mod d p).symm
          have hpne : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne'
          field_simp [hpne]
          linarith
        by_cases hrem : rem = 0
        · refine ⟨1, ?_⟩
          simp only [Function.iterate_one, hnext, hrem, Nat.cast_zero, zero_div]
        · have hrempos : 0 < rem := Nat.pos_of_ne_zero hrem
          have hremlt : rem < p := Nat.mod_lt d hp
          have hr'0 : 0 < (rem : ℝ) / (p : ℝ) := div_pos (by positivity) (by positivity)
          have hr'1 : (rem : ℝ) / (p : ℝ) < 1 := by
            rw [div_lt_one (by positivity)]; exact_mod_cast hremlt
          obtain ⟨n, hn⟩ := ih p hpd rem ((rem : ℝ) / (p : ℝ)) hrempos rfl hr'0 hr'1
          refine ⟨n + 1, ?_⟩
          rw [Function.iterate_succ_apply, hnext]
          exact hn
    have hnum : 0 < q.num := Rat.num_pos.mpr hqpos
    obtain ⟨n, hn⟩ := hdesc q.den q.num.toNat x (by omega) (by
      rw [← hq, Rat.cast_def]
      congr 1
      exact_mod_cast (Int.toNat_of_nonneg hnum.le).symm) hx_unit.1 hx_unit.2
    obtain ⟨s, hs, hxs⟩ := hstep_iter n
    have hpos := (hstep_maps n (Set.Ioo_subset_Icc_self hs)).1
    linarith
  let xIrr : IrrUnit := ⟨x, hx_unit.1, hx_unit.2, hx_irr⟩
  have hval_iter : ∀ n : ℕ, ((gaussMap^[n]) xIrr).val =
      (fun t : ℝ => 1 / t - (Nat.floor (1 / t) : ℝ))^[n] x := by
    intro n
    induction n with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      change 1 / ((gaussMap^[k]) xIrr).val - (Nat.floor (1 / ((gaussMap^[k]) xIrr).val) : ℝ) = _
      rw [ih]
  refine ⟨xIrr, fun n => ?_⟩
  obtain ⟨s, hs, hxs⟩ := hstep_iter n
  change g n < Nat.floor (1 / ((gaussMap^[n]) xIrr).val)
  rw [hval_iter n, hxs, (hstep_tail n s hs).1]
  dsimp only [a]
  omega

/-- Under CH (`𝔠 = ℵ₁`), the Hurewicz property is not productive (`TBE-OP-0205`). -/
theorem hurewiczConsistentlyProductive_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.HurewiczConsistentlyProductive := by
  intro hProd
  obtain ⟨X, Y, hX, hY, hSum⟩ := exists_sierpinski_pair_sum_irrational_of_ch hch
  have hHXY : IsHurewiczSpace (↥X × ↥Y) :=
    hProd X Y (isHurewiczSpace_of_sierpinski hX) (isHurewiczSpace_of_sierpinski hY)
  let addIrr : ↥X × ↥Y → IrrUnit := fun p =>
    ⟨p.1.val + p.2.val, hSum ▸ ⟨p.1.val, p.1.property, p.2.val, p.2.property, rfl⟩⟩
  have hadd_cont : Continuous addIrr :=
    ((continuous_subtypeVal.comp continuous_fst).add
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  let φ : ↥X × ↥Y → (ℕ → ℕ) := cfMap ∘ addIrr
  have hφ_cont : Continuous φ := continuous_cfMap.comp hadd_cont
  have hφ_dom : ∀ g : ℕ → ℕ, ∃ p : ↥X × ↥Y, ∀ n, g n < φ p n := fun g => by
    obtain ⟨z, hz⟩ := cfMap_dominates g
    have hzmem : z.val ∈ {w : ℝ | ∃ x ∈ X, ∃ y ∈ Y, w = x + y} := hSum.symm ▸ z.property
    obtain ⟨x, hxX, y, hyY, hxy⟩ := hzmem
    refine ⟨(⟨x, hxX⟩, ⟨y, hyY⟩), fun n => ?_⟩
    have heq : addIrr (⟨x, hxX⟩, ⟨y, hyY⟩) = z := Subtype.ext hxy.symm
    simpa only [φ, Function.comp_apply, heq] using hz n
  let 𝒰 : ℕ → Set (Set (↥X × ↥Y)) := fun n =>
    Set.range (fun k : ℕ => {p : ↥X × ↥Y | φ p n ≤ k})
  have h𝒰 : ∀ n, 𝒰 n ∈ openCovers (↥X × ↥Y) ∧ NoFiniteSubcover (𝒰 n) := by
    intro n
    refine ⟨⟨⟨⟨_, 0, rfl⟩,
      fun p => ⟨{q | φ q n ≤ φ p n}, ⟨φ p n, rfl⟩, show φ p n ≤ φ p n from le_rfl⟩, ?_⟩, ?_⟩, ?_⟩
    · rintro ⟨k, hk⟩
      dsimp only at hk
      obtain ⟨p, hp⟩ := hφ_dom (fun _ => k)
      have h1 : φ p n ≤ k := by
        have : p ∈ {q : ↥X × ↥Y | φ q n ≤ k} := hk.symm ▸ mem_univ p
        exact this
      have h2 := hp n
      omega
    · rintro _ ⟨k, rfl⟩
      dsimp only
      have hpre : {p : ↥X × ↥Y | φ p n ≤ k} = (fun p => φ p n) ⁻¹' Set.Iic k := rfl
      rw [hpre]
      exact (isOpen_discrete _).preimage ((continuous_apply n).comp hφ_cont)
    · intro F hF hcov
      have hex : ∀ V : F, ∃ k : ℕ, {p : ↥X × ↥Y | φ p n ≤ k} = V.val := fun V => hF V.property
      choose kOf hkOf using hex
      classical
      let M : ℕ := F.attach.sup kOf
      obtain ⟨p, hp⟩ := hφ_dom (fun _ => M)
      have hpmem : p ∈ ⋃₀ (↑F : Set (Set (↥X × ↥Y))) := hcov ▸ mem_univ p
      obtain ⟨V, hVF, hpV⟩ := Set.mem_sUnion.mp hpmem
      have hle : kOf ⟨V, hVF⟩ ≤ M := Finset.le_sup (f := kOf) (Finset.mem_attach _ _)
      have hpk : φ p n ≤ kOf ⟨V, hVF⟩ := by
        have hVeq : {p | φ p n ≤ kOf ⟨V, hVF⟩} = V := hkOf ⟨V, hVF⟩
        rw [← hVeq] at hpV
        exact hpV
      have h2 := hp n
      omega
  obtain ⟨ℱ, hℱ, hΓ⟩ := hHXY 𝒰 h𝒰
  have hbound : ∀ n : ℕ, ∃ M : ℕ, ∀ p ∈ ⋃₀ ℱ n, φ p n ≤ M := fun n => by
    have hfin := (hℱ n).1
    have hex : ∀ V : ℱ n, ∃ k : ℕ, {p : ↥X × ↥Y | φ p n ≤ k} = V.val := fun V => (hℱ n).2 V.property
    choose kOf hkOf using hex
    classical
    let Ffin := hfin.toFinset
    refine ⟨Ffin.attach.sup (fun V => kOf ⟨V.val, hfin.mem_toFinset.mp V.property⟩), fun p hp => ?_⟩
    obtain ⟨V, hVF, hpV⟩ := Set.mem_sUnion.mp hp
    have hle : kOf ⟨V, hVF⟩ ≤
        Ffin.attach.sup (fun W => kOf ⟨W.val, hfin.mem_toFinset.mp W.property⟩) :=
      Finset.le_sup (f := fun W : Ffin => kOf ⟨W.val, hfin.mem_toFinset.mp W.property⟩)
        (Finset.mem_attach _ ⟨V, hfin.mem_toFinset.mpr hVF⟩)
    have hpk : φ p n ≤ kOf ⟨V, hVF⟩ := by
      have hVeq : {p | φ p n ≤ kOf ⟨V, hVF⟩} = V := hkOf ⟨V, hVF⟩
      rw [← hVeq] at hpV
      exact hpV
    exact hpk.trans hle
  choose g hg using hbound
  obtain ⟨p, hp⟩ := hφ_dom g
  have hmiss_all : ∀ n : ℕ, p ∉ ⋃₀ ℱ n := fun n hpm => by
    have h1 := hg n p hpm
    have h2 := hp n
    omega
  obtain ⟨_, ⟨n, rfl⟩, hpn⟩ := hΓ.1.covers p
  exact hmiss_all n hpn

/-- Under CH (`𝔠 = ℵ₁`), Borel's Conjecture for `S_fin(ℬ, ℬ)` fails (`TBE-OP-0105`). -/
theorem borelConjectureForSfinBorel_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.BorelConjectureForSfinBorel := by
  intro hBC
  obtain ⟨X, _, hX, _, _⟩ := exists_sierpinski_pair_sum_irrational_of_ch hch
  exact hX.2.1 (hBC X (borelSfin_of_sierpinski hX))

/-! ### Part 4: Cofinality inequalities under CH (`TBE-OP-2172`, `TBE-OP-2622`) -/

/-- Under CH (`𝔠 = ℵ₁`), `add(ℳ) = cov(ℳ) = ℵ₁`, refuting `cf(cov(ℳ)) < cf(add(ℳ))`
(`TBE-OP-2172`). -/
theorem cofCovMeagreLessThanCofAddMeagre_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.CofCovMeagreLessThanCofAddMeagre := by
  dsimp only [SelectionAndReals.CofCovMeagreLessThanCofAddMeagre]
  have hsing : ∀ x : ℝ, IsNowhereDense ({x} : Set ℝ) := fun x => by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    ext y
    simp only [mem_empty_iff_false, iff_false]
    intro hy
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior y hy
    have hyx : y = x := Set.mem_singleton_iff.mp (interior_subset hy)
    have hmem : y + ε / 2 ∈ Metric.ball y ε := by
      rw [Metric.mem_ball, Real.dist_eq]
      simp [abs_of_pos (half_pos hε), hε]
    have hEq : y + ε / 2 = x := Set.mem_singleton_iff.mp (interior_subset (hball hmem))
    linarith
  have huniv_not : ¬ IsMeagre (Set.univ : Set ℝ) :=
    not_isMeagre_of_isOpen isOpen_univ Set.univ_nonempty
  have hmeag_sUnion : ∀ ℱ : Set (Set ℝ), ℱ.Countable → (∀ M ∈ ℱ, IsMeagre M) →
      IsMeagre (⋃₀ ℱ) := fun ℱ hℱc hℱm => by
    rw [Set.sUnion_eq_iUnion]
    have : Countable ℱ := hℱc.to_subtype
    exact isMeagre_iUnion fun M => hℱm M.val M.property
  have hcov_le : covMeagre ≤ ℵ₁ := by
    have hw : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} := by
      refine ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)), ?_, ?_, ?_⟩
      · rintro _ ⟨x, rfl⟩
        exact (hsing x).isMeagre
      · ext x; simp
      · exact Cardinal.mk_range_eq _ Set.singleton_injective
    exact (csInf_le' hw).trans (by rw [Cardinal.mk_real, hch])
  have hcov_ge : ℵ₁ ≤ covMeagre := by
    have hne : ({κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ}).Nonempty :=
      ⟨#ℝ, Set.range (fun x : ℝ => ({x} : Set ℝ)),
        by rintro _ ⟨x, rfl⟩; exact (hsing x).isMeagre,
        by ext x; simp, Cardinal.mk_range_eq _ Set.singleton_injective⟩
    refine le_csInf hne ?_
    rintro κ ⟨ℱ, hℱm, hℱcov, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hℱc : ℱ.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    have hmeag : IsMeagre (⋃₀ ℱ) := hmeag_sUnion ℱ hℱc hℱm
    rw [hℱcov] at hmeag
    exact huniv_not hmeag
  have hadd_le : sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ M ∈ ℱ, IsMeagre M) ∧ ¬ IsMeagre (⋃₀ ℱ) ∧ #ℱ = κ} ≤ ℵ₁ := by
    have hw : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ¬ IsMeagre (⋃₀ ℱ) ∧ #ℱ = κ} := by
      refine ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)), ?_, ?_, ?_⟩
      · rintro _ ⟨x, rfl⟩; exact (hsing x).isMeagre
      · have heq : ⋃₀ Set.range (fun x : ℝ => ({x} : Set ℝ)) = Set.univ := by ext x; simp
        rw [heq]; exact huniv_not
      · exact Cardinal.mk_range_eq _ Set.singleton_injective
    exact (csInf_le' hw).trans (by rw [Cardinal.mk_real, hch])
  have hadd_ge : ℵ₁ ≤ sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ M ∈ ℱ, IsMeagre M) ∧ ¬ IsMeagre (⋃₀ ℱ) ∧ #ℱ = κ} := by
    have hne : ({κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ¬ IsMeagre (⋃₀ ℱ) ∧ #ℱ = κ}).Nonempty :=
      ⟨#ℝ, Set.range (fun x : ℝ => ({x} : Set ℝ)),
        by rintro _ ⟨x, rfl⟩; exact (hsing x).isMeagre,
        by have heq : ⋃₀ Set.range (fun x : ℝ => ({x} : Set ℝ)) = Set.univ := by ext x; simp
           rw [heq]; exact huniv_not,
        Cardinal.mk_range_eq _ Set.singleton_injective⟩
    refine le_csInf hne ?_
    rintro κ ⟨ℱ, hℱm, hnot, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hℱc : ℱ.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    exact hnot (hmeag_sUnion ℱ hℱc hℱm)
  rw [le_antisymm hcov_le hcov_ge, le_antisymm hadd_le hadd_ge]
  exact lt_irrefl _

/-- Under CH (`𝔠 = ℵ₁`), `add(𝒩) = cov(𝒩) = ℵ₁`, refuting `cf(cov(𝒩)) < cf(add(𝒩))`
(`TBE-OP-2622`). -/
theorem cofCovNullLessThanCofAddNull_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.CofCovNullLessThanCofAddNull := by
  dsimp only [SelectionAndReals.CofCovNullLessThanCofAddNull]
  let isNull (N : Set ℝ) : Prop :=
    ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
      ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε
  have hsing_null : ∀ x : ℝ, isNull {x} := fun x ε hε => by
    refine ⟨fun n => if n = 0 then x - ε / 4 else 0,
      fun n => if n = 0 then x + ε / 4 else 0,
      fun n => by dsimp only; split_ifs <;> linarith, ?_, fun k => ?_⟩
    · rintro y rfl
      exact Set.mem_iUnion.mpr ⟨0, by dsimp only; simp only [ite_true]; constructor <;> linarith⟩
    · cases k with
      | zero => simp [hε]
      | succ m =>
        have hsum : (Finset.range (m + 1)).sum
            (fun n => (if n = 0 then x + ε / 4 else 0) - (if n = 0 then x - ε / 4 else 0)) =
            ε / 2 := by
          rw [Finset.sum_eq_single 0]
          · simp; ring
          · intro b _ hb; simp [hb]
          · intro h0; exact (h0 (Finset.mem_range.mpr (Nat.zero_lt_succ m))).elim
        linarith
  have hnull_vol : ∀ N : Set ℝ, isNull N → volume N = 0 := fun N hN => by
    refine le_antisymm ?_ bot_le
    refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
    rw [zero_add]
    obtain ⟨a, b, hab, hsub, hsum⟩ := hN (ε : ℝ) hε
    have h1 : volume N ≤ ∑' n : ℕ, volume (Set.Ioo (a n) (b n)) :=
      (measure_mono hsub).trans (measure_iUnion_le _)
    have h2 : (∑' n : ℕ, volume (Set.Ioo (a n) (b n))) ≤ (ε : ℝ≥0∞) := by
      rw [tsum_eq_iSup_sum]
      refine iSup_le fun F => ?_
      let K : ℕ := F.sup id + 1
      have hFK : F ⊆ Finset.range K := fun n hn =>
        Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hn))
      have hle : F.sum (fun n => volume (Set.Ioo (a n) (b n))) ≤
          (Finset.range K).sum (fun n => ENNReal.ofReal (b n - a n)) := by
        refine (Finset.sum_le_sum_of_subset hFK).trans ?_
        exact Finset.sum_le_sum fun n _ => by rw [Real.volume_Ioo]
      rw [← ENNReal.ofReal_sum_of_nonneg (fun n _ => sub_nonneg.mpr (hab n))] at hle
      refine hle.trans ?_
      rw [← ENNReal.ofReal_coe_nnreal]
      exact ENNReal.ofReal_le_ofReal (hsum K).le
    exact h1.trans h2
  have huniv_not : ¬ isNull Set.univ := fun hu => by
    have h0 := hnull_vol Set.univ hu
    have hpos : (0 : ℝ≥0∞) < volume (Set.Ioo (0 : ℝ) 1) := by rw [Real.volume_Ioo]; norm_num
    exact hpos.ne' (measure_mono_null (Set.subset_univ _) h0)
  have hnull_sUnion : ∀ ℱ : Set (Set ℝ), ℱ.Countable → (∀ N ∈ ℱ, isNull N) → isNull (⋃₀ ℱ) := by
    intro ℱ hℱc hℱn ε hε
    by_cases hne : ℱ.Nonempty
    · have : Countable ℱ := hℱc.to_subtype
      have : Nonempty ℱ := hne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_nat ℱ
      have hch : ∀ m : ℕ, ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ (g m).val ⊆ ⋃ n, Ioo (a n) (b n) ∧
          ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε / 2 ^ (m + 1) :=
        fun m => hℱn (g m).val (g m).property (ε / 2 ^ (m + 1)) (by positivity)
      choose a b hab hsub hsum using hch
      let e := Nat.pairEquiv
      refine ⟨fun n => a (e.symm n).1 (e.symm n).2, fun n => b (e.symm n).1 (e.symm n).2,
        fun n => hab _ _, ?_, fun k => ?_⟩
      · rintro x ⟨N, hNℱ, hxN⟩
        obtain ⟨m, hm⟩ := hg ⟨N, hNℱ⟩
        have hxm : x ∈ (g m).val := by rwa [hm]
        obtain ⟨j, hj⟩ := Set.mem_iUnion.mp (hsub m hxm)
        exact Set.mem_iUnion.mpr ⟨e (m, j), by simpa using hj⟩
      · let M : ℕ := (Finset.range k).sup (fun n => (e.symm n).1) + 1
        let J : ℕ := (Finset.range k).sup (fun n => (e.symm n).2) + 1
        have h1 : (Finset.range k).sum (fun n => b (e.symm n).1 (e.symm n).2 -
            a (e.symm n).1 (e.symm n).2) ≤
            (Finset.range M).sum (fun m => (Finset.range J).sum (fun j => b m j - a m j)) := by
          rw [← Finset.sum_product']
          have himg : (Finset.range k).image e.symm ⊆ Finset.range M ×ˢ Finset.range J := by
            intro p hp
            obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hp
            exact Finset.mem_product.mpr
              ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le
                (Finset.le_sup (f := fun n => (e.symm n).1) hn)),
              Finset.mem_range.mpr (Nat.lt_succ_of_le
                (Finset.le_sup (f := fun n => (e.symm n).2) hn))⟩
          calc (Finset.range k).sum (fun n => b (e.symm n).1 (e.symm n).2 -
                a (e.symm n).1 (e.symm n).2)
              = ((Finset.range k).image e.symm).sum (fun p => b p.1 p.2 - a p.1 p.2) :=
                (Finset.sum_image (f := fun p : ℕ × ℕ => b p.1 p.2 - a p.1 p.2)
                  (fun _ _ _ _ h => e.symm.injective h)).symm
            _ ≤ (Finset.range M ×ˢ Finset.range J).sum (fun p => b p.1 p.2 - a p.1 p.2) :=
                Finset.sum_le_sum_of_subset_of_nonneg himg
                  (fun p _ _ => sub_nonneg.mpr (hab p.1 p.2))
        have h2 : (Finset.range M).sum (fun m => (Finset.range J).sum (fun j => b m j - a m j)) <
            (Finset.range M).sum (fun m => ε / 2 ^ (m + 1)) := by
          refine Finset.sum_lt_sum_of_nonempty ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ _)⟩
            (fun m _ => hsum m J)
        have h3 : (Finset.range M).sum (fun m => ε / 2 ^ (m + 1)) ≤ ε := by
          have hgeom : (Finset.range M).sum (fun m => (1 / 2 : ℝ) ^ (m + 1)) ≤ 1 := by
            clear h1 h2
            induction M with
            | zero => simp
            | succ r ih =>
              rw [Finset.sum_range_succ]
              have hexact : ∀ t : ℕ,
                  (Finset.range t).sum (fun m => (1 / 2 : ℝ) ^ (m + 1)) = 1 - (1 / 2 : ℝ) ^ t := by
                intro t
                induction t with
                | zero => simp
                | succ s ihs =>
                  rw [Finset.sum_range_succ, ihs, pow_succ]
                  ring
              rw [hexact r, pow_succ]
              have hnn : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ r := by positivity
              linarith
          have hfac : (Finset.range M).sum (fun m => ε / 2 ^ (m + 1)) =
              ε * (Finset.range M).sum (fun m => (1 / 2 : ℝ) ^ (m + 1)) := by
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl fun m _ => ?_
            rw [one_div, inv_pow, div_eq_mul_inv]
          rw [hfac]
          nlinarith
        linarith
    · have hemp : ℱ = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
      rw [hemp, Set.sUnion_empty]
      exact ⟨fun _ => 0, fun _ => 0, fun _ => le_rfl, Set.empty_subset _, fun _ => by simp [hε]⟩
  have hsing_w : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} :=
    ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)),
      by rintro _ ⟨x, rfl⟩; exact hsing_null x,
      by ext x; simp, Cardinal.mk_range_eq _ Set.singleton_injective⟩
  have hcov_le : sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} ≤ ℵ₁ :=
    (csInf_le' hsing_w).trans (by rw [Cardinal.mk_real, hch])
  have hcov_ge : ℵ₁ ≤ sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} := by
    refine le_csInf ⟨#ℝ, hsing_w⟩ ?_
    rintro κ ⟨ℱ, hℱn, hℱcov, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    exact huniv_not (hℱcov ▸ hnull_sUnion ℱ (Cardinal.le_aleph0_iff_set_countable.mp hle0) hℱn)
  have hadd_w : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ¬ isNull (⋃₀ ℱ) ∧ #ℱ = κ} :=
    ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)),
      by rintro _ ⟨x, rfl⟩; exact hsing_null x,
      by have heq : ⋃₀ Set.range (fun x : ℝ => ({x} : Set ℝ)) = Set.univ := by ext x; simp
         rw [heq]; exact huniv_not,
      Cardinal.mk_range_eq _ Set.singleton_injective⟩
  have hadd_le : sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ¬ isNull (⋃₀ ℱ) ∧ #ℱ = κ} ≤ ℵ₁ :=
    (csInf_le' hadd_w).trans (by rw [Cardinal.mk_real, hch])
  have hadd_ge : ℵ₁ ≤ sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ¬ isNull (⋃₀ ℱ) ∧ #ℱ = κ} := by
    refine le_csInf ⟨#ℝ, hadd_w⟩ ?_
    rintro κ ⟨ℱ, hℱn, hnot, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    exact hnot (hnull_sUnion ℱ (Cardinal.le_aleph0_iff_set_countable.mp hle0) hℱn)
  rw [le_antisymm hcov_le hcov_ge, le_antisymm hadd_le hadd_ge]
  exact lt_irrefl _

/-! ### Part 5: Real convergence number equals `𝔱` under CH (`TBE-OP-2175`) -/

/-- Under CH (`𝔠 = ℵ₁`), the real-valued convergence cardinal equals `𝔱` (`TBE-OP-2175`). -/
theorem realConvergenceNumberEqualsTowerNumber_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SelectionAndReals.RealConvergenceNumberEqualsTowerNumber := by
  dsimp only [SelectionAndReals.RealConvergenceNumberEqualsTowerNumber]
  have ht : TopologyByExample.towerNumber = ℵ₁ :=
    le_antisymm (TopologyByExample.towerNumber_le_continuum.trans hch.le)
      TopologyByExample.aleph_one_le_towerNumber
  rw [ht]
  let S := {κ : Cardinal.{0} | ∃ ℱ : Set (ℕ → ℝ),
    (∀ f ∈ ℱ, ∃ M : ℝ, ∀ n, |f n| ≤ M) ∧
    (¬ ∃ s : ℕ → ℕ, StrictMono s ∧ ∀ f ∈ ℱ, ∃ L : ℝ, Tendsto (f ∘ s) atTop (𝓝 L)) ∧
    #ℱ = κ}
  let ℱ₀ : Set (ℕ → ℝ) := Set.range (fun b : ℕ → Bool => fun n => if b n then (1 : ℝ) else 0)
  have hℱ₀_in : #ℱ₀ ∈ S := by
    refine ⟨ℱ₀, ?_, ?_, rfl⟩
    · rintro _ ⟨b, rfl⟩
      refine ⟨1, fun n => ?_⟩
      cases h : b n <;> simp [h]
    · rintro ⟨s, hs, hconv⟩
      classical
      let b : ℕ → Bool := fun n =>
        if h : ∃ m : ℕ, s m = n then decide (Classical.choose h % 2 = 0) else false
      let f : ℕ → ℝ := fun n => if b n then 1 else 0
      obtain ⟨L, hL⟩ := hconv f ⟨b, rfl⟩
      have hf : ∀ m : ℕ, f (s m) = if m % 2 = 0 then 1 else 0 := fun m => by
        have hex : ∃ m', s m' = s m := ⟨m, rfl⟩
        have hch' : Classical.choose hex = m := hs.injective (Classical.choose_spec hex)
        simp only [f, b, dite_eq_left hex, hch', decide_eq_true_eq]
      have hev : Tendsto (fun m => f (s (2 * m))) atTop (𝓝 L) :=
        hL.comp (tendsto_atTop_mono (fun m => show m ≤ 2 * m by omega) tendsto_id)
      have hod : Tendsto (fun m => f (s (2 * m + 1))) atTop (𝓝 L) :=
        hL.comp (tendsto_atTop_mono (fun m => show m ≤ 2 * m + 1 by omega) tendsto_id)
      have hev1 : Tendsto (fun _ : ℕ => (1 : ℝ)) atTop (𝓝 L) := by
        refine hev.congr fun m => ?_
        rw [hf (2 * m)]; simp [show (2 * m) % 2 = 0 by omega]
      have hod0 : Tendsto (fun _ : ℕ => (0 : ℝ)) atTop (𝓝 L) := by
        refine hod.congr fun m => ?_
        rw [hf (2 * m + 1)]; simp [show (2 * m + 1) % 2 = 1 by omega]
      have h10 : (1 : ℝ) = 0 :=
        (tendsto_nhds_unique tendsto_const_nhds hev1).trans
          (tendsto_nhds_unique tendsto_const_nhds hod0).symm
      norm_num at h10
  have hle : sInf S ≤ ℵ₁ := by
    refine (csInf_le' hℱ₀_in).trans ?_
    refine (Cardinal.mk_range_le.trans ?_).trans hch.le
    simp only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
      Cardinal.two_power_aleph0, le_rfl]
  have hge : ℵ₁ ≤ sInf S := by
    refine le_csInf ⟨#ℱ₀, hℱ₀_in⟩ ?_
    rintro κ ⟨ℱ, hℱbdd, hnot, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have : Countable ℱ := Cardinal.mk_le_aleph0_iff.mp hle0
    by_cases hne : ℱ.Nonempty
    · have : Nonempty ℱ := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat ℱ
      have hstep : ∀ (n : ℕ) (φ : ℕ → ℕ), StrictMono φ →
          ∃ (σ : ℕ → ℕ) (L : ℝ), StrictMono σ ∧
            Tendsto (fun k => (e n).val (φ (σ k))) atTop (𝓝 L) := by
        intro n φ _
        obtain ⟨M, hM⟩ := hℱbdd (e n).val (e n).property
        have hmem : ∀ k, (e n).val (φ k) ∈ Set.Icc (-M) M := fun k => abs_le.mp (hM (φ k))
        obtain ⟨L, _, σ, hσ, hconv⟩ := isCompact_Icc.isSeqCompact hmem
        exact ⟨σ, L, hσ, hconv⟩
      let nextStep : ℕ → {φ : ℕ → ℕ // StrictMono φ} → {φ : ℕ → ℕ // StrictMono φ} :=
        fun n prev =>
          ⟨prev.val ∘ Classical.choose (hstep n prev.val prev.property),
            prev.property.comp
              (Classical.choose_spec (Classical.choose_spec (hstep n prev.val prev.property))).1⟩
      let build : ℕ → {φ : ℕ → ℕ // StrictMono φ} := Nat.rec ⟨id, strictMono_id⟩ nextStep
      have hbuild_conv : ∀ n : ℕ, ∃ L : ℝ,
          Tendsto (fun k => (e n).val ((build (n + 1)).val k)) atTop (𝓝 L) := fun n => by
        let prev := build n
        exact ⟨Classical.choose (Classical.choose_spec (hstep n prev.val prev.property)),
          (Classical.choose_spec (Classical.choose_spec (hstep n prev.val prev.property))).2⟩
      have hbuild_sub : ∀ n m : ℕ, n ≤ m →
          ∃ τ : ℕ → ℕ, StrictMono τ ∧ (build m).val = (build n).val ∘ τ := by
        intro n m hnm
        induction hnm with
        | refl => exact ⟨id, strictMono_id, rfl⟩
        | @step k _ ih =>
          obtain ⟨τ, hτ, hτeq⟩ := ih
          let prev := build k
          let σ := Classical.choose (hstep k prev.val prev.property)
          have hσ : StrictMono σ :=
            (Classical.choose_spec (Classical.choose_spec (hstep k prev.val prev.property))).1
          refine ⟨τ ∘ σ, hτ.comp hσ, ?_⟩
          change prev.val ∘ σ = (build n).val ∘ (τ ∘ σ)
          rw [hτeq]; rfl
      let ψ : ℕ → ℕ := fun k => (build k).val k
      have hψmono : StrictMono ψ := strictMono_nat_of_lt_succ fun k => by
        obtain ⟨τ, hτ, hτeq⟩ := hbuild_sub k (k + 1) (Nat.le_succ k)
        change (build k).val k < (build (k + 1)).val (k + 1)
        rw [hτeq]
        exact (build k).property (lt_of_lt_of_le (Nat.lt_succ_self k) (hτ.id_le (k + 1)))
      refine hnot ⟨ψ, hψmono, fun f hf => ?_⟩
      obtain ⟨n, hn⟩ := he ⟨f, hf⟩
      obtain ⟨L, hL⟩ := hbuild_conv n
      refine ⟨L, ?_⟩
      have htail : ∀ k : ℕ, ∃ j : ℕ, k + (n + 1) ≤ j ∧
          ψ (k + (n + 1)) = (build (n + 1)).val j := fun k => by
        obtain ⟨τ, hτ, hτeq⟩ := hbuild_sub (n + 1) (k + (n + 1)) (Nat.le_add_left _ _)
        refine ⟨τ (k + (n + 1)), hτ.id_le _, ?_⟩
        change (build (k + (n + 1))).val (k + (n + 1)) = _
        rw [hτeq]; rfl
      choose j hjle hjeq using htail
      have hjtop : Tendsto j atTop atTop :=
        tendsto_atTop_mono hjle (tendsto_add_atTop_nat (n + 1))
      have hshift : Tendsto (fun k => f (ψ (k + (n + 1)))) atTop (𝓝 L) := by
        have hcomp := hL.comp hjtop
        have hfeq : (e n).val = f := congrArg Subtype.val hn
        simpa only [Function.comp_def, hfeq, ← hjeq] using hcomp
      exact (tendsto_add_atTop_iff_nat (n + 1)).mp hshift
    · exact hnot ⟨id, strictMono_id, fun f hf => (hne ⟨f, hf⟩).elim⟩
  exact le_antisymm hle hge

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7CSierpinski
