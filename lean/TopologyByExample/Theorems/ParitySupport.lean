/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerNotHurewicz
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Real
import TopologyByExample.Theorems.SigmaCompactSubmetrizable

/-!
# Bounding scales in a Borel set without a σ-compact hull

Take the subset of Cantor space consisting of all finite supports and all
supports with infinitely many odd positions. Double each term of a bounding
scale and optionally add one. With the bounding number equal to the continuum,
the choices can be made so that the resulting scale with finite supports
admits no σ-compact hull in this Borel set.

Tsaban, *Selection principles and special sets of reals* (arXiv:math/0609601v5),
Problem 2.3, update 1, reports a negative result of Banakh and Zdomskyy under
the weaker hypothesis that the bounding and dominating numbers are equal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets.Parity

open CardinalCharacteristics

/-- The odd coordinates of a binary sequence. -/
private def odd (x : ℕ → Bool) (k : ℕ) : Bool := x (2 * k + 1)

/-- Finite supports and supports containing infinitely many odd positions. -/
private def region : Set (ℕ → Bool) := finiteSupport ∪ odd ⁻¹' finiteSupportᶜ

/-- A binary perturbation of a doubled sequence. -/
private def perturb (f : ℕ → ℕ) (x : ℕ → Bool) (n : ℕ) : ℕ :=
  2 * f n + if x n then 1 else 0

private theorem perturb_lt {f g : ℕ → ℕ} {i j : ℕ} (h : f i < g j) (x y : ℕ → Bool) :
    perturb f x i < perturb g y j := by
  unfold perturb
  split_ifs <;> omega

private theorem strictMono_perturb {f : ℕ → ℕ} (hf : StrictMono f) (x : ℕ → Bool) :
    StrictMono (perturb f x) :=
  fun _ _ h ↦ perturb_lt (hf h) x x

private theorem half_perturb (f : ℕ → ℕ) (x : ℕ → Bool) (n : ℕ) :
    perturb f x n / 2 = f n := by
  unfold perturb
  split <;> omega

private theorem continuous_perturb {f : ℕ → ℕ} (hf : StrictMono f) :
    Continuous (fun x ↦ rangeCode (perturb f x)) := by
  apply continuous_pi
  intro k
  by_cases hk : k / 2 ∈ range f
  · obtain ⟨i, hi⟩ := hk
    let bit (b : Bool) : Bool := decide (2 * f i + (if b then 1 else 0) = k)
    have he : (fun x ↦ rangeCode (perturb f x) k) = fun x : ℕ → Bool ↦ bit (x i) := by
      funext x
      rw [Bool.eq_iff_iff]
      change k ∈ support (rangeCode (perturb f x)) ↔ bit (x i) = true
      rw [support_rangeCode]
      simp only [bit, decide_eq_true_eq]
      constructor
      · rintro ⟨j, hj⟩
        have hji : j = i := hf.injective (by rw [hi, ← hj, half_perturb])
        exact hji ▸ hj
      · exact fun h ↦ ⟨i, h⟩
    rw [he]
    exact (continuous_of_discreteTopology (f := bit)).comp (continuous_apply i)
  have he : (fun x ↦ rangeCode (perturb f x) k) = fun _ ↦ false := by
    funext x
    rw [Bool.eq_iff_iff]
    change k ∈ support (rangeCode (perturb f x)) ↔ false = true
    rw [support_rangeCode]
    refine iff_of_false ?_ (by decide)
    rintro ⟨j, rfl⟩
    exact hk ⟨j, (half_perturb f x j).symm⟩
  rw [he]
  exact continuous_const

private theorem mem_region_iff {f : ℕ → ℕ} (hf : StrictMono f) (x : ℕ → Bool) :
    rangeCode (perturb f x) ∈ region ↔ x ∉ finiteSupport := by
  have he : support (odd (rangeCode (perturb f x))) = f '' support x := by
    ext k
    change 2 * k + 1 ∈ support (rangeCode (perturb f x)) ↔ k ∈ f '' support x
    rw [support_rangeCode]
    constructor
    · rintro ⟨i, hi⟩
      change 2 * f i + (if x i then 1 else 0) = 2 * k + 1 at hi
      refine ⟨i, ?_, ?_⟩
      · change x i = true
        split at hi
        · assumption
        · omega
      · split at hi <;> omega
    · rintro ⟨i, hi, rfl⟩
      exact ⟨i, by simp [perturb, show x i = true from hi]⟩
  rw [region, mem_union, or_iff_right
    (rangeCode_notMem_finiteSupport (strictMono_perturb hf x))]
  change ¬(support (odd (rangeCode (perturb f x)))).Finite ↔ ¬(support x).Finite
  rw [he, finite_image_iff hf.injective.injOn]

