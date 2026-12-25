/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelStep
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcrete
public import TopologyByExample.Forcing.CaptureWideModels.WideStepTree
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteEndpoints
public import TopologyByExample.Forcing.CaptureWideModels.BorelTableRO

/-!
# Case 2 `.borel` step parameter space, record predicate, and discharged helpers

Builds the concrete, unobstructed components for **P4** (Case 2 `C_l ↾ B`
successor step plugin for `2 Q S` and reusable by `6 Q S`) without modifying
any existing library files:

1. `borelParamSpace s c ∈ s.middle.carrier` encoding the Case 2 `.borel` step
   parameter `(req, arity, B₀, C_B, B_seq, T_seq)`, together with membership,
   packing, and projection lemmas.
2. `R_borel_exact s c paramSpace cal` and `R_borel_exact_def`: faithful
   `Definable3 s.middle.carrier` predicate checking that a `.borel` stage record
   `y = (borel, (rowSeq, param))` has valid arity rows in `wideRowSpace s c`,
   a nonempty parameter in `borelParamSpace s c`, request matching
   `apply cal δ`, and nonzero arity `l > 0`.
3. Discharged hypotheses for `RemapStageData.push_borel_remap` and
   `IndExtState.step_borel`:
   - `borel_step_hpow_P0` (via `WideThetaChoice.pow_P0_H`),
   - `borel_step_hmp_prev` (via updated `ModelParams` typing),
   - `borel_step_hemb_fst` (via `RemapStageData.apply_emb_succ` / `remapCondAt`),
   - `borel_step_hval_emb` (via `borel_eval_remap_eq_succ` and `apply_emb_zero`),
   - `borel_step_hmix_bridge` (bridging `build_borel_table_seq_ro` mixing to
     `push_borel_remap`'s `Definable3` mixing),
   - `localizesIn_of_base_localizes` (reducing `hloc_cone` from
     `LocalizesIn ... W₀ W₁` to `LocalizesIn ... M W₁` via finite-section
     bijection pullback),
   - `treeKilled_of_case2_borel` (wrapping `case2_kills_tree_strong` into
     `TreeKilled`).
4. `build_borel_step_of_cone_loc`: wraps `IndExtState.step_borel` cleanly,
   exposing only the two genuine upstream interface gaps (`hB_eval` and
   `hloc_cone`) for coordination with `IndExtState` / `BorelTableRO`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle}

/-! ### 1. `borelParamSpace` and parameter packing/projection -/

/-- Ambient `ZFSet` in `s.middle.carrier` containing `normElem one p` for every
`p ∈ (S.iters n).poset.P` across all cuts `δ` and arities `n : ℕ`. -/
def normAmbient (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  insert ∅ (TransitiveModel.powersetIn s.middle.carrier
    (ZFSet.prod (extraAmbient s c) s.base.reservoir))

/-- `normAmbient s c ∈ s.middle.carrier`. -/
theorem normAmbient_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    normAmbient s c ∈ s.middle.carrier :=
  insert_mem (empty_mem _)
    (powersetIn_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem))

/-- Every normalized condition `normElem (S.iters n).poset.one p` lies in
`normAmbient s c`. -/
theorem normElem_mem_normAmbient {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (n : ℕ) {p : ZFSet.{u}}
    (hp : p ∈ (S.iters n).poset.P) :
    normElem (S.iters n).poset.one p ∈ normAmbient s c := by
  unfold normElem normAmbient
  by_cases h : p = (S.iters n).poset.one
  · simp [h]
  · simp only [h, ↓reduceIte]
    refine ZFSet.mem_insert_of_mem _ ((mem_powersetIn
      (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)).mpr ?_)
    refine ⟨singleton_mem (TransitiveModel.trans (S.iters n).poset.P_mem hp),
      fun z hz ↦ ?_⟩
    rw [ZFSet.mem_singleton.mp hz]
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr
      ⟨extraZeroLift_sub_extraAmbient s c n ha, (ZFSet.mem_sep.mp hu).1⟩

/-- Ambient `ZFSet` in `s.middle.carrier` containing every `checkPool` name over
`tuples s.middle.carrier c.X (zfNat l)` and `normPoset (S.iters n).poset`. -/
def borelCheckSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  TransitiveModel.powersetIn s.middle.carrier
    (ZFSet.prod (RandomGuess.checks ∅ (finSeqs c.X)) (normAmbient s c))

/-- `borelCheckSpace s c ∈ s.middle.carrier`. -/
theorem borelCheckSpace_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    borelCheckSpace s c ∈ s.middle.carrier :=
  powersetIn_mem (prod_mem
    (RandomGuess.checks_mem (empty_mem _) (finSeqs_mem_of_mem (s.ground_sub c.mem_X)))
    (normAmbient_mem s c))

/-- Ambient label set containing `codeLabel (zfNat l)` for every `l : ℕ`. -/
def codeLabelAll : ZFSet.{u} :=
  insert (zfNat 0) (insert (zfNat 1)
    (ZFSet.prod {zfNat 2} (ZFSet.prod ZFSet.omega.{u}
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))))

/-- `codeLabelAll ∈ s.middle.carrier`. -/
theorem codeLabelAll_mem (s : WideSource.{u}) : codeLabelAll.{u} ∈ s.middle.carrier := by
  have h0 : zfNat.{u} 0 ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  exact insert_mem h0 (insert_mem h1
    (prod_mem (singleton_mem h2) (prod_mem omega_mem (prod_mem omega_mem omega_mem))))

/-- Ambient `codeBase` containing `codeBase (zfNat l)` for every `l : ℕ`. -/
def codeBaseAll : ZFSet.{u} :=
  ZFSet.prod (finSeqs ZFSet.omega.{u}) codeLabelAll.{u}

/-- `codeBaseAll ∈ s.middle.carrier`. -/
theorem codeBaseAll_mem (s : WideSource.{u}) : codeBaseAll.{u} ∈ s.middle.carrier :=
  prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabelAll_mem s)

/-- Ambient `ZFSet` in `s.middle.carrier` containing nice Cantor code names
`C_B` over `normPoset (S.iters 0).poset` at every arity `l : ℕ`. -/
def borelCodeSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  TransitiveModel.powersetIn s.middle.carrier
    (ZFSet.prod (RandomGuess.checks ∅ codeBaseAll.{u}) (normAmbient s c))

/-- `borelCodeSpace s c ∈ s.middle.carrier`. -/
theorem borelCodeSpace_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    borelCodeSpace s c ∈ s.middle.carrier :=
  powersetIn_mem (prod_mem
    (RandomGuess.checks_mem (empty_mem _) (codeBaseAll_mem s))
    (normAmbient_mem s c))

/-- Ambient `ZFSet` in `s.middle.carrier` containing every `BorelTable` function
`T n : entries s.middle.carrier true → checkPool`. -/
def borelTableSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  funsIn s.middle.carrier (entries s.middle.carrier true) (borelCheckSpace s c)

/-- `borelTableSpace s c ∈ s.middle.carrier`. -/
theorem borelTableSpace_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    borelTableSpace s c ∈ s.middle.carrier :=
  funsIn_mem (entries_mem true) (borelCheckSpace_mem s c)

