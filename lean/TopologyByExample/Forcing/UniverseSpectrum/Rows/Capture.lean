/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PowerBase
public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Sentence
public import TopologyByExample.Forcing.Boolean.Lottery.Selection
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CaptureFinal.Models
import TopologyByExample.Forcing.CaptureModels.Ready
import TopologyByExample.Forcing.CaptureSmall.Model
import TopologyByExample.Forcing.CapturePatterns.Chain
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Forcing.Examples.RandomCichonBase
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Rows

/-!
# Uniform Boolean recipes for the four capture models with a Souslin tree

The four models from `Forcing.CaptureModels.Trees` work over any ground
satisfying GCH and containing a binary Souslin tree. For large power we
reuse `Pattern.builds_powerBase`. For small power with diamond we add
`ℵ₂` subsets of `ω₁` using `addOmega1Poset`, keeping `2^ℵ₁ ≤ ℵ₂`.
Each resulting finite history is upgraded to a strict uniform forcing step
using `CTM.Builds.of_history` and the closed sentence for its thirteen-property
profile.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel CaptureIteration.Plan CaptureStart CapturePatterns

/-- Adding subsets of `ω₁` splits every condition whenever the index set is nonempty. -/
private theorem addOmega1Poset_splits {M : Set ZFSet.{u}} [TransitiveModel M] {κ α : ZFSet.{u}}
    (hκ : κ ∈ M) (hα : α ∈ κ) : (addOmega1Poset M κ hκ).Splits := by
  intro p hp
  obtain ⟨hpM, hsub, hfn, hcnt⟩ := (mem_addOmega1Poset_P hκ).mp hp
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hαM : α ∈ M := trans hκ hα
  have hdom : dom p ∈ M := dom_mem hpM
  have hne : ∃ β ∈ aleph1In M, ZFSet.pair α β ∉ dom p := by
    by_contra! hall
    obtain ⟨f, hf, hfi, hfs⟩ := hcnt
    let g := ZFSet.pairSep (fun β n => ZFSet.pair (ZFSet.pair α β) n ∈ f)
      (aleph1In M) ZFSet.omega
    have hgM : g ∈ M :=
      pairSep_mem (by zfdef) h1 omega_mem
    have hg : HasInjectionIn M (aleph1In M) ZFSet.omega := by
      refine ⟨g, hgM, ⟨fun z hz => by
          obtain ⟨β, hβ, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hβ, hn⟩,
        fun β hβ => by
          obtain ⟨n, hn, huniq⟩ := hfi.2 _ (hall β hβ)
          have hnω := (ZFSet.pair_mem_prod.mp (hfi.1 hn)).2
          exact ⟨n, ZFSet.mem_pairSep.mpr ⟨β, hβ, n, hnω, rfl, hn⟩,
            fun m hm => by
              obtain ⟨_, _, _, _, he, hpm⟩ := ZFSet.mem_pairSep.mp hm
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
              exact huniq m hpm⟩⟩,
        fun β₁ hβ₁ β₂ hβ₂ n hn h1 h2 => by
          obtain ⟨_, _, _, _, e1, hp1⟩ := ZFSet.mem_pairSep.mp h1
          obtain ⟨_, _, _, _, e2, hp2⟩ := ZFSet.mem_pairSep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
          exact (ZFSet.pair_inj.mp (hfs (ZFSet.pair α β₁) (hall β₁ hβ₁)
            (ZFSet.pair α β₂) (hall β₂ hβ₂) n hn hp1 hp2)).2⟩
    exact not_isCountableIn_aleph1In hg
  obtain ⟨β, hβ, hnot⟩ := hne
  let a := ZFSet.pair α β
  have ha : a ∈ M := pair_mem hαM (trans h1 hβ)
  let q (i : ℕ) := insert (ZFSet.pair a (zfNat.{u} i)) p
  have hq (i : ℕ) (hi : i < 2) : (addOmega1Poset M κ hκ).Le (q i) p := by
    rw [addOmega1Poset_le_iff hκ, mem_addOmega1Poset_P hκ]
    refine ⟨⟨insert_mem (pair_mem ha (trans omega_mem (zfNat_mem_omega i))) hpM, ?_,
      isFunction_insert_pair hfn hnot, ?_⟩, hp, fun _ h => ZFSet.mem_insert_of_mem _ h⟩
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hβ⟩, zfNat_mem_iff.mpr hi⟩
      · exact hsub hz
    · rw [show q i = insert (ZFSet.pair a (zfNat i)) p from rfl, dom_insert_pair]
      exact isCountableIn_insert ha hdom hcnt
  have h0 := hq 0 (by decide)
  have h1' := hq 1 (by decide)
  refine ⟨q 0, h0.mem_left, q 1, h1'.mem_left, h0, h1', ?_⟩
  rintro ⟨r, hr, hr0, hr1⟩
  have hrf := ((mem_addOmega1Poset_P hκ).mp hr).2.2.1
  exact Nat.zero_ne_one (zfNat_injective (hrf.2 a _ _
    (((addOmega1Poset_le_iff hκ).mp hr0).2.2 (ZFSet.mem_insert _ _))
    (((addOmega1Poset_le_iff hκ).mp hr1).2.2 (ZFSet.mem_insert _ _))))

