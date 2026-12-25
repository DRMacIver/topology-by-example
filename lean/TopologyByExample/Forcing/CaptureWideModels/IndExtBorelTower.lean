/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelRead
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeIso
public import TopologyByExample.Forcing.CaptureTheta.DetCodeOps
public import TopologyByExample.Forcing.CaptureBorelStep.UniformEval

/-!
# `TowerRO` transport for Case 2 (`C_l ↾ B`) successor steps

Constructs `towerRO_case2_borel_step : TowerRO S'` for a Case 2 Borel-cone
(`C_l ↾ B`) successor step `S' : RemapStageData s c P_tag (insert δ δ)` over
`S : RemapStageData s c P_tag δ`, using:

1. `exists_read_tab_name`: extracts a single `(roPoset (S.iters 0).poset)`-name
   `σ ∈ s.middle.carrier` representing a `read_tab n` reading table (encoded as
   a subset `S_read ⊆ (roPoset (S.iters n).poset).P × codeBase (zfNat n)`) over
   every generic `G₀` of `roPoset (S.iters 0).poset`.
2. `read_tab_generic_of_padLeft` and `nonpos_fiber_false_of_padLeft`: builds the
   `S.iters n`-generic filter `G_n'` pulled back from `dropFirst l n z_{l+n}`
   using `padLeftCode`, `nonpos_padLeft`, and `R.code_nonpos_false`, and shows
   `takeFirst l n z_{l+n}` avoids every non-positive `W_n'`-Borel set in `c.X^l`.
3. `borelShiftEmb`: restricts `roCompleteEmbed (S.emb (l + n) k)` to the shifted
   tower `T_shift := R.toReadTableTower.shift_borel l hq₀`.
4. `rawBorelMap` and `borelProd_roMap_of_table`: defines the dense, monotone,
   compatibility-reflecting map `(S'.iters n).poset → roPoset (T_shift.order n)`
   and proves `hmono`, `hinc`, `hden`, `hcompat`, and `hz_eq`.
5. `towerRO_case2_borel_step`: applies `towerRO_of_dense_roMap_tower`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet CaptureFormula

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Basic helpers and `Uniform` formulas for `read_tab` -/

/-- Slice a subset `S_read ⊆ Q × codeBase (zfNat n)` at condition `q`. -/
def readSlice (S_read q : ZFSet.{u}) (n : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ S_read) (codeBase (zfNat n))

/-- `readSlice S_read q n ∈ V` whenever `S_read ∈ V` and `q ∈ V`. -/
theorem readSlice_mem {V : Set ZFSet.{u}} [TransitiveModel V] {S_read q : ZFSet.{u}}
    (hS : S_read ∈ V) (hq : q ∈ V) (n : ℕ) : readSlice S_read q n ∈ V := by
  have _ : S_read ∈ V := hS
  have _ : q ∈ V := hq
  exact sep_mem_of_definable (by zfdef) (codeBase_mem (TransitiveModel.trans omega_mem
    (zfNat_mem_omega n)))

/-- Membership in `readSlice`. -/
theorem mem_readSlice {S_read q w : ZFSet.{u}} {n : ℕ} :
    w ∈ readSlice S_read q n ↔ w ∈ codeBase (zfNat n) ∧ ZFSet.pair q w ∈ S_read :=
  ZFSet.mem_sep

/-- Helper: cast `IsGeneric` across equal `S.iters` indices. -/
theorem isGeneric_iters_cast_bt (S : RemapStageData s c P_tag δ) {a b : ℕ}
    (h : a = b) {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters a).poset G) :
    IsGeneric (S.iters b).poset G := by subst h; exact hG

/-- Helper: cast `genericExtension` carrier across equal `S.iters` indices. -/
theorem ext_iters_cast_bt (S : RemapStageData s c P_tag δ) {a b : ℕ}
    (h : a = b) {G : Set ZFSet.{u}}
    (h1 : IsGeneric (S.iters a).poset G) (h2 : IsGeneric (S.iters b).poset G) :
    (s.middle.extend (S.iters a).poset h1).carrier =
    (s.middle.extend (S.iters b).poset h2).carrier := by subst h; rfl

/-- Helper: cast `genericExtension` carrier across equal generic filters. -/
theorem ext_eq_cast_bt (P : ForcingPoset s.middle.carrier) {G₁ G₂ : Set ZFSet.{u}}
    (h : G₁ = G₂) (h1 : IsGeneric P G₁) (h2 : IsGeneric P G₂) :
    (s.middle.extend P h1).carrier = (s.middle.extend P h2).carrier := by subst h; rfl

/-- Helper: `PureDelta0` for `ZFSet.pair (ρ i) (ρ j) ∈ ρ k`. -/
theorem pd0_pair_mem_bt (i j k : ℕ) :
    Forcing.PureDelta0.{u} fun ρ ↦ ZFSet.pair (ρ i) (ρ j) ∈ ρ k :=
  (Forcing.PureDelta0.bex k
    ((Forcing.PureDelta0.isPair (i + 1) (j + 1) 0))).of_iff fun _ ↦
    ⟨fun ⟨_, hm, hp⟩ ↦ by simpa [envCons] using hp ▸ hm,
     fun hm ↦ ⟨_, hm, by simp [envCons]⟩⟩

/-- Helper: `TreePoset.Uniform` for bounded existential quantifier. -/
theorem u_bex_bt (k : ℕ) {Ψ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → Prop}
    (hΨ : TreePoset.Uniform Ψ) :
    TreePoset.Uniform fun V _ ρ ↦ ∃ x ∈ ρ k, Ψ V (envCons x ρ) := by
  refine ((TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 0 (k + 1))).and hΨ).ex.of_iff
    fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨x, _, hm, h⟩; exact ⟨x, hm, h⟩
  · rintro ⟨x, hm, h⟩; exact ⟨x, TransitiveModel.trans (hρ k) hm, hm, h⟩

/-- Helper: `TreePoset.Uniform` for bounded universal quantifier. -/
theorem u_ball_bt (k : ℕ) {Ψ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → Prop}
    (hΨ : TreePoset.Uniform Ψ) :
    TreePoset.Uniform fun V _ ρ ↦ ∀ x ∈ ρ k, Ψ V (envCons x ρ) := by
  refine (u_bex_bt k hΨ.not).not.of_iff fun _ _ _ _ ↦ by push Not; rfl

/-- Helper: fix the second argument of a `Definable2` relation. -/
theorem definable1_fix_snd {M : Set ZFSet.{u}} [TransitiveModel M]
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R) {b : ZFSet.{u}} (hb : b ∈ M) :
    Definable1 M (fun a ↦ R a b) := by zfdef [hR]

/-- Helper: `DefinablePred` for `Forces P φ (ρ 0) (envOfList [ρ 1, ..., ρ k])`. -/
theorem definable_forces_env {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (φ : ZFFormula) (k : ℕ) :
    DefinablePred M fun ρ ↦
      Forces P φ (ρ 0) (envOfList ((List.range k).map fun i ↦ ρ (i + 1))) := by
  let f : ℕ → ℕ := fun i ↦ if i ≤ k then i + 1 else 0
  have hEmpty : DefinablePred M fun ρ ↦ ρ 0 = (∅ : ZFSet.{u}) := by
    exact (Forcing.PureDelta0.isEmpty 0).toDefinablePred
  have h := DefinablePred.ex (hEmpty.and ((definable_forces P φ).reindex f))
  refine h.of_iff fun ρ _ ↦ ?_
  have heq : ∀ e, e = ∅ →
      (fun i ↦ envCons e ρ (f (i + 1))) =
        envOfList ((List.range k).map fun i ↦ ρ (i + 1)) := by
    intro e he; subst he; funext i
    by_cases hi : i < k
    · have hf : f (i + 1) = i + 2 := by
        dsimp [f]; split_ifs <;> omega
      rw [hf]; change ρ (i + 1) = _
      have : ∀ (l : List ZFSet.{u}) (j : ℕ) (hj : j < l.length), envOfList l j = l[j] := by
        intro l; induction l with
        | nil => intro j hj; cases hj
        | cons _ _ ih => intro j hj; cases j with
          | zero => rfl
          | succ j => exact ih j (by simpa using hj)
      rw [this _ i (by simp [hi])]; simp
    · have hf : f (i + 1) = 0 := by dsimp [f]; split_ifs <;> omega
      rw [hf]; change ∅ = _
      have : ∀ (l : List ZFSet.{u}) (j : ℕ), l.length ≤ j → envOfList l j = ∅ := by
        intro l; induction l with
        | nil => intro _ _; rfl
        | cons _ _ ih => intro j hj; cases j with
          | zero => simp at hj
          | succ j => exact ih j (by simpa using hj)
      exact (this _ i (by simp; omega)).symm
  constructor
  · rintro ⟨e, _, he, hfe⟩
    change Forces P φ (envCons e ρ (f 0)) (fun i ↦ envCons e ρ (f (i + 1))) at hfe
    have h0 : envCons e ρ (f 0) = ρ 0 := by dsimp [f, envCons]
    rwa [h0, heq e he] at hfe
  · intro hf
    refine ⟨∅, empty_mem M, rfl, ?_⟩
    change Forces P φ (envCons ∅ ρ (f 0)) (fun i ↦ envCons ∅ ρ (f (i + 1)))
    have h0 : envCons ∅ ρ (f 0) = ρ 0 := by dsimp [f, envCons]
    rwa [h0, heq ∅ rfl]

/-- Helper: lift a predicate over a list to `envOfList`. -/
theorem envOfList_forall {P : ZFSet.{u} → Prop} (h0 : P ∅) :
    ∀ {xs : List ZFSet.{u}}, (∀ x ∈ xs, P x) → ∀ i, P (envOfList xs i)
  | [], _, _ => h0
  | x :: _, h, 0 => h x (List.mem_cons_self ..)
  | _ :: _, h, i + 1 => envOfList_forall h0 (fun y hy ↦ h y (List.mem_cons_of_mem _ hy)) i

/-- Helper: `TreePoset.Uniform` for universal quantification over `V`. -/
theorem u_all_bt {Ψ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → Prop} (hΨ : TreePoset.Uniform Ψ) :
    TreePoset.Uniform fun V _ ρ ↦ ∀ x ∈ V, Ψ V (envCons x ρ) :=
  hΨ.not.ex.not.of_iff fun _ _ _ _ ↦ by push Not; rfl

/-- Helper: `TreePoset.Uniform` for `ρ 0 ∈ cantorRealsIn V` (i.e. `IsFunc ω (zfNat 2) (ρ 0)`). -/
private theorem uniform_isCantorReal_bt :
    TreePoset.Uniform.{u} fun _ _ ρ ↦ ZFSet.IsFunc ZFSet.omega.{u} (zfNat 2) (ρ 0) :=
  (CaptureFormula.func Term.omega (term_zfNat 2) (Term.var 0)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `TreePoset.Uniform` for `C = readSlice S_read q n`
(indices: `0=C, 1=S_read, 2=q, 3=CB`). -/
theorem uniform_isReadSlice_bt :
    TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ w ∈ V, w ∈ ρ 0 ↔ w ∈ ρ 3 ∧ ZFSet.pair (ρ 2) w ∈ ρ 1 :=
  u_all_bt ((TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 0 1)).iff
    ((TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 0 4)).and
      (TreePoset.Uniform.bounded (pd0_pair_mem_bt 3 0 2))))

