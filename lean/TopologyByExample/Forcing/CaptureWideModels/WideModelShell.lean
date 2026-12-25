/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideRecursion
public import TopologyByExample.Forcing.CaptureWideModels.Endpoints
public import TopologyByExample.Forcing.CaptureWideModels.WideRuns
public import TopologyByExample.Forcing.Boolean.History
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.CreatureTower.Covering

/-!
# Model endpoint shell for `2 Q S` parameterized over `WideStepHooks`

Connects the completed `ω₂`-length `IndExtState` produced by
`WideStepHooks.build_omega2_state` directly to `PairIter.directSystem` and
`CaptureWideModels.Endpoints.realised_qset_noTree_of_directSystem`:

1. `WideEndpointWitnesses`: packages the five stage-level endpoint witnesses
   (`hdom`, `hunsplit`, `hBorel`, `hQ`, `hnoTree`) discharged by the cofinal
   `WideCalendar` hits along the completed `ω₂` chain.
2. `WideStepHooks.toWideIterationResult`: extracts the `DirectSystem` and
   produces a `WideIterationResult s c cal`.
3. `realised_capture_qset_noTree_of_hooks`: exact target shape of `2 Q S`
   `(UniverseProfile.withQSet false true true false true false false true).Realised.{u}`.
4. `smallDiamond_history_capture_qset_noTree_of_hooks`: builds the 2-step
   `CTM.History` (`M₀ → M₀[G_prep] → M₀[G_prep][G_ω₂]`) realising `2 Q S`
   from any `SmallDiamondBase` ground (`CHIn ∧ DiamondIn ∧ 2^ℵ₁ ≤ ℵ₂`),
   matching `Wip/BooleanRows/Capture.lean` without importing `Wip/`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CreatureQSet

/-- Endpoint witness bundle for a completed `ω₂`-length `IndExtState`
over a cofinal `WideCalendar`. -/
structure WideEndpointWitnesses {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u}) : Prop where
  /-- Every `ω₂`-stage generic satisfies the five non-covering cardinal-characteristic
  witnesses (covering `MeagreCoveringEqAleph1In` comes for free from `st.localizes`!). -/
  witnesses : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := omega_subset_alephNatIn 2 ZFSet.omega_zero |> fun h ↦
      s.length.symm ▸ h
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      (∀ γ (hγ : γ ∈ s.base.κ),
        ∃ g ∈ omegaFunsIn W,
          ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g) ∧
      (∀ γ (hγ : γ ∈ s.base.κ),
        ∃ Y ∈ W, IsInfiniteSubOmega Y ∧
          ∀ B ∈ (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier,
            ¬ (IsInfiniteSubOmega (Y ∩ B) ∧ IsInfiniteSubOmega (Y \ B))) ∧
      ¬ BorelIn W ∧
      ExistsQSetIn W ∧
      (∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
        ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X)

/-- `∅ ∈ s.base.κ` for every `WideSource`. -/
theorem WideSource.zero_mem_kappa (s : WideSource.{u}) : (∅ : ZFSet.{u}) ∈ s.base.κ := by
  rw [s.length]
  exact omega_subset_alephNatIn 2 ZFSet.omega_zero

/-- Every proper prefix stage `(I.stage i hi).poset` of a ccc `PairIter` is ccc,
because restricting a common extension to `i` stays inside `I.stage i hi`. -/
theorem pairIter_stage_ccc_of_ccc {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f δ i : ZFSet.{u}}
    (I : PairIter C B f δ) (hi : i ∈ δ) (hccc : HasCCC M.carrier I.poset) :
    HasCCC M.carrier (I.stage i hi).poset := by
  intro A hAm hanti
  refine hccc A hAm ⟨fun p hp ↦ ?_, fun p hp q hq hne ⟨r, hr, hrp, hrq⟩ ↦ ?_⟩
  · obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hp)
    exact ZFSet.pair_mem_prod.mpr
      ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono (I.ord.isTransitive i hi))⟩
  · obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hp)
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hq)
    obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hr
    have hiM : i ∈ M.carrier := TransitiveModel.trans I.mem hi
    have hwi : restrict w i ∈ C.pool i := mem_pool.mpr ((mem_pool.mp hw).cut hiM)
    have hres_id : ∀ {x : ZFSet.{u}}, C.Valid i x → restrict x i = x := fun hx ↦
      ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
        obtain ⟨l, η, rfl⟩ := hx.fn.1 z hz
        exact pair_mem_restrict.mpr ⟨hz, hx.bound (mem_dom.mpr ⟨η, hz⟩)⟩⟩
    exact hanti.2 _ hp _ hq hne ⟨ZFSet.pair d (restrict w i),
      ZFSet.pair_mem_prod.mpr ⟨hd, hwi⟩,
      (I.stage i hi).le_iff.mpr ⟨hd, hwi, ha, hu, (I.le_iff.mp hrp).2.2.2.2.1,
        hres_id (mem_pool.mp hu) ▸
          (I.le_iff.mp hrp).2.2.2.2.2.cut (mem_pool.mp hw).fn (mem_pool.mp hu).fn
            (I.ord.mem hi)⟩,
      (I.stage i hi).le_iff.mpr ⟨hd, hwi, hb, hv, (I.le_iff.mp hrq).2.2.2.2.1,
        hres_id (mem_pool.mp hv) ▸
          (I.le_iff.mp hrq).2.2.2.2.2.cut (mem_pool.mp hw).fn (mem_pool.mp hv).fn
            (I.ord.mem hi)⟩⟩

