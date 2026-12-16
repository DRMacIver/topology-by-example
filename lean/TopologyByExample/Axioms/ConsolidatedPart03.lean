/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Forcing.Examples.RandomAndLargeMA
public import TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle04

/-!
# `TopologyByExample.Axioms.ConsolidatedPart03`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Axioms.Independence.CardinalCharacteristics
section _Consolidated_001

/-!
# Cardinal characteristics of the continuum: faithfulness and independence

The forcing library expresses six central cardinal-characteristic equations of van Douwen's diagram
by closed first-order sentences of set theory and constructs countable transitive models of ZFC in
which each sentence holds and in which each fails:

* `𝔟 = ℵ₁` (`boundingNumberEqAleph1Sentence`, `BoundingNumberEqAleph1In`);
* `𝔡 = ℵ₁` (`dominatingNumberEqAleph1Sentence`, `DominatingNumberEqAleph1In`);
* `𝔰 = ℵ₁` (`splittingNumberEqAleph1Sentence`, `SplittingNumberEqAleph1In`);
* `𝔱 = ℵ₁` (`towerNumberEqAleph1Sentence`, `TowerNumberEqAleph1In`);
* `𝔱 = 𝔠` (`towerNumberEqContinuumSentence`, `TowerNumberEqContinuumIn`);
* `𝔭 = 𝔠` (`pseudoIntersectionNumberEqContinuumSentence`, `PseudoIntersectionNumberEqContinuumIn`).

This file proves that each internal predicate evaluated in the ambient universe
`Set.univ : Set ZFSet.{0}` agrees with the corresponding Lean proposition on
`CardinalCharacteristics.boundingNumber`, `CardinalCharacteristics.dominatingNumber`,
`CardinalCharacteristics.splittingNumber`, `TopologyByExample.towerNumber`, and
`CardinalCharacteristics.pseudoIntersectionNumber`, packaging six `IndependentOfZFC` bundles and
flagship joint consistency certificates for the Cohen (`L[Add(ω, ω₂)]`), Random
(`L[Random(ω₂)]`), Solovay–Tennenbaum (`MA(ℵ₁)`), and Souslin-preserving `MA(σ-centred)` models.

What these bundles certify is the consistency or independence of the set-theoretic sentences; they
do not certify the independence of any statement merely proved in Lean from those propositions
(see `TopologyByExample.Forcing.Bridge.Basic`).

## Main results

* `boundingNumberEqAleph1IndependentOfZFC`
* `dominatingNumberEqAleph1IndependentOfZFC`
* `splittingNumberEqAleph1IndependentOfZFC`
* `towerNumberEqAleph1IndependentOfZFC`
* `towerNumberEqContinuumIndependentOfZFC`
* `pseudoIntersectionNumberEqContinuumIndependentOfZFC`
* `cohenAleph2VanDouwenConsistentWithZFC` (`𝔠 = ℵ₂ ∧ 𝔟 = ℵ₁ ∧ 𝔰 = ℵ₁ ∧ 𝔡 ≠ ℵ₁`)
* `randomAleph2VanDouwenConsistentWithZFC` (`𝔠 = ℵ₂ ∧ 𝔡 = ℵ₁ ∧ 𝔟 = ℵ₁ ∧ 𝔰 = ℵ₁ ∧ 𝔱 = ℵ₁`)
* `souslinPseudoIntersectionConsistentWithZFC` (`ST ∧ 𝔠 = ℵ₂ ∧ 𝔭 = 𝔠 ∧ 𝔱 = 𝔠 ∧ 𝔟 ≠ ℵ₁`)

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal TopologyByExample

namespace TopologyByExample.Forcing

open CardinalCharacteristics SetTheory

/-! ### Coding subsets of `ℕ` and functions `ℕ → ℕ` in `ZFSet.{0}` -/

/-- Code a subset `A : Set ℕ` as the `ZFSet` subset `{zfNat n | n ∈ A} ⊆ ω`. -/
def codeSetNat (A : Set ℕ) : ZFSet.{0} :=
  ZFSet.sep (fun x => ∃ n ∈ A, zfNat.{0} n = x) ZFSet.omega

/-- Decode a `ZFSet` (typically a subset of `ω`) to a `Set ℕ`. -/
def decodeSetNat (a : ZFSet.{0}) : Set ℕ :=
  {n : ℕ | zfNat.{0} n ∈ a}

theorem codeSetNat_subset_omega (A : Set ℕ) : codeSetNat A ⊆ ZFSet.omega :=
  ZFSet.sep_subset

theorem codeSetNat_mem_powerset_omega (A : Set ℕ) :
    codeSetNat A ∈ TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega :=
  mem_powersetIn_univ.mpr (codeSetNat_subset_omega A)

@[simp]
theorem zfNat_mem_codeSetNat_iff {A : Set ℕ} {n : ℕ} :
    zfNat.{0} n ∈ codeSetNat A ↔ n ∈ A := by
  rw [codeSetNat, ZFSet.mem_sep]
  exact ⟨fun ⟨_, m, hm, hmn⟩ => zfNat_injective hmn ▸ hm,
    fun hn => ⟨zfNat_mem_omega n, n, hn, rfl⟩⟩

@[simp]
theorem decodeSetNat_codeSetNat (A : Set ℕ) : decodeSetNat (codeSetNat A) = A := by
  ext n
  exact zfNat_mem_codeSetNat_iff

theorem codeSetNat_decodeSetNat {a : ZFSet.{0}} (ha : a ⊆ ZFSet.omega) :
    codeSetNat (decodeSetNat a) = a := by
  ext x
  constructor
  · intro hx
    rw [codeSetNat, ZFSet.mem_sep] at hx
    obtain ⟨_, n, hn, rfl⟩ := hx
    exact hn
  · intro hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ha hx)
    exact zfNat_mem_codeSetNat_iff.mpr hx

theorem codeSetNat_injective : Function.Injective codeSetNat := fun A B h => by
  have := congrArg decodeSetNat h
  simpa only [decodeSetNat_codeSetNat] using this

theorem codeSetNat_inter (A B : Set ℕ) :
    codeSetNat (A ∩ B) = codeSetNat A ∩ codeSetNat B := by
  ext x
  rw [ZFSet.mem_inter]
  constructor
  · intro hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hx)
    obtain ⟨hA, hB⟩ := zfNat_mem_codeSetNat_iff.mp hx
    exact ⟨zfNat_mem_codeSetNat_iff.mpr hA, zfNat_mem_codeSetNat_iff.mpr hB⟩
  · rintro ⟨hA, hB⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hA)
    exact zfNat_mem_codeSetNat_iff.mpr
      ⟨zfNat_mem_codeSetNat_iff.mp hA, zfNat_mem_codeSetNat_iff.mp hB⟩

theorem codeSetNat_sdiff (A B : Set ℕ) :
    codeSetNat (A \ B) = codeSetNat A \ codeSetNat B := by
  ext x
  rw [ZFSet.mem_sdiff]
  constructor
  · intro hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hx)
    obtain ⟨hA, hB⟩ := zfNat_mem_codeSetNat_iff.mp hx
    exact ⟨zfNat_mem_codeSetNat_iff.mpr hA, fun h => hB (zfNat_mem_codeSetNat_iff.mp h)⟩
  · rintro ⟨hA, hB⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hA)
    exact zfNat_mem_codeSetNat_iff.mpr
      ⟨zfNat_mem_codeSetNat_iff.mp hA, fun h => hB (zfNat_mem_codeSetNat_iff.mpr h)⟩

theorem isInfiniteSubOmega_codeSetNat_iff {A : Set ℕ} :
    IsInfiniteSubOmega (codeSetNat A) ↔ A.Infinite := by
  rw [IsInfiniteSubOmega, Set.infinite_iff_exists_gt]
  refine ⟨fun ⟨_, h⟩ b => ?_, fun h => ⟨codeSetNat_subset_omega A, fun N hN => ?_⟩⟩
  · obtain ⟨x, hx, hbx⟩ := h (zfNat.{0} b) (zfNat_mem_omega b)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega A hx)
    exact ⟨n, zfNat_mem_codeSetNat_iff.mp hx, zfNat_mem_iff.mp hbx⟩
  · obtain ⟨b, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨n, hnA, hbn⟩ := h b
    exact ⟨zfNat.{0} n, zfNat_mem_codeSetNat_iff.mpr hnA, zfNat_mem_iff.mpr hbn⟩

theorem almostSubset_codeSetNat_iff {A B : Set ℕ} :
    Forcing.AlmostSubset (codeSetNat A) (codeSetNat B) ↔ (A ⊆* B) := by
  rw [Forcing.AlmostSubset, TopologyByExample.almostSubset_iff, Set.finite_iff_bddAbove]
  constructor
  · rintro ⟨N, hN, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    refine ⟨k, fun n hn => ?_⟩
    by_contra hlt
    have hkn : k < n := not_le.mp hlt
    exact hn.2 (zfNat_mem_codeSetNat_iff.mp
      (h (zfNat.{0} n) (zfNat_mem_codeSetNat_iff.mpr hn.1) (zfNat_mem_iff.mpr hkn)))
  · rintro ⟨k, hk⟩
    refine ⟨zfNat.{0} k, zfNat_mem_omega k, fun x hx hkx => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega A hx)
    have hkn : k < n := zfNat_mem_iff.mp hkx
    have hnA : n ∈ A := zfNat_mem_codeSetNat_iff.mp hx
    by_contra hnB
    have hle : n ≤ k := hk ⟨hnA, fun h => hnB (zfNat_mem_codeSetNat_iff.mpr h)⟩
    omega

/-- Code a family of subsets of `ℕ` as a `ZFSet` subset of `𝒫(ω)`. -/
def codeSetNatFamily (ℱ : Set (Set ℕ)) : ZFSet.{0} :=
  ZFSet.sep (fun a => ∃ A ∈ ℱ, codeSetNat A = a) (ZFSet.powerset ZFSet.omega)

theorem codeSetNatFamily_subset_powerset (ℱ : Set (Set ℕ)) :
    codeSetNatFamily ℱ ⊆ TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega := by
  rw [powersetIn_univ]
  exact ZFSet.sep_subset

@[simp]
theorem codeSetNat_mem_codeSetNatFamily_iff {ℱ : Set (Set ℕ)} {A : Set ℕ} :
    codeSetNat A ∈ codeSetNatFamily ℱ ↔ A ∈ ℱ := by
  rw [codeSetNatFamily, ZFSet.mem_sep, ZFSet.mem_powerset]
  exact ⟨fun ⟨_, B, hB, hBA⟩ => codeSetNat_injective hBA ▸ hB,
    fun hA => ⟨codeSetNat_subset_omega A, A, hA, rfl⟩⟩

theorem card_codeSetNatFamily (ℱ : Set (Set ℕ)) :
    ZFSet.card (codeSetNatFamily ℱ) = #ℱ := by
  have hcoe : ((codeSetNatFamily ℱ : ZFSet.{0}) : Set ZFSet.{0}) = codeSetNat '' ℱ := by
    ext a
    rw [SetLike.mem_coe, codeSetNatFamily, ZFSet.mem_sep, ZFSet.mem_powerset, Set.mem_image]
    constructor
    · rintro ⟨_, A, hA, rfl⟩
      exact ⟨A, hA, rfl⟩
    · rintro ⟨A, hA, rfl⟩
      exact ⟨codeSetNat_subset_omega A, A, hA, rfl⟩
  have h1 := Cardinal.mk_image_eq_lift codeSetNat ℱ codeSetNat_injective
  rw [← hcoe] at h1
  have h2 : #((codeSetNatFamily ℱ : ZFSet.{0}) : Set ZFSet.{0}) =
      Cardinal.lift.{1, 0} (ZFSet.card (codeSetNatFamily ℱ)) := ZFSet.cardinalMk_coe_sort
  rw [h2, Cardinal.lift_lift] at h1
  exact Cardinal.lift_inj.mp h1

/-- Code a function `f : ℕ → ℕ` as its `ZFSet` graph `{(zfNat n, zfNat (f n)) | n : ℕ}`. -/
def codeNatFun (f : ℕ → ℕ) : ZFSet.{0} :=
  ZFSet.range fun n : ℕ => ZFSet.pair (zfNat.{0} n) (zfNat.{0} (f n))

/-- Decode a `ZFSet` function `g : ω → ω` back to `ℕ → ℕ`. -/
def decodeNatFun (g : ZFSet.{0}) : ℕ → ℕ := by
  classical
  exact fun n =>
    if h : apply g (zfNat.{0} n) ∈ ZFSet.omega then (mem_omega_iff.mp h).choose else 0

theorem pair_mem_codeNatFun_iff {f : ℕ → ℕ} {x y : ZFSet.{0}} :
    ZFSet.pair x y ∈ codeNatFun f ↔ ∃ n : ℕ, x = zfNat.{0} n ∧ y = zfNat.{0} (f n) := by
  rw [codeNatFun, ZFSet.mem_range]
  constructor
  · rintro ⟨n, hn⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hn.symm
    exact ⟨n, rfl, rfl⟩
  · rintro ⟨n, rfl, rfl⟩
    exact ⟨n, rfl⟩

theorem isFunc_codeNatFun (f : ℕ → ℕ) : ZFSet.IsFunc ZFSet.omega ZFSet.omega (codeNatFun f) := by
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega (f n)⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    refine ⟨zfNat.{0} (f n), pair_mem_codeNatFun_iff.mpr ⟨n, rfl, rfl⟩, fun y hy => ?_⟩
    obtain ⟨m, hmn, rfl⟩ := pair_mem_codeNatFun_iff.mp hy
    rw [zfNat_injective hmn]

theorem codeNatFun_mem_omegaFunsIn (f : ℕ → ℕ) :
    codeNatFun f ∈ omegaFunsIn (Set.univ : Set ZFSet.{0}) :=
  mem_omegaFunsIn.mpr ⟨Set.mem_univ _, isFunc_codeNatFun f⟩

@[simp]
theorem apply_codeNatFun (f : ℕ → ℕ) (n : ℕ) :
    apply (codeNatFun f) (zfNat.{0} n) = zfNat.{0} (f n) :=
  apply_eq_of_mem (isFunction_of_isFunc (isFunc_codeNatFun f))
    (pair_mem_codeNatFun_iff.mpr ⟨n, rfl, rfl⟩)

@[simp]
theorem decodeNatFun_codeNatFun (f : ℕ → ℕ) : decodeNatFun (codeNatFun f) = f := by
  classical
  ext n
  unfold decodeNatFun
  have hmem : zfNat.{0} (f n) ∈ ZFSet.omega := zfNat_mem_omega (f n)
  simp only [apply_codeNatFun, hmem, ↓reduceDIte]
  exact zfNat_injective (mem_omega_iff.mp hmem).choose_spec.symm

theorem codeNatFun_decodeNatFun {g : ZFSet.{0}}
    (hg : g ∈ omegaFunsIn (Set.univ : Set ZFSet.{0})) :
    codeNatFun (decodeNatFun g) = g := by
  classical
  obtain ⟨_, hgFunc⟩ := mem_omegaFunsIn.mp hg
  have hFun := isFunction_of_isFunc hgFunc
  ext p
  constructor
  · intro hp
    obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hp
    have hmem := pair_apply_mem hFun ((dom_eq_of_isFunc hgFunc).symm ▸ zfNat_mem_omega n)
    have hval : apply g (zfNat.{0} n) ∈ ZFSet.omega :=
      (ZFSet.pair_mem_prod.mp (hgFunc.1 hmem)).2
    have heq : zfNat.{0} (decodeNatFun g n) = apply g (zfNat.{0} n) := by
      unfold decodeNatFun
      simp only [hval, ↓reduceDIte]
      exact (mem_omega_iff.mp hval).choose_spec.symm
    rw [heq]
    exact hmem
  · intro hp
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    have hval : apply g (zfNat.{0} n) = y := apply_eq_of_mem hFun hp
    have heq : zfNat.{0} (decodeNatFun g n) = y := by
      unfold decodeNatFun
      simp only [hval, hy, ↓reduceDIte]
      exact (mem_omega_iff.mp hy).choose_spec.symm
    exact pair_mem_codeNatFun_iff.mpr ⟨n, rfl, heq.symm⟩

theorem codeNatFun_injective : Function.Injective codeNatFun := fun f g h => by
  have := congrArg decodeNatFun h
  simpa only [decodeNatFun_codeNatFun] using this

theorem eventuallyLe_codeNatFun_iff {f g : ℕ → ℕ} :
    EventuallyLe (codeNatFun f) (codeNatFun g) ↔ f ≤ᶠ[Filter.atTop] g := by
  rw [EventuallyLe, Filter.EventuallyLE, Filter.eventually_atTop]
  constructor
  · rintro ⟨N, hN, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    refine ⟨k, fun n hkn => ?_⟩
    have hsub := h (zfNat.{0} n) (zfNat_mem_omega n) (zfNat_subset_iff.mpr hkn)
    rw [apply_codeNatFun, apply_codeNatFun, zfNat_subset_iff] at hsub
    exact hsub
  · rintro ⟨k, hk⟩
    refine ⟨zfNat.{0} k, zfNat_mem_omega k, fun x hx hkx => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    rw [apply_codeNatFun, apply_codeNatFun, zfNat_subset_iff]
    exact hk n (zfNat_subset_iff.mp hkx)

/-- Code a family of functions `F : Set (ℕ → ℕ)` as a `ZFSet` subset of `omegaFunsIn Set.univ`. -/
def codeNatFunFamily (F : Set (ℕ → ℕ)) : ZFSet.{0} :=
  ZFSet.sep (fun g => ∃ f ∈ F, codeNatFun f = g) (omegaFunsIn (Set.univ : Set ZFSet.{0}))

theorem codeNatFunFamily_subset (F : Set (ℕ → ℕ)) :
    codeNatFunFamily F ⊆ omegaFunsIn (Set.univ : Set ZFSet.{0}) :=
  ZFSet.sep_subset

@[simp]
theorem codeNatFun_mem_codeNatFunFamily_iff {F : Set (ℕ → ℕ)} {f : ℕ → ℕ} :
    codeNatFun f ∈ codeNatFunFamily F ↔ f ∈ F := by
  rw [codeNatFunFamily, ZFSet.mem_sep]
  exact ⟨fun ⟨_, f', hf', heq⟩ => codeNatFun_injective heq ▸ hf',
    fun hf => ⟨codeNatFun_mem_omegaFunsIn f, f, hf, rfl⟩⟩

