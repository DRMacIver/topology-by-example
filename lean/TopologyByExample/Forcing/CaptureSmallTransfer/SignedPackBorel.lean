/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.SignedWidePrep
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcrete
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelStep
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepBorel

/-!
# Signed Case 2 Borel-step plug-in for `6 Q S`

Wires `CaptureWideModels.IndExtState.step_borel` together with
`CaptureSmallTransfer.SignedBorelStage` and `SignedBorelStepWitness` into the
`WidePackConcrete.BorelPlugin` interface expected by `mkConcreteWideStepPack`:

1. `R_borel_signed` and `R_borel_signed_def`: exact `Definable3` validity
   predicate on `(δ, r, y)` for Case 2 `.borel` records, checking row-space
   membership, `extraAmbient × pool δ × entries²` domain bounds, reflexivity
   on active coordinates, and transitivity of every arity row `row_n`.
2. `row_valid_of_pairLaw_borel`: verifies that any `RemapStageData` book row
   built by `PairIter.pushBorelOfTable` over `extraZeroLift s c n` satisfies
   all per-arity clauses of `R_borel_signed`.
3. `BorelStepArgs` and `SignedBorelStepArgs`: exact argument bundles matching
   `IndExtState.step_borel` (mirroring `TreeStepArgs` and `FanStepArgs`), with
   `.run`, `.toBorelStepResult`, and `.toSignedBorelStepWitness`.
4. `mkSignedBorelPlugin`: constructs `WidePackConcrete.BorelPlugin` directly
   from signed Case 2 step and realization constructors.
5. `mkSignedConcreteWideStepPack`: wraps `mkConcreteWideStepPack` with
   `mkSignedBorelPlugin`, producing a `ConcreteWideStepPack` ready for
   `CaptureSmallTransfer/Model.lean`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CaptureWideModels CaptureSmall CaptureSmall.Rule CaptureSmall.Program CaptureSmall.Levels
open CreatureQSet

/-! ### 1. Exact `Definable3` validity predicate `R_borel_signed` -/

/-- Exact `Definable3` validity predicate for a Case 2 `.borel` stage record
`y = (borel, (rowSeq, param))`: every arity `n ∈ ω` has a row `row_n` inside
`wideRowSpace s c` whose entries lie in `extraAmbient × pool δ × entries²`,
is reflexive on every active `(a, u)` and entry, and is transitive in the
entry pair `(e, e')`. -/
@[nolint defsWithUnderscore]
def R_borel_signed (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (paramSpace _cal : ZFSet.{u}) (δ _r y : ZFSet.{u}) : Prop :=
  y ∈ wideRecSpace s c paramSpace ∧
  recFst y = CoordKind.borel.toZF ∧
  ∀ n ∈ ZFSet.omega.{u},
    apply (recFst (recSnd y)) n ∈ wideRowSpace s c ∧
    (∀ z ∈ apply (recFst (recSnd y)) n,
      ∃ a ∈ extraAmbient s c, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')) ∧
    (∀ a ∈ extraAmbient s c, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ apply (recFst (recSnd y)) n →
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e) ∈ apply (recFst (recSnd y)) n ∧
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e' e') ∈ apply (recFst (recSnd y)) n) ∧
    (∀ a ∈ extraAmbient s c, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ∀ e'' ∈ entries s.middle.carrier true,
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ apply (recFst (recSnd y)) n →
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e' e'') ∈ apply (recFst (recSnd y)) n →
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e'') ∈ apply (recFst (recSnd y)) n)

