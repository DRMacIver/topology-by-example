/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.SmallModelShell
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.CreatureTower.Covering

/-!
# Signed-transfer preparation and `SmallDiamondBase` history bridge for `6 Q S`

Connects ground-level `Origin.Rows` preparation, Case 2 `SignedBorelStage`
witnesses, and sign-balanced splitting-family extraction to the `ω₂`-length
`IndExtState` recursion over `WideStepHooks`:

1. `ground_origin_rows` and `prepare_smallDiamond_signed`: prepare a
   `WideSource`, `Construction`, cofinal `WideCalendar`, `TagPartition`,
   `WideThetaChoice`, and ground `Origin.Rows` (with `Check.Graded` at every
   `δ ∈ aleph1In M.carrier`) from any `SmallDiamondBase` ground
   (`CHIn ∧ DiamondIn ∧ 2^ℵ₁ ≤ ℵ₂`).
2. `signedWideHooksOfWideStepHooks`: assemble `SignedWideHooks` from
   `WideStepHooks` and `SmallEndpointWitnesses`, discharging `origin_rows`
   automatically via `ground_origin_rows`.
3. `SignedBorelStepWitness`: pair a Case 2 `SignedBorelStage` certificate with
   its corresponding `BorelStepResult`.
4. `SignBalancedChainData` and `SmallChainEndpointData`: extract
   `SmallEndpointWitnesses` (including the sign-balanced splitting family `𝒮`)
   from a well-founded chain of cuts using `signBalanced_of_wf_chain`.
5. `smallDiamond_history_of_small_omega2_state`,
   `smallDiamond_history_capture_small_qset_noTree_of_signed_hooks`,
   `smallDiamond_history_capture_small_qset_noTree_of_hooks`, and
   `realised_capture_small_qset_noTree_of_hooks`: exact 2-step `CTM.History`
   and `Realised` entrypoints for `6 Q S`, matching `WideModelShell` without
   importing `Wip/`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel PartitionForcing Capture.Trace
open CaptureVertices CaptureTraces CaptureStart CapturePatterns CaptureFrame
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta
open CaptureWideModels CaptureSmall CaptureSmall.Rule CaptureSmall.Program CaptureSmall.Levels

/-! ### 1. Ground `Origin.Rows` preparation over `WideSource` and `SmallDiamondBase` -/