theorem card_codeNatFunFamily (F : Set (ℕ → ℕ)) :
    ZFSet.card (codeNatFunFamily F) = #F := by
  have hcoe : ((codeNatFunFamily F : ZFSet.{0}) : Set ZFSet.{0}) = codeNatFun '' F := by
    ext g
    rw [SetLike.mem_coe, codeNatFunFamily, ZFSet.mem_sep, Set.mem_image]
    constructor
    · rintro ⟨_, f, hf, rfl⟩
      exact ⟨f, hf, rfl⟩
    · rintro ⟨f, hf, rfl⟩
      exact ⟨codeNatFun_mem_omegaFunsIn f, f, hf, rfl⟩
  have h1 := Cardinal.mk_image_eq_lift codeNatFun F codeNatFun_injective
  rw [← hcoe] at h1
  have h2 : #((codeNatFunFamily F : ZFSet.{0}) : Set ZFSet.{0}) =
      Cardinal.lift.{1, 0} (ZFSet.card (codeNatFunFamily F)) := ZFSet.cardinalMk_coe_sort
  rw [h2, Cardinal.lift_lift] at h1
  exact Cardinal.lift_inj.mp h1

private theorem card_image_zfSet_le {α : Type} (φ : ZFSet.{0} → α) (A : ZFSet.{0}) :
    #(φ '' (A : Set ZFSet.{0})) ≤ ZFSet.card A := by
  have h1 : Cardinal.lift.{1, 0} #(φ '' (A : Set ZFSet.{0})) ≤ #(A : Set ZFSet.{0}) := by
    simpa only [Cardinal.lift_id'] using
      Cardinal.mk_image_le_lift (f := φ) (s := (A : Set ZFSet.{0}))
  have h2 : #(A : Set ZFSet.{0}) = Cardinal.lift.{1, 0} (ZFSet.card A) :=
    ZFSet.cardinalMk_coe_sort
  rw [h2] at h1
  exact Cardinal.lift_le.mp h1

/-! ### `𝔟 = ℵ₁`: faithfulness and independence -/

/-- The bounding number equation `𝔟 = ℵ₁` computed in `ZFSet.{0}` agrees with
`CardinalCharacteristics.boundingNumber = Cardinal.aleph 1`. -/
theorem boundingNumberEqAleph1In_univ_iff :
    BoundingNumberEqAleph1In (Set.univ : Set ZFSet.{0}) ↔
      boundingNumber = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨F, -, hFinj, hFsub, hFunb⟩
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hFinj
    let F' : Set (ℕ → ℕ) := decodeNatFun '' (F : Set ZFSet.{0})
    have hUnb : IsUnbounded F' := by
      rintro ⟨g, hg⟩
      obtain ⟨f, hfF, hnot⟩ := hFunb (codeNatFun g) (codeNatFun_mem_omegaFunsIn g)
      have hle : decodeNatFun f ≤ᶠ[Filter.atTop] g := hg _ ⟨f, hfF, rfl⟩
      have hcode : codeNatFun (decodeNatFun f) = f := codeNatFun_decodeNatFun (hFsub hfF)
      exact hnot (hcode ▸ eventuallyLe_codeNatFun_iff.mpr hle)
    have hCard : #F' ≤ Cardinal.aleph 1 := (card_image_zfSet_le decodeNatFun F).trans hFinj
    exact le_antisymm (hUnb.boundingNumber_le.trans hCard) aleph_one_le_boundingNumber
  · intro hb
    obtain ⟨F, hUnb, hCard⟩ := exists_unbounded_cardinal_eq
    refine ⟨codeNatFunFamily F, Set.mem_univ _, ?_, codeNatFunFamily_subset F, ?_⟩
    · rw [hasInjectionIn_univ_iff, card_aleph1In_univ, card_codeNatFunFamily, hCard, hb]
    · intro g hg
      have hnot : ¬ ∀ f ∈ F, f ≤ᶠ[Filter.atTop] decodeNatFun g := fun h =>
        hUnb ⟨decodeNatFun g, h⟩
      push Not at hnot
      obtain ⟨f, hfF, hfg⟩ := hnot
      refine ⟨codeNatFun f, codeNatFun_mem_codeNatFunFamily_iff.mpr hfF, ?_⟩
      rw [← codeNatFun_decodeNatFun hg, eventuallyLe_codeNatFun_iff]
      exact hfg

theorem satisfies_boundingNumberEqAleph1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) boundingNumberEqAleph1Sentence ↔
      boundingNumber = Cardinal.aleph 1 :=
  satisfies_boundingNumberEqAleph1Sentence_iff.trans boundingNumberEqAleph1In_univ_iff

/-- The sentence `boundingNumberEqAleph1Sentence`, which in `ZFSet.{0}` says
`boundingNumber = Cardinal.aleph 1`, is independent of ZFC. -/
def boundingNumberEqAleph1IndependentOfZFC :
    IndependentOfZFC (boundingNumber = Cardinal.aleph 1) where
  sentence := boundingNumberEqAleph1Sentence
  isSentence := isSentence_boundingNumberEqAleph1Sentence
  faithful := satisfies_boundingNumberEqAleph1Sentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_boundingNumberEqAleph1.{0}
    ⟨M, satisfies_boundingNumberEqAleph1Sentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_boundingNumberEqAleph1.{0}
    ⟨M, fun hs => h (satisfies_boundingNumberEqAleph1Sentence_iff.mp hs)⟩

/-! ### `𝔡 = ℵ₁`: faithfulness and independence -/

/-- The dominating number equation `𝔡 = ℵ₁` computed in `ZFSet.{0}` agrees with
`CardinalCharacteristics.dominatingNumber = Cardinal.aleph 1`. -/
theorem dominatingNumberEqAleph1In_univ_iff :
    DominatingNumberEqAleph1In (Set.univ : Set ZFSet.{0}) ↔
      dominatingNumber = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨𝒟, -, hDinj, hDsub, hDdom⟩
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hDinj
    let D' : Set (ℕ → ℕ) := decodeNatFun '' (𝒟 : Set ZFSet.{0})
    have hDom : IsDominating D' := by
      intro g
      obtain ⟨f, hfD, hgf⟩ := hDdom (codeNatFun g) (codeNatFun_mem_omegaFunsIn g)
      have hcode : codeNatFun (decodeNatFun f) = f := codeNatFun_decodeNatFun (hDsub hfD)
      exact ⟨decodeNatFun f, ⟨f, hfD, rfl⟩,
        eventuallyLe_codeNatFun_iff.mp (hcode.symm ▸ hgf)⟩
    have hCard : #D' ≤ Cardinal.aleph 1 := (card_image_zfSet_le decodeNatFun 𝒟).trans hDinj
    exact le_antisymm (hDom.dominatingNumber_le.trans hCard)
      (aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber)
  · intro hd
    obtain ⟨D, hDom, hCard⟩ := exists_dominating_cardinal_eq
    refine ⟨codeNatFunFamily D, Set.mem_univ _, ?_, codeNatFunFamily_subset D, ?_⟩
    · rw [hasInjectionIn_univ_iff, card_aleph1In_univ, card_codeNatFunFamily, hCard, hd]
    · intro g hg
      obtain ⟨f, hfD, hgf⟩ := hDom (decodeNatFun g)
      refine ⟨codeNatFun f, codeNatFun_mem_codeNatFunFamily_iff.mpr hfD, ?_⟩
      rw [← codeNatFun_decodeNatFun hg, eventuallyLe_codeNatFun_iff]
      exact hgf

theorem satisfies_dominatingNumberEqAleph1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) dominatingNumberEqAleph1Sentence ↔
      dominatingNumber = Cardinal.aleph 1 :=
  satisfies_dominatingNumberEqAleph1Sentence_iff.trans dominatingNumberEqAleph1In_univ_iff

/-- The sentence `dominatingNumberEqAleph1Sentence`, which in `ZFSet.{0}` says
`dominatingNumber = Cardinal.aleph 1`, is independent of ZFC. -/
def dominatingNumberEqAleph1IndependentOfZFC :
    IndependentOfZFC (dominatingNumber = Cardinal.aleph 1) where
  sentence := dominatingNumberEqAleph1Sentence
  isSentence := isSentence_dominatingNumberEqAleph1Sentence
  faithful := satisfies_dominatingNumberEqAleph1Sentence_univ_iff
  model := by
    obtain ⟨M, hCH, -⟩ := exists_ctm_model1_L_profile.{0}
    exact ⟨M, satisfies_dominatingNumberEqAleph1Sentence_iff.mpr
      (chIn_implies_dominatingNumberEqAleph1In hCH)⟩
  model_not := by
    obtain ⟨M, -, -, -, hNotD⟩ := exists_ctm_cohen_aleph2_separates_b_s_from_d.{0}
    exact ⟨M, fun hs => hNotD (satisfies_dominatingNumberEqAleph1Sentence_iff.mp hs)⟩

/-! ### `𝔰 = ℵ₁`: faithfulness and independence -/

/-- The splitting number equation `𝔰 = ℵ₁` computed in `ZFSet.{0}` agrees with
`CardinalCharacteristics.splittingNumber = Cardinal.aleph 1`. -/
theorem splittingNumberEqAleph1In_univ_iff :
    SplittingNumberEqAleph1In (Set.univ : Set ZFSet.{0}) ↔
      splittingNumber = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨𝒮, -, hSinf, hSinj, hSplit⟩
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hSinj
    let S' : Set (Set ℕ) := decodeSetNat '' (𝒮 : Set ZFSet.{0})
    have hSp : IsSplitting S' := by
      intro A hA
      obtain ⟨T, hTS, hInt, hDiff⟩ := hSplit (codeSetNat A)
        (codeSetNat_mem_powerset_omega A) (isInfiniteSubOmega_codeSetNat_iff.mpr hA)
      have hTsub : T ⊆ ZFSet.omega := (hSinf T hTS).1
      have hcode : codeSetNat (decodeSetNat T) = T := codeSetNat_decodeSetNat hTsub
      refine ⟨decodeSetNat T, ⟨T, hTS, rfl⟩, ?_, ?_⟩
      · rw [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_inter, hcode]
        exact hInt
      · rw [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_sdiff, hcode]
        exact hDiff
    have hCard : #S' ≤ Cardinal.aleph 1 := (card_image_zfSet_le decodeSetNat 𝒮).trans hSinj
    exact le_antisymm (hSp.splittingNumber_le.trans hCard) aleph_one_le_splittingNumber
  · intro hs
    obtain ⟨𝒮, hSp, hCard⟩ := exists_splitting_cardinal_eq
    let 𝒮' : Set (Set ℕ) := {S ∈ 𝒮 | S.Infinite}
    have hSp' : IsSplitting 𝒮' := hSp.infinite_members
    have hCard' : #𝒮' ≤ Cardinal.aleph 1 := by
      rw [← hs, ← hCard]
      exact Cardinal.mk_le_mk_of_subset (fun _ h => h.1)
    refine ⟨codeSetNatFamily 𝒮', Set.mem_univ _, ?_, ?_, ?_⟩
    · intro a ha
      have haP := codeSetNatFamily_subset_powerset 𝒮' ha
      rw [mem_powersetIn_univ] at haP
      have hmem : decodeSetNat a ∈ 𝒮' := by
        rw [← codeSetNat_mem_codeSetNatFamily_iff, codeSetNat_decodeSetNat haP]
        exact ha
      rw [← codeSetNat_decodeSetNat haP]
      exact isInfiniteSubOmega_codeSetNat_iff.mpr hmem.2
    · rw [hasInjectionIn_univ_iff, card_aleph1In_univ, card_codeSetNatFamily]
      exact hCard'
    · intro A hAP hAinf
      rw [mem_powersetIn_univ] at hAP
      have hAcode : codeSetNat (decodeSetNat A) = A := codeSetNat_decodeSetNat hAP
      have hAinf' : (decodeSetNat A).Infinite :=
        isInfiniteSubOmega_codeSetNat_iff.mp (hAcode.symm ▸ hAinf)
      obtain ⟨S, hS, hInt, hDiff⟩ := hSp' (decodeSetNat A) hAinf'
      refine ⟨codeSetNat S, codeSetNat_mem_codeSetNatFamily_iff.mpr hS, ?_, ?_⟩
      · rw [← hAcode, ← codeSetNat_inter]
        exact isInfiniteSubOmega_codeSetNat_iff.mpr hInt
      · rw [← hAcode, ← codeSetNat_sdiff]
        exact isInfiniteSubOmega_codeSetNat_iff.mpr hDiff

theorem satisfies_splittingNumberEqAleph1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) splittingNumberEqAleph1Sentence ↔
      splittingNumber = Cardinal.aleph 1 :=
  satisfies_splittingNumberEqAleph1Sentence_iff.trans splittingNumberEqAleph1In_univ_iff

/-- The sentence `splittingNumberEqAleph1Sentence`, which in `ZFSet.{0}` says
`splittingNumber = Cardinal.aleph 1`, is independent of ZFC. -/
def splittingNumberEqAleph1IndependentOfZFC :
    IndependentOfZFC (splittingNumber = Cardinal.aleph 1) where
  sentence := splittingNumberEqAleph1Sentence
  isSentence := isSentence_splittingNumberEqAleph1Sentence
  faithful := satisfies_splittingNumberEqAleph1Sentence_univ_iff
  model := by
    obtain ⟨M, hS1, -⟩ := exists_ctm_model1_batch2_axioms.{0}
    exact ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1⟩
  model_not := by
    obtain ⟨M, hNotS1, -⟩ := exists_ctm_model4_batch2_axioms.{0}
    exact ⟨M, fun hs => hNotS1 (satisfies_splittingNumberEqAleph1Sentence_iff.mp hs)⟩

/-! ### `𝔱 = ℵ₁` and `𝔱 = 𝔠`: faithfulness and independence -/

/-- A `ZFSet` tower of length `o.toZFSet` in `Set.univ` corresponds to a Lean `IsTower` on
`o.ToType`. -/
theorem exists_isTowerIn_univ_iff (o : Ordinal.{0}) :
    (∃ T ∈ (Set.univ : Set ZFSet.{0}), IsTowerIn (Set.univ : Set ZFSet.{0}) o.toZFSet T) ↔
      ∃ T : o.ToType → Set ℕ, IsTower T := by
  constructor
  · rintro ⟨T, -, -, hTFunc, hTinf, hTdec, hTmax⟩
    refine ⟨fun a => decodeSetNat (apply T (toZFSetOrderIso o a)), ?_⟩
    have hTsub : ∀ a : o.ToType, apply T (toZFSetOrderIso o a) ⊆ ZFSet.omega := fun a =>
      (hTinf _ (toZFSetOrderIso o a).property).1
    have hTcode : ∀ a : o.ToType,
        codeSetNat (decodeSetNat (apply T (toZFSetOrderIso o a))) =
          apply T (toZFSetOrderIso o a) := fun a => codeSetNat_decodeSetNat (hTsub a)
    refine ⟨fun a => isInfiniteSubOmega_codeSetNat_iff.mp
        (by rw [hTcode a]; exact hTinf _ (toZFSetOrderIso o a).property),
      fun a b hab => ?_, fun a b hab => ?_, fun S hS => ?_⟩
    · rcases eq_or_lt_of_le hab with rfl | hlt
      · exact TopologyByExample.AlmostSubset.rfl
      · rw [← almostSubset_codeSetNat_iff, hTcode, hTcode]
        exact (hTdec _ (toZFSetOrderIso o a).property _ (toZFSetOrderIso o b).property
          (toZFSetOrderIso_mem_iff.mpr hlt)).1
    · rw [← TopologyByExample.not_almostSubset_iff, ← almostSubset_codeSetNat_iff, hTcode, hTcode]
      exact (hTdec _ (toZFSetOrderIso o a).property _ (toZFSetOrderIso o b).property
        (toZFSetOrderIso_mem_iff.mpr hab)).2
    · obtain ⟨α, hα, hnot⟩ := hTmax (codeSetNat S) (codeSetNat_mem_powerset_omega S)
        (isInfiniteSubOmega_codeSetNat_iff.mpr hS)
      obtain ⟨a, ha⟩ := exists_toZFSetOrderIso_eq hα
      refine ⟨a, ?_⟩
      rw [← almostSubset_codeSetNat_iff, hTcode, ha]
      exact hnot
  · rintro ⟨T, hT⟩
    let Tzf : ZFSet.{0} := funGraph o.toZFSet fun x => codeSetNat (T ((toZFSetOrderIso o).symm x))
    have hTzfFunc : ZFSet.IsFunc o.toZFSet
        (TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega) Tzf :=
      isFunc_funGraph fun x => codeSetNat_mem_powerset_omega _
    refine ⟨Tzf, Set.mem_univ _, ZFSet.isOrdinal_toZFSet o, hTzfFunc, ?_, ?_, ?_⟩
    · intro α hα
      rw [apply_funGraph _ hα]
      exact isInfiniteSubOmega_codeSetNat_iff.mpr (hT.infinite _)
    · intro α hα β hβ hαβ
      rw [apply_funGraph _ hα, apply_funGraph _ hβ, almostSubset_codeSetNat_iff,
        almostSubset_codeSetNat_iff]
      have hlt : (toZFSetOrderIso o).symm ⟨α, hα⟩ < (toZFSetOrderIso o).symm ⟨β, hβ⟩ := by
        rw [← toZFSetOrderIso_mem_iff]
        simpa only [OrderIso.apply_symm_apply] using hαβ
      exact ⟨hT.almostSubset_of_le hlt.le,
        TopologyByExample.not_almostSubset_iff.mpr (hT.infinite_sdiff_of_lt hlt)⟩
    · intro S hSP hSinf
      rw [mem_powersetIn_univ] at hSP
      have hScode : codeSetNat (decodeSetNat S) = S := codeSetNat_decodeSetNat hSP
      obtain ⟨a, ha⟩ := hT.exists_not_almostSubset (decodeSetNat S)
        (isInfiniteSubOmega_codeSetNat_iff.mp (hScode.symm ▸ hSinf))
      refine ⟨(toZFSetOrderIso o a : ZFSet.{0}), (toZFSetOrderIso o a).property, ?_⟩
      rw [apply_funGraph _ (toZFSetOrderIso o a).property, OrderIso.symm_apply_apply,
        ← hScode, almostSubset_codeSetNat_iff]
      exact ha

