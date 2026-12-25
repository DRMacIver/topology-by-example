/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.SignedPackBorel
public import TopologyByExample.Forcing.CaptureSmallTransfer.SignedPackSplitting
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteEndpoints
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.CreatureTower.Covering

/-!
# Sound `6 Q S` endpoint extraction and direct `Realised` / `CTM.History` entrypoints

Replaces the unsatisfiable `SmallEndpointWitnesses` / `SignedWideHooks` shell
(caused by unrestricted `SignBalanced` in `Splitting.lean`; see
`SignedPackSplitting.not_signBalanced`) with sound, satisfiable counterparts
wired directly to `Endpoints.realised_small_qset_noTree_of_splitting`,
`IndExtState.localizes`, `PairIter.directSystem_generic_eq`, `StationMarker`,
`CaptureFormula.Data`, `CreatureQSet.Coding`, and `TreeKilled`:

1. `SoundSmallEndpointWitnesses` and `SoundSignedWideHooks`: sound endpoint and
   hook bundles for `6 Q S` (using `SplittingNumberEqAleph1In W` extracted from
   `SoundSignBalancedChainData` / `OrdSignBalancedChainData`).
2. `soundSmallEndpointWitnesses_of_stage_hits` and
   `soundSmallEndpointWitnesses_of_ord_chain`: concrete builders from
   stage-level `WideCalendar` hits and a well-founded chain of signed cuts,
   discharging `MeagreCoveringEqAleph1In` via `st.localizes`, `¬ BorelIn` via
   `not_borel_omega2`, `ExistsQSetIn` via `qset_omega2`, and
   `SplittingNumberEqAleph1In` via `SoundSignBalancedChainData`.
3. `realised_small_qset_noTree_of_signed_pack` and
   `smallDiamond_history_capture_small_qset_noTree_of_signed_pack`: direct
   `6 Q S` entrypoints taking a `ConcreteWideStepPack` (e.g. from
   `mkSignedConcreteWideStepPack`) and sound stage hits, producing the exact
   target `Realised.{u}` and 2-step `CTM.History` types expected by
   `CaptureModels` and `UniverseSpectrum/Rows/Capture.lean`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CreatureQSet
open Capture CaptureWideModels CaptureSmall CaptureSmall.Rule

/-! ### 1. Sound endpoint and hook bundles for `6 Q S` -/

/-- Sound endpoint witness bundle for `6 Q S`: replaces the unsatisfiable
unrestricted `SignBalanced` clause of `SmallEndpointWitnesses` with
`SplittingNumberEqAleph1In W` (obtained from `SoundSignBalancedChainData` or
`OrdSignBalancedChainData`). -/
structure SoundSmallEndpointWitnesses {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u}) : Prop where
  /-- Every `ω₂`-stage generic satisfies dominating, `𝔰 = ℵ₁`, `¬ BorelIn`,
  `ExistsQSetIn`, and two-case tree elimination. -/
  witnesses : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      (∀ γ (hγ : γ ∈ s.base.κ),
        ∃ g ∈ omegaFunsIn W,
          ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g) ∧
      SplittingNumberEqAleph1In W ∧
      ¬ BorelIn W ∧
      ExistsQSetIn W ∧
      (∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
        ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X)

/-- Sound hook bundle for `6 Q S`: pairs `WideStepHooks` (e.g. from
`mkSignedConcreteWideStepPack.toWideStepHooks`) with ground `Origin.Rows`
preparation and `SoundSmallEndpointWitnesses`. -/
structure SoundSignedWideHooks (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}) :
    Type (u + 1) where
  /-- Underlying `ω₂`-length `IndExtState` recursion hooks. -/
  wideHooks : WideStepHooks s c P_tag T cal
  /-- Ground-level `Origin.Rows` preparation certificate with graded rows. -/
  origin_rows : ∀ {S : ZFSet.{u}}, CaptureFrame.Base s.ground.carrier c.X S →
    Capture.Trace.Frame s.ground.carrier S c.X (CaptureFrame.tests s.ground.carrier c.X S) →
    ∃ r Z, Origin.Rows s.ground.carrier S (CaptureFrame.tests s.ground.carrier c.X S) r Z ∧
      ∀ δ ∈ aleph1In s.ground.carrier,
        Check.Graded S (CaptureFrame.tests s.ground.carrier c.X S)
          (CaptureSmall.Levels.early (CaptureFrame.tests s.ground.carrier c.X S) r δ)
          S (apply Z δ)
  /-- Sound endpoint witnesses for the completed `ω₂` chain. -/
  endpoint : SoundSmallEndpointWitnesses wideHooks.build_omega2_state.2.1 cal