/-- Ground-level `Origin.Rows` preparation directly from a `WideSource`'s
`CHIn` hypothesis, yielding `Check.Graded` at every countable ordinal row. -/
theorem ground_origin_rows (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {S : ZFSet.{u}} (hB : Base s.ground.carrier c.X S)
    (f : Frame s.ground.carrier S c.X (tests s.ground.carrier c.X S)) :
    ∃ r Z, Origin.Rows s.ground.carrier S (tests s.ground.carrier c.X S) r Z ∧
      ∀ δ ∈ aleph1In s.ground.carrier,
        Check.Graded S (tests s.ground.carrier c.X S)
          (early (tests s.ground.carrier c.X S) r δ) S (apply Z δ) :=
  prepare_origin_rows hB f s.setup.ch

/-- Complete ground preparation package for `6 Q S` starting from a
`SmallDiamondBase` model (`CHIn ∧ DiamondIn ∧ 2^ℵ₁ ≤ ℵ₂`). -/
structure SmallDiamondPrepared (M : CTM.{u}) : Type (u + 1) where
  /-- Prepared `WideSource` obtained by forcing with `prep aleph2In_mem true`. -/
  source : WideSource.{u}
  /-- The underlying ground model is `M`. -/
  ground_eq : source.ground = M
  /-- Ground vertex construction obtained from `DiamondIn M.carrier`. -/
  construction : Construction source.ground.carrier
  /-- Cofinal calendar over `requestsWide source.middle.carrier`. -/
  calendar : ZFSet.{u}
  /-- Cofinality certificate for `calendar`. -/
  isCalendar : WideCalendar source.middle.carrier source.base.reservoir
    (requestsWide source.middle.carrier) calendar
  /-- Tag partition over `source.middle`. -/
  tagPartition : TagPartition source.middle
  /-- Fixed cardinal parameter `θ` over `source` and `construction`. -/
  theta : WideThetaChoice source construction
  /-- Ground-level `Origin.Rows` preparation certificate with graded rows. -/
  origin_rows : ∀ {S : ZFSet.{u}}, Base source.ground.carrier construction.X S →
    Frame source.ground.carrier S construction.X
      (tests source.ground.carrier construction.X S) →
    ∃ r Z, Origin.Rows source.ground.carrier S
        (tests source.ground.carrier construction.X S) r Z ∧
      ∀ δ ∈ aleph1In source.ground.carrier,
        Check.Graded S (tests source.ground.carrier construction.X S)
          (early (tests source.ground.carrier construction.X S) r δ) S (apply Z δ)

/-- Prepare all `6 Q S` ground ingredients (wide preparation, cofinal calendar,
tag partition, `θ`, and graded `Origin.Rows`) from any `SmallDiamondBase` ground. -/
theorem prepare_smallDiamond_signed {M : CTM.{u}}
    (hCH : CHIn M.carrier) (hD : DiamondIn M.carrier)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    Nonempty (SmallDiamondPrepared M) := by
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
  exact ⟨⟨s, rfl, c, cal, hcal, P_tag, T, fun hB f ↦ ground_origin_rows s c hB f⟩⟩

/-- Assemble `SignedWideHooks` from `WideStepHooks` and `SmallEndpointWitnesses`,
discharging `origin_rows` automatically from `s.setup.ch` via `ground_origin_rows`. -/
def signedWideHooksOfWideStepHooks
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {T : WideThetaChoice s c} {cal : ZFSet.{u}}
    (H : WideStepHooks s c P_tag T cal)
    (hw : SmallEndpointWitnesses H.build_omega2_state.2.1 cal) :
    SignedWideHooks s c P_tag T cal where
  wideHooks := H
  origin_rows hB f := let ⟨r, Z, hr, _⟩ := ground_origin_rows s c hB f; ⟨r, Z, hr⟩
  endpoint := hw

/-! ### 2. Signed Case 2 (`C_l ↾ B`) successor witness bundle -/

/-- A Case 2 `C_l ↾ B` successor step output paired with its certified
`SignedBorelStage` guide and `AtRow` club commitments. -/
structure SignedBorelStepWitness
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ)
    (V : Set ZFSet.{u}) [TransitiveModel V]
    (N : Device.{u}) (S X k l B R D₀ z₀ B_t Ω π w q J : ZFSet.{u}) : Type (u + 1) where
  /-- The underlying Case 2 `BorelStepResult` extending `st` to `insert δ δ`. -/
  result : BorelStepResult st
  /-- The certified `SignedBorelStage` driving this Case 2 step. -/
  stage : SignedBorelStage V N S X k l B R D₀ z₀ B_t Ω π w q J

namespace SignedBorelStepWitness

/-- Extract the eventual club-indexed `AtRow` commitments from a signed Case 2 step. -/
theorem atRow_eventually
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    {st : IndExtState s c P_tag δ θ}
    {V : Set ZFSet.{u}} [TransitiveModel V]
    {N : Device.{u}} {S X k l B R D₀ z₀ B_t Ω π w q J : ZFSet.{u}}
    (W : SignedBorelStepWitness st V N S X k l B R D₀ z₀ B_t Ω π w q J) :
    ∀ᶠ η in CaptureSmall.clubs V,
      AtRow N S B_t (indices S B_t Ω) W.stage.level.r W.stage.level.s w q J
        (restrict W.stage.guide Ω) W.stage.level.E W.stage.level.Q W.stage.level.c η :=
  W.stage.atRow_eventually

end SignedBorelStepWitness

/-! ### 3. `SmallEndpointWitnesses` extraction from a sign-balanced chain -/

/-- Well-founded chain witness certifying a sign-balanced splitting family `𝒮`
of size at most `ℵ₁` inside an ambient transitive model `W`. -/
structure SignBalancedChainData (W : Set ZFSet.{u}) [TransitiveModel W] : Type (u + 1) where
  /-- Index type of cuts along the chain. -/
  Idx : Type u
  /-- Strict order on cuts. -/
  lt : Idx → Idx → Prop
  /-- Well-foundedness of the cut order. -/
  wf : WellFounded lt
  /-- Boolean sign indicator assigned at each cut. -/
  signs : Idx → ℕ → Bool
  /-- Well-founded inductive step propagating `SignBalanced` up the chain. -/
  step : ∀ i, (∀ j, lt j i → SignBalanced (signs j)) → SignBalanced (signs i)
  /-- Splitting family realized inside `W`. -/
  family : ZFSet.{u}
  /-- `family` belongs to `W`. -/
  family_mem : family ∈ W
  /-- Every member of `family` is an infinite subset of `ω`. -/
  family_inf : ∀ A ∈ family, IsInfiniteSubOmega A
  /-- `family` has cardinality at most `ℵ₁` in `W`. -/
  family_inj : HasInjectionIn W family (aleph1In W)
  /-- Every infinite subset of `ω` in `W` is covered by some cut's indicator in `family`. -/
  cover : ∀ A ∈ TransitiveModel.powersetIn W ZFSet.omega.{u}, IsInfiniteSubOmega A →
    ∃ i : Idx, zfSetOfBool.{u} (signs i) ∈ family

