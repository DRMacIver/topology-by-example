/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.Splitting
public import TopologyByExample.Forcing.LargeMASplitting.Splitting
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.LargeMASplitting.Model
import TopologyByExample.Forcing.Precaliber.MartinAxiom
import TopologyByExample.Forcing.SmallSplitting.Model
import TopologyByExample.Forcing.SmallSplitting.CohenSplitting
import TopologyByExample.Forcing.SmallSplitting.CohenTree
import TopologyByExample.Forcing.SmallSplitting.DiagonalConsequences
import all TopologyByExample.Forcing.Examples.LargeMAModel

/-!
# A large tower number, a Souslin tree and a small splitting number

Start with the model of Martin's axiom at `ℵ₁` in which `𝔰 = ℵ₂` and `ℵ_ω ≤ 𝔠`, and add one Cohen
real. The tower number and the covering number of the meagre ideal stay greater than `ℵ₁`, and the
splitting number stays at most `ℵ₂`, but the Cohen real adds a Souslin tree. So Martin's axiom at
`ℵ₁` fails.

* `exists_ctm_largeTowerNumber_splitting`: the model, with `ℵ_ω ≤ 𝔠`.
* `exists_holds_largeTowerNumber_splittingNumberSmall`: the profile `largeTowerNumber false` holds
  in a countable transitive model in which the splitting number is smaller than the continuum and
  than `ℵ_ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CohenReal CccPrecaliber

/-- Some countable transitive model of ZFC with a Souslin tree satisfies `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁`,
`𝔰 ≤ ℵ₂` and `ℵ_ω ≤ 𝔠`. -/
theorem exists_ctm_largeTowerNumber_splitting : ∃ N : CTM.{u},
    ¬ TowerNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
        ContinuumGeAlephOmegaIn N.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hB, hF, hH⟩ := lma_exists_bookkeeping_of_gch (M := M₀.carrier) hGCH
  let P := lmaIterPoset M₀.carrier book hB hF (lmaLambda M₀.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P P.one_mem_P
  have hMA : MartinAxiomAleph1In (M₀.extend P hG).carrier :=
    lmaIter_satisfies_MA_aleph1 M₀ hB hF hH hG
  have hω : alephOmegaIn (M₀.extend P hG).carrier = alephOmegaIn M₀.carrier :=
    ccc_alephOmegaIn_eq M₀ P (lmaIter_hasCCC M₀ hB hF _ _) hG
  have hc : ContinuumGeAlephOmegaIn (M₀.extend P hG).carrier :=
    hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension P hG.one_mem lmaLambda_mem)
      (powersetIn_mem omega_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem fun x hx ↦
        isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda (hω ▸ hx))
      (lmaIter_adds_lambda_reals M₀ hB hF hH hG)
  have hS : ManySplitIn (M₀.extend P hG).carrier :=
    LargeMASplitting.manySplitIn M₀ hB hF hH hG
  have hD := diagonalIn_of_not_existsCccComplexIn
    (martinAxiomAleph1In_iff_not_existsCccComplexIn.mp hMA)
  generalize M₀.extend P hG = M at hMA hc hS hD
  -- add one Cohen real
  obtain ⟨H, hH, _⟩ := exists_generic M (realPoset M.carrier) (realPoset M.carrier).one_mem_P
  have hD' := hD.extend M hH
  have hsub : M.carrier ⊆ (M.extend _ hH).carrier := fun _ hx ↦
    subset_genericExtension _ hH.one_mem hx
  refine ⟨M.extend _ hH, hD'.not_towerNumberEqAleph1In, hD'.not_meagreCoveringEqAleph1In,
    CohenTree.existsBinarySouslinTreeIn_extend M hH, (hS.extend M hH).splittingNumberLeAleph2In, ?_⟩
  obtain ⟨f, hf, hfi⟩ := hc
  have hp := powersetIn_mem (M := M.carrier) omega_mem
  have hp' := powersetIn_mem (M := (M.extend _ hH).carrier) omega_mem
  change HasInjectionIn _ (alephOmegaIn _) _
  rw [ccc_alephOmegaIn_eq M _ realPoset_hasCCC hH]
  refine hasInjectionIn_trans (hsub alephOmegaIn_mem) (hsub hp) hp' ⟨f, hsub hf, hfi⟩
    (hasInjectionIn_of_subset (hsub hp) fun x hx ↦ ?_)
  obtain ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp hx
  exact (mem_powersetIn omega_mem).mpr ⟨hsub h1, h2⟩

/-- **The profile of a large tower number and a Souslin tree is consistent with a small splitting
number.** -/
theorem exists_holds_largeTowerNumber_splittingNumberSmall : ∃ N : CTM.{u},
    (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
      SplittingNumberSmallIn N.carrier := by
  obtain ⟨N, ht, hm, hT, hs, hc⟩ := exists_ctm_largeTowerNumber_splitting.{u}
  exact ⟨N, UniverseProfile.holds_largeTowerNumber ht hm
    (fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hT) false (by simp [hT]),
    hs.splittingNumberSmallIn (continuumGeAlephOmegaIn_implies_continuumGtAleph2In hc)⟩

end TopologyByExample.Forcing
