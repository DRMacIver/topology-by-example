/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.Cardinals.CountableUnions
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The pseudointersection number and the power of `ℵ₁`

If `ℵ₁ < 𝔭 = 𝔠` then `2^ℵ₁ = 𝔠`. Choose `ℵ₁` independent sets `J ξ` of natural numbers. For each set
`X` of countable ordinals the sets `J ξ` for `ξ ∈ X`, together with the complements of the other
ones, have a pseudointersection, and `X` can be read off from it.

* `exists_independent_rows`: a model has `ℵ₁` independent sets of natural numbers.
* `pseudoIntersectionNumberEqContinuumIn_and_not_chIn_implies_powerAleph1EqContinuumIn`: the
  theorem.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- There are `ℵ₁` independent sets of natural numbers, given as the rows of a relation `E`: for
finitely many rows and any prescribed pattern there are arbitrarily large numbers with this
pattern. -/
theorem exists_independent_rows (M : Set ZFSet.{u}) [TransitiveModel M] : ∃ E ∈ M,
    ∀ U : Set ZFSet.{u}, U.Finite → (∀ ξ ∈ U, ξ ∈ aleph1In M) → ∀ (X : Set ZFSet.{u}) (m : ℕ),
      ∃ n, m < n ∧ ∀ ξ ∈ U, (ZFSet.pair ξ (zfNat n) ∈ E ↔ ξ ∈ X) := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := powersetIn_mem hW
  obtain ⟨i, hi, hii⟩ := hasInjectionIn_cardSuccIn_powersetIn (M := M) hW
  have hif := isFunction_of_isFunc hii.1
  have hFn := finSubsetsIn_mem hW
  have hFF := finSubsetsIn_mem hFn
  have hc := isCountableIn_finSubsetsIn hW isCountableIn_omega
  obtain ⟨c, hcM, hcf, hci⟩ := isCountableIn_prod hW (prod_mem hFn hFF) isCountableIn_omega
    (isCountableIn_prod hFn hFF hc (isCountableIn_finSubsetsIn hFn hc))
  let R (ξ n : ZFSet.{u}) := ∃ j ∈ ZFSet.omega, ∃ K ∈ finSubsetsIn M ZFSet.omega,
    ∃ G ∈ finSubsetsIn M (finSubsetsIn M ZFSet.omega),
      ZFSet.pair (ZFSet.pair j (ZFSet.pair K G)) n ∈ c ∧ ∃ s ∈ G, ∀ k ∈ K,
        (k ∈ s ↔ ∃ A ∈ powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ i ∧ k ∈ A)
  have hR : Definable2 M R := by
    unfold Definable2
    zfdef
  refine ⟨ZFSet.pairSep R (aleph1In M) ZFSet.omega, pairSep_mem hR h1 hW, fun U hU hUs X m ↦ ?_⟩
  have hip {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : ZFSet.pair ξ (apply i ξ) ∈ i :=
    pair_apply_mem hif (dom_eq_of_isFunc hii.1 ▸ hξ)
  have hiP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : apply i ξ ∈ M ∧ apply i ξ ⊆ ZFSet.omega :=
    (mem_powersetIn hW).mp (ZFSet.pair_mem_prod.mp (hii.1.1 (hip hξ))).2
  -- finitely many numbers which separate the sets
  have hd (z : ZFSet.{u} × ZFSet.{u}) : ∃ k ∈ ZFSet.omega.{u}, z.1 ∈ U → z.2 ∈ U →
      (k ∈ apply i z.1 ↔ k ∈ apply i z.2) → z.1 = z.2 := by
    by_cases hz : z.1 ∈ U ∧ z.2 ∈ U ∧ z.1 ≠ z.2
    · obtain ⟨h1, h2, hne⟩ := hz
      by_contra! h
      refine hne (hii.2 _ (hUs _ h1) _ (hUs _ h2) (apply i z.1)
        (ZFSet.pair_mem_prod.mp (hii.1.1 (hip (hUs _ h1)))).2 (hip (hUs _ h1)) ?_)
      have he : apply i z.1 = apply i z.2 := ZFSet.ext fun k ↦
        ⟨fun hk ↦ ((h k ((hiP (hUs _ h1)).2 hk)).2.2.1).mp hk,
          fun hk ↦ ((h k ((hiP (hUs _ h2)).2 hk)).2.2.1).mpr hk⟩
      exact he ▸ hip (hUs _ h2)
    · exact ⟨∅, ZFSet.omega_zero, fun h1 h2 _ ↦ by_contra fun h ↦ hz ⟨h1, h2, h⟩⟩
  choose d hdω hd using hd
  obtain ⟨K, hK, hKf, hKd⟩ := exists_isFiniteIn_of_finite (M := M) ((hU.prod hU).image d)
    (by rintro _ ⟨z, -, rfl⟩; exact trans hW (hdω z))
  have hKF : K ∈ finSubsetsIn M ZFSet.omega := (mem_finSubsetsIn hW).mpr
    ⟨hK, fun k hk ↦ by obtain ⟨z, -, rfl⟩ := (hKd k).mp hk; exact hdω z, hKf⟩
  obtain ⟨G, hG, hGf, hGi⟩ := exists_isFiniteIn_of_finite (M := M)
    ((hU.inter_of_left X).image fun ξ ↦ apply i ξ ∩ K)
    (by rintro _ ⟨ξ, hξ, rfl⟩; exact inter_mem (hiP (hUs ξ hξ.1)).1 hK)
  have hGF : G ∈ finSubsetsIn M (finSubsetsIn M ZFSet.omega) := (mem_finSubsetsIn hFn).mpr
    ⟨hG, fun s hs ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := (hGi s).mp hs
      have hm := inter_mem (hiP (hUs ξ hξ.1)).1 hK
      exact (mem_finSubsetsIn hW).mpr ⟨hm, fun k hk ↦ (hiP (hUs ξ hξ.1)).2
        (ZFSet.mem_inter.mp hk).1, isFiniteIn_of_finite hm
          (hKf.finite.subset fun k hk ↦ (ZFSet.mem_inter.mp hk).2)⟩, hGf⟩
  -- the codes of `K` and `G` with different first coordinates are arbitrarily large
  have hz (j : ℕ) : ZFSet.pair (zfNat j) (ZFSet.pair K G) ∈ ZFSet.prod ZFSet.omega
      (ZFSet.prod (finSubsetsIn M ZFSet.omega)
        (finSubsetsIn M (finSubsetsIn M ZFSet.omega))) :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, ZFSet.pair_mem_prod.mpr ⟨hKF, hGF⟩⟩
  have hn (j : ℕ) : ∃ n : ℕ, ZFSet.pair (ZFSet.pair (zfNat j) (ZFSet.pair K G)) (zfNat n) ∈ c := by
    obtain ⟨n, hn, -⟩ := hcf.2 _ (hz j)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2
    exact ⟨n, hn⟩
  choose e he using hn
  have hei : Function.Injective e := fun j j' h ↦ zfNat_injective (ZFSet.pair_inj.mp
    (hci _ (hz j) _ (hz j') _ (zfNat_mem_omega (e j)) (he j) (h ▸ he j'))).1
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (Set.infinite_range_of_injective hei).exists_gt m
  refine ⟨e j, hj, fun ξ hξ ↦ ?_⟩
  have hξ1 := hUs ξ hξ
  have hA {k : ZFSet.{u}} : (∃ A ∈ powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ i ∧ k ∈ A) ↔
      k ∈ apply i ξ :=
    ⟨fun ⟨A, _, h, hk⟩ ↦ apply_eq_of_mem hif h ▸ hk, fun hk ↦ ⟨_, (mem_powersetIn hW).mpr (hiP hξ1),
      hip hξ1, hk⟩⟩
  rw [pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, j', hj', K', hK', G', hG', h, s, hs, hsk⟩
    have h := hci _ (ZFSet.pair_mem_prod.mpr ⟨hj', ZFSet.pair_mem_prod.mpr ⟨hK', hG'⟩⟩) _ (hz j) _
      (zfNat_mem_omega _) h (he j)
    obtain ⟨-, h⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨η, hη, rfl⟩ := (hGi s).mp hs
    have hk := (hKd (d (ξ, η))).mpr ⟨_, ⟨hξ, hη.1⟩, rfl⟩
    have := hsk _ hk
    rw [hA, ZFSet.mem_inter, and_iff_left hk] at this
    have he : ξ = η := hd (ξ, η) hξ hη.1 this.symm
    exact he ▸ hη.2
  · exact fun hX ↦ ⟨hξ1, zfNat_mem_omega _, _, zfNat_mem_omega j, K, hKF, G, hGF, he j, _,
      (hGi _).mpr ⟨ξ, ⟨hξ, hX⟩, rfl⟩, fun k hk ↦ by rw [hA, ZFSet.mem_inter, and_iff_left hk]⟩

/-- `𝔭 = 𝔠` and `¬ CH` imply `2^ℵ₁ = 𝔠`. -/
theorem pseudoIntersectionNumberEqContinuumIn_and_not_chIn_implies_powerAleph1EqContinuumIn
    (hPC : PseudoIntersectionNumberEqContinuumIn M) (hNotCH : ¬ CHIn M) :
    PowerAleph1EqContinuumIn M := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := powersetIn_mem hW
  have hP1 := powersetIn_mem h1
  obtain ⟨E, hE, hind⟩ := exists_independent_rows M
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable (M := M) (I := powersetIn M (aleph1In M))
    (B := powersetIn M ZFSet.omega) (P := fun X P ↦ (∀ N ∈ ZFSet.omega, ∃ n ∈ P, N ∈ n) ∧
      ∀ ξ ∈ aleph1In M, ∃ N ∈ ZFSet.omega, ∀ n ∈ P, N ∈ n → (ZFSet.pair ξ n ∈ E ↔ ξ ∈ X)) hP1 hP
    (by unfold Definable2; zfdef) fun X hX ↦ by
      have hXM := trans hP1 hX
      let Q (S ξ : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, (n ∈ S ↔ (ZFSet.pair ξ n ∈ E ↔ ξ ∈ X))
      have hQ : Definable2 M Q := by unfold Definable2; zfdef
      let ℱ := ZFSet.sep (fun S ↦ ∃ ξ ∈ aleph1In M, Q S ξ) (powersetIn M ZFSet.omega)
      have hℱ : ℱ ∈ M := sep_mem_of_definable (by unfold Definable1; zfdef) hP
      have hS (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In M) : ∃ S ∈ ℱ, Q S ξ := by
        have hξM := trans h1 hξ
        have h : Q (ZFSet.sep (fun n ↦ (ZFSet.pair ξ n ∈ E ↔ ξ ∈ X)) ZFSet.omega) ξ := fun n hn ↦ by
          rw [ZFSet.mem_sep, and_iff_right hn]
        exact ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hW).mpr ⟨sep_mem_of_definable
          (by unfold Definable1; zfdef) hW, ZFSet.sep_subset⟩, ξ, hξ, h⟩, h⟩
      obtain ⟨g, hg, hgf, hgQ⟩ := exists_selector_of_definable (M := M) hℱ h1 hQ fun S hS ↦
        (ZFSet.mem_sep.mp hS).2
      have hs {S : ZFSet.{u}} (hS : S ∈ ℱ) := ((mem_powersetIn hW).mp (ZFSet.mem_sep.mp hS).1).2
      have hi : HasInjectionIn M ℱ (aleph1In M) := by
        refine ⟨g, hg, hgf, fun S hS S' hS' ξ _ h h' ↦ ?_⟩
        have hq := hgQ S hS
        have hq' := hgQ S' hS'
        rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h] at hq
        rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h'] at hq'
        exact ZFSet.ext fun n ↦ ⟨fun hn ↦ (hq' n (hs hS hn)).mpr ((hq n (hs hS hn)).mp hn),
          fun hn ↦ (hq n (hs hS' hn)).mpr ((hq' n (hs hS' hn)).mp hn)⟩
      have hf : HasSFIPIn M ℱ := by
        refine ⟨ZFSet.sep_subset, fun h ↦ ?_, fun T hT hTs _ hTf N hN ↦ ?_⟩
        · obtain ⟨S, hS, -⟩ := hS ∅ (omega_subset_aleph1In ZFSet.omega_zero)
          exact ZFSet.notMem_empty S (h ▸ hS)
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hN
        obtain ⟨n, hmn, h⟩ := hind _ (hTf.finite.image (apply g)) (by
          rintro _ ⟨S, hS, rfl⟩
          exact apply_mem_codomain hgf (hTs hS)) {ξ | ξ ∈ X} m
        exact ⟨zfNat n, zfNat_mem_omega n, zfNat_mem_iff.mpr hmn, fun S hS ↦
          (hgQ S (hTs hS) _ (zfNat_mem_omega n)).mpr (h _ ⟨S, hS, rfl⟩)⟩
      obtain ⟨P, hPω, hPi, hPS⟩ := hPC _ h1 isOrdinal_aleph1In hNotCH ℱ hℱ hi hf
      refine ⟨P, hPω, hPi.2, fun ξ hξ ↦ ?_⟩
      obtain ⟨S, hS, hSQ⟩ := hS ξ hξ
      obtain ⟨N, hN, h⟩ := hPS S hS
      exact ⟨N, hN, fun n hn hNn ↦ (hSQ n (hPi.1 hn)).mp (h n hn hNn)⟩
  refine ⟨F, hF, hFf, fun X hX X' hX' P hPω h h' ↦ ZFSet.ext fun ξ ↦ ?_⟩
  obtain ⟨hi, hq⟩ := hFR X hX
  obtain ⟨-, hq'⟩ := hFR X' hX'
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h] at hi hq
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h'] at hq'
  have key (hξ : ξ ∈ aleph1In M) : ξ ∈ X ↔ ξ ∈ X' := by
    obtain ⟨N, hN, h1⟩ := hq ξ hξ
    obtain ⟨N', hN', h2⟩ := hq' ξ hξ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨k', rfl⟩ := mem_omega_iff.mp hN'
    obtain ⟨n, hn, hkn⟩ := hi (zfNat (max k k')) (zfNat_mem_omega _)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (((mem_powersetIn hW).mp hPω).2 hn)
    have hkn := max_lt_iff.mp (zfNat_mem_iff.mp hkn)
    exact (h1 _ hn (zfNat_mem_iff.mpr hkn.1)).symm.trans (h2 _ hn (zfNat_mem_iff.mpr hkn.2))
  exact ⟨fun h ↦ (key (((mem_powersetIn h1).mp hX).2 h)).mp h,
    fun h ↦ (key (((mem_powersetIn h1).mp hX').2 h)).mpr h⟩

end TopologyByExample.Forcing
