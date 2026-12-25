/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideModelShell
public import TopologyByExample.Forcing.CaptureSmallTransfer.SmallModelShell
public import TopologyByExample.Forcing.CaptureWideModels.WideStepTree

/-!
# Concrete `WideEndpointWitnesses` and `SmallEndpointWitnesses` extraction

Connects the completed `ω₂`-length `IndExtState` returned by
`WideStepHooks.build_omega2_state` directly to:
1. `WideModelShell.WideEndpointWitnesses` (for `2 Q S`), discharging
   - `MeagreCoveringEqAleph1In` directly from `st.localizes` (inside
     `WideModelShell.realised_qset_noTree_of_omega2_state`),
   - `hdom` from cofinal `WideCalendar` hits on `speeds`,
   - `hunsplit` from cofinal `WideCalendar` hits on `ω` / `aleph1In`,
   - `hBorel` (`¬ BorelIn W`) from `Endpoints.not_borel_omega2`
     (via `Capture.Trace.Data.recode`),
   - `hQ` (`ExistsQSetIn W`) from `Endpoints.qset_omega2`
     (via `CreatureQSet.Coding.qset`),
   - `hnoTree` (`TreeKilled`) from Case 1 / Case 2 hits on
     `CaptureBranch.slots (aleph1In W)` (including `case2_kills_tree_strong`).
2. `SmallModelShell.SmallEndpointWitnesses` (for `6 Q S`), replacing `hunsplit`
   with the sign-balanced splitting family `𝒮` (`SignBalanced` + size `≤ ℵ₁`).
3. `wideEndpointWitnesses_of_hooks`: extracts `WideEndpointWitnesses` directly
   from `WideStepHooks.build_omega2_state` parameterized over the stage
   realization witnesses (independent of how `step_borel` is implemented!).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CreatureQSet
open Capture CaptureSmallTransfer CaptureSmall.Rule

/-- Build `WideEndpointWitnesses st cal` from a completed `ω₂`-length
`IndExtState` and the stage-level `WideCalendar` realization witnesses:
- `hdom_hit`: dominating real added after every stage `γ ∈ s.base.κ`,
- `hunsplit_hit`: unsplit infinite subset of `ω` added after every stage `γ`,
- `hcap_hit`: every real `y : ω → ω` in `W` is captured by a fan branch
  (`Capture.Trace.Data` + `Endpoints.not_borel_omega2`),
- `hqset_hit`: every `Y ⊆ aleph1In s.middle` in `W` is coded by an infinite
  subset of `ω` (`CreatureQSet.Params` + `Endpoints.qset_omega2`),
- `htree_hit`: every Souslin-tree request `X ⊆ slots (aleph1In W)` is killed
  via Case 1 or Case 2 (`TreeKilled`). -/
theorem wideEndpointWitnesses_of_stage_hits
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
    (hunsplit_hit : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∀ γ (hγ : γ ∈ s.base.κ),
        (∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier),
          ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a) →
        ∃ Y ∈ W, IsInfiniteSubOmega Y ∧
          ∀ B ∈ (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier,
            ¬ (IsInfiniteSubOmega (Y ∩ B) ∧ IsInfiniteSubOmega (Y \ B)))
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
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X) :
    WideEndpointWitnesses st cal := by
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
  exact ⟨fun γ hγ ↦ hdom_hit G hG hG' γ hγ (hhits γ hγ),
    fun γ hγ ↦ hunsplit_hit G hG hG' γ hγ (hhits γ hγ),
    hBorel, hQ, htree_hit G hG hG'⟩

