/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeTheorem
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.Boolean.History
import TopologyByExample.Forcing.CaptureFinal.Models
import TopologyByExample.Forcing.CaptureFinal.Transfer
import TopologyByExample.Forcing.CaptureSymmetry.Split
import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.Layer009

/-!
# Canonical `CaptureModels` entrypoints for `2 power S` and `2 plain S`

Exports clean, `Wip/`-free entrypoints in `TopologyByExample.Forcing.CaptureModels`
re-wrapping the verified `CaptureFinal.Models` results together with explicit
`CTM.History` witnesses from any `SmallDiamondBase` ground
(`CHIn ∧ DiamondIn ∧ 2^ℵ₁ ≤ ℵ₂`):

- `2 power S` (`withoutTree true false true true false true false false`):
  - `realised_capture_power_noTree`
  - `history_capture_power_noTree_of_powerBase` (3-step `CTM.History`)
  - `ch_history_capture_power_noTree` (4-step `CTM.History` from `CHIn`)
  - `smallDiamond_history_capture_power_noTree` (4-step `CTM.History` with strict growth)
- `2 plain S` (`withoutTree false false true true false true false false`):
  - `realised_capture_plain_noTree`
  - `collapse_history_capture_plain_noTree` (1-step `collapseAleph2Poset` `CTM.History`)
  - `history_capture_plain_noTree_of_powerBase` (4-step `CTM.History`)
  - `ch_history_capture_plain_noTree` (5-step `CTM.History` from `CHIn`)
  - `smallDiamond_history_capture_plain_noTree` (5-step `CTM.History` with strict growth)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureModels

open TransitiveModel CaptureSymmetry UniverseProfile

/-! ### 1. Realisability entrypoints -/

/-- Canonical `CaptureModels` realisability entrypoint for `2 power S`:
`(withoutTree true false true true false true false false).Realised.{u}`. -/
theorem realised_capture_power_noTree :
    (withoutTree true false true true false true false false).Realised.{u} :=
  UniverseProfile.realised_capture_power_noTree

/-- Canonical `CaptureModels` realisability entrypoint for `2 plain S`:
`(withoutTree false false true true false true false false).Realised.{u}`. -/
theorem realised_capture_plain_noTree :
    (withoutTree false false true true false true false false).Realised.{u} :=
  UniverseProfile.realised_capture_plain_noTree

/-! ### 2. Strict-growth and `PowerBase` preparation helpers -/

/-- From any `M : CTM.{u}` satisfying `CHIn M.carrier`, a single `Add(ω₁, ω₃)` forcing
step produces an extension `M_pow` satisfying `PowerBase M_pow`
(`CH`, `⋄`, `2^ℵ₁ > ℵ₂`). -/
theorem exists_powerBase_step {M : CTM.{u}} (hCH : CHIn M.carrier) :
    ∃ (M_pow : CTM.{u}), PowerBase M_pow ∧ Nonempty (CTM.Step M M_pow) := by
  have h₃ := alephNatIn_mem (M := M.carrier) 3
  let Q := addOmega1Poset M.carrier _ h₃
  obtain ⟨H, hH, -⟩ := exists_generic M Q Q.one_mem_P
  let M_pow := M.extend Q hH
  have hcl := addOmega1Poset_isCountablyClosed h₃
  have hcc := addOmega1Poset_aleph2_cc_of_ch hCH h₃
  have h3 : alephNatIn M_pow.carrier 3 = alephNatIn M.carrier 3 :=
    aleph2CC_and_countablyClosed_preserves_alephNat M Q hcl hcc hH 3
  have hd := addOmega1Poset_forces_diamondIn M h₃
    (omega_subset_alephNatIn 3 ZFSet.omega_zero) hH
  have hlarge : ¬ HasInjectionIn M_pow.carrier
      (powersetIn M_pow.carrier (aleph1In M_pow.carrier)) (aleph2In M_pow.carrier) :=
    fun hinj ↦ by
    have hinj3 : HasInjectionIn M_pow.carrier (alephNatIn M_pow.carrier 3)
        (powersetIn M_pow.carrier (aleph1In M_pow.carrier)) := by
      rw [h3]
      exact addOmega1Poset_adds_kappa_subsets M h₃ hH
    have hcomp := hasInjectionIn_trans (alephNatIn_mem 3)
      (powersetIn_mem aleph1In_mem) aleph2In_mem hinj3 hinj
    exact not_hasInjectionIn_cardSuccIn (M := M_pow.carrier) aleph2In_mem hcomp
  exact ⟨M_pow, ⟨diamondIn_implies_chIn hd, hd, hlarge⟩, ⟨CTM.Step.ofGeneric M Q hH⟩⟩