/-- Ambient parameter space for Case 2 `.borel` successor records:
`∅` (unused by other kinds) together with tuples
`(req, (l, (B₀, (C_B, (B_seq, T_seq)))))`. -/
def borelParamSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  insert ∅
    (ZFSet.prod (CaptureBranch.slots (aleph1In s.middle.carrier))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (borelCheckSpace s c)
          (ZFSet.prod (borelCodeSpace s c)
            (ZFSet.prod (funsIn s.middle.carrier ZFSet.omega.{u} (borelCheckSpace s c))
              (funsIn s.middle.carrier ZFSet.omega.{u} (borelTableSpace s c)))))))

/-- `borelParamSpace s c ∈ s.middle.carrier`. -/
theorem borelParamSpace_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    borelParamSpace s c ∈ s.middle.carrier :=
  insert_mem (empty_mem _)
    (prod_mem (CaptureBranch.slots_mem aleph1In_mem)
      (prod_mem omega_mem
        (prod_mem (borelCheckSpace_mem s c)
          (prod_mem (borelCodeSpace_mem s c)
            (prod_mem (funsIn_mem omega_mem (borelCheckSpace_mem s c))
              (funsIn_mem omega_mem (borelTableSpace_mem s c)))))))

/-- `∅ ∈ borelParamSpace s c`. -/
theorem empty_mem_borelParamSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    (∅ : ZFSet.{u}) ∈ borelParamSpace s c :=
  ZFSet.mem_insert _ _

/-- Pack a Case 2 `.borel` parameter tuple `(req, l, B₀, C_B, B_seq, T_seq)`. -/
def packBorelParam (req arity B₀ C_B B_seq T_seq : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair req (ZFSet.pair arity (ZFSet.pair B₀ (ZFSet.pair C_B (ZFSet.pair B_seq T_seq))))

/-- `packBorelParam` lies in `borelParamSpace s c`. -/
theorem packBorelParam_mem {req arity B₀ C_B B_seq T_seq : ZFSet.{u}}
    (hreq : req ∈ CaptureBranch.slots (aleph1In s.middle.carrier))
    (harity : arity ∈ ZFSet.omega.{u})
    (hB₀ : B₀ ∈ borelCheckSpace s c) (hCB : C_B ∈ borelCodeSpace s c)
    (hBseq : B_seq ∈ funsIn s.middle.carrier ZFSet.omega.{u} (borelCheckSpace s c))
    (hTseq : T_seq ∈ funsIn s.middle.carrier ZFSet.omega.{u} (borelTableSpace s c)) :
    packBorelParam req arity B₀ C_B B_seq T_seq ∈ borelParamSpace s c :=
  ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr
    ⟨hreq, ZFSet.pair_mem_prod.mpr
      ⟨harity, ZFSet.pair_mem_prod.mpr
        ⟨hB₀, ZFSet.pair_mem_prod.mpr
          ⟨hCB, ZFSet.pair_mem_prod.mpr ⟨hBseq, hTseq⟩⟩⟩⟩⟩)

/-- Projection: request from `packBorelParam`. -/
@[simp] theorem borelParam_req (req arity B₀ C_B B_seq T_seq : ZFSet.{u}) :
    recFst (packBorelParam req arity B₀ C_B B_seq T_seq) = req :=
  recFst_pair _ _

/-- Projection: arity from `packBorelParam`. -/
@[simp] theorem borelParam_arity (req arity B₀ C_B B_seq T_seq : ZFSet.{u}) :
    recFst (recSnd (packBorelParam req arity B₀ C_B B_seq T_seq)) = arity := by
  simp [packBorelParam]

/-- Projection: base cone name `B₀` from `packBorelParam`. -/
@[simp] theorem borelParam_cone (req arity B₀ C_B B_seq T_seq : ZFSet.{u}) :
    recFst (recSnd (recSnd (packBorelParam req arity B₀ C_B B_seq T_seq))) = B₀ := by
  simp [packBorelParam]

/-- Projection: Cantor cone code name `C_B` from `packBorelParam`. -/
@[simp] theorem borelParam_code (req arity B₀ C_B B_seq T_seq : ZFSet.{u}) :
    recFst (recSnd (recSnd (recSnd (packBorelParam req arity B₀ C_B B_seq T_seq)))) = C_B := by
  simp [packBorelParam]

/-- Projection: `B`-name sequence from `packBorelParam`. -/
@[simp] theorem borelParam_Bseq (req arity B₀ C_B B_seq T_seq : ZFSet.{u}) :
    recFst (recSnd (recSnd (recSnd (recSnd (packBorelParam req arity B₀ C_B B_seq T_seq))))) =
      B_seq := by
  simp [packBorelParam]

/-- Projection: `T`-table sequence from `packBorelParam`. -/
@[simp] theorem borelParam_Tseq (req arity B₀ C_B B_seq T_seq : ZFSet.{u}) :
    recSnd (recSnd (recSnd (recSnd (recSnd (packBorelParam req arity B₀ C_B B_seq T_seq))))) =
      T_seq := by
  simp [packBorelParam]

/-- `packBorelParam` is never equal to `∅`. -/
theorem packBorelParam_ne_empty (req arity B₀ C_B B_seq T_seq : ZFSet.{u}) :
    packBorelParam req arity B₀ C_B B_seq T_seq ≠ ∅ := fun h ↦ by
  have hm : ({req} : ZFSet.{u}) ∈ packBorelParam req arity B₀ C_B B_seq T_seq := by
    unfold packBorelParam; exact ZFSet.mem_insert _ _
  rw [h] at hm
  exact ZFSet.notMem_empty _ hm

/-- Every `checkPool M (normPoset (S.iters n).poset) (tuples M c.X (zfNat l))`
is contained in `borelCheckSpace s c`. -/
theorem checkPool_subset_borelCheckSpace {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (n l : ℕ) {τ : ZFSet.{u}}
    (hτ : τ ∈ checkPool s.middle (normPoset (S.iters n).poset)
      (tuples s.middle.carrier c.X (zfNat l))) :
    τ ∈ borelCheckSpace s c := by
  have hDm : tuples s.middle.carrier c.X (zfNat l) ∈ s.middle.carrier :=
    tuples_mem _ (s.ground_sub c.mem_X) _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
  have hDsub : tuples s.middle.carrier c.X (zfNat l) ⊆ finSeqs c.X := fun t ht ↦
    mem_finSeqs.mpr ⟨zfNat l, zfNat_mem_omega l,
      (mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega l)).mp ht⟩
  obtain ⟨hτm, hτs⟩ := (mem_powersetIn
    (prod_mem (RandomGuess.checks_mem (empty_mem _) hDm)
      (normPoset (S.iters n).poset).P_mem)).mp hτ
  refine (mem_powersetIn (prod_mem
    (RandomGuess.checks_mem (empty_mem _) (finSeqs_mem_of_mem (s.ground_sub c.mem_X)))
    (normAmbient_mem s c))).mpr ⟨hτm, fun z hz ↦ ?_⟩
  obtain ⟨ck, hck, np, hnp, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
  obtain ⟨t, ht, rfl⟩ := RandomGuess.mem_checks.mp hck
  obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hnp
  exact ZFSet.pair_mem_prod.mpr
    ⟨RandomGuess.mem_checks.mpr ⟨t, hDsub ht, rfl⟩, normElem_mem_normAmbient S n hp⟩