/-- The tower number equation `𝔱 = ℵ₁` computed in `ZFSet.{0}` agrees with
`TopologyByExample.towerNumber = Cardinal.aleph 1`. -/
theorem towerNumberEqAleph1In_univ_iff :
    TowerNumberEqAleph1In (Set.univ : Set ZFSet.{0}) ↔
      towerNumber = Cardinal.aleph 1 := by
  rw [TowerNumberEqAleph1In, aleph1In_univ, exists_isTowerIn_univ_iff]
  constructor
  · rintro ⟨T, hT⟩
    have hle : towerNumber ≤ Cardinal.aleph 1 := by
      simpa [Ordinal.card_omega] using towerNumber_le_mk hT
    exact le_antisymm hle aleph_one_le_towerNumber
  · intro ht
    have hlen : towerLength = Ordinal.omega.{0} 1 :=
      towerNumber_eq_aleph_one_iff_towerLength_eq.mp ht
    rw [← hlen]
    exact ⟨tower, isTower_tower⟩

theorem satisfies_towerNumberEqAleph1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) towerNumberEqAleph1Sentence ↔
      towerNumber = Cardinal.aleph 1 :=
  satisfies_towerNumberEqAleph1Sentence_iff.trans towerNumberEqAleph1In_univ_iff

/-- The sentence `towerNumberEqAleph1Sentence`, which in `ZFSet.{0}` says
`towerNumber = Cardinal.aleph 1`, is independent of ZFC. -/
def towerNumberEqAleph1IndependentOfZFC :
    IndependentOfZFC (towerNumber = Cardinal.aleph 1) where
  sentence := towerNumberEqAleph1Sentence
  isSentence := isSentence_towerNumberEqAleph1Sentence
  faithful := satisfies_towerNumberEqAleph1Sentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_towerNumberEqAleph1.{0}
    ⟨M, satisfies_towerNumberEqAleph1Sentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_towerNumberEqAleph1.{0}
    ⟨M, fun hs => h (satisfies_towerNumberEqAleph1Sentence_iff.mp hs)⟩

/-- The tower number equation `𝔱 = 𝔠` computed in `ZFSet.{0}` agrees with
`TopologyByExample.towerNumber = Cardinal.continuum`. -/
theorem towerNumberEqContinuumIn_univ_iff :
    TowerNumberEqContinuumIn (Set.univ : Set ZFSet.{0}) ↔
      towerNumber = Cardinal.continuum := by
  constructor
  · intro h
    have hle : Cardinal.continuum.{0} ≤ towerNumber := by
      have h1 := h towerLength.toZFSet (Set.mem_univ _) (ZFSet.isOrdinal_toZFSet _)
        ((exists_isTowerIn_univ_iff towerLength).mpr ⟨tower, isTower_tower⟩)
      rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
        Ordinal.card_toZFSet] at h1
      exact h1
    exact le_antisymm towerNumber_le_continuum hle
  · intro ht κ _ hκOrd hTow
    rw [← hκOrd.toZFSet_rank_eq] at hTow ⊢
    obtain ⟨T, hT⟩ := (exists_isTowerIn_univ_iff κ.rank).mp hTow
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, Ordinal.card_toZFSet, ← ht]
    simpa only [Cardinal.mk_toType] using towerNumber_le_mk hT

theorem satisfies_towerNumberEqContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) towerNumberEqContinuumSentence ↔
      towerNumber = Cardinal.continuum :=
  satisfies_towerNumberEqContinuumSentence_iff.trans towerNumberEqContinuumIn_univ_iff

/-- The sentence `towerNumberEqContinuumSentence`, which in `ZFSet.{0}` says
`towerNumber = Cardinal.continuum`, is independent of ZFC. -/
def towerNumberEqContinuumIndependentOfZFC :
    IndependentOfZFC (towerNumber = Cardinal.continuum) where
  sentence := towerNumberEqContinuumSentence
  isSentence := isSentence_towerNumberEqContinuumSentence
  faithful := satisfies_towerNumberEqContinuumSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_towerNumberEqContinuum.{0}
    ⟨M, satisfies_towerNumberEqContinuumSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_towerNumberEqContinuum.{0}
    ⟨M, fun hs => h (satisfies_towerNumberEqContinuumSentence_iff.mp hs)⟩

/-! ### `𝔭 = 𝔠`: faithfulness and independence -/

private theorem card_zfNat (n : ℕ) : ZFSet.card (zfNat.{0} n) = n := by
  rw [zfNat_eq_toZFSet, Ordinal.card_toZFSet, Ordinal.card_nat]

/-- In the universe `Set.univ`, `IsFiniteIn Set.univ a` agrees with `Set.Finite`. -/
theorem isFiniteIn_univ_iff {a : ZFSet.{0}} :
    IsFiniteIn (Set.univ : Set ZFSet.{0}) a ↔ (a : Set ZFSet.{0}).Finite := by
  classical
  constructor
  · rintro ⟨n, f, -, hbij⟩
    have hsurj : Function.Surjective
        (fun x : zfNat.{0} n =>
          (⟨apply f x.val,
            apply_mem_codomain hbij.1.1 x.property⟩ : a)) := by
      intro y
      obtain ⟨x, hx, hxy⟩ := hbij.2.2 y.val y.property
      exact ⟨⟨x, hx⟩, Subtype.ext (apply_eq_of_mem (isFunction_of_isFunc hbij.1.1) hxy)⟩
    have hle : #a ≤ #(zfNat.{0} n) := Cardinal.mk_le_of_surjective hsurj
    have h1 : #(a : Set ZFSet.{0}) = Cardinal.lift.{1, 0} (ZFSet.card a) :=
      ZFSet.cardinalMk_coe_sort
    have h2 : #(zfNat.{0} n : Set ZFSet.{0}) = Cardinal.lift.{1, 0} (n : Cardinal.{0}) := by
      rw [← card_zfNat n]
      exact ZFSet.cardinalMk_coe_sort
    rw [← Cardinal.lt_aleph0_iff_set_finite, h1, ← Cardinal.lift_aleph0.{1, 0}, Cardinal.lift_lt]
    have hcard : ZFSet.card a ≤ n := by
      rw [← Cardinal.lift_le.{1, 0}, ← h1, ← h2]
      exact hle
    exact hcard.trans_lt (Cardinal.natCast_lt_aleph0)
  · intro hfin
    have h1 : #(a : Set ZFSet.{0}) = Cardinal.lift.{1, 0} (ZFSet.card a) :=
      ZFSet.cardinalMk_coe_sort
    have hlt : ZFSet.card a < ℵ₀ := by
      have h := Cardinal.lt_aleph0_iff_set_finite.mpr hfin
      rwa [h1, ← Cardinal.lift_aleph0.{1, 0}, Cardinal.lift_lt] at h
    obtain ⟨n, hcard⟩ := Cardinal.lt_aleph0.mp hlt
    have hmk : #(zfNat.{0} n) = #a := by
      have h2 : #(zfNat.{0} n) = Cardinal.lift.{1, 0} (ZFSet.card (zfNat.{0} n)) :=
        ZFSet.cardinalMk_coe_sort
      have h3 : #a = Cardinal.lift.{1, 0} (ZFSet.card a) := ZFSet.cardinalMk_coe_sort
      rw [h2, h3, card_zfNat, hcard]
    obtain ⟨e⟩ := Cardinal.eq.mp hmk
    have hFunc : ZFSet.IsFunc (zfNat.{0} n) a
        (ZFSet.range fun x : zfNat.{0} n => ZFSet.pair x.val (e x).val) := by
      refine ⟨?_, ?_⟩
      · intro p hp
        obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨x.property, (e x).property⟩
      · intro x hx
        refine ⟨(e ⟨x, hx⟩).val, ZFSet.mem_range.mpr ⟨⟨x, hx⟩, rfl⟩, fun y hy => ?_⟩
        obtain ⟨z, hz⟩ := ZFSet.mem_range.mp hy
        obtain ⟨h1', h2'⟩ := ZFSet.pair_inj.mp hz
        subst h1'; exact h2'.symm
    refine ⟨n, ZFSet.range fun x : zfNat.{0} n => ZFSet.pair x.val (e x).val,
      Set.mem_univ _, ⟨hFunc, ?_⟩, ⟨hFunc, ?_⟩⟩
    · intro x₁ _ x₂ _ y _ h₁ h₂
      obtain ⟨z₁, hz₁⟩ := ZFSet.mem_range.mp h₁
      obtain ⟨z₂, hz₂⟩ := ZFSet.mem_range.mp h₂
      obtain ⟨e₁, f₁⟩ := ZFSet.pair_inj.mp hz₁
      obtain ⟨e₂, f₂⟩ := ZFSet.pair_inj.mp hz₂
      have : z₁ = z₂ := e.injective (Subtype.ext (f₁.trans f₂.symm))
      rw [← e₁, ← e₂, this]
    · intro y hy
      refine ⟨(e.symm ⟨y, hy⟩).val, (e.symm ⟨y, hy⟩).property,
        ZFSet.mem_range.mpr ⟨e.symm ⟨y, hy⟩, by simp only [Equiv.apply_symm_apply]⟩⟩

/-- The pseudo-intersection number equation `𝔭 = 𝔠` computed in `ZFSet.{0}` agrees with
`CardinalCharacteristics.pseudoIntersectionNumber = Cardinal.continuum`. -/
theorem pseudoIntersectionNumberEqContinuumIn_univ_iff :
    PseudoIntersectionNumberEqContinuumIn (Set.univ : Set ZFSet.{0}) ↔
      pseudoIntersectionNumber = Cardinal.continuum := by
  constructor
  · intro hp
    have hle : Cardinal.continuum.{0} ≤ pseudoIntersectionNumber := by
      by_contra hlt
      rw [not_le] at hlt
      obtain ⟨F, hSFIP, hNoPI, hCard⟩ := pseudoIntersectionNumber_exists_witness
      have hFne : F.Nonempty := by
        by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        subst hempty
        exact hNoPI ⟨Set.univ, Set.infinite_univ, fun _ h => h.elim⟩
      let κ := pseudoIntersectionNumber.ord.toZFSet
      have hNotInj : ¬ HasInjectionIn (Set.univ : Set ZFSet.{0})
          (TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega) κ := by
        rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, Ordinal.card_toZFSet,
          Cardinal.card_ord, not_le]
        exact hlt
      have hFinj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (codeSetNatFamily F) κ := by
        rw [hasInjectionIn_univ_iff, card_codeSetNatFamily, Ordinal.card_toZFSet, Cardinal.card_ord,
          hCard]
      have hSFIPzf : HasSFIPIn (Set.univ : Set ZFSet.{0}) (codeSetNatFamily F) := by
        refine ⟨codeSetNatFamily_subset_powerset F, ?_, ?_⟩
        · obtain ⟨A, hA⟩ := hFne
          intro hempty
          have := codeSetNat_mem_codeSetNatFamily_iff.mpr hA
          rw [hempty] at this
          exact ZFSet.notMem_empty _ this
        · intro G _ hGsub _ hGfin N hN
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
          have hGset : (decodeSetNat '' (G : Set ZFSet.{0})).Finite :=
            (isFiniteIn_univ_iff.mp hGfin).image decodeSetNat
          let G' : Finset (Set ℕ) := hGset.toFinset
          have hG'sub : (G' : Set (Set ℕ)) ⊆ F := by
            intro A hA
            rw [Finset.mem_coe, Set.Finite.mem_toFinset] at hA
            obtain ⟨a, haG, rfl⟩ := hA
            have haF := hGsub haG
            have haP := codeSetNatFamily_subset_powerset F haF
            rw [mem_powersetIn_univ] at haP
            rw [← codeSetNat_mem_codeSetNatFamily_iff, codeSetNat_decodeSetNat haP]
            exact haF
          obtain ⟨n, hnInt, hkn⟩ := (hSFIP G' hG'sub).exists_gt k
          refine ⟨zfNat.{0} n, zfNat_mem_omega n, zfNat_mem_iff.mpr hkn, fun a haG => ?_⟩
          have haP := codeSetNatFamily_subset_powerset F (hGsub haG)
          rw [mem_powersetIn_univ] at haP
          have hmemG' : decodeSetNat a ∈ G' :=
            hGset.mem_toFinset.mpr ⟨a, haG, rfl⟩
          exact (Set.mem_iInter₂.mp hnInt (decodeSetNat a) hmemG' : zfNat.{0} n ∈ a)
      obtain ⟨P, hPP, hPinf, hPsub⟩ := hp κ (Set.mem_univ _) (ZFSet.isOrdinal_toZFSet _)
        hNotInj (codeSetNatFamily F) (Set.mem_univ _) hFinj hSFIPzf
      rw [mem_powersetIn_univ] at hPP
      have hPcode : codeSetNat (decodeSetNat P) = P := codeSetNat_decodeSetNat hPP
      refine hNoPI ⟨decodeSetNat P, isInfiniteSubOmega_codeSetNat_iff.mp (hPcode.symm ▸ hPinf),
        fun A hA => ?_⟩
      rw [← almostSubset_codeSetNat_iff, hPcode]
      exact hPsub (codeSetNat A) (codeSetNat_mem_codeSetNatFamily_iff.mpr hA)
    exact le_antisymm pseudoIntersectionNumber_le_continuum hle
  · intro hp κ _ hκOrd hNotInj ℱ _ hFinj ⟨hFsub, hFne, hFsfip⟩
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega] at hNotInj
    rw [hasInjectionIn_univ_iff] at hFinj
    let F' : Set (Set ℕ) := decodeSetNat '' (ℱ : Set ZFSet.{0})
    have hF'card : #F' < pseudoIntersectionNumber := by
      rw [hp]
      exact (card_image_zfSet_le decodeSetNat ℱ).trans_lt (hFinj.trans_lt (not_le.mp hNotInj))
    have hF'sfip : HasSFIP F' := by
      intro G hGsub
      rcases G.eq_empty_or_nonempty with rfl | hGne
      · simpa using Set.infinite_univ
      let Gzf : ZFSet.{0} := codeSetNatFamily (G : Set (Set ℕ))
      have hGzfSub : Gzf ⊆ ℱ := by
        intro a ha
        have haP := codeSetNatFamily_subset_powerset _ ha
        rw [mem_powersetIn_univ] at haP
        have hA : decodeSetNat a ∈ (G : Set (Set ℕ)) := by
          rw [← codeSetNat_mem_codeSetNatFamily_iff, codeSetNat_decodeSetNat haP]
          exact ha
        obtain ⟨b, hbF, hba⟩ := hGsub hA
        have hbP := mem_powersetIn_univ.mp (hFsub hbF)
        have : a = b := by
          rw [← codeSetNat_decodeSetNat haP, ← hba, codeSetNat_decodeSetNat hbP]
        exact this ▸ hbF
      have hGzfNe : Gzf ≠ ∅ := by
        obtain ⟨A, hA⟩ := hGne
        intro hempty
        have := codeSetNat_mem_codeSetNatFamily_iff.mpr (Finset.mem_coe.mpr hA)
        rw [show codeSetNatFamily (G : Set (Set ℕ)) = Gzf from rfl, hempty] at this
        exact ZFSet.notMem_empty _ this
      have hGzfFin : IsFiniteIn (Set.univ : Set ZFSet.{0}) Gzf := by
        rw [isFiniteIn_univ_iff]
        have hcoe : ((Gzf : ZFSet.{0}) : Set ZFSet.{0}) = codeSetNat '' (G : Set (Set ℕ)) := by
          ext a
          rw [SetLike.mem_coe, show Gzf = codeSetNatFamily (G : Set (Set ℕ)) from rfl,
            codeSetNatFamily, ZFSet.mem_sep, ZFSet.mem_powerset, Set.mem_image]
          constructor
          · rintro ⟨_, A, hA, rfl⟩
            exact ⟨A, hA, rfl⟩
          · rintro ⟨A, hA, rfl⟩
            exact ⟨codeSetNat_subset_omega A, A, hA, rfl⟩
        rw [hcoe]
        exact G.finite_toSet.image codeSetNat
      rw [Set.infinite_iff_exists_gt]
      intro k
      obtain ⟨x, hxW, hkx, hall⟩ := hFsfip Gzf (Set.mem_univ _) hGzfSub hGzfNe hGzfFin
        (zfNat.{0} k) (zfNat_mem_omega k)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hxW
      refine ⟨n, Set.mem_iInter₂.mpr fun A hA => ?_, zfNat_mem_iff.mp hkx⟩
      exact zfNat_mem_codeSetNat_iff.mp
        (hall (codeSetNat A) (codeSetNat_mem_codeSetNatFamily_iff.mpr hA))
    have hHasPI : HasPseudoIntersection F' := by
      by_contra hNo
      exact hF'card.not_ge (pseudoIntersectionNumber_le_of_witness hF'sfip hNo)
    obtain ⟨S, hSinf, hSsub⟩ := hHasPI
    refine ⟨codeSetNat S, codeSetNat_mem_powerset_omega S,
      isInfiniteSubOmega_codeSetNat_iff.mpr hSinf, fun a haF => ?_⟩
    have haP := mem_powersetIn_univ.mp (hFsub haF)
    rw [← codeSetNat_decodeSetNat haP, almostSubset_codeSetNat_iff]
    exact hSsub (decodeSetNat a) ⟨a, haF, rfl⟩

theorem satisfies_pseudoIntersectionNumberEqContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) pseudoIntersectionNumberEqContinuumSentence ↔
      pseudoIntersectionNumber = Cardinal.continuum :=
  satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.trans
    pseudoIntersectionNumberEqContinuumIn_univ_iff

/-- The sentence `pseudoIntersectionNumberEqContinuumSentence`, which in `ZFSet.{0}` says
`pseudoIntersectionNumber = Cardinal.continuum`, is independent of ZFC. -/
def pseudoIntersectionNumberEqContinuumIndependentOfZFC :
    IndependentOfZFC (pseudoIntersectionNumber = Cardinal.continuum) where
  sentence := pseudoIntersectionNumberEqContinuumSentence
  isSentence := isSentence_pseudoIntersectionNumberEqContinuumSentence
  faithful := satisfies_pseudoIntersectionNumberEqContinuumSentence_univ_iff
  model := by
    obtain ⟨M, -, hPC, -⟩ := exists_ctm_model1_batch2_axioms.{0}
    exact ⟨M, satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr hPC⟩
  model_not := by
    obtain ⟨M, -, hNotPC, -⟩ := exists_ctm_model2_batch2_axioms.{0}
    exact ⟨M, fun hs => hNotPC (satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mp hs)⟩

/-! ### Joint consistency certificates for flagship van Douwen forcing models -/