/-- Extract a `DirectSystem` endpoint proof of `2 Q S` directly from a
completed `ω₂`-length `IndExtState` and `WideEndpointWitnesses` (using
`st.localizes`, `PairIter.directSystem_generic_eq`, and
`Endpoints.realised_qset_noTree_of_directSystem`). -/
theorem realised_qset_noTree_of_omega2_state
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hw : WideEndpointWitnesses st cal) :
    (UniverseProfile.withQSet false true true false true false false true).Realised.{u} := by
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
  let DS := (st.stage.iters 0).directSystem h0
  have hccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (DS.stage i hi) :=
    fun i hi ↦ pairIter_stage_ccc_of_ccc (st.stage.iters 0) hi (st.stage.cccs 0)
  obtain ⟨G, hG, -⟩ :=
    exists_generic s.middle (st.stage.iters 0).poset (st.stage.iters 0).poset.one_mem_P
  obtain ⟨hG', hExt, -⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  have ⟨hdom, hunsplit, hBorel, hQ, hnoTree⟩ := hw.witnesses G hG hG'
  have hcast_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → (∀ (Q : ∀ W : Set ZFSet.{u}, [TransitiveModel W] → Prop), Q W₁ → Q W₂) := by
    intro _ _ _ _ he Q hq; subst he; exact hq
  have haleph1 : aleph1In (s.middle.extend (st.stage.iters 0).poset hG).carrier =
      aleph1In s.middle.carrier :=
    hcast_eq hExt (fun W _ ↦ aleph1In W = aleph1In s.middle.carrier)
      (DS.aleph1_of_omega2 s.length hccc hG')
  have hcov : MeagreCoveringEqAleph1In (s.middle.extend (st.stage.iters 0).poset hG).carrier :=
    wide_covering s (subset_genericExtension _ hG.one_mem) haleph1 (st.localizes G hG)
  refine realised_qset_noTree_of_directSystem DS s.length hccc hG'
    (fun γ hγ ↦ ?_) (fun γ hγ ↦ ?_)
    (hcast_eq hExt.symm (fun W _ ↦ ¬ BorelIn W) hBorel)
    (hcast_eq hExt.symm (fun W _ ↦ ExistsQSetIn W) hQ)
    (hcast_eq hExt.symm (fun W _ ↦ MeagreCoveringEqAleph1In W) hcov)
    (fun X hX hXsub ↦ ?_)
  · obtain ⟨g, hg, hd⟩ := hdom γ hγ
    exact ⟨g, hcast_eq hExt.symm (fun W _ ↦ g ∈ omegaFunsIn W) hg, hd⟩
  · obtain ⟨Y, hY, hinf, hu⟩ := hunsplit γ hγ
    exact ⟨Y, hExt.symm ▸ hY, hinf, hu⟩
  · obtain ⟨V, instV, hVW, h1V, hXV, hk⟩ := hnoTree X (hExt ▸ hX)
      (hcast_eq hExt (fun W _ ↦ X ⊆ CaptureBranch.slots (aleph1In W)) hXsub)
    refine ⟨V, instV, hExt.symm ▸ hVW, ?_, hXV, ?_⟩
    · rw [hcast_eq hExt.symm (fun W _ ↦ aleph1In W = aleph1In V) h1V]
    · exact hcast_eq hExt.symm (fun W _ ↦ TreeKilled V W X) hk

/-- Build `realised_capture_qset_noTree_of_hooks`: exact target shape of `2 Q S`
`(UniverseProfile.withQSet false true true false true false false true).Realised.{u}`
parameterized over `WideStepHooks` and `WideEndpointWitnesses`. -/
theorem realised_capture_qset_noTree_of_hooks
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      Σ' (H : WideStepHooks s c P_tag T cal),
        WideEndpointWitnesses H.build_omega2_state.2.1 cal) :
    (UniverseProfile.withQSet false true true false true false false true).Realised.{u} := by
  obtain ⟨s, c, -, hsmall⟩ := WideSource.exists_ground_construction.{u}
  obtain ⟨cal, hcal⟩ := wide_requests_calendar s.prepared.ch hsmall
    s.base.reservoir_mem s.reservoir_size
  obtain ⟨P_tag⟩ := TagPartition.exists_tagPartition s.middle
  obtain ⟨T⟩ := theta_for_wide_source s c
  let hpack := hooks_of s c P_tag T cal hcal
  let H := hpack.1
  let hw := hpack.2
  exact realised_qset_noTree_of_omega2_state H.build_omega2_state.2.1 hw