namespace SignBalancedChainData

/-- Propagate `SignBalanced` to every cut in the chain via `signBalanced_of_wf_chain`. -/
theorem signBalanced_at {W : Set ZFSet.{u}} [TransitiveModel W]
    (D : SignBalancedChainData W) (i : D.Idx) : SignBalanced (D.signs i) :=
  signBalanced_of_wf_chain D.lt D.wf D.signs D.step i

/-- Extract the exact existential splitting-family clause required by
`SmallEndpointWitnesses`. -/
theorem toFamily {W : Set ZFSet.{u}} [TransitiveModel W] (D : SignBalancedChainData W) :
    ∃ 𝒮 ∈ W, (∀ A ∈ 𝒮, IsInfiniteSubOmega A) ∧
      HasInjectionIn W 𝒮 (aleph1In W) ∧
      ∀ A ∈ TransitiveModel.powersetIn W ZFSet.omega.{u},
        IsInfiniteSubOmega A →
          ∃ Z : ℕ → Bool, SignBalanced Z ∧ zfSetOfBool.{u} Z ∈ 𝒮 :=
  ⟨D.family, D.family_mem, D.family_inf, D.family_inj, fun A hAM hAinf ↦ by
    obtain ⟨i, hi⟩ := D.cover A hAM hAinf
    exact ⟨D.signs i, D.signBalanced_at i, hi⟩⟩

/-- Deduce `SplittingNumberEqAleph1In W` directly from `SignBalancedChainData`. -/
theorem splittingNumberEqAleph1In {W : Set ZFSet.{u}} [TransitiveModel W]
    (D : SignBalancedChainData W) : SplittingNumberEqAleph1In W :=
  splittingNumberEqAleph1In_of_signBalanced_family D.family_mem D.family_inf D.family_inj
    fun A hAM hAinf ↦ by
      obtain ⟨i, hi⟩ := D.cover A hAM hAinf
      exact ⟨D.signs i, D.signBalanced_at i, hi⟩

end SignBalancedChainData