/-- Assemble `SoundSignedWideHooks` from `WideStepHooks` and
`SoundSmallEndpointWitnesses`, discharging `origin_rows` automatically from
`s.setup.ch` via `ground_origin_rows`. -/
def soundSignedWideHooksOfWideStepHooks
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {T : WideThetaChoice s c} {cal : ZFSet.{u}}
    (H : WideStepHooks s c P_tag T cal)
    (hw : SoundSmallEndpointWitnesses H.build_omega2_state.2.1 cal) :
    SoundSignedWideHooks s c P_tag T cal where
  wideHooks := H
  origin_rows hB f := ground_origin_rows s c hB f
  endpoint := hw

/-- Assemble `SoundSignedWideHooks` directly from a `ConcreteWideStepPack`
(such as the output of `mkSignedConcreteWideStepPack`) and
`SoundSmallEndpointWitnesses`. -/
def soundSignedWideHooksOfConcretePack
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {T : WideThetaChoice s c} {cal : ZFSet.{u}}
    (P : ConcreteWideStepPack s c P_tag T cal)
    (hw : SoundSmallEndpointWitnesses P.toWideStepHooks.build_omega2_state.2.1 cal) :
    SoundSignedWideHooks s c P_tag T cal :=
  soundSignedWideHooksOfWideStepHooks P.toWideStepHooks hw

/-! ### 2. Concrete endpoint construction from stage hits and signed cut chains -/

/-- Build `SoundSmallEndpointWitnesses` from a completed `ω₂`-length
`IndExtState`, its cofinal `WideCalendar`, stage-level calendar hits, and a
well-founded `SoundSignBalancedChainData` at every `ω₂`-stage generic:
- `¬ BorelIn W` is discharged via `not_borel_omega2` (`CaptureFormula.Data`),
- `ExistsQSetIn W` is discharged via `qset_omega2` (`CreatureQSet.Params`),
- `SplittingNumberEqAleph1In W` is discharged via
  `SoundSignBalancedChainData.splittingNumberEqAleph1In`,
- `hcal.hits` is provided directly to `hdom_hit` as in
  `WidePackConcreteEndpoints.wideEndpointWitnesses_of_stage_hits`. -/