/-- Helper: build the 2-step `CTM.History` for `2 Q S` from a completed
`ω₂`-length `IndExtState` over any `WideSource`. -/
theorem smallDiamond_history_of_omega2_state
    {s : WideSource.{u}} (hCH : CHIn s.ground.carrier)
    {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hw : WideEndpointWitnesses st cal) :
    ∃ (W : CTM.{u}), s.ground.carrier ⊂ W.carrier ∧
      (UniverseProfile.withQSet false true true false true false false true).Holds W.carrier ∧
      Nonempty (CTM.History s.ground W) := by
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
  let DS := (st.stage.iters 0).directSystem h0
  have hccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (DS.stage i hi) :=
    fun i hi ↦ pairIter_stage_ccc_of_ccc (st.stage.iters 0) hi (st.stage.cccs 0)
  obtain ⟨G, hG, -⟩ :=
    exists_generic s.middle (st.stage.iters 0).poset (st.stage.iters 0).poset.one_mem_P
  obtain ⟨hG', hExt, -⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  have ⟨hdom, hunsplit, hBorel, hQ, hnoTree⟩ := hw.witnesses G hG hG'
  let W := s.middle.extend (st.stage.iters 0).poset hG
  have hcast_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → (∀ (Q : ∀ W : Set ZFSet.{u}, [TransitiveModel W] → Prop), Q W₁ → Q W₂) := by
    intro _ _ _ _ he Q hq; subst he; exact hq
  have haleph1 : aleph1In W.carrier = aleph1In s.middle.carrier :=
    hcast_eq hExt (fun V _ ↦ aleph1In V = aleph1In s.middle.carrier)
      (DS.aleph1_of_omega2 s.length hccc hG')
  have hcov : MeagreCoveringEqAleph1In W.carrier :=
    wide_covering s (subset_genericExtension _ hG.one_mem) haleph1 (st.localizes G hG)
  have hT := no_tree_wide fun X hX hXsub ↦ by
    obtain ⟨V, instV, hVW, h1V, hXV, hk⟩ := hnoTree X (hExt ▸ hX)
      (hcast_eq hExt (fun U _ ↦ X ⊆ CaptureBranch.slots (aleph1In U)) hXsub)
    refine ⟨V, instV, hExt.symm ▸ hVW,
      hcast_eq hExt.symm (fun U _ ↦ aleph1In U = aleph1In V) h1V, hXV,
      hcast_eq hExt.symm (fun U _ ↦ TreeKilled V U X) hk⟩
  have hb_num : ¬ BoundingNumberEqAleph1In W.carrier :=
    hcast_eq hExt (fun U _ ↦ ¬ BoundingNumberEqAleph1In U)
      (not_bounding_omega2 DS s.length hccc hG' fun γ hγ ↦ by
        obtain ⟨g, hg, hd⟩ := hdom γ hγ
        exact ⟨g, hcast_eq hExt.symm (fun U _ ↦ g ∈ omegaFunsIn U) hg, hd⟩)
  have hs_num : ¬ SplittingNumberEqAleph1In W.carrier :=
    hcast_eq hExt (fun U _ ↦ ¬ SplittingNumberEqAleph1In U)
      (not_splitting_omega2 DS s.length hccc hG' fun γ hγ ↦ by
        obtain ⟨Y, hY, hinf, hu⟩ := hunsplit γ hγ
        exact ⟨Y, hExt.symm ▸ hY, hinf, hu⟩)
  have hc := mt chIn_implies_boundingNumberEqAleph1In hb_num
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb_num
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb_num
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hpowW := hQ.powerAleph1EqContinuumIn
  have ht := CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov
  have hM_no : ¬ MartinAxiomAleph1In W.carrier :=
    fun h ↦ martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In h hcov
  have hT_W : ¬ ExistsBinarySouslinTreeIn W.carrier :=
    hcast_eq hExt (fun U _ ↦ ¬ ExistsBinarySouslinTreeIn U) hT
  have hBorel_W : ¬ BorelIn W.carrier := hBorel
  have hQ_W : ExistsQSetIn W.carrier := hQ
  have hpow_W : PowerAleph1EqContinuumIn W.carrier := hpowW
  have hv : (UniverseProfile.withQSet false true true false true false false true).Holds
      W.carrier := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp [UniverseProfile.withQSet, UniverseProfile.withTree,
        hb_num, hc, hd, hn, hP, hs_num, hBorel_W, hcov, hpow_W, hQ_W, ht, hT_W, hM_no]
  let hist : CTM.History s.ground W :=
    .cons (.ofGeneric s.ground _ s.generic)
      (.cons (.ofGeneric s.middle (st.stage.iters 0).poset hG) (.nil _))
  refine ⟨W, ⟨hist.subset, fun hr ↦
    hc (CTM.eq_of_carrier_eq (Set.Subset.antisymm hist.subset hr) ▸ hCH)⟩, hv, ⟨hist⟩⟩

/-- `SmallDiamondBase` history theorem for `2 Q S`, parameterized over
`WideStepHooks` and `WideEndpointWitnesses`. Produces the exact 2-step
`CTM.History` (`M₀ → M₀[G_prep] → M₀[G_prep][G_ω₂]`) with strict growth
(`CHIn M₀`, `¬ CHIn W`), matching `Wip/BooleanRows/Capture.lean`. -/
theorem smallDiamond_history_capture_qset_noTree_of_hooks
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      Σ' (H : WideStepHooks s c P_tag T cal),
        WideEndpointWitnesses H.build_omega2_state.2.1 cal)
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
  obtain ⟨P_tag⟩ := TagPartition.exists_tagPartition s.middle
  obtain ⟨T⟩ := theta_for_wide_source s c
  exact smallDiamond_history_of_omega2_state (s := s) hCH (c := c)
    (hooks_of s c P_tag T cal hcal).1.build_omega2_state.2.1
    (hooks_of s c P_tag T cal hcal).2

end TopologyByExample.Forcing.CaptureWideModels