/-- Stage-level endpoint data for a completed `ω₂`-length `IndExtState`,
supplying the sign-balanced splitting family via `SignBalancedChainData`. -/
structure SmallChainEndpointData {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ) (cal : ZFSet.{u}) : Type (u + 1) where
  /-- Every `ω₂`-stage generic yields dominating reals, a sign-balanced chain
  family, failure of Borel's conjecture, a Q-set, and tree elimination. -/
  data : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (st.stage.iters 0).poset G),
    let h0 := s.zero_mem_kappa
    let DS := (st.stage.iters 0).directSystem h0
    let W := (s.middle.extend (st.stage.iters 0).poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset ((st.stage.iters 0).toDS h0 G)),
      (∀ γ (hγ : γ ∈ s.base.κ),
        ∃ g ∈ omegaFunsIn W,
          ∀ x ∈ omegaFunsIn (s.middle.extend (DS.stage γ hγ)
            (DS.stage_generic γ hγ hG')).carrier, EventuallyLe x g) ×'
      SignBalancedChainData W ×'
      (¬ BorelIn W) ×'
      ExistsQSetIn W ×'
      (∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
        ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilled V W X)

/-- Convert `SmallChainEndpointData` into `SmallEndpointWitnesses` by applying
`signBalanced_of_wf_chain` at every generic extension. -/
theorem SmallChainEndpointData.toSmallEndpointWitnesses
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    {st : IndExtState s c P_tag s.base.κ θ}
    (E : SmallChainEndpointData st cal) : SmallEndpointWitnesses st cal :=
  ⟨fun G hG hG' ↦ by
    obtain ⟨hdom, hchain, hBorel, hQ, hnoTree⟩ := E.data G hG hG'
    exact ⟨hdom, hchain.toFamily, hBorel, hQ, hnoTree⟩⟩

/-! ### 4. Two-step `CTM.History` and `Realised` entrypoints for `6 Q S` -/

/-- Helper: build the 2-step `CTM.History` (`s.ground → s.middle → W`) for
`6 Q S` from a completed `ω₂`-length `IndExtState` and `SmallEndpointWitnesses`
over any `WideSource` with `CHIn s.ground.carrier`. -/
theorem smallDiamond_history_of_small_omega2_state
    {s : WideSource.{u}} (hCH : CHIn s.ground.carrier)
    {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ cal : ZFSet.{u}}
    (st : IndExtState s c P_tag s.base.κ θ)
    (hw : SmallEndpointWitnesses st cal) :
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
  have ⟨hdom, ⟨𝒮, h𝒮m, h𝒮i, h𝒮inj, hcovS⟩, hBorel, hQ, hnoTree⟩ :=
    hw.witnesses G hG hG'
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
  have hs_num : SplittingNumberEqAleph1In W.carrier :=
    splittingNumberEqAleph1In_of_signBalanced_family h𝒮m h𝒮i h𝒮inj hcovS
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

/-- `SmallDiamondBase` history theorem for `6 Q S`, parameterized over
`SignedWideHooks`. Produces the exact 2-step `CTM.History`
(`M₀ → M₀[G_prep] → M₀[G_prep][G_ω₂]`) with strict growth
(`CHIn M₀`, `¬ CHIn W`). -/
theorem smallDiamond_history_capture_small_qset_noTree_of_signed_hooks
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      SignedWideHooks s c P_tag T cal)
    {M : CTM.{u}}
    (hCH : CHIn M.carrier) (hD : DiamondIn M.carrier)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ∃ (W : CTM.{u}), M.carrier ⊂ W.carrier ∧
      (UniverseProfile.withQSet true true true false true false false true).Holds W.carrier ∧
      Nonempty (CTM.History M W) := by
  obtain ⟨prep⟩ := prepare_smallDiamond_signed hCH hD hpow
  let H := hooks_of prep.source prep.construction prep.tagPartition prep.theta
    prep.calendar prep.isCalendar
  have hres := smallDiamond_history_of_small_omega2_state (s := prep.source)
    (by rw [prep.ground_eq]; exact hCH) (c := prep.construction)
    H.wideHooks.build_omega2_state.2.1 H.endpoint
  exact (show ∀ K : CTM.{u}, prep.source.ground = K →
      (∃ (W : CTM.{u}), prep.source.ground.carrier ⊂ W.carrier ∧
        (UniverseProfile.withQSet true true true false true false false true).Holds W.carrier ∧
        Nonempty (CTM.History prep.source.ground W)) →
      ∃ (W : CTM.{u}), K.carrier ⊂ W.carrier ∧
        (UniverseProfile.withQSet true true true false true false false true).Holds W.carrier ∧
        Nonempty (CTM.History K W) from fun _ hK h ↦ by subst hK; exact h) M prep.ground_eq hres

/-- `SmallDiamondBase` history theorem for `6 Q S`, parameterized over
`WideStepHooks` and `SmallEndpointWitnesses`. Matches
`WideModelShell.smallDiamond_history_capture_qset_noTree_of_hooks` signature-for-signature
and discharges ground `Origin.Rows` automatically via `ground_origin_rows`. -/
theorem smallDiamond_history_capture_small_qset_noTree_of_hooks
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      Σ' (H : WideStepHooks s c P_tag T cal),
        SmallEndpointWitnesses H.build_omega2_state.2.1 cal)
    {M : CTM.{u}}
    (hCH : CHIn M.carrier) (hD : DiamondIn M.carrier)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ∃ (W : CTM.{u}), M.carrier ⊂ W.carrier ∧
      (UniverseProfile.withQSet true true true false true false false true).Holds W.carrier ∧
      Nonempty (CTM.History M W) :=
  smallDiamond_history_capture_small_qset_noTree_of_signed_hooks
    (fun s c P_tag T cal hcal ↦
      let hpack := hooks_of s c P_tag T cal hcal
      signedWideHooksOfWideStepHooks hpack.1 hpack.2)
    hCH hD hpow

/-- Realisability entrypoint for `6 Q S` parameterized over `WideStepHooks`
and `SmallEndpointWitnesses`, matching
`WideModelShell.realised_capture_qset_noTree_of_hooks` signature-for-signature. -/
theorem realised_capture_small_qset_noTree_of_hooks
    (hooks_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      Σ' (H : WideStepHooks s c P_tag T cal),
        SmallEndpointWitnesses H.build_omega2_state.2.1 cal) :
    (UniverseProfile.withQSet true true true false true false false true).Realised.{u} :=
  realised_small_qset_noTree_of_hooks fun s c P_tag T cal hcal ↦
    let hpack := hooks_of s c P_tag T cal hcal
    signedWideHooksOfWideStepHooks hpack.1 hpack.2

end TopologyByExample.Forcing.CaptureSmallTransfer