/-- A CH ground with diamond and small power at `ℵ₁`. -/
@[expose] def SmallDiamondBase (N : CTM.{u}) : Prop :=
  CHIn N.carrier ∧ DiamondIn N.carrier ∧
    HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier)

/-- From any GCH ground, adding `ℵ₂` subsets of `ω₁` preserves CH and
`2^ℵ₁ ≤ ℵ₂` while forcing diamond. -/
theorem builds_smallDiamondBase : CTM.Builds CommonGround SmallDiamondBase.{u} := by
  apply CTM.Builds.single
  rintro M ⟨hg, -⟩
  have hCH := gchIn_implies_chIn hg
  have hκ := aleph2In_mem (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
  let P := addOmega1Poset M.carrier (aleph2In M.carrier) hκ
  have hcl := addOmega1Poset_isCountablyClosed hκ
  have hcc := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  refine CTM.Next.of_splits P (addOmega1Poset_splits hκ h0) fun G hG ↦ ?_
  have h1 := countablyClosed_aleph1In_eq M P hcl hG
  have h2 := aleph2CC_and_countablyClosed_preserves_alephNat M P hcl hcc hG 2
  refine ⟨countablyClosed_preserves_chIn M P hcl hG hCH,
    addOmega1Poset_forces_diamondIn M hκ h0 hG, ?_⟩
  rw [h1, show aleph2In (M.extend P hG).carrier = aleph2In M.carrier from h2]
  exact addOmega1Poset_powerset_bound M hg hκ PartitionForcing.aleph2_regular
    PartitionForcing.omega_mem_aleph2 aleph1In_mem_aleph2In hG aleph1In_mem_aleph2In

private theorem strict_of_ch_change {M N : CTM.{u}} (hM : CHIn M.carrier)
    (hN : ¬ CHIn N.carrier) (hsub : M.carrier ⊆ N.carrier) : M.carrier ⊂ N.carrier :=
  ⟨hsub, fun hr => hN (CTM.eq_of_carrier_eq (Set.Subset.antisymm hsub hr) ▸ hM)⟩

/-- Helper: build a `CaptureIteration.Plan.Source` starting in any diamond ground. -/
private theorem exists_source (M : CTM.{u}) (hD : DiamondIn M.carrier) :
    ∃ s : Source.{u}, s.ground = M := by
  obtain ⟨X, hx⟩ := exists_setup hD
  let P := prep (aleph2In_mem (M := M.carrier))
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨⟨M, X, hx, diamondIn_implies_existsBinarySouslinTreeIn hD, G, hG⟩, rfl⟩

/-- Uniform recipe for `2 power T` over any common ground. -/
theorem uniform_capture_power :
    UniformlyPresented.{u} (withTree true false true true false true false false) := by
  refine builds_powerBase.trans (CTM.Builds.of_history (fun M _ => byRequests _ M) ?_)
  rintro M ⟨hCH, hD, hno⟩
  obtain ⟨s, rfl⟩ := exists_source M hD
  have h₃ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
    (powersetIn_mem aleph1In_mem) aleph2In_mem hno
  have hp := s.large h₃
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨d, K⟩ := s.base.speed_schedule s.length s.prepared.ch
  obtain ⟨f, B, G, hG, hcov⟩ := s.build D (empty_mem _) K (CaptureModels.idle_runs s S hb D d K)
  have he := B.power s.length s.prepared.ch s.ccc hG hp
  have hcell := s.common D K (fun _ h ↦ h) B hG hcov true (iff_of_true rfl he)
  have hT := s.souslin B.iter hG
  have hnoQ : ¬ ExistsQSetIn (s.middle.extend _ hG).carrier :=
    fun hQ => he hQ.powerAleph1EqContinuumIn
  have hv := hcell.holds (by simp [hT]) hnoQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)
    rfl rfl rfl rfl
  let step1 : CTM.Step s.ground s.middle := .ofGeneric s.ground _ s.generic
  let step2 : CTM.Step s.middle (s.middle.extend _ hG) := .ofGeneric s.middle _ hG
  let hist : CTM.History s.ground (s.middle.extend _ hG) := .cons step1 (.cons step2 (.nil _))
  exact ⟨_, strict_of_ch_change hCH (fun hc => Bool.false_ne_true (hv.ch.mpr hc)) hist.subset,
    hv, ⟨hist⟩⟩

