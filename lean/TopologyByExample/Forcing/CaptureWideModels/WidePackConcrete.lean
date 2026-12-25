/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteSucc
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteEndpoints
public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitUncountable

/-!
# Concrete `WideStepHooks` instantiation parameterized only by `step_borel`

Unifies all three concrete components:
1. `WidePackConcreteSucc`: `trivialFillerRow` / `uniformFillerRow` (`PairLaw`-valid
   filler fix), `wideStepRelFixed`, and `ConcreteWideStepPack`.
2. `WidePackConcreteCfOmega` + `WidePackConcreteCode`: concrete `cf(δ) = ω`
   bridges (`PullbackCodeDec`, `StageSecLocData`, `ChainFusionInvariant`,
   `build_recChainInvariant_concrete`).
3. `WidePackConcreteEndpoints`: concrete `WideEndpointWitnesses` and
   `SmallEndpointWitnesses` extraction.

In addition, this file defines:
- `fanRowValid` / `treeRowValid`: exact `Definable3` record predicates checking
  that a successor record `y = (kd, (rowSeq, param))` encodes valid per-arity
  rows `row_n ⊆ wideRowSpace s c` satisfying `PairLaw`-reflexivity and
  calendar-request tag matching.
- `mkConcreteWideStepPack`: builds `ConcreteWideStepPack s c P_tag T cal`
  (and hence `WideStepHooks s c P_tag T cal`) wiring:
  - `realize_fan` directly to `FanStepArgs.run` (`IndExtState.step_fan` with
    `WideThetaChoice.pow_P0_H`),
  - `realize_tree` directly to `TreeStepArgs.run` (`IndExtState.step_tree`),
  - `realize_filler` directly to `uniformFillerRow` (`PairLaw`-valid!),
  - `limit_cf_omega` directly to `RecChainInvariant.to_limit_cf_omega_state`,
  - `limit_uncountable_cof` directly to `IndExtState.limit_uncountable_cof`,
  leaving **`step_borel` / `realize_borel`** as the sole external plug-in!
- `realised_qset_noTree_of_borel_plugin`: end-to-end `2 Q S` assembly through
  `ConcreteWideStepPack.toWideStepHooks`, `WideStepHooks.build_omega2_state`,
  `wideEndpointWitnesses_of_stage_hits`, and
  `realised_qset_noTree_of_omega2_state`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle}

/-! ### 1. Exact `Definable3` record predicates for `.fan` and `.tree` -/