/-- `R_borel_signed` is `Definable3` in `s.middle.carrier`. -/
theorem R_borel_signed_def (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace cal : ZFSet.{u}} (hp : paramSpace ∈ s.middle.carrier) :
    Definable3 s.middle.carrier (R_borel_signed s c paramSpace cal) := by
  have _ : wideRecSpace s c paramSpace ∈ s.middle.carrier := wideRecSpace_mem s c hp
  have _ : CoordKind.borel.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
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
  have _ : s.base.reservoir ∈ s.middle.carrier := s.base.reservoir_mem
  have hd : Definable3 s.middle.carrier fun δ _r y ↦
      y ∈ wideRecSpace s c paramSpace ∧
      recFst y = CoordKind.borel.toZF ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ row ∈ wideRowSpace s c,
        row = apply (recFst (recSnd y)) n ∧
        (∀ z ∈ row, ∃ a ∈ extraAmbient s c, ∃ u ∈ s.base.reservoir,
          u ∈ s.base.pool δ ∧
          ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
            z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')) ∧
        (∀ a ∈ extraAmbient s c, ∀ u ∈ s.base.reservoir,
          u ∈ s.base.pool δ →
          ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
          ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ row →
          ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e) ∈ row ∧
          ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e' e') ∈ row) ∧
        (∀ a ∈ extraAmbient s c, ∀ u ∈ s.base.reservoir,
          u ∈ s.base.pool δ →
          ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
          ∀ e'' ∈ entries s.middle.carrier true,
          ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ row →
          ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e' e'') ∈ row →
          ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e'') ∈ row) := by
    zfdef [hfst, hrow_eq, hpool]
  exact hd.of_iff fun ρ _ ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
    forall₂_congr fun n hn ↦ by
      obtain ⟨_, _, p, hp, hye⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨bs, hbs, _, _, hpe⟩ := ZFSet.mem_prod.mp hp
      have hrm : apply (recFst (recSnd (ρ 2))) n ∈ wideRowSpace s c := by
        rw [hye, recSnd_pair, hpe, recFst_pair]
        exact apply_mem_codomain ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp hbs).2 hn
      constructor
      · rintro ⟨_, _, he, hdom, hrefl, htrans⟩
        subst he
        refine ⟨hrm, fun z hz ↦ ?_, fun a ha u hu e he' e' he'' hm ↦ ?_,
          fun a ha u hu e he' e' he'' e'' he''' h1 h2 ↦ ?_⟩
        · obtain ⟨a, ha, u, _, hu, e, he', e', he'', hze⟩ := hdom z hz
          exact ⟨a, ha, u, hu, e, he', e', he'', hze⟩
        · exact hrefl a ha u (ZFSet.mem_sep.mp hu).1 hu e he' e' he'' hm
        · exact htrans a ha u (ZFSet.mem_sep.mp hu).1 hu e he' e' he'' e'' he''' h1 h2
      · rintro ⟨hrm', hdom, hrefl, htrans⟩
        refine ⟨_, hrm', rfl, fun z hz ↦ ?_, fun a ha u _ hu e he' e' he'' hm ↦ ?_,
          fun a ha u _ hu e he' e' he'' e'' he''' h1 h2 ↦ ?_⟩
        · obtain ⟨a, ha, u, hu, e, he', e', he'', hze⟩ := hdom z hz
          exact ⟨a, ha, u, (ZFSet.mem_sep.mp hu).1, hu, e, he', e', he'', hze⟩
        · exact hrefl a ha u hu e he' e' he'' hm
        · exact htrans a ha u hu e he' e' he'' e'' he''' h1 h2

