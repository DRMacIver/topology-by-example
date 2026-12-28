/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NSVTower.CentredModel
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.MixedIteration.Axiom
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.MixedIteration.Output
import TopologyByExample.Forcing.NSVTower.Extension
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.UniformisingRows.CohenFilling

/-!
# Towers with `σ`-centred posets and Souslin's hypothesis without Martin's axiom

The iteration of filling posets in `TopologyByExample.Forcing.MixedIteration` needs only that
`2^ℵ₁ = ℵ₂` in the ground model and that there is a filling family of partial functions in which
initial segments recur. So the continuum hypothesis may fail in the ground model.

* `Filling.exists_extension`: a model of `2^ℵ₁ = ℵ₂` with such a family has a ccc extension with
  `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁`, `𝔠 = ℵ₂` and without Souslin trees in which `MA(ℵ₁)` fails.
* `realised_largeTowerNumber_noTree_sigmaCentredNSVTower`: there is a model of this kind with an
  increasing `ω₁`-tower whose posets `P(A, C)` are `σ`-centred for all clubs `C`.

For the second result begin with a model which has such a tower, add one Cohen real to obtain a
filling family, and iterate. The tower keeps its property in ccc extensions.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If `2^ℵ₁ = ℵ₂` and there is a filling family in which initial segments recur, then some ccc
extension satisfies Martin's axiom for `σ`-centred posets and has no Souslin tree, while `MA(ℵ₁)`
fails in it. -/
theorem Filling.exists_extension (M : CTM.{u})
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) {f : ZFSet.{u}} (hf : f ∈ M.carrier) (hfi : IsFunction f)
    (hfill : Fills M.carrier (aleph1In M.carrier) f) (hrec : Recurs (aleph1In M.carrier) f) :
    ∃ (P : ForcingPoset M.carrier) (_ : HasCCC M.carrier P) (G : Set ZFSet.{u})
      (hG : IsGeneric P G), MartinAxiomSigmaCentredIn (M.extend P hG).carrier ∧
        ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier ∧
        ¬ MartinAxiomAleph1In (M.extend P hG).carrier ∧ ¬ CHIn (M.extend P hG).carrier ∧
        ContinuumEqAleph2In (M.extend P hG).carrier := by
  obtain ⟨B, hB⟩ := Filling.exists_output hp hf hfi hfill hrec
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have h := hB G hG
  exact ⟨_, fsIter_hasCCC M B.mem B.func _ B.index_top, G, hG, h.sigma, h.noTree,
    h.not_martin, continuumEqAleph2In_implies_not_chIn h.continuum, h.continuum⟩

open UniverseProfile in
/-- There is a model with `𝔱 > ℵ₁`, without Souslin trees and with `𝔠 = ℵ₂` in which `MA(ℵ₁)` fails
and which has an increasing `ω₁`-tower whose posets `P(A, C)` are all `σ`-centred. -/
theorem realised_largeTowerNumber_noTree_sigmaCentredNSVTower : ∃ N : CTM.{u},
    (largeTowerNumber true).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ExistsSigmaCentredNSVTowerIn N.carrier := by
  obtain ⟨M, hp, hA, -⟩ := exists_ctm_sigmaCentredNSVTower.{u}
  let R := CohenReal.realPoset M.carrier
  have hR : HasCCC M.carrier R := CohenReal.realPoset_hasCCC
  obtain ⟨H, hH, -⟩ := exists_generic M R R.one_mem_P
  let M' := M.extend R hH
  have h1 : aleph1In M'.carrier = aleph1In M.carrier := ccc_aleph1In_eq M R hR hH
  obtain ⟨f, hf, hfi, hfill, hrec⟩ := Filling.exists_fills_extend M hH
  have hp' := (ccc_aleph2_poset_pow1To2_of_pow1To2 M R hR
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)) hp hH).2
  obtain ⟨P, hP, G, hG, hsc, hT, hMA, hCH, hc⟩ :=
    Filling.exists_extension M' hp' hf hfi (h1.symm ▸ hfill) (h1.symm ▸ hrec)
  have ht : ¬ TowerNumberEqAleph1In (M'.extend P hG).carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hsc))
  exact ⟨M'.extend P hG, holds_largeTowerNumber ht
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hsc hCH) hMA true
    (iff_of_true rfl hT), hc, (hA.extend M R hR hH).extend M' P hP hG⟩

assert_standard_axioms realised_largeTowerNumber_noTree_sigmaCentredNSVTower

end TopologyByExample.Forcing