/-- Every `BorelTable` function `T` over `normPoset (S.iters n).poset` with
domain `entries s.middle.carrier true` lies in `borelTableSpace s c`. -/
theorem borelTable_mem_borelTableSpace {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (n l : ℕ) {B T : ZFSet.{u}}
    (tbl : BorelTable (normPoset (S.iters n).poset) c.X (zfNat l) B T)
    (hdom : dom T = entries s.middle.carrier true) :
    T ∈ borelTableSpace s c := by
  refine (mem_funsIn (entries_mem true) (borelCheckSpace_mem s c)).mpr
    ⟨tbl.mem, fun z hz ↦ ?_, fun e he ↦ ?_⟩
  · obtain ⟨e, τ, rfl⟩ := tbl.func.1 z hz
    have he : e ∈ entries s.middle.carrier true := hdom ▸ mem_dom.mpr ⟨τ, hz⟩
    exact ZFSet.pair_mem_prod.mpr ⟨he, checkPool_subset_borelCheckSpace S n l
      (apply_eq_of_mem tbl.func hz ▸ tbl.in_checks he)⟩
  · obtain ⟨τ, hτ⟩ := mem_dom.mp (hdom.symm ▸ he)
    exact ⟨τ, hτ, fun τ' hτ' ↦ tbl.func.2 e τ' τ hτ' hτ⟩

/-! ### 2. Faithful `Definable3` relation `R_borel_exact` -/

/-- Exact `Definable3` validity predicate for a Case 2 `.borel` record
`y = (borel, (rowSeq, param))`:
- `y ∈ wideRecSpace s c paramSpace` and `recFst y = CoordKind.borel.toZF`,
- every arity `n ∈ ω` has a row in `wideRowSpace s c` whose entries lie in
  `extraAmbient × pool δ × entries²`,
- `param = recSnd (recSnd y)` lies in `borelParamSpace s c`, is nonempty,
  matches the calendar request `recFst param = apply cal δ`, and has nonzero
  arity `recFst (recSnd param) ≠ ∅`. -/
@[nolint defsWithUnderscore]
def R_borel_exact (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (paramSpace cal : ZFSet.{u}) (δ _r y : ZFSet.{u}) : Prop :=
  y ∈ wideRecSpace s c paramSpace ∧
  recFst y = CoordKind.borel.toZF ∧
  (∀ n ∈ ZFSet.omega.{u},
    apply (recFst (recSnd y)) n ∈ wideRowSpace s c ∧
    ∀ z ∈ apply (recFst (recSnd y)) n,
      ∃ a ∈ extraAmbient s c, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')) ∧
  recSnd (recSnd y) ∈ borelParamSpace s c ∧
  recSnd (recSnd y) ≠ ∅ ∧
  recFst (recSnd (recSnd y)) = apply cal δ ∧
  recFst (recSnd (recSnd (recSnd y))) ≠ ∅

/-- `R_borel_exact` is `Definable3` inside `s.middle.carrier`. -/
theorem R_borel_exact_def (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace cal : ZFSet.{u}}
    (hp : paramSpace ∈ s.middle.carrier) (hcal : cal ∈ s.middle.carrier) :
    Definable3 s.middle.carrier (R_borel_exact s c paramSpace cal) := by
  have _ : wideRecSpace s c paramSpace ∈ s.middle.carrier := wideRecSpace_mem s c hp
  have _ : borelParamSpace s c ∈ s.middle.carrier := borelParamSpace_mem s c
  have _ : CoordKind.borel.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have _ : ZFSet.omega.{u} ∈ s.middle.carrier := omega_mem
  have _ : wideRowSpace s c ∈ s.middle.carrier := wideRowSpace_mem s c
  have _ : extraAmbient s c ∈ s.middle.carrier := extraAmbient_mem s c
  have _ : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
  have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
  have _ := hcal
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
  have hpar_ok : Definable2 s.middle.carrier fun δ y ↦
      ∃ p1 ∈ s.middle.carrier, recSnd y = p1 ∧
      ∃ pr ∈ borelParamSpace s c, recSnd p1 = pr ∧ pr ≠ ∅ ∧
      recFst pr = apply cal δ ∧
      ∃ ps ∈ s.middle.carrier, recSnd pr = ps ∧ recFst ps ≠ ∅ := by
    zfdef [hsnd, hfst, def_app, app_mem]
  have hd : Definable3 s.middle.carrier fun δ _r y ↦
      y ∈ wideRecSpace s c paramSpace ∧
      recFst y = CoordKind.borel.toZF ∧
      (∀ n ∈ ZFSet.omega.{u}, ∃ row ∈ wideRowSpace s c,
        row = apply (recFst (recSnd y)) n ∧
        ∀ z ∈ row, ∃ a ∈ extraAmbient s c, ∃ u ∈ s.middle.carrier,
          u ∈ s.base.pool δ ∧
          ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
            z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')) ∧
      (∃ p1 ∈ s.middle.carrier, recSnd y = p1 ∧
        ∃ pr ∈ borelParamSpace s c, recSnd p1 = pr ∧ pr ≠ ∅ ∧
        recFst pr = apply cal δ ∧
        ∃ ps ∈ s.middle.carrier, recSnd pr = ps ∧ recFst ps ≠ ∅) := by
    zfdef [hfst, hrow_eq, hpool, hpar_ok]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦ ?_
  refine and_congr ?_ ?_
  · refine forall₂_congr fun n hn ↦ ?_
    obtain ⟨_, _, p, hp', hye⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨bs, hbs, _, _, hpe⟩ := ZFSet.mem_prod.mp hp'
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
  · constructor
    · rintro ⟨_, _, h1, _, hpr, h2, hne, hreq, _, _, h3, hne'⟩
      subst h1; subst h2; subst h3
      exact ⟨hpr, hne, hreq, hne'⟩
    · rintro ⟨hpr, hne, hreq, hne'⟩
      exact ⟨recSnd (ρ 2), recSnd_mem (hρ 2), rfl,
        recSnd (recSnd (ρ 2)), hpr, rfl, hne, hreq,
        recSnd (recSnd (recSnd (ρ 2))), recSnd_mem (recSnd_mem (recSnd_mem (hρ 2))), rfl, hne'⟩

/-! ### 3. Discharged hypotheses for `push_borel_remap` and `IndExtState.step_borel` -/

/-- Discharge `IndExtState.step_borel`'s `hpow_P0'` directly from
`WideThetaChoice.pow_P0_H`. -/
theorem borel_step_hpow_P0 (T : WideThetaChoice s c) {δ : ZFSet.{u}}
    (S' : RemapStageData s c P_tag (insert δ δ)) :
    TransitiveModel.powersetIn s.middle.carrier (S'.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier T.θ :=
  T.pow_P0_H S'

/-- Discharge `IndExtState.step_borel`'s `hmp_prev` directly from
`ModelParams S' params' gm` (given `hEmbN'` membership in `gm.middleSubmodel`). -/
theorem borel_step_hmp_prev {δ θ : ZFSet.{u}}
    (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
    (hEmbN' : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
      ∀ n k, (S'.emb n k).fn ∈ gm.middleSubmodel) :
    ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
      (∀ n k, (S'.emb n k).fn ∈ gm.middleSubmodel) ∧
      (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
        apply (S'.emb n k).fn p ∈ gm.middleSubmodel) := by
  intro gm mp'
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp'.theta_reg_M
  have hEl := mp'.elem.2.2
  have hE := hEmbN' gm mp'
  refine ⟨hE, fun n k p hp hpN ↦ ?_⟩
  exact elemSubmodel_apply_mem_h hθM hθReg hEl (hE n k) hpN

/-- Discharge `IndExtState.step_borel`'s `hemb_fst` directly from
`RemapStageData.apply_emb_zero`, `RemapStageData.apply_emb_succ`,
`restrict_remapCondAt`, and `remapCondAt_congr`. -/
theorem borel_step_hemb_fst {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (hkinds : S'.kinds =
      insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ))
    (hkind_fn : IsFunction S.kinds) :
    ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) =
          apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u) := by
  intro n k a ha u hu hp
  cases k with
  | zero =>
    have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
    refine ⟨a, u, S'.apply_emb_zero n hp,
      (S.apply_emb_zero n (ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩)).symm, Iff.rfl⟩
  | succ k =>
    have h1 := S'.apply_emb_succ n k hp
    rw [apply_remapGraph P_tag S'.kinds_mem (n + 1) (S'.iters n) (S'.iters (n + (k + 1)))
      (padRightEmbedLift s c n (k + 1)) ha hu] at h1
    have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
    have hp₀ : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
    have h2 := S.apply_emb_succ n k hp₀
    rw [apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k + 1)))
      (padRightEmbedLift s c n (k + 1)) ha hur] at h2
    refine ⟨apply (padRightEmbedLift s c n (k + 1)).fn a,
      remapCondAt P_tag S'.kinds (n + 1) u, h1, ?_, ?_⟩
    · rw [h2, restrict_remapCondAt P_tag S'.kinds (n + 1) (mem_pool.mp hu).fn, hkinds,
        remapCondAt_congr P_tag (n + 1) (mem_pool.mp hur).fn fun l hl ↦
          RemapStageData.apply_insert_kind_lt hkind_fn ((mem_pool.mp hur).bound hl) .borel]
    · rw [dom_remapCondAt P_tag S'.kinds (n + 1) (mem_pool.mp hu).fn]

/-- Bridge `build_borel_table_seq_ro`'s `Definable2` mixing on
`normPoset (S.iters n).poset` to `RemapStageData.push_borel_remap`'s
`Definable3` mixing on `(extraZeroLift s c n).P × s.base.pool δ`. -/
theorem borel_step_hmix_bridge {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ)
    {l : ℕ} {B T : ℕ → ZFSet.{u}}
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) c.X (zfNat l) (B n) (T n))
    (hmix_n : ∀ n, ∀ r ∈ aleph1In s.middle.carrier,
      ∀ A : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 s.middle.carrier A →
      (∀ p ∈ (normPoset (S.iters n).poset).P, ∀ e ∈ entries s.middle.carrier true, A p e →
        ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair r ξ) →
      (∀ p ∈ (normPoset (S.iters n).poset).P, ∀ q ∈ (normPoset (S.iters n).poset).P,
        (normPoset (S.iters n).poset).Compat p q →
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
          A p e → A q e' → e = e') →
      ∃ ξ ∈ aleph1In s.middle.carrier,
        ∀ p ∈ (normPoset (S.iters n).poset).P, ∀ e ∈ entries s.middle.carrier true, A p e →
          ∀ G, ∀ _hg : IsGeneric (normPoset (S.iters n).poset) G, p ∈ G →
            val G (apply (T n) (ZFSet.pair r ξ)) = val G (apply (T n) e)) :
    ∀ n, ∀ r ∈ s.base.indices,
      ∀ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      Definable3 s.middle.carrier A →
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, A a u e →
          ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair r ξ) →
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
        (S.iters n).poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) →
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        A a u e → A b v e' → e = e') →
      ∃ ξ ∈ aleph1In s.middle.carrier, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, A a u e →
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u))
          (ZFSet.pair (ZFSet.pair r ξ) e) ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true ∧
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u))
          (ZFSet.pair e (ZFSet.pair r ξ)) ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true := by
  intro n r hr A hA hnum huniq
  let A' (p e : ZFSet.{u}) : Prop :=
    ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
      p = normElem (S.iters n).poset.one (ZFSet.pair a u) ∧ A a u e
  have hA'_def : Definable2 s.middle.carrier A' := by
    have _ := (extraZeroLift s c n).P_mem
    have _ := s.base.pool_mem (S.iters n).mem
    have hne := def_normElem_eq_rf (S.iters n).poset.one (S.iters n).poset.one_mem
    unfold A'; zfdef [hA, hne]
  obtain ⟨ξ, hξ, hmix⟩ := hmix_n n r hr A' hA'_def
    (fun p _ e he ⟨a, ha, u, hu, _, hAe⟩ ↦ hnum a ha u hu e he hAe)
    (fun p _ q _ hc e he e' he' ⟨a, ha, u, hu, hp, hAe⟩ ⟨b, hb, v, hv, hq, hBe⟩ ↦ by
      have hcompat : (S.iters n).poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) := by
        obtain ⟨w, hw, hwp, hwq⟩ := hc
        obtain ⟨r₀, hr₀, rfl⟩ := mem_normDom.mp hw
        subst hp; subst hq
        exact ⟨r₀, hr₀,
          (normPoset_le hr₀ (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)).mp hwp,
          (normPoset_le hr₀ (ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩)).mp hwq⟩
      exact huniq a ha u hu b hb v hv hcompat e he e' he' hAe hBe)
  refine ⟨ξ, hξ, fun a ha u hu e he hAe ↦ ?_⟩
  have hnp : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
      (normPoset (S.iters n).poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  have hξe : ZFSet.pair r ξ ∈ entries s.middle.carrier true :=
    ZFSet.pair_mem_prod.mpr ⟨hr, hξ⟩
  have heq : ∀ G, ∀ _hg : IsGeneric (normPoset (S.iters n).poset) G,
      normElem (S.iters n).poset.one (ZFSet.pair a u) ∈ G →
      val G (apply (T n) (ZFSet.pair r ξ)) = val G (apply (T n) e) :=
    hmix _ hnp e he ⟨a, ha, u, hu, rfl, hAe⟩
  exact ⟨((tbl n).row_iff hnp hξe he).mpr fun G hG hm ↦ by rw [heq G hG hm],
         ((tbl n).row_iff hnp he hξe).mpr fun G hG hm ↦ by rw [heq G hG hm]⟩

/-- Discharge `IndExtState.step_borel`'s `hval_emb` directly from
`borel_eval_remap_eq_succ` (for `k + 1`) and `apply_emb_zero` (for `k = 0`). -/
theorem borel_step_hval_emb {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (hkinds : S'.kinds =
      insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ))
    (hkind_fn : IsFunction S.kinds)
    {B T : ℕ → ZFSet.{u}}
    (hT_base : ∀ n, ∀ r ∈ aleph1In s.middle.carrier,
      ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
        val G (apply (T n) (ZFSet.pair r P_tag.baseTag)) = val G (B n))
    (hT_out : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
      ¬ P_tag.InSliceUpTo (n + 1) ξ →
      ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
        val G (apply (T n) (ZFSet.pair r ξ)) = val G (B n))
    (hT_step : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
      P_tag.InSliceUpTo (n + 1) ξ →
      ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
        val G (apply (T (n + 1)) (ZFSet.pair r ξ)) =
          val ((normConjEmbed (S.emb n 1)).preimage G) (apply (T n) (ZFSet.pair r ξ))) :
    ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (T (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (T n) (apply u δ)) := by
  intro n k a ha u hu hp hδu a' u' hemb G hG
  cases k with
  | zero =>
    have heq := (ZFSet.pair_inj.mp (hemb.symm.trans (S'.apply_emb_zero n hp))).2
    subst heq
    have hpre : (S.emb n 0).preimage G = G := by
      ext p; constructor
      · rintro ⟨hp', hm⟩; rwa [S.apply_emb_zero n hp'] at hm
      · intro hp'; exact ⟨hG.subset hp', by rwa [S.apply_emb_zero n (hG.subset hp')]⟩
    rw [hpre]; rfl
  | succ k =>
    have h1 := S'.apply_emb_succ n k hp
    rw [apply_remapGraph P_tag S'.kinds_mem (n + 1) (S'.iters n) (S'.iters (n + (k + 1)))
      (padRightEmbedLift s c n (k + 1)) ha hu] at h1
    have hu' : u' = remapCondAt P_tag S'.kinds (n + 1) u :=
      (ZFSet.pair_inj.mp (hemb.symm.trans h1)).2
    subst hu'
    have hborel_self : apply S'.kinds δ = CoordKind.borel.toZF :=
      hkinds ▸ RemapStageData.apply_insert_kind_self hkind_fn .borel
    have happ : apply (remapCondAt P_tag S'.kinds (n + 1) u) δ =
        remapEntryAt P_tag S'.kinds (n + 1) δ (apply u δ) :=
      apply_remapCondAt P_tag S'.kinds (n + 1) (mem_pool.mp hu).fn hδu
    have he_mem : apply u δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
        (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    let embN : ∀ m r, CompleteEmbedding (normPoset (S.iters m).poset)
        (normPoset (S.iters (m + r)).poset) := fun m r ↦ normConjEmbed (S.emb m r)
    have hemb0 : ∀ m, ∀ p ∈ (normPoset (S.iters m).poset).P,
        apply (embN m 0).fn p = p := fun m p hp' ↦ by
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp'
      rw [apply_normConjEmbed (S.emb m 0) hq, S.apply_emb_zero m hq]
    have hcomm : ∀ m r t, ∀ p ∈ (normPoset (S.iters m).poset).P,
        apply (embN m (r + t)).fn p =
          apply (embN (m + r) t).fn (apply (embN m r).fn p) := fun m r t p hp' ↦ by
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp'
      rw [apply_normConjEmbed (S.emb m (r + t)) hq,
          apply_normConjEmbed (S.emb m r) hq,
          apply_normConjEmbed (S.emb (m + r) t) ((S.emb m r).apply_mem_P hq)]
      have hone : ∀ x y, x = y → (S.iters x).poset.one = (S.iters y).poset.one := by
        rintro x _ rfl; rfl
      rw [hone (m + (r + t)) (m + r + t) (Nat.add_assoc m r t).symm]
      exact congrArg (normElem _) (S.emb_comm m r t hq)
    rw [happ]
    have h := borel_eval_remap_eq_succ P_tag hborel_self embN hemb0 hcomm
      hT_base hT_out hT_step n (k + 1) he_mem
      (normFilter (S.iters (n + (k + 1))).poset G) (normFilter_generic hG)
    rwa [preimage_normConjEmbed (S.emb n (k + 1)) hG] at h

set_option linter.longDeclaration false in
/-- Reduction of `hloc_cone` (`LocalizesIn (widths M) (Bound M) W₀ W₁`) to
`LocalizesIn (widths M) (Bound M) M W₁` via finite-section injection pullback
in `W₀`. -/
theorem localizesIn_of_base_localizes {M W₀ W₁ : Set ZFSet.{u}}
    [TransitiveModel M] [TransitiveModel W₀] [TransitiveModel W₁]
    (hMW₀ : M ⊆ W₀) (hW₀W₁ : W₀ ⊆ W₁)
    (hloc : LocalizesIn (widths M) (Bound M) M W₁) :
    LocalizesIn (widths M) (Bound M) W₀ W₁ := by
  intro d γ hd hg h1 hw X hX F hF hFX hFb f hf hff hfF
  obtain ⟨b, hb, hFn⟩ := hFb
  obtain ⟨⟨β, hβW⟩, hbt⟩ := hb
  have hβM : β ∈ M := hβW.mem
  have hβf : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} β := hβW.func
  have hβv : ∀ k, apply β (zfNat k) = zfNat (b k) := fun k ↦
    apply_eq_of_mem (isFunction_of_isFunc hβW.func) (hβW.val k)
  have hωM : ZFSet.omega.{u} ∈ M := omega_mem
  have hωW₀ : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hFb_M : ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
      z = ZFSet.pair k i ∧ i ∈ apply β k) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∈ M := by
    have _ := hβM; exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem hωM hωM)
  have hFb_sub : ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
      z = ZFSet.pair k i ∧ i ∈ apply β k) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ⊆
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := ZFSet.sep_subset
  have hFb_bd : BoundedIn (Bound M)
      (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
        z = ZFSet.pair k i ∧ i ∈ apply β k) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) := by
    refine ⟨b, ⟨⟨β, hβW⟩, hbt⟩, fun k ↦ ?_⟩
    have hsub : PartitionForcing.slice (ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega.{u},
        ∃ i ∈ ZFSet.omega.{u}, z = ZFSet.pair m i ∧ i ∈ apply β m)
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) k ⊆
        { i | i ∈ zfNat (b k) } := by
      intro i hi
      obtain ⟨_, m, _, i', _, he, him⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [hβv k] at him
    exact (Set.encard_le_encard hsub).trans (by
      have heq : ({ i : ZFSet.{u} | i ∈ zfNat (b k) }) =
          (fun j : Fin (b k) ↦ zfNat j.val) '' Set.univ := by
        ext i; simp only [Set.mem_ofPred_eq, Set.mem_image, Set.mem_univ, true_and]
        exact ⟨fun hi ↦ let ⟨j, hj⟩ := index_cases hi; ⟨j, hj.symm⟩,
               fun ⟨j, hj⟩ ↦ hj ▸ index_mem j⟩
      rw [heq]
      calc ((fun j : Fin (b k) ↦ zfNat j.val) '' Set.univ).encard
          ≤ (Set.univ : Set (Fin (b k))).encard := Set.encard_image_le _ _
        _ = (b k : ℕ∞) := by simp)
  -- For each `k ∈ ω`, `slice F k` is finite of size ≤ `b k`, so `W₀` has a family
  -- of injections `π_k : slice F k ↪ zfNat (b k)`.
  have hXW₀ : X ∈ W₀ := hMW₀ hX
  have hβW₀ : β ∈ W₀ := hMW₀ hβM
  have hex_inj : ∀ k ∈ ZFSet.omega.{u},
      ∃ e ∈ powersetIn W₀ (ZFSet.prod X ZFSet.omega.{u}),
        IsInjection (ZFSet.sep (fun x ↦ ZFSet.pair k x ∈ F) X) (apply β k) e := by
    intro k hk
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    have hfin : (PartitionForcing.slice F m).Finite :=
      Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hFn m))
    have hcard : hfin.toFinset.card ≤ b m := by
      have hc := hFn m
      rw [← hfin.coe_toFinset, Set.encard_coe_eq_coe_finsetCard] at hc
      exact_mod_cast hc
    let equiv := hfin.toFinset.equivFin
    let g := ZFSet.pairSep (fun x i ↦
      ∃ hx : x ∈ PartitionForcing.slice F m, i = zfNat (equiv ⟨x, hfin.mem_toFinset.mpr hx⟩).val)
      (ZFSet.sep (fun x ↦ ZFSet.pair (zfNat m) x ∈ F) X) (apply β (zfNat m))
    have hgm : g ∈ W₀ := by
      let S_m := ZFSet.sep (fun x ↦ ZFSet.pair (zfNat m) x ∈ F) X
      have hSm : S_m ∈ W₀ := by
        have _ := TransitiveModel.trans hωW₀ hk
        exact sep_mem_of_definable (by zfdef) hXW₀
      have hbm : apply β (zfNat m) ∈ W₀ := apply_mem hβW₀ (TransitiveModel.trans hωW₀ hk)
      have hgf : ZFSet.IsFunc S_m (apply β (zfNat m)) g := ⟨Filling.pairSep_subset, fun x hx ↦ by
        have hxs : x ∈ PartitionForcing.slice F m := (ZFSet.mem_sep.mp hx).2
        have hi : zfNat (equiv ⟨x, hfin.mem_toFinset.mpr hxs⟩).val ∈ apply β (zfNat m) := by
          rw [hβv m]
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (equiv ⟨x, hfin.mem_toFinset.mpr hxs⟩).isLt hcard)
        exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hx, hi, hxs, rfl⟩,
          fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.2⟩⟩
      have _ := hSm; have _ := hbm
      have hfin_g : ({ z : ZFSet.{u} | z ∈ g }).Finite := by
        have heq : { z : ZFSet.{u} | z ∈ g } =
            (fun x : hfin.toFinset ↦ ZFSet.pair x.val (zfNat (equiv x).val)) '' Set.univ := by
          ext z; simp only [Set.mem_ofPred_eq, Set.mem_image, Set.mem_univ, true_and]
          constructor
          · intro hz
            obtain ⟨x, hx, i, _, rfl, hxs, rfl⟩ := ZFSet.mem_pairSep.mp hz
            exact ⟨⟨x, hfin.mem_toFinset.mpr hxs⟩, rfl⟩
          · rintro ⟨⟨x, hx⟩, rfl⟩
            have hxs := hfin.mem_toFinset.mp hx
            have hxX : x ∈ X := (ZFSet.pair_mem_prod.mp (hFX hxs)).2
            have hi : zfNat (equiv ⟨x, hx⟩).val ∈ apply β (zfNat m) := by
              rw [hβv m]
              exact zfNat_mem_iff.mpr (lt_of_lt_of_le (equiv ⟨x, hx⟩).isLt hcard)
            exact Filling.pair_mem_pairSep.mpr
              ⟨ZFSet.mem_sep.mpr ⟨hxX, hxs⟩, hi, hxs, rfl⟩
        rw [heq]; exact Set.finite_univ.image _
      obtain ⟨g', hg'm, hg'eq⟩ := PartitionForcing.finite_mem (V := W₀) hfin_g fun z hz ↦ by
        obtain ⟨x, hx, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
        exact pair_mem (TransitiveModel.trans hSm hx) (TransitiveModel.trans hbm hi)
      exact (ZFSet.ext fun z ↦ (hg'eq z).symm) ▸ hg'm
    have hgf : ZFSet.IsFunc (ZFSet.sep (fun x ↦ ZFSet.pair (zfNat m) x ∈ F) X)
        (apply β (zfNat m)) g := ⟨Filling.pairSep_subset, fun x hx ↦ by
      have hxs : x ∈ PartitionForcing.slice F m := (ZFSet.mem_sep.mp hx).2
      have hi : zfNat (equiv ⟨x, hfin.mem_toFinset.mpr hxs⟩).val ∈ apply β (zfNat m) := by
        rw [hβv m]
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (equiv ⟨x, hfin.mem_toFinset.mpr hxs⟩).isLt hcard)
      exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hx, hi, hxs, rfl⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.2⟩⟩
    have hginj : IsInjection (ZFSet.sep (fun x ↦ ZFSet.pair (zfNat m) x ∈ F) X)
        (apply β (zfNat m)) g := ⟨hgf, fun x₁ _ x₂ _ i _ h1 h2 ↦ by
      obtain ⟨_, _, _, _, e1, hs1, hi1⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨_, _, _, _, e2, hs2, hi2⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      have heq := zfNat_injective (hi1.symm.trans hi2)
      have := equiv.injective (Fin.ext heq)
      exact congrArg Subtype.val this⟩
    refine ⟨g, (mem_powersetIn (prod_mem hXW₀ hωW₀)).mpr ⟨hgm, fun z hz ↦ ?_⟩, hginj⟩
    obtain ⟨x, hx, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    refine ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hx).1, ?_⟩
    rw [hβv m] at hi
    exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega (b m)) hi
  have hdef_sel : Definable2 W₀ fun k e ↦
      e ∈ powersetIn W₀ (ZFSet.prod X ZFSet.omega.{u}) ∧
      IsInjection (ZFSet.sep (fun x ↦ ZFSet.pair k x ∈ F) X) (apply β k) e := by
    have _ := hXW₀; have _ := hβW₀; have _ := hF; have _ := hωW₀
    have _ : powersetIn W₀ (ZFSet.prod X ZFSet.omega.{u}) ∈ W₀ :=
      powersetIn_mem (prod_mem hXW₀ hωW₀)
    have h1 : Definable2 W₀ fun k e ↦
        e ∈ powersetIn W₀ (ZFSet.prod X ZFSet.omega.{u}) ∧
        (∀ z ∈ e, ∃ x ∈ X, ZFSet.pair k x ∈ F ∧ ∃ i ∈ apply β k, z = ZFSet.pair x i) ∧
        (∀ x ∈ X, ZFSet.pair k x ∈ F → ∃ i ∈ apply β k, ZFSet.pair x i ∈ e ∧
          ∀ i' ∈ apply β k, ZFSet.pair x i' ∈ e → i' = i) ∧
        (∀ x₁ ∈ X, ZFSet.pair k x₁ ∈ F → ∀ x₂ ∈ X, ZFSet.pair k x₂ ∈ F →
          ∀ i ∈ apply β k, ZFSet.pair x₁ i ∈ e → ZFSet.pair x₂ i ∈ e → x₁ = x₂) := by
      zfdef [def_app, app_mem]
    refine h1.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨hsub, htot, hinj⟩
      refine ⟨⟨fun z hz ↦ by
          obtain ⟨x, hx, hkx, i, hi, rfl⟩ := hsub z hz
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hx, hkx⟩, hi⟩,
        fun x hx ↦ by
          obtain ⟨hxX, hkx⟩ := ZFSet.mem_sep.mp hx
          obtain ⟨i, hi, hp, hu⟩ := htot x hxX hkx
          exact ⟨i, hp, fun i' hp' ↦ by
            obtain ⟨_, _, _, i'', hi'', he⟩ := hsub _ hp'
            exact hu i' ((ZFSet.pair_inj.mp he).2 ▸ hi'') hp'⟩⟩,
        fun x₁ h1 x₂ h2 i hi hp₁ hp₂ ↦
          hinj x₁ (ZFSet.mem_sep.mp h1).1 (ZFSet.mem_sep.mp h1).2
            x₂ (ZFSet.mem_sep.mp h2).1 (ZFSet.mem_sep.mp h2).2 i hi hp₁ hp₂⟩
    · rintro ⟨hf, hinj⟩
      refine ⟨fun z hz ↦ by
          obtain ⟨x, hx, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
          exact ⟨x, (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2, i, hi, rfl⟩,
        fun x hxX hkx ↦ by
          obtain ⟨i, hp, hu⟩ := hf.2 x (ZFSet.mem_sep.mpr ⟨hxX, hkx⟩)
          exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2, hp, fun i' _ hp' ↦ hu i' hp'⟩,
        fun x₁ hx₁ hkx₁ x₂ hx₂ hkx₂ i hi hp₁ hp₂ ↦
          hinj x₁ (ZFSet.mem_sep.mpr ⟨hx₁, hkx₁⟩)
            x₂ (ZFSet.mem_sep.mpr ⟨hx₂, hkx₂⟩) i hi hp₁ hp₂⟩
  obtain ⟨π, hπM, hπF, hπS⟩ := exists_selector_of_definable hωW₀
    (powersetIn_mem (prod_mem hXW₀ hωW₀)) hdef_sel
    fun k hk ↦ let ⟨e, he, hi⟩ := hex_inj k hk; ⟨e, he, he, hi⟩
  -- Compose `f ∈ W₁` with `π` to obtain `h : ω → ω` in `W₁` below `Fb_M ∈ M`.
  let h := ZFSet.pairSep (fun k i ↦ ∃ x ∈ X, ZFSet.pair k x ∈ f ∧ ZFSet.pair x i ∈ apply π k)
    ZFSet.omega.{u} ZFSet.omega.{u}
  have hhm : h ∈ W₁ := by
    have _ := hf; have _ := hW₀W₁ hπM; have _ := hW₀W₁ hXW₀
    exact pairSep_mem (by zfdef [def_app, app_mem]) omega_mem omega_mem
  have hhf : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} h := by
    refine ⟨Filling.pairSep_subset, fun k hk ↦ ?_⟩
    obtain ⟨x, hkx, _⟩ := hff.2 k hk
    have hxX : x ∈ X := (ZFSet.pair_mem_prod.mp (hff.1 hkx)).2
    have hkxF : ZFSet.pair k x ∈ F := hfF hkx
    obtain ⟨i, hxi, hiu⟩ := (hπS k hk).2.1.2 x (ZFSet.mem_sep.mpr ⟨hxX, hkxF⟩)
    have hiω : i ∈ ZFSet.omega.{u} := by
      have hib := (ZFSet.pair_mem_prod.mp ((hπS k hk).2.1.1 hxi)).2
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      rw [hβv m] at hib
      exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega (b m)) hib
    refine ⟨i, Filling.pair_mem_pairSep.mpr ⟨hk, hiω, x, hxX, hkx, hxi⟩, fun i' hi' ↦ ?_⟩
    obtain ⟨_, _, x', _, hkx', hxi'⟩ := Filling.pair_mem_pairSep.mp hi'
    have hxx : x' = x := (hff.2 k hk).unique hkx' hkx
    exact hiu i' (hxx ▸ hxi')
  have hhsub : h ⊆ ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
      z = ZFSet.pair k i ∧ i ∈ apply β k) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := by
    intro z hz
    obtain ⟨k, hk, i, hi, rfl, x, _, _, hxi⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hi⟩, k, hk, i, hi, rfl,
      (ZFSet.pair_mem_prod.mp ((hπS k hk).2.1.1 hxi)).2⟩
  obtain ⟨S₀, hS₀, hhS₀⟩ := hloc d γ hd hg h1 hw ZFSet.omega.{u} hωM _ hFb_M hFb_sub hFb_bd
    h hhm hhf hhsub
  -- Pull back `S₀` along `π` in `W₀`.
  let S := ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ x ∈ X, z = ZFSet.pair k x ∧
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair x i ∈ apply π k ∧ ZFSet.pair k i ∈ S₀) F
  have hSm : S ∈ W₀ := by
    have _ := hMW₀ hS₀.mem; have _ := hπM; have _ := hXW₀; have _ := hωW₀
    exact sep_mem_of_definable (by zfdef [def_app, app_mem]) hF
  refine ⟨S, ⟨hSm, fun z hz ↦ hFX (ZFSet.sep_subset hz), fun k ↦ ?_⟩, fun z hz ↦ ?_⟩
  · have hsub : PartitionForcing.slice S k ⊆
        { x | ∃ i ∈ PartitionForcing.slice S₀ k, ZFSet.pair x i ∈ apply π (zfNat k) } := by
      intro x hx
      obtain ⟨_, w, _, x', _, he, i, _, hxi, hki⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨hw, rfl⟩ := ZFSet.pair_inj.mp he
      subst hw
      exact ⟨i, hki, hxi⟩
    have hcard_le : (PartitionForcing.slice S k).encard ≤
        (PartitionForcing.slice S₀ k).encard := by
      classical
      have hfn : ∀ x ∈ PartitionForcing.slice S k,
          ∃ i ∈ PartitionForcing.slice S₀ k, ZFSet.pair x i ∈ apply π (zfNat k) :=
        fun x hx ↦ hsub hx
      let φ : ZFSet.{u} → ZFSet.{u} := fun x ↦
        if hx : x ∈ PartitionForcing.slice S k then (hfn x hx).choose else ∅
      have hmap : φ '' (PartitionForcing.slice S k) ⊆ PartitionForcing.slice S₀ k := by
        rintro _ ⟨x, hx, rfl⟩
        simp only [φ, dite_eq_left hx]
        exact (hfn x hx).choose_spec.1
      have hinj_φ : Set.InjOn φ (PartitionForcing.slice S k) := by
        intro x₁ hx₁ x₂ hx₂ heq
        simp only [φ, dite_eq_left hx₁, dite_eq_left hx₂] at heq
        have h1 := (hfn x₁ hx₁).choose_spec.2
        have h2 := heq ▸ (hfn x₂ hx₂).choose_spec.2
        have hkw := zfNat_mem_omega k
        have hs1 := (ZFSet.pair_mem_prod.mp ((hπS _ hkw).2.1.1 h1)).1
        have hs2 := (ZFSet.pair_mem_prod.mp ((hπS _ hkw).2.1.1 h2)).1
        have hi1 := (ZFSet.pair_mem_prod.mp ((hπS _ hkw).2.1.1 h1)).2
        exact (hπS _ hkw).2.2 x₁ hs1 x₂ hs2 _ hi1 h1 h2
      rw [← hinj_φ.encard_image]
      exact Set.encard_le_encard hmap
    exact hcard_le.trans (hS₀.bound k)
  · obtain ⟨k, hk, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    have hkxF : ZFSet.pair k x ∈ F := hfF hz
    obtain ⟨i, hxi, _⟩ := (hπS k hk).2.1.2 x (ZFSet.mem_sep.mpr ⟨hx, hkxF⟩)
    have hiω : i ∈ ZFSet.omega.{u} := by
      have hib := (ZFSet.pair_mem_prod.mp ((hπS k hk).2.1.1 hxi)).2
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      rw [hβv m] at hib
      exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega (b m)) hib
    exact ZFSet.mem_sep.mpr ⟨hkxF, k, hk, x, hx, rfl, i, hiω, hxi,
      hhS₀ (Filling.pair_mem_pairSep.mpr ⟨hk, hiω, x, hx, hz, hxi⟩)⟩

