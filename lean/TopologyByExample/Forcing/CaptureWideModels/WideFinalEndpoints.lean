/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteEndpoints
public import TopologyByExample.Forcing.CaptureWideModels.WideFinalBorel
public import TopologyByExample.Forcing.CaptureWideModels.WidePresent
public import TopologyByExample.Forcing.CaptureFan.Reals
public import TopologyByExample.Forcing.Capture.PredictionStep
public import TopologyByExample.Forcing.Capture.QStep

/-!
# Concrete endpoint stage-hit lemmas for `2 Q S` and `6 Q S`

Bridges a completed `ω₂`-length `IndExtState st : IndExtState s c P_tag s.base.κ θ`
and a cofinal `WideCalendar` directly to all five stage-hit witnesses of
`WidePackConcreteEndpoints.wideEndpointWitnesses_of_stage_hits` (and exports the
four shared witnesses for direct reuse by
`CaptureSmallTransfer.soundSmallEndpointWitnesses_of_stage_hits`):

1. **Stage-generic and `wideCatalog` bridge** (`stagePoolFilter`,
   `eq_empty_of_mem_extraZeroLift_zero`, `stage_ext_subset_of_subset`,
   `stage_subset_wideCatalog`, `wide_subset_hits_cofinal`): connects every
   subset `A ⊆ T ⊆ requestsWide s.middle.carrier` of an `ℵ₁`-sized ground set
   `T` in `W` to a cofinal calendar hit `j ∈ s.base.κ` decoding `A` from
   `apply cal j` inside `s.middle[G_j]`.
2. **Concrete constant codes** (`zeroSeq`, `zeroSeqCode`, `emptyCode`):
   explicit `wideCatalog` elements decoding at every stage `j ∈ s.base.κ` to a
   real `zeroSeq ∈ speeds` and to `∅ ⊆ aleph1In s.middle.carrier`.
3. **Minimal P2/P3/P4 stage-output hooks** (`FanDomStageOutput`,
   `FanUnsplitStageOutput`, `FanPredictStageOutput`, `FanCodeStageOutput`,
   `Case2BorelWitness`, `SlotStageKilled`, `WideSharedStageOutputs`,
   `WideEndpointStageOutputs`): crisp, minimal interfaces capturing only the
   single-stage fan/tree outputs needed from P2, P3, and P4.
4. **All five stage-hit proofs** (`dom_hit_of_outputs`, `unsplit_hit_of_outputs`,
   `borel_hit_of_outputs`, `qset_hit_of_outputs`, `tree_hit_of_outputs`),
   invoking `CaptureFan.System.dominates`, `CaptureFan.addsUnsplit`,
   `Capture.Trace.capture`, `CaptureFormula.encode_iff`,
   `CaptureFan.System.infinite_range`, `CaptureFan.almostSubset`, and
   `WideFinalBorel.treeKilled_of_case2_borel`.
5. **Reusable entrypoints** (`shared_stage_hits_for_small`,
   `wideEndpointWitnesses_of_outputs`, `realised_qset_noTree_of_outputs`,
   `smallDiamond_history_of_outputs`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CreatureQSet
open Capture CaptureFormula
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-! ### 1. Stage-generic pool filter and `wideCatalog` bridge -/

/-- Every condition in `(extraZeroLift s c 0).P` is the empty function `∅`. -/
theorem eq_empty_of_mem_extraZeroLift_zero {s : WideSource.{u}}
    {c : Construction s.ground.carrier} {a : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c 0).P) : a = ∅ := by
  have haf : ZFSet.IsFunc (zfNat 0) c.J a := c.forest.mem_power.mp ha
  refine ZFSet.ext fun z ↦
    ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
  exact (ZFSet.notMem_empty i hi).elim