private theorem strict_sub_of_ch_not_largeBounding
    {M W : CTM.{u}} {lp : Bool} (hsub : M.carrier ⊆ W.carrier) (hCH : CHIn M.carrier)
    (hholds : (withoutTree lp false true true false true false false).Holds W.carrier) :
    M.carrier ⊂ W.carrier :=
  ⟨hsub, fun hr ↦ by
    have hb : ¬ BoundingNumberEqAleph1In W.carrier := by
      simpa [withoutTree, withTree] using hholds.largeBounding
    exact hb (CTM.eq_of_carrier_eq (Set.Subset.antisymm hsub hr) ▸
      chIn_implies_boundingNumberEqAleph1In hCH)⟩

/-! ### 3. `2 power S` history theorems -/

/-- Starting from any `M : CTM.{u}` satisfying `PowerBase M` (`CH`, `⋄`, `2^ℵ₁ > ℵ₂`),
there is a 3-step `CTM.History M N` realising `2 power S` with `𝔠 = ℵ₂` and
strict growth `M.carrier ⊂ N.carrier`. -/
theorem history_capture_power_noTree_of_powerBase {M : CTM.{u}} (hP : PowerBase M) :
    ∃ (N : CTM.{u}), M.carrier ⊂ N.carrier ∧
      (withoutTree true false true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧
      ∃ hist : CTM.History M N, hist.length = 3 := by
  obtain ⟨N, hholds, hcont, P₁, G₁, hG₁, P₂, G₂, hG₂, P₃, G₃, hG₃, rfl⟩ :=
    exists_history_capture_power_noTree M hP.ch hP.diamond hP.large
  let hist : CTM.History M (((M.extend P₁ hG₁).extend P₂ hG₂).extend P₃ hG₃) :=
    .cons (.ofGeneric M P₁ hG₁)
      (.cons (.ofGeneric _ P₂ hG₂)
        (.cons (.ofGeneric _ P₃ hG₃) (.nil _)))
  exact ⟨_, strict_sub_of_ch_not_largeBounding hist.subset hP.ch hholds,
    hholds, hcont, hist, rfl⟩

/-- Starting from any `M : CTM.{u}` satisfying `CHIn M.carrier`, there is a 4-step
`CTM.History M N` realising `2 power S` with `𝔠 = ℵ₂` and strict growth
`M.carrier ⊂ N.carrier`. -/
theorem ch_history_capture_power_noTree {M : CTM.{u}} (hCH : CHIn M.carrier) :
    ∃ (N : CTM.{u}), M.carrier ⊂ N.carrier ∧
      (withoutTree true false true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧
      ∃ hist : CTM.History M N, hist.length = 4 := by
  obtain ⟨M_pow, hP, ⟨step⟩⟩ := exists_powerBase_step hCH
  obtain ⟨N, -, hholds, hcont, tail, hlen⟩ := history_capture_power_noTree_of_powerBase hP
  let hist : CTM.History M N := .cons step tail
  exact ⟨N, strict_sub_of_ch_not_largeBounding hist.subset hCH hholds,
    hholds, hcont, hist, by simp [hist, CTM.History.length, hlen]⟩

/-- `SmallDiamondBase` history theorem for `2 power S`, matching the signature
convention of `WideModelShell.smallDiamond_history_capture_qset_noTree_of_hooks`. -/
theorem smallDiamond_history_capture_power_noTree {M : CTM.{u}}
    (hCH : CHIn M.carrier) (_hD : DiamondIn M.carrier)
    (_hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ∃ (W : CTM.{u}), M.carrier ⊂ W.carrier ∧
      (withoutTree true false true true false true false false).Holds W.carrier ∧
      Nonempty (CTM.History M W) := by
  obtain ⟨N, hsub, hholds, -, hist, -⟩ := ch_history_capture_power_noTree hCH
  exact ⟨N, hsub, hholds, ⟨hist⟩⟩

/-! ### 4. `2 plain S` history theorems -/

/-- Explicit single-step `collapseAleph2Poset` extension transferring
`2 power S` (with `𝔠 = ℵ₂`) to `2 plain S` as a `CTM.Step`. -/
theorem collapse_step_capture_plain_noTree {W : CTM.{u}}
    (h : (withoutTree true false true true false true false false).Holds W.carrier)
    (hc : ContinuumEqAleph2In W.carrier) :
    ∃ (N : CTM.{u}),
      (withoutTree false false true true false true false false).Holds N.carrier ∧
      Nonempty (CTM.Step W N) := by
  have hA : powersetIn W.carrier (aleph1In W.carrier) ∈ W.carrier := powersetIn_mem aleph1In_mem
  let P := collapseAleph2Poset W.carrier _ hA
  obtain ⟨G, hG, -⟩ := exists_generic W P P.one_mem_P
  let N := W.extend P hG
  have hN := collapseAleph2_noNewAleph1Sequences W hA hG
  have hp : PowerAleph1EqContinuumIn N.carrier := by
    unfold PowerAleph1EqContinuumIn
    rw [hN.powersetIn_aleph1In_eq]
    exact hasInjectionIn_trans (hN.subset hA) aleph2In_mem (powersetIn_mem omega_mem)
      (collapseAleph2_hasInjectionIn W hA hG) (hN.continuumEqAleph2In hc).1
  have hQW : ¬ ExistsQSetIn W.carrier := fun hQ ↦
    h.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  have hQ : ¬ ExistsQSetIn N.carrier := fun hQ ↦ hQW (hN.existsQSetIn hQ)
  have ht {K : CTM.{u}} (hQ : ¬ ExistsQSetIn K.carrier) : TowerNumberEqAleph1In K.carrier := by
    by_contra ht
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  have hM {K : CTM.{u}} (hQ : ¬ ExistsQSetIn K.carrier) : ¬ MartinAxiomAleph1In K.carrier :=
    fun hm ↦ hQ (existsQSetIn_of_martinAxiomAleph1In hm)
  refine ⟨N, {
    ch := h.ch.trans hN.chIn_iff.symm
    largePower := by simp [withoutTree, withTree, hp]
    smallSplitting := h.smallSplitting.trans hN.splittingNumberEqAleph1In_iff.symm
    largeTower := h.largeTower.trans (not_congr (iff_of_true (ht hQW) (ht hQ)))
    largeBounding := h.largeBounding.trans (not_congr hN.boundingNumberEqAleph1In_iff.symm)
    largeDominating := h.largeDominating.trans (not_congr hN.dominatingNumberEqAleph1In_iff.symm)
    largeCovering := h.largeCovering.trans (not_congr hN.meagreCoveringEqAleph1In_iff.symm)
    largeUniformity := h.largeUniformity.trans (not_congr hN.meagreUniformityEqAleph1In_iff.symm)
    noQSet := h.noQSet.trans (iff_of_true hQW hQ)
    borel := h.borel.trans hN.borelIn_iff.symm
    martin := h.martin.trans (iff_of_false (hM hQW) (hM hQ))
    souslinHypothesis :=
      h.souslinHypothesis.trans (not_congr hN.existsBinarySouslinTreeIn_iff.symm)
    closedPartition := h.closedPartition.trans hN.closedPartitionIn_iff.symm },
    ⟨CTM.Step.ofGeneric W P hG⟩⟩

/-- Starting from any `M : CTM.{u}` satisfying `PowerBase M` (`CH`, `⋄`, `2^ℵ₁ > ℵ₂`),
there is a 4-step `CTM.History M N` realising `2 plain S` with strict growth
`M.carrier ⊂ N.carrier`. -/
theorem history_capture_plain_noTree_of_powerBase {M : CTM.{u}} (hP : PowerBase M) :
    ∃ (N : CTM.{u}), M.carrier ⊂ N.carrier ∧
      (withoutTree false false true true false true false false).Holds N.carrier ∧
      ∃ hist : CTM.History M N, hist.length = 4 := by
  obtain ⟨W, -, hholdsW, hcontW, hist₁, hlen₁⟩ :=
    history_capture_power_noTree_of_powerBase hP
  obtain ⟨N, hholdsN, ⟨step⟩⟩ := collapse_step_capture_plain_noTree hholdsW hcontW
  let hist : CTM.History M N := hist₁.append (.cons step (.nil N))
  exact ⟨N, strict_sub_of_ch_not_largeBounding hist.subset hP.ch hholdsN,
    hholdsN, hist, by
      have happ : ∀ {A B C : CTM.{u}} (h₁ : CTM.History A B) (h₂ : CTM.History B C),
          (h₁.append h₂).length = h₁.length + h₂.length := by
        intro A B C h₁ h₂
        induction h₁ with
        | nil => simp [CTM.History.append, CTM.History.length]
        | cons _ _ ih => simp [CTM.History.append, CTM.History.length, ih, Nat.add_right_comm]
      simp [hist, happ, hlen₁, CTM.History.length]⟩

/-- Starting from any `M : CTM.{u}` satisfying `CHIn M.carrier`, there is a 5-step
`CTM.History M N` realising `2 plain S` with strict growth `M.carrier ⊂ N.carrier`. -/
theorem ch_history_capture_plain_noTree {M : CTM.{u}} (hCH : CHIn M.carrier) :
    ∃ (N : CTM.{u}), M.carrier ⊂ N.carrier ∧
      (withoutTree false false true true false true false false).Holds N.carrier ∧
      ∃ hist : CTM.History M N, hist.length = 5 := by
  obtain ⟨M_pow, hP, ⟨step⟩⟩ := exists_powerBase_step hCH
  obtain ⟨N, -, hholds, tail, hlen⟩ := history_capture_plain_noTree_of_powerBase hP
  let hist : CTM.History M N := .cons step tail
  exact ⟨N, strict_sub_of_ch_not_largeBounding hist.subset hCH hholds,
    hholds, hist, by simp [hist, CTM.History.length, hlen]⟩

/-- `SmallDiamondBase` history theorem for `2 plain S`, matching the signature
convention of `WideModelShell.smallDiamond_history_capture_qset_noTree_of_hooks`. -/
theorem smallDiamond_history_capture_plain_noTree {M : CTM.{u}}
    (hCH : CHIn M.carrier) (_hD : DiamondIn M.carrier)
    (_hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ∃ (W : CTM.{u}), M.carrier ⊂ W.carrier ∧
      (withoutTree false false true true false true false false).Holds W.carrier ∧
      Nonempty (CTM.History M W) := by
  obtain ⟨N, hsub, hholds, hist, -⟩ := ch_history_capture_plain_noTree hCH
  exact ⟨N, hsub, hholds, ⟨hist⟩⟩

end TopologyByExample.Forcing.CaptureModels