/-- Convert `case2_kills_tree_strong` directly into `TreeKilled` for
`WideFinalEndpoints` / `WidePackConcreteEndpoints`. -/
theorem treeKilled_of_case2_borel {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] {M : CTM.{u}}
    {X m B_c Ω π_t : ZFSet.{u}} {G : Set ZFSet.{u}}
    {hx : X ∈ M.carrier} {hm : m ∈ M.carrier}
    {hp : Positive M.carrier X m (tuples M.carrier X m)}
    {hB : B_c ∈ positives M.carrier X m}
    (hMV : M.carrier = V) (hVW : V ⊆ W)
    (H : CaptureBranch.Tall M.carrier Ω π_t)
    (hforce : ∀ G', ∀ hG' : IsGeneric (positiveOrder hx hm hp) G', B_c ∈ G' →
      ¬ HasCCC (M.extend _ hG').carrier (H.poset.lift (subset_genericExtension _ hG'.one_mem)))
    (hG : IsGeneric (restrictBelow hx hm hB) G)
    (hW : (M.extend _ hG).carrier ⊆ W)
    (hoW : aleph1In W = aleph1In (M.extend _ hG).carrier)
    (hoM : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier)
    (hΩeq : Ω = aleph1In M.carrier) (hπeq : π_t = CaptureBranch.decode M.carrier Ω X) :
    TreeKilled V W X := by
  subst hMV
  exact treeKilled_of_case2_strong hVW
    (case2_kills_tree_strong H hforce hG hW hoW hoM hΩeq hπeq)

