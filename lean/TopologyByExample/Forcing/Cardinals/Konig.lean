/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# König's theorem for `ℵ_ω`

In a transitive model there are more than `ℵ_ω` functions from `ω` to `ℵ_ω`. So the continuum is
not `ℵ_ω`. If the continuum is at most `ℵ_j` and `2 ^ ℵ_j ≤ ℵ_k`, then `2 ^ 𝔠 < ℵ_ω`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- König's theorem: `ℵ_ω ^ ω > ℵ_ω`. -/
theorem not_hasInjectionIn_funsIn_omega_alephOmegaIn :
    ¬ HasInjectionIn M (funsIn M ZFSet.omega (alephOmegaIn M)) (alephOmegaIn M) := by
  rintro ⟨e, he, hei⟩
  have hW := omega_mem (M := M)
  have hA := alephOmegaIn_mem (M := M)
  have hF := funsIn_mem hW hA
  have hS := alephSeqIn_mem (M := M)
  have hen := isFunction_of_isFunc hei.1
  have hed := dom_eq_of_isFunc hei.1
  -- `d n` differs from `f n` for all functions `f` whose code is less than `ℵ_n`
  obtain ⟨d, hd, hdn, hdv⟩ := exists_selector_of_definable hW hA
    (P := fun n y ↦ ∀ f ∈ funsIn M ZFSet.omega (alephOmegaIn M),
      apply e f ∈ apply (alephSeqIn M) n → apply f n ≠ y) (by zfdef) fun n hn ↦ by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        rw [apply_alephSeqIn_zfNat]
        by_contra hno
        push Not at hno
        have hk := alephNatIn_mem (M := M) k
        refine not_hasInjectionIn_cardSuccIn hk (hasInjectionIn_trans (cardSuccIn_mem hk) hA hk
          (hasInjectionIn_of_subset (cardSuccIn_mem hk) (alephNatIn_subset_alephOmegaIn (k + 1)))
          (hasInjectionIn_of_selector (P := fun y α ↦ ∃ f ∈ funsIn M ZFSet.omega (alephOmegaIn M),
            ZFSet.pair f α ∈ e ∧ apply f (zfNat k) = y) hA hk (by zfdef) (fun y hy ↦ ?_) ?_))
        · obtain ⟨f, hf, hfe, hfy⟩ := hno y hy
          exact ⟨_, hfe, f, hf, pair_apply_mem hen (hed ▸ hf), hfy⟩
        · rintro _ hy _ hy' α hα ⟨f, hf, hfe, rfl⟩ ⟨g, hg, hge, rfl⟩
          rw [hei.2 f hf g hg α (alephNatIn_subset_alephOmegaIn k hα) hfe hge]
  have hdF := (mem_funsIn hW hA).mpr ⟨hd, hdn⟩
  obtain ⟨k, hk⟩ := mem_alephOmegaIn_iff.mp (apply_mem_codomain hei.1 hdF)
  exact hdv _ (zfNat_mem_omega k) d hdF (by rwa [apply_alephSeqIn_zfNat]) rfl

/-- If `ℵ_ω ≤ 𝔠`, then `𝔠 ≠ ℵ_ω`: the power set of `ω` does not inject into `ℵ_ω`. -/
theorem konig_not_hasInjectionIn_powersetIn_omega_alephOmegaIn
    (hGe : ContinuumGeAlephOmegaIn M) :
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (alephOmegaIn M) := fun hLe ↦ by
  have hW := omega_mem (M := M)
  have hP := powersetIn_mem hW
  have hWW := prod_mem hW hW
  have hA := alephOmegaIn_mem (M := M)
  exact not_hasInjectionIn_funsIn_omega_alephOmegaIn (hasInjectionIn_trans (funsIn_mem hW hA)
    (funsIn_mem hW hP) hA (hasInjectionIn_funsIn_of_codomain hW hA hP hGe)
    (hasInjectionIn_trans (funsIn_mem hW hP) (powersetIn_mem hWW) hA
      (hasInjectionIn_funsIn_powersetIn hW hW) (hasInjectionIn_trans (powersetIn_mem hWW) hP hA
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega) hLe)))

/-- If `𝔠 ≤ ℵ_j` and `2 ^ ℵ_j ≤ ℵ_k`, then `2 ^ 𝔠 < ℵ_ω`. -/
theorem not_powerContinuumGeAlephOmegaIn_of_le {j k : ℕ}
    (hj : HasInjectionIn M (powersetIn M ZFSet.omega) (alephNatIn M j))
    (hk : HasInjectionIn M (powersetIn M (alephNatIn M j)) (alephNatIn M k)) :
    ¬ PowerContinuumGeAlephOmegaIn M := fun h ↦ by
  have hP := powersetIn_mem (omega_mem (M := M))
  have hJ := alephNatIn_mem (M := M) j
  have hK := alephNatIn_mem (M := M) k
  have hA := alephOmegaIn_mem (M := M)
  exact not_hasInjectionIn_cardSuccIn hK (hasInjectionIn_trans (cardSuccIn_mem hK) hA hK
    (hasInjectionIn_of_subset (cardSuccIn_mem hK) (alephNatIn_subset_alephOmegaIn (k + 1)))
    (hasInjectionIn_trans hA (powersetIn_mem hP) hK h (hasInjectionIn_trans (powersetIn_mem hP)
      (powersetIn_mem hJ) hK (hasInjectionIn_powersetIn_of_hasInjectionIn hP hJ hj) hk)))

end TopologyByExample.Forcing