/-- Uniform recipe for `2 plain T` over any common ground. -/
theorem uniform_capture_plain :
    UniformlyPresented.{u} (withTree false false true true false true false false) := by
  refine builds_powerBase.trans (CTM.Builds.of_history (fun M _ => byRequests _ M) ?_)
  rintro M ⟨hCH, hD, hno⟩
  obtain ⟨s, rfl⟩ := exists_source M hD
  have h₃ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
    (powersetIn_mem aleph1In_mem) aleph2In_mem hno
  have hp := s.large h₃
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨d, K⟩ := s.base.speed_schedule s.length s.prepared.ch
  obtain ⟨f, B, G, hG, hcov⟩ := s.build D (empty_mem _) K (CaptureModels.idle_runs s S hb D d K)
  have he := B.power s.length s.prepared.ch s.ccc hG hp
  have hcell := s.common D K (fun _ h ↦ h) B hG hcov true (iff_of_true rfl he)
  have hT := s.souslin B.iter hG
  have hc := B.continuum s.length s.prepared.ch s.ccc hG
  let W := s.middle.extend _ hG
  have hA : powersetIn W.carrier (aleph1In W.carrier) ∈ W.carrier := powersetIn_mem aleph1In_mem
  let Q := collapseAleph2Poset W.carrier _ hA
  obtain ⟨H, hH, -⟩ := exists_generic W Q Q.one_mem_P
  have hnoQ : ¬ ExistsQSetIn W.carrier := fun hQ => he hQ.powerAleph1EqContinuumIn
  have hv1 := hcell.holds (by simp [hT]) hnoQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)
    rfl rfl rfl rfl
  have hN := collapseAleph2_noNewAleph1Sequences W hA hH
  have hpow : PowerAleph1EqContinuumIn (W.extend Q hH).carrier := by
    unfold PowerAleph1EqContinuumIn
    rw [hN.powersetIn_aleph1In_eq]
    exact hasInjectionIn_trans (hN.subset hA) aleph2In_mem (powersetIn_mem omega_mem)
      (collapseAleph2_hasInjectionIn W hA hH) (hN.continuumEqAleph2In hc).1
  have hQ : ¬ ExistsQSetIn (W.extend Q hH).carrier :=
    fun hQ => hv1.largePower.mp rfl (hN.existsQSetIn hQ).powerAleph1EqContinuumIn
  have hQW : ¬ ExistsQSetIn W.carrier := fun hQ => hv1.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  have ht {K : CTM.{u}} (hq : ¬ ExistsQSetIn K.carrier) : TowerNumberEqAleph1In K.carrier := by
    by_contra ht
    exact hq (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  have hM {K : CTM.{u}} (hq : ¬ ExistsQSetIn K.carrier) : ¬ MartinAxiomAleph1In K.carrier :=
    fun h' => hq (existsQSetIn_of_martinAxiomAleph1In h')
  have hv : (withTree false false true true false true false false).Holds (W.extend Q hH).carrier :=
    { ch := hv1.ch.trans hN.chIn_iff.symm
      largePower := iff_of_false Bool.false_ne_true (not_not_intro hpow)
      smallSplitting := hv1.smallSplitting.trans hN.splittingNumberEqAleph1In_iff.symm
      largeTower := hv1.largeTower.trans (not_congr (iff_of_true (ht hQW) (ht hQ)))
      largeBounding := hv1.largeBounding.trans (not_congr hN.boundingNumberEqAleph1In_iff.symm)
      largeDominating :=
        hv1.largeDominating.trans (not_congr hN.dominatingNumberEqAleph1In_iff.symm)
      largeCovering := hv1.largeCovering.trans (not_congr hN.meagreCoveringEqAleph1In_iff.symm)
      largeUniformity :=
        hv1.largeUniformity.trans (not_congr hN.meagreUniformityEqAleph1In_iff.symm)
      noQSet := hv1.noQSet.trans (iff_of_true hQW hQ)
      borel := hv1.borel.trans hN.borelIn_iff.symm
      martin := hv1.martin.trans (iff_of_false (hM hQW) (hM hQ))
      souslinHypothesis :=
        hv1.souslinHypothesis.trans (not_congr hN.existsBinarySouslinTreeIn_iff.symm)
      closedPartition := hv1.closedPartition.trans hN.closedPartitionIn_iff.symm }
  let hist : CTM.History s.ground (W.extend Q hH) :=
    .cons (.ofGeneric s.ground _ s.generic)
      (.cons (.ofGeneric s.middle _ hG) (.cons (.ofGeneric W Q hH) (.nil _)))
  exact ⟨_, strict_of_ch_change hCH (fun hc => Bool.false_ne_true (hv.ch.mpr hc)) hist.subset,
    hv, ⟨hist⟩⟩