/-- **Model 2 (`L[Add(ω, ω₂)]`)**: `𝔠 = ℵ₂`, `𝔟 = ℵ₁`, `𝔰 = ℵ₁`, and `𝔡 ≠ ℵ₁` hold together in a
countable transitive model of ZFC (the Cohen separation `𝔟 = 𝔰 = ℵ₁ < 𝔡 = 𝔠 = ℵ₂`). -/
def cohenAleph2VanDouwenConsistentWithZFC :
    ConsistentWithZFC
      (Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
        boundingNumber = Cardinal.aleph 1 ∧
        splittingNumber = Cardinal.aleph 1 ∧
        ¬ dominatingNumber = Cardinal.aleph 1) :=
  continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and
    (boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
      (splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
        dominatingNumberEqAleph1IndependentOfZFC.consistentNot
        (by
          obtain ⟨M, -, -, hS1, hNotD1⟩ := exists_ctm_cohen_aleph2_separates_b_s_from_d.{0}
          exact ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
            fun hs => hNotD1 (satisfies_dominatingNumberEqAleph1Sentence_iff.mp hs)⟩))
      (by
        obtain ⟨M, -, hB1, hS1, hNotD1⟩ := exists_ctm_cohen_aleph2_separates_b_s_from_d.{0}
        exact ⟨M, satisfies_boundingNumberEqAleph1Sentence_iff.mpr hB1,
          satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
          fun hs => hNotD1 (satisfies_dominatingNumberEqAleph1Sentence_iff.mp hs)⟩))
    (by
      obtain ⟨M, hC2, hB1, hS1, hNotD1⟩ := exists_ctm_cohen_aleph2_separates_b_s_from_d.{0}
      exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
        satisfies_boundingNumberEqAleph1Sentence_iff.mpr hB1,
        satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
        fun hs => hNotD1 (satisfies_dominatingNumberEqAleph1Sentence_iff.mp hs)⟩)

/-- **Model 9 (`L[Random(ω₂)]`)**: `𝔠 = ℵ₂`, `𝔡 = ℵ₁`, `𝔟 = ℵ₁`, `𝔰 = ℵ₁`, and `𝔱 = ℵ₁` hold
together in a countable transitive model of ZFC (the Random-real separation `𝔡 = ℵ₁ < 𝔠 = ℵ₂`). -/
def randomAleph2VanDouwenConsistentWithZFC :
    ConsistentWithZFC
      (Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
        dominatingNumber = Cardinal.aleph 1 ∧
        boundingNumber = Cardinal.aleph 1 ∧
        splittingNumber = Cardinal.aleph 1 ∧
        towerNumber = Cardinal.aleph 1) :=
  continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and
    (dominatingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
      (boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
        (splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
          towerNumberEqAleph1IndependentOfZFC.toConsistentWithZFC
          (by
            obtain ⟨M, -, -, -, -, -, -, -, -, hS1, hT1, -⟩ := exists_ctm_model9_random_aleph2.{0}
            exact ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
              satisfies_towerNumberEqAleph1Sentence_iff.mpr hT1⟩))
        (by
          obtain ⟨M, -, -, -, -, -, -, -, hB1, hS1, hT1, -⟩ := exists_ctm_model9_random_aleph2.{0}
          exact ⟨M, satisfies_boundingNumberEqAleph1Sentence_iff.mpr hB1,
            satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
            satisfies_towerNumberEqAleph1Sentence_iff.mpr hT1⟩))
      (by
        obtain ⟨M, -, -, -, -, -, -, hD1, hB1, hS1, hT1, -⟩ := exists_ctm_model9_random_aleph2.{0}
        exact ⟨M, satisfies_dominatingNumberEqAleph1Sentence_iff.mpr hD1,
          satisfies_boundingNumberEqAleph1Sentence_iff.mpr hB1,
          satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
          satisfies_towerNumberEqAleph1Sentence_iff.mpr hT1⟩))
    (by
      obtain ⟨M, -, hC2, -, -, -, -, hD1, hB1, hS1, hT1, -⟩ := exists_ctm_model9_random_aleph2.{0}
      exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
        satisfies_dominatingNumberEqAleph1Sentence_iff.mpr hD1,
        satisfies_boundingNumberEqAleph1Sentence_iff.mpr hB1,
        satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
        satisfies_towerNumberEqAleph1Sentence_iff.mpr hT1⟩)

/-- **Model 7a (`ST + MA(σ-centred) + ¬CH`)**: a normal binary Souslin tree coexists with
`𝔠 = ℵ₂`, `𝔭 = 𝔠`, `𝔱 = 𝔠`, and `𝔟 ≠ ℵ₁` in a countable transitive model of ZFC. -/
def souslinPseudoIntersectionConsistentWithZFC :
    ConsistentWithZFC
      (SuslinLine.ExistsBinarySouslinTree ∧
        Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
        pseudoIntersectionNumber = Cardinal.continuum ∧
        towerNumber = Cardinal.continuum ∧
        ¬ boundingNumber = Cardinal.aleph 1) :=
  binarySouslinTreeIndependentOfZFC.toConsistentWithZFC.and
    (continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and
      (pseudoIntersectionNumberEqContinuumIndependentOfZFC.toConsistentWithZFC.and
        (towerNumberEqContinuumIndependentOfZFC.toConsistentWithZFC.and
          boundingNumberEqAleph1IndependentOfZFC.consistentNot
          (by
            obtain ⟨M, -, -, -, -, -, -, hTC, hNotB1, -⟩ :=
              exists_ctm_model7a_st_ma_sigma_centred.{0}
            exact ⟨M, satisfies_towerNumberEqContinuumSentence_iff.mpr hTC,
              fun hs => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp hs)⟩))
        (by
          obtain ⟨M, -, -, -, -, -, hPC, hTC, hNotB1, -⟩ :=
            exists_ctm_model7a_st_ma_sigma_centred.{0}
          exact ⟨M, satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr hPC,
            satisfies_towerNumberEqContinuumSentence_iff.mpr hTC,
            fun hs => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp hs)⟩))
      (by
        obtain ⟨M, -, -, -, hC2, -, hPC, hTC, hNotB1, -⟩ :=
          exists_ctm_model7a_st_ma_sigma_centred.{0}
        exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
          satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr hPC,
          satisfies_towerNumberEqContinuumSentence_iff.mpr hTC,
          fun hs => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp hs)⟩))
    (by
      obtain ⟨M, hST, -, -, hC2, -, hPC, hTC, hNotB1, -⟩ :=
        exists_ctm_model7a_st_ma_sigma_centred.{0}
      exact ⟨M, satisfies_existsBinarySouslinTreeSentence_iff.mpr hST,
        satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
        satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr hPC,
        satisfies_towerNumberEqContinuumSentence_iff.mpr hTC,
        fun hs => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp hs)⟩)

