/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.NoTreeTheorem
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Capture.Mixed.Final.Transfer
import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Split
import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.Universe.QSet

/-!
# Large-power and plain Souslin-hypothesis capture models

Certifies the two remaining Track A universe profiles natively on
`Forcing.Boolean.Elementary`:
- `realised_capture_power_noTree`:
  `(withoutTree true false true true false true false false).Realised.{u}`
- `realised_capture_plain_noTree`:
  `(withoutTree false false true true false true false false).Realised.{u}`
- `exists_history_capture_power_noTree`:
  starting from any `M : CTM.{u}` satisfying `CH`, `⋄`, and `2^ℵ₁ > ℵ₂`, yields an
  explicit three-step forcing extension `M → M₁ → M₂ → N` realising
  `withoutTree true false true true false true false false` with `𝔠 = ℵ₂`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CaptureSymmetry CaptureFinal

/-- Starting from any countable transitive model `M` satisfying `CH`, `⋄`, and `2^ℵ₁ > ℵ₂`,
there is a three-step generic extension `M → M₁ → M₂ → N` realising the large-power
Souslin-hypothesis profile `withoutTree true false true true false true false false`
with `𝔠 = ℵ₂`. -/
theorem exists_history_capture_power_noTree (M : CTM.{u})
    (hch : CHIn M.carrier) (hdiam : DiamondIn M.carrier)
    (hlarge : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ∃ (N : CTM.{u}),
      (withoutTree true false true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧
      ∃ (P₁ : ForcingPoset M.carrier) (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric P₁ G₁)
        (P₂ : ForcingPoset (M.extend P₁ hG₁).carrier) (G₂ : Set ZFSet.{u}) (hG₂ : IsGeneric P₂ G₂)
        (P₃ : ForcingPoset ((M.extend P₁ hG₁).extend P₂ hG₂).carrier) (G₃ : Set ZFSet.{u})
        (hG₃ : IsGeneric P₃ G₃),
        N = ((M.extend P₁ hG₁).extend P₂ hG₂).extend P₃ hG₃ := by
  let hP : PowerBase M := ⟨hch, hdiam, hlarge⟩
  obtain ⟨sd⟩ := exists_sourceData hP
  let P₁ := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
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
  have h3eq : alephNatIn N.carrier 3 = alephNatIn W.carrier 3 :=
    aleph3In_eq_of_aleph2CC W P₃ hord_cc hG₃ hcov.aleph1
  obtain ⟨hcell, hcont⟩ :=
    cell_withoutTree_of_omegaCovers hcov hprof.cell hprof.continuum hprof.aleph3_inj h3eq
  have hnoT : ¬ ExistsBinarySouslinTreeIn N.carrier :=
    fun ⟨T, hTN, hT⟩ ↦ no_binary_souslin_tree_final sd hG₁ hG₂ hG₃ hTN hT
  have hQ : ¬ ExistsQSetIn N.carrier := fun hQ ↦
    hcell.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  have ht : TowerNumberEqAleph1In N.carrier := by
    by_contra ht
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  have hholds : (withoutTree true false true true false true false false).Holds N.carrier := {
    ch := hcell.ch
    largePower := hcell.largePower
    smallSplitting := hcell.smallSplitting
    largeTower := by simp [withoutTree, withTree, ht]
    largeBounding := hcell.largeBounding
    largeDominating := hcell.largeDominating
    largeCovering := hcell.largeCovering
    largeUniformity := hcell.largeUniformity
    noQSet := by simp [withoutTree, withTree, hQ]
    borel := hcell.borel
    martin := by
      simpa [withoutTree, withTree] using fun h ↦ hQ (existsQSetIn_of_martinAxiomAleph1In h)
    souslinHypothesis := by simp [withoutTree, hnoT]
    closedPartition := hcell.closedPartition }
  exact ⟨N, hholds, hcont, P₁, G₁, hG₁, P₂, G₂, hG₂, P₃, G₃, hG₃, rfl⟩

/-- Realisability of the large-power Souslin-hypothesis profile
`withoutTree true false true true false true false false`. -/
theorem realised_capture_power_noTree :
    (withoutTree true false true true false true false false).Realised.{u} := by
  obtain ⟨M, hP⟩ := exists_powerBase.{u}
  obtain ⟨N, hholds, -, -⟩ := exists_history_capture_power_noTree M hP.ch hP.diamond hP.large
  exact ⟨N, hholds⟩

/-- Realisability of the plain Souslin-hypothesis profile
`withoutTree false false true true false true false false`, obtained by collapsing `2^ℵ₁`
to `ℵ₂` over the large-power model. -/
theorem realised_capture_plain_noTree :
    (withoutTree false false true true false true false false).Realised.{u} := by
  obtain ⟨M, hP⟩ := exists_powerBase.{u}
  obtain ⟨sd⟩ := exists_sourceData hP
  let P₁ := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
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
  have h3eq : alephNatIn N.carrier 3 = alephNatIn W.carrier 3 :=
    aleph3In_eq_of_aleph2CC W P₃ hord_cc hG₃ hcov.aleph1
  obtain ⟨hcell, hcont⟩ :=
    cell_withoutTree_of_omegaCovers hcov hprof.cell hprof.continuum hprof.aleph3_inj h3eq
  have hnoT : ¬ ExistsBinarySouslinTreeIn N.carrier :=
    fun ⟨T, hTN, hT⟩ ↦ no_binary_souslin_tree_final sd hG₁ hG₂ hG₃ hTN hT
  exact realised_withoutTree_of_power N hcell hnoT hcont

end TopologyByExample.Forcing.UniverseProfile