/-- Uniform recipe for `2 Q T` over any common ground. -/
theorem uniform_capture_qset :
    UniformlyPresented.{u} (withQSet false true true false true false false false) := by
  refine builds_smallDiamondBase.trans (CTM.Builds.of_history (fun M _ => byRequests _ M) ?_)
  rintro M ⟨hCH, hD, hpow⟩
  obtain ⟨s, rfl⟩ := exists_source M hD
  have hp := s.small hpow
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨P⟩ := CreatureQSet.exists_params s.prepared.ch
  obtain ⟨d, K⟩ := s.base.graph_schedule s.length s.prepared.ch hp
  obtain ⟨f, B, G, hG, hcov⟩ := s.build D (D.graphs_mem P) K
    (CaptureModels.graph_runs s S hb D P d K)
  have hQ := B.qset D P (fun _ h ↦ h) rfl s.length s.ccc hG K CaptureIteration.Plan.indices_subset
  have hT := s.souslin B.iter hG
  have hcell := s.common D K speeds_subset B hG hcov false (by simp [hQ.powerAleph1EqContinuumIn])
  let W := s.middle.extend _ hG
  have ht := CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov
  have hv : (withQSet false true true false true false false false).Holds W.carrier :=
    { ch := hcell.ch
      largePower := hcell.largePower
      smallSplitting := hcell.smallSplitting
      largeTower := by simp [withQSet, withTree, W, ht]
      largeBounding := hcell.largeBounding
      largeDominating := hcell.largeDominating
      largeCovering := hcell.largeCovering
      largeUniformity := hcell.largeUniformity
      noQSet := by simp [withQSet, withTree, W, hQ]
      borel := hcell.borel
      martin := by
        simp only [withQSet, withTree, Bool.false_eq_true, false_iff]
        exact fun h => martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hT
      souslinHypothesis := by simp [withQSet, withTree, W, hT]
      closedPartition := hcell.closedPartition }
  let hist : CTM.History s.ground W :=
    .cons (.ofGeneric s.ground _ s.generic) (.cons (.ofGeneric s.middle _ hG) (.nil _))
  exact ⟨_, strict_of_ch_change hCH (fun hc => Bool.false_ne_true (hv.ch.mpr hc)) hist.subset,
    hv, ⟨hist⟩⟩