/-- Extract `WideEndpointWitnesses` and `2 Q S` directly from a `WideStepHooks`
instance parameterized over the five `WideCalendar` realization hits (keeping
the endpoint shell completely independent of the `step_borel` implementation). -/
theorem realised_qset_noTree_of_stage_hits
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      Σ' (H : WideStepHooks s c P_tag T cal),
        (let st := H.build_omega2_state.2.1
         ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
          let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
          let DS := (st.stage.iters 0).directSystem h0
          let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
          ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
            (∀ γ (hγ : γ ∈ s.base.κ),
              (∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir
                  (requestsWide s.middle.carrier),
                ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a) →
              ∃ g ∈ omegaFunsIn W,
                ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
                  (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g) ∧
            (∀ γ (hγ : γ ∈ s.base.κ),
              (∀ a ∈ wideCatalog s.middle.carrier s.base.reservoir
                  (requestsWide s.middle.carrier),
                ∃ j ∈ s.base.κ, γ ⊆ j ∧ apply cal j = a) →
              ∃ Y ∈ W, IsInfiniteSubOmega Y ∧
                ∀ B ∈ (s.middle.extend (DS.stage γ hγ)
                  (DS.stage_generic γ hγ hG')).carrier,
                  ¬ (IsInfiniteSubOmega (Y ∩ B) ∧ IsInfiniteSubOmega (Y \ B))) ∧
            (∃ (S_cfg X_cfg A_cfg : ZFSet.{u})
                (D : CaptureFormula.Data s.middle.carrier S_cfg X_cfg A_cfg),
              ∀ y ∈ omegaFunsIn W,
                ∃ b ∈ omegaFunsIn W, Capture.Captures D.e y (ran D.R) b) ∧
            (∃ P : CreatureQSet.Params s.middle.carrier,
              ∀ Y ∈ W, Y ⊆ aleph1In s.middle.carrier →
                ∃ U, Coding.Codes P Y U ∧
                  ∃ L ∈ W, IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A) ∧
            (∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
              ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
                V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X))) :
    (UniverseProfile.withQSet false true true false true false false true).Realised.{u} :=
  realised_capture_qset_noTree_of_hooks fun s c P_tag T cal hcal ↦
    let ⟨H, h⟩ := hooks_of s c P_tag T cal hcal
    ⟨H, wideEndpointWitnesses_of_stage_hits H.build_omega2_state.2.1 hcal
      (fun G hG hG' γ hγ hh ↦ (h G hG hG').1 γ hγ hh)
      (fun G hG hG' γ hγ hh ↦ (h G hG hG').2.1 γ hγ hh)
      (fun G hG hG' ↦ (h G hG hG').2.2.1)
      (fun G hG hG' ↦ (h G hG hG').2.2.2.1)
      (fun G hG hG' ↦ (h G hG hG').2.2.2.2)⟩

/-- Concrete `SmallEndpointWitnesses` extraction for `6 Q S`, replacing
`hunsplit` with a sign-balanced splitting family `𝒮` of size `≤ ℵ₁`. -/
theorem smallEndpointWitnesses_of_stage_hits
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
    (hsplit_fam : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
      let h0 : (∅ : ZFSet.{u}) ∈ s.base.κ := s.zero_mem_kappa
      let DS := (st.stage.iters 0).directSystem h0
      let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
      ∀ (_hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      ∃ 𝒮 ∈ W, (∀ A ∈ 𝒮, IsInfiniteSubOmega A) ∧
        HasInjectionIn W 𝒮 (aleph1In W) ∧
        ∀ A ∈ TransitiveModel.powersetIn W ZFSet.omega.{u},
          IsInfiniteSubOmega A →
            ∃ Z : ℕ → Bool, SignBalanced Z ∧ zfSetOfBool.{u} Z ∈ 𝒮)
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
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X) :
    SmallEndpointWitnesses st cal := by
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
  exact ⟨fun γ hγ ↦ hdom_hit G hG hG' γ hγ (hhits γ hγ),
    hsplit_fam G hG hG', hBorel, hQ, htree_hit G hG hG'⟩

/-- Convenience: `TreeKilledStrong` implies `TreeKilled` (taking `U := W`
in the vacuous Case 2 branch). -/
theorem treeKilled_of_case2_strong {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] {X : ZFSet.{u}}
    (hVW : V ⊆ W) (h : TreeKilledStrong V W X) : TreeKilled V W X :=
  h.imp id fun h2 ↦ ⟨W, inferInstance, hVW, fun _ x ↦ x, rfl,
    fun S L hS hnum ↦ (h2 S L hS hnum).elim⟩

end TopologyByExample.Forcing.CaptureWideModels
