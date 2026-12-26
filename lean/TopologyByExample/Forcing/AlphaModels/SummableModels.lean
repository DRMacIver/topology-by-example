/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.AlphaModels.FairGround
import TopologyByExample.Forcing.AlphaModels.FairMixed
import TopologyByExample.Forcing.AlphaModels.SummableReals
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Models with a small splitting number and without small hitting subfamilies

A finite support iteration of length `ω₂` of the poset of strings, over a model of the continuum
hypothesis, gives `𝔠 = ℵ₂`, `𝔰 = ℵ₁`, `𝔟 = cov(ℳ) = non(ℳ) = ℵ₂` and an `ω`-hitting family without
a hitting subfamily of size `ℵ₁`. The Souslin trees of the ground model survive. The ground model
decides whether `2^ℵ₁ = 𝔠`. If so, a last step which forces with a Souslin tree removes the
uncountable `Q`-sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SummableLaver UniverseProfile

/-- Forcing with a Souslin tree adds no reals, and `ℵ₁` reals of the extension are covered by `ℵ₁`
reals of the ground model. -/
private theorem escapesIn_of_treeStep {W N : CTM.{u}} (h : TreeStep W N)
    (hW : EscapesIn W.carrier) : EscapesIn N.carrier := by
  cases h with
  | refl => exact hW
  | @souslinTree S hS hT G hG =>
    have hw : ZFSet.omega.{u} ∈ W.carrier := omega_mem
    have hsub := subset_genericExtension (b3SouslinTreePoset S hS hT) hG.one_mem
    intro D hD hDω hD1
    obtain ⟨C, hC, hC1, hCω, hDC⟩ := ccc_exists_ground_cover W _
      (b3SouslinTreePoset_hasCCC S hS hT) hG hD (powersetIn_mem hw) (fun x hx ↦ by
        obtain ⟨hxN, hxw⟩ := (mem_powersetIn omega_mem).mp (hDω hx)
        exact (mem_powersetIn hw).mpr
          ⟨souslinTree_subset_mem W hS hT hG hxN hw isCountableIn_omega hxw, hxw⟩) hD1
    obtain ⟨A, hA, hAi, hAC⟩ := hW C hC hCω hC1
    exact ⟨A, hsub hA, hAi, fun T hT ↦ hAC T (hDC hT)⟩

/-- The iteration of the poset of strings over a model of the continuum hypothesis. -/
private theorem exists_string_extension (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      EscapesIn (M.extend P hG).carrier ∧
      ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend P hG).carrier T := by
  obtain ⟨b, hb, hbf, hbook⟩ := summablePoset.exists_book M hCH
  obtain ⟨X, hX, Y, hY, hfX, hfY, hc⟩ := exists_fair hCH
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have e1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have e2 : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M P hccc hG
  have hbook' (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :=
    let ⟨h1, h2⟩ := hbook β hβ
    (⟨h1, fun K hK ↦ (h2 K hK).2⟩ : _ ∧ _)
  have hfair {X} (hX : X ∈ M.carrier) (hfX : Fair M.carrier X (aleph1In M.carrier)) :=
    fair_mixed M hb hbf hX (empty_mem _) hfX
      (fun β hβ ↦ ⟨(hbook' β hβ).1, fun K hK ↦ .inl ((hbook' β hβ).2 K hK)⟩) _ hκ G hG
  have h1 := hfair hX hfX
  have h2 := hfair hY hfY
  rw [← e1] at h1 h2 hc
  have hsplit := h1.eventuallySplits (hsub hX) h2 (hsub hY) hc
  obtain ⟨hB, hC, hE⟩ := 
    not_bounding_not_meagreCovering_escapes_of_cofinal M hb hbf (fun α₀ hα₀ ↦
      ⟨_, isLimitOrdinal_aleph2In.2.2 _ hα₀, ZFSet.mem_insert _ _, (hbook' _ _).2⟩) hG
  have hnCH : ¬ CHIn N := fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h)
  have hle : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N) := e2.symm ▸
    b3_ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG
  exact ⟨P, G, hG, hccc, hasInjectionIn_fsDomain_aleph2,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH,
      hle⟩, hsplit.splittingNumberEqAleph1In (hsub hX), hB, hC, hE,
    fun T hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ _ Gβ hGβ ↦ ((hbook β hβ).choose_spec Gβ hGβ).1) hκ hG hT hTS⟩

namespace UniverseProfile

private theorem string_cell {N : CTM.{u}} (h : ContinuumEqAleph2In N.carrier)
    (h1 : SplittingNumberEqAleph1In N.carrier) (hb : ¬ BoundingNumberEqAleph1In N.carrier)
    (hc : ¬ MeagreCoveringEqAleph1In N.carrier)
    (p : Bool) (hp : p ↔ ¬ PowerAleph1EqContinuumIn N.carrier) :
    (withTree p true true true true true false false).Cell N.carrier := by
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withTree, *]

/-- The profile `realised_hechler`, with `𝔠 = ℵ₂` and without small hitting subfamilies. -/
theorem realised_hechler_not_hitting : ∃ N : CTM.{u},
    (withTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨P, G, hG, hccc, hP, hc, hs, hB, hC, hE, hT⟩ :=
    exists_string_extension M (gchIn_implies_chIn hGCH)
  obtain ⟨-, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hP hGCH hG
  have hp : PowerAleph1EqContinuumIn (M.extend P hG).carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 hc.1
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair _ (string_cell hc hs hB hC false (by simp [hp]))
    (hN _ (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq M P hccc hG) (hT W hW hWT))
    (by simp) (by simp)
  exact ⟨N, h, hMN.lastStep.continuumEqAleph2In hc,
    (escapesIn_of_treeStep hMN hE).not_smallHittingSubfamiliesIn⟩

/-- The profile `realised_hechler_power`, with `𝔠 = ℵ₂` and without small hitting subfamilies. -/
theorem realised_hechler_power_not_hitting : ∃ N : CTM.{u},
    (withTree true true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨P, G, hG, hccc, -, hc, hs, hB, hC, hE, hST⟩ := exists_string_extension M hCH
  have hp' : ¬ PowerAleph1EqContinuumIn (M.extend P hG).carrier :=
    not_powerAleph1EqContinuumIn_of_extension M P hG (ccc_alephNatIn_eq M P hccc hG) hc.2 hp
  have hQ : ¬ ExistsQSetIn (M.extend P hG).carrier := fun h ↦ hp' h.powerAleph1EqContinuumIn
  have ht : TowerNumberEqAleph1In (M.extend P hG).carrier :=
    by_contra fun ht ↦ hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  exact ⟨M.extend P hG, (string_cell hc hs hB hC true (by simp [hp'])).holds
    ⟨T, subset_genericExtension P hG.one_mem hT, hST T hT hTS⟩ hQ ht rfl rfl rfl rfl, hc,
    hE.not_smallHittingSubfamiliesIn⟩

assert_standard_axioms realised_hechler_not_hitting
assert_standard_axioms realised_hechler_power_not_hitting

end UniverseProfile

end TopologyByExample.Forcing
