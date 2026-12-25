/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.Endpoints
public import TopologyByExample.Forcing.CaptureSmallTransfer.SignedBorelStage
public import TopologyByExample.Forcing.CaptureWideModels.WideModelShell

/-!
# Model endpoint shell for `6 Q S` parameterized over signed hooks

Cleanly wires `CaptureSmallTransfer.Endpoints.realised_small_qset_noTree_of_directSystem`
and `CaptureSmallTransfer.SignedBorelStage` to an `ω₂`-length `PairIter`
over a `WideSource`, keeping `6 Q S` independent of `2 Q S`'s `hunsplit` hook:

1. `SmallEndpointWitnesses`: replaces `hunsplit` in `WideEndpointWitnesses`
   with the sign-balanced splitting family `𝒮` (`SignBalanced` + `HasInjectionIn`
   into `aleph1In W` + infinite-subset covering), feeding directly into
   `StationMarker.splittingNumberEqAleph1In_of_signBalanced_family`.
2. `SignedWideHooks`: packages the completed `ω₂`-length `PairIter` tower,
   ground preparation (`Origin.Rows`), Case 2 `SignedBorelStage` certificate
   hook, and `SmallEndpointWitnesses`.
3. `realised_small_qset_noTree_of_hooks`: exact target shape of `6 Q S`
   `(UniverseProfile.withQSet true true true false true false false true).Realised.{u}`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta
open CaptureWideModels CaptureSmall CaptureSmall.Rule

/-- Signed endpoint witness bundle replacing `hunsplit` with a sign-balanced
splitting family `𝒮` of size `≤ ℵ₁`. -/
structure SmallEndpointWitnesses {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u}) : Prop where
  /-- Every `ω₂`-stage generic satisfies dominating, sign-balanced splitting,
  `¬ BorelIn`, `ExistsQSetIn`, and two-case tree elimination. -/
  witnesses : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := by
      rw [s.length]; exact omega_subset_alephNatIn 2 ZFSet.omega_zero
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      (∀ γ (hγ : γ ∈ s.base.κ),
        ∃ g ∈ omegaFunsIn W,
          ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g) ∧
      (∃ 𝒮 ∈ W, (∀ A ∈ 𝒮, IsInfiniteSubOmega A) ∧
        HasInjectionIn W 𝒮 (aleph1In W) ∧
        ∀ A ∈ TransitiveModel.powersetIn W ZFSet.omega.{u},
          IsInfiniteSubOmega A → ∃ Z : ℕ → Bool, SignBalanced Z ∧ zfSetOfBool.{u} Z ∈ 𝒮) ∧
      ¬ BorelIn W ∧
      ExistsQSetIn W ∧
      (∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
        ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X)

/-- Complete hook bundle for `6 Q S`: pairs the `ω₂`-length `IndExtState`
recursion hooks (`WideStepHooks`) with ground `Origin.Rows` preparation and
the `SmallEndpointWitnesses` sign-balanced splitting output. -/
structure SignedWideHooks (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}) :
    Type (u + 1) where
  /-- Underlying `ω₂`-length `IndExtState` recursion hooks (with signed
  `Rule.Signed` / `SignedBorelStage` guides supplied in `step_borel` / `step_fan`). -/
  wideHooks : WideStepHooks s c P_tag T cal
  /-- Ground-level `Origin.Rows` preparation certificate. -/
  origin_rows : ∀ {S : ZFSet.{u}}, CaptureFrame.Base s.ground.carrier c.X S →
    Capture.Trace.Frame s.ground.carrier S c.X (CaptureFrame.tests s.ground.carrier c.X S) →
    ∃ r Z, Origin.Rows s.ground.carrier S (CaptureFrame.tests s.ground.carrier c.X S) r Z
  /-- Signed endpoint witnesses for the completed `ω₂` chain. -/
  endpoint : SmallEndpointWitnesses wideHooks.build_omega2_state.2.1 cal

