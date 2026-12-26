/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallTower
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallHechler
public import TopologyByExample.Forcing.SmallSplitting.Power
public import TopologyByExample.Forcing.PaddedMartin.Preserve
import TopologyByExample.Forcing.PaddedMartin.Names
import TopologyByExample.Forcing.PaddedMartin.Schedule
import TopologyByExample.Forcing.PaddedMartin.Martin
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# The padded Martin iteration after the full iteration

The first step produces the required tower number and power bounds. In
each such extension choose a new schedule, with cofinally many Hechler
stages among the tests for Martin's axiom. One stage already witnesses
strictness, while the cofinal set gives the small dominating family.
The construction and cardinal estimates follow `PaddedMartin.Mixed`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel TowerFamily PaddedMartin

theorem builds_martin_towerFamily_dominating :
    CTM.Builds Ground.{u} fun N ↦ UniverseProfile.martinAxiom.Holds N.carrier ∧
      MartinAxiomAleph1In N.carrier ∧ ¬ ContinuumEqAleph2In N.carrier ∧
      PowerAleph2LeContinuumIn N.carrier ∧ LargeTowerFamilyIn N.carrier ∧
      ∃ A ∈ N.carrier, HasInjectionIn N.carrier A (aleph2In N.carrier) ∧
        IsDominatingIn N.carrier A := by
  refine builds_tower_aleph3.step fun M hM ↦ ?_
  obtain ⟨ht, hgt, hp⟩ := hM
  obtain ⟨B⟩ := exists_blocks (N := M.carrier)
  let I : Frame M.carrier := {
    W := aleph3In M.carrier
    L := B.L
    W_mem := aleph3In_mem
    L_mem := B.mem
    L_ord := B.ord
    zero := omega_subset_alephNatIn 3 ZFSet.omega_zero }
  have hw : I.W = aleph3In M.carrier := rfl
  have hi : HasInjectionIn M.carrier I.L (aleph3In M.carrier) := B.size
  have hwi : HasInjectionIn M.carrier I.W (aleph3In M.carrier) :=
    hasInjectionIn_refl aleph3In_mem
  have hw1 : aleph1In M.carrier ⊆ I.W :=
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans
      (isOrdinal_aleph3In.isTransitive _
        (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In))
  obtain ⟨raw, hr, hrf, hhit, D, hD, hs, hDi, hcof, hempty⟩ := B.listing
    (proposals_mem (I := I)) empty_proposal (proposals_le hw1 hwi hi hp)
  have hrf' : ZFSet.IsFunc I.L I.names raw := by
    refine ⟨fun z hz ↦ ?_, hrf.2⟩
    obtain ⟨α, hα, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, (ZFSet.mem_sep.mp hF).1⟩
  obtain ⟨book, hb, hbf, h⟩ := PaddedMartin.exists_book hw hi hp hr hrf'
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  have hc := h.ccc hw
  obtain ⟨β, hβ, -⟩ := B.onto _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)
    _ (omega_subset_alephNatIn 3 ZFSet.omega_zero)
  obtain ⟨α, hα, -⟩ := hcof β hβ
  refine ⟨P, fun G hG ↦ ?_⟩
  have hstrict := strict_of_hechler B.limit hG (h.hechler (hs hα) (hempty α hα))
  have hMA := h.martin hw B.limit B.bound hG
    (propose hw1 B.limit B.bound hc (fun β hβ ↦ (h β hβ).1) hhit hG)
  have hd := dominating B.limit B.bound hc hG hD hs hDi hcof
    (fun α hα ha ↦ h.hechler hα (hempty α ha))
  have hk := TowerFamily.keepsCardinals_of_ccc M P hc hG
  have htf := hk.largeTowerFamilyIn_aleph3 ht hgt
    (stage_power hwi hi hp (ZFSet.mem_insert _ _) hc hG)
  have hpow := power_le hp hc (conds_le hwi hi (ZFSet.mem_insert _ _)) hG
  have hR := powersetIn_mem (omega_mem (M := M.carrier))
  have h₃ : HasInjectionIn M.carrier (aleph3In M.carrier) (powersetIn M.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hR aleph2In_mem hgt
  have hold := hasInjectionIn_old_powerset hk.subset omega_mem
  refine ⟨hstrict, UniverseProfile.holds_martinAxiom hMA, hMA, ?_, ?_, htf, hd⟩
  · intro he
    have he' := he.2
    rw [hk.aleph2] at he'
    exact hgt (hk.injection _ hR _ aleph2In_mem (hasInjectionIn_trans (hk.subset hR)
      (powersetIn_mem omega_mem) (hk.subset aleph2In_mem) hold he'))
  · exact hasInjectionIn_trans (powersetIn_mem aleph2In_mem) (hk.subset aleph3In_mem)
      (powersetIn_mem omega_mem) hpow (hasInjectionIn_trans (hk.subset aleph3In_mem)
        (hk.subset hR) (powersetIn_mem omega_mem) (h₃.in_larger_model hk.subset) hold)

/-- The joint model for a small dominating family, Martin's axiom at `ℵ₁` and
a large tower family. -/
theorem _root_.TopologyByExample.Forcing.PaddedMartin.exists_ctm_martin_towerFamily_dominating :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      MartinAxiomAleph1In N.carrier ∧ ¬ ContinuumEqAleph2In N.carrier ∧
      PowerAleph2LeContinuumIn N.carrier ∧ LargeTowerFamilyIn N.carrier ∧
      ∃ A ∈ N.carrier, HasInjectionIn N.carrier A (aleph2In N.carrier) ∧
        IsDominatingIn N.carrier A :=
  (byRecipe builds_martin_towerFamily_dominating).exists_model

end TopologyByExample.Forcing.Signed