/-- **Model 7b (`L[Add(ω₁, ℵ₃)][FS_{ω₂}(M(U_α) × 𝔻_α)]`)**: `𝔰 ≠ ℵ₁` and `2^{ℵ₁} ≠ 𝔠` hold
together in a countable transitive model of ZFC. Combined with the ZFC theorem
`ℵ₁ < 𝔱 → 2^{ℵ₁} = 𝔠`, this separates `𝔱 = ℵ₁ < 𝔰`. -/
def model7bNotSplittingAleph1AndNotPowerAleph1ConsistentWithZFC :
    ConsistentWithZFC
      (¬ splittingNumber = Cardinal.aleph 1 ∧
        ¬ (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :=
  splittingNumberEqAleph1IndependentOfZFC.consistentNot.and
    powerAleph1EqContinuumIndependentOfZFC.consistentNot
    (by
      obtain ⟨M, -, hNotS1, -, -, -, hNotPow1, -⟩ :=
        exists_ctm_model7b_st_not_s1_large_2aleph1.{0}
      exact ⟨M,
        fun hs => hNotS1 (satisfies_splittingNumberEqAleph1Sentence_iff.mp hs),
        fun hs => hNotPow1 (satisfies_powerAleph1EqContinuumSentence_iff.mp hs)⟩)

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Axioms.Independence.MartinsAxiomFull
section _Consolidated_002

/-!
# Martin's axiom with `𝔠 = ℵ₂`: full Martin's axiom and the negation of `CH`

When `𝔠 = ℵ₂`, Martin's axiom (`MA(κ)` for every `κ < 𝔠`) says no more than `MA(ℵ₁)`, since every
cardinal below `ℵ₂` is at most `ℵ₁`. The Solovay–Tennenbaum model (Model 4: the length-`ω₂`
finite-support ccc iteration over `L`) satisfies both `MA(ℵ₁)` and `𝔠 = ℵ₂`, so the conjunction is
consistent with ZFC (`maContinuumEqAleph2ConsistentWithZFC`), and it implies full Martin's axiom
together with `¬ CH` (`martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2`). A theorem proved
from `MartinsAxiom ∧ ¬ CH` therefore holds in a model certified by this bundle.

## Main results

* `TopologyByExample.SetTheory.MartinsAxiomKappa.mono`: `MA(λ)` implies `MA(κ)` for `κ ≤ λ`.
* `TopologyByExample.Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2`.
* `TopologyByExample.Forcing.maContinuumEqAleph2ConsistentWithZFC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.SetTheory

/-- `MA(λ)` implies `MA(κ)` for `κ ≤ λ`. -/
theorem MartinsAxiomKappa.mono {κ μ : Cardinal.{0}} (h : MartinsAxiomKappa μ) (hκμ : κ ≤ μ) :
    MartinsAxiomKappa κ := fun P _ _ hccc D hD hDκ ↦ h P hccc D hD (hDκ.trans hκμ)

end TopologyByExample.SetTheory

namespace TopologyByExample.Forcing

open SetTheory

/-- Under `𝔠 = ℵ₂`, `MA(ℵ₁)` gives full Martin's axiom, and the continuum hypothesis fails. -/
theorem martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2
    (h : MartinsAxiomKappa (Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    MartinsAxiom ∧ ¬ Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  obtain ⟨hMA, hc⟩ := h
  have h2 : (Cardinal.aleph 2 : Cardinal.{0}) = Order.succ (Cardinal.aleph 1) := by
    rw [Cardinal.succ_aleph]; norm_num
  refine ⟨fun κ hκ ↦ hMA.mono ?_, fun hCH ↦ ?_⟩
  · rw [hc, h2] at hκ
    exact Order.lt_succ_iff.1 hκ
  · rw [hc, h2] at hCH
    exact (Order.lt_succ (Cardinal.aleph 1)).ne' hCH

/-- `MA(ℵ₁) ∧ 𝔠 = ℵ₂` holds in a countable transitive model of ZFC: the Solovay–Tennenbaum model
(Model 4). By `martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2` it certifies theorems proved
from full Martin's axiom and `¬ CH`. -/
def maContinuumEqAleph2ConsistentWithZFC :
    ConsistentWithZFC
      (MartinsAxiomKappa (Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
    continuumEqAleph2IndependentOfZFC.toConsistentWithZFC
    (let ⟨M, _, hc2, _, _, _, _, _, _, _, _, _, _, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{0};
      ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
        satisfies_continuumEqAleph2Sentence_iff.mpr hc2⟩)

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Axioms.ProperForcingAxiom
section _Consolidated_003

/-!
# Proper Forcing Axiom (`PFA`) base and ZFC Ismail–Nyikos / Booth / Balogh bridges

This file develops two clean foundations:

## Part 1: Properness game, Baumgartner's Axiom A, and `PFA` (`TopologyByExample.SetTheory`)

Using the upward-extension forcing convention of `TopologyByExample.SetTheory` (where larger
conditions are stronger):

* `IsPredenseAbove q S`: every `r ≥ q` is compatible with some `s ∈ S`.
* `IsProper P`: Baumgartner–Shelah properness game — for every `p₀ : P`, Player II has a strategy
  `σ : List (Set P) → Set P` producing countable sets such that against any sequence `D : ℕ → Set P`
  of cofinal sets, there is `q ≥ p₀` making `D n ∩ ⋃ k, σ ([D 0, ..., D k])` predense above `q`
  for every `n`.
* `PFA`: for every nonempty proper poset `P : Type` and every family `D` of at most `ℵ₁` open dense
  subsets of `P`, there exists a `D`-generic filter.
* `IsCountablyClosed P`: every monotone `ℕ`-sequence in `P` has an upper bound.
* `AxiomAWitness P` and `IsAxiomA P`: Baumgartner's Axiom A in upward-extension order.
* Core implications:
  * `isAxiomA_of_ccc`, `isAxiomA_of_isCountablyClosed`, `isProper_of_isAxiomA`;
  * `isProper_of_ccc`, `isProper_of_isCountablyClosed`;
  * `martinsAxiomKappa_alephOne_of_pfa` (`PFA → MA(ℵ₁)`).

## Part 2: ZFC Ismail–Nyikos, Booth, and Balogh bridges (`TopologyByExample.CompactHausdorff`)

* `IsCClosed X`: every countably compact subset of `X` is closed (with sequence cluster-point and
  accumulation-point characterizations).
* `ismail_nyikos_card_closure_countable_le_continuum` (ZFC): in a compact `C`-closed space, the
  closure of every countable set has cardinality at most `𝔠`.
* `booth_card_closure_ge_two_pow_towerNumber` (ZFC): in a compact Hausdorff space, if a sequence
  `x : ℕ → X` has no convergent subsequence, then `2 ^ 𝔱 ≤ #(closure (range x))`.
* `seqCompactSpace_of_isCClosed_towerNumber_eq_continuum` (ZFC): every compact Hausdorff `C`-closed
  space is sequentially compact under `𝔱 = 𝔠`.
* `sequentialSpace_of_isCClosed_seqCompactSpace` (ZFC): every sequentially compact `C`-closed space
  is sequential.
* `sequentialSpace_of_dichotomy_and_countableCharacter` (ZFC): if `X` is compact Hausdorff,
  `C`-closed, and every nonempty closed subspace `F ⊆ X` contains a point of countable character in
  `F`, then `X` is sequential.

## References

* J. E. Baumgartner, *Applications of the Proper Forcing Axiom*, in *Handbook of Set-Theoretic
  Topology* (K. Kunen, J. E. Vaughan, eds.), North-Holland, 1984.
* Z. Balogh, *On compact Hausdorff spaces of countable tightness*, Proc. Amer. Math. Soc. 105
  (1989), 755–764.
* M. Ismail and P. Nyikos, *On spaces in which countably compact sets are closed, and hereditary
  properties*, Topology Appl. 11 (1980), 281–292.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal Order Function
open scoped TopologyByExample

/-!
## Part 1: Properness game, Baumgartner's Axiom A, and `PFA`
-/

namespace TopologyByExample.SetTheory

/-- A subset `S` of a forcing poset is *predense above `q`* when every extension `r ≥ q` is
compatible with some element of `S`. -/
def IsPredenseAbove {P : Type*} [Preorder P] (q : P) (S : Set P) : Prop :=
  ∀ r : P, q ≤ r → ∃ s ∈ S, Compatible r s

/-- A forcing poset `P` is *proper* (Baumgartner–Shelah properness game, upward-extension
convention): starting from any condition `p₀ : P`, Player II has a strategy producing a countable
subset `σ [D 0, ..., D k]` at each round `k` so that against any play `D : ℕ → Set P` of cofinal
sets, some extension `q ≥ p₀` makes `D n ∩ ⋃ k, σ [D 0, ..., D k]` predense above `q` for all
`n`. -/
def IsProper (P : Type*) [Preorder P] : Prop :=
  ∀ p₀ : P, ∃ σ : List (Set P) → Set P,
    (∀ L, (σ L).Countable) ∧
    ∀ D : ℕ → Set P, (∀ n, IsCofinal (D n)) →
      ∃ q : P, p₀ ≤ q ∧ ∀ n : ℕ,
        IsPredenseAbove q (D n ∩ ⋃ k : ℕ, σ ((List.range (k + 1)).map D))

/-- **The Proper Forcing Axiom (`PFA`)**: for every nonempty proper poset `P : Type 0` and every
family `D` of at most `ℵ₁` open dense subsets of `P`, there exists a `D`-generic filter. -/
def PFA : Prop :=
  ∀ (P : Type) [Preorder P] [Nonempty P], IsProper P → ∀ D : Set (Set P),
    (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → #D ≤ ℵ₁ →
      ∃ G : Set P, IsGenericFilter D G

/-- `PFA` is equivalent to the version requiring only dense (`IsCofinal`) subsets. -/
theorem pfa_iff_cofinal :
    PFA ↔ ∀ (P : Type) [Preorder P] [Nonempty P], IsProper P → ∀ D : Set (Set P),
      (∀ d ∈ D, IsCofinal d) → #D ≤ ℵ₁ → ∃ G : Set P, IsGenericFilter D G := by
  constructor
  · intro h P _ _ hprop D hD hle
    let up (d : Set P) : Set P := {p | ∃ q ∈ d, q ≤ p}
    have hD' : ∀ d' ∈ up '' D, IsUpperSet d' ∧ IsCofinal d' := by
      rintro _ ⟨d, hd, rfl⟩
      exact ⟨fun _ _ hpq ⟨r, hrd, hrp⟩ ↦ ⟨r, hrd, hrp.trans hpq⟩,
        fun p ↦ by
          obtain ⟨q, hqd, hpq⟩ := hD d hd p
          exact ⟨q, ⟨q, hqd, le_rfl⟩, hpq⟩⟩
    obtain ⟨G, hG, hmeet⟩ := h P hprop (up '' D) hD' (Cardinal.mk_image_le.trans hle)
    refine ⟨G, hG, fun d hd ↦ ?_⟩
    obtain ⟨p, hpG, q, hqd, hqp⟩ := hmeet (up d) (mem_image_of_mem up hd)
    exact ⟨q, hG.2.2 hqp hpG, hqd⟩
  · intro h P _ _ hprop D hD hle
    exact h P hprop D (fun d hd ↦ (hD d hd).2) hle

/-- A forcing poset is *countably closed* (in upward-extension order) when every monotone
`ℕ`-sequence has an upper bound. -/
def IsCountablyClosed (P : Type*) [Preorder P] : Prop :=
  ∀ f : ℕ → P, Monotone f → ∃ q : P, ∀ n, f n ≤ q

/-- A witness to Baumgartner's Axiom A for a forcing poset `(P, ≤)` (in upward-extension order): a
nested family of preorders `leN n` refining `≤`, satisfying fusion and countable antichain
compatibility. -/
structure AxiomAWitness (P : Type*) [Preorder P] where
  /-- The `n`-th fusion preorder `≤_n`. -/
  leN : ℕ → P → P → Prop
  /-- Each `≤_n` is reflexive. -/
  refl : ∀ n p, leN n p p
  /-- Each `≤_n` is transitive. -/
  trans : ∀ n {p q r}, leN n p q → leN n q r → leN n p r
  /-- Each `≤_n` refines the forcing order `≤`. -/
  le_of_leN : ∀ n {p q}, leN n p q → p ≤ q
  /-- Stronger fusion orders imply weaker ones: `≤_{n+1}` refines `≤_n`. -/
  leN_of_succ : ∀ n {p q}, leN (n + 1) p q → leN n p q
  /-- Fusion property: every sequence with `f n ≤_n f (n + 1)` has a common fusion bound `q`. -/
  fusion : ∀ f : ℕ → P, (∀ n, leN n (f n) (f (n + 1))) → ∃ q : P, ∀ n, leN n (f n) q
  /-- Countable compatibility: every condition `p` can be `≤_n`-extended to a condition compatible
  with only countably many elements of any given forcing antichain `A`. -/
  countable_compat : ∀ (p : P) (n : ℕ) (A : Set P), IsForcingAntichain A →
    ∃ q : P, leN n p q ∧ {a ∈ A | Compatible q a}.Countable

/-- **Baumgartner's Axiom A**: there exists an `AxiomAWitness P`. -/
def IsAxiomA (P : Type*) [Preorder P] : Prop :=
  Nonempty (AxiomAWitness P)

/-- Compatibility is preserved when weakening the first argument. -/
theorem Compatible.of_le_left {P : Type*} [Preorder P] {p q r : P} (hpq : p ≤ q)
    (h : Compatible q r) : Compatible p r :=
  let ⟨u, hqu, hru⟩ := h
  ⟨u, hpq.trans hqu, hru⟩

/-- Compatibility is symmetric. -/
theorem Compatible.symm {P : Type*} [Preorder P] {p q : P} (h : Compatible p q) : Compatible q p :=
  let ⟨u, hpu, hqu⟩ := h
  ⟨u, hqu, hpu⟩

/-- Every cofinal subset `d` of a forcing poset contains a maximal forcing antichain `A ⊆ d`,
which is automatically predense in `P`. -/
private theorem exists_maximal_forcingAntichain_subset {P : Type*} [Preorder P] {d : Set P}
    (hd : IsCofinal d) :
    ∃ A ⊆ d, IsForcingAntichain A ∧ ∀ r : P, ∃ s ∈ A, Compatible r s := by
  let S : Set (Set P) := {A | A ⊆ d ∧ IsForcingAntichain A}
  obtain ⟨A, hAmax⟩ : ∃ A, Maximal (· ∈ S) A := by
    apply zorn_subset
    intro c hcS hch
    refine ⟨⋃₀ c, ⟨fun x ⟨s, hs, hxs⟩ ↦ (hcS hs).1 hxs, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro x ⟨s, hs, hxs⟩ y ⟨t, ht, hyt⟩ hxy
    rcases eq_or_ne s t with rfl | hst
    · exact (hcS hs).2 x hxs y hyt hxy
    · rcases hch hs ht hst with h | h
      · exact (hcS ht).2 x (h hxs) y hyt hxy
      · exact (hcS hs).2 x hxs y (h hyt) hxy
  refine ⟨A, hAmax.1.1, hAmax.1.2, fun r ↦ ?_⟩
  obtain ⟨t, htd, hrt⟩ := hd r
  by_cases htA : t ∈ A
  · exact ⟨t, htA, ⟨t, hrt, le_rfl⟩⟩
  · by_contra hno
    push Not at hno
    have hcomp_t : ∀ a ∈ A, ¬Compatible t a := fun a ha hta ↦
      hno a ha (hta.of_le_left hrt)
    have hins : insert t A ∈ S := by
      refine ⟨insert_subset_iff.2 ⟨htd, hAmax.1.1⟩, fun a ha b hb hab ↦ ?_⟩
      rcases ha with rfl | ha <;> rcases hb with rfl | hb
      · exact absurd rfl hab
      · exact hcomp_t b hb
      · exact fun h ↦ hcomp_t a ha h.symm
      · exact hAmax.1.2 a ha b hb hab
    exact htA (hAmax.2 hins (subset_insert t A) (mem_insert t A))

/-- Every forcing poset satisfying Baumgartner's Axiom A is proper. -/
theorem isProper_of_isAxiomA {P : Type*} [Preorder P] (hA : IsAxiomA P) : IsProper P := by
  classical
  obtain ⟨w⟩ := hA
  intro p₀
  let maxAC (d : Set P) (hd : IsCofinal d) : Set P :=
    (exists_maximal_forcingAntichain_subset hd).choose
  have hmaxAC (d : Set P) (hd : IsCofinal d) :
      maxAC d hd ⊆ d ∧ IsForcingAntichain (maxAC d hd) ∧
        ∀ r : P, ∃ s ∈ maxAC d hd, Compatible r s :=
    (exists_maximal_forcingAntichain_subset hd).choose_spec
  let stepState (st : P × ℕ × Set P) (d : Set P) : P × ℕ × Set P :=
    if hd : IsCofinal d then
      let A := maxAC d hd
      let q := (w.countable_compat st.1 st.2.1 A (hmaxAC d hd).2.1).choose
      (q, st.2.1 + 1, {a ∈ A | Compatible q a})
    else
      (st.1, st.2.1 + 1, ∅)
  let run (L : List (Set P)) : P × ℕ × Set P := L.foldl stepState (p₀, 0, ∅)
  refine ⟨fun L ↦ (run L).2.2, ?_, ?_⟩
  · intro L
    suffices ∀ (st : P × ℕ × Set P), st.2.2.Countable → (L.foldl stepState st).2.2.Countable from
      this (p₀, 0, ∅) countable_empty
    induction L with
    | nil => intro st hst; exact hst
    | cons d ds ih =>
      intro st _
      apply ih
      dsimp only [stepState]
      split_ifs with hd
      · exact (w.countable_compat st.1 st.2.1 (maxAC d hd) (hmaxAC d hd).2.1).choose_spec.2
      · exact countable_empty
  · intro D hD
    let st (n : ℕ) : P × ℕ × Set P := run ((List.range n).map D)
    have hst_succ (n : ℕ) : st (n + 1) = stepState (st n) (D n) := by
      dsimp only [st, run]
      rw [List.range_succ, List.map_append, List.map_singleton, List.foldl_append, List.foldl_cons,
        List.foldl_nil]
    have hst_idx (n : ℕ) : (st n).2.1 = n := by
      induction n with
      | zero => rfl
      | succ n ih =>
        rw [hst_succ n]
        dsimp only [stepState]
        split_ifs <;> simp [ih]
    let f (n : ℕ) : P := (st n).1
    have hf_step (n : ℕ) :
        w.leN n (f n) (f (n + 1)) ∧
          (st (n + 1)).2.2 = {a ∈ maxAC (D n) (hD n) | Compatible (f (n + 1)) a} := by
      have hspec :=
        (w.countable_compat (f n) n (maxAC (D n) (hD n)) (hmaxAC (D n) (hD n)).2.1).choose_spec
      have heq : st (n + 1) =
          ((w.countable_compat (f n) n (maxAC (D n) (hD n)) (hmaxAC (D n) (hD n)).2.1).choose,
            n + 1,
            {a ∈ maxAC (D n) (hD n) |
              Compatible (w.countable_compat (f n) n (maxAC (D n) (hD n))
                (hmaxAC (D n) (hD n)).2.1).choose a}) := by
        rw [hst_succ n]
        dsimp only [stepState]
        simp only [hD n, ↓reduceDIte, hst_idx n]
      have hf1 : f (n + 1) =
          (w.countable_compat (f n) n (maxAC (D n) (hD n)) (hmaxAC (D n) (hD n)).2.1).choose := by
        dsimp only [f]
        rw [heq]
      refine ⟨hf1 ▸ hspec.1, ?_⟩
      rw [heq, hf1]
    obtain ⟨q, hq⟩ := w.fusion f (fun n ↦ (hf_step n).1)
    refine ⟨q, w.le_of_leN 0 (hq 0), fun n r hqr ↦ ?_⟩
    obtain ⟨s, hsA, hrs⟩ := (hmaxAC (D n) (hD n)).2.2 r
    have hfnq : f (n + 1) ≤ q := w.le_of_leN (n + 1) (hq (n + 1))
    have hcomp_f : Compatible (f (n + 1)) s := hrs.of_le_left (hfnq.trans hqr)
    refine ⟨s, ⟨(hmaxAC (D n) (hD n)).1 hsA, mem_iUnion.2 ⟨n, ?_⟩⟩, hrs⟩
    change s ∈ (st (n + 1)).2.2
    rw [(hf_step n).2]
    exact ⟨hsA, hcomp_f⟩

/-- Every ccc forcing poset satisfies Baumgartner's Axiom A (with `≤_n` equal to equality). -/
theorem isAxiomA_of_ccc {P : Type*} [Preorder P] (hccc : CCC P) : IsAxiomA P :=
  ⟨{ leN := fun _ p q ↦ p = q
     refl := fun _ _ ↦ rfl
     trans := fun _ {_ _ _} h1 h2 ↦ h1.trans h2
     le_of_leN := fun _ {_ _} h ↦ h ▸ le_rfl
     leN_of_succ := fun _ {_ _} h ↦ h
     fusion := fun f hf ↦ ⟨f 0, fun n ↦ by
       induction n with
       | zero => rfl
       | succ n ih => exact (hf n).symm.trans ih⟩
     countable_compat := fun p _ A hA ↦
       ⟨p, rfl, (hccc A hA).mono (fun _ ha ↦ ha.1)⟩ }⟩

/-- Every countably closed forcing poset satisfies Baumgartner's Axiom A (with `≤_n` equal to
`≤`). -/
theorem isAxiomA_of_isCountablyClosed {P : Type*} [Preorder P] (hcc : IsCountablyClosed P) :
    IsAxiomA P :=
  ⟨{ leN := fun _ p q ↦ p ≤ q
     refl := fun _ _ ↦ le_rfl
     trans := fun _ {_ _ _} h1 h2 ↦ h1.trans h2
     le_of_leN := fun _ {_ _} h ↦ h
     leN_of_succ := fun _ {_ _} h ↦ h
     fusion := fun f hf ↦ hcc f (monotone_nat_of_le_succ hf)
     countable_compat := fun p _ A hA ↦ by
       by_cases h : ∃ a ∈ A, Compatible p a
       · obtain ⟨a, haA, q, hpq, haq⟩ := h
         refine ⟨q, hpq, (countable_singleton a).mono fun b ⟨hbA, hqb⟩ ↦ ?_⟩
         by_contra hba
         exact hA a haA b hbA (Ne.symm hba) (hqb.of_le_left haq)
       · push Not at h
         refine ⟨p, le_rfl, countable_empty.mono fun b ⟨hbA, hpb⟩ ↦ (h b hbA hpb).elim⟩ }⟩

/-- Every ccc forcing poset is proper. -/
theorem isProper_of_ccc {P : Type*} [Preorder P] (hccc : CCC P) : IsProper P :=
  isProper_of_isAxiomA (isAxiomA_of_ccc hccc)

/-- Every countably closed forcing poset is proper. -/
theorem isProper_of_isCountablyClosed {P : Type*} [Preorder P] (hcc : IsCountablyClosed P) :
    IsProper P :=
  isProper_of_isAxiomA (isAxiomA_of_isCountablyClosed hcc)

/-- **`PFA` implies `MA(ℵ₁)`**. -/
theorem martinsAxiomKappa_alephOne_of_pfa (hPFA : PFA) : MartinsAxiomKappa ℵ₁ :=
  fun P _ _ hccc D hD hle ↦ hPFA P (isProper_of_ccc hccc) D hD hle

end TopologyByExample.SetTheory

/-!
## Part 2: ZFC Ismail–Nyikos, Booth, and Balogh bridges
-/

namespace TopologyByExample.CompactHausdorff

universe u

/-! ### `C`-closed spaces -/

/-- A topological space is *`C`-closed* when every countably compact subset is closed. -/
def IsCClosed (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ Y : Set X, IsCountablyCompact Y → IsClosed Y

/-- A subset `Y` is countably compact iff every sequence taking all values in `Y` has a cluster
point in `Y`. -/
theorem isCountablyCompact_iff_forall_seq_clusterPt {X : Type*} [TopologicalSpace X] {Y : Set X} :
    IsCountablyCompact Y ↔ ∀ f : ℕ → X, (∀ n, f n ∈ Y) → ∃ y ∈ Y, MapClusterPt y atTop f := by
  rw [isCountablyCompact_iff_seq_clusterPt]
  constructor
  · intro h f hf
    exact h f (Eventually.of_forall hf)
  · intro h f hf
    obtain ⟨N, hN⟩ := eventually_atTop.1 hf
    obtain ⟨y, hyY, hcl⟩ := h (fun n ↦ f (n + N)) fun n ↦ hN (n + N) (Nat.le_add_left N n)
    refine ⟨y, hyY, ?_⟩
    exact hcl.of_comp (tendsto_add_atTop_nat N)

/-- `C`-closedness characterized via cluster points of sequences. -/
theorem isCClosed_iff_forall_seq_clusterPt {X : Type*} [TopologicalSpace X] :
    IsCClosed X ↔
      ∀ Y : Set X, (∀ f : ℕ → X, (∀ n, f n ∈ Y) → ∃ y ∈ Y, MapClusterPt y atTop f) → IsClosed Y :=
  forall_congr' fun _ ↦ imp_congr_left isCountablyCompact_iff_forall_seq_clusterPt

/-- In a `T₁` space, `C`-closedness is equivalent to closure of every subset whose infinite subsets
all have accumulation points in the subset. -/
theorem isCClosed_iff_infinite_subset_has_accPt {X : Type*} [TopologicalSpace X] [T1Space X] :
    IsCClosed X ↔
      ∀ Y : Set X, (∀ B ⊆ Y, B.Infinite → ∃ y ∈ Y, AccPt y (𝓟 B)) → IsClosed Y :=
  forall_congr' fun _ ↦ imp_congr_left isCountablyCompact_iff_infinite_subset_has_accPt

/-! ### Ismail–Nyikos cardinality bound (ZFC) -/

/-- Cardinality bound for an indexed union over a `Type 0` index set. -/
private theorem mk_iUnion_le_lift_mul {ι : Type} {α : Type u} (f : ι → Set α)
    {c : Cardinal.{u}} (hc : ∀ i, #(f i) ≤ c) :
    #(⋃ i, f i) ≤ Cardinal.lift.{u, 0} #ι * c := by
  let g : (Σ i : ULift.{u, 0} ι, f i.down) → ⋃ i, f i :=
    fun p ↦ ⟨p.2.val, mem_iUnion.2 ⟨p.1.down, p.2.property⟩⟩
  have hsurj : Surjective g := by
    rintro ⟨a, ha⟩
    rcases mem_iUnion.1 ha with ⟨i, hi⟩
    exact ⟨⟨ULift.up i, ⟨a, hi⟩⟩, rfl⟩
  calc
    #(⋃ i, f i) ≤ #(Σ i : ULift.{u, 0} ι, f i.down) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun i : ULift.{u, 0} ι ↦ #(f i.down)) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ULift.{u, 0} ι ↦ c) := Cardinal.sum_le_sum _ _ fun i ↦ hc i.down
    _ = #(ULift.{u, 0} ι) * c := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    _ = Cardinal.lift.{u, 0} #ι * c := by rw [Cardinal.mk_uLift]

/-- **Ismail–Nyikos theorem** (ZFC): in a compact `C`-closed space, the closure of every countable
subset has cardinality at most `𝔠`. -/
theorem ismail_nyikos_card_closure_countable_le_continuum {X : Type u} [TopologicalSpace X]
    [CompactSpace X] (hC : IsCClosed X) {D : Set X} (hD : D.Countable) :
    #(closure D) ≤ (𝔠 : Cardinal.{u}) := by
  classical
  have hcl_ex : ∀ f : ℕ → X, ∃ y : X, MapClusterPt y atTop f := fun f ↦ by
    obtain ⟨y, -, hy⟩ :=
      isCompact_univ.isCountablyCompact.seq_clusterPt f (Eventually.of_forall fun _ ↦ mem_univ _)
    exact ⟨y, hy⟩
  choose pick hpick using hcl_ex
  let step (S : Set X) : Set X :=
    S ∪ range (fun f : ULift.{u} ℕ → S ↦ pick (fun n ↦ (f (ULift.up n)).val))
  have hstep_card : ∀ {S : Set X}, #S ≤ (𝔠 : Cardinal.{u}) → #(step S) ≤ (𝔠 : Cardinal.{u}) := by
    intro S hS
    have hnat : #(ULift.{u} ℕ) = (ℵ₀ : Cardinal.{u}) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    have hpow : #(ULift.{u} ℕ → S) ≤ (𝔠 : Cardinal.{u}) :=
      calc
        #(ULift.{u} ℕ → S) = #S ^ #(ULift.{u} ℕ) := by
          rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
        _ = #S ^ (ℵ₀ : Cardinal.{u}) := by rw [hnat]
        _ ≤ (𝔠 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) := Cardinal.power_le_power_right hS
        _ = (2 ^ (ℵ₀ : Cardinal.{u})) ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.two_power_aleph0]
        _ = 2 ^ ((ℵ₀ : Cardinal.{u}) * ℵ₀) := by rw [← Cardinal.power_mul]
        _ = 2 ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.mul_eq_self le_rfl]
        _ = 𝔠 := Cardinal.two_power_aleph0
    calc
      #(step S) ≤ #S + #(range (fun f : ULift.{u} ℕ → S ↦ pick (fun n ↦ (f (ULift.up n)).val))) :=
        Cardinal.mk_union_le _ _
      _ ≤ 𝔠 + 𝔠 := add_le_add hS (Cardinal.mk_range_le.trans hpow)
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le
  let Y : OmegaOne → Set X :=
    WellFounded.fix (wellFounded_lt (α := OmegaOne)) fun α rec ↦
      step (D ∪ ⋃ β : Iio α, rec β.val β.property)
  have hY_eq (α : OmegaOne) : Y α = step (D ∪ ⋃ β : Iio α, Y β.val) := by
    dsimp only [Y]
    rw [WellFounded.fix_eq]
  have hD_card : #D ≤ (𝔠 : Cardinal.{u}) :=
    (Cardinal.le_aleph0_iff_set_countable.2 hD).trans Cardinal.aleph0_lt_continuum.le
  have hY_card (α : OmegaOne) : #(Y α) ≤ (𝔠 : Cardinal.{u}) := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hY_eq α]
      apply hstep_card
      have hIio : Cardinal.lift.{u, 0} #(Iio α) ≤ (ℵ₀ : Cardinal.{u}) := by
        have h0 : #(Iio α) ≤ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.le_aleph0_iff_set_countable.2 (OmegaOne.countable_Iio α)
        simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{u, 0}.2 h0
      have hU : #(⋃ β : Iio α, Y β.val) ≤ (𝔠 : Cardinal.{u}) :=
        calc
          #(⋃ β : Iio α, Y β.val) ≤ Cardinal.lift.{u, 0} #(Iio α) * 𝔠 :=
            mk_iUnion_le_lift_mul (fun β : Iio α ↦ Y β.val) (fun β ↦ ih β.val β.property)
          _ ≤ (ℵ₀ : Cardinal.{u}) * 𝔠 := mul_le_mul' hIio le_rfl
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' Cardinal.aleph0_lt_continuum.le le_rfl
          _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
      calc
        #(D ∪ ⋃ β : Iio α, Y β.val : Set X) ≤ #D + #(⋃ β : Iio α, Y β.val) :=
          Cardinal.mk_union_le _ _
        _ ≤ 𝔠 + 𝔠 := add_le_add hD_card hU
        _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le
  let Yall : Set X := ⋃ α : OmegaOne, Y α
  have hD_sub : D ⊆ Yall := fun d hd ↦ by
    refine mem_iUnion.2 ⟨⊥, ?_⟩
    rw [hY_eq ⊥]
    exact Or.inl (Or.inl hd)
  have hYall_cc : IsCountablyCompact Yall := by
    rw [isCountablyCompact_iff_forall_seq_clusterPt]
    intro f hf
    choose α hα using fun n ↦ mem_iUnion.1 (hf n)
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    obtain ⟨β, hγβ⟩ := exists_gt γ
    let S : Set X := D ∪ ⋃ δ : Iio β, Y δ.val
    have hfS : ∀ n, f n ∈ S := fun n ↦
      Or.inr (mem_iUnion.2 ⟨⟨α n, lt_of_le_of_lt (hγ ⟨n, rfl⟩) hγβ⟩, hα n⟩)
    refine ⟨pick f, mem_iUnion.2 ⟨β, ?_⟩, hpick f⟩
    rw [hY_eq β]
    exact Or.inr ⟨fun n ↦ ⟨f n.down, hfS n.down⟩, rfl⟩
  have hYall_closed : IsClosed Yall := hC Yall hYall_cc
  have hcl_sub : closure D ⊆ Yall := closure_minimal hD_sub hYall_closed
  have hω1 : Cardinal.lift.{u, 0} #OmegaOne ≤ (𝔠 : Cardinal.{u}) := by
    have h0 : #OmegaOne ≤ (𝔠 : Cardinal.{0}) := by
      have hmk : #OmegaOne = ℵ₁ := by
        change #(ω₁ : Ordinal.{0}).ToType = _
        rw [Cardinal.mk_toType, Ordinal.card_omega]
      rw [hmk]
      exact Cardinal.aleph_one_le_continuum
    simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, 0}.2 h0
  calc
    #(closure D) ≤ #Yall := Cardinal.mk_le_mk_of_subset hcl_sub
    _ ≤ Cardinal.lift.{u, 0} #OmegaOne * 𝔠 := mk_iUnion_le_lift_mul Y hY_card
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' hω1 le_rfl
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

/-! ### Booth's lower bound `2 ^ 𝔱 ≤ #(closure (range x))` (ZFC) -/

section Booth

variable {X : Type u} [TopologicalSpace X]

/-- The set of cluster points of the sequence `x` along the cofinite filter restricted to `A`. -/
private def seqClust (x : ℕ → X) (A : Set ℕ) : Set X :=
  {y : X | ClusterPt y (Filter.map x (Filter.cofinite ⊓ 𝓟 A))}

private theorem seqClust_isClosed (x : ℕ → X) (A : Set ℕ) : IsClosed (seqClust x A) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  simp only [seqClust, mem_compl_iff, mem_ofPred_eq, clusterPt_iff_nonempty, not_forall,
    not_nonempty_iff_eq_empty] at hy
  obtain ⟨U, hU, V, hV, hUV⟩ := hy
  obtain ⟨W, hWU, hWo, hyW⟩ := mem_nhds_iff.1 hU
  refine ⟨W, fun z hzW hzcl ↦ ?_, hWo, hyW⟩
  obtain ⟨w, hwW, hwV⟩ := clusterPt_iff_nonempty.1 hzcl (hWo.mem_nhds hzW) hV
  exact (Set.eq_empty_iff_forall_notMem.1 hUV w) ⟨hWU hwW, hwV⟩

private theorem seqClust_subset_closure (x : ℕ → X) (A : Set ℕ) :
    seqClust x A ⊆ closure (x '' A) := by
  intro y hy
  rw [mem_closure_iff_clusterPt]
  exact hy.mono (tendsto_map.mono_left inf_le_right |>.trans_eq map_principal)

private theorem seqClust_mono_almostSubset (x : ℕ → X) {A B : Set ℕ} (h : B ⊆* A) :
    seqClust x B ⊆ seqClust x A := by
  intro y hy
  refine hy.mono (Filter.map_mono (le_inf inf_le_left ?_))
  rw [le_principal_iff]
  have hcof : (B \ A)ᶜ ∈ (Filter.cofinite : Filter ℕ) :=
    Filter.mem_cofinite.2 (by simpa using almostSubset_iff.1 h)
  have hmem : (B \ A)ᶜ ∩ B ∈ Filter.cofinite ⊓ 𝓟 B :=
    Filter.inter_mem (Filter.mem_inf_of_left hcof)
      (Filter.mem_inf_of_right (Filter.mem_principal_self B))
  refine Filter.mem_of_superset hmem ?_
  rintro n ⟨hn, hnB⟩
  by_contra hnA
  exact hn ⟨hnB, hnA⟩

private theorem cofinite_inf_principal_neBot {A : Set ℕ} (hA : A.Infinite) :
    NeBot (Filter.cofinite ⊓ 𝓟 A) := by
  rw [inf_principal_neBot_iff]
  intro s hs
  exact (hA.sdiff (Filter.mem_cofinite.1 hs)).nonempty.imp fun n ⟨hnA, hns⟩ ↦
    ⟨by simpa using hns, hnA⟩

private theorem seqClust_nonempty [CompactSpace X] (x : ℕ → X) {A : Set ℕ} (hA : A.Infinite) :
    (seqClust x A).Nonempty := by
  have : NeBot (Filter.cofinite ⊓ 𝓟 A) := cofinite_inf_principal_neBot hA
  have : NeBot (Filter.map x (Filter.cofinite ⊓ 𝓟 A)) := Filter.map_neBot
  obtain ⟨y, -, hy⟩ :=
    isCompact_univ (f := Filter.map x (Filter.cofinite ⊓ 𝓟 A)) (by simp)
  exact ⟨y, hy⟩

private theorem exists_two_mem_seqClust [CompactSpace X] {x : ℕ → X}
    (hno : ¬∃ (φ : ℕ → ℕ) (l : X), StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 l))
    {A : Set ℕ} (hA : A.Infinite) :
    ∃ y₀ ∈ seqClust x A, ∃ y₁ ∈ seqClust x A, y₀ ≠ y₁ := by
  obtain ⟨y₀, hy₀⟩ := seqClust_nonempty x hA
  by_contra h
  push Not at h
  have hle : Filter.map x (Filter.cofinite ⊓ 𝓟 A) ≤ 𝓝 y₀ := by
    intro U hU
    obtain ⟨V, hVU, hVo, hy₀V⟩ := mem_nhds_iff.1 hU
    refine Filter.mem_of_superset ?_ hVU
    by_contra hVnot
    have hne : NeBot (Filter.map x (Filter.cofinite ⊓ 𝓟 A) ⊓ 𝓟 Vᶜ) := by
      rw [inf_principal_neBot_iff]
      intro s hs
      by_contra hsempty
      rw [not_nonempty_iff_eq_empty] at hsempty
      have hsV : s ⊆ V := fun a ha ↦ by
        by_contra haV
        exact Set.eq_empty_iff_forall_notMem.1 hsempty a ⟨ha, haV⟩
      exact hVnot (Filter.mem_of_superset hs hsV)
    obtain ⟨y₁, hy₁Vc, hy₁cl⟩ :=
      hVo.isClosed_compl.isCompact (f := Filter.map x (Filter.cofinite ⊓ 𝓟 A) ⊓ 𝓟 Vᶜ) inf_le_right
    have hy₁eq : y₁ = y₀ := h y₁ (hy₁cl.mono inf_le_left) y₀ hy₀
    exact hy₁Vc (hy₁eq ▸ hy₀V)
  let φ : ℕ → ℕ := Nat.nth (· ∈ A)
  have hφ_sm : StrictMono φ := Nat.nth_strictMono hA
  have hφ_mem : ∀ n, φ n ∈ A := Nat.nth_mem_of_infinite hA
  have hφ_tendsto : Tendsto φ atTop (Filter.cofinite ⊓ 𝓟 A) :=
    tendsto_inf.2 ⟨Nat.cofinite_eq_atTop.symm ▸ hφ_sm.tendsto_atTop,
      tendsto_principal.2 (Eventually.of_forall hφ_mem)⟩
  exact hno ⟨φ, y₀, hφ_sm, (tendsto_map.comp hφ_tendsto).mono_right hle⟩

