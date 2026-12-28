/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.CountablyClosed.LargePower
public import TopologyByExample.Forcing.MartinAxiom.Formulas
public import TopologyByExample.Forcing.MartinAxiom.Models
public import TopologyByExample.Forcing.MartinAxiom.Sentences
public import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Forcing.Examples.StemForcing.Model
import TopologyByExample.Forcing.MartinAxiom.CentredModel
import TopologyByExample.Forcing.Random.Bounding
import TopologyByExample.Forcing.Random.BoundingTree
import TopologyByExample.Forcing.Random.ChainCondition
import TopologyByExample.Forcing.Random.Counting
import TopologyByExample.Forcing.Random.Definable
import TopologyByExample.Forcing.Random.Exhaustion
import TopologyByExample.Forcing.Random.Levels
import TopologyByExample.Forcing.Random.Merge
import TopologyByExample.Forcing.Random.Model
import TopologyByExample.Forcing.Random.Poset
import TopologyByExample.Forcing.Random.Pullback
import TopologyByExample.Forcing.Random.Reals
import TopologyByExample.Forcing.Random.Supports
import TopologyByExample.Forcing.Random.TreeMeasure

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
(see `TopologyByExample.Forcing.Certificates.Basic`).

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
    obtain ⟨M, hCH, -⟩ := exists_ctm_constructible_profile.{0}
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
    obtain ⟨M, hS1, -⟩ := exists_ctm_ch_centredMartin.{0}
    exact ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1⟩
  model_not := by
    obtain ⟨M, hNotS1, -⟩ := exists_ctm_martin_centredMartin.{0}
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
    obtain ⟨M, -, hPC, -⟩ := exists_ctm_ch_centredMartin.{0}
    exact ⟨M, satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr hPC⟩
  model_not := by
    obtain ⟨M, -, hNotPC, -⟩ := exists_ctm_cohen_centredMartin.{0}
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
            obtain ⟨M, -, -, -, -, -, -, -, -, hS1, hT1, -⟩ := exists_ctm_random_aleph2.{0}
            exact ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
              satisfies_towerNumberEqAleph1Sentence_iff.mpr hT1⟩))
        (by
          obtain ⟨M, -, -, -, -, -, -, -, hB1, hS1, hT1, -⟩ := exists_ctm_random_aleph2.{0}
          exact ⟨M, satisfies_boundingNumberEqAleph1Sentence_iff.mpr hB1,
            satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
            satisfies_towerNumberEqAleph1Sentence_iff.mpr hT1⟩))
      (by
        obtain ⟨M, -, -, -, -, -, -, hD1, hB1, hS1, hT1, -⟩ := exists_ctm_random_aleph2.{0}
        exact ⟨M, satisfies_dominatingNumberEqAleph1Sentence_iff.mpr hD1,
          satisfies_boundingNumberEqAleph1Sentence_iff.mpr hB1,
          satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
          satisfies_towerNumberEqAleph1Sentence_iff.mpr hT1⟩))
    (by
      obtain ⟨M, -, hC2, -, -, -, -, hD1, hB1, hS1, hT1, -⟩ := exists_ctm_random_aleph2.{0}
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
              exists_ctm_st_ma_sigma_centred.{0}
            exact ⟨M, satisfies_towerNumberEqContinuumSentence_iff.mpr hTC,
              fun hs => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp hs)⟩))
        (by
          obtain ⟨M, -, -, -, -, -, hPC, hTC, hNotB1, -⟩ :=
            exists_ctm_st_ma_sigma_centred.{0}
          exact ⟨M, satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr hPC,
            satisfies_towerNumberEqContinuumSentence_iff.mpr hTC,
            fun hs => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp hs)⟩))
      (by
        obtain ⟨M, -, -, -, hC2, -, hPC, hTC, hNotB1, -⟩ :=
          exists_ctm_st_ma_sigma_centred.{0}
        exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
          satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr hPC,
          satisfies_towerNumberEqContinuumSentence_iff.mpr hTC,
          fun hs => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp hs)⟩))
    (by
      obtain ⟨M, hST, -, -, hC2, -, hPC, hTC, hNotB1, -⟩ :=
        exists_ctm_st_ma_sigma_centred.{0}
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
        exists_ctm_st_not_s1_large_2aleph1.{0}
      exact ⟨M,
        fun hs => hNotS1 (satisfies_splittingNumberEqAleph1Sentence_iff.mp hs),
        fun hs => hNotPow1 (satisfies_powerAleph1EqContinuumSentence_iff.mp hs)⟩)

/-- **Model 9 (`L[Random(ω₂)]`)**: `𝔰 = ℵ₁` and `2^{ℵ₁} = 𝔠` hold together in a countable
transitive model of ZFC. -/
def model9SplittingAleph1AndPowerAleph1ConsistentWithZFC :
    ConsistentWithZFC
      (splittingNumber = Cardinal.aleph 1 ∧
        (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :=
  splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
    powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC
    (by
      obtain ⟨M, -, -, -, -, -, hPow, -, -, hS1, -⟩ :=
        exists_ctm_random_aleph2.{0}
      exact ⟨M,
        satisfies_splittingNumberEqAleph1Sentence_iff.mpr hS1,
        satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow⟩)

end TopologyByExample.Forcing