/-- Extract `6 Q S` from a completed `ω₂`-length `IndExtState` and
`SmallEndpointWitnesses` via `CaptureSmallTransfer.Endpoints`. -/
theorem realised_small_qset_noTree_of_omega2_state
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hccc : ∀ i (hi : i ∈ s.base.κ),
      HasCCC s.middle.carrier ((st.stage.iters 0).stage i hi).poset)
    (hw : SmallEndpointWitnesses st cal) :
    (UniverseProfile.withQSet true true true false true false false true).Realised.{u} := by
  let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := by
    rw [s.length]; exact omega_subset_alephNatIn 2 ZFSet.omega_zero
  let DS := (st.stage.iters 0).directSystem h0
  obtain ⟨G, hG, -⟩ :=
    exists_generic s.middle (st.stage.iters 0).poset (st.stage.iters 0).poset.one_mem_P
  obtain ⟨hG', hExt, -⟩ := (st.stage.iters 0).directSystem_generic_eq s.length h0 hG
  have ⟨hdom, ⟨𝒮, h𝒮m, h𝒮i, h𝒮inj, hcovS⟩, hBorel, hQ, hnoTree⟩ := hw.witnesses G hG hG'
  have hcast_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → (∀ (Q : ∀ W : Set ZFSet.{u}, [TransitiveModel W] → Prop), Q W₁ → Q W₂) := by
    intro _ _ _ _ he Q hq; subst he; exact hq
  have haleph1 : aleph1In (s.middle.extend (st.stage.iters 0).poset hG).carrier =
      aleph1In s.middle.carrier :=
    hcast_eq hExt (fun W _ ↦ aleph1In W = aleph1In s.middle.carrier)
      (DS.aleph1_of_omega2 s.length hccc hG')
  have hcov : MeagreCoveringEqAleph1In (s.middle.extend (st.stage.iters 0).poset hG).carrier :=
    wide_covering s (subset_genericExtension _ hG.one_mem) haleph1 (st.localizes G hG)
  refine realised_small_qset_noTree_of_directSystem DS s.length hccc hG'
    (fun γ hγ ↦ ?_)
    (hExt.symm ▸ h𝒮m) h𝒮i
    (hcast_eq hExt.symm (fun W _ ↦ HasInjectionIn W 𝒮 (aleph1In W)) h𝒮inj)
    (hcast_eq hExt.symm (fun W _ ↦
      ∀ A ∈ TransitiveModel.powersetIn W ZFSet.omega.{u},
        IsInfiniteSubOmega A → ∃ Z : ℕ → Bool, SignBalanced Z ∧ zfSetOfBool.{u} Z ∈ 𝒮) hcovS)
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

/-- Exact target shape of `6 Q S`
`(UniverseProfile.withQSet true true true false true false false true).Realised.{u}`
parameterized over `SignedWideHooks`. -/
theorem realised_small_qset_noTree_of_hooks
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      SignedWideHooks s c P_tag T cal) :
    (UniverseProfile.withQSet true true true false true false false true).Realised.{u} := by
  obtain ⟨s, c, -, hsmall⟩ := WideSource.exists_ground_construction.{u}
  obtain ⟨cal, hcal⟩ := wide_requests_calendar s.prepared.ch hsmall
    s.base.reservoir_mem s.reservoir_size
  obtain ⟨P_tag⟩ := TagPartition.exists_tagPartition s.middle
  obtain ⟨T⟩ := theta_for_wide_source s c
  let H := hooks_of s c P_tag T cal hcal
  let st := H.wideHooks.build_omega2_state.2.1
  exact realised_small_qset_noTree_of_omega2_state st
    (fun i hi ↦ pairIter_stage_ccc_of_ccc (st.stage.iters 0) hi (st.stage.cccs 0))
    H.endpoint

end TopologyByExample.Forcing.CaptureSmallTransfer