/-- Any Case 2 book row built over `extraZeroLift s c n` satisfying `PairLaw`
satisfies all per-arity clauses of `R_borel_signed` (domain, active reflexivity,
and transitivity). -/
theorem row_valid_of_pairLaw_borel {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S' : RemapStageData s c P_tag (insert δ δ)) (hδ : δ ∈ s.base.κ) (n : ℕ)
    (hdom : ∀ z ∈ apply (S'.books n) δ,
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e'))
    (hlaw : PairLaw s.base (extraZeroLift s c n) (S'.books n) δ) :
    apply (S'.books n) δ ∈ wideRowSpace s c ∧
    (∀ z ∈ apply (S'.books n) δ,
      ∃ a ∈ extraAmbient s c, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')) ∧
    (∀ a ∈ extraAmbient s c, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ apply (S'.books n) δ →
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e) ∈ apply (S'.books n) δ ∧
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e' e') ∈ apply (S'.books n) δ) ∧
    (∀ a ∈ extraAmbient s c, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ∀ e'' ∈ entries s.middle.carrier true,
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ apply (S'.books n) δ →
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e' e'') ∈ apply (S'.books n) δ →
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e'') ∈ apply (S'.books n) δ) := by
  obtain ⟨hmem, hsub⟩ := row_sub_wideRowSpace_of_pt_dom S' hδ n hdom
  have ha_of : ∀ {a u e e'},
      ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ apply (S'.books n) δ →
      a ∈ (extraZeroLift s c n).P := fun hm ↦ by
    obtain ⟨a', ha', _, _, _, _, _, _, heq⟩ := hdom _ hm
    obtain ⟨hp, _⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
    exact ha'
  refine ⟨hmem, hsub, fun a _ u hu e he e' he' hm ↦ ?_,
    fun a _ u hu e he e' he' e'' he'' h1 h2 ↦ ?_⟩
  · have ha := ha_of hm
    exact ⟨hlaw.refl ha (mem_pool.mp hu) he,
      hlaw.refl ha (mem_pool.mp hu) he'⟩
  · have ha := ha_of h1
    exact hlaw.trans ha (mem_pool.mp hu) he he' he'' h1 h2

/-! ### 2. `BorelStepArgs` and `SignedBorelStepArgs` bundles for `IndExtState.step_borel` -/

/-- Exact argument bundle for `IndExtState.step_borel` (`IndExtBorelStep.lean`),
mirroring `TreeStepArgs` and `FanStepArgs` in `WideRecursion.lean`. -/
structure BorelStepArgs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (params' : ZFSet.{u}) : Type (u + 1) where
  /-- Membership of the updated parameter map in `s.middle.carrier`. -/
  hparams' : params' ∈ s.middle.carrier
  /-- Smallness of `𝒫(P₀')` in `H(θ)`. -/
  hpow_P0' : TransitiveModel.powersetIn s.middle.carrier (S'.iters 0).poset.P ∈
    heredCardLtIn s.middle.carrier θ
  /-- Arity `l` of the Borel cone `C_l ↾ B`. -/
  l : ℕ
  /-- Positivity of `l`. -/
  hl : 0 < l
  /-- Base Borel set name `B₀`. -/
  B₀ : ZFSet.{u}
  /-- Cone code name `C_B`. -/
  C_B : ZFSet.{u}
  /-- `C_B` is a valid cone code name at arity `l`. -/
  hCB : IsConeCodeName st.stage l B₀ C_B
  /-- The cone condition lies in `roPoset (st.stage.iters l).poset`. -/
  hq₀ : coneCond st.stage l C_B ∈ (roPoset (st.stage.iters l).poset).P
  /-- Per-arity Borel set names `B n`. -/
  B : ℕ → ZFSet.{u}
  /-- Per-arity Borel table names `T n`. -/
  T : ℕ → ZFSet.{u}
  /-- Stage coordinate lies in `s.base.κ`. -/
  hδ : δ ∈ s.base.κ
  /-- `S'.kinds` extends `restrict st.stage.kinds δ` with `(δ, borel)`. -/
  hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict st.stage.kinds δ)
  /-- Prefix books agree below `δ`. -/
  hres : ∀ n, restrict (S'.books n) δ = restrict (st.stage.books n) δ
  /-- `BorelTable` witnesses over `normPoset (st.stage.iters n).poset`. -/
  tbl : ∀ n, BorelTable (normPoset (st.stage.iters n).poset) c.X (zfNat l) (B n) (T n)
  /-- Exact evaluation characterization of `B n` via `C_B`. -/
  hB_eval : ∀ n, ∀ Gₙ, ∀ hGₙ : IsGeneric (st.stage.iters n).poset Gₙ,
    let G₀ := (st.stage.emb 0 n).preimage Gₙ
    ∀ u ∈ tuples (s.middle.extend (st.stage.iters n).poset hGₙ).carrier c.X (zfNat l),
      u ∈ val (normFilter (st.stage.iters n).poset Gₙ) (B n) ↔
        evalCodeOn (s.middle.extend (st.stage.iters n).poset hGₙ).carrier l
          (val (normFilter (st.stage.iters 0).poset G₀) C_B) u
  /-- New row at `δ` agrees with `row ... (T n) true`. -/
  htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
    ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
    PairTest (S'.books n) δ a u e e' ↔
      ZFSet.pair (normElem (st.stage.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (st.stage.iters n).poset).P
          (normPoset (st.stage.iters n).poset).le (T n) true
  /-- First-coordinate and `δ`-domain compatibility of `S'.emb`. -/
  hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
    ZFSet.pair a u ∈ (S'.iters n).poset.P →
    ∃ a' u',
      apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
      ZFSet.pair a' (restrict u' δ) =
        apply (st.stage.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
      (δ ∈ dom u' ↔ δ ∈ dom u)
  /-- Value compatibility of `T` under `S'.emb`. -/
  hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
    ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
    ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
    ∀ G, ∀ _hG : IsGeneric (st.stage.iters (n + k)).poset G,
      val (normFilter (st.stage.iters (n + k)).poset G) (apply (T (n + k)) (apply u' δ)) =
      val (normFilter (st.stage.iters n).poset ((st.stage.emb n k).preimage G))
        (apply (T n) (apply u δ))
  /-- Cone-step localization at arity `0`. -/
  hloc_cone : ∀ G', ∀ _hG' : IsGeneric (S'.iters 0).poset G',
    let G := { p | p ∈ (st.stage.iters 0).poset.P ∧ p ∈ G' }
    ∀ (hG : IsGeneric (st.stage.iters 0).poset G),
    let hGn := normFilter_generic hG
    let Q := (tbl 0).cone.poset hGn
    let K := { A | A ∈ Q.P ∧ ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
      val (normFilter (st.stage.iters 0).poset G) (apply (T 0) (apply u δ)) ⊆ A }
    ∀ (hK : IsGeneric Q K),
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
      (s.middle.extend (normPoset (st.stage.iters 0).poset) hGn).carrier
      ((s.middle.extend (normPoset (st.stage.iters 0).poset) hGn).extend Q hK).carrier
  /-- Parameter transfer for `S'.emb` inside good cut models. -/
  hmp_prev : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
    (∀ n k, (S'.emb n k).fn ∈ gm.middleSubmodel) ∧
    (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb n k).fn p ∈ gm.middleSubmodel)

attribute [nolint defsWithUnderscore]
  BorelStepArgs.hpow_P0' BorelStepArgs.B₀ BorelStepArgs.C_B
  BorelStepArgs.hB_eval BorelStepArgs.htest_iff BorelStepArgs.hemb_fst
  BorelStepArgs.hval_emb BorelStepArgs.hloc_cone BorelStepArgs.hmp_prev

/-- Invoke `IndExtState.step_borel` directly from `BorelStepArgs`. -/
def BorelStepArgs.run {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    {st : IndExtState s c P_tag δ θ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {params' : ZFSet.{u}}
    (A : BorelStepArgs st S' params') : IndExtState s c P_tag (insert δ δ) θ :=
  st.step_borel S' params' A.hparams' A.hpow_P0' A.hl A.hCB A.hq₀ A.hδ A.hres
    A.tbl A.hB_eval A.htest_iff A.hemb_fst A.hval_emb A.hloc_cone A.hmp_prev

/-- Package `BorelStepArgs.run` directly as a `WideRecursion.BorelStepResult`. -/
def BorelStepArgs.toBorelStepResult {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    {st : IndExtState s c P_tag δ θ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {params' : ZFSet.{u}}
    (A : BorelStepArgs st S' params') : BorelStepResult st where
  next := A.run
  hkinds := A.hkinds'
  hres := A.hres

/-- A Case 2 `BorelStepArgs` bundle paired with its certified
`SignedBorelStage` guide carrying club-indexed `AtRow` commitments. -/
structure SignedBorelStepArgs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (params' : ZFSet.{u})
    (V : Set ZFSet.{u}) [TransitiveModel V]
    (N : Device.{u}) (S X k l B R D₀ z₀ B_t Ω π w q J : ZFSet.{u}) : Type (u + 1) where
  /-- The underlying `IndExtState.step_borel` argument bundle. -/
  args : BorelStepArgs st S' params'
  /-- The certified `SignedBorelStage` driving this Case 2 step. -/
  stage : SignedBorelStage V N S X k l B R D₀ z₀ B_t Ω π w q J

/-- Convert `SignedBorelStepArgs` directly into a `SignedBorelStepWitness`. -/
def SignedBorelStepArgs.toSignedBorelStepWitness
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    {st : IndExtState s c P_tag δ θ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {params' : ZFSet.{u}}
    {V : Set ZFSet.{u}} [TransitiveModel V]
    {N : Device.{u}} {S X k l B R D₀ z₀ B_t Ω π w q J : ZFSet.{u}}
    (W : SignedBorelStepArgs st S' params' V N S X k l B R D₀ z₀ B_t Ω π w q J) :
    SignedBorelStepWitness st V N S X k l B R D₀ z₀ B_t Ω π w q J where
  result := W.args.toBorelStepResult
  stage := W.stage

/-- Build a `SignedBorelStepArgs` directly from a `BorelStepArgs` and the
`CaptureBorelStep.LiftGuide` finite-intersection positivity hypothesis plus a
`Rule.Signed` certificate. -/
theorem exists_signedBorelStepArgs
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    {st : IndExtState s c P_tag δ θ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {params' : ZFSet.{u}}
    {V : Set ZFSet.{u}} [TransitiveModel V]
    {N : Device.{u}} {S X k l B R D₀ z₀ B_t Ω π w q J G : ZFSet.{u}}
    (A : BorelStepArgs st S' params')
    (hx : X ∈ V) (hl : l ∈ V) (hB : B ∈ positives V X l)
    (hfib_pos : ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
      ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ positives V X l)
    (hpos : ∀ (U : Finset ZFSet.{u}),
      (∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
        CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R) →
      Positive V X l (ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B))
    (hG : G ∈ V) (hBt : B_t ∈ V) (hn : N.Correct q)
    (hsig : Signed N S B_t (aleph1In V) Ω π w q J G) :
    Nonempty (SignedBorelStepArgs st S' params' V N S X k l B R D₀ z₀ B_t Ω π w q J) := by
  obtain ⟨sg⟩ := exists_signed_borel_stage hx hl hB hfib_pos hpos hG hBt hn hsig
  exact ⟨⟨A, sg⟩⟩

/-! ### 3. `WidePackConcrete.BorelPlugin` constructor for `6 Q S` -/

/-- Build a `WidePackConcrete.BorelPlugin` wired directly to
`IndExtState.step_borel` (via `BorelStepArgs.toBorelStepResult`) and
`R_borel_signed` / `R_borel_signed_def`. -/
def mkSignedBorelPlugin
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {T : WideThetaChoice s c}
    {cal paramSpace : ZFSet.{u}} (hp : paramSpace ∈ s.middle.carrier)
    {classify : ∀ (δ : ZFSet.{u}) (_hδ : δ ∈ s.base.κ),
      IndExtState s c P_tag δ T.θ → CoordKind}
    (step_borel : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
      (st : IndExtState s c P_tag δ T.θ),
      classify δ hδ st = .borel →
      Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
        BorelStepArgs st S' params')
    (realize_borel : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
      {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
      recFst y = CoordKind.borel.toZF → R_borel_signed s c paramSpace cal δ r y →
      Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
        (_A : BorelStepArgs st S' params'),
        ∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n)) :
    BorelPlugin s c P_tag T cal paramSpace classify where
  step_borel δ hδ st hc :=
    let ⟨_, _, A⟩ := step_borel δ hδ st hc
    A.toBorelStepResult
  R_borel := R_borel_signed s c paramSpace cal
  R_borel_def := R_borel_signed_def s c hp
  realize_borel := fun {_} hδ st {_ _} hr hm hy hkd hR ↦
    let ⟨_, _, A, hba⟩ := realize_borel hδ st hr hm hy hkd hR
    ⟨A.toBorelStepResult, hba⟩

/-- Build a `ConcreteWideStepPack` directly wired to `mkSignedBorelPlugin`,
`IndExtState.step_fan`, `IndExtState.step_tree`, `IndExtState.step_borel`,
and `uniformFillerRow`, ready for `CaptureSmallTransfer/Model.lean`. -/
def mkSignedConcreteWideStepPack
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {T : WideThetaChoice s c}
    {cal paramSpace : ZFSet.{u}}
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
    (step_borel : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
      (st : IndExtState s c P_tag δ T.θ),
      classify δ hδ st = .borel →
      Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
        BorelStepArgs st S' params')
    (htot_fan : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
      ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      (∀ β ∈ δ, wideStepRelFixed s c paramSpace cal
        (R_fan_concrete s c paramSpace cal)
        (R_tree_concrete s c paramSpace cal)
        (R_borel_signed s c paramSpace cal) β (restrict r β) (apply r β)) →
      (apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) →
      ∃ y ∈ wideRecSpace s c paramSpace, recFst y = CoordKind.fan.toZF ∧
        R_fan_concrete s c paramSpace cal δ r y)
    (htot_slot : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
      ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      (∀ β ∈ δ, wideStepRelFixed s c paramSpace cal
        (R_fan_concrete s c paramSpace cal)
        (R_tree_concrete s c paramSpace cal)
        (R_borel_signed s c paramSpace cal) β (restrict r β) (apply r β)) →
      apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier) →
      ∃ y ∈ wideRecSpace s c paramSpace,
        (recFst y = CoordKind.tree.toZF ∧ R_tree_concrete s c paramSpace cal δ r y) ∨
        (recFst y = CoordKind.borel.toZF ∧ R_borel_signed s c paramSpace cal δ r y))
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
    (realize_borel : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
      {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
      recFst y = CoordKind.borel.toZF → R_borel_signed s c paramSpace cal δ r y →
      Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
        (_A : BorelStepArgs st S' params'),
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
    ConcreteWideStepPack s c P_tag T cal :=
  mkConcreteWideStepPack hcal hp h0 classify step_fan step_tree
    { step_borel := fun δ hδ st hc ↦
        let ⟨_, _, A⟩ := step_borel δ hδ st hc
        A.toBorelStepResult
      R_borel := R_borel_signed s c paramSpace cal
      R_borel_def := R_borel_signed_def s c hp
      realize_borel := fun {_} hδ st {_ _} hr hm hy hkd hR ↦
        let ⟨_, _, A, hba⟩ := realize_borel hδ st hr hm hy hkd hR
        ⟨A.toBorelStepResult, hba⟩ }
    htot_fan htot_slot realize_fan realize_tree realize_filler
    limit_cf_omega limit_uncountable_cof

end TopologyByExample.Forcing.CaptureSmallTransfer
