/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeDone
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeRo
public import TopologyByExample.Forcing.FreePoints.FamilyNames

/-!
# Case 1 Souslin-tree (`S`) `HasIndExt` assembly and `π`-name extraction

Bundles the two remaining pieces before `IndExtTreeTower.lean`:

1. `exists_tree_pi_name`: from a `CaptureBranch.TreeName (normPoset P) U`,
   constructs a direct nice `(roPoset P)`-name `π_name ∈ M.carrier` such that
   in every `P`-generic extension `val (roFilter P G) π_name` is a
   `CaptureTheta.LevelData` matching `down (apply (val (normFilter P G) U) Ω)`
   at all `α ⊆ β` in `Ω = aleph1In M.carrier`.
2. `hasIndExt_tree_step`: combines `IndExtTreeDone.indGenAt_tree_step` and
   `IndExtTreeDone.elemExtAt_tree_step` over a shared countable forbidden set
   `V₀ ⊆ c.X`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition

/-! ### 1. Direct nice `(roPoset P)`-name for `LevelData` of `apply (val G U) Ω` -/

/-- Ordered-pair forcing name `⟨σ, τ⟩̇` using `upairName`. -/
def opairName (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  upairName one (upairName one σ σ) (upairName one σ τ)

/-- `opairName` stays in any transitive model. -/
theorem opairName_mem {V : Set ZFSet.{u}} [TransitiveModel V] {one σ τ : ZFSet.{u}}
    (h1 : one ∈ V) (hσ : σ ∈ V) (hτ : τ ∈ V) : opairName one σ τ ∈ V := by
  have hm : ∀ a b, a ∈ V → b ∈ V → upairName one a b ∈ V := fun a b ha hb ↦ by
    change ({ZFSet.pair a one, ZFSet.pair b one} : ZFSet.{u}) ∈ V
    exact insert_mem (pair_mem ha h1) (singleton_mem (pair_mem hb h1))
  exact hm _ _ (hm _ _ hσ hσ) (hm _ _ hσ hτ)

/-- `opairName` is a valid `P`-name. -/
theorem isName_opairName {P one σ τ : ZFSet.{u}} (h1 : one ∈ P)
    (hσ : IsName P σ) (hτ : IsName P τ) : IsName P (opairName one σ τ) :=
  isName_upairName h1 (isName_upairName h1 hσ hσ) (isName_upairName h1 hσ hτ)

/-- Interpretation of `opairName`. -/
theorem val_opairName {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (h1 : one ∈ G) :
    val G (opairName one σ τ) = ZFSet.pair (val G σ) (val G τ) := by
  rw [opairName, val_upairName h1, val_upairName h1, val_upairName h1]
  ext z; simp [ZFSet.pair]

/-- Unfold `z ∈ apply U x` as `∃ y, (x, y) ∈ U ∧ z ∈ y`. -/
private theorem mem_apply_iff_exists {U x z : ZFSet.{u}} :
    z ∈ apply U x ↔ ∃ y, ZFSet.pair x y ∈ U ∧ z ∈ y := by
  unfold apply
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hzy⟩
    exact ⟨y, (ZFSet.mem_sep.mp hy).2, hzy⟩
  · rintro ⟨y, hxy, hzy⟩
    exact ⟨y, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hxy⟩, hxy⟩, hzy⟩

/-- Helper: `z ∈ apply (apply U Ω) ba ↔ ∃ π f, (Ω, π) ∈ U ∧ (ba, f) ∈ π ∧ z ∈ f`. -/
private theorem mem_apply2_iff_exists {U Ω ba z : ZFSet.{u}} :
    z ∈ apply (apply U Ω) ba ↔ ∃ π f, ZFSet.pair Ω π ∈ U ∧ ZFSet.pair ba f ∈ π ∧ z ∈ f := by
  rw [mem_apply_iff_exists]
  constructor
  · rintro ⟨f, hbf, hzf⟩
    obtain ⟨π, hΩπ, hbfπ⟩ := mem_apply_iff_exists.mp hbf
    exact ⟨π, f, hΩπ, hbfπ, hzf⟩
  · rintro ⟨π, f, hΩπ, hbfπ, hzf⟩
    exact ⟨f, mem_apply_iff_exists.mpr ⟨π, hΩπ, hbfπ⟩, hzf⟩

/-- Helper: definability of `x = check ∅ a` inside `M.carrier`. -/
private theorem def_check_empty_tw {M : CTM.{u}} :
    Definable2 M.carrier fun y x ↦ y = check ∅ x :=
  PartitionPromise.definable_check

/-- `D0F` formula asserting `∃ π f, (ρ 0, π) ∈ ρ 1 ∧ (ρ 2, f) ∈ π ∧ ρ 3 ∈ f`
(free: `0 = Ω, 1 = U, 2 = (β, α), 3 = (l, k)`). -/
private def φ_lk : D0F :=
  D0F.bex 1 (D0F.bex 0 (D0F.bex 0 (
    (D0F.isPair 2 3 0).and
    (D0F.bex 0 (D0F.bex 0 (D0F.bex 0 (
      (D0F.isPair 2 8 0).and (D0F.mem 9 0))))))))

private theorem eval_φ_lk (ρ : ℕ → ZFSet.{u}) :
    φ_lk.eval ρ ↔
      ∃ π f, ZFSet.pair (ρ 0) π ∈ ρ 1 ∧ ZFSet.pair (ρ 2) f ∈ π ∧ ρ 3 ∈ f := by
  simp only [φ_lk, D0F.eval, D0F.eval_isPair, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨p1, hp1, u1, _, π, _, h1, p2, hp2, u2, _, f, _, h2, h3⟩
    exact ⟨π, f, h1 ▸ hp1, h2 ▸ hp2, h3⟩
  · rintro ⟨π, f, h1, h2, h3⟩
    let p1 := ZFSet.pair (ρ 0) π
    let u1 := ({ρ 0, π} : ZFSet.{u})
    let p2 := ZFSet.pair (ρ 2) f
    let u2 := ({ρ 2, f} : ZFSet.{u})
    exact ⟨p1, h1, u1, by simp [p1, u1, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
      π, by simp [u1, ZFSet.mem_insert_iff, ZFSet.mem_singleton], rfl,
      p2, h2, u2, by simp [p2, u2, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
      f, by simp [u2, ZFSet.mem_insert_iff, ZFSet.mem_singleton], rfl, h3⟩

set_option linter.longDeclaration false in
/-- Build a nice `(roPoset P)`-name `π_name ∈ M.carrier` such that in every
`P`-generic extension `val (roFilter P G) π_name` is a `LevelData` agreeing
with `apply (val (normFilter P G) U) (aleph1In M.carrier)` on all pairs `(β, α)`
with `α ⊆ β`. -/
theorem exists_tree_pi_name {M : CTM.{u}} {P : ForcingPoset M.carrier} {U : ZFSet.{u}}
    (H : CaptureBranch.TreeName (normPoset P) U) :
    ∃ π_name ∈ M.carrier, Name (roPoset P) π_name ∧
      (∀ G, ∀ hG : IsGeneric P G,
        LevelData (M.extend (roPoset P) (ro_generic_of hG).1).carrier
          (aleph1In M.carrier) (val (roFilter P G) π_name)) ∧
      (∀ G, ∀ _hG : IsGeneric P G,
        ∀ β ∈ aleph1In M.carrier, ∀ α ∈ aleph1In M.carrier, α ⊆ β →
          apply (val (roFilter P G) π_name) (ZFSet.pair β α) =
            apply (apply (val (normFilter P G) U) (aleph1In M.carrier)) (ZFSet.pair β α)) := by
  let Q := normPoset P
  let Ω := aleph1In M.carrier
  have h1eq : Q.one = ∅ := normPoset_one P
  have hΩm : Ω ∈ M.carrier := aleph1In_mem
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hUm : U ∈ M.carrier := H.mem
  have hck_def : Definable2 M.carrier fun y x ↦ y = check Q.one x := by
    rw [h1eq]; exact def_check_empty_tw
  let mkEnv (ba lk : ZFSet.{u}) : ℕ → ZFSet.{u} :=
    envCons (check Q.one Ω) (envCons U (envCons (check Q.one ba) (fun _ ↦ check Q.one lk)))
  have hmk_mem : ∀ {ba lk}, ba ∈ M.carrier → lk ∈ M.carrier → ∀ i, mkEnv ba lk i ∈ M.carrier :=
    fun {ba lk} hba hlk i ↦ by
      cases i with
      | zero => exact check_mem Q.one_mem hΩm
      | succ i => cases i with
        | zero => exact hUm
        | succ i => cases i with
          | zero => exact check_mem Q.one_mem hba
          | succ _ => exact check_mem Q.one_mem hlk
  have hmk_name : ∀ ba lk, ∀ i, IsName Q.P (mkEnv ba lk i) := fun ba lk i ↦ by
    cases i with
    | zero => exact isName_check Q.one_mem_P _
    | succ i => cases i with
      | zero => exact H.isName
      | succ i => cases i with
        | zero => exact isName_check Q.one_mem_P _
        | succ _ => exact isName_check Q.one_mem_P _
  have heval_φ : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {β α l k : ZFSet.{u}},
      β ∈ Ω → α ∈ Ω → α ⊆ β → l ∈ ZFSet.omega.{u} → k ∈ ZFSet.omega.{u} →
      (φ_lk.eval (fun i ↦ val G (mkEnv (ZFSet.pair β α) (ZFSet.pair l k) i)) ↔
        ZFSet.pair l k ∈ apply (apply (val G U) Ω) (ZFSet.pair β α)) := by
    intro G hG β α l k _ _ _ _ _
    rw [eval_φ_lk, mem_apply2_iff_exists]
    simp only [mkEnv, envCons_zero, envCons_succ, val_check hG.one_mem]
  -- Definability of `φ_lk.Forces Q x (mkEnv ba lk)` in `M.carrier`.
  have hfd_raw := D0F.definable_forces Q Q.P_mem Q.le_mem Q.one_mem φ_lk
  have hfd : Definable3 M.carrier fun ba lk x ↦ φ_lk.Forces Q x (mkEnv ba lk) := by
    have h1m := Q.one_mem
    have hcΩm : check Q.one Ω ∈ M.carrier := check_mem h1m hΩm
    have hre : DefinablePred M.carrier fun ρ ↦
        φ_lk.Forces Q (ρ (2 + 1 + 1 + 1 + 1))
          (envCons (ρ (0 + 1 + 1 + 1))
            (envCons (ρ (0 + 1 + 1)) (envCons (ρ (0 + 1)) (fun _ ↦ ρ 0)))) :=
      hfd_raw.reindex (fun | 0 => 6 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)
    have h5 : DefinablePred M.carrier fun ρ ↦
        ∃ cΩ ∈ M.carrier, cΩ = check Q.one Ω ∧
        ∃ u ∈ M.carrier, u = U ∧
        ∃ cba ∈ M.carrier, cba = check Q.one (ρ 0) ∧
        ∃ clk ∈ M.carrier, clk = check Q.one (ρ 1) ∧
          φ_lk.Forces Q (ρ 2) (envCons cΩ (envCons u (envCons cba (fun _ ↦ clk)))) := by
      zfdef [hck_def, hre]
    exact h5.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, hf⟩
        dsimp only [mkEnv]; rw [← h1, ← h2, ← h3, ← h4]; exact hf
      · intro hf
        exact ⟨_, hcΩm, rfl, _, hUm, rfl, _, check_mem h1m (hρ 0), rfl,
          _, check_mem h1m (hρ 1), rfl, hf⟩
  let C_lk := dom (check Q.one (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
  have hClk_m : C_lk ∈ M.carrier := dom_mem (check_mem Q.one_mem (prod_mem hωm hωm))
  have hmem_Clk : ∀ c, c ∈ C_lk ↔
      ∃ l ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, c = check Q.one (ZFSet.pair l k) := by
    intro c; rw [mem_dom]; constructor
    · rintro ⟨x, hx⟩
      obtain ⟨lk, hlk, he⟩ := mem_check.mp hx
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
      obtain ⟨l, hl, k, hk, rfl⟩ := ZFSet.mem_prod.mp hlk
      exact ⟨l, hl, k, hk, rfl⟩
    · rintro ⟨l, hl, k, hk, rfl⟩
      exact ⟨Q.one, mem_check.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hl, hk⟩, rfl⟩⟩
  let fiberFn (ba : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.pairSep (fun c x ↦
      ∃ lk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        c = check Q.one lk ∧ φ_lk.Forces Q x (mkEnv ba lk)) C_lk Q.P
  have hfiber_mem : ∀ {ba}, ba ∈ M.carrier → fiberFn ba ∈ M.carrier := fun {_} _ ↦ by
    have _ := prod_mem hωm hωm
    exact pairSep_mem (by zfdef [hck_def, hfd]) hClk_m Q.P_mem
  have hfiber_name : ∀ ba, IsName Q.P (fiberFn ba) := fun ba ↦
    isName_iff.mpr fun z hz ↦ by
      obtain ⟨c, hc, x, hx, he⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
      obtain ⟨l, _, k, _, rfl⟩ := (hmem_Clk c).mp hc
      exact ⟨_, x, he, hx, isName_check Q.one_mem_P _⟩
  have hfiber_val : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {β α : ZFSet.{u}},
      β ∈ Ω → α ∈ Ω → α ⊆ β →
      val G (fiberFn (ZFSet.pair β α)) = apply (apply (val G U) Ω) (ZFSet.pair β α) := by
    intro G hG β α hβ hα hαβ
    have hL := (H.system hG).levels
    have hf := hL.func β hβ α hα hαβ
    have hbam : ZFSet.pair β α ∈ M.carrier :=
      pair_mem (TransitiveModel.trans hΩm hβ) (TransitiveModel.trans hΩm hα)
    ext z; rw [Forcing.mem_val]
    constructor
    · rintro ⟨c, x, hcx, hxG, rfl⟩
      obtain ⟨_, _, lk, hlk, rfl, hfor⟩ := Filling.pair_mem_pairSep.mp hcx
      obtain ⟨l, hl, k, hk, rfl⟩ := ZFSet.mem_prod.mp hlk
      have hlkm : ZFSet.pair l k ∈ M.carrier :=
        pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hk)
      have hev := (D0F.truth_lemma hG φ_lk (hmk_mem hbam hlkm) (hmk_name _ _)).mpr
        ⟨x, hxG, hfor⟩
      rw [val_check hG.one_mem]
      exact (heval_φ hG hβ hα hαβ hl hk).mp hev
    · intro hz
      obtain ⟨l, hl, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      have hlkm : ZFSet.pair l k ∈ M.carrier :=
        pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hk)
      have hev := (heval_φ hG hβ hα hαβ hl hk).mpr hz
      obtain ⟨x, hxG, hfor⟩ :=
        (D0F.truth_lemma hG φ_lk (hmk_mem hbam hlkm) (hmk_name _ _)).mp hev
      refine ⟨check Q.one (ZFSet.pair l k), x,
        Filling.pair_mem_pairSep.mpr
          ⟨(hmem_Clk _).mpr ⟨l, hl, k, hk, rfl⟩, hG.subset hxG,
            ZFSet.pair l k, ZFSet.pair_mem_prod.mpr ⟨hl, hk⟩, rfl, hfor⟩,
        hxG, val_check hG.one_mem _⟩
  let pairs := ZFSet.sep (fun ba ↦ ∃ β ∈ Ω, ∃ α ∈ Ω, α ⊆ β ∧ ba = ZFSet.pair β α)
    (ZFSet.prod Ω Ω)
  have hpairsm : pairs ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hΩm hΩm)
  have hdef_pair : Definable2 M.carrier fun ba σ ↦
      σ = opairName Q.one (check Q.one ba) (fiberFn ba) := by
    have hdef_fib : Definable2 M.carrier fun ba fib ↦ fib = fiberFn ba := by
      have _ := prod_mem hωm hωm; have _ := Q.P_mem
      have hd : Definable2 M.carrier fun ba fib ↦ ∀ z ∈ M.carrier, z ∈ fib ↔
          ∃ c ∈ C_lk, ∃ x ∈ Q.P, z = ZFSet.pair c x ∧
          ∃ lk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
            c = check Q.one lk ∧ φ_lk.Forces Q x (mkEnv ba lk) := by
        zfdef [hck_def, hfd]
      exact hd.of_iff fun ρ hρ ↦ by
        have hm := hfiber_mem (hρ 0)
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M.carrier
          · exact (hall z hz).trans (ZFSet.mem_pairSep).symm
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hm h)).elim⟩
        · intro he z _; rw [he]; exact ZFSet.mem_pairSep
    have h1m := Q.one_mem
    have hup : Definable3 M.carrier fun a b u ↦ u = upairName Q.one a b := by
      have hd : Definable3 M.carrier fun a b u ↦ ∀ z ∈ M.carrier,
          z ∈ u ↔ z = ZFSet.pair a Q.one ∨ z = ZFSet.pair b Q.one := by zfdef
      exact hd.of_iff fun ρ hρ ↦ by
        have hm : upairName Q.one (ρ 0) (ρ 1) ∈ M.carrier := by
          change ({ZFSet.pair (ρ 0) Q.one, ZFSet.pair (ρ 1) Q.one} : ZFSet.{u}) ∈ M.carrier
          exact insert_mem (pair_mem (hρ 0) h1m) (singleton_mem (pair_mem (hρ 1) h1m))
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M.carrier
          · exact (hall z hz).trans (ZFSet.mem_pair).symm
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 2) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hm h)).elim⟩
        · intro he z _; rw [he]; exact ZFSet.mem_pair
    have hd : Definable2 M.carrier fun ba σ ↦
        ∃ c ∈ M.carrier, c = check Q.one ba ∧
        ∃ fib ∈ M.carrier, fib = fiberFn ba ∧
        ∃ u1 ∈ M.carrier, u1 = upairName Q.one c c ∧
        ∃ u2 ∈ M.carrier, u2 = upairName Q.one c fib ∧
        σ = upairName Q.one u1 u2 := by zfdef [hck_def, hdef_fib, hup]
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, h5⟩ ↦ by
          change ρ 1 = opairName Q.one (check Q.one (ρ 0)) (fiberFn (ρ 0))
          rw [opairName, h5, h3, h4, h1, h2],
       fun h ↦ ⟨_, check_mem h1m (hρ 0), rfl, _, hfiber_mem (hρ 0), rfl,
         _, insert_mem (pair_mem (check_mem h1m (hρ 0)) h1m)
           (singleton_mem (pair_mem (check_mem h1m (hρ 0)) h1m)), rfl,
         _, insert_mem (pair_mem (check_mem h1m (hρ 0)) h1m)
           (singleton_mem (pair_mem (hfiber_mem (hρ 0)) h1m)), rfl, h⟩⟩
  let ck_ba := dom (check Q.one (ZFSet.prod Ω Ω))
  have hckba_m : ck_ba ∈ M.carrier := dom_mem (check_mem Q.one_mem (prod_mem hΩm hΩm))
  let F_sup := powersetIn M.carrier (ZFSet.prod C_lk Q.P)
  have hFsup_m : F_sup ∈ M.carrier := powersetIn_mem (prod_mem hClk_m Q.P_mem)
  let U1_sup := powersetIn M.carrier (ZFSet.prod (ck_ba ∪ F_sup) {Q.one})
  have hU1sup_m : U1_sup ∈ M.carrier :=
    powersetIn_mem (prod_mem (union_mem hckba_m hFsup_m) (singleton_mem Q.one_mem))
  let OP_sup := powersetIn M.carrier (ZFSet.prod U1_sup {Q.one})
  have hOPsup_m : OP_sup ∈ M.carrier := powersetIn_mem (prod_mem hU1sup_m (singleton_mem Q.one_mem))
  have hmem_OPsup : ∀ {ba}, ba ∈ pairs →
      opairName Q.one (check Q.one ba) (fiberFn ba) ∈ OP_sup := by
    intro ba hba
    have hbam : ba ∈ M.carrier := TransitiveModel.trans hpairsm hba
    have hbaP : ba ∈ ZFSet.prod Ω Ω := ZFSet.sep_subset hba
    have hcba_in : check Q.one ba ∈ ck_ba :=
      mem_dom.mpr ⟨Q.one, mem_check.mpr ⟨ba, hbaP, rfl⟩⟩
    have hfib_in : fiberFn ba ∈ F_sup :=
      (mem_powersetIn (prod_mem hClk_m Q.P_mem)).mpr ⟨hfiber_mem hbam, Filling.pairSep_subset⟩
    have hu1_in : upairName Q.one (check Q.one ba) (check Q.one ba) ∈ U1_sup :=
      (mem_powersetIn (prod_mem (union_mem hckba_m hFsup_m) (singleton_mem Q.one_mem))).mpr
        ⟨insert_mem (pair_mem (check_mem Q.one_mem hbam) Q.one_mem)
            (singleton_mem (pair_mem (check_mem Q.one_mem hbam) Q.one_mem)),
         fun z hz ↦ by
           rcases ZFSet.mem_pair.mp hz with rfl | rfl <;>
             exact ZFSet.pair_mem_prod.mpr
               ⟨ZFSet.mem_union.mpr (.inl hcba_in), ZFSet.mem_singleton.mpr rfl⟩⟩
    have hu2_in : upairName Q.one (check Q.one ba) (fiberFn ba) ∈ U1_sup :=
      (mem_powersetIn (prod_mem (union_mem hckba_m hFsup_m) (singleton_mem Q.one_mem))).mpr
        ⟨insert_mem (pair_mem (check_mem Q.one_mem hbam) Q.one_mem)
            (singleton_mem (pair_mem (hfiber_mem hbam) Q.one_mem)),
         fun z hz ↦ by
           rcases ZFSet.mem_pair.mp hz with rfl | rfl
           · exact ZFSet.pair_mem_prod.mpr
               ⟨ZFSet.mem_union.mpr (.inl hcba_in), ZFSet.mem_singleton.mpr rfl⟩
           · exact ZFSet.pair_mem_prod.mpr
               ⟨ZFSet.mem_union.mpr (.inr hfib_in), ZFSet.mem_singleton.mpr rfl⟩⟩
    exact (mem_powersetIn (prod_mem hU1sup_m (singleton_mem Q.one_mem))).mpr
      ⟨opairName_mem Q.one_mem (check_mem Q.one_mem hbam) (hfiber_mem hbam),
       fun z hz ↦ by
         rcases ZFSet.mem_pair.mp hz with rfl | rfl
         · exact ZFSet.pair_mem_prod.mpr ⟨hu1_in, ZFSet.mem_singleton.mpr rfl⟩
         · exact ZFSet.pair_mem_prod.mpr ⟨hu2_in, ZFSet.mem_singleton.mpr rfl⟩⟩
  let π_q := ZFSet.pairSep (fun σ x ↦
    x = Q.one ∧ ∃ ba ∈ pairs, σ = opairName Q.one (check Q.one ba) (fiberFn ba)) OP_sup Q.P
  have hπq_m : π_q ∈ M.carrier := by
    have _ := Q.one_mem
    exact pairSep_mem (by zfdef [hdef_pair]) hOPsup_m Q.P_mem
  have hπq_name : IsName Q.P π_q := isName_iff.mpr fun z hz ↦ by
    obtain ⟨σ, _, x, hx, he⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
    obtain ⟨_, _, _, ba, _, rfl⟩ := Filling.pair_mem_pairSep.mp (he ▸ hz)
    exact ⟨_, x, he, hx, isName_opairName Q.one_mem_P
      (isName_check Q.one_mem_P _) (hfiber_name ba)⟩
  have hπq_mem_iff : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {z : ZFSet.{u}},
      z ∈ val G π_q ↔ ∃ β ∈ Ω, ∃ α ∈ Ω, α ⊆ β ∧
        z = ZFSet.pair (ZFSet.pair β α) (apply (apply (val G U) Ω) (ZFSet.pair β α)) := by
    intro G hG z; rw [Forcing.mem_val]; constructor
    · rintro ⟨σ, x, hσx, _, rfl⟩
      obtain ⟨_, _, rfl, ba, hba, rfl⟩ := Filling.pair_mem_pairSep.mp hσx
      obtain ⟨_, β, hβ, α, hα, hαβ, rfl⟩ := ZFSet.mem_sep.mp hba
      refine ⟨β, hβ, α, hα, hαβ, ?_⟩
      rw [val_opairName hG.one_mem, val_check hG.one_mem, hfiber_val hG hβ hα hαβ]
    · rintro ⟨β, hβ, α, hα, hαβ, rfl⟩
      have hba : ZFSet.pair β α ∈ pairs :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hα⟩, β, hβ, α, hα, hαβ, rfl⟩
      refine ⟨opairName Q.one (check Q.one (ZFSet.pair β α)) (fiberFn (ZFSet.pair β α)),
        Q.one, Filling.pair_mem_pairSep.mpr ⟨hmem_OPsup hba, Q.one_mem_P, rfl, _, hba, rfl⟩,
        hG.one_mem, ?_⟩
      rw [val_opairName hG.one_mem, val_check hG.one_mem, hfiber_val hG hβ hα hαβ]
  have hπq_fn : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Q G), IsFunction (val G π_q) :=
    fun hG ↦ ⟨fun z hz ↦ by
        obtain ⟨β, _, α, _, _, rfl⟩ := (hπq_mem_iff hG).mp hz; exact ⟨_, _, rfl⟩,
      fun ba f₁ f₂ h₁ h₂ ↦ by
        obtain ⟨β₁, _, α₁, _, _, e1⟩ := (hπq_mem_iff hG).mp h₁
        obtain ⟨β₂, _, α₂, _, _, e2⟩ := (hπq_mem_iff hG).mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp e2
        rw [he]⟩
  have hπq_app : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {β α : ZFSet.{u}},
      β ∈ Ω → α ∈ Ω → α ⊆ β →
      apply (val G π_q) (ZFSet.pair β α) = apply (apply (val G U) Ω) (ZFSet.pair β α) :=
    fun hG β α hβ hα hαβ ↦
      apply_eq_of_mem (hπq_fn hG) ((hπq_mem_iff hG).mpr ⟨β, hβ, α, hα, hαβ, rfl⟩)
  refine ⟨normToRoName P π_q, normToRoName_mem P hπq_m,
    ⟨normToRoName_mem P hπq_m, normToRoName_isName P hπq_name⟩,
    fun G hG ↦ ?_, fun G hG β hβ α hα hαβ ↦ ?_⟩
  · have hGn := normFilter_generic hG
    have hval := val_normToRoName P hG hπq_name
    have hL := (H.system hGn).levels
    have heq_ext : (M.extend (roPoset P) (ro_generic_of hG).1).carrier =
        (M.extend P hG).carrier := (ro_generic_of hG).2
    have heq_n := genericExtension_normFilter_eq hG
    have hmem_ext : val (roFilter P G) (normToRoName P π_q) ∈
        (M.extend (roPoset P) (ro_generic_of hG).1).carrier :=
      ⟨normToRoName P π_q, normToRoName_mem P hπq_m, normToRoName_isName P hπq_name, rfl⟩
    refine ⟨⟨?_, hmem_ext, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
    · left
      have h1c : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → aleph1In W₁ = aleph1In W₂ := by
        intro W₁ W₂ _ _ h; subst h; rfl
      rw [h1c (heq_ext.trans heq_n.symm)]
      exact hL.height.resolve_right (by
        intro he; exact not_isCountableIn_aleph1In
          (he ▸ isCountableIn_singleton (empty_mem M.carrier)))
    · intro β hβ α hα hαβ
      rw [hval, hπq_app hGn hβ hα hαβ]; exact hL.func β hβ α hα hαβ
    · intro β hβ α hα hαβ k hk
      obtain ⟨l, hl, hd⟩ := hL.onto β hβ α hα hαβ k hk
      refine ⟨l, hl, ?_⟩
      change apply (apply (val (roFilter P G) (normToRoName P π_q)) (ZFSet.pair β α)) l = k
      rw [hval, hπq_app hGn hβ hα hαβ]; exact hd
    · intro β hβ l hl
      change apply (apply (val (roFilter P G) (normToRoName P π_q)) (ZFSet.pair β β)) l = l
      rw [hval, hπq_app hGn hβ hβ (fun _ h ↦ h)]; exact hL.refl β hβ l hl
    · intro γ hγ β hβ α hα hαβ hβγ l hl
      change apply (apply (val (roFilter P G) (normToRoName P π_q)) (ZFSet.pair β α))
          (apply (apply (val (roFilter P G) (normToRoName P π_q)) (ZFSet.pair γ β)) l) =
        apply (apply (val (roFilter P G) (normToRoName P π_q)) (ZFSet.pair γ α)) l
      rw [hval, hπq_app hGn hβ hα hαβ, hπq_app hGn hγ hβ hβγ,
        hπq_app hGn hγ hα (hαβ.trans hβγ)]
      exact hL.comp γ hγ β hβ α hα hαβ hβγ l hl
    · rw [hval]; exact hπq_fn hGn
    · intro β hβ α hα hαβ
      rw [hval]
      exact mem_dom.mpr ⟨_, (hπq_mem_iff hGn).mpr ⟨β, hβ, α, hα, hαβ, rfl⟩⟩
  · rw [val_normToRoName P hG hπq_name, hπq_app (normFilter_generic hG) hβ hα hαβ]