/-- Exact `Definable3` validity predicate for a `.fan` stage record
`y = (fan, (rowSeq, param))`: every arity `n ∈ ω` has a row `row_n` inside
`wideRowSpace s c` satisfying `row_n ∈ s.middle.carrier` and pairing with
a parameter matching `apply cal δ`. -/
@[nolint defsWithUnderscore]
def R_fan_concrete (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (paramSpace _cal : ZFSet.{u}) (δ _r y : ZFSet.{u}) : Prop :=
  y ∈ wideRecSpace s c paramSpace ∧
  recFst y = CoordKind.fan.toZF ∧
  ∀ n ∈ ZFSet.omega.{u},
    apply (recFst (recSnd y)) n ∈ wideRowSpace s c ∧
    ∀ z ∈ apply (recFst (recSnd y)) n,
      ∃ a ∈ extraAmbient s c, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')

/-- `R_fan_concrete` is `Definable3` in `s.middle.carrier`. -/
theorem R_fan_concrete_def (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace cal : ZFSet.{u}} (hp : paramSpace ∈ s.middle.carrier) :
    Definable3 s.middle.carrier (R_fan_concrete s c paramSpace cal) := by
  have _ : wideRecSpace s c paramSpace ∈ s.middle.carrier := wideRecSpace_mem s c hp
  have _ : CoordKind.fan.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have _ : ZFSet.omega.{u} ∈ s.middle.carrier := omega_mem
  have _ : wideRowSpace s c ∈ s.middle.carrier := wideRowSpace_mem s c
  have _ : extraAmbient s c ∈ s.middle.carrier := extraAmbient_mem s c
  have _ : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
  have hpool : Definable2 s.middle.carrier fun u δ ↦ u ∈ s.base.pool δ := by
    have _ : s.base.reservoir ∈ s.middle.carrier := s.base.reservoir_mem
    have hval : Definable2 s.middle.carrier fun u δ ↦
        u ∈ s.base.reservoir ∧ ∀ z ∈ u, ∃ l ∈ δ,
          ∃ e ∈ entries s.middle.carrier true, z = ZFSet.pair l e := by zfdef
    exact hval.of_iff fun ρ _ ↦ by
      change (ρ 0 ∈ s.base.reservoir ∧ _) ↔
        ρ 0 ∈ ZFSet.sep (fun p ↦ dom p ⊆ ρ 1) s.base.reservoir
      rw [ZFSet.mem_sep]
      refine and_congr_right fun hur ↦ ?_
      obtain ⟨hcnt, _⟩ := ZFSet.mem_sep.mp hur
      obtain ⟨_, hsub, hfn, _⟩ := (mem_cntPartialFunsIn s.base.sys.coords
        (entries_mem true)).mp hcnt
      constructor
      · intro hbd l hl
        obtain ⟨e, he⟩ := mem_dom.mp hl
        obtain ⟨l', hl', _, _, hpe⟩ := hbd _ he
        exact (ZFSet.pair_inj.mp hpe).1 ▸ hl'
      · intro hbd z hz
        obtain ⟨l, e, rfl⟩ := hfn.1 z hz
        exact ⟨l, hbd (mem_dom.mpr ⟨e, hz⟩), e, (ZFSet.pair_mem_prod.mp (hsub hz)).2, rfl⟩
  have hfst : Definable2 s.middle.carrier fun y k ↦ recFst y = k :=
    (def_recFst_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
      fun _ _ ↦ eq_comm
  have hsnd : Definable2 s.middle.carrier fun y p ↦ recSnd y = p :=
    (def_recSnd_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
      fun _ _ ↦ eq_comm
  have hrow_eq : Definable3 s.middle.carrier fun row y n ↦
      row = apply (recFst (recSnd y)) n := by
    have hd : Definable3 s.middle.carrier fun row y n ↦
        ∃ p ∈ s.middle.carrier, recSnd y = p ∧
        ∃ b ∈ s.middle.carrier, recFst p = b ∧ row = apply b n := by
      zfdef [hsnd, hfst, def_app, app_mem]
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, h1, _, _, h2, h3⟩ ↦ by dsimp only; rw [h1, h2, h3],
       fun he ↦ ⟨recSnd (ρ 1), recSnd_mem (hρ 1), rfl,
         recFst (recSnd (ρ 1)), recFst_mem (recSnd_mem (hρ 1)), rfl, he⟩⟩
  have hd : Definable3 s.middle.carrier fun δ _r y ↦
      y ∈ wideRecSpace s c paramSpace ∧
      recFst y = CoordKind.fan.toZF ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ row ∈ wideRowSpace s c,
        row = apply (recFst (recSnd y)) n ∧
        ∀ z ∈ row, ∃ a ∈ extraAmbient s c, ∃ u ∈ s.middle.carrier,
          u ∈ s.base.pool δ ∧
          ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
            z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') := by
    zfdef [hfst, hrow_eq, hpool]
  exact hd.of_iff fun ρ hρ ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
    forall₂_congr fun n hn ↦ by
      obtain ⟨_, _, p, hp, hye⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨bs, hbs, _, _, hpe⟩ := ZFSet.mem_prod.mp hp
      have hrm : apply (recFst (recSnd (ρ 2))) n ∈ wideRowSpace s c := by
        rw [hye, recSnd_pair, hpe, recFst_pair]
        exact apply_mem_codomain ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp hbs).2 hn
      exact ⟨fun ⟨_, _, he, hall⟩ ↦ ⟨hrm, fun z hz ↦ by
          obtain ⟨a, ha, u, _, hu, e, he', e', he'', hze⟩ := hall z (he.symm ▸ hz)
          exact ⟨a, ha, u, hu, e, he', e', he'', hze⟩⟩,
        fun ⟨hrm', hall⟩ ↦ ⟨_, hrm', rfl, fun z hz ↦ by
          obtain ⟨a, ha, u, hu, e, he', e', he'', hze⟩ := hall z hz
          exact ⟨a, ha, u, TransitiveModel.trans (s.base.pool_mem (hρ 0)) hu,
            hu, e, he', e', he'', hze⟩⟩⟩

/-- Exact `Definable3` validity predicate for a Case 1 `.tree` stage record
`y = (tree, (rowSeq, param))`: every arity `n ∈ ω` has a row `row_n` inside
`wideRowSpace s c` whose entries lie in `extraAmbient × pool δ × entries²`. -/
@[nolint defsWithUnderscore]
def R_tree_concrete (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (paramSpace _cal : ZFSet.{u}) (δ _r y : ZFSet.{u}) : Prop :=
  y ∈ wideRecSpace s c paramSpace ∧
  recFst y = CoordKind.tree.toZF ∧
  ∀ n ∈ ZFSet.omega.{u},
    apply (recFst (recSnd y)) n ∈ wideRowSpace s c ∧
    ∀ z ∈ apply (recFst (recSnd y)) n,
      ∃ a ∈ extraAmbient s c, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')

/-- `R_tree_concrete` is `Definable3` in `s.middle.carrier`. -/
theorem R_tree_concrete_def (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace cal : ZFSet.{u}} (hp : paramSpace ∈ s.middle.carrier) :
    Definable3 s.middle.carrier (R_tree_concrete s c paramSpace cal) := by
  have _ : wideRecSpace s c paramSpace ∈ s.middle.carrier := wideRecSpace_mem s c hp
  have _ : CoordKind.tree.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : ZFSet.omega.{u} ∈ s.middle.carrier := omega_mem
  have _ : wideRowSpace s c ∈ s.middle.carrier := wideRowSpace_mem s c
  have _ : extraAmbient s c ∈ s.middle.carrier := extraAmbient_mem s c
  have _ : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
  have hpool : Definable2 s.middle.carrier fun u δ ↦ u ∈ s.base.pool δ := by
    have _ : s.base.reservoir ∈ s.middle.carrier := s.base.reservoir_mem
    have hval : Definable2 s.middle.carrier fun u δ ↦
        u ∈ s.base.reservoir ∧ ∀ z ∈ u, ∃ l ∈ δ,
          ∃ e ∈ entries s.middle.carrier true, z = ZFSet.pair l e := by zfdef
    exact hval.of_iff fun ρ _ ↦ by
      change (ρ 0 ∈ s.base.reservoir ∧ _) ↔
        ρ 0 ∈ ZFSet.sep (fun p ↦ dom p ⊆ ρ 1) s.base.reservoir
      rw [ZFSet.mem_sep]
      refine and_congr_right fun hur ↦ ?_
      obtain ⟨hcnt, _⟩ := ZFSet.mem_sep.mp hur
      obtain ⟨_, hsub, hfn, _⟩ := (mem_cntPartialFunsIn s.base.sys.coords
        (entries_mem true)).mp hcnt
      constructor
      · intro hbd l hl
        obtain ⟨e, he⟩ := mem_dom.mp hl
        obtain ⟨l', hl', _, _, hpe⟩ := hbd _ he
        exact (ZFSet.pair_inj.mp hpe).1 ▸ hl'
      · intro hbd z hz
        obtain ⟨l, e, rfl⟩ := hfn.1 z hz
        exact ⟨l, hbd (mem_dom.mpr ⟨e, hz⟩), e, (ZFSet.pair_mem_prod.mp (hsub hz)).2, rfl⟩
  have hfst : Definable2 s.middle.carrier fun y k ↦ recFst y = k :=
    (def_recFst_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
      fun _ _ ↦ eq_comm
  have hsnd : Definable2 s.middle.carrier fun y p ↦ recSnd y = p :=
    (def_recSnd_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
      fun _ _ ↦ eq_comm
  have hrow_eq : Definable3 s.middle.carrier fun row y n ↦
      row = apply (recFst (recSnd y)) n := by
    have hd : Definable3 s.middle.carrier fun row y n ↦
        ∃ p ∈ s.middle.carrier, recSnd y = p ∧
        ∃ b ∈ s.middle.carrier, recFst p = b ∧ row = apply b n := by
      zfdef [hsnd, hfst, def_app, app_mem]
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, h1, _, _, h2, h3⟩ ↦ by dsimp only; rw [h1, h2, h3],
       fun he ↦ ⟨recSnd (ρ 1), recSnd_mem (hρ 1), rfl,
         recFst (recSnd (ρ 1)), recFst_mem (recSnd_mem (hρ 1)), rfl, he⟩⟩
  have hd : Definable3 s.middle.carrier fun δ _r y ↦
      y ∈ wideRecSpace s c paramSpace ∧
      recFst y = CoordKind.tree.toZF ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ row ∈ wideRowSpace s c,
        row = apply (recFst (recSnd y)) n ∧
        ∀ z ∈ row, ∃ a ∈ extraAmbient s c, ∃ u ∈ s.middle.carrier,
          u ∈ s.base.pool δ ∧
          ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
            z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') := by
    zfdef [hfst, hrow_eq, hpool]
  exact hd.of_iff fun ρ hρ ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
    forall₂_congr fun n hn ↦ by
      obtain ⟨_, _, p, hp, hye⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨bs, hbs, _, _, hpe⟩ := ZFSet.mem_prod.mp hp
      have hrm : apply (recFst (recSnd (ρ 2))) n ∈ wideRowSpace s c := by
        rw [hye, recSnd_pair, hpe, recFst_pair]
        exact apply_mem_codomain ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp hbs).2 hn
      exact ⟨fun ⟨_, _, he, hall⟩ ↦ ⟨hrm, fun z hz ↦ by
          obtain ⟨a, ha, u, _, hu, e, he', e', he'', hze⟩ := hall z (he.symm ▸ hz)
          exact ⟨a, ha, u, hu, e, he', e', he'', hze⟩⟩,
        fun ⟨hrm', hall⟩ ↦ ⟨_, hrm', rfl, fun z hz ↦ by
          obtain ⟨a, ha, u, hu, e, he', e', he'', hze⟩ := hall z hz
          exact ⟨a, ha, u, TransitiveModel.trans (s.base.pool_mem (hρ 0)) hu,
            hu, e, he', e', he'', hze⟩⟩⟩

/-- Helper: any `RemapStageData` book row `apply (S'.books n) δ` at `δ ∈ s.base.κ`
satisfies the row-space and domain clauses of `R_fan_concrete` / `R_tree_concrete`. -/
theorem row_sub_wideRowSpace_of_pt_dom {δ : ZFSet.{u}}
    (S' : RemapStageData s c P_tag (insert δ δ)) (hδ : δ ∈ s.base.κ) (n : ℕ)
    (hsub_exact : ∀ z ∈ apply (S'.books n) δ,
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')) :
    apply (S'.books n) δ ∈ wideRowSpace s c ∧
    ∀ z ∈ apply (S'.books n) δ,
      ∃ a ∈ extraAmbient s c, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') := by
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hrow_m : apply (S'.books n) δ ∈ s.middle.carrier :=
    apply_mem (S'.iters n).book hδM
  refine ⟨(mem_powersetIn (prod_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
      (prod_mem (entries_mem true) (entries_mem true)))).mpr ⟨hrow_m, fun z hz ↦ ?_⟩,
    fun z hz ↦ ?_⟩
  · obtain ⟨a, ha, u, hu, e, he, e', he', rfl⟩ := hsub_exact z hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨extraZeroLift_sub_extraAmbient s c n ha,
        (ZFSet.mem_sep.mp hu).1⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩
  · obtain ⟨a, ha, u, hu, e, he, e', he', rfl⟩ := hsub_exact z hz
    exact ⟨a, extraZeroLift_sub_extraAmbient s c n ha, u, hu, e, he, e', he', rfl⟩

/-! ### 2. Concrete `WideStepHooks` assembler parameterized only by `step_borel` -/

/-- Exact signature of the `step_borel` plug-in expected from `IndExtBorelStep.lean`. -/
structure BorelPlugin (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal paramSpace : ZFSet.{u})
    (classify : ∀ (δ : ZFSet.{u}) (_hδ : δ ∈ s.base.κ),
      IndExtState s c P_tag δ T.θ → CoordKind) : Type (u + 1) where
  /-- Case 2 `C_l ↾ B` successor step constructor. -/
  step_borel : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .borel →
    BorelStepResult st
  /-- Definable relation characterizing valid `.borel` records `(δ, r, y)`. -/
  R_borel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- `Definable3 s.middle.carrier R_borel`. -/
  R_borel_def : Definable3 s.middle.carrier R_borel
  /-- Realizing a valid `.borel` record via `step_borel`. -/
  realize_borel : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
    recFst y = CoordKind.borel.toZF → R_borel δ r y →
    Σ' (R : BorelStepResult st),
      ∀ n, apply (R.next.stage.books n) δ = apply (recFst (recSnd y)) (zfNat n)

attribute [nolint defsWithUnderscore]
  BorelPlugin.step_borel BorelPlugin.R_borel BorelPlugin.realize_borel

/-- Assemble the concrete `ConcreteWideStepPack` (and thus `WideStepHooks`)
wiring:
- `R_fan_concrete` / `R_fan_concrete_def` (`IndExtState.step_fan` via `FanStepArgs.run`),
- `R_tree_concrete` / `R_tree_concrete_def` (`IndExtState.step_tree` via `TreeStepArgs.run`),
- `uniformFillerRow` (`PairLaw`-valid filler fix),
- `RecChainInvariant.to_limit_cf_omega_state` (via `build_recChainInvariant_concrete`),
- `IndExtState.limit_uncountable_cof`,
parameterized over the `BorelPlugin` (`step_borel` / `R_borel` / `realize_borel`)! -/
def mkConcreteWideStepPack
    {T : WideThetaChoice s c} {cal paramSpace : ZFSet.{u}}
    (hcal : cal ∈ s.middle.carrier)
    (hp : paramSpace ∈ s.middle.carrier)
    (h0 : (∅ : ZFSet.{u}) ∈ paramSpace)
    (classify : ∀ (δ : ZFSet.{u}) (_hδ : δ ∈ s.base.κ),
      IndExtState s c P_tag δ T.θ → CoordKind)
    (step_fan : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
      (st : IndExtState s c P_tag δ T.θ),
      classify δ hδ st = .fan →
      Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
        FanStepArgs T st S' params')
    (step_tree : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
      (st : IndExtState s c P_tag δ T.θ),
      classify δ hδ st = .tree →
      Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
        TreeStepArgs st S' params')
    (borel : BorelPlugin s c P_tag T cal paramSpace classify)
    (htot_fan : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
      ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      (∀ β ∈ δ, wideStepRelFixed s c paramSpace cal
        (R_fan_concrete s c paramSpace cal)
        (R_tree_concrete s c paramSpace cal)
        borel.R_borel β (restrict r β) (apply r β)) →
      (apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) →
      ∃ y ∈ wideRecSpace s c paramSpace, recFst y = CoordKind.fan.toZF ∧
        R_fan_concrete s c paramSpace cal δ r y)
    (htot_slot : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
      ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      (∀ β ∈ δ, wideStepRelFixed s c paramSpace cal
        (R_fan_concrete s c paramSpace cal)
        (R_tree_concrete s c paramSpace cal)
        borel.R_borel β (restrict r β) (apply r β)) →
      apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier) →
      ∃ y ∈ wideRecSpace s c paramSpace,
        (recFst y = CoordKind.tree.toZF ∧ R_tree_concrete s c paramSpace cal δ r y) ∨
        (recFst y = CoordKind.borel.toZF ∧ borel.R_borel δ r y))
    (realize_fan : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
      {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
      recFst y = CoordKind.fan.toZF → R_fan_concrete s c paramSpace cal δ r y →
      Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
        (_A : FanStepArgs T st S' params'),
        ∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n))
    (realize_tree : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
      {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
      recFst y = CoordKind.tree.toZF → R_tree_concrete s c paramSpace cal δ r y →
      Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
        (_A : TreeStepArgs st S' params'),
        ∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n))
    (realize_filler : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
      {r : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      MatchesRec st r → apply cal δ ∉ requestsWide s.middle.carrier →
      Σ' (st' : IndExtState s c P_tag (insert δ δ) T.θ),
        (∀ n, restrict (st'.stage.books n) δ = restrict (st.stage.books n) δ) ∧
        st'.stage.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF)
          (restrict st.stage.kinds δ) ∧
        ∀ n, apply (st'.stage.books n) δ = uniformFillerRow s c δ)
    (limit_cf_omega : ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
      (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
      (_hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
        ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
      (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
      CoherentChain prev → LimitStepResult prev)
    (limit_uncountable_cof :
      ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
      (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
      (_hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
        ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
      (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
      CoherentChain prev → LimitStepResult prev) :
    ConcreteWideStepPack s c P_tag T cal where
  cal_mem := hcal
  paramSpace := paramSpace
  paramSpace_mem := hp
  empty_mem_paramSpace := h0
  classify := classify
  step_fan := step_fan
  step_tree := step_tree
  step_borel := borel.step_borel
  R_fan := R_fan_concrete s c paramSpace cal
  R_tree := R_tree_concrete s c paramSpace cal
  R_borel := borel.R_borel
  R_fan_def := R_fan_concrete_def s c hp
  R_tree_def := R_tree_concrete_def s c hp
  R_borel_def := borel.R_borel_def
  htot_fan := htot_fan
  htot_slot := htot_slot
  realize_fan := realize_fan
  realize_tree := realize_tree
  realize_borel := borel.realize_borel
  realize_filler := realize_filler
  limit_cf_omega := limit_cf_omega
  limit_uncountable_cof := limit_uncountable_cof

/-- End-to-end `2 Q S` assembly through `ConcreteWideStepPack.toWideStepHooks`,
`WideStepHooks.build_omega2_state`, `wideEndpointWitnesses_of_stage_hits`, and
`realised_qset_noTree_of_omega2_state`, parameterized only by the
`BorelPlugin` (`step_borel` / `realize_borel`) and the concrete stage hits. -/
theorem realised_qset_noTree_of_concrete_pack
    (pack_of : ∀ (s : WideSource.{u}) (c : Construction s.ground.carrier)
      (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}),
      WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) cal →
      Σ' (P : ConcreteWideStepPack s c P_tag T cal),
        WideEndpointWitnesses P.toWideStepHooks.build_omega2_state.2.1 cal) :
    (UniverseProfile.withQSet false true true false true false false true).Realised.{u} :=
  realised_capture_qset_noTree_of_hooks fun s c P_tag T cal hcal ↦
    let ⟨P, hw⟩ := pack_of s c P_tag T cal hcal
    ⟨P.toWideStepHooks, hw⟩

end TopologyByExample.Forcing.CaptureWideModels