/-- Splitting lemma: if `x : ℕ → X` has no convergent subsequence in a compact Hausdorff space,
every infinite `A ⊆ ℕ` splits into two infinite subsets `L, R ⊆ A` with `A \ L` and `A \ R`
infinite and `seqClust x L` disjoint from `seqClust x R`. -/
private theorem exists_split_seqClust [CompactSpace X] [T2Space X] {x : ℕ → X}
    (hno : ¬∃ (φ : ℕ → ℕ) (l : X), StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 l))
    {A : Set ℕ} (hA : A.Infinite) :
    ∃ L R : Set ℕ, L ⊆ A ∧ R ⊆ A ∧ L.Infinite ∧ R.Infinite ∧
      (A \ L).Infinite ∧ (A \ R).Infinite ∧ Disjoint (seqClust x L) (seqClust x R) := by
  obtain ⟨y₀, hy₀, y₁, hy₁, hne⟩ := exists_two_mem_seqClust hno hA
  obtain ⟨U₀, U₁, hU₀o, hU₁o, hy₀U₀, hy₁U₁, hdisjU⟩ := t2_separation hne
  obtain ⟨K₀, hK₀nhds, hK₀c, hK₀U₀⟩ := exists_mem_nhds_isClosed_subset (hU₀o.mem_nhds hy₀U₀)
  obtain ⟨K₁, hK₁nhds, hK₁c, hK₁U₁⟩ := exists_mem_nhds_isClosed_subset (hU₁o.mem_nhds hy₁U₁)
  have hdisjK : Disjoint K₀ K₁ := hdisjU.mono hK₀U₀ hK₁U₁
  let L : Set ℕ := {n ∈ A | x n ∈ K₀}
  let R : Set ℕ := {n ∈ A | x n ∈ K₁}
  have hLinf : L.Infinite := by
    refine infinite_of_forall_exists_gt fun N ↦ ?_
    have hIoi : Ioi N ∈ (Filter.cofinite : Filter ℕ) :=
      Filter.mem_cofinite.2 ((finite_Iic N).subset fun n hn ↦ by simpa using hn)
    have hmem : x '' (Ioi N ∩ A) ∈ Filter.map x (Filter.cofinite ⊓ 𝓟 A) :=
      Filter.image_mem_map (Filter.inter_mem (Filter.mem_inf_of_left hIoi)
        (Filter.mem_inf_of_right (Filter.mem_principal_self A)))
    obtain ⟨_, hK, n, ⟨hnN, hnA⟩, rfl⟩ := clusterPt_iff_nonempty.1 hy₀ hK₀nhds hmem
    exact ⟨n, ⟨hnA, hK⟩, hnN⟩
  have hRinf : R.Infinite := by
    refine infinite_of_forall_exists_gt fun N ↦ ?_
    have hIoi : Ioi N ∈ (Filter.cofinite : Filter ℕ) :=
      Filter.mem_cofinite.2 ((finite_Iic N).subset fun n hn ↦ by simpa using hn)
    have hmem : x '' (Ioi N ∩ A) ∈ Filter.map x (Filter.cofinite ⊓ 𝓟 A) :=
      Filter.image_mem_map (Filter.inter_mem (Filter.mem_inf_of_left hIoi)
        (Filter.mem_inf_of_right (Filter.mem_principal_self A)))
    obtain ⟨_, hK, n, ⟨hnN, hnA⟩, rfl⟩ := clusterPt_iff_nonempty.1 hy₁ hK₁nhds hmem
    exact ⟨n, ⟨hnA, hK⟩, hnN⟩
  have hdisjLR : Disjoint L R :=
    disjoint_left.2 fun n hnL hnR ↦ disjoint_left.1 hdisjK hnL.2 hnR.2
  have hAL : R ⊆ A \ L := fun n hnR ↦ ⟨hnR.1, fun hnL ↦ disjoint_left.1 hdisjLR hnL hnR⟩
  have hAR : L ⊆ A \ R := fun n hnL ↦ ⟨hnL.1, fun hnR ↦ disjoint_left.1 hdisjLR hnL hnR⟩
  have hclL : seqClust x L ⊆ K₀ :=
    (seqClust_subset_closure x L).trans
      (closure_minimal (by rintro _ ⟨n, hn, rfl⟩; exact hn.2) hK₀c)
  have hclR : seqClust x R ⊆ K₁ :=
    (seqClust_subset_closure x R).trans
      (closure_minimal (by rintro _ ⟨n, hn, rfl⟩; exact hn.2) hK₁c)
  exact ⟨L, R, fun _ h ↦ h.1, fun _ h ↦ h.1, hLinf, hRinf, hRinf.mono hAL, hLinf.mono hAR,
    hdisjK.mono hclL hclR⟩

private theorem infinite_sdiff_of_almostSubset_right {A B C : Set ℕ}
    (hBC : C ⊆* B) (hAB : (A \ B).Infinite) : (A \ C).Infinite := by
  intro hfin
  apply hAB
  refine (hfin.union hBC).subset fun n ⟨hnA, hnB⟩ ↦ ?_
  by_cases hnC : n ∈ C
  · exact Or.inr ⟨hnC, hnB⟩
  · exact Or.inl ⟨hnA, hnC⟩

private theorem mk_Iio_towerLength_lt (α : TopologyByExample.towerLength.ToType) :
    #(Iio α) < TopologyByExample.towerNumber := by
  let e : Iio α ≃ (TopologyByExample.towerOrd α).ToType :=
    { toFun := fun β ↦ Ordinal.ToType.mk ⟨TopologyByExample.towerOrd β.val,
        TopologyByExample.towerOrd_lt_towerOrd.2 β.property⟩
      invFun := fun t ↦ ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm t).val,
          (Ordinal.ToType.mk.symm t).property.trans
            (TopologyByExample.towerOrd_lt_towerLength α)⟩,
        TopologyByExample.towerOrd_lt_towerOrd.1 <| by
          rw [TopologyByExample.towerOrd_mk]
          exact (Ordinal.ToType.mk.symm t).property⟩
      left_inv := fun β ↦ by
        apply Subtype.ext
        apply TopologyByExample.towerOrd_injective
        simp
      right_inv := fun t ↦ by
        apply Ordinal.ToType.mk.symm.injective
        apply Subtype.ext
        simp }
  have hmk : #(Iio α) = (TopologyByExample.towerOrd α).card := by
    rw [Cardinal.mk_congr e, Cardinal.mk_toType]
  rw [hmk]
  have hlt : TopologyByExample.towerOrd α < Cardinal.ord TopologyByExample.towerNumber := by
    rw [TopologyByExample.ord_towerNumber]
    exact TopologyByExample.towerOrd_lt_towerLength α
  exact Cardinal.lt_ord.1 hlt

