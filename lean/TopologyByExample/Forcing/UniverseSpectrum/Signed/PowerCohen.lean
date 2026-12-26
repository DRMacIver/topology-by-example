/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.PowerBase
public import TopologyByExample.Forcing.Boolean.Steps
import TopologyByExample.Forcing.SmallSplitting.CohenSplitting
import TopologyByExample.Forcing.SmallSplitting.CohenTree
import TopologyByExample.Forcing.SmallSplitting.DiagonalConsequences
import TopologyByExample.Forcing.Precaliber.MartinAxiom
import all TopologyByExample.Forcing.Examples.LargeMAModel

/-!
# A Cohen extension retaining a small splitting family

Over any endpoint of the large iteration add one Cohen real by finite
binary strings. The splitting argument works in any ground, and the
cardinal calculation uses the stronger splitting property retained from
the first step. This adapts `SmallSplitting.Power`, using the coding of
strings by Claude (Anthropic's AI model) in `SmallSplitting.CohenReal`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel CohenReal CccPrecaliber

theorem realPoset_splits {M : Set ZFSet.{u}} [TransitiveModel M] : (realPoset M).Splits := by
  intro p hp
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hp
  obtain ⟨q, hq, hlen, hqv⟩ := exists_ext m (Nat.le_succ _) (fun _ ↦ True)
  obtain ⟨r, hr, hlen', hrv⟩ := exists_ext m (Nat.le_succ _) (fun _ ↦ False)
  refine ⟨_, zfNat_mem_omega q, _, zfNat_mem_omega r, realPoset_le.mpr hq,
    realPoset_le.mpr hr, ?_⟩
  rintro ⟨s, hs, hsq, hsr⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hs
  have hbit : len m ∈ bits n :=
    ((realPoset_le.mp hsq).2 _ (by rw [hlen]; exact Nat.lt_succ_self _)).mpr
      ((hqv _ le_rfl (Nat.lt_succ_self _)).mpr trivial)
  exact (hrv _ le_rfl (Nat.lt_succ_self _)).mp
    (((realPoset_le.mp hsr).2 _ (by rw [hlen']; exact Nat.lt_succ_self _)).mp hbit)

theorem builds_largeTowerNumber_splitting_power :
    CTM.Builds Ground.{u} fun N ↦ (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier := by
  refine builds_manySplit_power.step fun M hm ↦ ?_
  obtain ⟨hMA, hS, hp, -⟩ := hm
  refine CTM.Next.of_splits (realPoset M.carrier) realPoset_splits fun G hG ↦ ?_
  have hd := (diagonalIn_of_not_existsCccComplexIn
    (martinAxiomAleph1In_iff_not_existsCccComplexIn.mp hMA)).extend M hG
  have ht := CohenTree.existsBinarySouslinTreeIn_extend M hG
  exact ⟨UniverseProfile.holds_largeTowerNumber hd.not_towerNumberEqAleph1In
    hd.not_meagreCoveringEqAleph1In
    (fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h ht) false (by simp [ht]),
    (hS.extend M hG).splittingNumberLeAleph2In, hp.cohen M hG⟩

/-- A Souslin tree, large tower number and small splitting cube in a single model. -/
theorem _root_.TopologyByExample.Forcing.exists_ctm_largeTowerNumber_splitting_power :
    ∃ N : CTM.{u}, (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier :=
  (byRecipe builds_largeTowerNumber_splitting_power).exists_model

end TopologyByExample.Forcing.Signed
