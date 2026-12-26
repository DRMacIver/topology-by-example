/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.NoTreeTheorem
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Capture.Mixed.Final.Transfer
import TopologyByExample.Forcing.Capture.Mixed.Symmetry.HorizontalProfile
import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Split
import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.Universe.QSet

/-!
# Souslin's hypothesis in the capture models with a small covering number

Over a ground model with `CH`, `⋄` and `2^ℵ₁ > ℵ₂`, three forcings give a model of `𝔠 = ℵ₂` without
Souslin trees and without uncountable `Q`-sets, in which `cov(ℳ) = ℵ₁` and `𝔰` and `𝔟` are larger.

* `history_capture_power_noTree`: the model, as a forcing extension of the given ground model.
* `realised_capture_power_noTree`: the profile with `2^ℵ₁ > 𝔠`.
* `realised_capture_plain_noTree`: the profile with `2^ℵ₁ = 𝔠`, after a collapse.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CaptureSymmetry CaptureFinal

/-- Over a ground with CH, diamond and `2^ℵ₁ > ℵ₂`, three forcing steps give the large-power
profile with Souslin's hypothesis and `𝔠 = ℵ₂`. -/
theorem history_capture_power_noTree {M : CTM.{u}} (hP : PowerBase M) :
    ∃ N : CTM.{u}, (withoutTree true false true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Nonempty (M.History N) := by
  obtain ⟨sd⟩ := exists_sourceData hP
  let P₁ := fullPrep M
  obtain ⟨G₁, hG₁, -⟩ := exists_generic M P₁ P₁.one_mem_P
  let L := sd.toSource.layout hG₁
  let hκδ := sd.toSource.last hG₁
  let P₂ := L.hor hκδ
  obtain ⟨G₂, hG₂, -⟩ := exists_generic (M.extend P₁ hG₁) P₂ P₂.one_mem_P
  let W := L.world hG₂
  let P₃ := L.order hG₂
  obtain ⟨G₃, hG₃, -⟩ := exists_generic W P₃ P₃.one_mem_P
  let N := W.extend P₃ hG₃
  obtain ⟨X₁, hX₁⟩ := sd.guided hG₁
  have hprof : HorProfile W.carrier := sd.horProfile hG₁ hG₂
  have hord_cc : HasAleph2CC W.carrier P₃ :=
    layout_order_aleph2CC sd hG₁ hX₁ hκδ (by rw [sd.toSource.second hG₁]) hG₂
  have hord_nn : NoNewReals.NoNew P₃ :=
    noNew_of_quiet ((hX₁.preserved hκδ).quiet hG₂)
  have hcov : OmegaCovers W.carrier N.carrier :=
    omegaCovers_of_noNew_aleph2CC W P₃ hord_nn hord_cc hG₃
  have hprofN : HorProfile N.carrier := hprof.of_omegaCovers hcov
    (aleph3In_eq_of_aleph2CC P₃ hord_cc hG₃ hcov.aleph1)
  have hcell : (withoutTree true false true true false true false false).Cell N.carrier :=
    { hprofN.cell with }
  have hnoT : ¬ ExistsBinarySouslinTreeIn N.carrier :=
    fun ⟨T, hTN, hT⟩ ↦ no_binary_souslin_tree_final sd hG₁ hG₂ hG₃ hTN hT
  have hQ : ¬ ExistsQSetIn N.carrier := fun hQ ↦
    hcell.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  have ht : TowerNumberEqAleph1In N.carrier := by
    by_contra ht
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  exact ⟨N, holds_of_cell hcell (iff_of_true rfl hnoT) (iff_of_true rfl hQ) ht rfl rfl,
    hprofN.continuum,
    ⟨.cons (.ofGeneric M P₁ hG₁)
      (.cons (.ofGeneric _ P₂ hG₂) (.cons (.ofGeneric _ P₃ hG₃) (.nil _)))⟩⟩

/-- Realisability of the large-power Souslin-hypothesis profile
`withoutTree true false true true false true false false`. -/
theorem realised_capture_power_noTree :
    (withoutTree true false true true false true false false).Realised.{u} := by
  obtain ⟨_, hM⟩ := exists_powerBase.{u}
  obtain ⟨N, h, -⟩ := history_capture_power_noTree hM
  exact ⟨N, h⟩

/-- Realisability of the plain Souslin-hypothesis profile
`withoutTree false false true true false true false false`, obtained by collapsing `2^ℵ₁`
to `ℵ₂` over the large-power model. -/
theorem realised_capture_plain_noTree :
    (withoutTree false false true true false true false false).Realised.{u} := by
  obtain ⟨_, hM⟩ := exists_powerBase.{u}
  obtain ⟨N, h, hc, -⟩ := history_capture_power_noTree hM
  exact realised_of_collapse N rfl h hc

end TopologyByExample.Forcing.UniverseProfile