private theorem avoid {f : ℕ → ℕ} (hf : StrictMono f) (K : ℕ → Set ℝ)
    (hK : ∀ n, IsClosed (K n)) :
    ∃ x : ℕ → Bool, x ∉ finiteSupport ∧
      ((⋃ n, K n) ⊆ cantorReal '' region → cantorReal (rangeCode (perturb f x)) ∉ ⋃ n, K n) := by
  by_cases h : (⋃ n, K n) ⊆ cantorReal '' region
  · let p (x : ℕ → Bool) := cantorReal (rangeCode (perturb f x))
    have hp : Continuous p := isEmbedding_cantorReal.continuous.comp (continuous_perturb hf)
    have hd (n : ℕ) : Disjoint (p ⁻¹' K n) finiteSupport := by
      refine Set.disjoint_left.mpr ?_
      intro x hx hxfin
      obtain ⟨y, hy, he⟩ := h (mem_iUnion.mpr ⟨n, show p x ∈ K n from hx⟩)
      have he' : y = rangeCode (perturb f x) := isEmbedding_cantorReal.injective he
      exact (mem_region_iff hf x).mp (he' ▸ hy) hxfin
    choose g hg using fun n ↦ exists_bound_of_compact_disjoint_finiteSupport
      ((hK n).preimage hp).isCompact (hd n)
    obtain ⟨u, hu, hg'⟩ := exists_strictMono_majorant fun n ↦ g n n + 1
    refine ⟨rangeCode u, rangeCode_notMem_finiteSupport hu, fun _ hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact Nat.not_succ_le_self _ ((hg' n).trans (hg n u hu hn n))
  exact ⟨rangeCode id, rangeCode_notMem_finiteSupport strictMono_id, fun hs ↦ (h hs).elim⟩

private theorem measurable_region : MeasurableSet (cantorReal '' region) := by
  have hf := countable_finiteSupport.measurableSet
  have ho : Continuous odd := continuous_pi fun k ↦ continuous_apply (2 * k + 1)
  have he := isEmbedding_cantorReal.continuous.isClosedEmbedding
    isEmbedding_cantorReal.injective
  exact he.measurableEmbedding.measurableSet_image.mpr
    (hf.union (hf.compl.preimage ho.measurable))

open Cardinal Filter SelectionPrinciples

private theorem enumerate (hb : boundingNumber = 𝔠) :
    ∃ K : BoundingIndex → ℕ → Set ℝ, (∀ a n, IsClosed (K a n)) ∧
      ∀ C : ℕ → Set ℝ, (∀ n, IsClosed (C n)) → ∃ a, K a = C := by
  let U := {U : Set ℝ // IsOpen U}
  have : Nonempty U := ⟨⟨∅, show IsOpen (∅ : Set ℝ) from isOpen_empty⟩⟩
  have : CountableNetwork ℝ :=
    CountableNetwork.of_continuous_injective continuous_id Function.injective_id
  have hU : #U ≤ 𝔠 := CountableNetwork.mk_isOpen_le_continuum
  have hc : #(ℕ → U) ≤ #BoundingIndex := by
    rw [cardinal_boundingIndex, hb, mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right hU).trans_eq continuum_power_aleph0
  obtain ⟨e⟩ := hc
  let g := Function.invFun e
  refine ⟨fun a n ↦ (g a n).valᶜ, fun a n ↦ (g a n).property.isClosed_compl, ?_⟩
  intro C hC
  obtain ⟨a, ha⟩ := Function.invFun_surjective e.injective
    (fun n ↦ ⟨(C n)ᶜ, (hC n).isOpen_compl⟩)
  refine ⟨a, ?_⟩
  funext n
  change (Function.invFun e a n).valᶜ = C n
  rw [ha]
  exact compl_compl _

/-- When the bounding number equals the continuum, some Hurewicz set of reals
of cardinality continuum with Hurewicz finite powers lies in a Borel set
which contains no Fσ superset of it. -/
public theorem exists_no_sigmaCompact_hull (hb : boundingNumber = 𝔠) :
    ∃ X B : Set ℝ, MeasurableSet B ∧ X ⊆ B ∧ #X = 𝔠 ∧ Hurewicz X ∧
      (∀ n : ℕ, Hurewicz (Fin n → X)) ∧
      ∀ C : ℕ → Set ℝ, (∀ n, IsClosed (C n)) → (⋃ n, C n) ⊆ B → ¬X ⊆ ⋃ n, C n := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  obtain ⟨K, hK, hC⟩ := enumerate hb
  choose x hx hxK using fun a ↦ avoid (hf a) (K a) (hK a)
  let g (a : BoundingIndex) := perturb (f a) (x a)
  have hg (a) : StrictMono (g a) := strictMono_perturb (hf a) (x a)
  have hgi (a b) (hab : a < b) : ∀ᶠ n in atTop, g a n < g b n :=
    (hi a b hab).mono fun _ hn ↦ perturb_lt hn (x a) (x b)
  have hgu : IsUnbounded (range g) := by
    rintro ⟨h, hh⟩
    apply hu
    refine ⟨h, ?_⟩
    rintro _ ⟨a, rfl⟩
    filter_upwards [hh _ (mem_range_self a)] with n hn
    exact le_trans (show f a n ≤ g a n by unfold g perturb; omega) hn
  have hp := hurewicz_realScaleSet_finite_power g hg hgi hgu
  refine ⟨realScaleSet g, _, measurable_region, image_mono ?_,
    (cardinal_realScaleSet g hg hgi).trans hb, ?_, hp, ?_⟩
  · rintro y (hy | ⟨a, rfl⟩)
    · exact Or.inl hy
    · exact (mem_region_iff (hf a) (x a)).mpr (hx a)
  · let E : withFiniteSupport g ≃ₜ realScaleSet g :=
      isEmbedding_cantorReal.homeomorphImage _
    let : ZeroDimensionalSpace (withFiniteSupport g) :=
      zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
    let : ZeroDimensionalSpace (realScaleSet g) :=
      zeroDimensionalSpace_of_isInducing E.symm.isInducing
    exact hurewicz_of_continuous_surjective (fun y : Fin 1 → realScaleSet g ↦ y 0)
      (continuous_apply _) (fun z ↦ ⟨fun _ ↦ z, rfl⟩) (hp 1)
  · intro C hc hs hsub
    obtain ⟨a, rfl⟩ := hC C hc
    exact hxK a hs (hsub (mem_image_of_mem _ (Or.inr (mem_range_self a))))

end TopologyByExample.ScaleSets.Parity
