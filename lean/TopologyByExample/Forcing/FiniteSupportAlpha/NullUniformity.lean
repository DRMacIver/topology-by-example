/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.InternalForms.NullCovering
public import TopologyByExample.Forcing.InternalForms.NullCodes
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Probability.Kernel.Representation
import TopologyByExample.Forcing.FiniteSupportAlpha.SparseCodes
import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# The equation `non(𝒩) = ℵ₁` in a transitive model

The equation `non(𝒩) = ℵ₁` says that there is a family of at most `ℵ₁` sets of natural numbers
which is not contained in a null set. With sparse families as codes for null sets this is stated for
a transitive model of ZFC and expressed by a closed sentence of set theory. In the universe of all
sets it is the equation `non(𝒩) = ℵ₁`. It holds in each model with a Sierpiński set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open MeasureTheory Set TopologyByExample.DyadicSteps

namespace TopologyByExample.NullCodes

open CardinalCharacteristics

/-- Each probability measure on a standard Borel space is the image of a measure with the null sets
of the real line. -/
private theorem exists_forall_of_volume_ne_zero {Y : Type} [MeasurableSpace Y]
    [StandardBorelSpace Y] (μ : Measure Y) [IsProbabilityMeasure μ] : ∃ φ : ℝ → Y,
      ∀ (p : Y → Prop), (∀ᵐ y ∂μ, p y) → ∀ S : Set ℝ, volume S ≠ 0 → ∃ x ∈ S, p (φ x) := by
  have : Nonempty Y := nonempty_of_isProbabilityMeasure μ
  obtain ⟨T, hT, hTμ⟩ := μ.exists_measurable_map_eq
  have hI (x : ℝ) : Int.fract x ∈ unitInterval := ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
  refine ⟨fun x ↦ T ⟨_, hI x⟩, fun p hp S hS ↦ ?_⟩
  by_contra! hcon
  refine hS (measure_mono_null (t := ⋃ k : ℤ, (· + (k : ℝ)) ⁻¹'
    (Subtype.val '' (T ⁻¹' {y | ¬p y}))) (fun x hx ↦ ?_) (measure_iUnion_null fun k ↦ ?_))
  · refine mem_iUnion.mpr ⟨-⌊x⌋, ⟨_, hI x⟩, hcon x hx, ?_⟩
    simp [Int.fract, sub_eq_add_neg]
  · rw [measure_preimage_add_right]
    have h1 : volume (T ⁻¹' {y | ¬p y}) = 0 :=
      QuasiMeasurePreserving.preimage_null
        (⟨hT.aemeasurable, hTμ.le.absolutelyContinuous⟩ : QuasiMeasurePreserving T volume μ) hp
    rwa [← comap_subtypeVal_apply measurableSet_Icc]

/-- The equation `non(𝒩) = ℵ₁` says that some family of at most `ℵ₁` sets of natural numbers is not
hit by a single sparse family. -/
theorem nullUniformityNumber_eq_aleph_one_iff :
    nullUniformityNumber = Cardinal.aleph 1 ↔
      ∃ X : Set (Set ℕ), Cardinal.mk X ≤ Cardinal.aleph 1 ∧
        ∀ F, Sparse F → ∃ x ∈ X, ¬Hit F x := by
  have hs (x : Set ℕ) : supp (fun n ↦ @decide (n ∈ x) (Classical.dec _)) = x := by
    ext; simp [supp]
  constructor
  · intro h
    obtain ⟨S, hS, hc⟩ : nullUniformityNumber ∈
        {κ | ∃ S : Set ℝ, volume S ≠ 0 ∧ Cardinal.mk S = κ} :=
      csInf_mem ⟨_, univ, by simp, rfl⟩
    obtain ⟨φ, hφ⟩ := exists_forall_of_volume_ne_zero coins
    refine ⟨(fun x ↦ supp (φ x)) '' S, Cardinal.mk_image_le.trans (hc.trans h).le, fun F hF ↦ ?_⟩
    obtain ⟨x, hx, hn⟩ := hφ (fun y ↦ ¬Hit F (supp y))
      (by simpa [ae_iff] using coins_hit hF) S hS
    exact ⟨_, mem_image_of_mem _ hx, hn⟩
  · rintro ⟨X, hX, hF⟩
    refine le_antisymm ?_ aleph_one_le_nullUniformityNumber
    let b (x : Set ℕ) : ℝ := binary fun n ↦ @decide (n ∈ x) (Classical.dec _)
    refine le_trans (csInf_le' ⟨b '' X, fun h0 ↦ ?_, rfl⟩) (Cardinal.mk_image_le.trans hX)
    obtain ⟨F, hFs, hFh⟩ := exists_sparse (coins_binary h0)
    obtain ⟨x, hx, hn⟩ := hF F hFs
    exact hn (hs x ▸ hFh _ (mem_image_of_mem b hx))

end TopologyByExample.NullCodes

namespace TopologyByExample.Forcing

open TransitiveModel NullCodes

/-- The equation `non(𝒩) = ℵ₁` in the model `M`: for some family of at most `ℵ₁` subsets of `ω`, no
sparse family is a code for a null set which contains the family. -/
@[expose] def NullUniformityEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ X ∈ M, X ⊆ powersetIn M ZFSet.omega ∧ HasInjectionIn M X (aleph1In M) ∧
    ∀ F ∈ M, IsSparseFamilyIn M F → ∃ x ∈ X, ¬IsHitBy F x

section Syntax

open PureDelta0 MillerSyntax SparseAgreementIn

private def UniformityStatement : Body.{0} := fun M w κ P _ _ _ ↦
  ∃ X ∈ M, (X ⊆ P ∧ HasInjectionIn M X κ) ∧ ∀ F ∈ M, SparseAt M w P F →
    ∃ x ∈ X, ∃ k ∈ w, ∀ n ∈ w, k ∈ n → ¬HitAt P F n x

private theorem uniformityStatement_def : Expressible UniformityStatement :=
  .ex (((subset 0 4).toPureFormula.and (PureFormula.hasInjectionIn 0 5)).and
    (.all ((sparseAt_def 7 5 0).imp (bex 1 (bex 8 (ball 9
      ((mem 1 0).imp (hitAt_def 8 3 0 2).not)))).toPureFormula)))

/-- A closed sentence expressing `non(𝒩) = ℵ₁` in every transitive model. -/
theorem NullUniformityEqAleph1In.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ NullUniformityEqAleph1In M) := by
  refine MillerSyntax.closed uniformityStatement_def NullUniformityEqAleph1In fun M _ ↦ ?_
  refine exists_congr fun X ↦ and_congr_right fun _ ↦ and_assoc.trans <|
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun F _ ↦
      imp_congr_ctx sparseAt_iff fun hF ↦ exists_congr fun x ↦ and_congr_right fun _ ↦ ?_
  simp only [IsHitBy, not_forall, not_exists, not_and, exists_prop, hitAt_iff hF.1]

end Syntax

section Universe

open UniverseCode Cardinal
open MillerBridge (R U)

/-- In the universe of all sets the internal equation is `non(𝒩) = ℵ₁`. -/
theorem nullUniformityEqAleph1In_univ_iff :
    NullUniformityEqAleph1In (Set.univ : Set ZFSet.{0}) ↔
      CardinalCharacteristics.nullUniformityNumber = ℵ₁ := by
  rw [nullUniformityNumber_eq_aleph_one_iff]
  have hi {X : Set (Set ℕ)} :
      HasInjectionIn U (R.subsetCode X) (aleph1In U) ↔ #X ≤ ℵ₁ := by
    rw [hasInjectionIn_univ_iff, R.card_subsetCode, card_aleph1In_univ]
  have hh {X : Set (Set ℕ)} {F : Set (ℕ × Set ℕ)} :
      (∃ x ∈ R.subsetCode X, ¬IsHitBy ((nat.prod R).subsetCode F) x) ↔ ∃ x ∈ X, ¬Hit F x :=
    R.ex_subset_iff.trans (exists_congr fun _ ↦ and_congr_right fun _ ↦ not_congr isHitBy_iff)
  constructor
  · rintro ⟨X, -, hX, h1, h⟩
    obtain ⟨X, rfl⟩ := (R.pow.mem_iff X).mp (mem_powersetIn_univ.mpr hX)
    exact ⟨X, hi.mp h1, fun F hF ↦ hh.mp (h _ (mem_univ _) (isSparseFamilyIn_iff.mpr hF))⟩
  · rintro ⟨X, h1, h⟩
    refine ⟨R.subsetCode X, mem_univ _, mem_powersetIn_univ.mp (R.pow.mem X), hi.mpr h1,
      fun F _ hF ↦ ?_⟩
    obtain ⟨F, rfl⟩ := ((nat.prod R).pow.mem_iff F).mp (mem_powersetIn_univ.mpr hF.1)
    exact hh.mpr (h F (isSparseFamilyIn_iff.mp hF))

end Universe

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The equation `non(𝒩) = ℵ₁` holds in a model with a Sierpiński set. -/
theorem ExistsSierpinskiSetIn.nullUniformityEqAleph1In (hS : ExistsSierpinskiSetIn M) :
    NullUniformityEqAleph1In M := by
  have hω := omega_mem (M := M)
  have hP := powersetIn_mem hω
  have h1 := aleph1In_mem (M := M)
  have hz : zfNat.{u} 1 ∈ M := trans hω (zfNat_mem_omega 1)
  obtain ⟨S, hS, hSU, hSS, hnull⟩ := hS
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hS hSU
  let X := ran f
  have hX : X ∈ M := ran_mem hf
  have hXS : X ⊆ S := fun y hy ↦ by
    obtain ⟨α, h⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfi.1.1 h)).2
  have hfX : ZFSet.IsFunc (aleph1In M) X f := ⟨fun p hp ↦ by
    obtain ⟨α, hα, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hp⟩⟩, hfi.1.2⟩
  have hX1 : HasInjectionIn M X (aleph1In M) := hasInjectionIn_of_hasSurjectionIn hX h1
    ⟨f, hf, hfX, fun y hy ↦ let ⟨α, h⟩ := mem_ran.mp hy
      ⟨α, (ZFSet.pair_mem_prod.mp (hfi.1.1 h)).1, h⟩⟩
  have hXU : ¬IsCountableIn M X := fun h ↦ not_hasInjectionIn_cardSuccIn (M := M) hω
    (hasInjectionIn_trans h1 hX hω ⟨f, hf, hfX, fun α hα β hβ y hy ↦
      hfi.2 α hα β hβ y (hXS hy)⟩ h)
  let Y := ZFSet.sep (fun B ↦ ∃ x ∈ X, ∀ n ∈ ZFSet.omega, n ∈ B ↔ ZFSet.pair n (zfNat.{u} 1) ∈ x)
    (powersetIn M ZFSet.omega)
  have hY : Y ∈ M := sep_mem_of_definable (by zfdef) hP
  refine ⟨Y, hY, ZFSet.sep_subset, ?_, fun F hF hs ↦ ?_⟩
  · obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := M)
      (P := fun B x ↦ ∀ n ∈ ZFSet.omega, n ∈ B ↔ ZFSet.pair n (zfNat.{u} 1) ∈ x) hY hX
      (by zfdef) (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
    refine hasInjectionIn_trans hY hX h1 ⟨g, hg, hgf, fun A hA B hB x _ hAx hBx ↦ ?_⟩ hX1
    have hAe := hgs A hA
    have hBe := hgs B hB
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hAx] at hAe
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hBx] at hBe
    have hAs := ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hA).1).2
    have hBs := ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hB).1).2
    exact ZFSet.ext fun n ↦ ⟨fun h ↦ (hBe n (hAs h)).mpr ((hAe n (hAs h)).mp h),
      fun h ↦ (hAe n (hBs h)).mpr ((hBe n (hBs h)).mp h)⟩
  · obtain ⟨c, hc, hcn, hcr⟩ := exists_nullCode_of_sparse hF hs.sparse
    by_contra! hcon
    have hn := hnull c hc hcn
    refine hXU (hasInjectionIn_trans hX ?_ hω (hasInjectionIn_of_subset hX ?_) hn)
    · obtain ⟨g, hg, hgi⟩ := hn
      exact dom_eq_of_isFunc hgi.1 ▸ dom_mem hg
    · intro x hx
      obtain ⟨hxM, hxf⟩ := mem_cantorRealsIn.mp (hSS (hXS hx))
      refine ZFSet.mem_sep.mpr ⟨hXS hx, hcr x hxf (hcon _ (ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn hω).mpr ⟨?_, fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩, x, hx, fun n hn ↦
          ZFSet.mem_sep.trans (and_iff_right hn)⟩))⟩
      unfold onesOf
      exact sep_mem_of_definable (by zfdef) hω

assert_standard_axioms NullUniformityEqAleph1In.exists_sentence
assert_standard_axioms nullUniformityEqAleph1In_univ_iff
assert_standard_axioms ExistsSierpinskiSetIn.nullUniformityEqAleph1In

end TopologyByExample.Forcing
