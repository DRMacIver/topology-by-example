/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Prepared
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingCohen
public import TopologyByExample.Forcing.ConvergenceModels.Internal
public import TopologyByExample.Forcing.TightnessKept.Iterate
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetColumns.Tests
import all TopologyByExample.Forcing.TightnessKept.QSets

/-!
# Test two extra properties on a Q-set iteration

The profile, the splitting columns and the inseparable steps are all
read from exactly the same book and the same generic. The tree choice is
a parameter of the book.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

open TransitiveModel UniverseProfile TopologyByExample.Forcing.SplittingColumns

/-- The set of questions is infinite. -/
private theorem hasInjectionIn_omega_prod {M₀ M : Set ZFSet.{u}} [TransitiveModel M₀]
    [TransitiveModel M] {F : ZFSet.{u}} (hω₀ : ZFSet.omega.{u} ∈ M₀)
    (hF : F = b3FinSubsetsIn M₀ ZFSet.omega) (hM : M₀ ⊆ M) (hI : ZFSet.prod rndBinSeqs.{u} F ∈ M) :
    HasInjectionIn M ZFSet.omega (ZFSet.prod rndBinSeqs.{u} F) := by
  have hω := hM hω₀
  have h0 := empty_mem M
  have hFM : F ∈ M := hM (hF ▸ b3FinSubsetsIn_mem hω₀)
  have hD : Definable2 M (fun n y ↦ ∃ a ∈ F, y = ZFSet.pair ∅ a ∧ n ∈ a ∧ ∀ m ∈ a, m = n) := by
    zfdef
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hω hI hD fun n hn ↦ by
    have ha : insert n ∅ ∈ F := hF ▸ (mem_finSubsetsIn_iff hω₀).mpr
      ⟨fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hn)
        fun h ↦ (ZFSet.notMem_empty _ h).elim, finite_insert (by simp)⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨empty_mem_rndBinSeqs, ha⟩, _, ha, rfl,
      ZFSet.mem_insert _ _, fun m hm ↦ (ZFSet.mem_insert_iff.mp hm).elim id
        fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  refine ⟨f, hf, hff, fun m hm n hn y _ h1 h2 ↦ ?_⟩
  obtain ⟨a, -, ha, hma, -⟩ := hfs m hm
  obtain ⟨b, -, hb, -, hnb⟩ := hfs n hn
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) h1] at ha
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) h2] at hb
  exact hnb m ((ZFSet.pair_inj.mp (ha.symm.trans hb)).2 ▸ hma)

/-- The last model of the iteration satisfies the splitting columns condition. -/
private theorem splittingColumnsIn_of_ready {M₀ M : CTM.{u}} {d : EscapeData.{u}} {B : Book M}
    {s : Prop} {G : Set ZFSet.{u}} {hG : IsGeneric (B.poset B.index_top) G}
    (h : M₀.carrier ⊆ M.carrier ∧ GCHIn M.carrier ∧ d.Z = powersetIn M₀.carrier ZFSet.omega ∧
      d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega ∧ (∃ j ∈ M.carrier, IsJoin d j) ∧
      B.Ready d (ZFSet.prod rndBinSeqs d.F) s ∧ B.Tame d (ZFSet.prod rndBinSeqs d.F))
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier)
    (hp : PowerAleph1EqContinuumIn (M.extend _ hG).carrier) :
    SplittingColumnsIn (M.extend _ hG).carrier := by
  obtain ⟨hsub, hGCH, hZ, hF, ⟨j, hj, hJ⟩, hr, hTame⟩ := h
  exact (splittingColumnsIn_iff hc).mpr ⟨hp, hr.smallTestsIn hGCH hTame
    (hasInjectionIn_omega_prod omega_mem hF hsub hr.questions) hj hJ hG hsub hZ hF⟩

/-- Both choices of tree bookkeeping, with the whole joint conclusion. -/
theorem qset_columns (sh : Bool) : CTM.Builds Ground fun N : CTM.{u} =>
    (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      InseparableStepsIn N.carrier := by
  apply prepare_cohen.step
  rintro M ⟨M₀, d, h⟩
  obtain ⟨B, hr, ht, hcode⟩ := h.cohenBook sh
  refine CTM.Next.of_change M (B.poset B.index_top)
    (fun he => continuumEqAleph2In_implies_not_chIn he.2.1 (gchIn_implies_chIn h.gch)) ?_
  intro G hG
  obtain ⟨hT, hQ, htow, hfit⟩ := hcode G hG
  obtain ⟨hc, hp⟩ := hr.cardinals h.gch hG
  have hd := And.intro h.sub (And.intro h.gch (And.intro h.labels
    (And.intro h.finite (And.intro h.join (And.intro hr ht)))))
  exact ⟨hfit.coding hT hQ htow, hc, splittingColumnsIn_of_ready hd hc hp,
    inseparableStepsIn_of_ready hd⟩

end Signed

namespace SplittingColumns

open UniverseProfile

/-- Splitting columns and inseparable steps hold together in the two Q-set iterations. -/
theorem realised_qset_columns_steps (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      InseparableStepsIn N.carrier :=
  (Signed.byRecipe (Signed.qset_columns sh)).exists_model

/-- The splitting columns condition is consistent with `𝔠 = ℵ₂` and the profile
`𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)` with an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qset_tree_splittingColumns :
    ∃ N : CTM.{u}, (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨N, hp, h, hs, -⟩ := realised_qset_columns_steps.{u} false
  exact ⟨N, hp, h, hs⟩

/-- The splitting columns condition is consistent with `𝔠 = ℵ₂` and the profile
`𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)` with an uncountable `Q`-set and no Souslin trees. -/
theorem realised_qset_noTree_splittingColumns :
    ∃ N : CTM.{u}, (withQSet true false true true false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨N, hp, h, hs, -⟩ := realised_qset_columns_steps.{u} true
  exact ⟨N, hp, h, hs⟩

end SplittingColumns

end TopologyByExample.Forcing
