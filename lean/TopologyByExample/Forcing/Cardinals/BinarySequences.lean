/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable binary sequences under the continuum hypothesis

The binary sequences of countable length in a transitive model and their restrictions to smaller
ordinals. Under the continuum hypothesis there are only `ℵ₁` many of them.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The restriction of a binary sequence `t` to an ordinal `β`. -/
def restrictBin (t β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t

/-- The set of all binary sequences `t : α → 2` (`α ∈ ω₁^M`) in `M`. -/
def binSeqsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t)
    (TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)))

theorem delta0Pred_isFunc {c : ZFSet.{u}} (hcM : c ∈ M) :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ 0) c (ρ 1)) :=
  (Delta0Pred.isFunc trans nonempty 1 0 2).spec hcM

theorem binSeqsIn_mem : binSeqsIn M ∈ M :=
  have h2 := trans (M := M) omega_mem (zfNat_mem_omega 2)
  sep_mem_of_definable (by zfdef) (powersetIn_mem (prod_mem aleph1In_mem h2))

/-- Under `CH`, there is an injection `c : binSeqsIn M ↪ aleph1In M` in `M`. -/
theorem hasInjectionIn_binSeqsIn_aleph1 (hCH : CHIn M) :
    HasInjectionIn M (binSeqsIn M) (aleph1In M) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 := trans hω (zfNat_mem_omega 2)
  have h1 := aleph1In_mem (M := M)
  refine hasInjectionIn_of_cover (R := fun α t ↦ ZFSet.IsFunc α (zfNat 2) t) h1
    isCardinalIn_aleph1In omega_subset_aleph1In binSeqsIn_mem h1 (hasInjectionIn_refl h1) (by zfdef)
    (fun t ht ↦ (ZFSet.mem_sep.mp ht).2) fun α hα ↦ ?_
  -- a function from `α` to `2` is given by a function from `ω` to `ω`
  have hαM := trans h1 hα
  have hs := sep_mem_of_definable (P := fun t ↦ ZFSet.IsFunc α (zfNat 2) t) (by zfdef)
    (binSeqsIn_mem (M := M))
  exact hasInjectionIn_trans hs (funsIn_mem hαM h2) h1
    (hasInjectionIn_of_subset hs fun t ht ↦ (mem_funsIn hαM h2).mpr
      ⟨trans hs ht, (ZFSet.mem_sep.mp ht).2⟩)
    (hasInjectionIn_trans (funsIn_mem hαM h2) (funsIn_mem hω h2) h1
      (hasInjectionIn_funsIn_of_domain_inj hαM hω h2 (zfNat_mem_iff.mpr Nat.zero_lt_two)
        (isCountableIn_of_mem_aleph1In hα))
      (hasInjectionIn_trans (funsIn_mem hω h2) (funsIn_mem hω hω) h1
        (hasInjectionIn_funsIn_of_codomain hω h2 hω (hasInjectionIn_of_subset h2
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))))
        (hasInjectionIn_funsIn_omega_omega_of_ch hCH)))

end TopologyByExample.Forcing