/-- Uniform recipe for `6 Q T` over any common ground. -/
theorem uniform_capture_random_qset :
    UniformlyPresented.{u} (withQSet true true true false true false false false) := by
  refine builds_smallDiamondBase.trans (CTM.Builds.of_history (fun M _ => byRequests _ M) ?_)
  rintro M ⟨hCH, hD, hpow⟩
  obtain ⟨s, rfl⟩ := exists_source M hD
  have hp := s.small hpow
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨P⟩ := CreatureQSet.exists_params s.prepared.ch
  obtain ⟨d, K⟩ := s.base.graph_schedule s.length s.prepared.ch hp
  obtain ⟨f, B, G, hG, hcov⟩ := s.build D (D.graphs_mem P) K
    (CaptureModels.graph_runs s S hb D P d K)
  have hQ := B.qset D P (fun _ h ↦ h) rfl s.length s.ccc hG K CaptureIteration.Plan.indices_subset
  have hT := s.souslin B.iter hG
  have hcell := s.common D K speeds_subset B hG hcov false (by simp [hQ.powerAleph1EqContinuumIn])
  let W := s.middle.extend _ hG
  have hbW : ¬ BoundingNumberEqAleph1In W.carrier := by simpa [withTree] using hcell.largeBounding
  have hBW : ¬ BorelIn W.carrier := by simpa [withTree] using hcell.borel
  obtain ⟨H, hH, hc', hs', hQ'⟩ := CaptureSmall.exists_random_extension W hcov hbW hQ
  let N := W.extend _ hH
  obtain ⟨T, hTm, hTS⟩ := hT
  have hTN : ExistsBinarySouslinTreeIn N.carrier :=
    ⟨T, subset_genericExtension _ hH.one_mem hTm,
      randomPoset_preserves_binarySouslinTree W _ _ hH hTm hTS⟩
  have hb' := mt (randomPoset_boundingNumberEqAleph1In_iff W _ _ hH).mp hbW
  have hB' := randomPoset_not_borelIn W _ _ hH hBW
  have hd' := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb'
  have hn' := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb'
  have hch' := mt chIn_implies_boundingNumberEqAleph1In hb'
  have hp' := hQ'.powerAleph1EqContinuumIn
  have hP' := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd'
  have ht' := splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs'
  have hv : (withQSet true true true false true false false false).Holds N.carrier := by
    have hma : ¬ MartinAxiomAleph1In N.carrier :=
      fun h => martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hTN
    constructor <;>
      simp [withQSet, withTree, N, hc', hs', hQ', hb', hB', hd', hn', hch', hp', hP', ht', hTN, hma]
  let hist : CTM.History s.ground N :=
    .cons (.ofGeneric s.ground _ s.generic)
      (.cons (.ofGeneric s.middle _ hG) (.cons (.ofGeneric W _ hH) (.nil _)))
  exact ⟨_, strict_of_ch_change hCH (fun hc => Bool.false_ne_true (hv.ch.mpr hc)) hist.subset,
    hv, ⟨hist⟩⟩

/-- Uniform recipe for `2 power S` over any common ground. -/
theorem uniform_capture_power_noTree :
    UniformlyPresented.{u} (withoutTree true false true true false true false false) := by
  refine builds_powerBase.trans (CTM.Builds.of_history (fun M _ => byRequests _ M) ?_)
  rintro M ⟨hCH, hD, hno⟩
  obtain ⟨N, hv, -, P₁, G₁, hG₁, P₂, G₂, hG₂, P₃, G₃, hG₃, rfl⟩ :=
    exists_history_capture_power_noTree M hCH hD hno
  let hist : CTM.History M (((M.extend P₁ hG₁).extend P₂ hG₂).extend P₃ hG₃) :=
    .cons (.ofGeneric M P₁ hG₁)
      (.cons (.ofGeneric _ P₂ hG₂) (.cons (.ofGeneric _ P₃ hG₃) (.nil _)))
  exact ⟨_, strict_of_ch_change hCH (fun hc => Bool.false_ne_true (hv.ch.mpr hc)) hist.subset,
    hv, ⟨hist⟩⟩

/-- Uniform recipe for `2 plain S` over any common ground. -/
theorem uniform_capture_plain_noTree :
    UniformlyPresented.{u} (withoutTree false false true true false true false false) := by
  refine builds_powerBase.trans (CTM.Builds.of_history (fun M _ => byRequests _ M) ?_)
  rintro M ⟨hCH, hD, hno⟩
  obtain ⟨W, hv1, hc, P₁, G₁, hG₁, P₂, G₂, hG₂, P₃, G₃, hG₃, hW⟩ :=
    exists_history_capture_power_noTree M hCH hD hno
  have hA : powersetIn W.carrier (aleph1In W.carrier) ∈ W.carrier := powersetIn_mem aleph1In_mem
  let Q := collapseAleph2Poset W.carrier _ hA
  obtain ⟨H, hH, -⟩ := exists_generic W Q Q.one_mem_P
  have hN := collapseAleph2_noNewAleph1Sequences W hA hH
  have hpow : PowerAleph1EqContinuumIn (W.extend Q hH).carrier := by
    unfold PowerAleph1EqContinuumIn
    rw [hN.powersetIn_aleph1In_eq]
    exact hasInjectionIn_trans (hN.subset hA) aleph2In_mem (powersetIn_mem omega_mem)
      (collapseAleph2_hasInjectionIn W hA hH) (hN.continuumEqAleph2In hc).1
  have hQ : ¬ ExistsQSetIn (W.extend Q hH).carrier :=
    fun hQ => hv1.largePower.mp rfl (hN.existsQSetIn hQ).powerAleph1EqContinuumIn
  have hQW : ¬ ExistsQSetIn W.carrier := fun hQ => hv1.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  have ht {K : CTM.{u}} (hq : ¬ ExistsQSetIn K.carrier) : TowerNumberEqAleph1In K.carrier := by
    by_contra ht
    exact hq (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  have hM {K : CTM.{u}} (hq : ¬ ExistsQSetIn K.carrier) : ¬ MartinAxiomAleph1In K.carrier :=
    fun h' => hq (existsQSetIn_of_martinAxiomAleph1In h')
  have hv : (withoutTree false false true true false true false false).Holds
      (W.extend Q hH).carrier :=
    { ch := hv1.ch.trans hN.chIn_iff.symm
      largePower := iff_of_false Bool.false_ne_true (not_not_intro hpow)
      smallSplitting := hv1.smallSplitting.trans hN.splittingNumberEqAleph1In_iff.symm
      largeTower := hv1.largeTower.trans (not_congr (iff_of_true (ht hQW) (ht hQ)))
      largeBounding := hv1.largeBounding.trans (not_congr hN.boundingNumberEqAleph1In_iff.symm)
      largeDominating :=
        hv1.largeDominating.trans (not_congr hN.dominatingNumberEqAleph1In_iff.symm)
      largeCovering := hv1.largeCovering.trans (not_congr hN.meagreCoveringEqAleph1In_iff.symm)
      largeUniformity :=
        hv1.largeUniformity.trans (not_congr hN.meagreUniformityEqAleph1In_iff.symm)
      noQSet := hv1.noQSet.trans (iff_of_true hQW hQ)
      borel := hv1.borel.trans hN.borelIn_iff.symm
      martin := hv1.martin.trans (iff_of_false (hM hQW) (hM hQ))
      souslinHypothesis :=
        hv1.souslinHypothesis.trans (not_congr hN.existsBinarySouslinTreeIn_iff.symm)
      closedPartition := hv1.closedPartition.trans hN.closedPartitionIn_iff.symm }
  let hist : CTM.History M (W.extend Q hH) :=
    .cons (.ofGeneric M P₁ hG₁)
      (.cons (.ofGeneric _ P₂ hG₂)
        (.cons (.ofGeneric _ P₃ hG₃)
          (.cons (Eq.rec (motive := fun K _ => CTM.Step K (W.extend Q hH))
            (.ofGeneric W Q hH) hW) (.nil _))))
  exact ⟨_, strict_of_ch_change hCH (fun hc => Bool.false_ne_true (hv.ch.mpr hc)) hist.subset,
    hv, ⟨hist⟩⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
