/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.ReachingStages
import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.Cohen.ClubGuessing
import TopologyByExample.Forcing.Cohen.NSVTower
import TopologyByExample.Forcing.CountablyClosed.Diamond
import TopologyByExample.Forcing.CountablyClosed.DiamondNames
import TopologyByExample.Forcing.CountablyClosed.Models
import TopologyByExample.Forcing.Preservation.PowerOfAleph2
import TopologyByExample.Forcing.Proper.AlephTwoChain
import TopologyByExample.Forcing.SequentialModels.GroundBound

/-!
# A ground model with a large power set of `ω₁` and two disjoint reaching sets

Reaching sets of stages are preserved by all proper posets satisfying the `ℵ₂`-chain condition. We
add `ℵ₃` subsets of `ω₁` with countable conditions to a model of `V = L`. The extension satisfies
the diamond principle and `2^ℵ₁ > ℵ₂`, and it contains a reaching set of ordinals below `ω₂` whose
complement is reaching.

* `Reaching.extend_of_proper`: the preservation.
* `exists_isGround_split`: the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel MillerReflect TrivialAutomorphisms OCAZFC TrivialGluing

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {T : ZFSet.{u}}

/-- **Proper posets with the `ℵ₂`-chain condition preserve reaching sets.** -/
theorem Reaching.extend_of_proper (hQ : IsProperIn M.carrier Q) (hcc : HasAleph2CC M.carrier Q)
    (hG : IsGeneric Q G) (hT : letI := M.model
      Reaching M.carrier T) :
    letI := (M.extend _ hG).model
    Reaching (M.extend _ hG).carrier T := by
  have := M.model
  have := (M.extend _ hG).model
  intro P hP
  have e2 : aleph2In (M.extend _ hG).carrier = aleph2In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M _ hQ hcc hG 2
  obtain ⟨g, hg, hgf, hgP⟩ := exists_ground_bound _ hcc hG hP.definable
    fun x hx ↦ by
      obtain ⟨y, hy, -, h⟩ := hP.cofinal x (e2.symm ▸ hx)
      exact ⟨y, e2 ▸ hy, h⟩
  have hR := ClosureTest.of_bound (M := M.carrier) (R := fun i j ↦ ZFSet.pair i j ∈ g) (by zfdef)
    fun i hi ↦ ⟨_, apply_mem_codomain hgf hi, (pair_mem_iff_eq_apply hgf hi).mpr rfl⟩
  obtain ⟨α, hα, hαT, hb, hc⟩ := hT _ hR
  have hακ := isOrdinal_aleph2In.isTransitive _ hα
  refine ⟨α, e2.symm ▸ hα, hαT, CountablyBounded.extend _ hQ hG (trans aleph2In_mem hα) hb,
    fun β hβ ↦ ?_⟩
  obtain ⟨γ, hγ, hβγ, -⟩ := hc β hβ
  obtain ⟨δ, -, hγδ, hδ⟩ := hc γ hγ
  obtain ⟨j, hj, hij⟩ := hδ γ hγδ
  obtain ⟨y, hy, hPy⟩ := hgP γ (hακ hγ)
  rw [← (pair_mem_iff_eq_apply hgf (hακ hγ)).mp hij] at hy
  have hyα := (isOrdinal_aleph2In.mem hα).isTransitive _ hj hy
  exact ⟨γ, hγ, hβγ, hP.mono γ (e2.symm ▸ hακ hγ) y (e2.symm ▸ hακ hyα) α (e2.symm ▸ hα) hyα hPy⟩

/-- **The ground model.** The diamond principle and `2^ℵ₁ > ℵ₂` hold, and some reaching set has a
reaching complement. -/
theorem exists_isGround_split : ∃ M : CTM.{u}, letI := M.model
    IsGround M.carrier true ∧ ∃ T ∈ M.carrier, Reaching M.carrier T ∧
      Reaching M.carrier (aleph2In M.carrier \ T) := by
  obtain ⟨L, hV, hGCH, -, -⟩ := exists_ctm_constructible.{u}
  have := L.model
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split (diamondStatIn_of_satisfies_axL hV)
  have h3 := aleph3In_mem (M := L.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph3In L.carrier := omega_subset_alephNatIn 3 ZFSet.omega_zero
  let Q := addOmega1Poset L.carrier (aleph3In L.carrier) h3
  have hQc : IsCountablyClosedIn L.carrier Q := addOmega1Poset_isCountablyClosed h3
  have hQ := isProperIn_of_isCountablyClosed Q hQc
  have hcc : HasAleph2CC L.carrier Q := addOmega1Poset_aleph2_cc_of_ch hCH h3
  obtain ⟨G, hG, -⟩ := exists_generic L Q Q.one_mem_P
  have := (L.extend _ hG).model
  have ha := proper_and_aleph2CC_preserves_alephNat L Q hQ hcc hG
  have e2 : aleph2In (L.extend _ hG).carrier = aleph2In L.carrier := ha 2
  have e3 : aleph3In (L.extend _ hG).carrier = aleph3In L.carrier := ha 3
  refine ⟨L.extend _ hG, ⟨addOmega1Poset_forces_diamondIn L h3 h0 hG,
    fun h ↦ (Bool.false_ne_true h.symm).elim, fun _ h ↦ ?_⟩, T,
    subset_genericExtension _ hG.one_mem hT, Reaching.extend_of_proper hQ hcc hG h1, ?_⟩
  · refine not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := (L.extend _ hG).carrier)) ?_
    refine hasInjectionIn_trans aleph3In_mem (powersetIn_mem aleph1In_mem) aleph2In_mem ?_ h
    change HasInjectionIn _ (aleph3In (L.extend _ hG).carrier) _
    rw [e3]
    exact addOmega1Poset_adds_kappa_subsets L h3 hG
  · rw [e2]
    exact Reaching.extend_of_proper hQ hcc hG h2

end TopologyByExample.Forcing.TrivialInPowerRows