/-- The stage-`j` pool filter extracted from the direct-system generic `G'`,
consisting of all `u ∈ s.base.pool j` with `ZFSet.pair ∅ u ∈ G_j`. -/
def stagePoolFilter {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (h0 : (∅ : ZFSet.{u}) ∈ s.base.κ)
    (G : Set ZFSet.{u}) (j : ZFSet.{u}) (hj : j ∈ s.base.κ) : Set ZFSet.{u} :=
  let DS := (st.stage.iters 0).directSystem h0
  { u | u ∈ s.base.pool j ∧ ZFSet.pair ∅ u ∈ DS.stageFilter j hj ((st.stage.iters 0).toDS h0 G) }

/-- Membership in `stagePoolFilter` matches membership of `ZFSet.pair ∅ u` in `G`. -/
theorem mem_stagePoolFilter_iff {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (h0 : (∅ : ZFSet.{u}) ∈ s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (st.stage.iters 0).poset G)
    {j : ZFSet.{u}} (hj : j ∈ s.base.κ) {u : ZFSet.{u}} :
    u ∈ stagePoolFilter st h0 G j hj ↔ u ∈ s.base.pool j ∧ ZFSet.pair ∅ u ∈ G := by
  obtain ⟨_, _, hst⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  have hmem := hst j hj
  refine and_congr_right fun hu ↦ ?_
  have hP : ZFSet.pair ∅ u ∈ ZFSet.prod (extraZeroLift s c 0).P (s.base.pool j) :=
    ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c 0).one_mem_P, hu⟩
  change ZFSet.pair ∅ u ∈ ((st.stage.iters 0).directSystem h0).stageFilter j hj
    ((st.stage.iters 0).toDS h0 G) ↔ ZFSet.pair ∅ u ∈ G
  rw [hmem]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨hP, h⟩⟩

/-- Coherence of `stagePoolFilter` across `γ ⊆ j` in `s.base.κ`. -/
theorem mem_stagePoolFilter_mono {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (h0 : (∅ : ZFSet.{u}) ∈ s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (st.stage.iters 0).poset G)
    {γ j : ZFSet.{u}} (hγ : γ ∈ s.base.κ) (hj : j ∈ s.base.κ) (hγj : γ ⊆ j)
    {u : ZFSet.{u}} (hu : u ∈ s.base.pool γ) :
    u ∈ stagePoolFilter st h0 G j hj ↔ u ∈ stagePoolFilter st h0 G γ hγ := by
  rw [mem_stagePoolFilter_iff st h0 hG hj, mem_stagePoolFilter_iff st h0 hG hγ]
  have huj : u ∈ s.base.pool j := mem_pool.mpr ((mem_pool.mp hu).mono hγj)
  exact ⟨fun h ↦ ⟨hu, h.2⟩, fun h ↦ ⟨huj, h.2⟩⟩

/-- `∅` lies in `stagePoolFilter` at every stage `j ∈ s.base.κ`. -/
theorem empty_mem_stagePoolFilter {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (h0 : (∅ : ZFSet.{u}) ∈ s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (st.stage.iters 0).poset G)
    {j : ZFSet.{u}} (hj : j ∈ s.base.κ) :
    (∅ : ZFSet.{u}) ∈ stagePoolFilter st h0 G j hj := by
  rw [mem_stagePoolFilter_iff st h0 hG hj]
  exact ⟨mem_pool.mpr (s.base.empty_valid j), hG.one_mem⟩

/-- Monotonicity of direct-system stage extensions: for `γ ⊆ j` in `s.base.κ`,
`s.middle[G_γ] ⊆ s.middle[G_j]`. -/
theorem stage_ext_subset_of_subset {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (h0 : (∅ : ZFSet.{u}) ∈ s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (st.stage.iters 0).poset G)
    {γ j : ZFSet.{u}} (hγ : γ ∈ s.base.κ) (hj : j ∈ s.base.κ) (hγj : γ ⊆ j)
    (hG' : IsGeneric ((st.stage.iters 0).directSystem h0).poset
      ((st.stage.iters 0).toDS h0 G)) :
    let DS := (st.stage.iters 0).directSystem h0
    (s.middle.extend (DS.stage γ hγ) (DS.stage_generic γ hγ hG')).carrier ⊆
      (s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')).carrier := by
  intro DS
  have hGγ := DS.stage_generic γ hγ hG'
  have hGj := DS.stage_generic j hj hG'
  let Wj := (s.middle.extend (DS.stage j hj) hGj).carrier
  obtain ⟨_, _, hst⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  refine genericExtension_subset_of_mem _ hGγ.subset
    (subset_genericExtension (DS.stage j hj) hGj.one_mem) ?_
  have heq : genericSet (DS.stage γ hγ) (DS.stageFilter γ hγ ((st.stage.iters 0).toDS h0 G)) =
      ZFSet.sep (fun p ↦ p ∈ genericSet (DS.stage j hj)
        (DS.stageFilter j hj ((st.stage.iters 0).toDS h0 G))) (DS.stage γ hγ).P := by
    ext p
    rw [mem_genericSet hGγ.subset, ZFSet.mem_sep, mem_genericSet hGj.subset]
    constructor
    · intro hp
      have hpP : p ∈ (DS.stage γ hγ).P := hGγ.subset hp
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
      have hpG : ZFSet.pair a u ∈ G := by
        have hm : ZFSet.pair a u ∈ DS.stageFilter γ hγ ((st.stage.iters 0).toDS h0 G) := hp
        rw [hst γ hγ] at hm; exact hm.2
      have hpj : ZFSet.pair a u ∈ ZFSet.prod (extraZeroLift s c 0).P (s.base.pool j) :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hγj)⟩
      exact ⟨hpP, (hst j hj).symm ▸ ⟨hpj, hpG⟩⟩
    · rintro ⟨hpP, hpj⟩
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
      have hm : ZFSet.pair a u ∈ DS.stageFilter j hj ((st.stage.iters 0).toDS h0 G) := hpj
      rw [hst j hj] at hm
      exact (hst γ hγ).symm ▸ ⟨hpP, hm.2⟩
  rw [heq]
  have hGm : genericSet (DS.stage j hj) (DS.stageFilter j hj ((st.stage.iters 0).toDS h0 G)) ∈ Wj :=
    genericSet_mem_genericExtension _ hGj.toIsFilter
  have hPm : (DS.stage γ hγ).P ∈ Wj :=
    subset_genericExtension (DS.stage j hj) hGj.one_mem (DS.stage γ hγ).P_mem
  exact sep_mem_of_definable (M := Wj) (by zfdef) hPm

/-- Every subset `A ⊆ T ⊆ requestsWide s.middle.carrier` living in a stage extension
`s.middle[G_γ]` is coded by a `wideCatalog` element supported in `s.base.pool γ`,
and decodes back to `A` inside `stagePoolFilter` at every stage `j ⊇ γ`. -/
theorem stage_subset_wideCatalog {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (h0 : (∅ : ZFSet.{u}) ∈ s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (st.stage.iters 0).poset G)
    (hG' : IsGeneric ((st.stage.iters 0).directSystem h0).poset
      ((st.stage.iters 0).toDS h0 G))
    {γ T A : ZFSet.{u}} (hγ : γ ∈ s.base.κ)
    (hT : T ∈ s.middle.carrier) (hTsub : T ⊆ requestsWide s.middle.carrier)
    (hA : A ∈ (s.middle.extend (((st.stage.iters 0).directSystem h0).stage γ hγ)
      (((st.stage.iters 0).directSystem h0).stage_generic γ hγ hG')).carrier)
    (hAT : A ⊆ T) :
    ∃ a ∈ wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier),
      (∀ t ∈ requestsWide s.middle.carrier, ∀ u ∈ apply a t, u ∈ s.base.pool γ) ∧
      ∀ j (hj : j ∈ s.base.κ), γ ⊆ j →
        A = wideDecoded (requestsWide s.middle.carrier) a (stagePoolFilter st h0 G j hj) := by
  let DS := (st.stage.iters 0).directSystem h0
  let Pγ := DS.stage γ hγ
  let Gγ := DS.stageFilter γ hγ ((st.stage.iters 0).toDS h0 G)
  have hGγ : IsGeneric Pγ Gγ := DS.stage_generic γ hγ hG'
  have hccc : HasCCC s.middle.carrier Pγ :=
    pairIter_stage_ccc_of_ccc (st.stage.iters 0) hγ (st.stage.cccs 0)
  obtain ⟨a₀, ha₀, hAeq⟩ := wide_catalog_read hccc hGγ hT hA hAT
  obtain ⟨ha₀m, ha₀f⟩ := (mem_funsIn hT (ctbl_mem Pγ.P_mem)).mp ha₀
  let projC (C : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun u ↦ ZFSet.pair ∅ u ∈ C) s.base.reservoir
  have hproj_mem : ∀ C ∈ ctbl s.middle.carrier Pγ.P,
      projC C ∈ ctbl s.middle.carrier s.base.reservoir := by
    intro C hC
    obtain ⟨hCm, hCsub, hCcnt⟩ := (mem_ctbl Pγ.P_mem).mp hC
    have hpm : projC C ∈ s.middle.carrier := by
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      have _ := hCm
      exact sep_mem_of_definable (by zfdef) s.base.reservoir_mem
    have hpsub : projC C ⊆ s.base.reservoir := ZFSet.sep_subset
    have hinj : HasInjectionIn s.middle.carrier (projC C) C := by
      let g := ZFSet.pairSep (fun u p ↦ p = ZFSet.pair ∅ u) (projC C) C
      have hgm : g ∈ s.middle.carrier := by
        have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
        exact pairSep_mem (by zfdef) hpm hCm
      refine ⟨g, hgm, ⟨Filling.pairSep_subset, fun u hu ↦ ?_⟩,
        fun u₁ _ u₂ _ p _ h1 h2 ↦ ?_⟩
      · exact ⟨ZFSet.pair ∅ u,
          Filling.pair_mem_pairSep.mpr ⟨hu, (ZFSet.mem_sep.mp hu).2, rfl⟩,
          fun _ hp ↦ (Filling.pair_mem_pairSep.mp hp).2.2⟩
      · exact (ZFSet.pair_inj.mp ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
          (Filling.pair_mem_pairSep.mp h2).2.2)).2
    exact (mem_ctbl s.base.reservoir_mem).mpr
      ⟨hpm, hpsub, isCountableIn_of_hasInjectionIn hpm hCm hinj hCcnt⟩
  let a := ZFSet.pairSep (fun t C ↦
      (t ∈ T ∧ C = projC (apply a₀ t)) ∨ (t ∉ T ∧ C = ∅))
    (requestsWide s.middle.carrier) (ctbl s.middle.carrier s.base.reservoir)
  have hdef_a : Definable2 s.middle.carrier fun t C ↦
      (t ∈ T ∧ C = projC (apply a₀ t)) ∨ (t ∉ T ∧ C = ∅) := by
    have _ := hT; have _ := ha₀m; have _ := s.base.reservoir_mem
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    have h1 : Definable2 s.middle.carrier fun t C ↦
        (t ∈ T ∧ ∀ u ∈ s.middle.carrier,
          u ∈ C ↔ u ∈ s.base.reservoir ∧ ZFSet.pair ∅ u ∈ apply a₀ t) ∨
        (t ∉ T ∧ C = ∅) := by
      zfdef [def_app, app_mem]
    refine h1.of_iff fun ρ hρ ↦ or_congr_left (and_congr_right fun _ ↦ ?_)
    have hpm : projC (apply a₀ (ρ 0)) ∈ s.middle.carrier := by
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      have _ := apply_mem ha₀m (hρ 0)
      exact sep_mem_of_definable (by zfdef) s.base.reservoir_mem
    constructor
    · intro hall; refine ZFSet.ext fun u ↦ ?_
      by_cases hu : u ∈ s.middle.carrier
      · exact (hall u hu).trans
          (ZFSet.mem_sep (p := fun u ↦ ZFSet.pair ∅ u ∈ apply a₀ (ρ 0))).symm
      · exact ⟨fun h ↦ (hu (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hu (TransitiveModel.trans hpm h)).elim⟩
    · intro he u _; rw [he, ZFSet.mem_sep]
  have ham : a ∈ s.middle.carrier :=
    pairSep_mem hdef_a requestsWide_mem (ctbl_mem s.base.reservoir_mem)
  have h0ct : (∅ : ZFSet.{u}) ∈ ctbl s.middle.carrier s.base.reservoir :=
    (mem_ctbl s.base.reservoir_mem).mpr
      ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩
  have haf : ZFSet.IsFunc (requestsWide s.middle.carrier)
      (ctbl s.middle.carrier s.base.reservoir) a := by
    refine ⟨Filling.pairSep_subset, fun t ht ↦ ?_⟩
    by_cases htT : t ∈ T
    · have hC : apply a₀ t ∈ ctbl s.middle.carrier Pγ.P := apply_mem_codomain ha₀f htT
      exact ⟨projC (apply a₀ t),
        Filling.pair_mem_pairSep.mpr ⟨ht, hproj_mem _ hC, .inl ⟨htT, rfl⟩⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.elim And.right
          (fun h ↦ (h.1 htT).elim)⟩
    · exact ⟨∅, Filling.pair_mem_pairSep.mpr ⟨ht, h0ct, .inr ⟨htT, rfl⟩⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.elim
          (fun h ↦ (htT h.1).elim) And.right⟩
  have happ_in : ∀ {t}, t ∈ T → apply a t = projC (apply a₀ t) := fun {t} htT ↦
    apply_eq_of_mem (isFunction_of_isFunc haf)
      (Filling.pair_mem_pairSep.mpr ⟨hTsub htT, hproj_mem _ (apply_mem_codomain ha₀f htT),
        .inl ⟨htT, rfl⟩⟩)
  have happ_out : ∀ {t}, t ∈ requestsWide s.middle.carrier → t ∉ T → apply a t = ∅ :=
    fun {t} ht htT ↦ apply_eq_of_mem (isFunction_of_isFunc haf)
      (Filling.pair_mem_pairSep.mpr ⟨ht, h0ct, .inr ⟨htT, rfl⟩⟩)
  have hsup : ∀ t ∈ requestsWide s.middle.carrier, ∀ u ∈ apply a t, u ∈ s.base.pool γ := by
    intro t ht u hu
    by_cases htT : t ∈ T
    · rw [happ_in htT] at hu
      have hpC : ZFSet.pair ∅ u ∈ apply a₀ t := (ZFSet.mem_sep.mp hu).2
      have hCsub := ((mem_ctbl Pγ.P_mem).mp (apply_mem_codomain ha₀f htT)).2.1
      exact (ZFSet.pair_mem_prod.mp (hCsub hpC)).2
    · rw [happ_out ht htT] at hu
      exact (ZFSet.notMem_empty u hu).elim
  refine ⟨a, (mem_funsIn requestsWide_mem (ctbl_mem s.base.reservoir_mem)).mpr ⟨ham, haf⟩,
    hsup, fun j hj hγj ↦ ?_⟩
  ext t
  rw [hAeq, mem_wideDecoded, mem_wideDecoded]
  constructor
  · rintro ⟨htT, p, hpGγ, hpC⟩
    have hCsub := ((mem_ctbl Pγ.P_mem).mp (apply_mem_codomain ha₀f htT)).2.1
    obtain ⟨b, hb, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hCsub hpC)
    have hb0 : b = ∅ := eq_empty_of_mem_extraZeroLift_zero hb
    subst hb0
    refine ⟨hTsub htT, u, ?_, ?_⟩
    · rw [mem_stagePoolFilter_mono st h0 hG hγ hj hγj hu, mem_stagePoolFilter_iff st h0 hG hγ]
      obtain ⟨_, _, hst⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
      have hm : ZFSet.pair ∅ u ∈ DS.stageFilter γ hγ ((st.stage.iters 0).toDS h0 G) := hpGγ
      rw [hst γ hγ] at hm
      exact ⟨hu, hm.2⟩
    · rw [happ_in htT]
      exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hu).1, hpC⟩
  · rintro ⟨htR, u, huF, huC⟩
    have htT : t ∈ T := by
      by_contra htT
      rw [happ_out htR htT] at huC
      exact ZFSet.notMem_empty u huC
    have huγ : u ∈ s.base.pool γ := hsup t htR u huC
    rw [happ_in htT] at huC
    refine ⟨htT, ZFSet.pair ∅ u, ?_, (ZFSet.mem_sep.mp huC).2⟩
    rw [mem_stagePoolFilter_mono st h0 hG hγ hj hγj huγ,
      mem_stagePoolFilter_iff st h0 hG hγ] at huF
    obtain ⟨_, _, hst⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
    change ZFSet.pair ∅ u ∈ DS.stageFilter γ hγ ((st.stage.iters 0).toDS h0 G)
    rw [hst γ hγ]
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c 0).one_mem_P, huγ⟩, huF.2⟩

/-- Combined cofinal calendar hit: for any `ℵ₁`-sized ground set
`T ⊆ requestsWide s.middle.carrier`, any `A ∈ W` with `A ⊆ T`, and any stage
`γ₀ ∈ s.base.κ`, there exists a stage `j ∈ s.base.κ` with `γ₀ ⊆ j` such that
`A ∈ s.middle[G_j]` and `A = wideDecoded (requestsWide s.middle.carrier) (apply cal j) ...`. -/
theorem wide_subset_hits_cofinal {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hcal : WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal)
    (h0 : (∅ : ZFSet.{u}) ∈ s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (st.stage.iters 0).poset G)
    (hG' : IsGeneric ((st.stage.iters 0).directSystem h0).poset
      ((st.stage.iters 0).toDS h0 G))
    {T A γ₀ : ZFSet.{u}} (hγ₀ : γ₀ ∈ s.base.κ)
    (hT : T ∈ s.middle.carrier) (hTsub : T ⊆ requestsWide s.middle.carrier)
    (hTsmall : HasInjectionIn s.middle.carrier T (aleph1In s.middle.carrier))
    (hA : A ∈ (s.middle.extend (st.stage.iters 0).poset hG).carrier) (hAT : A ⊆ T) :
    let DS := (st.stage.iters 0).directSystem h0
    ∃ j, ∃ hj : j ∈ s.base.κ, γ₀ ⊆ j ∧
      A ∈ (s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')).carrier ∧
      A = wideDecoded (requestsWide s.middle.carrier) (apply cal j)
        (stagePoolFilter st h0 G j hj) := by
  intro DS
  have hccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (DS.stage i hi) :=
    fun i hi ↦ pairIter_stage_ccc_of_ccc (st.stage.iters 0) hi (st.stage.cccs 0)
  obtain ⟨_, hExt, -⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  obtain ⟨γ₁, hγ₁, hAγ₁⟩ := DS.subset_at_stage s.length hccc hG' hT hTsmall (hExt.symm ▸ hA) hAT
  have hord : s.base.κ.IsOrdinal := s.length.symm ▸ isOrdinal_aleph2In
  obtain ⟨γ, hγ, hγ₀γ, hγ₁γ⟩ : ∃ γ ∈ s.base.κ, γ₀ ⊆ γ ∧ γ₁ ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hord.mem hγ₀) (hord.mem hγ₁) with hlt | heq | hgt
    · exact ⟨γ₁, hγ₁, (hord.mem hγ₁).isTransitive γ₀ hlt, fun _ h ↦ h⟩
    · exact ⟨γ₁, hγ₁, heq ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨γ₀, hγ₀, fun _ h ↦ h, (hord.mem hγ₀).isTransitive γ₁ hgt⟩
  have hAγ := stage_ext_subset_of_subset st h0 hG hγ₁ hγ hγ₁γ hG' hAγ₁
  obtain ⟨a, ha, -, hdec⟩ := stage_subset_wideCatalog st h0 hG hG' hγ hT hTsub hAγ hAT
  obtain ⟨j, hj', hγj, heq⟩ := hcal.hits a ha γ (s.length ▸ hγ)
  have hj : j ∈ s.base.κ := s.length.symm ▸ hj'
  exact ⟨j, hj, hγ₀γ.trans hγj, stage_ext_subset_of_subset st h0 hG hγ hj hγj hG' hAγ,
    heq ▸ hdec j hj hγj⟩

/-! ### 2. Concrete `wideCatalog` codes for `zeroSeq` and `∅` -/

/-- The constant-zero function `ω → {∅}` inside `omegaFunsIn s.middle.carrier`. -/
def zeroSeq : ZFSet.{u} :=
  ZFSet.pairSep (fun _ y ↦ y = ∅) ZFSet.omega.{u} ZFSet.omega.{u}

/-- `zeroSeq` is a total function `ω → ω` belonging to `omegaFunsIn M`. -/
theorem zeroSeq_mem_omegaFunsIn {M : Set ZFSet.{u}} [TransitiveModel M] :
    zeroSeq.{u} ∈ omegaFunsIn M := by
  have hm : zeroSeq.{u} ∈ M := by
    have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
    exact pairSep_mem (by zfdef) omega_mem omega_mem
  refine mem_omegaFunsIn.mpr ⟨hm, Filling.pairSep_subset, fun n hn ↦ ?_⟩
  exact ⟨∅, Filling.pair_mem_pairSep.mpr ⟨hn, ZFSet.omega_zero, rfl⟩,
    fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩

/-- `zeroSeq ⊆ speeds`. -/
theorem zeroSeq_subset_speeds : zeroSeq.{u} ⊆ speeds.{u} :=
  Filling.pairSep_subset

/-- A `wideCatalog` code assigning `{∅}` to every element of `zeroSeq` and `∅` elsewhere. -/
def zeroSeqCode (s : WideSource.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun t C ↦ (t ∈ zeroSeq.{u} ∧ C = {∅}) ∨ (t ∉ zeroSeq.{u} ∧ C = ∅))
    (requestsWide s.middle.carrier) (ctbl s.middle.carrier s.base.reservoir)

/-- `zeroSeqCode s` lies in `wideCatalog s.middle.carrier s.base.reservoir (requestsWide ...)`. -/
theorem zeroSeqCode_mem (s : WideSource.{u}) :
    zeroSeqCode s ∈
      wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) := by
  have h0r : (∅ : ZFSet.{u}) ∈ s.base.reservoir :=
    (ZFSet.mem_sep.mp (mem_pool.mpr (s.base.empty_valid ∅))).1
  have h0ct : (∅ : ZFSet.{u}) ∈ ctbl s.middle.carrier s.base.reservoir :=
    (mem_ctbl s.base.reservoir_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩
  have h1ct : ({∅} : ZFSet.{u}) ∈ ctbl s.middle.carrier s.base.reservoir :=
    (mem_ctbl s.base.reservoir_mem).mpr ⟨singleton_mem (empty_mem _),
      fun z hz ↦ (ZFSet.mem_singleton.mp hz) ▸ h0r,
      by
        have hsm : ({∅} : ZFSet.{u}) ∈ s.middle.carrier := singleton_mem (empty_mem _)
        let g := ZFSet.pairSep (fun _ n ↦ n = ∅) {∅} ZFSet.omega.{u}
        have hgm : g ∈ s.middle.carrier := by
          have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
          exact pairSep_mem (by zfdef) hsm omega_mem
        exact ⟨g, hgm, ⟨Filling.pairSep_subset, fun x hx ↦
            ⟨∅, Filling.pair_mem_pairSep.mpr ⟨hx, ZFSet.omega_zero, rfl⟩,
             fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩,
          fun x₁ h1 x₂ h2 _ _ _ _ ↦
            (ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm⟩⟩
  have hm : zeroSeqCode s ∈ s.middle.carrier := by
    have _ : zeroSeq.{u} ∈ s.middle.carrier := (mem_omegaFunsIn.mp zeroSeq_mem_omegaFunsIn).1
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    have _ : ({∅} : ZFSet.{u}) ∈ s.middle.carrier := singleton_mem (empty_mem _)
    exact pairSep_mem (by zfdef) requestsWide_mem (ctbl_mem s.base.reservoir_mem)
  refine (mem_funsIn requestsWide_mem (ctbl_mem s.base.reservoir_mem)).mpr
    ⟨hm, Filling.pairSep_subset, fun t ht ↦ ?_⟩
  by_cases htz : t ∈ zeroSeq.{u}
  · exact ⟨{∅}, Filling.pair_mem_pairSep.mpr ⟨ht, h1ct, .inl ⟨htz, rfl⟩⟩,
      fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.elim And.right (fun h ↦ (h.1 htz).elim)⟩
  · exact ⟨∅, Filling.pair_mem_pairSep.mpr ⟨ht, h0ct, .inr ⟨htz, rfl⟩⟩,
      fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.elim (fun h ↦ (htz h.1).elim) And.right⟩

/-- At every stage `j ∈ s.base.κ`, `zeroSeqCode s` decodes to `zeroSeq`. -/
theorem wideDecoded_zeroSeqCode {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (h0 : (∅ : ZFSet.{u}) ∈ s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (st.stage.iters 0).poset G)
    {j : ZFSet.{u}} (hj : j ∈ s.base.κ) :
    wideDecoded (requestsWide s.middle.carrier) (zeroSeqCode s)
      (stagePoolFilter st h0 G j hj) = zeroSeq.{u} := by
  have hf := ((mem_funsIn requestsWide_mem (ctbl_mem s.base.reservoir_mem)).mp
    (zeroSeqCode_mem s)).2
  have h0ct : (∅ : ZFSet.{u}) ∈ ctbl s.middle.carrier s.base.reservoir :=
    (mem_ctbl s.base.reservoir_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩
  have h0r : (∅ : ZFSet.{u}) ∈ s.base.reservoir :=
    (ZFSet.mem_sep.mp (mem_pool.mpr (s.base.empty_valid ∅))).1
  have h1ct : ({∅} : ZFSet.{u}) ∈ ctbl s.middle.carrier s.base.reservoir :=
    (mem_ctbl s.base.reservoir_mem).mpr ⟨singleton_mem (empty_mem _),
      fun z hz ↦ (ZFSet.mem_singleton.mp hz) ▸ h0r,
      by
        have hsm : ({∅} : ZFSet.{u}) ∈ s.middle.carrier := singleton_mem (empty_mem _)
        let g := ZFSet.pairSep (fun _ n ↦ n = ∅) {∅} ZFSet.omega.{u}
        have hgm : g ∈ s.middle.carrier := by
          have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
          exact pairSep_mem (by zfdef) hsm omega_mem
        exact ⟨g, hgm, ⟨Filling.pairSep_subset, fun x hx ↦
            ⟨∅, Filling.pair_mem_pairSep.mpr ⟨hx, ZFSet.omega_zero, rfl⟩,
             fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩,
          fun x₁ h1 x₂ h2 _ _ _ _ ↦
            (ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm⟩⟩
  ext t
  rw [mem_wideDecoded]
  constructor
  · rintro ⟨htR, u, _, huC⟩
    by_contra htz
    have heq : apply (zeroSeqCode s) t = ∅ :=
      apply_eq_of_mem (isFunction_of_isFunc hf)
        (Filling.pair_mem_pairSep.mpr ⟨htR, h0ct, .inr ⟨htz, rfl⟩⟩)
    rw [heq] at huC
    exact ZFSet.notMem_empty u huC
  · intro htz
    have htR : t ∈ requestsWide s.middle.carrier :=
      speeds_subset_wide (zeroSeq_subset_speeds htz)
    have heq : apply (zeroSeqCode s) t = {∅} :=
      apply_eq_of_mem (isFunction_of_isFunc hf)
        (Filling.pair_mem_pairSep.mpr ⟨htR, h1ct, .inl ⟨htz, rfl⟩⟩)
    exact ⟨htR, ∅, empty_mem_stagePoolFilter st h0 hG hj,
      heq ▸ ZFSet.mem_singleton.mpr rfl⟩

/-- The constant-empty `wideCatalog` code decoding to `∅` at every stage. -/
def emptyCode (s : WideSource.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun _ C ↦ C = ∅)
    (requestsWide s.middle.carrier) (ctbl s.middle.carrier s.base.reservoir)

/-- `emptyCode s` lies in `wideCatalog`. -/
theorem emptyCode_mem (s : WideSource.{u}) :
    emptyCode s ∈
      wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) := by
  have h0ct : (∅ : ZFSet.{u}) ∈ ctbl s.middle.carrier s.base.reservoir :=
    (mem_ctbl s.base.reservoir_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩
  have hm : emptyCode s ∈ s.middle.carrier := by
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    exact pairSep_mem (by zfdef) requestsWide_mem (ctbl_mem s.base.reservoir_mem)
  refine (mem_funsIn requestsWide_mem (ctbl_mem s.base.reservoir_mem)).mpr
    ⟨hm, Filling.pairSep_subset, fun t ht ↦
      ⟨∅, Filling.pair_mem_pairSep.mpr ⟨ht, h0ct, rfl⟩,
       fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩

/-- At every stage `j`, `emptyCode s` decodes to `∅`. -/
theorem wideDecoded_emptyCode (s : WideSource.{u}) (F : Set ZFSet.{u}) :
    wideDecoded (requestsWide s.middle.carrier) (emptyCode s) F = ∅ := by
  have hf := ((mem_funsIn requestsWide_mem (ctbl_mem s.base.reservoir_mem)).mp
    (emptyCode_mem s)).2
  have h0ct : (∅ : ZFSet.{u}) ∈ ctbl s.middle.carrier s.base.reservoir :=
    (mem_ctbl s.base.reservoir_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩
  ext t
  rw [mem_wideDecoded]
  refine ⟨fun ⟨htR, u, _, huC⟩ ↦ ?_, fun h ↦ (ZFSet.notMem_empty t h).elim⟩
  have heq : apply (emptyCode s) t = ∅ :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (Filling.pair_mem_pairSep.mpr ⟨htR, h0ct, rfl⟩)
  rw [heq] at huC
  exact (ZFSet.notMem_empty u huC).elim

/-! ### 3. Minimal P2/P3/P4 stage-output hooks -/

/-- Minimal single-stage Laver-fan output adding a dominating branch over `s.middle[G_j]`
whenever `apply cal j` decodes to a speed `w ∈ omegaFunsIn s.middle[G_j]`. -/
structure FanDomStageOutput {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u}) : Prop where
  /-- At every stage `j` decoding to a function `ω → ω`, the stage fan adds a
  generic branch lying in the final extension `W`. -/
  fan_dom : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G))
      (j : ZFSet.{u}) (hj : j ∈ s.base.κ),
      let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
      wideDecoded (requestsWide s.middle.carrier) (apply cal j)
        (stagePoolFilter st h0 G j hj) ∈ omegaFunsIn Mj.carrier →
      ∃ (F : CaptureFan.System Mj.carrier) (K : Set ZFSet.{u})
        (_hK : IsGeneric F.poset K),
        CaptureFan.branch K ∈ W

/-- Minimal single-stage constant-ultrafilter Laver-fan output adding an unsplit
infinite subset of `ω` over `s.middle[G_j]` whenever `apply cal j` decodes to
a subset of `aleph1In s.middle.carrier` (used only by `2 Q S`, not `6 Q S`). -/
structure FanUnsplitStageOutput {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u}) : Prop where
  /-- At every stage `j` decoding to a subset of `aleph1In s.middle.carrier`,
  a constant-ultrafilter Laver fan adds a generic branch whose range lies in `W`. -/
  fan_unsplit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G))
      (j : ZFSet.{u}) (hj : j ∈ s.base.κ),
      let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
      wideDecoded (requestsWide s.middle.carrier) (apply cal j)
        (stagePoolFilter st h0 G j hj) ⊆ aleph1In s.middle.carrier →
      ∃ (U : ZFSet.{u}) (hU : U ∈ Mj.carrier) (hu : Narrow.IsUltra Mj.carrier U)
        (K : Set ZFSet.{u}) (_hK : IsGeneric (CaptureFan.poset hU hu) K),
        CaptureFan.branch K ∈ W

/-- Minimal single-stage fan prediction output for `¬ BorelIn W`:
at every stage `j` decoding to a real `y ∈ omegaFunsIn s.middle[G_j]`, a
Laver fan predicting `(D.e, y, ran D.R)` adds a generic branch in `W`. -/
structure FanPredictStageOutput {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ S_cfg A_cfg : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u})
    (D : CaptureFormula.Data s.middle.carrier S_cfg s.X A_cfg) : Prop where
  /-- At every stage `j` decoding to a real `y ∈ omegaFunsIn s.middle[G_j]`,
  a predicting Laver fan adds a generic branch in `W`. -/
  fan_predict : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G))
      (j : ZFSet.{u}) (hj : j ∈ s.base.κ),
      let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
      let y := wideDecoded (requestsWide s.middle.carrier) (apply cal j)
        (stagePoolFilter st h0 G j hj)
      y ∈ omegaFunsIn Mj.carrier →
      ∃ (F : CaptureFan.System Mj.carrier) (K : Set ZFSet.{u})
        (_hK : IsGeneric F.poset K),
        CaptureFan.branch K ∈ W ∧
        ∀ t ∈ finSeqs ZFSet.omega.{u},
          Capture.Trace.Predicting (F.fan t) D.e y (ran D.R)

/-- Minimal single-stage constant-ultrafilter fan coding output for `ExistsQSetIn W`:
at every stage `j` decoding to `Y ⊆ aleph1In s.middle.carrier` inside `s.middle[G_j]`,
a constant ultrafilter satisfies `Encode s.middle[G_j] U (D.graphs P) Y` and adds a
generic branch in `W`. -/
structure FanCodeStageOutput {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ S_cfg A_cfg : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u})
    (D : CaptureFormula.Data s.middle.carrier S_cfg s.X A_cfg)
    (P : CreatureQSet.Params s.middle.carrier) : Prop where
  /-- At every stage `j` decoding to `Y ∈ s.middle[G_j]` with
  `Y ⊆ aleph1In s.middle.carrier`, a coding ultrafilter fan adds a generic
  branch in `W`. -/
  fan_code : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G))
      (j : ZFSet.{u}) (hj : j ∈ s.base.κ),
      let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
      let Y := wideDecoded (requestsWide s.middle.carrier) (apply cal j)
        (stagePoolFilter st h0 G j hj)
      Y ∈ Mj.carrier → Y ⊆ aleph1In s.middle.carrier →
      ∃ (U : ZFSet.{u}) (hU : U ∈ Mj.carrier) (hu : Narrow.IsUltra Mj.carrier U)
        (K : Set ZFSet.{u}) (_hK : IsGeneric (CaptureFan.poset hU hu) K),
        Encode Mj.carrier U (D.graphs P) Y ∧ CaptureFan.branch K ∈ W