/-! ### 4. Concrete Case 2 step builder wrapping `IndExtState.step_borel` -/

/-- Complete Case 2 step builder wrapping `IndExtState.step_borel`, discharging
`hpow_P0'`, `hmp_prev`, `hemb_fst`, and `hval_emb`, parameterized over the two
upstream interface gaps:
- `hB_eval` (not yet exported by `BorelTableRO.build_borel_table_seq_ro`),
- `hloc_cone` (requires `∀ n, LocalizesIn ... M M[G_n]`, not yet stored in
  `IndExtState`). -/
def build_borel_step_of_inputs
    (T_th : WideThetaChoice s c) {δ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ T_th.θ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (params' : ZFSet.{u}) (hparams' : params' ∈ s.middle.carrier)
    {l : ℕ} (hl : 0 < l)
    {B₀ C_B : ZFSet.{u}} (hCB : IsConeCodeName st.stage l B₀ C_B)
    (hq₀ : coneCond st.stage l C_B ∈ (roPoset (st.stage.iters l).poset).P)
    {B T : ℕ → ZFSet.{u}} (hδ : δ ∈ s.base.κ)
    (hkind_fn : IsFunction st.stage.kinds)
    (hkinds' : S'.kinds =
      insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict st.stage.kinds δ))
    (hres : ∀ n, restrict (S'.books n) δ = restrict (st.stage.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (st.stage.iters n).poset) c.X (zfNat l) (B n) (T n))
    (hB_eval : ∀ n, ∀ Gₙ, ∀ hGₙ : IsGeneric (st.stage.iters n).poset Gₙ,
      let G₀ := (st.stage.emb 0 n).preimage Gₙ
      ∀ u ∈ tuples (s.middle.extend (st.stage.iters n).poset hGₙ).carrier c.X (zfNat l),
        u ∈ val (normFilter (st.stage.iters n).poset Gₙ) (B n) ↔
          evalCodeOn (s.middle.extend (st.stage.iters n).poset hGₙ).carrier l
            (val (normFilter (st.stage.iters 0).poset G₀) C_B) u)
    (hT_base : ∀ n, ∀ r ∈ aleph1In s.middle.carrier,
      ∀ G, IsGeneric (normPoset (st.stage.iters n).poset) G →
        val G (apply (T n) (ZFSet.pair r P_tag.baseTag)) = val G (B n))
    (hT_out : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
      ¬ P_tag.InSliceUpTo (n + 1) ξ →
      ∀ G, IsGeneric (normPoset (st.stage.iters n).poset) G →
        val G (apply (T n) (ZFSet.pair r ξ)) = val G (B n))
    (hT_step : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
      P_tag.InSliceUpTo (n + 1) ξ →
      ∀ G, IsGeneric (normPoset (st.stage.iters (n + 1)).poset) G →
        val G (apply (T (n + 1)) (ZFSet.pair r ξ)) =
          val ((normConjEmbed (st.stage.emb n 1)).preimage G) (apply (T n) (ZFSet.pair r ξ)))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (st.stage.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (st.stage.iters n).poset).P
            (normPoset (st.stage.iters n).poset).le (T n) true)
    (hloc_all : ∀ G', ∀ _hG' : IsGeneric (S'.iters 0).poset G',
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
        s.middle.carrier (s.middle.extend (S'.iters 0).poset _hG').carrier)
    (hEmbN' : ∀ (gm : GoodCutModel s T_th.θ), ModelParams S' params' gm →
      ∀ n k, (S'.emb n k).fn ∈ gm.middleSubmodel) :
    BorelStepResult st where
  next := st.step_borel S' params' hparams' (borel_step_hpow_P0 T_th S') hl hCB hq₀ hδ hres tbl
    hB_eval htest_iff
    (borel_step_hemb_fst st.stage S' hkinds' hkind_fn)
    (borel_step_hval_emb st.stage S' hkinds' hkind_fn hT_base hT_out hT_step)
    (fun G' hG' hG hK ↦ by
      obtain ⟨_, _, heq⟩ := pair_borel_extension hδ hres tbl htest_iff 0 hG'
      exact localizesIn_of_base_localizes
        (subset_genericExtension _ (normFilter_generic hG).one_mem)
        (subset_genericExtension _ hK.one_mem)
        (cast_localizesIn_ies heq (hloc_all G' hG')))
    (borel_step_hmp_prev S' params' hEmbN')
  hkinds := hkinds'
  hres := hres

end TopologyByExample.Forcing.CaptureWideModels
