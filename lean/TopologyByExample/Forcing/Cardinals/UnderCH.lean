/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Pseudointersection
public import TopologyByExample.Forcing.Combinatorics.Splitting
public import TopologyByExample.Forcing.MartinAxiom.Statement
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Small characteristics under CH

CH implies `𝔰 = ℵ₁`, `𝔭 = 𝔠` and Martin's axiom for `σ`-centred posets, and it refutes Martin's
axiom for `ℵ₁` dense sets.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `CH` implies `𝔰 = ℵ₁` (the family of all infinite subsets of `ω` has size `ℵ₁` and splits
every infinite subset of `ω`). -/
theorem chIn_implies_splittingNumberEqAleph1In (hCH : CHIn M) : SplittingNumberEqAleph1In M := by
  have hω := omega_mem (M := M)
  have hPW := powersetIn_mem hω
  have h𝒮 : ZFSet.sep IsInfiniteSubOmega (powersetIn M ZFSet.omega) ∈ M :=
    sep_mem_of_definable (by unfold IsInfiniteSubOmega; zfdef) hPW
  refine ⟨_, h𝒮, fun S hS ↦ (ZFSet.mem_sep.mp hS).2, hasInjectionIn_trans h𝒮 hPW aleph1In_mem
    (hasInjectionIn_of_subset h𝒮 ZFSet.sep_subset) hCH, fun A hA hAi ↦ ?_⟩
  obtain ⟨S, hS, hSA, hSi, hASi⟩ := exists_split_of_isInfiniteSubOmega (trans hPW hA) hAi
  have he : A ∩ S = S := ZFSet.ext fun z ↦ ZFSet.mem_inter.trans (and_iff_right_of_imp (hSA ·))
  exact ⟨S, ZFSet.mem_sep.mpr ⟨hS, hSi⟩, he.symm ▸ hSi, hASi⟩

/-- The lemma of Rasiowa and Sikorski in `M`: for each forcing poset and each countable family
`𝒟 ∈ M` of dense sets there is a filter `H ∈ M` which meets all `D ∈ 𝒟`. -/
theorem exists_filter_of_isCountableIn (poset : ForcingPoset M) {𝒟 : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Cnt : IsCountableIn M 𝒟) (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
      (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D) := by
  obtain ⟨e, he, hei⟩ := h𝒟Cnt
  have hle := definable_le poset
  -- A decreasing sequence whose term with number `n + 1` belongs to the dense set with number `n`.
  obtain ⟨f, hf, -, hfs⟩ := exists_omega_chain_of_step poset.P_mem poset.one_mem_P
    (Step := fun n p q ↦ poset.Le q p ∧ ∀ D ∈ 𝒟, ZFSet.pair D n ∈ e → q ∈ D) (by zfdef [hle])
    fun n hn p hp ↦ by
      by_cases h : ∃ D ∈ 𝒟, ZFSet.pair D n ∈ e
      · obtain ⟨D, hD, hDn⟩ := h
        obtain ⟨q, hq, hqp⟩ := h𝒟Dense D hD p hp
        exact ⟨q, hqp.mem_left, hqp, fun D' hD' hn' ↦ hei.2 D hD D' hD' n hn hDn hn' ▸ hq⟩
      · exact ⟨p, hp, poset.le_refl p hp, fun D hD hDn ↦ (h ⟨D, hD, hDn⟩).elim⟩
  obtain ⟨hfM, hff⟩ := (mem_funsIn omega_mem poset.P_mem).mp hf
  have hfP (n : ℕ) := apply_mem_codomain hff (zfNat_mem_omega n)
  have hran {p : ZFSet.{u}} : p ∈ ran f ↔ ∃ n : ℕ, apply f (zfNat n) = p := by
    refine mem_ran.trans ⟨fun ⟨x, hx⟩ ↦ ?_, fun ⟨n, h⟩ ↦ ⟨zfNat n, h ▸ pair_apply_mem
      (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)⟩⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hx)).1
    exact ⟨n, apply_eq_of_mem (isFunction_of_isFunc hff) hx⟩
  have hmono {m n : ℕ} (h : m ≤ n) : poset.Le (apply f (zfNat n)) (apply f (zfNat m)) := by
    induction n, h using Nat.le_induction with
    | base => exact poset.le_refl _ (hfP m)
    | succ n _ ih => exact (hfs n).1.trans ih
  refine ForcingPoset.exists_filter_of_meets (ran_mem hfM) (fun p hp ↦
    have ⟨n, h⟩ := hran.mp hp; h ▸ hfP n) (fun p hp q hq ↦ ?_) fun D hD ↦ ?_
  · obtain ⟨m, rfl⟩ := hran.mp hp
    obtain ⟨n, rfl⟩ := hran.mp hq
    exact ⟨_, hran.mpr ⟨max m n, rfl⟩, hmono (le_max_left m n), hmono (le_max_right m n)⟩
  · obtain ⟨n, hn, -⟩ := hei.1.2 D hD
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2
    exact ⟨_, hran.mpr ⟨n + 1, rfl⟩, (hfs n).2 D hD hn⟩

/-- `CH` implies `MA(σ-centred)`: a family of fewer than `𝔠 = ℵ₁` dense sets is countable, and in
every poset some filter meets all members of a countable family of dense sets. -/
theorem chIn_implies_martinAxiomSigmaCentredIn (hCH : CHIn M) : MartinAxiomSigmaCentredIn M :=
  fun Q _ _ h𝒟 hc ↦ exists_filter_of_isCountableIn Q h𝒟 <| by_contra fun h ↦
    hc (hasInjectionIn_trans (powersetIn_mem omega_mem) aleph1In_mem h𝒟 hCH
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟 omega_mem h))

/-- `CH` implies `𝔭 = 𝔠`. -/
theorem chIn_implies_pseudoIntersectionNumberEqContinuumIn (hCH : CHIn M) :
    PseudoIntersectionNumberEqContinuumIn M :=
  martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn
    (chIn_implies_martinAxiomSigmaCentredIn hCH)

/-- `CH` implies `¬ MA(ℵ₁)`. -/
theorem chIn_implies_not_martinAxiomAleph1In (hCH : CHIn M) : ¬ MartinAxiomAleph1In M :=
  fun hMA ↦ martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
    (chIn_implies_towerNumberEqAleph1In hCH)

end TopologyByExample.Forcing
