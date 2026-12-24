/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairLimitTower
public import TopologyByExample.Forcing.CaptureWideModels.Endpoints
public import TopologyByExample.Forcing.CaptureWideModels.ConstructionLift
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.CreatureTower.Covering

/-!
# `WideRuns` interface and `2 Q S` assembly from `WideRuns`

Mirroring `CaptureSchedule/{Run,Realised}.lean` for `wide := true`:

1. `WideIterationResult` and `WideRuns`: packages the wide `ω₂`-length
   `PairIter` construction over a cofinal `WideCalendar` on `requestsWide`
   (matching `CaptureSchedule.Source.Runs`, extended with the two-case
   Souslin-tree destruction guarantee `TreeKilledStrong`).
2. `WideSource.realised_qset_noTree_of_runs`: assembles all 13 properties of
   `2 Q S` (`(withQSet false true true false true false false true).Realised.{u}`)
   directly via `WideSource.graphs`, `PairIter.directSystem_generic_eq`,
   `Endpoints.not_bounding_omega2`, `not_splitting_omega2`, `no_tree_wide_strong`,
   and `wide_covering` once `WideRuns` is supplied.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureStart CaptureVertices CaptureFrame CaptureFormula
open CreatureQSet CaptureIteration CaptureIteration.Plan CaptureTheta

/-- The wide `ω₂`-length `PairIter` construction output over a `WideSource`,
mirroring `CaptureSchedule.Source.Runs` together with the two-case tree
destruction guarantee (`TreeKilledStrong`) and `PairIter.directSystem` ccc. -/
structure WideIterationResult (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (b : ZFSet.{u}) : Type (u + 1) where
  /-- Final `ω₂`-length book over `extraZeroLift s c 0`. -/
  book : ZFSet.{u}
  /-- Valid `PairIter` over `extraZeroLift s c 0` at `δ = s.base.κ`. -/
  iter : PairIter s.base (extraZeroLift s c 0) book s.base.κ
  /-- Nonempty length (`∅ ∈ s.base.κ`). -/
  zero_mem : (∅ : ZFSet.{u}) ∈ s.base.κ
  /-- Every proper prefix stage of `iter` satisfies `HasCCC s.middle.carrier`. -/
  stage_ccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (iter.stage i hi).poset
  /-- Every `iter.poset`-generic satisfies the cardinal-characteristic witnesses
  for `2 Q S` (supplied by `wide_serve_graph`, `WideStepFan`, `WideStepTree`,
  `PairLimitTower`, and `wide_covering`). -/
  witnesses : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric iter.poset G),
    let DS := iter.directSystem zero_mem
    let W := (s.middle.extend iter.poset hG).carrier
    ∀ (hG' : IsGeneric DS.poset (PairIter.toDS iter zero_mem G)),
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
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier W ∧
      (∀ X ∈ W, X ⊆ CaptureBranch.slots (aleph1In W) →
        ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
          V ⊆ W ∧ aleph1In W = aleph1In V ∧ X ∈ V ∧ TreeKilledStrong V W X)

/-- Wide analogue of `CaptureSchedule.Source.GraphRuns` for `2 Q S`. -/
def WideRuns : Prop :=
  ∀ (s : WideSource.{u}) (S : ZFSet.{u}), Base s.middle.carrier s.X S →
    ∀ (_D : s.Parameters S) (_P : Params s.middle.carrier) (b : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) b →
      ∀ c : Construction s.ground.carrier, c.X = s.X →
        Nonempty (WideIterationResult s c b)

/-- End-to-end assembly of `2 Q S` from `WideSource.exists_ground_construction`
and `WideRuns`, bridging `PairIter.directSystem_generic_eq` into
`Endpoints.realised_qset_noTree_of_directSystem`. -/
theorem WideSource.realised_qset_noTree_of_runs (h : WideRuns.{u}) :
    (UniverseProfile.withQSet false true true false true false false true).Realised.{u} := by
  obtain ⟨s, c, hc, hsmall⟩ := WideSource.exists_ground_construction.{u}
  obtain ⟨b, K⟩ := wide_requests_calendar s.prepared.ch hsmall
    s.base.reservoir_mem s.reservoir_size
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨P⟩ := exists_params s.prepared.ch
  obtain ⟨R⟩ := h s S hb D P b K c hc
  let DS := R.iter.directSystem R.zero_mem
  have hccc : ∀ i (hi : i ∈ s.base.κ), HasCCC s.middle.carrier (DS.stage i hi) :=
    R.stage_ccc
  obtain ⟨G, hG, -⟩ := exists_generic s.middle R.iter.poset R.iter.poset.one_mem_P
  obtain ⟨hG', hExt, -⟩ := R.iter.directSystem_generic_eq s.length R.zero_mem hG
  have ⟨hdom, hunsplit, hBorel, hQ, hloc, hnoTree⟩ := R.witnesses G hG hG'
  have hcast_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → (∀ (Q : ∀ W : Set ZFSet.{u}, [TransitiveModel W] → Prop), Q W₁ → Q W₂) := by
    intro _ _ _ _ he Q hq; subst he; exact hq
  have haleph1 : aleph1In (s.middle.extend R.iter.poset hG).carrier =
      aleph1In s.middle.carrier :=
    hcast_eq hExt (fun W _ ↦ aleph1In W = aleph1In s.middle.carrier)
      (DS.aleph1_of_omega2 s.length hccc hG')
  have hcov : MeagreCoveringEqAleph1In (s.middle.extend R.iter.poset hG).carrier :=
    wide_covering s (subset_genericExtension _ hG.one_mem) haleph1 hloc
  have hT := no_tree_wide_strong hnoTree
  have hb_num : ¬ BoundingNumberEqAleph1In (s.middle.extend R.iter.poset hG).carrier :=
    hcast_eq hExt (fun W _ ↦ ¬ BoundingNumberEqAleph1In W)
      (not_bounding_omega2 DS s.length hccc hG' fun γ hγ ↦ by
        obtain ⟨g, hg, hd⟩ := hdom γ hγ
        exact ⟨g, hcast_eq hExt.symm (fun W _ ↦ g ∈ omegaFunsIn W) hg, hd⟩)
  have hs_num : ¬ SplittingNumberEqAleph1In (s.middle.extend R.iter.poset hG).carrier :=
    hcast_eq hExt (fun W _ ↦ ¬ SplittingNumberEqAleph1In W)
      (not_splitting_omega2 DS s.length hccc hG' fun γ hγ ↦ by
        obtain ⟨Y, hY, hinf, hu⟩ := hunsplit γ hγ
        exact ⟨Y, hExt.symm ▸ hY, hinf, hu⟩)
  have hc := mt chIn_implies_boundingNumberEqAleph1In hb_num
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb_num
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb_num
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hpow := hQ.powerAleph1EqContinuumIn
  have ht := CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov
  refine UniverseProfile.realised_withQSet (s.middle.extend R.iter.poset hG) ?_
    (by simp [hT]) hQ ht
  constructor <;> simp [UniverseProfile.withQSet, UniverseProfile.withTree,
    hb_num, hc, hd, hn, hP, hs_num, hBorel, hcov, hpow]

end TopologyByExample.Forcing.CaptureWideModels