/-- Transfinite binary tree of infinite subsets of `ℕ` indexed by `towerLength.ToType`:
strictly almost-decreasing along every branch, depending only on strict prefixes, and splitting
into subsets with disjoint cluster sets at every successor stage. -/
private theorem exists_boothTree [CompactSpace X] [T2Space X] {x : ℕ → X}
    (hno : ¬∃ (φ : ℕ → ℕ) (l : X), StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 l)) :
    ∃ A : TopologyByExample.towerLength.ToType →
        (TopologyByExample.towerLength.ToType → Bool) → Set ℕ,
      (∀ α f, (A α f).Infinite) ∧
      (∀ α f g, (∀ γ < α, f γ = g γ) → A α f = A α g) ∧
      (∀ α β f, β < α → A α f ⊆* A β f) ∧
      (∀ β f g, (∀ γ < β, f γ = g γ) → f β ≠ g β →
        ∃ α, β < α ∧ Disjoint (seqClust x (A α f)) (seqClust x (A α g))) := by
  classical
  let T := TopologyByExample.towerLength.ToType
  let : OrderBot T := WellFoundedLT.toOrderBot T
  let : SuccOrder T := SuccOrder.ofLinearWellFoundedLT T
  let restrictBool (α : T) (f : T → Bool) : T → Bool := fun γ ↦ if γ < α then f γ else false
  let splitL (S : Set ℕ) : Set ℕ :=
    if h : S.Infinite then (exists_split_seqClust hno h).choose else ∅
  let splitR (S : Set ℕ) : Set ℕ :=
    if h : S.Infinite then (exists_split_seqClust hno h).choose_spec.choose else ∅
  have hsplit (S : Set ℕ) (hS : S.Infinite) :
      splitL S ⊆ S ∧ splitR S ⊆ S ∧ (splitL S).Infinite ∧ (splitR S).Infinite ∧
        (S \ splitL S).Infinite ∧ (S \ splitR S).Infinite ∧
        Disjoint (seqClust x (splitL S)) (seqClust x (splitR S)) := by
    simp only [splitL, splitR, hS, ↓reduceDIte]
    exact (exists_split_seqClust hno hS).choose_spec.choose_spec
  let stepA (α : T) (prev : ∀ β < α, (T → Bool) → Set ℕ) (f : T → Bool) : Set ℕ :=
    let f' := restrictBool α f
    if hbot : α = ⊥ then
      Set.univ
    else if hlim : IsSuccLimit α then
      if hex : ∃ P : Set ℕ, P.Infinite ∧ ∀ β (hβ : β < α), P ⊆* prev β hβ f' then
        hex.choose
      else
        ∅
    else
      have hsucc : ∃ β, β < α ∧ Order.succ β = α := by
        have hnotpre : ¬IsSuccPrelimit α := fun hp ↦
          hlim ⟨not_isMin_of_lt (bot_lt_iff_ne_bot.2 hbot), hp⟩
        rw [isSuccPrelimit_iff_succ_lt] at hnotpre
        push Not at hnotpre
        obtain ⟨β, hβα, hαβ⟩ := hnotpre
        exact ⟨β, hβα, le_antisymm (Order.succ_le_of_lt hβα) hαβ⟩
      let β := hsucc.choose
      have hβ : β < α := hsucc.choose_spec.1
      if f' β then splitR (prev β hβ f') else splitL (prev β hβ f')
  let A : T → (T → Bool) → Set ℕ := wellFounded_lt.fix stepA
  have hA_eq (α : T) (f : T → Bool) : A α f = stepA α (fun β _ ↦ A β) f := by
    change wellFounded_lt.fix stepA α f = _
    rw [WellFounded.fix_eq]
  have hA_restr (α : T) (f g : T → Bool) (heq : ∀ γ < α, f γ = g γ) : A α f = A α g := by
    have hrf : restrictBool α f = restrictBool α g := by
      funext γ
      by_cases hγ : γ < α <;> simp [restrictBool, hγ, heq]
    rw [hA_eq α f, hA_eq α g]
    dsimp only [stepA]
    rw [hrf]
  have hA_inv (α : T) (f : T → Bool) :
      (A α f).Infinite ∧
        ∀ β < α, A α f ⊆* A β f ∧ (A β f \ A α f).Infinite := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      by_cases hbot : α = ⊥
      · subst hbot
        have heq : A ⊥ f = Set.univ := by
          rw [hA_eq ⊥ f]; simp [stepA]
        exact ⟨heq ▸ infinite_univ, fun _ h ↦ (not_lt_bot h).elim⟩
      · by_cases hlim : IsSuccLimit α
        · let f' := restrictBool α f
          have hf'_eq (β : T) (hβ : β < α) : A β f' = A β f :=
            hA_restr β f' f fun γ hγ ↦ by simp [f', restrictBool, hγ.trans hβ]
          have hex : ∃ P : Set ℕ, P.Infinite ∧ ∀ β (hβ : β < α), P ⊆* A β (restrictBool α f) := by
            by_contra hnoP
            have hTow : IsTower (fun β : Iio α ↦ A β.val (restrictBool α f)) :=
              ⟨fun β ↦ hf'_eq β.val β.property ▸ (ih β.val β.property).1,
               fun β γ hle ↦ by
                 rcases hle.eq_or_lt with rfl | hlt
                 · exact .rfl
                 · rw [hf'_eq β.val β.property, hf'_eq γ.val γ.property]
                   exact ((ih γ.val γ.property).2 β.val hlt).1,
               fun β γ hlt ↦ by
                 rw [hf'_eq β.val β.property, hf'_eq γ.val γ.property]
                 exact ((ih γ.val γ.property).2 β.val hlt).2,
               fun S hS ↦ by
                 by_contra! H
                 exact hnoP ⟨S, hS, fun β hβ ↦ H ⟨β, hβ⟩⟩⟩
            exact (mk_Iio_towerLength_lt α).not_ge (TopologyByExample.towerNumber_le_mk hTow)
          have heq : A α f = hex.choose := by
            rw [hA_eq α f]
            simp only [stepA, hbot, ↓reduceDIte, hlim, hex]
          have hPinf : hex.choose.Infinite := hex.choose_spec.1
          have hPsub : ∀ β < α, hex.choose ⊆* A β f := fun β hβ ↦
            hf'_eq β hβ ▸ hex.choose_spec.2 β hβ
          refine ⟨heq ▸ hPinf, fun β hβ ↦ ⟨heq ▸ hPsub β hβ, ?_⟩⟩
          rw [heq]
          have hsβ : Order.succ β < α := hlim.succ_lt hβ
          have hltβ : β < Order.succ β := Order.lt_succ_of_not_isMax (not_isMax β)
          exact infinite_sdiff_of_almostSubset_right (hPsub (Order.succ β) hsβ)
            ((ih (Order.succ β) hsβ).2 β hltβ).2
        · have hsucc : ∃ β, β < α ∧ Order.succ β = α := by
            have hnotpre : ¬IsSuccPrelimit α := fun hp ↦
              hlim ⟨not_isMin_of_lt (bot_lt_iff_ne_bot.2 hbot), hp⟩
            rw [isSuccPrelimit_iff_succ_lt] at hnotpre
            push Not at hnotpre
            obtain ⟨β, hβα, hαβ⟩ := hnotpre
            exact ⟨β, hβα, le_antisymm (Order.succ_le_of_lt hβα) hαβ⟩
          set β := hsucc.choose
          have hβα : β < α := hsucc.choose_spec.1
          have hsuccβ : Order.succ β = α := hsucc.choose_spec.2
          let f' := restrictBool α f
          have hf'_β : A β f' = A β f :=
            hA_restr β f' f fun γ hγ ↦ by simp [f', restrictBool, hγ.trans hβα]
          have heq : A α f = if f β then splitR (A β f) else splitL (A β f) := by
            rw [hA_eq α f]
            simp only [stepA, hbot, ↓reduceDIte, hlim]
            change (if restrictBool α f β then splitR (A β (restrictBool α f))
              else splitL (A β (restrictBool α f))) = _
            rw [hf'_β]
            simp [restrictBool, hβα]
          have hsp := hsplit (A β f) (ih β hβα).1
          have hstep : A α f ⊆ A β f ∧ (A α f).Infinite ∧ (A β f \ A α f).Infinite := by
            rw [heq]
            split_ifs
            · exact ⟨hsp.2.1, hsp.2.2.2.1, hsp.2.2.2.2.2.1⟩
            · exact ⟨hsp.1, hsp.2.2.1, hsp.2.2.2.2.1⟩
          refine ⟨hstep.2.1, fun γ hγα ↦ ?_⟩
          have hγβ : γ ≤ β := Order.lt_succ_iff.1 (hsuccβ.symm ▸ hγα)
          rcases hγβ.eq_or_lt with rfl | hlt
          · exact ⟨almostSubset_of_subset hstep.1, hstep.2.2⟩
          · have hβγ := (ih β hβα).2 γ hlt
            exact ⟨(almostSubset_of_subset hstep.1).trans hβγ.1,
              hβγ.1.infinite_sdiff hstep.2.2⟩
  have hA_succ (β : T) (f : T → Bool) :
      A (Order.succ β) f = if f β then splitR (A β f) else splitL (A β f) := by
    have hlt : β < Order.succ β := Order.lt_succ_of_not_isMax (not_isMax β)
    have hbot : Order.succ β ≠ ⊥ := (bot_le.trans_lt hlt).ne'
    have hlim : ¬IsSuccLimit (Order.succ β) := fun hl ↦ (hl.succ_lt hlt).false
    have hsucc : ∃ γ, γ < Order.succ β ∧ Order.succ γ = Order.succ β := ⟨β, hlt, rfl⟩
    have hch : hsucc.choose = β := Order.succ_injective hsucc.choose_spec.2
    rw [hA_eq (Order.succ β) f]
    simp only [stepA, hbot, ↓reduceDIte, hlim]
    change (if restrictBool (Order.succ β) f hsucc.choose then
        splitR (A hsucc.choose (restrictBool (Order.succ β) f))
      else splitL (A hsucc.choose (restrictBool (Order.succ β) f))) = _
    rw [hch]
    have hrf : A β (restrictBool (Order.succ β) f) = A β f :=
      hA_restr β _ f fun γ hγ ↦ by simp [restrictBool, hγ.trans hlt]
    rw [hrf]
    simp [restrictBool, hlt]
  refine ⟨A, fun α f ↦ (hA_inv α f).1, hA_restr, fun α β f hβα ↦ ((hA_inv α f).2 β hβα).1,
    fun β f g hmin hne ↦ ?_⟩
  refine ⟨Order.succ β, Order.lt_succ_of_not_isMax (not_isMax β), ?_⟩
  have hAeq : A β f = A β g := hA_restr β f g hmin
  have hsp := hsplit (A β f) (hA_inv β f).1
  rw [hA_succ β f, hA_succ β g, ← hAeq]
  cases hfβ : f β <;> cases hgβ : g β
  · exact (hne (hfβ.trans hgβ.symm)).elim
  · simpa [hfβ, hgβ] using hsp.2.2.2.2.2.2
  · simpa [hfβ, hgβ] using hsp.2.2.2.2.2.2.symm
  · exact (hne (hfβ.trans hgβ.symm)).elim

/-- **Booth's theorem (universe-polymorphic, without injectivity)** (ZFC): in a compact Hausdorff
space, if `x : ℕ → X` has no convergent subsequence, then `2 ^ 𝔱 ≤ #(closure (range x))`. -/
theorem booth_card_closure_ge_two_pow_towerNumber_lift [CompactSpace X] [T2Space X] {x : ℕ → X}
    (hno : ¬∃ (φ : ℕ → ℕ) (l : X), StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 l)) :
    Cardinal.lift.{u, 0} ((2 : Cardinal.{0}) ^ TopologyByExample.towerNumber) ≤
      #(closure (range x)) := by
  classical
  let T := TopologyByExample.towerLength.ToType
  let : OrderBot T := WellFoundedLT.toOrderBot T
  obtain ⟨A, hA_inf, -, hA_sub, hA_disj⟩ := exists_boothTree hno
  -- Each branch `f : T → Bool` gives a point in `⋂ α, seqClust x (A α f) ⊆ closure (range x)`.
  have hbranch (f : T → Bool) : (⋂ α : T, seqClust x (A α f)).Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun α ↦ seqClust x (A α f)) ?_
      (fun α ↦ seqClust_nonempty x (hA_inf α f))
      (fun α ↦ (seqClust_isClosed x (A α f)).isCompact)
      (fun α ↦ seqClust_isClosed x (A α f))
    intro α β
    refine ⟨max α β, ?_, ?_⟩
    · rcases le_total α β with hle | hle
      · rw [max_eq_right hle]
        rcases hle.eq_or_lt with rfl | hlt
        · exact Subset.rfl
        · exact seqClust_mono_almostSubset x (hA_sub β α f hlt)
      · rw [max_eq_left hle]
    · rcases le_total α β with hle | hle
      · rw [max_eq_right hle]
      · rw [max_eq_left hle]
        rcases hle.eq_or_lt with rfl | hlt
        · exact Subset.rfl
        · exact seqClust_mono_almostSubset x (hA_sub α β f hlt)
  let pickY (f : T → Bool) : closure (range x) :=
    ⟨(hbranch f).choose,
      (seqClust_subset_closure x (A ⊥ f)).trans (closure_mono (image_subset_range x _))
        (mem_iInter.1 (hbranch f).choose_spec ⊥)⟩
  have hpickY_inj : Injective pickY := by
    intro f g hfg
    by_contra hne
    have hdiff : {γ : T | f γ ≠ g γ}.Nonempty := by
      by_contra hempty
      apply hne
      funext γ
      by_contra hγ
      exact hempty ⟨γ, hγ⟩
    let β : T := wellFounded_lt.min {γ : T | f γ ≠ g γ} hdiff
    have hβne : f β ≠ g β := wellFounded_lt.min_mem _ hdiff
    have hβmin : ∀ γ < β, f γ = g γ := fun γ hγ ↦ by
      by_contra hneγ
      exact wellFounded_lt.not_lt_min _ hneγ hγ
    obtain ⟨α, -, hdisj⟩ := hA_disj β f g hβmin hβne
    have hyf : (pickY f).val ∈ seqClust x (A α f) := mem_iInter.1 (hbranch f).choose_spec α
    have hyg : (pickY g).val ∈ seqClust x (A α g) := mem_iInter.1 (hbranch g).choose_spec α
    exact disjoint_left.1 hdisj hyf (congrArg Subtype.val hfg ▸ hyg)
  have hcard_fn : #(T → Bool) = (2 : Cardinal.{0}) ^ TopologyByExample.towerNumber := by
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, TopologyByExample.mk_toType_towerLength,
      Cardinal.lift_id, Cardinal.lift_id]
  have hlift : Cardinal.lift.{u, 0} #(T → Bool) ≤ #(closure (range x)) := by
    have hinj : Injective (fun f : ULift.{u, 0} (T → Bool) ↦ pickY f.down) :=
      fun _ _ h ↦ ULift.ext (hpickY_inj h)
    calc
      Cardinal.lift.{u, 0} #(T → Bool) = #(ULift.{u, 0} (T → Bool)) := (Cardinal.mk_uLift _).symm
      _ ≤ #(closure (range x)) := Cardinal.mk_le_of_injective hinj
  rwa [hcard_fn] at hlift

/-- **Booth's theorem** (ZFC): in a compact Hausdorff space `X : Type`, if `x : ℕ → X` is injective
with no convergent subsequence, then `2 ^ 𝔱 ≤ #(closure (range x))`. -/
theorem booth_card_closure_ge_two_pow_towerNumber {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] {x : ℕ → X} (_hx : Injective x)
    (hno : ¬∃ (φ : ℕ → ℕ) (l : X), StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 l)) :
    (2 : Cardinal.{0}) ^ TopologyByExample.towerNumber ≤ #(closure (range x)) := by
  simpa only [Cardinal.lift_id] using booth_card_closure_ge_two_pow_towerNumber_lift hno

end Booth

/-! ### Sequential compactness and sequentiality bridges (ZFC) -/

/-- **Ismail–Nyikos + Booth bridge** (ZFC): if `X` is a compact Hausdorff `C`-closed space and
`𝔱 = 𝔠`, then `X` is sequentially compact. -/
theorem seqCompactSpace_of_isCClosed_towerNumber_eq_continuum {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hC : IsCClosed X)
    (ht : TopologyByExample.towerNumber = Cardinal.continuum.{0}) :
    SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  by_contra hno
  have hno' : ¬∃ (φ : ℕ → ℕ) (l : X), StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 l) := by
    rintro ⟨φ, l, hφ, hlim⟩
    exact hno ⟨l, mem_univ l, φ, hφ, hlim⟩
  have hlow := booth_card_closure_ge_two_pow_towerNumber_lift hno'
  rw [ht, Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] at hlow
  have hhigh := ismail_nyikos_card_closure_countable_le_continuum hC (countable_range x)
  exact (Cardinal.cantor (𝔠 : Cardinal.{u})).not_ge (hlow.trans hhigh)

/-- **Sequential compactness + `C`-closedness implies sequentiality** (ZFC): every sequentially
closed subset of a sequentially compact space is sequentially compact, hence countably compact,
hence closed by `C`-closedness. -/
theorem sequentialSpace_of_isCClosed_seqCompactSpace {X : Type u} [TopologicalSpace X]
    [SeqCompactSpace X] (hC : IsCClosed X) :
    SequentialSpace X := by
  refine ⟨fun A hA ↦ hC A ?_⟩
  refine IsSeqCompact.isCountablyCompact fun u hu ↦ ?_
  obtain ⟨a, -, φ, hφ, hlim⟩ := isSeqCompact_univ (x := u) (fun _ ↦ mem_univ _)
  exact ⟨a, hA (fun n ↦ hu (φ n)) hlim, φ, hφ, hlim⟩

/-- A point has local character at most `ℵ₀` if and only if its neighbourhood filter is countably
generated. -/
theorem localCharacter_le_aleph0_iff_isCountablyGenerated {X : Type u} [TopologicalSpace X]
    (x : X) :
    CardinalFunctions.localCharacter x ≤ (ℵ₀ : Cardinal.{u}) ↔ (𝓝 x).IsCountablyGenerated := by
  constructor
  · intro h
    obtain ⟨B, hB, hcard⟩ := CardinalFunctions.localCharacter_le_iff.1 h
    have hBc : B.Countable := Cardinal.le_aleph0_iff_set_countable.1 hcard
    exact Filter.HasCountableBasis.isCountablyGenerated
      ⟨CardinalFunctions.isLocalBase_iff_hasBasis.1 hB, hBc⟩
  · intro h
    obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 x)
    have hB : CardinalFunctions.IsLocalBase x (range u) := by
      refine ⟨?_, ?_⟩
      · rintro _ ⟨n, rfl⟩
        exact hu.mem n
      · intro U hU
        obtain ⟨n, hn⟩ := hu.mem_iff.1 hU
        exact ⟨u n, mem_range_self n, hn⟩
    have hcnt : (range u).Countable := countable_range u
    exact hB.localCharacter_le.trans (Cardinal.le_aleph0_iff_set_countable.2 hcnt)