/-- Helper: `HasEval V (cantorRealsIn V) (zfNat n) C B` is `TreePoset.Uniform` in
`(0=C, 1=zfNat n)`. -/
private theorem uniform_exists_hasEval_cantor_bt :
    TreePoset.Uniform.{u} fun V _ ρ ↦
      ∃ B ∈ V, HasEval V (cantorRealsIn V) (ρ 1) (ρ 0) B := by
  have hcr : TreePoset.Uniform.{u} fun V _ ρ ↦ ρ 0 = cantorRealsIn V := by
    have hall : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∀ x ∈ V, x ∈ ρ 0 ↔ ZFSet.IsFunc ZFSet.omega.{u} (zfNat 2) x :=
      u_all_bt ((TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 0 1)).iff
        uniform_isCantorReal_bt)
    exact hall.of_iff fun V _ ρ hρ ↦ by
      constructor
      · intro h; refine ZFSet.ext fun x ↦ ?_
        by_cases hx : x ∈ V
        · exact (h x hx).trans ⟨fun hf ↦ mem_cantorRealsIn.mpr ⟨hx, hf⟩,
            fun hc ↦ (mem_cantorRealsIn.mp hc).2⟩
        · exact ⟨fun hm ↦ (hx (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hc ↦ (hx (mem_cantorRealsIn.mp hc).1).elim⟩
      · intro he x hx; rw [he]; exact ⟨fun hc ↦ (mem_cantorRealsIn.mp hc).2,
          fun hf ↦ mem_cantorRealsIn.mpr ⟨hx, hf⟩⟩
  have hfull := (hcr.and ((uniform_hasEval.reindex
    (fun | 0 => 1 | 1 => 3 | 2 => 2 | _ => 0)).ex)).ex
  exact hfull.of_iff fun _ _ _ _ ↦ by
    constructor
    · rintro ⟨cr, _, hcreq, B, hBm, hev⟩
      simp only [Function.comp_apply, envCons_zero, envCons_succ] at hcreq hev
      exact ⟨B, hBm, hcreq ▸ hev⟩
    · rintro ⟨B, hBm, hev⟩
      refine ⟨cantorRealsIn _, cantorRealsIn_mem, by simp [envCons], B, hBm, ?_⟩
      simpa [envCons] using hev

/-- `TreePoset.Uniform` for `∀ q ∈ Q, ∃ C ∈ V, C = readSlice S_read q n ∧
∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C B`
(indices: `0=S_read, 1=Q, 2=CB, 3=zfNat n`). -/
private theorem uniform_isReadTab_bt :
    TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ q ∈ ρ 1, ∃ C ∈ V, (∀ w ∈ V, w ∈ C ↔ w ∈ ρ 2 ∧ ZFSet.pair q w ∈ ρ 0) ∧
        ∃ B ∈ V, HasEval V (cantorRealsIn V) (ρ 3) C B :=
  u_ball_bt 1 (TreePoset.Uniform.ex
    ((uniform_isReadSlice_bt.reindex fun | 0 => 0 | 1 => 2 | 2 => 1 | _ => 4).and
      (uniform_exists_hasEval_cantor_bt.reindex fun | 0 => 0 | _ => 5)))

/-- `TreePoset.Uniform` for `IsPointwiseEvalRel V (readSlice S_read q n) (zfNat n) z (zfNat 1)`
(indices: `0=S_read, 1=q, 2=CB, 3=zfNat n, 4=z`). -/
theorem uniform_readSlice_eval_bt :
    TreePoset.Uniform.{u} fun V _ ρ ↦
      ∃ C ∈ V, (∀ w ∈ V, w ∈ C ↔ w ∈ ρ 2 ∧ ZFSet.pair (ρ 1) w ∈ ρ 0) ∧
        IsPointwiseEvalRel V C (ρ 3) (ρ 4) (zfNat 1) := by
  have h1 : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∃ n1 ∈ V, n1 = zfNat.{u} 1 ∧ ∃ C ∈ V,
        (∀ w ∈ V, w ∈ C ↔ w ∈ ρ 2 ∧ ZFSet.pair (ρ 1) w ∈ ρ 0) ∧
        IsPointwiseEvalRel V C (ρ 3) (ρ 4) n1 :=
    TreePoset.Uniform.ex
      (((CaptureFormula.eq (Term.var 0) (term_zfNat 1)).of_iff fun _ _ _ _ ↦ Iff.rfl).and
        (TreePoset.Uniform.ex
          ((uniform_isReadSlice_bt.reindex fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4).and
            (uniform_isPointwiseEvalRel.{u}.reindex
              fun | 0 => 0 | 1 => 5 | 2 => 6 | _ => 1))))
  exact h1.of_iff fun _ _ _ _ ↦ by
    constructor
    · rintro ⟨n1, _, hn1, C, hCm, hCeq, hpw⟩
      exact ⟨C, hCm, hCeq, hn1 ▸ hpw⟩
    · rintro ⟨C, hCm, hCeq, hpw⟩
      exact ⟨zfNat 1, TransitiveModel.trans omega_mem (zfNat_mem_omega 1), rfl,
        C, hCm, fun w hw ↦ by simpa [envCons] using hCeq w hw,
        by simpa [envCons] using hpw⟩

/-- `TreePoset.Uniform` for `∀ (q, r) ∈ Bad, ∀ b, pair r b ∈ π → b ∉ G_set`
(indices: `0=Bad, 1=π, 2=G_set`). -/
private theorem uniform_avoids_bad_bt :
    TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ w ∈ ρ 0, ∃ q ∈ V, ∃ r ∈ V, w = ZFSet.pair q r ∧
        ∀ b ∈ V, ZFSet.pair r b ∈ ρ 1 → b ∉ ρ 2 := by
  have h := u_ball_bt 0 (TreePoset.Uniform.ex (TreePoset.Uniform.ex
    ((TreePoset.Uniform.bounded (Forcing.PureDelta0.isPair 1 0 2)).and
      (u_all_bt
        ((TreePoset.Uniform.bounded (pd0_pair_mem_bt 1 0 5)).not.or
          (TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 0 6)).not)))))
  exact h.of_iff fun _ _ _ _ ↦ by
    refine forall₂_congr fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun _ _ ↦ ?_
    simp only [envCons_zero, envCons_succ]; tauto

/-- Helper: `readSlice` equality for a subset `S_read ⊆ Q × codeBase (zfNat n)`. -/
theorem readSlice_eq_of_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    {S_read q CB C : ZFSet.{u}} {n : ℕ} (hCB : CB = codeBase (zfNat n))
    (hCm : C ∈ V) (hSm : readSlice S_read q n ∈ V)
    (hiff : ∀ w ∈ V, w ∈ C ↔ w ∈ CB ∧ ZFSet.pair q w ∈ S_read) :
    C = readSlice S_read q n := by
  subst hCB; refine ZFSet.ext fun w ↦ ?_
  by_cases hw : w ∈ V
  · exact (hiff w hw).trans mem_readSlice.symm
  · exact ⟨fun h ↦ (hw (TransitiveModel.trans hCm h)).elim,
      fun h ↦ (hw (TransitiveModel.trans hSm h)).elim⟩

/-! ### 2. Extracting a single `roPoset (S.iters 0).poset`-name for `read_tab n` -/

set_option linter.longDeclaration false in
/-- From `R : TowerRO S` and `0 < n`, produce a single `roPoset (S.iters 0).poset`-name
`σ ∈ s.middle.carrier` encoding a `read_tab n` reading table over every
generic `G₀` of `roPoset (S.iters 0).poset`. -/
theorem exists_read_tab_name {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {n : ℕ} (hn : 0 < n) :
    let R₀ := roPoset (S.iters 0).poset
    let Rₙ := roPoset (S.iters n).poset
    ∃ σ ∈ s.middle.carrier, IsName R₀.P σ ∧
      ∀ G₀, ∀ hG₀ : IsGeneric R₀ G₀,
        let W₀ := (s.middle.extend R₀ hG₀).carrier
        (∀ q ∈ Rₙ.P, ∃ B ∈ W₀,
          HasEval W₀ (cantorRealsIn W₀) (zfNat n) (readSlice (val G₀ σ) q n) B) ∧
        ∀ Gₙ, ∀ hGₙ : IsGeneric Rₙ Gₙ,
          projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ = G₀ →
          ∀ q ∈ Rₙ.P, q ∈ Gₙ ↔
            evalCodeOn (s.middle.extend Rₙ hGₙ).carrier n
              (readSlice (val G₀ σ) q n) (val Gₙ (iterZName S n)) := by
  intro R₀ Rₙ
  let M := s.middle
  let CB := codeBase.{u} (zfNat n)
  have hCBm : CB ∈ M.carrier := codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  let domPool := ZFSet.prod Rₙ.P CB
  have hdomM : domPool ∈ M.carrier := prod_mem Rₙ.P_mem hCBm
  let nicePool := powersetIn M.carrier (ZFSet.prod (dom (check R₀.one domPool)) R₀.P)
  have hniceM : nicePool ∈ M.carrier :=
    powersetIn_mem (prod_mem (dom_mem (check_mem R₀.one_mem hdomM)) R₀.P_mem)
  let gDotN := Forcing.gDot R₀.P R₀.one
  have hgDot_m : gDotN ∈ M.carrier := gDot_mem R₀
  have hmem_checks0 : ∀ {D c : ZFSet.{u}}, c ∈ dom (check R₀.one D) ↔ ∃ x ∈ D, c = check R₀.one x :=
    fun {D c} ↦ mem_dom.trans ⟨fun ⟨p, hp⟩ ↦ by
      obtain ⟨x, hx, he⟩ := mem_check.mp hp
      exact ⟨x, hx, (ZFSet.pair_inj.mp he).1⟩,
     fun ⟨x, hx, hc⟩ ↦ ⟨R₀.one, mem_check.mpr ⟨x, hx, by rw [hc]⟩⟩⟩
  have hmem_checksn : ∀ {D c : ZFSet.{u}}, c ∈ dom (check Rₙ.one D) ↔ ∃ x ∈ D, c = check Rₙ.one x :=
    fun {D c} ↦ mem_dom.trans ⟨fun ⟨p, hp⟩ ↦ by
      obtain ⟨x, hx, he⟩ := mem_check.mp hp
      exact ⟨x, hx, (ZFSet.pair_inj.mp he).1⟩,
     fun ⟨x, hx, hc⟩ ↦ ⟨Rₙ.one, mem_check.mpr ⟨x, hx, by rw [hc]⟩⟩⟩
  have hgDot_n : IsName R₀.P gDotN := isName_gDot R₀.one_mem_P
  have hval_gDot : ∀ {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric R₀ G₀),
      val G₀ gDotN = genericSet R₀ G₀ := fun hG₀ ↦ by
    ext p; rw [mem_genericSet hG₀.subset]; constructor
    · intro hp
      obtain ⟨c, r, hcr, hrG₀, rfl⟩ := Forcing.mem_val.mp hp
      obtain ⟨p', _, he⟩ := mem_gDot.mp hcr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [val_check hG₀.one_mem]; exact hrG₀
    · intro hpG₀
      exact Forcing.mem_val.mpr ⟨_, _, mem_gDot.mpr ⟨p, hG₀.subset hpG₀, rfl⟩,
        hpG₀, val_check hG₀.one_mem p⟩
  let emb0n := roCompleteEmbed (S.emb 0 n)
  have hπ0 : HasProjection R₀ Rₙ (roProjGraph (S.emb 0 n)) := by
    simpa [Nat.zero_add] using hasProjection_roProj (S.emb 0 n)
  let φ_tab := uniform_isReadTab_bt.{u}.choose
  have hφ_tab := uniform_isReadTab_bt.{u}.choose_spec
  let φ_ev := uniform_readSlice_eval_bt.{u}.choose
  have hφ_ev := uniform_readSlice_eval_bt.{u}.choose_spec
  let φ_bad := uniform_avoids_bad_bt.{u}.choose
  have hφ_bad := uniform_avoids_bad_bt.{u}.choose_spec
  let mapNice : ZFSet.{u} → ZFSet.{u} := fun σ ↦
    ZFSet.sep (fun w ↦ ∃ x ∈ domPool, ∃ r ∈ R₀.P,
      ZFSet.pair (check R₀.one x) r ∈ σ ∧
      w = ZFSet.pair (check Rₙ.one x) (apply emb0n.fn r))
      (ZFSet.prod (dom (check Rₙ.one domPool)) Rₙ.P)
  have hmap_val : ∀ {Gₙ : Set ZFSet.{u}} (hGₙ : IsGeneric Rₙ Gₙ)
      {σ : ZFSet.{u}} (hσ : σ ∈ nicePool),
      val Gₙ (mapNice σ) = val (projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ) σ := by
    intro Gₙ hGₙ σ hσ
    let G₀ := projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ
    have hG₀ : IsGeneric R₀ G₀ := projImage_generic hπ0 hGₙ
    have hcast_P : ∀ {a b : ℕ} (h : a = b) {q : ZFSet.{u}},
        q ∈ (roPoset (S.iters a).poset).P → q ∈ (roPoset (S.iters b).poset).P := by
      intro a b h q; subst h; exact id
    have hGₙ_pre : emb0n.preimage Gₙ = G₀ := by
      have hG_r := roPreFilter_generic hGₙ
      have hG_0n : IsGeneric (S.iters (0 + n)).poset (roPreFilter (S.iters n).poset Gₙ) :=
        isGeneric_iters_cast_bt S (Nat.zero_add n).symm hG_r.1
      have hp := roProjImage_eq_roFilter_preimage (S.emb 0 n) (ro_generic_of hG_0n).1
      have hfr : roFilter (S.iters n).poset (roPreFilter (S.iters n).poset Gₙ) = Gₙ := hG_r.2.1
      have hfr0 : roFilter (S.iters (0 + n)).poset (roPreFilter (S.iters n).poset Gₙ) = Gₙ := by
        have aux : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u}),
            roFilter (S.iters a).poset H = roFilter (S.iters b).poset H := by
          intro a b h H; subst h; rfl
        rw [aux (Nat.zero_add n), hfr]
      have hpr := roCompleteEmbed_preimage_roFilter_bc (S.emb 0 n) hG_0n
      rw [hfr0] at hp hpr
      exact hpr.trans (by simpa only [Nat.zero_add] using hp.symm)
    have hσsub :=
      ((mem_powersetIn (prod_mem (dom_mem (check_mem R₀.one_mem hdomM)) R₀.P_mem)).mp hσ).2
    ext y; constructor
    · intro hy
      obtain ⟨c, q, hcq, hqGₙ, rfl⟩ := Forcing.mem_val.mp hy
      obtain ⟨_, x, hx, r, hr, hxr, heq⟩ := ZFSet.mem_sep.mp hcq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rw [val_check hGₙ.one_mem x]
      have hrG₀ : r ∈ G₀ := by rw [← hGₙ_pre]; exact ⟨hr, hqGₙ⟩
      exact Forcing.mem_val.mpr ⟨_, _, hxr, hrG₀, val_check hG₀.one_mem x⟩
    · intro hy
      obtain ⟨c, r, hcr, hrG₀, rfl⟩ := Forcing.mem_val.mp hy
      have hpr := ZFSet.pair_mem_prod.mp (hσsub hcr)
      obtain ⟨x, hx, hce⟩ := hmem_checks0.mp hpr.1
      rw [hce, val_check hG₀.one_mem x]
      have hqGₙ : apply emb0n.fn r ∈ Gₙ := by
        have hm : r ∈ emb0n.preimage Gₙ := by rwa [hGₙ_pre]
        exact hm.2
      have hmem : ZFSet.pair (check Rₙ.one x) (apply emb0n.fn r) ∈ mapNice σ :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hmem_checksn.mpr ⟨x, hx, rfl⟩, hcast_P (Nat.zero_add n) (emb0n.apply_mem_P hpr.2)⟩,
          x, hx, r, hpr.2, hce ▸ hcr, rfl⟩
      exact Forcing.mem_val.mpr ⟨_, _, hmem, hqGₙ, val_check hGₙ.one_mem x⟩
  have hemb0n_m : emb0n.fn ∈ M.carrier := emb0n.fn_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hck0 : Definable2 M.carrier fun x y ↦ y = check R₀.one x :=
    definable2_check (M := M.carrier) R₀.one_mem
  have hckn : Definable2 M.carrier fun x y ↦ y = check Rₙ.one x :=
    definable2_check (M := M.carrier) Rₙ.one_mem
  have hprod_m : ZFSet.prod (dom (check Rₙ.one domPool)) Rₙ.P ∈ M.carrier :=
    prod_mem (dom_mem (check_mem Rₙ.one_mem hdomM)) Rₙ.P_mem
  have hdef_isMapNice : Definable2 M.carrier fun w σ ↦
      ∃ x ∈ domPool, ∃ r ∈ R₀.P, ZFSet.pair (check R₀.one x) r ∈ σ ∧
        w = ZFSet.pair (check Rₙ.one x) (apply emb0n.fn r) := by
    have _ : domPool ∈ M.carrier := hdomM
    have _ : R₀.P ∈ M.carrier := R₀.P_mem
    have _ : Rₙ.P ∈ M.carrier := Rₙ.P_mem
    have _ : emb0n.fn ∈ M.carrier := hemb0n_m
    have hd : Definable2 M.carrier fun w σ ↦
        ∃ x ∈ domPool, ∃ r ∈ R₀.P, ∃ y ∈ Rₙ.P,
          ∃ cx ∈ M.carrier, cx = check R₀.one x ∧
          ∃ cxn ∈ M.carrier, cxn = check Rₙ.one x ∧
          ZFSet.pair cx r ∈ σ ∧ ZFSet.pair r y ∈ emb0n.fn ∧ w = ZFSet.pair cxn y := by
      zfdef [hck0, hckn]
    refine hd.of_iff fun ρ _ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
      exists_congr fun r ↦ and_congr_right fun hr ↦ ?_
    have hxm := TransitiveModel.trans hdomM hx
    have hcast_P : ∀ {a b : ℕ} (h : a = b) {q : ZFSet.{u}},
        q ∈ (roPoset (S.iters a).poset).P → q ∈ (roPoset (S.iters b).poset).P := by
      intro a b h q; subst h; exact id
    constructor
    · rintro ⟨y, _, cx, _, h1, cxn, _, h2, hm, he, hw⟩
      have hye : y = apply emb0n.fn r :=
        (apply_eq_of_mem (isFunction_of_isFunc emb0n.isFunc) he).symm
      rw [h1] at hm; exact ⟨hm, by rw [hw, h2, hye]⟩
    · rintro ⟨hm, hw⟩
      exact ⟨apply emb0n.fn r, hcast_P (Nat.zero_add n) (emb0n.apply_mem_P hr),
        check R₀.one x, check_mem R₀.one_mem hxm, rfl,
        check Rₙ.one x, check_mem Rₙ.one_mem hxm, rfl,
        hm, pair_apply_mem (isFunction_of_isFunc emb0n.isFunc)
          ((dom_eq_of_isFunc emb0n.isFunc).symm ▸ hr), hw⟩
  have hmap_mem : ∀ σ ∈ M.carrier, mapNice σ ∈ M.carrier := fun σ hσ ↦
    sep_mem_of_definable (definable1_fix_snd hdef_isMapNice hσ) hprod_m
  -- Relation defining the `Bad σ` set in `M`.
  let isBad : ZFSet.{u} → ZFSet.{u} → Prop := fun σ w ↦
    ∃ q ∈ Rₙ.P, ∃ r ∈ Rₙ.P, w = ZFSet.pair q r ∧
      let ρ := envOfList [mapNice σ, check Rₙ.one q, check Rₙ.one CB,
        check Rₙ.one (zfNat n), iterZName S n]
      ((Rₙ.Le r q ∧ Forces Rₙ φ_ev.not r ρ) ∨
       (¬ Rₙ.Compat r q ∧ Forces Rₙ φ_ev r ρ))
  let badOf : ZFSet.{u} → ZFSet.{u} := fun σ ↦
    ZFSet.sep (isBad σ) (ZFSet.prod Rₙ.P Rₙ.P)
  have hdef_mapNice : Definable2 M.carrier fun τ σ ↦ τ = mapNice σ := by
    have _ : ZFSet.prod (dom (check Rₙ.one domPool)) Rₙ.P ∈ M.carrier := hprod_m
    have hd : Definable2 M.carrier fun τ σ ↦
        ∀ w ∈ M.carrier, w ∈ τ ↔ w ∈ ZFSet.prod (dom (check Rₙ.one domPool)) Rₙ.P ∧
          (∃ x ∈ domPool, ∃ r ∈ R₀.P, ZFSet.pair (check R₀.one x) r ∈ σ ∧
            w = ZFSet.pair (check Rₙ.one x) (apply emb0n.fn r)) := by
      zfdef [hdef_isMapNice]
    refine hd.of_iff fun ρ hρ ↦ ?_
    have hm := hmap_mem (ρ 1) (hρ 1)
    constructor
    · intro h; refine ZFSet.ext fun w ↦ ?_
      by_cases hw : w ∈ M.carrier
      · rw [ZFSet.mem_sep] at *; exact h w hw
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans hm h1)).elim⟩
    · intro he w _; rw [he]; exact ZFSet.mem_sep
  have hdef_isBad2 : Definable2 M.carrier fun w σ ↦ isBad σ w := by
    have _ : Rₙ.P ∈ M.carrier := Rₙ.P_mem
    have _ : Rₙ.le ∈ M.carrier := Rₙ.le_mem
    have _ : CB ∈ M.carrier := hCBm
    have _ : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
    have _ : iterZName S n ∈ M.carrier := (iterZName_isName S n).mem
    have _ : Rₙ.one ∈ M.carrier := Rₙ.one_mem
    have _ : check Rₙ.one CB ∈ M.carrier := check_mem Rₙ.one_mem hCBm
    have _ : check Rₙ.one (zfNat n) ∈ M.carrier :=
      check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hle := CapturePatterns.le_def Rₙ
    have hcp := compat_def Rₙ
    have hfe1 : DefinablePred M.carrier fun ρ ↦
        Forces Rₙ φ_ev (ρ 0) (envOfList [ρ 1, ρ 2, ρ 3, ρ 4, ρ 5]) :=
      (definable_forces_env Rₙ φ_ev 5).of_iff fun _ _ ↦ by
        simp [List.range_succ]
    have hfe2 : DefinablePred M.carrier fun ρ ↦
        Forces Rₙ φ_ev.not (ρ 0) (envOfList [ρ 1, ρ 2, ρ 3, ρ 4, ρ 5]) :=
      (definable_forces_env Rₙ φ_ev.not 5).of_iff fun _ _ ↦ by
        simp [List.range_succ]
    -- Variables inside `bex Rₙ.P q, bex Rₙ.P r, ex cq, ex τ, ex cCB, ex cn, ex cz`:
    -- `0=cz, 1=cn, 2=cCB, 3=τ, 4=cq, 5=r, 6=q, 7=w, 8=σ`.
    have hpair_d : DefinablePred M.carrier fun ρ ↦ ρ 7 = ZFSet.pair (ρ 6) (ρ 5) :=
      (Forcing.PureDelta0.isPair 6 5 7).toDefinablePred
    have hbody : DefinablePred M.carrier fun ρ ↦
        ρ 7 = ZFSet.pair (ρ 6) (ρ 5) ∧
        ρ 4 = check Rₙ.one (ρ 6) ∧
        ρ 3 = mapNice (ρ 8) ∧
        ρ 2 = check Rₙ.one CB ∧
        ρ 1 = check Rₙ.one (zfNat n) ∧
        ρ 0 = iterZName S n ∧
        ((Rₙ.Le (ρ 5) (ρ 6) ∧
            Forces Rₙ φ_ev.not (ρ 5) (envOfList [ρ 3, ρ 4, ρ 2, ρ 1, ρ 0])) ∨
         (¬ Rₙ.Compat (ρ 5) (ρ 6) ∧
            Forces Rₙ φ_ev (ρ 5) (envOfList [ρ 3, ρ 4, ρ 2, ρ 1, ρ 0]))) :=
      hpair_d.and <|
        (hckn.reindex fun | 0 => 6 | _ => 4).and <|
        (hdef_mapNice.reindex fun | 0 => 3 | _ => 8).and <|
        (DefinablePred.eq_const (check_mem Rₙ.one_mem hCBm) 2).and <|
        (DefinablePred.eq_const (check_mem Rₙ.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) 1).and <|
        (DefinablePred.eq_const (iterZName_isName S n).mem 0).and <|
        (((hle.reindex fun | 0 => 5 | _ => 6).and
            (hfe2.reindex fun | 0 => 5 | 1 => 3 | 2 => 4 | 3 => 2 | 4 => 1 | _ => 0)).or
         ((hcp.reindex fun | 0 => 5 | _ => 6).not.and
            (hfe1.reindex fun | 0 => 5 | 1 => 3 | 2 => 4 | 3 => 2 | 4 => 1 | _ => 0)))
    refine (DefinablePred.bex_const hT Rₙ.P_mem <|
      DefinablePred.bex_const hT Rₙ.P_mem <|
        DefinablePred.ex <| DefinablePred.ex <| DefinablePred.ex <|
          DefinablePred.ex <| DefinablePred.ex hbody).of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨q, hq, r, hr, cq, _, τ, _, cCB, _, cn, _, cz, _, hw, hcq, hτ, hcCB, hcn, hcz, hd⟩
      dsimp only [envCons_zero, envCons_succ, Function.comp_apply] at hw hcq hτ hcCB hcn hcz hd
      exact ⟨q, hq, r, hr, hw, by rwa [← hτ, ← hcq, ← hcCB, ← hcn, ← hcz]⟩
    · rintro ⟨q, hq, r, hr, hw, hd⟩
      exact ⟨q, hq, r, hr,
        check Rₙ.one q, check_mem Rₙ.one_mem (TransitiveModel.trans Rₙ.P_mem hq),
        mapNice (ρ 1), hmap_mem (ρ 1) (hρ 1),
        check Rₙ.one CB, check_mem Rₙ.one_mem hCBm,
        check Rₙ.one (zfNat n), check_mem Rₙ.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n)),
        iterZName S n, (iterZName_isName S n).mem,
        hw, rfl, rfl, rfl, rfl, rfl, hd⟩
  have hdef_badOf : Definable2 M.carrier fun b σ ↦ b = badOf σ := by
    have _ : ZFSet.prod Rₙ.P Rₙ.P ∈ M.carrier := prod_mem Rₙ.P_mem Rₙ.P_mem
    have hd : Definable2 M.carrier fun b σ ↦
        ∀ w ∈ M.carrier, w ∈ b ↔ w ∈ ZFSet.prod Rₙ.P Rₙ.P ∧ isBad σ w := by
      zfdef [hdef_isBad2]
    refine hd.of_iff fun ρ hρ ↦ ?_
    have hbm : badOf (ρ 1) ∈ M.carrier :=
      sep_mem_of_definable (definable1_fix_snd hdef_isBad2 (hρ 1)) (prod_mem Rₙ.P_mem Rₙ.P_mem)
    constructor
    · intro h; refine ZFSet.ext fun w ↦ ?_
      by_cases hw : w ∈ M.carrier
      · exact (h w hw).trans ZFSet.mem_sep.symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans hbm h1)).elim⟩
    · intro he w _; rw [he]; exact ZFSet.mem_sep
  have hbad_mem : ∀ σ ∈ nicePool, badOf σ ∈ M.carrier := fun σ hσ ↦
    sep_mem_of_definable (definable1_fix_snd hdef_isBad2 (TransitiveModel.trans hniceM hσ))
      (prod_mem Rₙ.P_mem Rₙ.P_mem)
  -- Helper: every `σ ∈ nicePool` is a valid `R₀.P`-name.
  have hname_of_nice : ∀ σ ∈ nicePool, IsName R₀.P σ := fun σ hσ ↦ isName_iff.mpr fun x hx ↦ by
    have hm :=
      (mem_powersetIn (prod_mem (dom_mem (check_mem R₀.one_mem hdomM)) R₀.P_mem)).mp hσ
    obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hm.2 hx)
    obtain ⟨t, _, rfl⟩ := hmem_checks0.mp hc
    exact ⟨_, _, rfl, hp, isName_check R₀.one_mem_P t⟩
  -- Helper: every `mapNice σ` is a valid `Rₙ.P`-name.
  have hmap_isName : ∀ σ ∈ nicePool, IsName Rₙ.P (mapNice σ) := fun σ _ ↦
    isName_iff.mpr fun x hx ↦ by
      have hcast_P : ∀ {a b : ℕ} (h : a = b) {q : ZFSet.{u}},
          q ∈ (roPoset (S.iters a).poset).P → q ∈ (roPoset (S.iters b).poset).P := by
        intro a b h q; subst h; exact id
      obtain ⟨_, x, _, r, hr, _, he'⟩ := ZFSet.mem_sep.mp hx
      exact ⟨_, _, he', hcast_P (Nat.zero_add n) (emb0n.apply_mem_P hr),
        isName_check Rₙ.one_mem_P x⟩
  -- Semantic equivalence of `φ_ev` with `evalCodeOn`.
  have hreal_ev : ∀ {Gₙ : Set ZFSet.{u}} (hGₙ : IsGeneric Rₙ Gₙ)
      {σ : ZFSet.{u}} (hσ : σ ∈ nicePool) {q : ZFSet.{u}} (hq : q ∈ Rₙ.P)
      (hEv : let G₀ := projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ
        let hG₀ : IsGeneric R₀ G₀ := projImage_generic hπ0 hGₙ
        let W₀ := (M.extend R₀ hG₀).carrier
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (readSlice (val G₀ σ) q n) B),
      let G₀ := projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ
      let ρ := envOfList [mapNice σ, check Rₙ.one q, check Rₙ.one CB,
        check Rₙ.one (zfNat n), iterZName S n]
      Realize (genericExtension M.carrier Rₙ.P Gₙ) φ_ev (val Gₙ ∘ ρ) ↔
        evalCodeOn (M.extend Rₙ hGₙ).carrier n
          (readSlice (val G₀ σ) q n) (val Gₙ (iterZName S n)) := by
    intro Gₙ hGₙ σ hσ q hq hEv G₀ ρ
    have hG₀ : IsGeneric R₀ G₀ := projImage_generic hπ0 hGₙ
    have hρ_eq : val Gₙ ∘ ρ = envOfList [val G₀ σ, q, CB, zfNat n, val Gₙ (iterZName S n)] := by
      funext i; match i with
      | 0 => exact hmap_val hGₙ hσ
      | 1 => exact val_check hGₙ.one_mem q
      | 2 => exact val_check hGₙ.one_mem CB
      | 3 => exact val_check hGₙ.one_mem (zfNat n)
      | 4 => rfl
      | _ + 5 => exact val_empty Gₙ
    rw [hρ_eq]
    have hmem_ρ : ∀ i, envOfList [val G₀ σ, q, CB, zfNat n, val Gₙ (iterZName S n)] i ∈
        (M.extend Rₙ hGₙ).carrier :=
      envOfList_forall (empty_mem _) fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl
        · exact projImage_ext_sub hπ0 hGₙ ⟨σ, TransitiveModel.trans hniceM hσ,
            hname_of_nice σ hσ, rfl⟩
        · exact subset_genericExtension _ hGₙ.one_mem (TransitiveModel.trans Rₙ.P_mem hq)
        · exact subset_genericExtension _ hGₙ.one_mem hCBm
        · exact subset_genericExtension _ hGₙ.one_mem
            (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
        · exact ⟨iterZName S n, (iterZName_isName S n).mem, (iterZName_isName S n).isName, rfl⟩
    have hspec := hφ_ev (M.extend Rₙ hGₙ).carrier _ hmem_ρ
    have : TransitiveModel (genericExtension M.carrier Rₙ.P Gₙ) := (M.extend Rₙ hGₙ).model
    refine hspec.trans ?_
    have : TransitiveModel (genericExtension M.carrier R₀.P G₀) := (M.extend R₀ hG₀).model
    have hSl0_m : readSlice (val G₀ σ) q n ∈ (M.extend R₀ hG₀).carrier :=
      readSlice_mem (show val G₀ σ ∈ (M.extend R₀ hG₀).carrier from
        ⟨σ, TransitiveModel.trans hniceM hσ, hname_of_nice σ hσ, rfl⟩)
        (subset_genericExtension _ hG₀.one_mem (TransitiveModel.trans Rₙ.P_mem hq)) n
    have hSl_m : readSlice (val G₀ σ) q n ∈ (M.extend Rₙ hGₙ).carrier :=
      readSlice_mem (hmem_ρ 0) (hmem_ρ 1) n
    obtain ⟨B₀, _, hB₀⟩ := hEv
    obtain ⟨BW, _, hBW⟩ := hasEval_cantor_lift (projImage_ext_sub hπ0 hGₙ) hSl0_m hB₀
    have hz_m := iterZName_mem_tuples S n hGₙ
    constructor
    · rintro ⟨C, hCm, hCeq, hpw⟩
      have heq := readSlice_eq_of_iff rfl hCm hSl_m hCeq
      exact (evalCodeOn_iff_pointwiseEvalRk hBW hz_m).mpr
        ((isPointwiseEvalRel_iff hz_m).mp (heq ▸ hpw))
    · intro hev
      exact ⟨readSlice (val G₀ σ) q n, hSl_m, fun _ _ ↦ mem_readSlice,
        (isPointwiseEvalRel_iff hz_m).mpr ((evalCodeOn_iff_pointwiseEvalRk hBW hz_m).mp hev)⟩
  -- Define the dense set `D` in `M` of conditions forcing a nice name `σ` to be a good table.
  let GoodPair : ZFSet.{u} → ZFSet.{u} → Prop := fun p σ ↦
    p ∈ R₀.P ∧ σ ∈ nicePool ∧
    Forces R₀ φ_tab p (envOfList [σ, check R₀.one Rₙ.P, check R₀.one CB, check R₀.one (zfNat n)]) ∧
    Forces R₀ φ_bad p (envOfList [check R₀.one (badOf σ),
      check R₀.one (roProjGraph (S.emb 0 n)), gDotN])
  have hdef_GoodPair : Definable2 M.carrier GoodPair := by
    have hft4 : DefinablePred M.carrier fun ρ ↦
        Forces R₀ φ_tab (ρ 0) (envOfList [ρ 1, ρ 2, ρ 3, ρ 4]) :=
      (definable_forces_env R₀ φ_tab 4).of_iff fun _ _ ↦ by simp [List.range_succ]
    have hfb3 : DefinablePred M.carrier fun ρ ↦
        Forces R₀ φ_bad (ρ 0) (envOfList [ρ 1, ρ 2, ρ 3]) :=
      (definable_forces_env R₀ φ_bad 3).of_iff fun _ _ ↦ by simp [List.range_succ]
    have hcRP : check R₀.one Rₙ.P ∈ M.carrier := check_mem R₀.one_mem Rₙ.P_mem
    have hcCB : check R₀.one CB ∈ M.carrier := check_mem R₀.one_mem hCBm
    have hcn : check R₀.one (zfNat n) ∈ M.carrier :=
      check_mem R₀.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hcπ : check R₀.one (roProjGraph (S.emb 0 n)) ∈ M.carrier := check_mem R₀.one_mem hπ0.mem
    -- Inside `ex b, ex cb, ex cRP, ex cCB, ex cn, ex cπ, ex cg`:
    -- `0=cg, 1=cπ, 2=cn, 3=cCB, 4=cRP, 5=cb, 6=b, 7=p, 8=σ`.
    have hbody : DefinablePred M.carrier fun ρ ↦
        ρ 7 ∈ R₀.P ∧ ρ 8 ∈ nicePool ∧ ρ 6 = badOf (ρ 8) ∧ ρ 5 = check R₀.one (ρ 6) ∧
        ρ 4 = check R₀.one Rₙ.P ∧ ρ 3 = check R₀.one CB ∧ ρ 2 = check R₀.one (zfNat n) ∧
        ρ 1 = check R₀.one (roProjGraph (S.emb 0 n)) ∧ ρ 0 = gDotN ∧
        Forces R₀ φ_tab (ρ 7) (envOfList [ρ 8, ρ 4, ρ 3, ρ 2]) ∧
        Forces R₀ φ_bad (ρ 7) (envOfList [ρ 5, ρ 1, ρ 0]) :=
      (DefinablePred.mem_const R₀.P_mem 7).and <|
        (DefinablePred.mem_const hniceM 8).and <|
        (hdef_badOf.reindex fun | 0 => 6 | _ => 8).and <|
        (hck0.reindex fun | 0 => 6 | _ => 5).and <|
        (DefinablePred.eq_const hcRP 4).and <|
        (DefinablePred.eq_const hcCB 3).and <|
        (DefinablePred.eq_const hcn 2).and <|
        (DefinablePred.eq_const hcπ 1).and <|
        (DefinablePred.eq_const hgDot_m 0).and <|
        (hft4.reindex fun | 0 => 7 | 1 => 8 | 2 => 4 | 3 => 3 | _ => 2).and
        (hfb3.reindex fun | 0 => 7 | 1 => 5 | 2 => 1 | _ => 0)
    refine (DefinablePred.ex <| DefinablePred.ex <| DefinablePred.ex <| DefinablePred.ex <|
      DefinablePred.ex <| DefinablePred.ex <| DefinablePred.ex hbody).of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨b, _, cb, _, cRP, _, cCB, _, cn, _, cπ, _, cg, _,
        hp, hσ, hb, hcb, h1, h2, h3, h4, h5, hft, hfb⟩
      simp only [envCons_zero, envCons_succ] at hp hσ hb hcb h1 h2 h3 h4 h5
      simp only [envCons_zero, envCons_succ] at hft hfb
      exact ⟨hp, hσ, by rwa [h1, h2, h3] at hft, by rwa [hcb, hb, h4, h5] at hfb⟩
    · rintro ⟨hp, hσ, hft, hfb⟩
      exact ⟨badOf (ρ 1), hbad_mem (ρ 1) hσ,
        check R₀.one (badOf (ρ 1)), check_mem R₀.one_mem (hbad_mem (ρ 1) hσ),
        check R₀.one Rₙ.P, hcRP, check R₀.one CB, hcCB,
        check R₀.one (zfNat n), hcn,
        check R₀.one (roProjGraph (S.emb 0 n)), hcπ, gDotN, hgDot_m,
        hp, hσ, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hft, hfb⟩
  let D := ZFSet.sep (fun p ↦ ∃ σ ∈ nicePool, GoodPair p σ) R₀.P
  have hDm : D ∈ M.carrier := by
    have _ : nicePool ∈ M.carrier := hniceM
    exact sep_mem_of_definable (by zfdef [hdef_GoodPair]) R₀.P_mem
  have hDd : R₀.IsDense D := fun p hp ↦ by
    obtain ⟨G₀, hG₀, hpG₀⟩ := exists_generic M R₀ hp
    obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := R.read_tab n hn G₀ hG₀
    let W₀ := (M.extend R₀ hG₀).carrier
    let S_read := ZFSet.sep (fun w ↦ ∃ q ∈ Rₙ.P, ∃ c ∈ CB,
      w = ZFSet.pair q c ∧ c ∈ apply f_read q) domPool
    have hS_m : S_read ∈ W₀ := by
      have _ : Rₙ.P ∈ W₀ := subset_genericExtension R₀ hG₀.one_mem Rₙ.P_mem
      have _ : CB ∈ W₀ := subset_genericExtension R₀ hG₀.one_mem hCBm
      have _ : f_read ∈ W₀ := hfM
      have hd : Definable1 W₀ fun w ↦
          ∃ q ∈ Rₙ.P, ∃ c ∈ CB, ∃ y ∈ W₀, w = ZFSet.pair q c ∧ ZFSet.pair q y ∈ f_read ∧ c ∈ y := by
        zfdef
      exact sep_mem_of_definable (hd.of_iff fun w _ ↦
        exists_congr fun q ↦ and_congr_right fun hq ↦
          exists_congr fun c ↦ and_congr_right fun _ ↦
            ⟨fun ⟨y, _, hw, hqy, hcy⟩ ↦
              ⟨hw, (apply_eq_of_mem (isFunction_of_isFunc hfF) hqy) ▸ hcy⟩,
             fun ⟨hw, hc⟩ ↦
              ⟨apply f_read q,
                TransitiveModel.trans (powersetIn_mem (subset_genericExtension R₀ hG₀.one_mem hCBm))
                  (apply_mem_codomain hfF hq),
                hw, pair_apply_mem (isFunction_of_isFunc hfF)
                  ((dom_eq_of_isFunc hfF).symm ▸ hq), hc⟩⟩)
        (subset_genericExtension R₀ hG₀.one_mem hdomM)
    have ⟨σ₀, hσ₀m, hσ₀n, hσ₀val⟩ := hS_m
    let σ := ZFSet.sep (fun z ↦ ∃ x ∈ domPool, ∃ r ∈ R₀.P,
      z = ZFSet.pair (check R₀.one x) r ∧
      Forces R₀ (ZFFormula.mem 0 1) r (envOfList [check R₀.one x, σ₀]))
      (ZFSet.prod (dom (check R₀.one domPool)) R₀.P)
    have hσ_sub : σ ⊆ ZFSet.prod (dom (check R₀.one domPool)) R₀.P := ZFSet.sep_subset
    have hσ_m : σ ∈ M.carrier := by
      have _ : domPool ∈ M.carrier := hdomM
      have _ : R₀.P ∈ M.carrier := R₀.P_mem
      have _ : σ₀ ∈ M.carrier := hσ₀m
      have _ : R₀.one ∈ M.carrier := R₀.one_mem
      have hck0 : Definable2 M.carrier fun y x ↦ y = check R₀.one x :=
        (definable2_check (M := M.carrier) R₀.one_mem).reindex fun | 0 => 1 | _ => 0
      have hfm : Definable3 M.carrier fun r a b ↦ ForcesMem R₀ r a b := definable3_forcesMem R₀
      have hd : Definable1 M.carrier fun z ↦
          ∃ x ∈ domPool, ∃ r ∈ R₀.P, ∃ cx ∈ M.carrier, cx = check R₀.one x ∧
            z = ZFSet.pair cx r ∧ ForcesMem R₀ r cx σ₀ := by
        zfdef [hck0, hfm]
      exact sep_mem_of_definable (hd.of_iff fun z _ ↦
        exists_congr fun x ↦ and_congr_right fun hx ↦
          exists_congr fun r ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, h1, hz, hf⟩ ↦ ⟨h1 ▸ hz, by simpa [Forces, envOfList, h1] using hf⟩,
             fun ⟨hz, hf⟩ ↦ ⟨check R₀.one x, check_mem R₀.one_mem (TransitiveModel.trans hdomM hx),
               rfl, hz, by simpa [Forces, envOfList] using hf⟩⟩)
        (prod_mem (dom_mem (check_mem R₀.one_mem hdomM)) R₀.P_mem)
    have hσ_nice : σ ∈ nicePool :=
      (mem_powersetIn (prod_mem (dom_mem (check_mem R₀.one_mem hdomM)) R₀.P_mem)).mpr ⟨hσ_m, hσ_sub⟩
    have hσ_val : val G₀ σ = S_read := by
      ext x; constructor
      · intro hx
        obtain ⟨cx, r, hcxr, hrG₀, rfl⟩ := Forcing.mem_val.mp hx
        obtain ⟨_, x', hx', r', hr', heq, hfr⟩ := ZFSet.mem_sep.mp hcxr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        rw [val_check hG₀.one_mem x']
        have htr := (truth_lemma hG₀ (ZFFormula.mem 0 1)
          (envOfList_forall (empty_mem _) fun y hy ↦ by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
            rcases hy with rfl | rfl
            · exact check_mem R₀.one_mem (TransitiveModel.trans hdomM hx')
            · exact hσ₀m)
          (envOfList_forall (isName_empty _) fun y hy ↦ by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
            rcases hy with rfl | rfl
            · exact isName_check R₀.one_mem_P _
            · exact hσ₀n)).mpr ⟨r, hrG₀, hfr⟩
        change val G₀ (check R₀.one x') ∈ val G₀ σ₀ at htr
        rwa [val_check hG₀.one_mem x', hσ₀val] at htr
      · intro hx
        have hxd : x ∈ domPool := (ZFSet.mem_sep.mp hx).1
        have htr : Realize (genericExtension M.carrier R₀.P G₀) (ZFFormula.mem 0 1)
            (val G₀ ∘ envOfList [check R₀.one x, σ₀]) := by
          change val G₀ (check R₀.one x) ∈ val G₀ σ₀
          rwa [val_check hG₀.one_mem x, hσ₀val]
        obtain ⟨r, hrG₀, hfr⟩ := (truth_lemma hG₀ (ZFFormula.mem 0 1)
          (envOfList_forall (empty_mem _) fun y hy ↦ by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
            rcases hy with rfl | rfl
            · exact check_mem R₀.one_mem (TransitiveModel.trans hdomM hxd)
            · exact hσ₀m)
          (envOfList_forall (isName_empty _) fun y hy ↦ by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
            rcases hy with rfl | rfl
            · exact isName_check R₀.one_mem_P _
            · exact hσ₀n)).mp htr
        have hmem : ZFSet.pair (check R₀.one x) r ∈ σ :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hmem_checks0.mpr ⟨x, hxd, rfl⟩, hG₀.subset hrG₀⟩, x, hxd, r, hG₀.subset hrG₀, rfl, hfr⟩
        exact Forcing.mem_val.mpr ⟨_, _, hmem, hrG₀, val_check hG₀.one_mem x⟩
    have hρ_tab_M : ∀ i, envOfList [σ, check R₀.one Rₙ.P, check R₀.one CB,
        check R₀.one (zfNat n)] i ∈ M.carrier :=
      envOfList_forall (empty_mem _) fun y hy ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
        rcases hy with rfl | rfl | rfl | rfl
        · exact hσ_m
        · exact check_mem R₀.one_mem Rₙ.P_mem
        · exact check_mem R₀.one_mem hCBm
        · exact check_mem R₀.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hρ_tab_N : ∀ i, IsName R₀.P (envOfList [σ, check R₀.one Rₙ.P, check R₀.one CB,
        check R₀.one (zfNat n)] i) :=
      envOfList_forall (isName_empty _) (by
        simp [hname_of_nice σ hσ_nice, isName_check R₀.one_mem_P])
    have hrt_tab : Realize (genericExtension M.carrier R₀.P G₀) φ_tab
        (val G₀ ∘ envOfList [σ, check R₀.one Rₙ.P, check R₀.one CB, check R₀.one (zfNat n)]) := by
      have hρ_v : val G₀ ∘ envOfList [σ, check R₀.one Rₙ.P, check R₀.one CB,
          check R₀.one (zfNat n)] = envOfList [S_read, Rₙ.P, CB, zfNat n] := by
        funext i; match i with
        | 0 => exact hσ_val
        | 1 => exact val_check hG₀.one_mem _
        | 2 => exact val_check hG₀.one_mem _
        | 3 => exact val_check hG₀.one_mem _
        | _ + 4 => exact val_empty G₀
      rw [hρ_v]
      have hmem_v : ∀ i, envOfList [S_read, Rₙ.P, CB, zfNat n] i ∈ W₀ :=
        envOfList_forall (empty_mem _) fun x hx ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl
          · exact hS_m
          · exact subset_genericExtension _ hG₀.one_mem Rₙ.P_mem
          · exact subset_genericExtension _ hG₀.one_mem hCBm
          · exact subset_genericExtension _ hG₀.one_mem
              (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      have : TransitiveModel (genericExtension M.carrier R₀.P G₀) := (M.extend R₀ hG₀).model
      refine (hφ_tab W₀ _ hmem_v).mpr fun q hq ↦ ?_
      have hsubq : apply f_read q ⊆ CB :=
        ((mem_powersetIn (codeBase_mem (TransitiveModel.trans omega_mem
          (zfNat_mem_omega n)))).mp (apply_mem_codomain hfF hq)).2
      have heq_sl : apply f_read q = readSlice S_read q n := by
        ext c; rw [mem_readSlice]; constructor
        · intro hc
          exact ⟨hsubq hc, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hsubq hc⟩, q, hq, c, hsubq hc, rfl, hc⟩⟩
        · rintro ⟨_, hm⟩
          obtain ⟨_, q', _, c', _, he, hc'⟩ := ZFSet.mem_sep.mp hm
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hc'
      obtain ⟨B, hBm, hBev⟩ := hfEv q hq
      have hqm : q ∈ W₀ := subset_genericExtension _ hG₀.one_mem (TransitiveModel.trans Rₙ.P_mem hq)
      exact ⟨apply f_read q, heq_sl ▸ readSlice_mem hS_m hqm n,
        fun _ _ ↦ heq_sl ▸ mem_readSlice, B, hBm, hBev⟩
    obtain ⟨r₁, hr₁G₀, hfr₁⟩ := (truth_lemma hG₀ φ_tab hρ_tab_M hρ_tab_N).mp hrt_tab
    have hρ_bad_M : ∀ i, envOfList [check R₀.one (badOf σ),
        check R₀.one (roProjGraph (S.emb 0 n)), gDotN] i ∈ M.carrier := fun i ↦ by
      cases i with
      | zero => exact check_mem R₀.one_mem (hbad_mem σ hσ_nice)
      | succ i => cases i with
        | zero => exact check_mem R₀.one_mem hπ0.mem
        | succ i => cases i with
          | zero => exact hgDot_m
          | succ _ => exact empty_mem _
    have hρ_bad_N : ∀ i, IsName R₀.P (envOfList [check R₀.one (badOf σ),
        check R₀.one (roProjGraph (S.emb 0 n)), gDotN] i) := fun i ↦ by
      cases i with
      | zero => exact isName_check R₀.one_mem_P _
      | succ i => cases i with
        | zero => exact isName_check R₀.one_mem_P _
        | succ i => cases i with
          | zero => exact hgDot_n
          | succ _ => exact isName_empty _
    have hrt_bad : Realize (genericExtension M.carrier R₀.P G₀) φ_bad
        (val G₀ ∘ envOfList [check R₀.one (badOf σ),
          check R₀.one (roProjGraph (S.emb 0 n)), gDotN]) := by
      have hρ_v : val G₀ ∘ envOfList [check R₀.one (badOf σ),
          check R₀.one (roProjGraph (S.emb 0 n)), gDotN] =
          envOfList [badOf σ, roProjGraph (S.emb 0 n), genericSet R₀ G₀] := by
        funext i; cases i with
        | zero => exact val_check hG₀.one_mem _
        | succ i => cases i with
          | zero => exact val_check hG₀.one_mem _
          | succ i => cases i with
            | zero => exact hval_gDot hG₀
            | succ _ => exact val_empty G₀
      rw [hρ_v]
      have hmem_v : ∀ i, envOfList [badOf σ, roProjGraph (S.emb 0 n), genericSet R₀ G₀] i ∈ W₀ :=
        fun i ↦ by
          cases i with
          | zero => exact subset_genericExtension _ hG₀.one_mem (hbad_mem σ hσ_nice)
          | succ i => cases i with
            | zero => exact subset_genericExtension _ hG₀.one_mem hπ0.mem
            | succ i => cases i with
              | zero => exact genericSet_mem_genericExtension R₀ hG₀.toIsFilter
              | succ _ => exact empty_mem _
      have : TransitiveModel (genericExtension M.carrier R₀.P G₀) := (M.extend R₀ hG₀).model
      refine (hφ_bad W₀ _ hmem_v).mpr fun w hw ↦ ?_
      obtain ⟨_, q, hq, r, hr, rfl, hdisj⟩ := ZFSet.mem_sep.mp hw
      refine ⟨q, subset_genericExtension _ hG₀.one_mem (TransitiveModel.trans Rₙ.P_mem hq),
        r, subset_genericExtension _ hG₀.one_mem (TransitiveModel.trans Rₙ.P_mem hr), rfl,
        fun b _ hrb hbG₀ ↦ ?_⟩
      have hbG₀' : b ∈ G₀ := (mem_genericSet hG₀.subset).mp hbG₀
      have hb_eq := apply_eq_of_mem (isFunction_of_isFunc hπ0.func) hrb
      have hrQ : r ∈ quotientCarrier R₀ Rₙ (roProjGraph (S.emb 0 n)) G₀ :=
        (mem_quotientCarrier (hπ := hπ0) hG₀).mpr ⟨hr, hb_eq ▸ hbG₀'⟩
      obtain ⟨Gₙ, hGₙ, hrGₙ, hproj⟩ := exists_generic_of_mem_quotient hπ0 hG₀ hrQ
      have hsubq : apply f_read q ⊆ CB :=
        ((mem_powersetIn (codeBase_mem (TransitiveModel.trans omega_mem
          (zfNat_mem_omega n)))).mp (apply_mem_codomain hfF hq)).2
      have hread_eq : readSlice (val G₀ σ) q n = apply f_read q := by
        rw [hσ_val]; ext c; rw [mem_readSlice]; constructor
        · rintro ⟨_, hm⟩
          obtain ⟨_, q', _, c', _, he, hc'⟩ := ZFSet.mem_sep.mp hm
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hc'
        · intro hc
          exact ⟨hsubq hc, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hsubq hc⟩, q, hq, c, hsubq hc, rfl, hc⟩⟩
      have hρ_ev_M : ∀ i, envOfList [mapNice σ, check Rₙ.one q, check Rₙ.one CB,
          check Rₙ.one (zfNat n), iterZName S n] i ∈ M.carrier :=
        envOfList_forall (empty_mem _) fun y hy ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
          rcases hy with rfl | rfl | rfl | rfl | rfl
          · exact hmap_mem σ (TransitiveModel.trans hniceM hσ_nice)
          · exact check_mem Rₙ.one_mem (TransitiveModel.trans Rₙ.P_mem hq)
          · exact check_mem Rₙ.one_mem hCBm
          · exact check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
          · exact (iterZName_isName S n).mem
      have hρ_ev_N : ∀ i, IsName Rₙ.P (envOfList [mapNice σ, check Rₙ.one q, check Rₙ.one CB,
          check Rₙ.one (zfNat n), iterZName S n] i) := fun i ↦ by
        cases i with
        | zero => exact hmap_isName σ hσ_nice
        | succ i => cases i with
          | zero => exact isName_check Rₙ.one_mem_P _
          | succ i => cases i with
            | zero => exact isName_check Rₙ.one_mem_P _
            | succ i => cases i with
              | zero => exact isName_check Rₙ.one_mem_P _
              | succ i => cases i with
                | zero => exact (iterZName_isName S n).isName
                | succ _ => exact isName_empty _
      rcases hdisj with ⟨hrq, hfn⟩ | ⟨hinc, hfp⟩
      · have hqGₙ : q ∈ Gₙ := hGₙ.upward hrGₙ hq hrq
        have hnev := (truth_lemma hGₙ φ_ev.not hρ_ev_M hρ_ev_N).mpr ⟨r, hrGₙ, hfn⟩
        have hev := (hfRead Gₙ hGₙ hproj q hq).mp hqGₙ
        have hEv_q : let G₀' := projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ
            let hG₀' : IsGeneric R₀ G₀' := projImage_generic hπ0 hGₙ
            let W₀' := (M.extend R₀ hG₀').carrier
            ∃ B ∈ W₀', HasEval W₀' (cantorRealsIn W₀') (zfNat n) (readSlice (val G₀' σ) q n) B := by
          obtain ⟨B, hBm, hBev⟩ := hfEv q hq
          have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
              (h1 : IsGeneric R₀ H₁) (h2 : IsGeneric R₀ H₂),
              (∃ B ∈ (M.extend R₀ h1).carrier,
                HasEval (M.extend R₀ h1).carrier (cantorRealsIn (M.extend R₀ h1).carrier)
                  (zfNat n) (readSlice (val H₁ σ) q n) B) →
              ∃ B ∈ (M.extend R₀ h2).carrier,
                HasEval (M.extend R₀ h2).carrier (cantorRealsIn (M.extend R₀ h2).carrier)
                  (zfNat n) (readSlice (val H₂ σ) q n) B := by rintro _ _ rfl _ _; exact id
          exact aux hproj.symm hG₀ (projImage_generic hπ0 hGₙ) ⟨B, hBm, by rwa [hread_eq]⟩
        have hre := (hreal_ev hGₙ hσ_nice hq hEv_q).mpr (by rw [hproj, hread_eq]; exact hev)
        exact hnev hre
      · have hq_not : q ∉ Gₙ := fun hqGₙ ↦ hinc (hGₙ.directed hrGₙ hqGₙ |> fun ⟨w, hw, hwr, hwq⟩ ↦
          ⟨w, hGₙ.subset hw, hwr, hwq⟩)
        have htr := (truth_lemma hGₙ φ_ev hρ_ev_M hρ_ev_N).mpr ⟨r, hrGₙ, hfp⟩
        have hEv_q : let G₀' := projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ
            let hG₀' : IsGeneric R₀ G₀' := projImage_generic hπ0 hGₙ
            let W₀' := (M.extend R₀ hG₀').carrier
            ∃ B ∈ W₀', HasEval W₀' (cantorRealsIn W₀') (zfNat n) (readSlice (val G₀' σ) q n) B := by
          obtain ⟨B, hBm, hBev⟩ := hfEv q hq
          have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
              (h1 : IsGeneric R₀ H₁) (h2 : IsGeneric R₀ H₂),
              (∃ B ∈ (M.extend R₀ h1).carrier,
                HasEval (M.extend R₀ h1).carrier (cantorRealsIn (M.extend R₀ h1).carrier)
                  (zfNat n) (readSlice (val H₁ σ) q n) B) →
              ∃ B ∈ (M.extend R₀ h2).carrier,
                HasEval (M.extend R₀ h2).carrier (cantorRealsIn (M.extend R₀ h2).carrier)
                  (zfNat n) (readSlice (val H₂ σ) q n) B := by rintro _ _ rfl _ _; exact id
          exact aux hproj.symm hG₀ (projImage_generic hπ0 hGₙ) ⟨B, hBm, by rwa [hread_eq]⟩
        have hev := (hreal_ev hGₙ hσ_nice hq hEv_q).mp htr
        rw [hproj, hread_eq] at hev
        exact hq_not ((hfRead Gₙ hGₙ hproj q hq).mpr hev)
    obtain ⟨r₂, hr₂G₀, hfr₂⟩ := (truth_lemma hG₀ φ_bad hρ_bad_M hρ_bad_N).mp hrt_bad
    obtain ⟨r₃, hr₃G₀, hr₃p, hr₃1⟩ := hG₀.directed hpG₀ hr₁G₀
    obtain ⟨r₄, hr₄G₀, hr₄3, hr₄2⟩ := hG₀.directed hr₃G₀ hr₂G₀
    exact ⟨r₄, ZFSet.mem_sep.mpr ⟨hG₀.subset hr₄G₀, σ, hσ_nice, hG₀.subset hr₄G₀, hσ_nice,
      hfr₁.mono (hr₄3.trans hr₃1), hfr₂.mono hr₄2⟩, hr₄3.trans hr₃p⟩
  obtain ⟨A, hAant, hAsub, hAmaxD⟩ := exists_max_antichain_in_subset R₀ hDm ZFSet.sep_subset
  obtain ⟨hAm, -, hAanti⟩ := (mem_antichainsIn R₀).mp hAant
  have hAmax : ∀ r ∈ R₀.P, ∃ a ∈ A, R₀.Compat r a := fun r hr ↦ by
    obtain ⟨d, hdD, hdr⟩ := hDd r hr
    obtain ⟨a, haA, w, hw, hwd, hwa⟩ := hAmaxD d hdD
    exact ⟨a, haA, w, hw, hwd.trans hdr, hwa⟩
  have hsel_def : Definable2 M.carrier fun p σ ↦ p ∈ A ∧ GoodPair p σ := by
    have _ : A ∈ M.carrier := hAm
    zfdef [hdef_GoodPair]
  obtain ⟨sel, hselm, hself, hselr⟩ := exists_selector_of_definable hAm hniceM hsel_def
    fun p hp ↦ by
      obtain ⟨_, σ, hσ, hg⟩ := ZFSet.mem_sep.mp (hAsub hp)
      exact ⟨σ, hσ, hp, hg⟩
  -- Mix `sel p` over the maximal antichain `A`.
  let σ_mix := ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ x ∈ domPool, ∃ r ∈ R₀.P, ∃ r' ∈ R₀.P,
    ZFSet.pair (check R₀.one x) r ∈ apply sel a ∧ R₀.Le r' r ∧ R₀.Le r' a ∧
    z = ZFSet.pair (check R₀.one x) r') (ZFSet.prod (dom (check R₀.one domPool)) R₀.P)
  have hmix_m : σ_mix ∈ M.carrier := by
    have _ : A ∈ M.carrier := hAm
    have _ : domPool ∈ M.carrier := hdomM
    have _ : R₀.P ∈ M.carrier := R₀.P_mem
    have _ : R₀.le ∈ M.carrier := R₀.le_mem
    have _ : sel ∈ M.carrier := hselm
    have _ : nicePool ∈ M.carrier := hniceM
    have _ : R₀.one ∈ M.carrier := R₀.one_mem
    have hck0 : Definable2 M.carrier fun x y ↦ y = check R₀.one x :=
      definable2_check (M := M.carrier) R₀.one_mem
    have hle := CapturePatterns.le_def R₀
    have hd : Definable1 M.carrier fun z ↦
        ∃ a ∈ A, ∃ sa ∈ nicePool, ZFSet.pair a sa ∈ sel ∧
          ∃ x ∈ domPool, ∃ r ∈ R₀.P, ∃ r' ∈ R₀.P,
            ∃ cx ∈ M.carrier, cx = check R₀.one x ∧
            ZFSet.pair cx r ∈ sa ∧ R₀.Le r' r ∧ R₀.Le r' a ∧ z = ZFSet.pair cx r' := by
      zfdef [hck0, hle]
    exact sep_mem_of_definable (hd.of_iff fun z _ ↦
      exists_congr fun a ↦ and_congr_right fun ha ↦ by
        constructor
        · rintro ⟨sa, _, hsa, x, hx, r, hr, r', hr', cx, _, hcx, hm, h1, h2, hz⟩
          have hse : sa = apply sel a :=
            (apply_eq_of_mem (isFunction_of_isFunc hself) hsa).symm
          exact ⟨x, hx, r, hr, r', hr', hse ▸ hcx ▸ hm, h1, h2, hcx ▸ hz⟩
        · rintro ⟨x, hx, r, hr, r', hr', hm, h1, h2, hz⟩
          exact ⟨apply sel a, apply_mem_codomain hself ha,
            pair_apply_mem (isFunction_of_isFunc hself) ((dom_eq_of_isFunc hself).symm ▸ ha),
            x, hx, r, hr, r', hr', check R₀.one x,
            check_mem R₀.one_mem (TransitiveModel.trans hdomM hx), rfl, hm, h1, h2, hz⟩)
      (prod_mem (dom_mem (check_mem R₀.one_mem hdomM)) R₀.P_mem)
  have hmix_n : IsName R₀.P σ_mix := isName_iff.mpr fun z hz ↦ by
    obtain ⟨hm, _⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨c, hc, r', hr', rfl⟩ := ZFSet.mem_prod.mp hm
    obtain ⟨x, _, rfl⟩ := hmem_checks0.mp hc
    exact ⟨_, _, rfl, hr', isName_check R₀.one_mem_P x⟩
  refine ⟨σ_mix, hmix_m, hmix_n, fun G₀ hG₀ ↦ ?_⟩
  let W₀ := (M.extend R₀ hG₀).carrier
  -- Find the unique `a ∈ A ∩ G₀`.
  let DA := ZFSet.sep (fun r ↦ ∃ a ∈ A, R₀.Le r a) R₀.P
  have hDAm : DA ∈ M.carrier := by
    have _ : A ∈ M.carrier := hAm; have _ : R₀.P ∈ M.carrier := R₀.P_mem
    have _ : R₀.le ∈ M.carrier := R₀.le_mem; have hle := CapturePatterns.le_def R₀
    exact sep_mem_of_definable (by zfdef [hle]) R₀.P_mem
  have hDAd : R₀.IsDense DA := fun r hr ↦ by
    obtain ⟨a, ha, w, hw, hwr, hwa⟩ := hAmax r hr
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, ha, hwa⟩, hwr⟩
  obtain ⟨r₀, hr₀G₀, hr₀D⟩ := hG₀.meets_dense DA hDAm hDAd
  obtain ⟨_, a, haA, hr₀a⟩ := ZFSet.mem_sep.mp hr₀D
  have haG₀ : a ∈ G₀ := hG₀.upward hr₀G₀ (ZFSet.sep_subset (hAsub haA)) hr₀a
  let σ := apply sel a
  have hσ_nice : σ ∈ nicePool := apply_mem_codomain hself haA
  have hgood : GoodPair a σ := (hselr a haA).2
  have hmix_val : val G₀ σ_mix = val G₀ σ := by
    have hσsub := ((mem_powersetIn (prod_mem (dom_mem (check_mem R₀.one_mem hdomM))
      R₀.P_mem)).mp hσ_nice).2
    ext y; constructor
    · intro hy
      obtain ⟨c, r', hcr', hr'G₀, rfl⟩ := Forcing.mem_val.mp hy
      obtain ⟨_, a', ha'A, x, _, r, hr, _, _, hxr, hr'r, hr'a', heq⟩ := ZFSet.mem_sep.mp hcr'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have ha'G₀ : a' ∈ G₀ := hG₀.upward hr'G₀ (ZFSet.sep_subset (hAsub ha'A)) hr'a'
      have haeq : a' = a := by
        by_contra hne
        exact hAanti a' ha'A a haA hne
          (hG₀.directed ha'G₀ haG₀ |> fun ⟨w, hw, h1, h2⟩ ↦ ⟨w, hG₀.subset hw, h1, h2⟩)
      subst haeq
      have hrG₀ : r ∈ G₀ := hG₀.upward hr'G₀ hr hr'r
      exact Forcing.mem_val.mpr ⟨_, _, hxr, hrG₀, rfl⟩
    · intro hy
      obtain ⟨c, r, hcr, hrG₀, rfl⟩ := Forcing.mem_val.mp hy
      have hpr := ZFSet.pair_mem_prod.mp (hσsub hcr)
      obtain ⟨x, hx, hce⟩ := hmem_checks0.mp hpr.1
      rw [hce]
      obtain ⟨r', hr'G₀, hr'r, hr'a⟩ := hG₀.directed hrG₀ haG₀
      have hmem : ZFSet.pair (check R₀.one x) r' ∈ σ_mix :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hmem_checks0.mpr ⟨x, hx, rfl⟩, hG₀.subset hr'G₀⟩,
          a, haA, x, hx, r, hpr.2, r', hG₀.subset hr'G₀, hce ▸ hcr, hr'r, hr'a, rfl⟩
      exact Forcing.mem_val.mpr ⟨_, _, hmem, hr'G₀, rfl⟩
  rw [hmix_val]
  have hσm : σ ∈ M.carrier := TransitiveModel.trans hniceM hσ_nice
  have hσn := hname_of_nice σ hσ_nice
  have htab_r : Realize (genericExtension M.carrier R₀.P G₀) φ_tab
      (val G₀ ∘ envOfList [σ, check R₀.one Rₙ.P, check R₀.one CB, check R₀.one (zfNat n)]) :=
    (truth_lemma hG₀ φ_tab
      (fun i ↦ by cases i with | zero => exact hσm | succ i => cases i with
        | zero => exact check_mem R₀.one_mem Rₙ.P_mem | succ i => cases i with
        | zero => exact check_mem R₀.one_mem hCBm | succ i => cases i with
        | zero => exact check_mem R₀.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
        | succ _ => exact empty_mem _)
      (fun i ↦ by cases i with | zero => exact hσn | succ i => cases i with
        | zero => exact isName_check R₀.one_mem_P _ | succ i => cases i with
        | zero => exact isName_check R₀.one_mem_P _ | succ i => cases i with
        | zero => exact isName_check R₀.one_mem_P _ | succ _ => exact isName_empty _)).mpr
      ⟨a, haG₀, hgood.2.2.1⟩
  have hbad_r : Realize (genericExtension M.carrier R₀.P G₀) φ_bad
      (val G₀ ∘ envOfList [check R₀.one (badOf σ),
        check R₀.one (roProjGraph (S.emb 0 n)), gDotN]) :=
    (truth_lemma hG₀ φ_bad
      (envOfList_forall (empty_mem _) fun y hy ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
        rcases hy with rfl | rfl | rfl
        · exact check_mem R₀.one_mem (hbad_mem σ hσ_nice)
        · exact check_mem R₀.one_mem hπ0.mem
        · exact hgDot_m)
      (envOfList_forall (isName_empty _) fun y hy ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
        rcases hy with rfl | rfl | rfl
        · exact isName_check R₀.one_mem_P _
        · exact isName_check R₀.one_mem_P _
        · exact hgDot_n)).mpr ⟨a, haG₀, hgood.2.2.2⟩
  have htab_s : ∀ q ∈ Rₙ.P, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) (readSlice (val G₀ σ) q n) B := by
    have : TransitiveModel (genericExtension M.carrier R₀.P G₀) := (M.extend R₀ hG₀).model
    have hρv : val G₀ ∘ envOfList [σ, check R₀.one Rₙ.P, check R₀.one CB, check R₀.one (zfNat n)] =
        envOfList [val G₀ σ, Rₙ.P, CB, zfNat n] := by
      funext i; match i with
      | 0 => rfl
      | 1 => exact val_check hG₀.one_mem _
      | 2 => exact val_check hG₀.one_mem _
      | 3 => exact val_check hG₀.one_mem _
      | _ + 4 => exact val_empty G₀
    rw [hρv] at htab_r
    have hall := (hφ_tab W₀ _ (envOfList_forall (empty_mem _) fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl
      · exact ⟨σ, hσm, hσn, rfl⟩
      · exact subset_genericExtension _ hG₀.one_mem Rₙ.P_mem
      · exact subset_genericExtension _ hG₀.one_mem hCBm
      · exact subset_genericExtension _ hG₀.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))).mp htab_r
    intro q hq
    obtain ⟨C, hCm, hCeq, B, hBm, hBev⟩ := hall q hq
    have hSl_m : readSlice (val G₀ σ) q n ∈ W₀ :=
      readSlice_mem (show val G₀ σ ∈ W₀ from ⟨σ, hσm, hσn, rfl⟩)
        (subset_genericExtension _ hG₀.one_mem (TransitiveModel.trans Rₙ.P_mem hq)) n
    have heq := readSlice_eq_of_iff rfl hCm hSl_m hCeq
    exact ⟨B, hBm, heq ▸ hBev⟩
  have hno_bad : ∀ q ∈ Rₙ.P, ∀ r ∈ Rₙ.P, ZFSet.pair q r ∈ badOf σ →
      apply (roProjGraph (S.emb 0 n)) r ∉ G₀ := by
    have : TransitiveModel (genericExtension M.carrier R₀.P G₀) := (M.extend R₀ hG₀).model
    have hρv : val G₀ ∘ envOfList [check R₀.one (badOf σ),
        check R₀.one (roProjGraph (S.emb 0 n)), gDotN] =
        envOfList [badOf σ, roProjGraph (S.emb 0 n), genericSet R₀ G₀] := by
      funext i; match i with
      | 0 => exact val_check hG₀.one_mem _
      | 1 => exact val_check hG₀.one_mem _
      | 2 => exact hval_gDot hG₀
      | _ + 3 => exact val_empty G₀
    rw [hρv] at hbad_r
    have hall := (hφ_bad W₀ _ (envOfList_forall (empty_mem _) fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl
      · exact subset_genericExtension _ hG₀.one_mem (hbad_mem σ hσ_nice)
      · exact subset_genericExtension _ hG₀.one_mem hπ0.mem
      · exact genericSet_mem_genericExtension R₀ hG₀.toIsFilter)).mp hbad_r
    intro q _ r hr hqr
    obtain ⟨q', _, r', _, he, hno⟩ := hall _ hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hbm := subset_genericExtension _ hG₀.one_mem
      (TransitiveModel.trans R₀.P_mem (apply_mem_codomain hπ0.func hr))
    intro hbG₀
    exact hno _ hbm (pair_apply_mem (isFunction_of_isFunc hπ0.func)
      ((dom_eq_of_isFunc hπ0.func).symm ▸ hr)) ((mem_genericSet hG₀.subset).mpr hbG₀)
  refine ⟨htab_s, fun Gₙ hGₙ hproj q hq ↦ ?_⟩
  have hρ_ev_M : ∀ i, envOfList [mapNice σ, check Rₙ.one q, check Rₙ.one CB,
      check Rₙ.one (zfNat n), iterZName S n] i ∈ M.carrier :=
    envOfList_forall (empty_mem _) fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl
      · exact hmap_mem σ hσm
      · exact check_mem Rₙ.one_mem (TransitiveModel.trans Rₙ.P_mem hq)
      · exact check_mem Rₙ.one_mem hCBm
      · exact check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      · exact (iterZName_isName S n).mem
  have hρ_ev_N : ∀ i, IsName Rₙ.P (envOfList [mapNice σ, check Rₙ.one q, check Rₙ.one CB,
      check Rₙ.one (zfNat n), iterZName S n] i) :=
    envOfList_forall (isName_empty _) fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl
      · exact hmap_isName σ hσ_nice
      · exact isName_check Rₙ.one_mem_P _
      · exact isName_check Rₙ.one_mem_P _
      · exact isName_check Rₙ.one_mem_P _
      · exact (iterZName_isName S n).isName
  constructor
  · intro hqGₙ
    by_contra hnev
    have hnr : Realize (genericExtension M.carrier Rₙ.P Gₙ) φ_ev.not
        (val Gₙ ∘ envOfList [mapNice σ, check Rₙ.one q, check Rₙ.one CB,
          check Rₙ.one (zfNat n), iterZName S n]) := fun h ↦
      have hEv_q : let G₀' := projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ
          let hG₀' : IsGeneric R₀ G₀' := projImage_generic hπ0 hGₙ
          let W₀' := (M.extend R₀ hG₀').carrier
          ∃ B ∈ W₀', HasEval W₀' (cantorRealsIn W₀') (zfNat n) (readSlice (val G₀' σ) q n) B := by
        have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h1 : IsGeneric R₀ H₁) (h2 : IsGeneric R₀ H₂),
            (∃ B ∈ (M.extend R₀ h1).carrier,
              HasEval (M.extend R₀ h1).carrier (cantorRealsIn (M.extend R₀ h1).carrier)
                (zfNat n) (readSlice (val H₁ σ) q n) B) →
            ∃ B ∈ (M.extend R₀ h2).carrier,
              HasEval (M.extend R₀ h2).carrier (cantorRealsIn (M.extend R₀ h2).carrier)
                (zfNat n) (readSlice (val H₂ σ) q n) B := by rintro _ _ rfl _ _; exact id
        exact aux hproj.symm hG₀ (projImage_generic hπ0 hGₙ) (htab_s q hq)
      hnev (hproj ▸ (hreal_ev hGₙ hσ_nice hq hEv_q).mp h)
    obtain ⟨r₁, hr₁Gₙ, hfn⟩ := (truth_lemma hGₙ φ_ev.not hρ_ev_M hρ_ev_N).mp hnr
    obtain ⟨r, hrGₙ, hrr₁, hrq⟩ := hGₙ.directed hr₁Gₙ hqGₙ
    have hmem_b : ZFSet.pair q r ∈ badOf σ := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hGₙ.subset hrGₙ⟩, q, hq, r, hGₙ.subset hrGₙ, rfl,
        .inl ⟨hrq, hfn.mono hrr₁⟩⟩
    exact hno_bad q hq r (hGₙ.subset hrGₙ) hmem_b
      (hproj ▸ ⟨apply_mem_codomain hπ0.func (hGₙ.subset hrGₙ), r, hrGₙ,
        R₀.le_refl _ (apply_mem_codomain hπ0.func (hGₙ.subset hrGₙ))⟩)
  · intro hev
    by_contra hq_not
    have htr : Realize (genericExtension M.carrier Rₙ.P Gₙ) φ_ev
        (val Gₙ ∘ envOfList [mapNice σ, check Rₙ.one q, check Rₙ.one CB,
          check Rₙ.one (zfNat n), iterZName S n]) :=
      have hEv_q : let G₀' := projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ
          let hG₀' : IsGeneric R₀ G₀' := projImage_generic hπ0 hGₙ
          let W₀' := (M.extend R₀ hG₀').carrier
          ∃ B ∈ W₀', HasEval W₀' (cantorRealsIn W₀') (zfNat n) (readSlice (val G₀' σ) q n) B := by
        have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h1 : IsGeneric R₀ H₁) (h2 : IsGeneric R₀ H₂),
            (∃ B ∈ (M.extend R₀ h1).carrier,
              HasEval (M.extend R₀ h1).carrier (cantorRealsIn (M.extend R₀ h1).carrier)
                (zfNat n) (readSlice (val H₁ σ) q n) B) →
            ∃ B ∈ (M.extend R₀ h2).carrier,
              HasEval (M.extend R₀ h2).carrier (cantorRealsIn (M.extend R₀ h2).carrier)
                (zfNat n) (readSlice (val H₂ σ) q n) B := by rintro _ _ rfl _ _; exact id
        exact aux hproj.symm hG₀ (projImage_generic hπ0 hGₙ) (htab_s q hq)
      (hreal_ev hGₙ hσ_nice hq hEv_q).mpr (by rw [hproj]; exact hev)
    obtain ⟨r₁, hr₁Gₙ, hfp⟩ := (truth_lemma hGₙ φ_ev hρ_ev_M hρ_ev_N).mp htr
    let D_dec := ZFSet.sep (fun r ↦ Rₙ.Le r q ∨ ¬ Rₙ.Compat r q) Rₙ.P
    have hDd' : D_dec ∈ M.carrier := by
      have _ : Rₙ.P ∈ M.carrier := Rₙ.P_mem; have _ : Rₙ.le ∈ M.carrier := Rₙ.le_mem
      have _ : q ∈ M.carrier := TransitiveModel.trans Rₙ.P_mem hq
      have hle := CapturePatterns.le_def Rₙ; have hcp := compat_def Rₙ
      exact sep_mem_of_definable (by zfdef [hle, hcp]) Rₙ.P_mem
    obtain ⟨r₂, hr₂Gₙ, hr₂D⟩ := hGₙ.meets_dense D_dec hDd' fun r hr ↦ by
      by_cases hc : Rₙ.Compat r q
      · obtain ⟨w, hw, hwr, hwq⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwq⟩, hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, Rₙ.le_refl r hr⟩
    have hinc : ¬ Rₙ.Compat r₂ q := (ZFSet.mem_sep.mp hr₂D).2.elim
      (fun hle ↦ (hq_not (hGₙ.upward hr₂Gₙ hq hle)).elim) id
    obtain ⟨r, hrGₙ, hrr₁, hrr₂⟩ := hGₙ.directed hr₁Gₙ hr₂Gₙ
    have hinc' : ¬ Rₙ.Compat r q := fun ⟨w, hw, hwr, hwq⟩ ↦ hinc ⟨w, hw, hwr.trans hrr₂, hwq⟩
    have hmem_b : ZFSet.pair q r ∈ badOf σ := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hGₙ.subset hrGₙ⟩, q, hq, r, hGₙ.subset hrGₙ, rfl,
        .inr ⟨hinc', hfp.mono hrr₁⟩⟩
    exact hno_bad q hq r (hGₙ.subset hrGₙ) hmem_b
      (hproj ▸ ⟨apply_mem_codomain hπ0.func (hGₙ.subset hrGₙ), r, hrGₙ,
        R₀.le_refl _ (apply_mem_codomain hπ0.func (hGₙ.subset hrGₙ))⟩)

end TopologyByExample.Forcing.CaptureWideModels