/-! ### 2. Combined `HasIndExt` preservation at Case 1 `S` -/

set_option linter.longDeclaration false in
/-- Case 1 Souslin-tree (`S`) step preserves `HasIndExt` with the exact same
countable forbidden set `V₀' = V₀`. -/
theorem hasIndExt_tree_step {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params params' : ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hkind_fn : IsFunction S.kinds) (hkind_dom : δ ⊆ dom S.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ))
    (hres : ∀ m, restrict (S'.books m) δ = restrict (S.books m) δ)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ m, CaptureBranch.Table (normPoset (S.iters m).poset) (U m) (X m))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ m, ∀ a ∈ (extraZeroLift s c m).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books m) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters m).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters m).poset).P
            (normPoset (S.iters m).poset).le (X m) true)
    (hccc : ∀ m, HasCCC s.middle.carrier (S.iters m).poset)
    (hccc' : ∀ m, HasCCC s.middle.carrier (S'.iters m).poset)
    (hmp_prev : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
      ModelParams S params gm ∧
      (∀ m, U m ∈ gm.middleSubmodel) ∧ (∀ m, X m ∈ gm.middleSubmodel) ∧
      (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
      (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
        apply (S'.emb n k).fn p ∈ gm.middleSubmodel))
    (hIE : HasIndExt S params θ) :
    HasIndExt S' params' θ := by
  intro gm mp' G₀' hG₀'
  obtain ⟨mp, hUN, hXN, hembN, hpair_emb_N⟩ := hmp_prev gm mp'
  obtain ⟨hG₀, _, _, _⟩ := pair_tree_extension hδ hres H htest_iff 0 hG₀'
  obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hIG, hEE⟩ := hIE gm mp _ hG₀
  exact ⟨V₀, hV₀m, hV₀X, hV₀c,
    indGenAt_tree_step mp hδ hkind_fn hkind_dom hkinds' hres H hval horder_eq htest_iff
      hccc hccc' hUN hXN mp'.iterP_mem mp'.iterLe_mem
      (fun n p hp hpN ↦ by simpa only [Nat.zero_add] using hpair_emb_N 0 n p hp hpN)
      hG₀' (fun _ ↦ hIG),
    elemExtAt_tree_step mp hδ hkind_fn hkind_dom hkinds' hres H hval horder_eq htest_iff
      hccc hccc' hUN hXN mp'.iterP_mem mp'.iterLe_mem hembN hpair_emb_N
      hG₀' (fun _ ↦ hEE)⟩

end TopologyByExample.Forcing.CaptureWideModels