/-- Bundled Case 2 witness feeding directly into `WideFinalBorel.treeKilled_of_case2_borel`. -/
structure Case2BorelWitness (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (X : ZFSet.{u}) : Prop where
  /-- Model carrying the positive Borel cone `B_c` (with `M.carrier = V`). -/
  witness : ∃ (M : CTM.{u}) (m B_c Ω π_t : ZFSet.{u}) (G : Set ZFSet.{u})
      (hx : X ∈ M.carrier) (hm : m ∈ M.carrier)
      (hp : CaptureTraces.Positive M.carrier X m (tuples M.carrier X m))
      (hB : B_c ∈ CaptureStart.positives M.carrier X m)
      (_hMV : M.carrier = V) (_hVW : V ⊆ W)
      (_H : CaptureBranch.Tall M.carrier Ω π_t),
      (∀ G', ∀ hG' : IsGeneric (CaptureStart.positiveOrder hx hm hp) G', B_c ∈ G' →
        ¬ HasCCC (M.extend _ hG').carrier
          (_H.poset.lift (subset_genericExtension _ hG'.one_mem))) ∧
      ∃ hG : IsGeneric (CaptureTheta.restrictBelow hx hm hB) G,
        (M.extend _ hG).carrier ⊆ W ∧
        aleph1In W = aleph1In (M.extend _ hG).carrier ∧
        aleph1In (M.extend _ hG).carrier = aleph1In M.carrier ∧
        Ω = aleph1In M.carrier ∧ π_t = CaptureBranch.decode M.carrier Ω X

/-- Every `Case2BorelWitness V W X` yields `TreeKilled V W X` via
`WideFinalBorel.treeKilled_of_case2_borel`. -/
theorem Case2BorelWitness.toTreeKilled {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] {X : ZFSet.{u}}
    (h : Case2BorelWitness V W X) : TreeKilled V W X := by
  obtain ⟨M, m, B_c, Ω, π_t, G, hx, hm, hp, hB, hMV, hVW, H, hforce,
    hG, hW, hoW, hoM, hΩeq, hπeq⟩ := h.witness
  exact treeKilled_of_case2_borel hMV hVW H hforce hG hW hoW hoM hΩeq hπeq

/-- Minimal single-stage slot-request output: every scheduled tree slot `X`
is killed either by Case 1 (`CaptureBranch.Used`) or by Case 2
(`Case2BorelWitness`, routed through `WideFinalBorel.treeKilled_of_case2_borel`). -/
structure SlotTreeStageOutput {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u}) : Prop where
  /-- At every stage `j` decoding to `X ∈ s.middle[G_j]` with
  `X ⊆ slots (aleph1In W)`, either Case 1 or Case 2 kills `X`. -/
  slot_killed : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G))
      (j : ZFSet.{u}) (hj : j ∈ s.base.κ),
      let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
      let X := wideDecoded (requestsWide s.middle.carrier) (apply cal j)
        (stagePoolFilter st h0 G j hj)
      X ∈ Mj.carrier → X ⊆ CaptureBranch.slots (aleph1In W) →
      CaptureBranch.Used Mj.carrier W X ∨ Case2BorelWitness Mj.carrier W X

/-- The four shared endpoint stage outputs reusable directly by both `2 Q S` and `6 Q S`. -/
structure WideSharedStageOutputs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ S_cfg A_cfg : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u})
    (D : CaptureFormula.Data s.middle.carrier S_cfg s.X A_cfg)
    (P : CreatureQSet.Params s.middle.carrier) : Prop where
  /-- Dominating fan output. -/
  dom : FanDomStageOutput st cal
  /-- Prediction fan output (`¬ BorelIn W`). -/
  predict : FanPredictStageOutput st cal D
  /-- Graph-coding fan output (`ExistsQSetIn W`). -/
  code : FanCodeStageOutput st cal D P
  /-- Slot tree-killing output (Case 1 or Case 2). -/
  tree : SlotTreeStageOutput st cal

