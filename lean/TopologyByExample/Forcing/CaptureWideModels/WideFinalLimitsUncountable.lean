/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideFinalLimitsGoodModel
public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitUncountableExt
public import TopologyByExample.Forcing.CaptureWideModels.WideRecursion

/-!
# Concrete uncountable-cofinality limit builder (`WideFinalLimitsUncountable`)

Discharges `hshared` (with `V₀ = ∅` unconditionally via
`hshared_empty_uncountable`), `hpow_P0` (via `WideThetaChoice.pow_P0_H`),
`hemb_appN` (via `hemb_appN_of_emb_mem`), and `hmp_prev` (via
`ord_mem_M₀_of_mem_middleSubmodel` + `modelParams_of_restrict_stage`) into
`IndExtState.limit_uncountable_cof_full`:

1. `limit_uncountable_cof_of_stage`: builds `IndExtState s c P_tag δ T.θ`
   from a coherent `RemapStageData s c P_tag δ` and stage states `stj` with
   ZERO `V₀` / `hshared` / `hemb_appN` / `hpow_P0` / `hjM₀` hypotheses.
2. `limit_uncountable_cof_result`: packages `limit_uncountable_cof_of_stage`
   into `LimitStepResult prev`.
3. `limit_uncountable_cof_concrete`: matches the exact `limit_uncountable_cof`
   field shape of `WidePackConcrete.mkConcreteWideStepPack`, parameterized
   only by the minimal data not carried by `CoherentChain prev` (`S`, `params`,
   `hEmbN`, and the prefix `gm.middleSubmodel` memberships).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Stage-level uncountable-cofinality limit builder -/

/-- Complete uncountable-cofinality limit step on `IndExtState`, discharging
`hpow_P0`, `hemb_appN`, `hmp_prev` (including `j ∈ gm.M₀` automatically via
`ord_mem_M₀_of_mem_middleSubmodel`), and `hshared` (with `V₀ = ∅`
unconditionally via `hshared_empty_uncountable`) into
`IndExtState.limit_uncountable_cof_full`. -/
@[nolint defsWithUnderscore]
def limit_uncountable_cof_of_stage (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hparams : params ∈ s.middle.carrier)
    (hδ_sub : δ ⊆ s.base.κ) (hδ_ord : δ.IsOrdinal)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (stj : ∀ j, ∀ _hj : j ∈ δ, IndExtState s c P_tag j T.θ)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (stj j hj).stage.kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((stj j hj).stage.books m) j)
    (hEmbN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hprev_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
        (stj j hj).stage.kinds ∈ gm.middleSubmodel ∧
        (∀ n, (stj j hj).stage.books n ∈ gm.middleSubmodel) ∧
        (stj j hj).params ∈ gm.middleSubmodel ∧
        (∀ a b, ((stj j hj).stage.emb a b).fn ∈ gm.middleSubmodel)) :
    IndExtState s c P_tag δ T.θ :=
  let hmp_full : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
        ModelParams (stj j hj).stage (stj j hj).params gm ∧
        (∀ a b, ((stj j hj).stage.emb a b).fn ∈ gm.middleSubmodel) :=
    fun gm mp j hj hjN ↦
      have hjM₀ : j ∈ gm.M₀ :=
        ord_mem_M₀_of_mem_middleSubmodel T gm (hδ_ord.mem hj)
          (fun _ h ↦ hδ_sub (hδ_ord.isTransitive j hj h)) hjN
      let ⟨hkj, hbj, hpj, hEj⟩ := hprev_N gm mp j hj hjN
      ⟨modelParams_of_restrict_stage mp hj hjM₀ hjN (stj j hj).stage (hres j hj) hkj hbj hpj,
        hEj⟩
  IndExtState.limit_uncountable_cof_full S params hparams stj hkinds hres hcof h0_mem_δ
    (T.pow_P0_H S) hEmbN
    (fun gm mp n _ hp hpN ↦ hemb_appN_of_emb_mem mp (hEmbN gm mp 0 n) hp hpN)
    (fun gm mp j hj hjN ↦
      let ⟨mp_j, hEmb_j⟩ := hmp_full gm mp j hj hjN
      ⟨mp_j, hEmb_j 0, fun n _ hp hpN ↦ hemb_appN_of_emb_mem mp_j (hEmb_j 0 n) hp hpN⟩)
    (hshared_empty_uncountable T S params stj hres hmp_full)

/-! ### 2. `LimitStepResult` wrapper matching `mkConcreteWideStepPack` -/

/-- Package `limit_uncountable_cof_of_stage` into `LimitStepResult prev`. -/
@[nolint defsWithUnderscore]
def limit_uncountable_cof_result (T : WideThetaChoice s c)
    {δ : ZFSet.{u}} (hδ_sub : δ ⊆ s.base.κ) (hδ_ord : δ.IsOrdinal)
    (hzero : (∅ : ZFSet.{u}) ∈ δ)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hparams : params ∈ s.middle.carrier)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (prev j hj).stage.kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((prev j hj).stage.books m) j)
    (hEmbN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hprev_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
        (prev j hj).stage.kinds ∈ gm.middleSubmodel ∧
        (∀ n, (prev j hj).stage.books n ∈ gm.middleSubmodel) ∧
        (prev j hj).params ∈ gm.middleSubmodel ∧
        (∀ a b, ((prev j hj).stage.emb a b).fn ∈ gm.middleSubmodel)) :
    LimitStepResult prev where
  state := limit_uncountable_cof_of_stage T S params hparams hδ_sub hδ_ord hzero hcof
    prev hkinds hres hEmbN hprev_N
  hres_books := fun j hj n ↦ hres j hj n
  hres_kinds := fun j hj ↦ hkinds j hj

/-- Concrete uncountable-cofinality limit builder matching the exact
`limit_uncountable_cof` field shape of `WidePackConcrete.mkConcreteWideStepPack`,
parameterized only by the minimal limit-tower assembly missing from
`CoherentChain prev` (`S`, `params`, `hEmbN`, and `hprev_N`). -/
@[nolint defsWithUnderscore]
def limit_uncountable_cof_concrete (T : WideThetaChoice s c)
    (hassemble : ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
      (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
      (_hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
        ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
      (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
      CoherentChain prev →
      Σ' (S : RemapStageData s c P_tag δ) (params : ZFSet.{u}),
        params ∈ s.middle.carrier ∧
        (∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (prev j hj).stage.kinds j) ∧
        (∀ j, ∀ hj : j ∈ δ, ∀ m,
          restrict (S.books m) j = restrict ((prev j hj).stage.books m) j) ∧
        (∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
          ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        (∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
          ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
            (prev j hj).stage.kinds ∈ gm.middleSubmodel ∧
            (∀ n, (prev j hj).stage.books n ∈ gm.middleSubmodel) ∧
            (prev j hj).params ∈ gm.middleSubmodel ∧
            (∀ a b, ((prev j hj).stage.emb a b).fn ∈ gm.middleSubmodel))) :
    ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
      (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
      (_hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
        ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
      (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
      CoherentChain prev → LimitStepResult prev :=
  fun δ hδ_sub hδ_ord hzero hlim hcof prev hcoh ↦
    let ⟨S, params, hparams, hkinds, hres, hEmbN, hprev_N⟩ :=
      hassemble δ hδ_sub hδ_ord hzero hlim hcof prev hcoh
    limit_uncountable_cof_result T hδ_sub hδ_ord hzero hcof prev S params hparams
      hkinds hres hEmbN hprev_N

end TopologyByExample.Forcing.CaptureWideModels