/-- **Balogh / Ismail–Nyikos Bridge 2** (ZFC): if `X` is a compact Hausdorff `C`-closed space such
that every nonempty closed subspace `F ⊆ X` contains a point of countable character in `F`, then
`X` is sequential. -/
theorem sequentialSpace_of_dichotomy_and_countableCharacter {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hC : IsCClosed X)
    (hchar : ∀ F : Set X, IsClosed F → F.Nonempty → ∃ x : F, (𝓝 x).IsCountablyGenerated) :
    SequentialSpace X := by
  classical
  refine ⟨fun Y hY ↦ ?_⟩
  by_contra hnotClosed
  have hnotCC : ¬IsCountablyCompact Y := fun hcc ↦ hnotClosed (hC Y hcc)
  rw [isCountablyCompact_iff_infinite_subset_has_accPt] at hnotCC
  push Not at hnotCC
  obtain ⟨B, hBY, hBinf, hBno⟩ := hnotCC
  -- Extract a countably infinite subset `E ⊆ B ⊆ Y` with no accumulation points in `Y`.
  let emb := hBinf.natEmbedding
  let E : Set X := range (fun n ↦ (emb n).val)
  have hEB : E ⊆ B := by rintro _ ⟨n, rfl⟩; exact (emb n).property
  have hEY : E ⊆ Y := hEB.trans hBY
  have hEcnt : E.Countable := countable_range _
  have hEinf : E.Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp emb.injective)
  have hEno : ∀ y ∈ Y, ¬AccPt y (𝓟 E) := fun y hy hacc ↦
    hBno y hy (hacc.mono (principal_mono.2 hEB))
  -- Set `K = closure E` and `F = K \ E`.
  let K : Set X := closure E
  let F : Set X := K \ E
  have hKclosed : IsClosed K := isClosed_closure
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKclosed.isCompact
  -- Every point of `E` is isolated in `K`, so `F = K \ E` is closed in `X`.
  have hFclosed : IsClosed F := by
    have hEopenK : IsOpen ({p : K | p.val ∈ E}) := by
      rw [isOpen_iff_forall_mem_open]
      rintro ⟨e, heK⟩ heE
      have heE' : e ∈ E := heE
      have hnotAcc : ¬AccPt e (𝓟 E) := hEno e (hEY heE')
      have heNotCl : e ∉ closure (E \ {e}) := by
        intro hcl
        apply hnotAcc
        rw [accPt_iff_clusterPt, inf_principal, inter_comm, ← Set.sdiff_eq,
          ← mem_closure_iff_clusterPt]
        exact hcl
      let U : Set X := (closure (E \ {e}))ᶜ
      have hUo : IsOpen U := isClosed_closure.isOpen_compl
      refine ⟨Subtype.val ⁻¹' U, ?_, hUo.preimage continuous_subtypeVal, heNotCl⟩
      rintro ⟨z, hzK⟩ hzU
      have hzK' : z ∈ closure ({e} ∪ (E \ {e})) := by
        rwa [show ({e} ∪ (E \ {e})) = E by ext w; by_cases hw : w = e <;> simp [hw, heE']]
      rw [closure_union, closure_singleton] at hzK'
      rcases hzK' with (rfl : z = e) | hzcl
      · exact heE'
      · exact (hzU hzcl).elim
    have hFsubK : {p : K | p.val ∈ F} = ({p : K | p.val ∈ E})ᶜ := by
      ext ⟨z, hzK⟩
      simp [F]
    have hFclK : IsClosed {p : K | p.val ∈ F} := hFsubK ▸ hEopenK.isClosed_compl
    have hFimg : Subtype.val '' {p : K | p.val ∈ F} = F := by
      ext z
      simp only [mem_image, mem_ofPred_eq, Subtype.exists, exists_and_right, exists_eq_right]
      exact ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨h.1, h⟩⟩
    rw [← hFimg]
    exact hKclosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.1 hFclK
  -- `F ∩ Y = ∅`: every point of `K \ E` is an accumulation point of `E`, hence outside `Y`.
  have hFdisjY : ∀ z ∈ F, z ∉ Y := by
    intro z ⟨hzK, hzE⟩ hzY
    apply hEno z hzY
    rw [accPt_iff_clusterPt, inf_principal, inter_comm, ← Set.sdiff_eq,
      ← mem_closure_iff_clusterPt, Set.sdiff_singleton_eq_self hzE]
    exact hzK
  -- `F` is nonempty since `E` is infinite in the compact space `X`.
  have hFne : F.Nonempty := by
    obtain ⟨z, -, hzAcc⟩ :=
      isCompact_univ.isCountablyCompact.exists_accPt_of_infinite (subset_univ E) hEinf
    have hzK : z ∈ K := mem_closure_iff_clusterPt.2 (hzAcc.clusterPt)
    have hzNotY : z ∉ Y := fun hzY ↦ hEno z hzY hzAcc
    exact ⟨z, hzK, fun hzE ↦ hzNotY (hEY hzE)⟩
  -- Pick `q ∈ F` with countable character in `F`.
  obtain ⟨⟨q, hqF⟩, hqF_cg⟩ := hchar F hFclosed hFne
  have hqK : q ∈ K := hqF.1
  -- Extract a countable family of open sets `W n` in `X` cutting out `{q}` inside `F`.
  obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 (⟨q, hqF⟩ : F))
  have hW_ex : ∀ n : ℕ, ∃ W : Set X, IsOpen W ∧ q ∈ W ∧ Subtype.val ⁻¹' W ⊆ u n := fun n ↦ by
    obtain ⟨V, hVu, hVo, hqV⟩ := mem_nhds_iff.1 (hu.mem n)
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hVo
    exact ⟨W, hWo, hqV, hVu⟩
  choose W hWo hqW hWu using hW_ex
  -- Express `{⟨q, hqK⟩}` in `K` as a countable intersection of open sets in `K`.
  let ι : Type u := ULift.{u, 0} (ℕ ⊕ ℕ)
  let O : ι → Set K := fun i ↦
    match i.down with
    | Sum.inl n => Subtype.val ⁻¹' (W n)
    | Sum.inr n => ({⟨(emb n).val, subset_closure ⟨n, rfl⟩⟩} : Set K)ᶜ
  have hOo : ∀ i : ι, IsOpen (O i) := fun i ↦ by
    rcases i with ⟨n | n⟩
    · exact (hWo n).preimage continuous_subtypeVal
    · exact isClosed_singleton.isOpen_compl
  have hOeq : ⋂ i : ι, O i = {⟨q, hqK⟩} := by
    ext ⟨z, hzK⟩
    simp only [mem_iInter, mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · intro hz
      have hzNotE : z ∉ E := by
        rintro ⟨n, rfl⟩
        have h := hz (ULift.up (Sum.inr n))
        simp [O] at h
      have hzF : z ∈ F := ⟨hzK, hzNotE⟩
      by_contra hzq
      have hneF : (⟨z, hzF⟩ : F) ≠ ⟨q, hqF⟩ := fun h ↦ hzq (congrArg Subtype.val h)
      have hnhds : ({⟨z, hzF⟩} : Set F)ᶜ ∈ 𝓝 (⟨q, hqF⟩ : F) :=
        isClosed_singleton.isOpen_compl.mem_nhds hneF.symm
      obtain ⟨n, hn⟩ := hu.mem_iff.1 hnhds
      have hzn : (⟨z, hzF⟩ : F) ∈ u n := hWu n (hz (ULift.up (Sum.inl n)))
      exact hn hzn rfl
    · rintro rfl ⟨n | n⟩
      · exact hqW n
      · intro h
        exact hqF.2 ⟨n, (congrArg Subtype.val h).symm⟩
  have hι_card : #ι ≤ (ℵ₀ : Cardinal.{u}) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_sum, Cardinal.mk_nat, Cardinal.lift_id,
      Cardinal.add_eq_self le_rfl, Cardinal.lift_aleph0]
  have hqK_char : CardinalFunctions.localCharacter (⟨q, hqK⟩ : K) ≤ (ℵ₀ : Cardinal.{u}) :=
    CardinalFunctions.localCharacter_le_of_iInter_eq_singleton le_rfl hι_card O hOo hOeq
  have hqK_cg : (𝓝 (⟨q, hqK⟩ : K)).IsCountablyGenerated :=
    (localCharacter_le_aleph0_iff_isCountablyGenerated _).1 hqK_char
  -- Build a sequence in `E ⊆ Y` converging to `q` in `K` (hence in `X`), contradicting `q ∉ Y`.
  obtain ⟨v, hv⟩ := Filter.exists_antitone_basis (𝓝 (⟨q, hqK⟩ : K))
  have hseq_ex : ∀ n : ℕ, ∃ e : X, ∃ he : e ∈ E, (⟨e, subset_closure he⟩ : K) ∈ v n := fun n ↦ by
    obtain ⟨V, hVv, hVo, hqV⟩ := mem_nhds_iff.1 (hv.mem n)
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.1 hVo
    obtain ⟨e, heU, heE⟩ := mem_closure_iff.1 hqK U hUo hqV
    exact ⟨e, heE, hVv heU⟩
  choose seq hseqE hseqV using hseq_ex
  have hseq_tendstoK : Tendsto (fun n ↦ (⟨seq n, subset_closure (hseqE n)⟩ : K)) atTop
      (𝓝 (⟨q, hqK⟩ : K)) :=
    hv.tendsto_right_iff.2 fun n _ ↦ eventually_atTop.2 ⟨n, fun m hm ↦ hv.antitone hm (hseqV m)⟩
  have hseq_tendsto : Tendsto seq atTop (𝓝 q) :=
    continuous_subtypeVal.continuousAt.tendsto.comp hseq_tendstoK
  have hqY : q ∈ Y := hY (fun n ↦ hEY (hseqE n)) hseq_tendsto
  exact hFdisjY q hqF hqY

/-- Companion to `sequentialSpace_of_dichotomy_and_countableCharacter` stated in terms of
`TopologyByExample.CardinalFunctions.localCharacter`. -/
theorem sequentialSpace_of_isCClosed_exists_localCharacter_le_aleph0 {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] (hC : IsCClosed X)
    (hchar : ∀ F : Set X, IsClosed F → F.Nonempty →
      ∃ x : F, CardinalFunctions.localCharacter x ≤ (ℵ₀ : Cardinal.{u})) :
    SequentialSpace X :=
  sequentialSpace_of_dichotomy_and_countableCharacter hC fun F hFc hFne ↦
    let ⟨x, hx⟩ := hchar F hFc hFne
    ⟨x, (localCharacter_le_aleph0_iff_isCountablyGenerated x).1 hx⟩

end TopologyByExample.CompactHausdorff

end

end _Consolidated_003

-- Source: TopologyByExample.Axioms.PseudoIntersectionAlephOne
section _Consolidated_004

/-!
# Pseudo-intersections of families of size `ℵ₁` under `MA(ℵ₁)`

A family of subsets of `ℕ` with the strong finite intersection property (every finite
subfamily has infinite intersection) has an infinite pseudo-intersection as soon as Martin's
axiom for `σ`-centred posets holds at an infinite cardinal bounding the size of the family. The
forcing is the usual one: a condition is a finite set of natural numbers together with a finite
subfamily, and a stronger condition may add only numbers that lie in every member of the
subfamily.

In terms of the pseudo-intersection number `𝔭`, this says that `MA(ℵ₁)` gives `ℵ₁ < 𝔭`: every
family of at most `ℵ₁` sets with the strong finite intersection property has an infinite
pseudo-intersection (Booth's lemma for families of size `ℵ₁`).

## Main results

* `TopologyByExample.CardinalCharacteristics.hasPseudoIntersection_of_maSigmaCentred`:
  `MA_κ(σ-centred)`, for infinite `κ`, gives pseudo-intersections of families of size `≤ κ`.
* `TopologyByExample.CardinalCharacteristics.hasPseudoIntersection_of_maAlephOne`: the case
  `κ = ℵ₁`, from `MA(ℵ₁)`.
* `TopologyByExample.CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne`:
  `MA(ℵ₁)` implies `ℵ₁ < 𝔭`.
* `TopologyByExample.CardinalCharacteristics.hasPseudoIntersection_of_mk_lt`: below `𝔭`, every
  family with the strong finite intersection property has an infinite pseudo-intersection.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.CardinalCharacteristics

open TopologyByExample.SetTheory

/-- Conditions of the forcing adding a pseudo-intersection of `F`: a finite set of natural
numbers and a finite subfamily of `F`. -/
private structure PseudoCond (F : Set (Set ℕ)) where
  s : Finset ℕ
  E : Finset ↥F

/-- A condition `q` extends `p` when it adds only numbers lying in every set of `p`'s
subfamily. -/
private instance instPreorderPseudoCond (F : Set (Set ℕ)) : Preorder (PseudoCond F) where
  le p q := p.s ⊆ q.s ∧ p.E ⊆ q.E ∧ ∀ n ∈ q.s, n ∉ p.s → ∀ x ∈ p.E, n ∈ (x : Set ℕ)
  le_refl _ := ⟨subset_rfl, subset_rfl, fun _ hn hn' ↦ absurd hn hn'⟩
  le_trans _ q _ h1 h2 :=
    ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun n hn hnp x hx ↦ by
      by_cases hnq : n ∈ q.s
      · exact h1.2.2 n hnq hnp x hx
      · exact h2.2.2 n hn hnq x (h1.2.1 hx)⟩

private instance instNonemptyPseudoCond (F : Set (Set ℕ)) : Nonempty (PseudoCond F) :=
  ⟨⟨∅, ∅⟩⟩

/-- The dense set of conditions mentioning `x` and having more than `n` numbers. -/
private def pseudoDense (F : Set (Set ℕ)) (x : ↥F) (n : ℕ) : Set (PseudoCond F) :=
  {p | x ∈ p.E ∧ n < p.s.card}

/-- The forcing is `σ`-centred: conditions with the same finite set are compatible. -/
private lemma pseudoCond_sigmaCentred (F : Set (Set ℕ)) : IsSigmaCentred (PseudoCond F) := by
  classical
  refine ⟨range (fun s : Finset ℕ ↦ {p : PseudoCond F | p.s = s}), countable_range _, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩ G hG
    have hqs : ∀ q ∈ G, q.s = s := fun q hq ↦ hG (Finset.mem_coe.2 hq)
    refine ⟨⟨s, G.biUnion (fun q ↦ q.E)⟩, fun q hq ↦ ⟨?_, Finset.subset_biUnion_of_mem _ hq, ?_⟩⟩
    · exact (hqs q hq).subset
    · intro m hm hmq _ _; exact (hmq (by rw [hqs q hq]; exact hm)).elim
  · exact eq_univ_of_forall fun p ↦ mem_sUnion.2 ⟨{q : PseudoCond F | q.s = p.s}, ⟨p.s, rfl⟩, rfl⟩

/-- **`MA_κ(σ-centred)` gives pseudo-intersections.** For an infinite cardinal `κ`, if Martin's
axiom for `σ`-centred posets holds at `κ`, then every family of at most `κ` subsets of `ℕ` with
the strong finite intersection property has an infinite pseudo-intersection. -/
theorem hasPseudoIntersection_of_maSigmaCentred {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (hMA : MartinsAxiomSigmaCentred κ) {F : Set (Set ℕ)} (hs : HasSFIP F) (hF : #F ≤ κ) :
    HasPseudoIntersection F := by
  classical
  rcases F.eq_empty_or_nonempty with rfl | ⟨x0, hx0⟩
  · exact ⟨univ, infinite_univ, by simp⟩
  let D : Set (Set (PseudoCond F)) := range (fun xn : ↥F × ℕ ↦ pseudoDense F xn.1 xn.2)
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨⟨x, n⟩, rfl⟩
    refine ⟨fun p q hpq hp ↦ ⟨hpq.2.1 hp.1, lt_of_lt_of_le hp.2 (Finset.card_le_card hpq.1)⟩,
      fun p ↦ ?_⟩
    have hA : (⋂ y ∈ p.E, (y : Set ℕ)).Infinite := by
      have h := hs (p.E.image Subtype.val) fun z hz ↦ by
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hz)
        exact y.property
      simpa [Finset.set_biInter_finset_image] using h
    obtain ⟨T, hT, hTcard⟩ := (hA.sdiff p.s.finite_toSet).exists_subset_card_eq (n + 1)
    refine ⟨⟨p.s ∪ T, insert x p.E⟩, ⟨Finset.mem_insert_self _ _, ?_⟩, Finset.subset_union_left,
      Finset.subset_insert _ _, fun m hm hmp y hy ↦ ?_⟩
    · have hle : T.card ≤ (p.s ∪ T).card := Finset.card_le_card Finset.subset_union_right
      exact Nat.lt_of_lt_of_le (Nat.lt_succ_self n)
        (by change n + 1 ≤ (p.s ∪ T).card; rw [← hTcard]; exact hle)
    · have hmT : m ∈ T := (Finset.mem_union.1 hm).resolve_left hmp
      exact mem_iInter₂.1 (hT (Finset.mem_coe.2 hmT)).1 y hy
  have hDcard : #D ≤ κ :=
    calc #D ≤ #(↥F × ℕ) := Cardinal.mk_range_le
      _ = #F * ℵ₀ := by simp [Cardinal.mk_prod]
      _ ≤ κ := Cardinal.mul_le_of_le hκ hF hκ
  obtain ⟨G, hGf, hmeet⟩ := hMA (PseudoCond F) (pseudoCond_sigmaCentred F) D hD hDcard
  refine ⟨{n | ∃ p ∈ G, n ∈ p.s}, ?_, fun x hx ↦ ?_⟩
  · refine infinite_of_forall_exists_gt fun a ↦ ?_
    obtain ⟨p, hpG, hpd⟩ := hmeet (pseudoDense F ⟨x0, hx0⟩ (a + 1)) ⟨(⟨x0, hx0⟩, a + 1), rfl⟩
    have hcardp : a + 1 < p.s.card := hpd.2
    by_contra hcon
    push Not at hcon
    have hsub : p.s ⊆ Finset.range (a + 1) := fun b hb ↦
      Finset.mem_range.2 (Nat.lt_succ_of_le (hcon b ⟨p, hpG, hb⟩))
    have := Finset.card_le_card hsub
    simp only [Finset.card_range] at this
    omega
  · obtain ⟨p, hpG, hpd⟩ := hmeet (pseudoDense F ⟨x, hx⟩ 0) ⟨(⟨x, hx⟩, 0), rfl⟩
    refine p.s.finite_toSet.subset fun n ⟨⟨r, hrG, hnr⟩, hnx⟩ ↦ ?_
    by_contra hnp
    obtain ⟨q, -, hpq, hrq⟩ := hGf.2.1 p hpG r hrG
    exact hnx (hpq.2.2 n (hrq.1 hnr) (fun h ↦ hnp (Finset.mem_coe.2 h)) ⟨x, hx⟩ hpd.1)

/-- **Booth's lemma for `ℵ₁` from `MA(ℵ₁)`.** Under `MA(ℵ₁)`, every family of at most `ℵ₁`
subsets of `ℕ` with the strong finite intersection property has an infinite
pseudo-intersection. -/
theorem hasPseudoIntersection_of_maAlephOne (hMA : MartinsAxiomKappa ℵ₁) {F : Set (Set ℕ)}
    (hs : HasSFIP F) (hF : #F ≤ ℵ₁) : HasPseudoIntersection F :=
  hasPseudoIntersection_of_maSigmaCentred (Cardinal.aleph0_le_aleph 1)
    (fun P _ _ hσ D hD hle ↦ hMA P (isSigmaCentred_ccc hσ) D hD hle) hs hF

/-- Every family of fewer than `𝔭` subsets of `ℕ` with the strong finite intersection property
has an infinite pseudo-intersection. -/
theorem hasPseudoIntersection_of_mk_lt {F : Set (Set ℕ)} (hs : HasSFIP F)
    (hF : #F < pseudoIntersectionNumber) : HasPseudoIntersection F := by
  by_contra hn
  exact (pseudoIntersectionNumber_le_of_witness hs hn).not_gt hF

/-- **`MA(ℵ₁)` implies `ℵ₁ < 𝔭`.** -/
theorem aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne (hMA : MartinsAxiomKappa ℵ₁) :
    ℵ₁ < pseudoIntersectionNumber := by
  obtain ⟨F, hs, hn, hF⟩ := pseudoIntersectionNumber_exists_witness
  by_contra hle
  exact hn (hasPseudoIntersection_of_maAlephOne hMA hs (hF ▸ not_lt.1 hle))

end TopologyByExample.CardinalCharacteristics

end

end _Consolidated_004