/-- Complete endpoint stage outputs for `2 Q S`, adding constant-ultrafilter
unsplitting to `WideSharedStageOutputs`. -/
structure WideEndpointStageOutputs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ S_cfg A_cfg : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u})
    (D : CaptureFormula.Data s.middle.carrier S_cfg s.X A_cfg)
    (P : CreatureQSet.Params s.middle.carrier) : Prop extends
    WideSharedStageOutputs st cal D P where
  /-- Constant-ultrafilter unsplitting fan output (`𝔰 > ℵ₁`). -/
  unsplit : FanUnsplitStageOutput st cal

/-! ### 4. Proofs of all five concrete stage-hit lemmas -/

/-- **Shared hit 1 (`hdom_hit`)**: cofinal calendar hits on `zeroSeqCode` produce
a dominating real in `omegaFunsIn W` over every earlier stage `s.middle[G_γ]`. -/
theorem dom_hit_of_outputs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hdom : FanDomStageOutput st cal)
    (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G)
    (hG' : IsGeneric ((st.stage.iters 0).directSystem s.zero_mem_kappa).poset
      ((st.stage.iters 0).toDS s.zero_mem_kappa G))
    (γ : ZFSet.{u}) (hγ : γ ∈ s.base.κ)
    (hhits : ∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier),
      ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a) :
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∃ g ∈ omegaFunsIn W,
      ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
        (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g := by
  intro h0 DS W
  obtain ⟨j, hj, hγj, hcalj⟩ := hhits (zeroSeqCode s) (zeroSeqCode_mem s)
  let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
  have hdec : wideDecoded (requestsWide s.middle.carrier) (apply cal j)
      (stagePoolFilter st h0 G j hj) = zeroSeq.{u} := by
    rw [hcalj]; exact wideDecoded_zeroSeqCode st h0 hG hj
  have hzero : wideDecoded (requestsWide s.middle.carrier) (apply cal j)
      (stagePoolFilter st h0 G j hj) ∈ omegaFunsIn Mj.carrier :=
    hdec.symm ▸ zeroSeq_mem_omegaFunsIn
  obtain ⟨F, K, hK, hbW⟩ := hdom.fan_dom G hG hG' j hj hzero
  have hbf : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} (CaptureFan.branch K) :=
    (mem_omegaFunsIn.mp (CaptureFan.System.branch_mem hK)).2
  refine ⟨CaptureFan.branch K, mem_omegaFunsIn.mpr ⟨hbW, hbf⟩, fun x hx ↦ ?_⟩
  have hxMj : x ∈ omegaFunsIn Mj.carrier := by
    obtain ⟨hxm, hxf⟩ := mem_omegaFunsIn.mp hx
    exact mem_omegaFunsIn.mpr ⟨stage_ext_subset_of_subset st h0 hG hγ hj hγj hG' hxm, hxf⟩
  obtain ⟨m, hm, hdom_x⟩ := CaptureFan.System.dominates (F := F) hK hxMj
  exact ⟨m, hm, fun n hn hmn ↦
    (isOrdinal_omega.mem (apply_mem_codomain hbf hn)).isTransitive _ (hdom_x n hn hmn)⟩