theorem soundSmallEndpointWitnesses_of_stage_hits
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hcal : WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal)
    (hdom_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∀ γ (hγ : γ ∈ s.base.κ),
        (∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier),
          ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a) →
        ∃ g ∈ omegaFunsIn W,
          ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g)
    (hchain : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
        Nonempty (SoundSignBalancedChainData W))
    (hBorel_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∃ (S_cfg X_cfg A_cfg : ZFSet.{u})
        (D : CaptureFormula.Data s.middle.carrier S_cfg X_cfg A_cfg),
        ∀ y ∈ omegaFunsIn W,
          ∃ b ∈ omegaFunsIn W, Capture.Captures D.e y (ran D.R) b)
    (hQ_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∃ P : CreatureQSet.Params s.middle.carrier,
        ∀ Y ∈ W, Y ⊆ aleph1In s.middle.carrier →
          ∃ U, Coding.Codes P Y U ∧
            ∃ L ∈ W, IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A)
    (htree_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
        ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧
          (TreeKilled V W X ∨ TreeKilledStrong V W X)) :
    SoundSmallEndpointWitnesses st cal := by
  refine ⟨fun G hG hG' ↦ ?_⟩
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
  let DS := (st.stage.iters 0).directSystem h0
  let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
  have hccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (DS.stage i hi) :=
    fun i hi ↦ pairIter_stage_ccc_of_ccc (st.stage.iters 0) hi (st.stage.cccs 0)
  obtain ⟨_, hExt, -⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  have hhits : ∀ γ ∈ s.base.κ,
      ∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier),
        ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a :=
    fun γ hγ a ha ↦ by
      have hγ' : γ ∈ aleph2In s.middle.carrier := s.length ▸ hγ
      obtain ⟨j, hj, hγj, heq⟩ := hcal.hits a ha γ hγ'
      exact ⟨j, s.length.symm ▸ hj, hγj, heq⟩
  have hcast_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ →
      (∀ (Q : ∀ U : Set ZFSet.{u}, [TransitiveModel U] → Prop), Q W₁ → Q W₂) := by
    intro _ _ _ _ he Q hq; subst he; exact hq
  obtain ⟨Dchain⟩ := hchain G hG hG'
  have hs_num : SplittingNumberEqAleph1In W := Dchain.splittingNumberEqAleph1In
  have hBorel : ¬ BorelIn W := by
    obtain ⟨S_cfg, X_cfg, A_cfg, D, hcap⟩ := hBorel_hit G hG hG'
    have h1 := not_borel_omega2 D DS s.length hccc hG' (fun _ h ↦ h) rfl fun y hy ↦ by
      obtain ⟨b, hb, hc⟩ := hcap y
        (hcast_eq hExt (fun U _ ↦ y ∈ omegaFunsIn U) hy)
      exact ⟨b, hcast_eq hExt.symm (fun U _ ↦ b ∈ omegaFunsIn U) hb, hc⟩
    exact hcast_eq hExt (fun U _ ↦ ¬ BorelIn U) h1
  have hQ : ExistsQSetIn W := by
    obtain ⟨P, hcode⟩ := hQ_hit G hG hG'
    have h1 := qset_omega2 P DS s.length hccc hG' (fun _ h ↦ h) rfl fun Y hY hYsub ↦ by
      obtain ⟨U, hc, L, hL, hinf, ha⟩ := hcode Y (hExt ▸ hY) hYsub
      exact ⟨U, hc, L, hExt.symm ▸ hL, hinf, ha⟩
    exact hcast_eq hExt (fun U _ ↦ ExistsQSetIn U) h1
  have htree : ∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
      ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
        V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X := fun X hX hXsub ↦ by
    obtain ⟨V, instV, hVW, h1V, hXV, hk⟩ := htree_hit G hG hG' X hX hXsub
    exact ⟨V, instV, hVW, h1V, hXV,
      hk.elim id (treeKilled_of_case2_strong hVW)⟩
  exact ⟨fun γ hγ ↦ hdom_hit G hG hG' γ hγ (hhits γ hγ),
    hs_num, hBorel, hQ, htree⟩

/-- Ordinal-chain specialization of `soundSmallEndpointWitnesses_of_stage_hits`,
taking an `OrdSignBalancedChainData W s.middle.carrier s.base.κ` directly. -/
theorem soundSmallEndpointWitnesses_of_ord_chain
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hcal : WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal)
    (hdom_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∀ γ (hγ : γ ∈ s.base.κ),
        (∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier),
          ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a) →
        ∃ g ∈ omegaFunsIn W,
          ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g)
    (hchain : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
        Nonempty (OrdSignBalancedChainData W s.middle.carrier s.base.κ
          (st.stage.iters 0).ord))
    (hBorel_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∃ (S_cfg X_cfg A_cfg : ZFSet.{u})
        (D : CaptureFormula.Data s.middle.carrier S_cfg X_cfg A_cfg),
        ∀ y ∈ omegaFunsIn W,
          ∃ b ∈ omegaFunsIn W, Capture.Captures D.e y (ran D.R) b)
    (hQ_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∃ P : CreatureQSet.Params s.middle.carrier,
        ∀ Y ∈ W, Y ⊆ aleph1In s.middle.carrier →
          ∃ U, Coding.Codes P Y U ∧
            ∃ L ∈ W, IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A)
    (htree_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
        ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧
          (TreeKilled V W X ∨ TreeKilledStrong V W X)) :
    SoundSmallEndpointWitnesses st cal :=
  soundSmallEndpointWitnesses_of_stage_hits st hcal hdom_hit
    (fun G hG hG' ↦ let ⟨D⟩ := hchain G hG hG'; ⟨D.toSoundChain⟩)
    hBorel_hit hQ_hit htree_hit

/-! ### 3. Direct `6 Q S` `Realised` and 2-step `CTM.History` entrypoints -/

