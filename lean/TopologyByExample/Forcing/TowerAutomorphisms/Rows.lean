/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.TowerAutomorphisms.BoundingSplitting
import TopologyByExample.Forcing.TowerAutomorphisms.Larger
import TopologyByExample.Forcing.UltrafilterTower.PPointTower
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.TowerAutomorphisms.Automorphism
import TopologyByExample.Forcing.TowerAutomorphisms.Category

/-!
# Profiles with a nontrivial automorphism

The iteration of tower forcings over a model of the diamond principle gives a model of `𝔠 = ℵ₂` with
`𝔟 = 𝔰 = ℵ₁`, in which `cov(ℳ)`, `non(ℳ)` and `𝔡` are larger than `ℵ₁`, and in which there is a
nontrivial automorphism of the sets of natural numbers modulo finite sets. The Souslin trees of the
ground model remain. If `2^ℵ₁ = 𝔠`, forcing with a Souslin tree or a collapse removes the
uncountable `Q`-sets. This last step adds no reals, so the automorphism remains one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- An extension with the same reals keeps nontrivial automorphisms. -/
theorem SameReals.nontrivialAutomorphismIn {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (h : SameReals M N) (hM : NontrivialAutomorphismIn M) :
    NontrivialAutomorphismIn N := by
  have hp : powersetIn N ZFSet.omega = powersetIn M ZFSet.omega := ZFSet.ext fun x ↦ by
    rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
    exact ⟨fun ⟨hx, hs⟩ ↦ ⟨h.mem_of_subset hx hs, hs⟩, fun ⟨hx, hs⟩ ↦ ⟨h.subset hx, hs⟩⟩
  obtain ⟨F, hF, h1, h2, h3⟩ := hM
  refine ⟨F, h.subset hF, hp.symm ▸ h1, hp.symm ▸ h2, fun g hg hgf ↦ hp.symm ▸ h3 g ?_ hgf⟩
  exact (mem_omegaFunsIn.mp (h.funs ▸ mem_omegaFunsIn.mpr ⟨hg, hgf⟩)).1

/-- **The iteration of tower forcings, with the profile.** The model `N` is obtained by a last step
from the extension of `M` by the iteration. It satisfies `𝔠 = ℵ₂`, and some automorphism of the
subsets of `ω` modulo finite sets is not given by a self-map of `ω`. -/
theorem exists_tower_tree (power : Bool) :
    ∃ (M : CTM.{u}) (D : Tower.Code.{u}) (B : Book M) (G : Set ZFSet.{u})
      (hG : IsGeneric (B.poset B.index_top) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ D.Ok M.carrier ∧ D.Full M.carrier ∧ Tower.IsTower D B ∧
      LastStep (M.extend _ hG) N ∧ ContinuumEqAleph2In N.carrier ∧
      NontrivialAutomorphismIn N.carrier ∧
      (withTree power true false true true true false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  have hCH := hM.ch
  obtain ⟨D, B, ok, hD, ht, -, hB⟩ := Tower.exists_tower M hCH
  obtain ⟨hccc, hT⟩ := hB _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  obtain ⟨hbd, hs⟩ := Tower.bounding_splitting_eq_aleph1 hCH ok hD ht B.index_top hG
  have hcov := Tower.not_meagreCovering_tower hG ok ht
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hc := continuumEqAleph2In_of_ccc hCH hccc hasInjectionIn_fsDomain_aleph2 hG
    fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  obtain ⟨N, hN, h⟩ := hM.exists_withTree_of_ccc hccc hasInjectionIn_fsDomain_aleph2 hG hc
    (fun T hTM hTS ↦ hT T hTM hTS G hG)
    (.of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hbd))
      (iff_of_true rfl hcov) (iff_of_true rfl (Tower.not_meagreUniformity_tower hG ok hD ht)) hd
      (not_borelIn_of_boundingNumberEqAleph1In hbd)) (by simp) (by simp)
  exact ⟨M, D, B, G, hG, N, hM, ok, hD, ht, hN, hN.continuumEqAleph2In hc,
    hN.sameReals.nontrivialAutomorphismIn (Tower.nontrivialAutomorphismIn_tower hG ok hD ht), h⟩

/-- **Cell 7 with a Souslin tree and `2^ℵ₁ > 𝔠`.** Some countable transitive model of `𝔠 = ℵ₂` has
this profile and a nontrivial automorphism of the subsets of `ω` modulo finite sets. -/
theorem exists_nontrivialAutomorphism_power_tree : ∃ N : CTM.{u},
    (withTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier :=
  let ⟨_, _, _, _, _, N, _, _, _, _, _, hc, ha, h⟩ := exists_tower_tree.{u} true
  ⟨N, h, hc, ha⟩

/-- **Cell 7 with a Souslin tree, `2^ℵ₁ = 𝔠` and no uncountable `Q`-set.** Some countable transitive
model of `𝔠 = ℵ₂` has this profile and a nontrivial automorphism of the subsets of `ω` modulo finite
sets. -/
theorem exists_nontrivialAutomorphism_tree : ∃ N : CTM.{u},
    (withTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier :=
  let ⟨_, _, _, _, _, N, _, _, _, _, _, hc, ha, h⟩ := exists_tower_tree.{u} false
  ⟨N, h, hc, ha⟩

end TopologyByExample.Forcing