/-- **`2 Q S` hit 2 (`hunsplit_hit`)**: cofinal calendar hits on `emptyCode` produce
an infinite subset of `ω` in `W` unsplit by every set in `s.middle[G_γ]`. -/
theorem unsplit_hit_of_outputs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hunsplit : FanUnsplitStageOutput st cal)
    (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G)
    (hG' : IsGeneric ((st.stage.iters 0).directSystem s.zero_mem_kappa).poset
      ((st.stage.iters 0).toDS s.zero_mem_kappa G))
    (γ : ZFSet.{u}) (hγ : γ ∈ s.base.κ)
    (hhits : ∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier),
      ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a) :
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∃ Y ∈ W, IsInfiniteSubOmega Y ∧
      ∀ B ∈ (s.middle.extend (DS.stage γ hγ)
        (DS.stage_generic γ hγ hG')).carrier,
        ¬ (IsInfiniteSubOmega (Y ∩ B) ∧ IsInfiniteSubOmega (Y \ B)) := by
  intro h0 DS W
  obtain ⟨j, hj, hγj, hcalj⟩ := hhits (emptyCode s) (emptyCode_mem s)
  let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
  have hsub : wideDecoded (requestsWide s.middle.carrier) (apply cal j)
      (stagePoolFilter st h0 G j hj) ⊆ aleph1In s.middle.carrier := by
    rw [hcalj, wideDecoded_emptyCode]; exact ZFSet.empty_subset _
  obtain ⟨U, hU, hu, K, hK, hbW⟩ := hunsplit.fan_unsplit G hG hG' j hj hsub
  refine ⟨ran (CaptureFan.branch K), ran_mem hbW,
    CaptureFan.System.infinite_range (F := CaptureFan.const hU hu) hK, fun B hB ↦ ?_⟩
  have hBMj : B ∈ Mj.carrier := stage_ext_subset_of_subset st h0 hG hγ hj hγj hG' hB
  rintro ⟨h1, h2⟩
  have ha := (mem_powersetIn omega_mem).mpr
    ⟨inter_mem (omega_mem (M := Mj.carrier)) hBMj, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
  rcases hu.ultra _ ha with hA | hA
  · obtain ⟨b, hb, hsub_a⟩ := CaptureFan.almostSubset hK hA
    obtain ⟨k, hk, hbk⟩ := h2.2 b hb
    obtain ⟨hk', hks⟩ := ZFSet.mem_sdiff.mp hk
    exact hks (ZFSet.mem_inter.mp (hsub_a _ hk' hbk)).2
  · obtain ⟨b, hb, hsub_a⟩ := CaptureFan.almostSubset hK hA
    obtain ⟨k, hk, hbk⟩ := h1.2 b hb
    obtain ⟨hk', hks⟩ := ZFSet.mem_inter.mp hk
    have hinf := CaptureFan.System.infinite_range (F := CaptureFan.const hU hu) hK
    exact (ZFSet.mem_sdiff.mp (hsub_a _ hk' hbk)).2
      (ZFSet.mem_inter.mpr ⟨hinf.1 hk', hks⟩)

/-- **Shared hit 3 (`hBorel_hit`)**: every real `y ∈ omegaFunsIn W` is hit by the
cofinal calendar on `speeds` and captured by the stage fan branch via
`Capture.Trace.capture`. -/
theorem borel_hit_of_outputs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal S_cfg A_cfg : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hcal : WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal)
    (D : CaptureFormula.Data s.middle.carrier S_cfg s.X A_cfg)
    (hpred : FanPredictStageOutput st cal D)
    (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G)
    (hG' : IsGeneric ((st.stage.iters 0).directSystem s.zero_mem_kappa).poset
      ((st.stage.iters 0).toDS s.zero_mem_kappa G)) :
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∃ (S_cfg' X_cfg' A_cfg' : ZFSet.{u})
      (D' : CaptureFormula.Data s.middle.carrier S_cfg' X_cfg' A_cfg'),
      ∀ y ∈ omegaFunsIn W,
        ∃ b ∈ omegaFunsIn W, Capture.Captures D'.e y (ran D'.R) b := by
  refine ⟨S_cfg, s.X, A_cfg, D, fun y hy ↦ ?_⟩
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
  obtain ⟨hym, hyf⟩ := mem_omegaFunsIn.mp hy
  obtain ⟨j, hj, -, hyj, hydec⟩ := wide_subset_hits_cofinal st hcal h0 hG hG' h0
    speeds_mem speeds_subset_wide (small_countable speeds_mem speeds_countable) hym hyf.1
  have hyMj : wideDecoded (requestsWide s.middle.carrier) (apply cal j)
      (stagePoolFilter st h0 G j hj) ∈
      omegaFunsIn (s.middle.extend (((st.stage.iters 0).directSystem h0).stage j hj)
        (((st.stage.iters 0).directSystem h0).stage_generic j hj hG')).carrier :=
    hydec ▸ mem_omegaFunsIn.mpr ⟨hyj, hyf⟩
  obtain ⟨F, K, hK, hbW, hp⟩ := hpred.fan_predict G hG hG' j hj hyMj
  have hbf := (mem_omegaFunsIn.mp (CaptureFan.System.branch_mem hK)).2
  exact ⟨CaptureFan.branch K, mem_omegaFunsIn.mpr ⟨hbW, hbf⟩,
    hydec ▸ Capture.Trace.capture (D := F) hK hp⟩

/-- **Shared hit 4 (`hQ_hit`)**: every subset `Y ⊆ aleph1In s.middle.carrier` in `W`
is hit by the cofinal calendar, decoded via `CaptureFormula.encode_iff`, and
pseudo-intersected by the infinite range of the stage fan branch. -/
theorem qset_hit_of_outputs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal S_cfg A_cfg : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hcal : WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal)
    (D : CaptureFormula.Data s.middle.carrier S_cfg s.X A_cfg)
    (P : CreatureQSet.Params s.middle.carrier)
    (hcode : FanCodeStageOutput st cal D P)
    (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G)
    (hG' : IsGeneric ((st.stage.iters 0).directSystem s.zero_mem_kappa).poset
      ((st.stage.iters 0).toDS s.zero_mem_kappa G)) :
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∃ P' : CreatureQSet.Params s.middle.carrier,
      ∀ Y ∈ W, Y ⊆ aleph1In s.middle.carrier →
        ∃ U, Coding.Codes P' Y U ∧
          ∃ L ∈ W, IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A := by
  refine ⟨P, fun Y hY hYsub ↦ ?_⟩
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
  let DS := (st.stage.iters 0).directSystem h0
  obtain ⟨j, hj, -, hYj, hYdec⟩ := wide_subset_hits_cofinal st hcal h0 hG hG' h0
    aleph1In_mem indices_subset_wide (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h)
    hY hYsub
  let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
  obtain ⟨U, hU, hu, K, hK, henc, hbW⟩ := hcode.fan_code G hG hG' j hj
    (hYdec ▸ hYj) (hYdec ▸ hYsub)
  have hsubMj : s.middle.carrier ⊆ Mj.carrier :=
    subset_genericExtension (DS.stage j hj) (DS.stage_generic j hj hG').one_mem
  have hcodes : Coding.Codes P Y U :=
    hYdec ▸ (encode_iff hsubMj (hsubMj D.mem) D.pair P).mp henc
  exact ⟨U, hcodes, ran (CaptureFan.branch K), ran_mem hbW,
    CaptureFan.System.infinite_range (F := CaptureFan.const hU hu) hK,
    fun _ hA ↦ CaptureFan.almostSubset hK hA⟩

/-- **Shared hit 5 (`htree_hit`)**: every tree-slot request
`X ⊆ CaptureBranch.slots (aleph1In W)` in `W` is hit by the cofinal calendar and
killed via Case 1 (`CaptureBranch.Used`) or Case 2
(`WideFinalBorel.treeKilled_of_case2_borel`). -/
theorem tree_hit_of_outputs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hcal : WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal)
    (htree : SlotTreeStageOutput st cal)
    (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G)
    (hG' : IsGeneric ((st.stage.iters 0).directSystem s.zero_mem_kappa).poset
      ((st.stage.iters 0).toDS s.zero_mem_kappa G)) :
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
      ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
        V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X := by
  intro W X hX hXsub
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
  let DS := (st.stage.iters 0).directSystem h0
  have hccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (DS.stage i hi) :=
    fun i hi ↦ pairIter_stage_ccc_of_ccc (st.stage.iters 0) hi (st.stage.cccs 0)
  obtain ⟨_, hExt, -⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  have hcast_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → (∀ (Q : ∀ U : Set ZFSet.{u}, [TransitiveModel U] → Prop), Q W₁ → Q W₂) := by
    intro _ _ _ _ he Q hq; subst he; exact hq
  have h1W : aleph1In W = aleph1In s.middle.carrier :=
    hcast_eq hExt (fun U _ ↦ aleph1In U = aleph1In s.middle.carrier)
      (DS.aleph1_of_omega2 s.length hccc hG')
  have hXsubM : X ⊆ CaptureBranch.slots (aleph1In s.middle.carrier) := h1W ▸ hXsub
  obtain ⟨j, hj, -, hXj, hXdec⟩ := wide_subset_hits_cofinal st hcal h0 hG hG' h0
    (CaptureBranch.slots_mem aleph1In_mem) slots_subset_wide slots_aleph1_small hX hXsubM
  let Mj := s.middle.extend (DS.stage j hj) (DS.stage_generic j hj hG')
  have hMjW : Mj.carrier ⊆ W := fun x hx ↦ by
    change x ∈ (s.middle.extend (st.stage.iters 0).poset hG).carrier
    rw [← hExt]; exact DS.stage_ext_sub j hj hG' hx
  have h1Mj : aleph1In Mj.carrier = aleph1In s.middle.carrier :=
    ccc_aleph1In_eq s.middle (DS.stage j hj) (hccc j hj) (DS.stage_generic j hj hG')
  have hkill : CaptureBranch.Used Mj.carrier W X ∨ Case2BorelWitness Mj.carrier W X :=
    hXdec ▸ htree.slot_killed G hG hG' j hj (hXdec ▸ hXj) (hXdec ▸ hXsub)
  exact ⟨Mj.carrier, inferInstance, hMjW, h1W.trans h1Mj.symm, hXj,
    hkill.elim .inl Case2BorelWitness.toTreeKilled⟩

/-! ### 5. Direct assembly entrypoints for `2 Q S` and `6 Q S` -/

/-- Expose all four shared stage-hit witnesses bundled cleanly for direct use
by `CaptureSmallTransfer.soundSmallEndpointWitnesses_of_stage_hits` (for `6 Q S`)
as well as `wideEndpointWitnesses_of_outputs` (for `2 Q S`). -/
theorem shared_stage_hits_for_small {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal S_cfg A_cfg : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hcal : WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal)
    (D : CaptureFormula.Data s.middle.carrier S_cfg s.X A_cfg)
    (P : CreatureQSet.Params s.middle.carrier)
    (H : WideSharedStageOutputs st cal D P) :
    (∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∀ γ (hγ : γ ∈ s.base.κ),
        (∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier),
          ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a) →
        ∃ g ∈ omegaFunsIn W,
          ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g) ∧
    (∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∃ (S_cfg' X_cfg' A_cfg' : ZFSet.{u})
        (D' : CaptureFormula.Data s.middle.carrier S_cfg' X_cfg' A_cfg'),
        ∀ y ∈ omegaFunsIn W,
          ∃ b ∈ omegaFunsIn W, Capture.Captures D'.e y (ran D'.R) b) ∧
    (∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∃ P' : CreatureQSet.Params s.middle.carrier,
        ∀ Y ∈ W, Y ⊆ aleph1In s.middle.carrier →
          ∃ U, Coding.Codes P' Y U ∧
            ∃ L ∈ W, IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A) ∧
    (∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
        ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧
          (TreeKilled V W X ∨ TreeKilledStrong V W X)) :=
  ⟨fun G hG hG' γ hγ hh ↦ dom_hit_of_outputs st H.dom G hG hG' γ hγ hh,
   fun G hG hG' ↦ borel_hit_of_outputs st hcal D H.predict G hG hG',
   fun G hG hG' ↦ qset_hit_of_outputs st hcal D P H.code G hG hG',
   fun G hG hG' X hX hXsub ↦
     let ⟨V, instV, hVW, h1V, hXV, hk⟩ := tree_hit_of_outputs st hcal H.tree G hG hG' X hX hXsub
     ⟨V, instV, hVW, h1V, hXV, .inl hk⟩⟩

/-- Build `WideEndpointWitnesses st cal` directly from `WideEndpointStageOutputs`. -/
theorem wideEndpointWitnesses_of_outputs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal S_cfg A_cfg : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hcal : WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal)
    (D : CaptureFormula.Data s.middle.carrier S_cfg s.X A_cfg)
    (P : CreatureQSet.Params s.middle.carrier)
    (H : WideEndpointStageOutputs st cal D P) :
    WideEndpointWitnesses st cal :=
  wideEndpointWitnesses_of_stage_hits st hcal
    (fun G hG hG' γ hγ hh ↦ dom_hit_of_outputs st H.dom G hG hG' γ hγ hh)
    (fun G hG hG' γ hγ hh ↦ unsplit_hit_of_outputs st H.unsplit G hG hG' γ hγ hh)
    (fun G hG hG' ↦ borel_hit_of_outputs st hcal D H.predict G hG hG')
    (fun G hG hG' ↦ qset_hit_of_outputs st hcal D P H.code G hG hG')
    (fun G hG hG' ↦ tree_hit_of_outputs st hcal H.tree G hG hG')

/-- End-to-end `2 Q S` realisation from `WideStepHooks` and `WideEndpointStageOutputs`
(automatically pulling `D` from `WideSource.data` and `P` from `exists_params`). -/
theorem realised_qset_noTree_of_outputs
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      ∀ (S_cfg : ZFSet.{u}) (_hB : CaptureFrame.Base s.middle.carrier s.X S_cfg)
        (D : s.Parameters S_cfg) (P : CreatureQSet.Params s.middle.carrier),
      Σ' (H : WideStepHooks s c P_tag T cal),
        WideEndpointStageOutputs H.build_omega2_state.2.1 cal D P) :
    (UniverseProfile.withQSet false true true false true false false true).Realised.{u} := by
  obtain ⟨s, c, -, hsmall⟩ := WideSource.exists_ground_construction.{u}
  obtain ⟨cal, hcal⟩ := wide_requests_calendar s.prepared.ch hsmall
    s.base.reservoir_mem s.reservoir_size
  obtain ⟨S_cfg, hB, ⟨D⟩⟩ := s.data
  obtain ⟨P⟩ := exists_params s.prepared.ch
  obtain ⟨P_tag⟩ := TagPartition.exists_tagPartition s.middle
  obtain ⟨T⟩ := theta_for_wide_source s c
  let hpack := hooks_of s c P_tag T cal hcal S_cfg hB D P
  exact realised_qset_noTree_of_omega2_state hpack.1.build_omega2_state.2.1
    (wideEndpointWitnesses_of_outputs hpack.1.build_omega2_state.2.1 hcal D P hpack.2)

/-- `SmallDiamondBase` 2-step `CTM.History` entrypoint for `2 Q S` from
`WideStepHooks` and `WideEndpointStageOutputs`. -/
theorem smallDiamond_history_of_outputs
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      ∀ (S_cfg : ZFSet.{u}) (_hB : CaptureFrame.Base s.middle.carrier s.X S_cfg)
        (D : s.Parameters S_cfg) (P : CreatureQSet.Params s.middle.carrier),
      Σ' (H : WideStepHooks s c P_tag T cal),
        WideEndpointStageOutputs H.build_omega2_state.2.1 cal D P)
    {M : CTM.{u}}
    (hCH : CHIn M.carrier) (hD : DiamondIn M.carrier)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ∃ (W : CTM.{u}), M.carrier ⊂ W.carrier ∧
      (UniverseProfile.withQSet false true true false true false false true).Holds W.carrier ∧
      Nonempty (CTM.History M W) := by
  obtain ⟨c⟩ := exists_construction hD
  have hsetup : Setup M.carrier c.X :=
    ⟨hCH, c.mem_X, c.reals, c.uncountable,
      CaptureTraces.indexed c, CaptureTraces.traceCCC c,
      CaptureTraces.sections c, CaptureTraces.localizes c⟩
  let P_prep := prep (aleph2In_mem (M := M.carrier)) true
  obtain ⟨G_p, hG_p, -⟩ := exists_generic M P_prep P_prep.one_mem_P
  let s : WideSource.{u} := ⟨M, c.X, hsetup, G_p, hG_p⟩
  obtain ⟨cal, hcal⟩ := wide_calendar_of_small s hpow
  obtain ⟨S_cfg, hB, ⟨D⟩⟩ := s.data
  obtain ⟨P⟩ := exists_params s.prepared.ch
  obtain ⟨P_tag⟩ := TagPartition.exists_tagPartition s.middle
  obtain ⟨T⟩ := theta_for_wide_source s c
  let hpack := hooks_of s c P_tag T cal hcal S_cfg hB D P
  exact smallDiamond_history_of_omega2_state (s := s) hCH (c := c)
    hpack.1.build_omega2_state.2.1
    (wideEndpointWitnesses_of_outputs hpack.1.build_omega2_state.2.1 hcal D P hpack.2)

end TopologyByExample.Forcing.CaptureWideModels