/-- Extract `6 Q S` (`Realised.{u}`) from a completed `ω₂`-length
`IndExtState` and `SoundSmallEndpointWitnesses`, discharging
`MeagreCoveringEqAleph1In` directly via `st.localizes` and `aleph1` preservation
via `PairIter.directSystem_generic_eq`. -/
theorem realised_small_qset_noTree_of_sound_omega2_state
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hw : SoundSmallEndpointWitnesses st cal) :
    (UniverseProfile.withQSet true true true false true false false true).Realised.{u} := by
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
  let DS := (st.stage.iters 0).directSystem h0
  have hccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (DS.stage i hi) :=
    fun i hi ↦ pairIter_stage_ccc_of_ccc (st.stage.iters 0) hi (st.stage.cccs 0)
  obtain ⟨G, hG, -⟩ :=
    exists_generic s.middle (st.stage.iters 0).poset (st.stage.iters 0).poset.one_mem_P
  obtain ⟨hG', hExt, -⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  have ⟨hdom, hs_num, hBorel, hQ, hnoTree⟩ := hw.witnesses G hG hG'
  have hcast_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → (∀ (Q : ∀ W : Set ZFSet.{u}, [TransitiveModel W] → Prop), Q W₁ → Q W₂) := by
    intro _ _ _ _ he Q hq; subst he; exact hq
  have haleph1 : aleph1In (s.middle.extend (st.stage.iters 0).poset hG).carrier =
      aleph1In s.middle.carrier :=
    hcast_eq hExt (fun W _ ↦ aleph1In W = aleph1In s.middle.carrier)
      (DS.aleph1_of_omega2 s.length hccc hG')
  have hcov : MeagreCoveringEqAleph1In (s.middle.extend (st.stage.iters 0).poset hG).carrier :=
    wide_covering s (subset_genericExtension _ hG.one_mem) haleph1 (st.localizes G hG)
  refine realised_small_qset_noTree_of_splitting DS s.length hccc hG'
    (fun γ hγ ↦ ?_)
    (hcast_eq hExt.symm (fun W _ ↦ SplittingNumberEqAleph1In W) hs_num)
    (hcast_eq hExt.symm (fun W _ ↦ ¬ BorelIn W) hBorel)
    (hcast_eq hExt.symm (fun W _ ↦ ExistsQSetIn W) hQ)
    (hcast_eq hExt.symm (fun W _ ↦ MeagreCoveringEqAleph1In W) hcov)
    (fun X hX hXsub ↦ ?_)
  · obtain ⟨g, hg, hd⟩ := hdom γ hγ
    exact ⟨g, hcast_eq hExt.symm (fun W _ ↦ g ∈ omegaFunsIn W) hg, hd⟩
  · obtain ⟨V, instV, hVW, h1V, hXV, hk⟩ := hnoTree X (hExt ▸ hX)
      (hcast_eq hExt (fun W _ ↦ X ⊆ CaptureBranch.slots (aleph1In W)) hXsub)
    refine ⟨V, instV, hExt.symm ▸ hVW,
      hcast_eq hExt.symm (fun W _ ↦ aleph1In W = aleph1In V) h1V, hXV,
      hcast_eq hExt.symm (fun W _ ↦ TreeKilled V W X) hk⟩

/-- Build the exact 2-step `CTM.History` (`s.ground → s.middle → W`) for `6 Q S`
from a completed `ω₂`-length `IndExtState` and `SoundSmallEndpointWitnesses`
over any `WideSource` with `CHIn s.ground.carrier`. -/
theorem smallDiamond_history_of_sound_omega2_state
    {s : WideSource.{u}} (hCH : CHIn s.ground.carrier)
    {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hw : SoundSmallEndpointWitnesses st cal) :
    ∃ (W : CTM.{u}), s.ground.carrier ⊂ W.carrier ∧
      (UniverseProfile.withQSet true true true false true false false true).Holds W.carrier ∧
      Nonempty (CTM.History s.ground W) := by
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
  let DS := (st.stage.iters 0).directSystem h0
  have hccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (DS.stage i hi) :=
    fun i hi ↦ pairIter_stage_ccc_of_ccc (st.stage.iters 0) hi (st.stage.cccs 0)
  obtain ⟨G, hG, -⟩ :=
    exists_generic s.middle (st.stage.iters 0).poset (st.stage.iters 0).poset.one_mem_P
  obtain ⟨hG', hExt, -⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  have ⟨hdom, hs_num, hBorel, hQ, hnoTree⟩ := hw.witnesses G hG hG'
  let W := s.middle.extend (st.stage.iters 0).poset hG
  have hcast_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ →
      (∀ (Q : ∀ V : Set ZFSet.{u}, [TransitiveModel V] → Prop), Q W₁ → Q W₂) := by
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
  have hv : (UniverseProfile.withQSet true true true false true false false true).Holds
      W.carrier := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp [UniverseProfile.withQSet, UniverseProfile.withTree,
        hb_num, hc, hd, hn, hP, hs_num, hBorel_W, hcov, hpow_W, hQ_W, ht, hT_W, hM_no]
  let hist : CTM.History s.ground W :=
    .cons (.ofGeneric s.ground _ s.generic)
      (.cons (.ofGeneric s.middle (st.stage.iters 0).poset hG) (.nil _))
  refine ⟨W, ⟨hist.subset, fun hr ↦
    hc (CTM.eq_of_carrier_eq (Set.Subset.antisymm hist.subset hr) ▸ hCH)⟩, hv, ⟨hist⟩⟩

/-- Direct `6 Q S` realisability entrypoint taking a `ConcreteWideStepPack`
(e.g. built via `mkSignedConcreteWideStepPack`) and
`SoundSmallEndpointWitnesses`, matching `WidePackConcrete.realised_qset_noTree_of_concrete_pack`
and the exact target type of `6 Q S`. -/
theorem realised_small_qset_noTree_of_signed_pack
    (pack_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      Σ' (P : ConcreteWideStepPack s c P_tag T cal),
        SoundSmallEndpointWitnesses P.toWideStepHooks.build_omega2_state.2.1 cal) :
    (UniverseProfile.withQSet true true true false true false false true).Realised.{u} := by
  obtain ⟨s, c, -, hsmall⟩ := WideSource.exists_ground_construction.{u}
  obtain ⟨cal, hcal⟩ := wide_requests_calendar s.prepared.ch hsmall
    s.base.reservoir_mem s.reservoir_size
  obtain ⟨P_tag⟩ := TagPartition.exists_tagPartition s.middle
  obtain ⟨T⟩ := theta_for_wide_source s c
  let ⟨P, hw⟩ := pack_of s c P_tag T cal hcal
  exact realised_small_qset_noTree_of_sound_omega2_state
    P.toWideStepHooks.build_omega2_state.2.1 hw

/-- Direct `6 Q S` `SmallDiamondBase` history entrypoint taking a
`ConcreteWideStepPack` (e.g. built via `mkSignedConcreteWideStepPack`) and
`SoundSmallEndpointWitnesses`, producing the exact 2-step `CTM.History`
(`M₀ → M₀[G_prep] → M₀[G_prep][G_ω₂]`) with strict growth (`CHIn M₀`, `¬ CHIn W`),
matching `WideModelShell.smallDiamond_history_capture_qset_noTree_of_hooks` and
`Forcing/UniverseSpectrum/Rows/Capture.lean`. -/
theorem smallDiamond_history_capture_small_qset_noTree_of_signed_pack
    (pack_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      Σ' (P : ConcreteWideStepPack s c P_tag T cal),
        SoundSmallEndpointWitnesses P.toWideStepHooks.build_omega2_state.2.1 cal)
    {M : CTM.{u}}
    (hCH : CHIn M.carrier) (hD : DiamondIn M.carrier)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ∃ (W : CTM.{u}), M.carrier ⊂ W.carrier ∧
      (UniverseProfile.withQSet true true true false true false false true).Holds W.carrier ∧
      Nonempty (CTM.History M W) := by
  obtain ⟨prep⟩ := prepare_smallDiamond_signed hCH hD hpow
  let ⟨P, hw⟩ := pack_of prep.source prep.construction prep.tagPartition prep.theta
    prep.calendar prep.isCalendar
  have hres := smallDiamond_history_of_sound_omega2_state (s := prep.source)
    (by rw [prep.ground_eq]; exact hCH) (c := prep.construction)
    P.toWideStepHooks.build_omega2_state.2.1 hw
  exact (show ∀ K : CTM.{u}, prep.source.ground = K →
      (∃ (W : CTM.{u}), prep.source.ground.carrier ⊂ W.carrier ∧
        (UniverseProfile.withQSet true true true false true false false true).Holds W.carrier ∧
        Nonempty (CTM.History prep.source.ground W)) →
      ∃ (W : CTM.{u}), K.carrier ⊂ W.carrier ∧
        (UniverseProfile.withQSet true true true false true false false true).Holds W.carrier ∧
        Nonempty (CTM.History K W) from fun _ hK h ↦ by subst hK; exact h) M prep.ground_eq hres

end TopologyByExample.Forcing.CaptureSmallTransfer
