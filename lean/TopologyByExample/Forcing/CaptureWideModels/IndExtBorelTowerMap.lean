/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTower
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeStepDone
public import TopologyByExample.Forcing.CaptureWideModels.BorelCodeLift
public import TopologyByExample.Forcing.CaptureTheta.FanReadAllSeq
public import TopologyByExample.Forcing.CaptureTheta.FanLimits

/-!
# Reading-table pullback, joint codes, and `TowerRO` transport for Case 2 steps

Completes `towerRO_case2_borel_step : TowerRO S'` for a Case 2 Borel-cone
(`C_l ↾ B`) successor step `S' : RemapStageData s c P_tag (insert δ δ)` over
`S : RemapStageData s c P_tag δ`:

1. `borelShiftEmb`: restricts `roCompleteEmbed (S.emb (l + n) k)` to the shifted
   tower `T_shift := R.toReadTableTower.shift_borel l hq₀`, satisfying all
   hypotheses of `towerRO_of_dense_roMap_tower`.
2. `read_tab_generic_of_padLeft`: shows that pulling back `read_tab n` along
   `dropFirst l n z_{l+n}` yields an `IsGeneric (roPoset (S.iters n).poset)`
   filter `G_n_ro` with `val G_n_ro (iterZName S n) = dropFirst l n z_{l+n}`.
3. `exists_joint_code_of_name`: lifts a `R_n`-name `σ` for a flattened
   countable-rank Cantor code (arity `l`) to a `W₀`-Cantor code `C_joint`
   (arity `n + l`) via `exists_flat_antichain_table`, `exists_read_code_rec`,
   and `childCode_spec`.
4. `nonpos_fiber_false_of_padLeft`: proves that every non-positive
   `W_n`-Borel code in `l` variables fails at `takeFirst l n z_{l+n}` via
   `HasPosExt.pos_ext_swap`, `hasEval_swapBlocksCode`, and
   `R.code_nonpos_false`.
5. `towerRO_case2_borel_step`: constructs the dense monotone
   compatibility-reflecting maps `(S'.iters n).poset → roPoset (T_shift.order n)`
   and applies `towerRO_of_dense_roMap_tower`.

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

/-! ### 1. Small cast and `roPoset` helpers -/

private theorem roPoset_eq_of_iters_eq (S : RemapStageData s c P_tag δ) {a b : ℕ}
    (h : a = b) : roPoset (S.iters a).poset = roPoset (S.iters b).poset := by
  subst h; rfl

private theorem roFilter_eq_of_iters_eq (S : RemapStageData s c P_tag δ) {a b : ℕ}
    (h : a = b) (G : Set ZFSet.{u}) :
    roFilter (S.iters a).poset G = roFilter (S.iters b).poset G := by
  subst h; rfl

private theorem roCompleteEmbed_apply_eq_of_iters_eq (S : RemapStageData s c P_tag δ)
    {a b k : ℕ} (h : a = b) (p : ZFSet.{u}) :
    apply (roCompleteEmbed (S.emb a k)).fn p = apply (roCompleteEmbed (S.emb b k)).fn p := by
  subst h; rfl

private theorem evalCodeOn_cast_W {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (h : V₁ = V₂) {m : ℕ} {C z : ZFSet.{u}} :
    evalCodeOn V₁ m C z ↔ evalCodeOn V₂ m C z := by subst h; exact Iff.rfl

private theorem hasEval_cast_W {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (h : V₁ = V₂) {X m C A : ZFSet.{u}} :
    HasEval V₁ X m C A ↔ HasEval V₂ X m C A := by subst h; exact Iff.rfl

private theorem positive_cast_W {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (h : V₁ = V₂) {X m A : ZFSet.{u}} :
    Positive V₁ X m A ↔ Positive V₂ X m A := by subst h; exact Iff.rfl

private theorem tuples_cast_W {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (h : V₁ = V₂) {m : ℕ} {z : ZFSet.{u}} :
    z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat m) ↔ z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat m) := by
  subst h; exact Iff.rfl

private theorem concatTuple_takeFirst_dropFirst_tm {W : Set ZFSet.{u}} [TransitiveModel W]
    {l n : ℕ} {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + n))) :
    concatTuple l n (takeFirst l n z) (dropFirst l n z) = z :=
  concatTuple_takeFirst_dropFirst cantorRealsIn_mem hz

private theorem takeFirst_mem_cantor {W : Set ZFSet.{u}} [TransitiveModel W]
    {l n : ℕ} {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + n))) :
    takeFirst l n z ∈ tuples W (cantorRealsIn W) (zfNat l) := by
  have hf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hz
  exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr
    (tuple_func fun i ↦ apply_mem_codomain hf (index_mem ⟨i.val, by omega⟩))

private theorem ro_inter_mem {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {A B : ZFSet.{u}} (hA : A ∈ (roPoset P).P) (hB : B ∈ (roPoset P).P)
    (hne : ∃ p, p ∈ A ∩ B) : A ∩ B ∈ (roPoset P).P := by
  have ⟨hAm, hAs, _, hAr⟩ := mem_roCarrier.mp hA
  have ⟨hBm, _, _, hBr⟩ := mem_roCarrier.mp hB
  obtain ⟨p₀, hp₀⟩ := hne
  refine mem_roCarrier.mpr ⟨inter_mem hAm hBm, fun _ hp ↦ hAs (ZFSet.mem_inter.mp hp).1,
    fun he ↦ ZFSet.notMem_empty p₀ (he ▸ hp₀), fun p hp hden ↦ ZFSet.mem_inter.mpr
      ⟨hAr p hp fun q hq hqp ↦ let ⟨r, hr, hrq⟩ := hden q hq hqp
          ⟨r, (ZFSet.mem_inter.mp hr).1, hrq⟩,
       hBr p hp fun q hq hqp ↦ let ⟨r, hr, hrq⟩ := hden q hq hqp
          ⟨r, (ZFSet.mem_inter.mp hr).2, hrq⟩⟩⟩

private theorem ro_cone_in_roPoset_le {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {A B : ZFSet.{u}} (hA : A ∈ (roPoset P).P) (hB : B ∈ (roPoset P).P) :
    (roPoset (roPoset P)).Le (roCone (roPoset P) A) (roCone (roPoset P) B) ↔ A ⊆ B := by
  have hmc : ∀ {C D : ZFSet.{u}}, C ∈ roCone (roPoset P) D ↔
      C ∈ (roPoset P).P ∧ ∀ E ∈ (roPoset P).P, (roPoset P).Le E C → (roPoset P).Compat E D :=
    fun {C D} ↦ (mem_roClose (P := roPoset P)).trans (and_congr_right fun _ ↦
      forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
        ⟨fun ⟨F, hF, hcomp⟩ ↦ by rw [ZFSet.mem_singleton] at hF; subst hF; exact hcomp,
         fun hcomp ↦ ⟨D, ZFSet.mem_singleton.mpr rfl, hcomp⟩⟩)
  have hsub_c : ∀ {C D : ZFSet.{u}}, C ∈ (roPoset P).P → D ∈ (roPoset P).P →
      (C ∈ roCone (roPoset P) D ↔ (roPoset P).Le C D) := fun {C D} hC hD ↦ by
    constructor
    · intro h
      have hcd := (hmc.mp h).2
      refine roPoset_le.mpr ⟨hC, hD, fun p hpC ↦ ?_⟩
      by_contra hpD
      have hnot : ¬ ∀ q ∈ P.P, P.Le q p → ∃ a ∈ D, P.Compat q a :=
        fun ha ↦ hpD ((mem_roCarrier.mp hD).2.2.2 p ((mem_roCarrier.mp hC).2.1 hpC) ha)
      push Not at hnot
      obtain ⟨q, hqP, hqp, hno⟩ := hnot
      have hqC : q ∈ C := ro_down hC hpC hqp
      obtain ⟨E, hE, hEq, hED⟩ := hcd (roCone P q) (roCone_mem_ro hqP)
        (roPoset_le.mpr ⟨roCone_mem_ro hqP, hC, roCone_sub_of_mem hC hqC⟩)
      obtain ⟨r, hrE⟩ := ro_nonempty hE
      have hrP := (mem_roCarrier.mp hE).2.1 hrE
      have hrq : P.Compat r q := by
        have h1 := (roPoset_le.mp hEq).2.2 hrE
        obtain ⟨y, hy, hc⟩ := (mem_roClose.mp h1).2 r hrP (P.le_refl r hrP)
        rw [ZFSet.mem_singleton] at hy; rwa [hy] at hc
      obtain ⟨w, hwP, hwr, hwq⟩ := hrq
      have hwD : w ∈ D :=
        ro_down hD ((roPoset_le.mp hED).2.2 (ro_down hE hrE hwr)) (P.le_refl w hwP)
      exact hno w hwD ⟨w, hwP, hwq, P.le_refl w hwP⟩
    · intro hle
      exact hmc.mpr ⟨hC, fun E hE hEC ↦ ⟨E, hE, (roPoset P).le_refl E hE, hEC.trans hle⟩⟩
  constructor
  · intro h
    have hmem : A ∈ roCone (roPoset P) A := mem_roCone_self (P := roPoset P) hA
    exact (roPoset_le.mp ((hsub_c hA hB).mp ((roPoset_le.mp h).2.2 hmem))).2.2
  · intro hsub
    refine roPoset_le.mpr ⟨roCone_mem_ro hA, roCone_mem_ro hB, fun C hC ↦ ?_⟩
    have hCP : C ∈ (roPoset P).P := (hmc.mp hC).1
    exact (hsub_c hCP hB).mpr (((hsub_c hCP hA).mp hC).trans (roPoset_le.mpr ⟨hA, hB, hsub⟩))

private theorem ro_le_iff_roFilter_mem {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {A B : ZFSet.{u}} (hA : A ∈ (roPoset P).P) (hB : B ∈ (roPoset P).P) :
    A ⊆ B ↔ ∀ G, ∀ _hG : IsGeneric (roPoset P) G, A ∈ G → B ∈ G := by
  constructor
  · intro hsub G hG hAG
    exact hG.upward hAG hB (roPoset_le.mpr ⟨hA, hB, hsub⟩)
  · intro hall p hpA
    by_contra hpB
    have hmem_raw : p ∈ P.P := (mem_roCarrier.mp hA).2.1 hpA
    obtain ⟨_, _, _, hBr⟩ := mem_roCarrier.mp hB
    have hnot : ¬ ∀ q ∈ P.P, P.Le q p → ∃ a ∈ B, P.Compat q a :=
      fun h ↦ hpB (hBr p hmem_raw h)
    push Not at hnot
    obtain ⟨q, hqP, hqp, hno⟩ := hnot
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hqP
    have hqA : q ∈ A := ro_down hA hpA hqp
    have hAG : A ∈ roFilter P G := ⟨hA, q, hqG, hqA⟩
    have hBG := hall (roFilter P G) (Tools.ro_generic_of hG).1 hAG
    obtain ⟨_, r, hrG, hrB⟩ := hBG
    obtain ⟨w, hwG, hwr, hwq⟩ := hG.directed hrG hqG
    exact hno r hrB ⟨w, hG.subset hwG, hwq, hwr⟩

/-! ### 2. `borelShiftEmb`: commuting `CompleteEmbedding`s on `T_shift` -/

/-- Helper: restrict `roCompleteEmbed (S.emb (l + n) k)` to
`T_shift := R.toReadTableTower.shift_borel l hq₀`. -/
def borelShiftEmb {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (n k : ℕ) :
    let Ts := R.toReadTableTower.shift_borel l hq₀
    CompleteEmbedding (Ts.order n) (Ts.order (n + k)) := by
  intro Ts
  let RT := R.toReadTableTower
  let P_n := roPoset (S.iters (l + n)).poset
  let P_nk := roPoset (S.iters (l + (n + k))).poset
  let emb_raw := roCompleteEmbed (S.emb (l + n) k)
  have heq_idx : (l + n) + k = l + (n + k) := Nat.add_assoc l n k
  have hcast_le : ∀ {a b : ℕ} (h : a = b) (x y : ZFSet.{u}),
      (roPoset (S.iters a).poset).Le x y ↔ (roPoset (S.iters b).poset).Le x y := by
    intro a b h x y; subst h; exact Iff.rfl
  have hcast_mem : ∀ {a b : ℕ} (h : a = b) (x : ZFSet.{u}),
      x ∈ (roPoset (S.iters a).poset).P ↔ x ∈ (roPoset (S.iters b).poset).P := by
    intro a b h x; subst h; exact Iff.rfl
  have hcast_comp : ∀ {a b : ℕ} (h : a = b) (x y : ZFSet.{u}),
      (roPoset (S.iters a).poset).Compat x y ↔ (roPoset (S.iters b).poset).Compat x y := by
    intro a b h x y; subst h; exact Iff.rfl
  have hmem_emb : ∀ A ∈ P_n.P, apply emb_raw.fn A ∈ P_nk.P := fun A hA ↦
    (hcast_mem heq_idx _).mp (emb_raw.apply_mem_P hA)
  have hqb_n : RT.embed l n q₀ ∈ P_n.P := RT.embed_mem l n q₀ hq₀
  have hqb_eq : apply emb_raw.fn (RT.embed l n q₀) = RT.embed l (n + k) q₀ := by
    have h1 : apply emb_raw.fn (RT.embed l n q₀) = roEmbedRaw (S.emb (l + n) k) (RT.embed l n q₀) :=
      apply_roCompleteEmbed_bc (S.emb (l + n) k) hqb_n
    rw [h1]
    have h2 : roEmbedRaw (S.emb (l + n) k) (RT.embed l n q₀) =
        roEmbedFn (S.emb (l + n) k) (RT.embed l n q₀) := by
      ext q
      rw [mem_roEmbedRaw_of_ro (S.emb (l + n) k) hqb_n]
      dsimp only [roEmbedFn]
      rw [mem_roClose]
      refine and_congr_right fun _ ↦ forall₂_congr fun r _ ↦ imp_congr_right fun _ ↦ ?_
      constructor
      · rintro ⟨p, hp, hc⟩
        have hpP := (mem_roCarrier.mp hqb_n).2.1 hp
        refine ⟨apply (S.emb (l + n) k).fn p, ZFSet.mem_sep.mpr
          ⟨(S.emb (l + n) k).apply_mem_P hpP, p, hp,
           pair_apply_mem (isFunction_of_isFunc (S.emb (l + n) k).isFunc)
             ((dom_eq_of_isFunc (S.emb (l + n) k).isFunc).symm ▸ hpP)⟩, hc⟩
      · rintro ⟨y, hy, hc⟩
        obtain ⟨_, p, hp, hpe⟩ := ZFSet.mem_sep.mp hy
        have hye := apply_eq_of_mem (isFunction_of_isFunc (S.emb (l + n) k).isFunc) hpe
        exact ⟨p, hp, hye ▸ hc⟩
    exact h2.trans (RT.embed_add l n k q₀ hq₀).symm
  have hle_emb : ∀ {A B : ZFSet.{u}}, A ∈ P_n.P → B ∈ P_n.P →
      P_n.Le A B → P_nk.Le (apply emb_raw.fn A) (apply emb_raw.fn B) := fun hA hB hle ↦
    (hcast_le heq_idx _ _).mp (emb_raw.mono _ hA _ hB hle)
  have hf_def : Definable2 s.middle.carrier fun A B ↦
      A ∈ (Ts.order n).P ∧ B = apply emb_raw.fn A := by
    have _ : emb_raw.fn ∈ s.middle.carrier := emb_raw.fn_mem
    have _ : (Ts.order n).P ∈ s.middle.carrier := (Ts.order n).P_mem
    zfdef [def_app, app_mem]
  let f := ZFSet.pairSep (fun A B ↦ A ∈ (Ts.order n).P ∧ B = apply emb_raw.fn A)
    (Ts.order n).P (Ts.order (n + k)).P
  have hf_m : f ∈ s.middle.carrier :=
    pairSep_mem hf_def (Ts.order n).P_mem (Ts.order (n + k)).P_mem
  have hf_sub_P : ∀ A ∈ (Ts.order n).P, apply emb_raw.fn A ∈ (Ts.order (n + k)).P := fun A hA ↦ by
    have hA' : A ∈ ZFSet.sep (fun r ↦ P_n.Le r (RT.embed l n q₀)) P_n.P := hA
    obtain ⟨hAP, hAle⟩ := ZFSet.mem_sep.mp hA'
    change apply emb_raw.fn A ∈ ZFSet.sep (fun r ↦ P_nk.Le r (RT.embed l (n + k) q₀)) P_nk.P
    exact ZFSet.mem_sep.mpr ⟨hmem_emb A hAP, hqb_eq ▸ hle_emb hAP hqb_n hAle⟩
  have hf_func : ZFSet.IsFunc (Ts.order n).P (Ts.order (n + k)).P f :=
    ⟨Filling.pairSep_subset, fun A hA ↦
      ⟨apply emb_raw.fn A, Filling.pair_mem_pairSep.mpr ⟨hA, hf_sub_P A hA, hA, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
  have hf_app : ∀ A ∈ (Ts.order n).P, apply f A = apply emb_raw.fn A := fun A hA ↦
    apply_eq_of_mem (isFunction_of_isFunc hf_func)
      (Filling.pair_mem_pairSep.mpr ⟨hA, hf_sub_P A hA, hA, rfl⟩)
  have hmem_bp : ∀ {m : ℕ} {X : ZFSet.{u}}, X ∈ (Ts.order m).P →
      X ∈ (roPoset (S.iters (l + m)).poset).P ∧
      (roPoset (S.iters (l + m)).poset).Le X (RT.embed l m q₀) := fun {m X} hX ↦ by
    have hX' : X ∈ ZFSet.sep (fun r ↦
        (roPoset (S.iters (l + m)).poset).Le r (RT.embed l m q₀))
        (roPoset (S.iters (l + m)).poset).P := hX
    exact ZFSet.mem_sep.mp hX'
  have hmk_bp : ∀ {m : ℕ} {X : ZFSet.{u}},
      X ∈ (roPoset (S.iters (l + m)).poset).P →
      (roPoset (S.iters (l + m)).poset).Le X (RT.embed l m q₀) →
      X ∈ (Ts.order m).P := fun {m X} hXP hXle ↦ by
    change X ∈ ZFSet.sep (fun r ↦
        (roPoset (S.iters (l + m)).poset).Le r (RT.embed l m q₀))
        (roPoset (S.iters (l + m)).poset).P
    exact ZFSet.mem_sep.mpr ⟨hXP, hXle⟩
  refine ⟨f, hf_m, hf_func, ?_, ?_, ?_, ?_⟩
  · have h1 : (Ts.order n).one ∈ (Ts.order n).P := (Ts.order n).one_mem_P
    rw [hf_app _ h1]; exact hqb_eq
  · intro A hA B hB hle
    rw [hf_app A hA, hf_app B hB]
    obtain ⟨hAP, hAle⟩ := hmem_bp hA
    obtain ⟨hBP, hBle⟩ := hmem_bp hB
    have hAle' : P_nk.Le (apply emb_raw.fn A) (RT.embed l (n + k) q₀) :=
      hqb_eq ▸ hle_emb hAP hqb_n hAle
    have hBle' : P_nk.Le (apply emb_raw.fn B) (RT.embed l (n + k) q₀) :=
      hqb_eq ▸ hle_emb hBP hqb_n hBle
    exact (belowPoset_le (hB := RT.embed_mem l (n + k) q₀ hq₀)).mpr
      ⟨hle_emb hAP hBP ((belowPoset_le (hB := hqb_n)).mp hle).1, hAle', hBle'⟩
  · intro A hA B hB hinc ⟨W, hW, hWA, hWB⟩
    rw [hf_app A hA] at hWA; rw [hf_app B hB] at hWB
    obtain ⟨hAP, hAle⟩ := hmem_bp hA
    obtain ⟨hBP, hBle⟩ := hmem_bp hB
    obtain ⟨hWP, _⟩ := hmem_bp hW
    have hcomp_nk : (roPoset (S.iters ((l + n) + k)).poset).Compat
        (apply emb_raw.fn A) (apply emb_raw.fn B) :=
      (hcast_comp heq_idx _ _).mpr ⟨W, hWP,
        ((belowPoset_le (hB := RT.embed_mem l (n + k) q₀ hq₀)).mp hWA).1,
        ((belowPoset_le (hB := RT.embed_mem l (n + k) q₀ hq₀)).mp hWB).1⟩
    have hinc_n : ¬ P_n.Compat A B := fun ⟨Z, hZ, hZA, hZB⟩ ↦ by
      have hZ_b : Z ∈ (Ts.order n).P := hmk_bp hZ (hZA.trans hAle)
      exact hinc ⟨Z, hZ_b,
        (belowPoset_le (hB := hqb_n)).mpr ⟨hZA, hZA.trans hAle, hAle⟩,
        (belowPoset_le (hB := hqb_n)).mpr ⟨hZB, hZA.trans hAle, hBle⟩⟩
    exact emb_raw.incompat A hAP B hBP hinc_n hcomp_nk
  · intro W hW
    obtain ⟨hWP, hWle⟩ := hmem_bp hW
    have hW_c : W ∈ (roPoset (S.iters ((l + n) + k)).poset).P := (hcast_mem heq_idx _).mpr hWP
    obtain ⟨A₀, hA₀P, hred⟩ := emb_raw.reduction W hW_c
    have hcompat_q : P_n.Compat A₀ (RT.embed l n q₀) := by
      by_contra hinc
      obtain ⟨V, hV, hVA₀, hVW⟩ := hred A₀ hA₀P (P_n.le_refl A₀ hA₀P)
      exact emb_raw.incompat A₀ hA₀P (RT.embed l n q₀) hqb_n hinc
        ⟨V, hV, hVA₀, hVW.trans ((hcast_le heq_idx _ _).mpr (hqb_eq ▸ hWle))⟩
    obtain ⟨A, hAP, hAA₀, hAq⟩ := hcompat_q
    have hA_b : A ∈ (Ts.order n).P := hmk_bp hAP hAq
    refine ⟨A, hA_b, fun B hB hBA ↦ ?_⟩
    obtain ⟨hBP, hBle⟩ := hmem_bp hB
    rw [hf_app B hB]
    obtain ⟨V, hV, hVB, hVW⟩ := hred B hBP (((belowPoset_le (hB := hqb_n)).mp hBA).1.trans hAA₀)
    have hV_c : V ∈ P_nk.P := (hcast_mem heq_idx _).mp hV
    have hVB_c : P_nk.Le V (apply emb_raw.fn B) := (hcast_le heq_idx _ _).mp hVB
    have hVW_c : P_nk.Le V W := (hcast_le heq_idx _ _).mp hVW
    have hV_b : V ∈ (Ts.order (n + k)).P := hmk_bp hV_c (hVW_c.trans hWle)
    have hBle' : P_nk.Le (apply emb_raw.fn B) (RT.embed l (n + k) q₀) :=
      hqb_eq ▸ hle_emb hBP hqb_n hBle
    exact ⟨V, hV_b,
      (belowPoset_le (hB := RT.embed_mem l (n + k) q₀ hq₀)).mpr ⟨hVB_c, hVW_c.trans hWle, hBle'⟩,
      (belowPoset_le (hB := RT.embed_mem l (n + k) q₀ hq₀)).mpr ⟨hVW_c, hVW_c.trans hWle, hWle⟩⟩

/-! ### 3. Pulling back `read_tab` along `dropFirst l n z_{l+n}` -/

/-- Helper: `padLeftCode` of a code evaluating in `W₀` evaluates on `dropFirst l n z`
in any extension `W ⊇ W₀`. -/
private theorem evalCodeOn_padLeft_dropFirst {W₀ W : Set ZFSet.{u}}
    [TransitiveModel W₀] [TransitiveModel W] (hsub : W₀ ⊆ W)
    {l n : ℕ} {C B z : ZFSet.{u}} (hCm : C ∈ W₀)
    (hEv : HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + n))) :
    evalCodeOn W (l + n) (padLeftCode l n C) z ↔ evalCodeOn W n C (dropFirst l n z) := by
  have htf := takeFirst_mem_cantor hz
  have hdf := dropFirst_mem_tuples cantorRealsIn_mem hz
  have heq := concatTuple_takeFirst_dropFirst_tm hz
  conv_lhs => rw [← heq]
  exact evalCodeOn_padLeftCode hsub hCm hEv htf hdf

/-- Helper: `HasEval` on `c.X` for a `W₀`-Cantor code via `hasEval_trace`. -/
private theorem hasEval_X_of_cantor {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {X : ZFSet.{u}} (hX : X ∈ W₀) (hXsub : X ⊆ cantorRealsIn W₀)
    {m : ℕ} {C B : ZFSet.{u}} (hEv : HasEval W₀ (cantorRealsIn W₀) (zfNat m) C B) :
    HasEval W₀ X (zfNat m) C (B ∩ tuples W₀ X (zfNat m)) :=
  hasEval_trace hX hXsub hEv

set_option linter.longDeclaration false in
set_option maxHeartbeats 600000 in
-- Filter, directedness, density, projection, and `z_name` proofs share local `read_tab` helpers.
/-- Pulling back `R.read_tab n` along `dropFirst l n z_{l+n}` produces an
`IsGeneric (roPoset (S.iters n).poset)` filter `G_n_ro` projecting to `G₀`
with `val G_n_ro (iterZName S n) = dropFirst l n z_{l+n}`. -/
theorem read_tab_generic_of_padLeft {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l n : ℕ} (hn : 0 < n)
    {G₀ G_ln : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln)
    (hproj₀ : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n))) G_ln = G₀)
    {f_read : ZFSet.{u}}
    (hf_m : f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hf_f : ZFSet.IsFunc (roPoset (S.iters n).poset).P
      (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ (roPoset (S.iters n).poset).P,
      ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
          (zfNat n) (apply f_read q) B)
    (hf_read : ∀ Gₙ, ∀ hGₙ : IsGeneric (roPoset (S.iters n).poset) Gₙ,
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) Gₙ = G₀ →
      ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ Gₙ ↔
        evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hGₙ).carrier n
          (apply f_read q) (val Gₙ (iterZName S n))) :
    let R₀ := roPoset (S.iters 0).poset
    let Rₙ := roPoset (S.iters n).poset
    let W_ln := (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier
    let z_n := dropFirst l n (val G_ln (iterZName S (l + n)))
    let G_n_ro := { q | q ∈ Rₙ.P ∧ evalCodeOn W_ln n (apply f_read q) z_n }
    ∃ _hGn : IsGeneric Rₙ G_n_ro,
      projImage R₀ (roProjGraph (S.emb 0 n)) G_n_ro = G₀ ∧
      val G_n_ro (iterZName S n) = z_n := by
  intro R₀ Rₙ W_ln z_n G_n_ro
  let W₀ := (s.middle.extend R₀ hG₀).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension R₀ hG₀.one_mem
  have hx₀ : c.X ∈ W₀ := hMW₀ (s.ground_sub c.mem_X)
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ :=
    (baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  have hW₀_ln : W₀ ⊆ W_ln := by
    have hπ := R.toReadTableTower.proj 0 (l + n)
    have hG_c : IsGeneric (roPoset (S.iters (0 + (l + n))).poset) G_ln := by
      simpa [Nat.zero_add] using hG_ln
    have hsub := projImage_ext_sub hπ hG_c
    have hext : (s.middle.extend (roPoset (S.iters (0 + (l + n))).poset) hG_c).carrier = W_ln := by
      have aux : ∀ {a b : ℕ} (he : a = b) (H₁ : IsGeneric (roPoset (S.iters a).poset) G_ln)
          (H₂ : IsGeneric (roPoset (S.iters b).poset) G_ln),
          (s.middle.extend (roPoset (S.iters a).poset) H₁).carrier =
          (s.middle.extend (roPoset (S.iters b).poset) H₂).carrier := by rintro _ _ rfl _ _; rfl
      exact aux (Nat.zero_add (l + n)) hG_c hG_ln
    have hp_eq : projImage R₀ (R.toReadTableTower.forget 0 (l + n)) G_ln = G₀ := hproj₀
    have hext0 : W₀ = (s.middle.extend R₀ (projImage_generic hπ hG_c)).carrier := by
      have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (h1 : IsGeneric R₀ H₁) (h2 : IsGeneric R₀ H₂),
          (s.middle.extend R₀ h1).carrier = (s.middle.extend R₀ h2).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux hp_eq.symm hG₀ (projImage_generic hπ hG_c)
    exact fun x hx ↦ hext ▸ hsub (hext0 ▸ hx)
  have hz_ln : val G_ln (iterZName S (l + n)) ∈ tuples W_ln (cantorRealsIn W_ln) (zfNat (l + n)) :=
    iterZName_mem_tuples S (l + n) hG_ln
  have hz_n : z_n ∈ tuples W_ln (cantorRealsIn W_ln) (zfNat n) :=
    dropFirst_mem_tuples cantorRealsIn_mem hz_ln
  have hCm : ∀ q ∈ Rₙ.P, apply f_read q ∈ W₀ := fun q hq ↦
    apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hq))
  have hCsub : ∀ q ∈ Rₙ.P, apply f_read q ⊆ codeBase (zfNat n) := fun q hq ↦
    ((mem_powersetIn (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))).mp
      (apply_mem_codomain hf_f hq)).2
  -- Key helper: lift `R.toReadTableTower.order (0 + n)` generic to `Rₙ` generic.
  have hlift_gen : ∀ {H : Set ZFSet.{u}}
      (hH : IsGeneric (R.toReadTableTower.order (0 + n)) H),
      ∃ hH' : IsGeneric Rₙ H,
        projImage R₀ (roProjGraph (S.emb 0 n)) H =
          projImage (R.toReadTableTower.order 0) (R.toReadTableTower.forget 0 n) H ∧
        (W₀ = (s.middle.extend R₀ (projImage_generic (R.toReadTableTower.proj 0 n) hH)).carrier →
          W₀ ⊆ (s.middle.extend Rₙ hH').carrier) := fun {H} hH ↦ by
    have hH' : IsGeneric Rₙ H := by
      have aux : ∀ {a b : ℕ} (he : a = b), IsGeneric (roPoset (S.iters a).poset) H →
          IsGeneric (roPoset (S.iters b).poset) H := by rintro _ _ rfl; exact id
      exact aux (Nat.zero_add n) hH
    refine ⟨hH', rfl, fun hext0 x hx ↦ ?_⟩
    have hs := projImage_ext_sub (R.toReadTableTower.proj 0 n) hH (hext0 ▸ hx)
    have aux : ∀ {a b : ℕ} (he : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) H)
        (h2 : IsGeneric (roPoset (S.iters b).poset) H),
        (s.middle.extend (roPoset (S.iters a).poset) h1).carrier =
        (s.middle.extend (roPoset (S.iters b).poset) h2).carrier := by rintro _ _ rfl _ _; rfl
    exact (aux (Nat.zero_add n) hH hH').subset hs
  have hext_G : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
      (h1 : IsGeneric R₀ H₁) (h2 : IsGeneric R₀ H₂),
      (s.middle.extend R₀ h1).carrier = (s.middle.extend R₀ h2).carrier := by
    rintro _ _ rfl _ _; rfl
  -- Key helper: any `W₀`-code `C` of arity `n` that is non-positive on `c.X^n` fails at `z_n`.
  have hnp_miss : ∀ {C B : ZFSet.{u}}, C ∈ W₀ →
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B →
      ¬ Positive W₀ c.X (zfNat n) (B ∩ tuples W₀ c.X (zfNat n)) →
      ¬ evalCodeOn W_ln n C z_n := by
    intro C B hC hEv hnp hev
    obtain ⟨B', hB'm, hEv_pl, _⟩ := hasEval_padLeftCode hC hEv
    have hEv_X := hasEval_X_of_cantor hx₀ hXsub₀ hEv_pl
    have hB_b : B ∩ tuples W₀ c.X (zfNat n) ∈ borel W₀ c.X (zfNat n) :=
      (hasEval_X_of_cantor hx₀ hXsub₀ hEv).borel hx₀
        (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hnp_pl := nonpos_padLeft (l := l) hx₀ hB_b hnp
    have hEq : B' ∩ tuples W₀ c.X (zfNat (l + n)) =
        ZFSet.sep (fun u ↦ dropFirst l n u ∈ B ∩ tuples W₀ c.X (zfNat n))
          (tuples W₀ c.X (zfNat (l + n))) := by
      ext u; simp only [ZFSet.mem_inter, ZFSet.mem_sep]
      constructor
      · rintro ⟨huB', hut⟩
        have huc := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega (l + n)) hut
        have htf := takeFirst_mem_cantor huc
        have hdf := dropFirst_mem_tuples cantorRealsIn_mem huc
        have hdu := dropFirst_mem_tuples hx₀ hut
        refine ⟨hut, ?_, hdu⟩
        have heq_u := concatTuple_takeFirst_dropFirst_tm huc
        have hev_u : evalCodeOn W₀ (l + n) (padLeftCode l n C) u :=
          (evalCodeOn_iff_of_hasEval hEv_pl).mpr huB'
        have hev_d := (evalCodeOn_padLeftCode (fun _ h ↦ h) hC hEv htf hdf).mp (heq_u.symm ▸ hev_u)
        exact (evalCodeOn_iff_of_hasEval hEv).mp hev_d
      · rintro ⟨hut, hduB, _⟩
        have huc := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega (l + n)) hut
        have htf := takeFirst_mem_cantor huc
        have hdf := dropFirst_mem_tuples cantorRealsIn_mem huc
        have heq_u := concatTuple_takeFirst_dropFirst_tm huc
        have hev_u := (evalCodeOn_padLeftCode (fun _ h ↦ h) hC hEv htf hdf).mpr
          ((evalCodeOn_iff_of_hasEval hEv).mpr hduB)
        exact ⟨(evalCodeOn_iff_of_hasEval hEv_pl).mp (heq_u ▸ hev_u), hut⟩
    have hnp_X : ¬ Positive W₀ c.X (zfNat (l + n)) (B' ∩ tuples W₀ c.X (zfNat (l + n))) := by
      rwa [hEq]
    have hfail := R.code_nonpos_false 0 (l + n) G₀ hG₀ (padLeftCode l n C)
      (B' ∩ tuples W₀ c.X (zfNat (l + n))) (padLeftCode_mem hC) hEv_X hnp_X G_ln
      (by simpa [Nat.zero_add] using hG_ln) (by simpa [Nat.zero_add] using hproj₀)
    have hfail' : ¬ evalCodeOn W_ln (l + n) (padLeftCode l n C)
        (val G_ln (iterZName S (l + n))) := by
      have hd0 := dropFirst_zero_eq_fls (W := W_ln) cantorRealsIn_mem
        (by simpa [Nat.zero_add] using hz_ln)
      simpa [Nat.zero_add, hd0] using hfail
    exact hfail' ((evalCodeOn_padLeft_dropFirst hW₀_ln hC hEv hz_ln).mpr hev)
  -- Helper: any `W₀`-code `C` of arity `n` that holds in every `G_n` over `G₀` holds at `z_n`.
  have hall_hit : ∀ {C B : ZFSet.{u}}, C ∈ W₀ →
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B →
      (∀ Gₙ, ∀ hGₙ : IsGeneric Rₙ Gₙ,
        projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ = G₀ →
        evalCodeOn (s.middle.extend Rₙ hGₙ).carrier n C (val Gₙ (iterZName S n))) →
      evalCodeOn W_ln n C z_n := by
    intro C B hC hEv hall
    by_contra hno
    have hneg_ev := hasEval_negCode cantorRealsIn_mem hEv
    have hnp : ¬ Positive W₀ c.X (zfNat n)
        ((tuples W₀ (cantorRealsIn W₀) (zfNat n) \ B) ∩ tuples W₀ c.X (zfNat n)) := by
      intro hpos
      obtain ⟨rq, hrq, hhit⟩ := R.code_pos_mem_quotient 0 n G₀ hG₀ (negCode C) _
        (negCode_mem hC) (hasEval_X_of_cantor hx₀ hXsub₀ hneg_ev) hpos
      obtain ⟨Gₙ, hGₙ, hrqG, hpr⟩ :=
        exists_generic_of_mem_quotient (R.toReadTableTower.proj 0 n) hG₀ hrq
      obtain ⟨hGₙ', hpr_eq, hW₀_fn⟩ := hlift_gen hGₙ
      have hpr' : projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ = G₀ := hpr_eq.trans hpr
      have hW₀_n := hW₀_fn (hext_G hpr.symm hG₀
        (projImage_generic (R.toReadTableTower.proj 0 n) hGₙ))
      have hev_neg := hhit Gₙ hGₙ hrqG hpr
      have hd0 := dropFirst_zero_eq_fls (W := (s.middle.extend Rₙ hGₙ').carrier)
        cantorRealsIn_mem (by simpa [Nat.zero_add] using iterZName_mem_tuples S n hGₙ')
      have hev_neg' : evalCodeOn (s.middle.extend Rₙ hGₙ').carrier n (negCode C)
          (val Gₙ (iterZName S n)) := by
        simpa [Nat.zero_add, hd0] using hev_neg
      obtain ⟨BW, -, hEvW⟩ := hasEval_cantor_lift hW₀_n hC hEv
      exact ((evalCodeOn_negCode hEvW (iterZName_mem_tuples S n hGₙ')).mp hev_neg')
        (hall Gₙ hGₙ' hpr')
    obtain ⟨BW, -, hEvW⟩ := hasEval_cantor_lift hW₀_ln hC hEv
    exact hnp_miss (negCode_mem hC) hneg_ev hnp ((evalCodeOn_negCode hEvW hz_n).mpr hno)
  -- Helper: maximal antichain wrapper for any downward-closed dense subset `D ∈ s.middle`.
  have hdense_hit : ∀ (D : ZFSet.{u}), D ∈ s.middle.carrier → D ⊆ Rₙ.P →
      (∀ Gₙ, ∀ hGₙ : IsGeneric Rₙ Gₙ,
        projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ = G₀ → ∃ a ∈ D, a ∈ Gₙ) →
      (∀ d ∈ D, ∀ w ∈ Rₙ.P, Rₙ.Le w d → w ∈ D) →
      ∃ a ∈ D, a ∈ G_n_ro := by
    intro D hDm hDs hhit_all hdown
    obtain ⟨A, hA_anti, hAD, hAmax⟩ := exists_max_antichain_in_subset Rₙ hDm hDs
    have hAm : A ∈ s.middle.carrier := ((mem_antichainsIn Rₙ).mp hA_anti).1
    have hAcnt := R.toReadTableTower.ccc n A hAm ((mem_antichainsIn Rₙ).mp hA_anti).2
    obtain ⟨e, he_m, he_inj⟩ := hAcnt
    let g := ZFSet.pairSep (fun k C ↦
      (∃ a ∈ A, ZFSet.pair a k ∈ e ∧ C = apply f_read a) ∨
      ((¬ ∃ a ∈ A, ZFSet.pair a k ∈ e) ∧ C = emptyCode W₀ n))
      ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
    have hgm : g ∈ W₀ := by
      have _ := hMW₀ hAm; have _ := hMW₀ he_m; have _ := hf_m
      have _ := emptyCode_mem (V := W₀) n
      exact pairSep_mem (by zfdef [def_app, app_mem]) omega_mem
        (powersetIn_mem (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))))
    have hgf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) g := by
      refine ⟨Filling.pairSep_subset, fun k hk ↦ ?_⟩
      by_cases hex : ∃ a ∈ A, ZFSet.pair a k ∈ e
      · obtain ⟨a, ha, hpair⟩ := hex
        refine ⟨apply f_read a, Filling.pair_mem_pairSep.mpr
          ⟨hk, apply_mem_codomain hf_f (hDs (hAD ha)), .inl ⟨a, ha, hpair, rfl⟩⟩, fun C hC ↦
            (Filling.pair_mem_pairSep.mp hC).2.2.elim
              (fun ⟨a', ha', hpair', hCa⟩ ↦ by
                rw [hCa, he_inj.2 a ha a' ha' k hk hpair hpair'])
              (fun ⟨hno, _⟩ ↦ (hno ⟨a, ha, hpair⟩).elim)⟩
      · exact ⟨emptyCode W₀ n, Filling.pair_mem_pairSep.mpr
          ⟨hk, (mem_powersetIn (codeBase_mem
            (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))).mpr
            ⟨emptyCode_mem n, (hasEval_emptyCode cantorRealsIn_mem hn).1⟩, .inr ⟨hex, rfl⟩⟩,
          fun _ hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim
            (fun ⟨a, ha, hp, _⟩ ↦ (hex ⟨a, ha, hp⟩).elim) And.right⟩
    have hg_sub : ∀ k ∈ ZFSet.omega.{u}, apply g k ⊆ codeBase (zfNat n) := fun k hk ↦
      ((mem_powersetIn (codeBase_mem
        (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))).mp
        (apply_mem_codomain hgf hk)).2
    have hg_ev : ∀ k ∈ ZFSet.omega.{u}, ∃ B ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply g k) B := fun k hk ↦ by
      have hm := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hk)
      rcases (Filling.pair_mem_pairSep.mp hm).2.2 with ⟨a, ha, _, heq⟩ | ⟨_, heq⟩
      · rw [heq]; exact hf_ev a (hDs (hAD ha))
      · rw [heq]; exact ⟨∅, empty_mem W₀, hasEval_emptyCode cantorRealsIn_mem hn⟩
    classical
    let B_fn : ZFSet.{u} → ZFSet.{u} := fun k ↦
      if hk : k ∈ ZFSet.omega.{u} then (hg_ev k hk).choose else ∅
    have hU_ev := hasEval_unionCode cantorRealsIn_mem hgm hg_sub (A := B_fn) fun k hk ↦ by
      dsimp only [B_fn]; rw [dite_eq_left hk]; exact (hg_ev k hk).choose_spec.2
    have hU_hit := hall_hit (unionCode_mem n hgm) hU_ev fun Gₙ hGₙ hpr ↦ by
      obtain ⟨d, hdD, hdG⟩ := hhit_all Gₙ hGₙ hpr
      let D_dec := ZFSet.sep (fun r ↦ (∃ a ∈ A, Rₙ.Le r a) ∨ ∀ a ∈ A, ¬ Rₙ.Compat r a) Rₙ.P
      have hDd_m : D_dec ∈ s.middle.carrier := by
        have _ := hAm; have _ := Rₙ.P_mem; have _ := Rₙ.le_mem
        have hle := CapturePatterns.le_def Rₙ; have hcp := compat_def Rₙ
        exact sep_mem_of_definable (by zfdef [hle, hcp]) Rₙ.P_mem
      obtain ⟨r, hrG, hrD⟩ := hGₙ.meets_dense D_dec hDd_m fun q hq ↦ by
        by_cases hc : ∃ a ∈ A, Rₙ.Compat q a
        · obtain ⟨a, ha, w, hw, hwq, hwa⟩ := hc
          exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl ⟨a, ha, hwa⟩⟩, hwq⟩
        · push Not at hc
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, Rₙ.le_refl q hq⟩
      have ⟨a, ha, haG⟩ : ∃ a ∈ A, a ∈ Gₙ := by
        rcases (ZFSet.mem_sep.mp hrD).2 with ⟨a, ha, hra⟩ | hno
        · exact ⟨a, ha, hGₙ.upward hrG (hDs (hAD ha)) hra⟩
        · obtain ⟨w, hwG, hwr, hwd⟩ := hGₙ.directed hrG hdG
          obtain ⟨a, ha, u, hu, huw, hua⟩ := hAmax w (hdown d hdD w (hGₙ.subset hwG) hwd)
          exact (hno a ha ⟨u, hu, huw.trans hwr, hua⟩).elim
      obtain ⟨k, hpair⟩ := mem_dom.mp ((dom_eq_of_isFunc he_inj.1).symm ▸ ha)
      have hk : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (he_inj.1.1 hpair)).2
      have hg_eq : apply g k = apply f_read a := apply_eq_of_mem (isFunction_of_isFunc hgf)
        (Filling.pair_mem_pairSep.mpr ⟨hk, apply_mem_codomain hf_f (hDs (hAD ha)),
          .inl ⟨a, ha, hpair, rfl⟩⟩)
      have hGₙ0 : IsGeneric (R.toReadTableTower.order (0 + n)) Gₙ := by
        have aux : ∀ {a b : ℕ} (he : a = b), IsGeneric (roPoset (S.iters a).poset) Gₙ →
            IsGeneric (roPoset (S.iters b).poset) Gₙ := by rintro _ _ rfl; exact id
        exact aux (Nat.zero_add n).symm hGₙ
      obtain ⟨_, hpr_eq, hW₀_fn⟩ := hlift_gen hGₙ0
      have hW₀_n : W₀ ⊆ (s.middle.extend Rₙ hGₙ).carrier := fun x hx ↦
        hW₀_fn (hext_G (hpr_eq.symm.trans hpr).symm hG₀
          (projImage_generic (R.toReadTableTower.proj 0 n) hGₙ0)) hx
      let B_W : ZFSet.{u} → ZFSet.{u} := fun k' ↦
        if hk' : k' ∈ ZFSet.omega.{u} then
          (hasEval_cantor_lift hW₀_n (apply_mem hgm (TransitiveModel.trans omega_mem hk'))
            (hg_ev k' hk').choose_spec.2).choose
        else ∅
      have hg_ev_W : ∀ k' ∈ ZFSet.omega.{u},
          HasEval (s.middle.extend Rₙ hGₙ).carrier
            (cantorRealsIn (s.middle.extend Rₙ hGₙ).carrier) (zfNat n) (apply g k') (B_W k') :=
        fun k' hk' ↦ by
          dsimp only [B_W]; rw [dite_eq_left hk']
          exact (hasEval_cantor_lift hW₀_n (apply_mem hgm (TransitiveModel.trans omega_mem hk'))
            (hg_ev k' hk').choose_spec.2).choose_spec.2
      exact (evalCodeOn_unionCode (hW₀_n hgm) hg_sub hg_ev_W
        (iterZName_mem_tuples S n hGₙ)).mpr
        ⟨k, hk, hg_eq ▸ (hf_read Gₙ hGₙ hpr a (hDs (hAD ha))).mp haG⟩
    let B_ln : ZFSet.{u} → ZFSet.{u} := fun k' ↦
      if hk' : k' ∈ ZFSet.omega.{u} then
        (hasEval_cantor_lift hW₀_ln (apply_mem hgm (TransitiveModel.trans omega_mem hk'))
          (hg_ev k' hk').choose_spec.2).choose
      else ∅
    have hg_ev_ln : ∀ k' ∈ ZFSet.omega.{u},
        HasEval W_ln (cantorRealsIn W_ln) (zfNat n) (apply g k') (B_ln k') := fun k' hk' ↦ by
      dsimp only [B_ln]; rw [dite_eq_left hk']
      exact (hasEval_cantor_lift hW₀_ln (apply_mem hgm (TransitiveModel.trans omega_mem hk'))
        (hg_ev k' hk').choose_spec.2).choose_spec.2
    obtain ⟨k, hk, hevk⟩ :=
      (evalCodeOn_unionCode (hW₀_ln hgm) hg_sub hg_ev_ln hz_n).mp hU_hit
    have hpair := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hk)
    rcases (Filling.pair_mem_pairSep.mp hpair).2.2 with ⟨a, ha, _, heq⟩ | ⟨_, heq⟩
    · exact ⟨a, hAD ha, hDs (hAD ha), heq ▸ hevk⟩
    · rw [heq] at hevk
      rw [emptyCode_eq_of_sub_as hW₀_ln n hn] at hevk
      exact (evalCodeOn_emptyCode hn hevk).elim
  -- Helper: any `q ∈ Rₙ.P` forcing `C` in every `Gₙ` implies `q ∈ G_n_ro → C(z_n)`.
  have hforce_imp : ∀ {q C B : ZFSet.{u}}, q ∈ G_n_ro → C ∈ W₀ →
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B →
      (∀ Gₙ, ∀ hGₙ : IsGeneric Rₙ Gₙ,
        projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ = G₀ →
        q ∈ Gₙ → evalCodeOn (s.middle.extend Rₙ hGₙ).carrier n C (val Gₙ (iterZName S n))) →
      evalCodeOn W_ln n C z_n := by
    intro q C B hq hC hEv himp
    obtain ⟨Bq, -, hEq⟩ := hf_ev q hq.1
    let C_d := pairInterCode W₀ n (apply f_read q) (negCode C)
    have hCd_m : C_d ∈ W₀ := pairInterCode_mem_bcl (hCm q hq.1) (negCode_mem hC)
    have hCd_ev := hasEval_pairInterCode cantorRealsIn_mem (hCm q hq.1) (negCode_mem hC)
      hEq (hasEval_negCode cantorRealsIn_mem hEv)
    have hnp : ¬ Positive W₀ c.X (zfNat n)
        ((Bq ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ B)) ∩ tuples W₀ c.X (zfNat n)) := by
      intro hpos
      obtain ⟨rq, hrq, hhit⟩ := R.code_pos_mem_quotient 0 n G₀ hG₀ C_d _ hCd_m
        (hasEval_X_of_cantor hx₀ hXsub₀ hCd_ev) hpos
      obtain ⟨Gₙ, hGₙ, hrqG, hpr⟩ :=
        exists_generic_of_mem_quotient (R.toReadTableTower.proj 0 n) hG₀ hrq
      obtain ⟨hGₙ', hpr_eq, hW₀_fn⟩ := hlift_gen hGₙ
      have hpr' : projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ = G₀ := hpr_eq.trans hpr
      have hW₀_n := hW₀_fn (hext_G hpr.symm hG₀
        (projImage_generic (R.toReadTableTower.proj 0 n) hGₙ))
      have hev_d := hhit Gₙ hGₙ hrqG hpr
      have hd0 := dropFirst_zero_eq_fls (W := (s.middle.extend Rₙ hGₙ').carrier)
        cantorRealsIn_mem (by simpa [Nat.zero_add] using iterZName_mem_tuples S n hGₙ')
      have hev_d' : evalCodeOn (s.middle.extend Rₙ hGₙ').carrier n C_d
          (val Gₙ (iterZName S n)) := by simpa [Nat.zero_add, hd0] using hev_d
      obtain ⟨_, _, hEqW⟩ := hasEval_cantor_lift hW₀_n (hCm q hq.1) hEq
      obtain ⟨_, _, hEvW⟩ := hasEval_cantor_lift hW₀_n hC hEv
      have ⟨h1, h2⟩ := (evalCodeOn_pairInterCode_sub hW₀_n n (hCm q hq.1) (negCode_mem hC)
        hEq (hasEval_negCode cantorRealsIn_mem hEv)).mp hev_d'
      exact ((evalCodeOn_negCode hEvW (iterZName_mem_tuples S n hGₙ')).mp h2)
        (himp Gₙ hGₙ' hpr' ((hf_read Gₙ hGₙ' hpr' q hq.1).mpr h1))
    obtain ⟨_, _, hEqW⟩ := hasEval_cantor_lift hW₀_ln (hCm q hq.1) hEq
    obtain ⟨_, _, hEvW⟩ := hasEval_cantor_lift hW₀_ln hC hEv
    by_contra hno
    exact hnp_miss hCd_m hCd_ev hnp
      ((evalCodeOn_pairInterCode_sub hW₀_ln n (hCm q hq.1) (negCode_mem hC)
        hEq (hasEval_negCode cantorRealsIn_mem hEv)).mpr
        ⟨hq.2, (evalCodeOn_negCode hEvW hz_n).mpr hno⟩)
  have hG_n_gen : IsGeneric Rₙ G_n_ro := by
    refine ⟨⟨fun _ h ↦ h.1, ⟨Rₙ.one_mem_P, ?_⟩, ?_, ?_⟩, ?_⟩
    · obtain ⟨B, -, hEv⟩ := hf_ev Rₙ.one Rₙ.one_mem_P
      exact hall_hit (hCm _ Rₙ.one_mem_P) hEv fun Gₙ hGₙ hpr ↦
        (hf_read Gₙ hGₙ hpr Rₙ.one Rₙ.one_mem_P).mp hGₙ.one_mem
    · intro q r hq hr hqr
      obtain ⟨Br, -, hEr⟩ := hf_ev r hr
      exact ⟨hr, hforce_imp hq (hCm r hr) hEr fun Gₙ hGₙ hpr hqG ↦
        (hf_read Gₙ hGₙ hpr r hr).mp (hGₙ.upward hqG hr hqr)⟩
    · intro q₁ q₂ hq₁ hq₂
      let D := ZFSet.sep (fun r ↦ Rₙ.Le r q₁ ∧ Rₙ.Le r q₂) Rₙ.P
      have hDm : D ∈ s.middle.carrier := by
        have _ := Rₙ.P_mem; have _ := Rₙ.le_mem
        have _ := TransitiveModel.trans Rₙ.P_mem hq₁.1
        have _ := TransitiveModel.trans Rₙ.P_mem hq₂.1
        have hle := CapturePatterns.le_def Rₙ
        exact sep_mem_of_definable (by zfdef [hle]) Rₙ.P_mem
      obtain ⟨A, hA_anti, hAD, hAmax⟩ := exists_max_antichain_in_subset Rₙ hDm ZFSet.sep_subset
      have hAm : A ∈ s.middle.carrier := ((mem_antichainsIn Rₙ).mp hA_anti).1
      have hAcnt := R.toReadTableTower.ccc n A hAm ((mem_antichainsIn Rₙ).mp hA_anti).2
      obtain ⟨e, he_m, he_inj⟩ := hAcnt
      let g := ZFSet.pairSep (fun k C ↦
        (∃ a ∈ A, ZFSet.pair a k ∈ e ∧ C = apply f_read a) ∨
        ((¬ ∃ a ∈ A, ZFSet.pair a k ∈ e) ∧ C = emptyCode W₀ n))
        ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
      have hgm : g ∈ W₀ := by
        have _ := hMW₀ hAm; have _ := hMW₀ he_m; have _ := hf_m
        have _ := emptyCode_mem (V := W₀) n
        exact pairSep_mem (by zfdef [def_app, app_mem]) omega_mem
          (powersetIn_mem (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))))
      have hgf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) g := by
        refine ⟨Filling.pairSep_subset, fun k hk ↦ ?_⟩
        by_cases hex : ∃ a ∈ A, ZFSet.pair a k ∈ e
        · obtain ⟨a, ha, hpair⟩ := hex
          refine ⟨apply f_read a, Filling.pair_mem_pairSep.mpr
            ⟨hk, apply_mem_codomain hf_f (ZFSet.sep_subset (hAD ha)), .inl ⟨a, ha, hpair, rfl⟩⟩,
            fun C hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim
              (fun ⟨a', ha', hpair', hCa⟩ ↦ by
                rw [hCa, he_inj.2 a ha a' ha' k hk hpair hpair'])
              (fun ⟨hno, _⟩ ↦ (hno ⟨a, ha, hpair⟩).elim)⟩
        · exact ⟨emptyCode W₀ n, Filling.pair_mem_pairSep.mpr
            ⟨hk, (mem_powersetIn (codeBase_mem
              (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))).mpr
              ⟨emptyCode_mem n, (hasEval_emptyCode cantorRealsIn_mem hn).1⟩, .inr ⟨hex, rfl⟩⟩,
            fun _ hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim
              (fun ⟨a, ha, hp, _⟩ ↦ (hex ⟨a, ha, hp⟩).elim) And.right⟩
      have hg_sub : ∀ k ∈ ZFSet.omega.{u}, apply g k ⊆ codeBase (zfNat n) := fun k hk ↦
        ((mem_powersetIn (codeBase_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))).mp
          (apply_mem_codomain hgf hk)).2
      have hg_ev : ∀ k ∈ ZFSet.omega.{u}, ∃ B ∈ W₀,
          HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply g k) B := fun k hk ↦ by
        have hm := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hk)
        rcases (Filling.pair_mem_pairSep.mp hm).2.2 with ⟨a, ha, _, heq⟩ | ⟨_, heq⟩
        · rw [heq]; exact hf_ev a (ZFSet.sep_subset (hAD ha))
        · rw [heq]; exact ⟨∅, empty_mem W₀, hasEval_emptyCode cantorRealsIn_mem hn⟩
      obtain ⟨Bq₁, -, hE1⟩ := hf_ev q₁ hq₁.1
      obtain ⟨Bq₂, -, hE2⟩ := hf_ev q₂ hq₂.1
      classical
      let B_fn : ZFSet.{u} → ZFSet.{u} := fun k ↦
        if hk : k ∈ ZFSet.omega.{u} then (hg_ev k hk).choose else ∅
      have hU_ev := hasEval_unionCode cantorRealsIn_mem hgm hg_sub (A := B_fn) fun k hk ↦ by
        dsimp only [B_fn]; rw [dite_eq_left hk]; exact (hg_ev k hk).choose_spec.2
      let C_12 := pairInterCode W₀ n (apply f_read q₁) (apply f_read q₂)
      have hC12_m : C_12 ∈ W₀ := pairInterCode_mem_bcl (hCm q₁ hq₁.1) (hCm q₂ hq₂.1)
      have hC12_ev := hasEval_pairInterCode cantorRealsIn_mem (hCm q₁ hq₁.1) (hCm q₂ hq₂.1) hE1 hE2
      let C_bad := pairInterCode W₀ n C_12 (negCode (unionCode n g))
      have hCb_m : C_bad ∈ W₀ := pairInterCode_mem_bcl hC12_m (negCode_mem (unionCode_mem n hgm))
      have hCb_ev := hasEval_pairInterCode cantorRealsIn_mem hC12_m
        (negCode_mem (unionCode_mem n hgm)) hC12_ev (hasEval_negCode cantorRealsIn_mem hU_ev)
      have hnp : ¬ Positive W₀ c.X (zfNat n)
          (((Bq₁ ∩ Bq₂) ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \
            ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega, t ∈ B_fn k)
              (tuples W₀ (cantorRealsIn W₀) (zfNat n)))) ∩ tuples W₀ c.X (zfNat n)) := by
        intro hpos
        obtain ⟨rq, hrq, hhit⟩ := R.code_pos_mem_quotient 0 n G₀ hG₀ C_bad _ hCb_m
          (hasEval_X_of_cantor hx₀ hXsub₀ hCb_ev) hpos
        obtain ⟨Gₙ, hGₙ, hrqG, hpr⟩ :=
          exists_generic_of_mem_quotient (R.toReadTableTower.proj 0 n) hG₀ hrq
        obtain ⟨hGₙ', hpr_eq, hW₀_fn⟩ := hlift_gen hGₙ
        have hpr' : projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ = G₀ := hpr_eq.trans hpr
        have hW₀_n := hW₀_fn (hext_G hpr.symm hG₀
          (projImage_generic (R.toReadTableTower.proj 0 n) hGₙ))
        have hev_b := hhit Gₙ hGₙ hrqG hpr
        have hd0 := dropFirst_zero_eq_fls (W := (s.middle.extend Rₙ hGₙ').carrier)
          cantorRealsIn_mem (by simpa [Nat.zero_add] using iterZName_mem_tuples S n hGₙ')
        have hev_b' : evalCodeOn (s.middle.extend Rₙ hGₙ').carrier n C_bad
            (val Gₙ (iterZName S n)) := by simpa [Nat.zero_add, hd0] using hev_b
        obtain ⟨_, _, hUW⟩ := hasEval_cantor_lift hW₀_n (unionCode_mem n hgm) hU_ev
        have ⟨h12, hnu⟩ := (evalCodeOn_pairInterCode_sub hW₀_n n hC12_m
          (negCode_mem (unionCode_mem n hgm)) hC12_ev
          (hasEval_negCode cantorRealsIn_mem hU_ev)).mp hev_b'
        have ⟨h1, h2⟩ := (evalCodeOn_pairInterCode_sub hW₀_n n (hCm q₁ hq₁.1)
          (hCm q₂ hq₂.1) hE1 hE2).mp h12
        have hq₁G : q₁ ∈ Gₙ := (hf_read Gₙ hGₙ' hpr' q₁ hq₁.1).mpr h1
        have hq₂G : q₂ ∈ Gₙ := (hf_read Gₙ hGₙ' hpr' q₂ hq₂.1).mpr h2
        obtain ⟨w, hwG, hw1, hw2⟩ := hGₙ'.directed hq₁G hq₂G
        let D_dec := ZFSet.sep (fun r ↦ (∃ a ∈ A, Rₙ.Le r a) ∨ ∀ a ∈ A, ¬ Rₙ.Compat r a) Rₙ.P
        have hDd_m : D_dec ∈ s.middle.carrier := by
          have _ := hAm; have _ := Rₙ.P_mem; have _ := Rₙ.le_mem
          have hle := CapturePatterns.le_def Rₙ; have hcp := compat_def Rₙ
          exact sep_mem_of_definable (by zfdef [hle, hcp]) Rₙ.P_mem
        obtain ⟨r, hrG, hrD⟩ := hGₙ'.meets_dense D_dec hDd_m fun q hq ↦ by
          by_cases hc : ∃ a ∈ A, Rₙ.Compat q a
          · obtain ⟨a, ha, u, hu, huq, hua⟩ := hc
            exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inl ⟨a, ha, hua⟩⟩, huq⟩
          · push Not at hc
            exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, Rₙ.le_refl q hq⟩
        have ⟨a, ha, haG⟩ : ∃ a ∈ A, a ∈ Gₙ := by
          rcases (ZFSet.mem_sep.mp hrD).2 with ⟨a, ha, hra⟩ | hno
          · exact ⟨a, ha, hGₙ'.upward hrG (ZFSet.sep_subset (hAD ha)) hra⟩
          · obtain ⟨u, huG, hur, huw⟩ := hGₙ'.directed hrG hwG
            have huD : u ∈ D := ZFSet.mem_sep.mpr
              ⟨hGₙ'.subset huG, huw.trans hw1, huw.trans hw2⟩
            obtain ⟨a, ha, v, hv, hvu, hva⟩ := hAmax u huD
            exact (hno a ha ⟨v, hv, hvu.trans hur, hva⟩).elim
        obtain ⟨k, hpair⟩ := mem_dom.mp ((dom_eq_of_isFunc he_inj.1).symm ▸ ha)
        have hk : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (he_inj.1.1 hpair)).2
        have hg_eq : apply g k = apply f_read a := apply_eq_of_mem (isFunction_of_isFunc hgf)
          (Filling.pair_mem_pairSep.mpr ⟨hk, apply_mem_codomain hf_f (ZFSet.sep_subset (hAD ha)),
            .inl ⟨a, ha, hpair, rfl⟩⟩)
        let B_W : ZFSet.{u} → ZFSet.{u} := fun k' ↦
          if hk' : k' ∈ ZFSet.omega.{u} then
            (hasEval_cantor_lift hW₀_n (apply_mem hgm (TransitiveModel.trans omega_mem hk'))
              (hg_ev k' hk').choose_spec.2).choose
          else ∅
        have hg_ev_W : ∀ k' ∈ ZFSet.omega.{u},
            HasEval (s.middle.extend Rₙ hGₙ').carrier
              (cantorRealsIn (s.middle.extend Rₙ hGₙ').carrier) (zfNat n) (apply g k') (B_W k') :=
          fun k' hk' ↦ by
            dsimp only [B_W]; rw [dite_eq_left hk']
            exact (hasEval_cantor_lift hW₀_n (apply_mem hgm (TransitiveModel.trans omega_mem hk'))
              (hg_ev k' hk').choose_spec.2).choose_spec.2
        have hUG : evalCodeOn (s.middle.extend Rₙ hGₙ').carrier n (unionCode n g)
            (val Gₙ (iterZName S n)) :=
          (evalCodeOn_unionCode (hW₀_n hgm) hg_sub hg_ev_W
            (iterZName_mem_tuples S n hGₙ')).mpr
            ⟨k, hk, hg_eq ▸ (hf_read Gₙ hGₙ' hpr' a (ZFSet.sep_subset (hAD ha))).mp haG⟩
        exact ((evalCodeOn_negCode hUW (iterZName_mem_tuples S n hGₙ')).mp hnu) hUG
      obtain ⟨_, _, hUW⟩ := hasEval_cantor_lift hW₀_ln (unionCode_mem n hgm) hU_ev
      have hU_ln : evalCodeOn W_ln n (unionCode n g) z_n := by
        by_contra hnu
        exact hnp_miss hCb_m hCb_ev hnp
          ((evalCodeOn_pairInterCode_sub hW₀_ln n hC12_m (negCode_mem (unionCode_mem n hgm))
            hC12_ev (hasEval_negCode cantorRealsIn_mem hU_ev)).mpr
            ⟨(evalCodeOn_pairInterCode_sub hW₀_ln n (hCm q₁ hq₁.1) (hCm q₂ hq₂.1) hE1 hE2).mpr
              ⟨hq₁.2, hq₂.2⟩,
             (evalCodeOn_negCode hUW hz_n).mpr hnu⟩)
      let B_ln : ZFSet.{u} → ZFSet.{u} := fun k' ↦
        if hk' : k' ∈ ZFSet.omega.{u} then
          (hasEval_cantor_lift hW₀_ln (apply_mem hgm (TransitiveModel.trans omega_mem hk'))
            (hg_ev k' hk').choose_spec.2).choose
        else ∅
      have hg_ev_ln : ∀ k' ∈ ZFSet.omega.{u},
          HasEval W_ln (cantorRealsIn W_ln) (zfNat n) (apply g k') (B_ln k') := fun k' hk' ↦ by
        dsimp only [B_ln]; rw [dite_eq_left hk']
        exact (hasEval_cantor_lift hW₀_ln (apply_mem hgm (TransitiveModel.trans omega_mem hk'))
          (hg_ev k' hk').choose_spec.2).choose_spec.2
      obtain ⟨k, hk, hevk⟩ :=
        (evalCodeOn_unionCode (hW₀_ln hgm) hg_sub hg_ev_ln hz_n).mp hU_ln
      have hpair := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hk)
      rcases (Filling.pair_mem_pairSep.mp hpair).2.2 with ⟨a, ha, _, heq⟩ | ⟨_, heq⟩
      · have ⟨haP, ha1, ha2⟩ := ZFSet.mem_sep.mp (hAD ha)
        exact ⟨a, ⟨haP, heq ▸ hevk⟩, ha1, ha2⟩
      · rw [heq] at hevk
        rw [emptyCode_eq_of_sub_as hW₀_ln n hn] at hevk
        exact (evalCodeOn_emptyCode hn hevk).elim
    · intro D hDm hDd
      have hup_loc : ∀ {q r : ZFSet.{u}}, q ∈ G_n_ro → r ∈ Rₙ.P → Rₙ.Le q r → r ∈ G_n_ro :=
        fun hq hr hqr ↦ by
          obtain ⟨Br, -, hEr⟩ := hf_ev _ hr
          exact ⟨hr, hforce_imp hq (hCm _ hr) hEr fun Gₙ hGₙ hpr hqG ↦
            (hf_read Gₙ hGₙ hpr _ hr).mp (hGₙ.upward hqG hr hqr)⟩
      obtain ⟨a, ha, haG⟩ := hdense_hit (ZFSet.sep (fun r ↦ ∃ d ∈ D, d ∈ Rₙ.P ∧ Rₙ.Le r d) Rₙ.P)
        (sep_mem_of_definable (by
          have _ := Rₙ.P_mem; have _ := Rₙ.le_mem; have _ := hDm
          have hle := CapturePatterns.le_def Rₙ; zfdef [hle]) Rₙ.P_mem) ZFSet.sep_subset
        (fun Gₙ hGₙ _ ↦ let ⟨d, hdG, hdD⟩ := hGₙ.meets_dense D hDm hDd
          ⟨d, ZFSet.mem_sep.mpr ⟨hGₙ.subset hdG, d, hdD, hGₙ.subset hdG,
            Rₙ.le_refl d (hGₙ.subset hdG)⟩, hdG⟩)
        (fun d hd w hw hwd ↦ let ⟨_, d', hd', hd'P, hdd'⟩ := ZFSet.mem_sep.mp hd
          ZFSet.mem_sep.mpr ⟨hw, d', hd', hd'P, hwd.trans hdd'⟩)
      obtain ⟨_, d, hdD, hdP, had⟩ := ZFSet.mem_sep.mp ha
      exact ⟨d, hup_loc haG hdP had, hdD⟩
  have hproj_eq : projImage R₀ (roProjGraph (S.emb 0 n)) G_n_ro = G₀ := by
    have hπ0 : HasProjection R₀ Rₙ (roProjGraph (S.emb 0 n)) := by
      simpa [Nat.zero_add] using hasProjection_roProj (S.emb 0 n)
    have hsub : G₀ ⊆ projImage R₀ (roProjGraph (S.emb 0 n)) G_n_ro := by
      intro q hqG₀
      have hqP := hG₀.subset hqG₀
      let emb0 := roCompleteEmbed (S.emb 0 n)
      have heq_P : apply emb0.fn q ∈ Rₙ.P :=
        (congrArg ForcingPoset.P (roPoset_eq_of_iters_eq S (Nat.zero_add n))) ▸ emb0.apply_mem_P hqP
      have hq_in : apply emb0.fn q ∈ G_n_ro := by
        obtain ⟨B, -, hEv⟩ := hf_ev _ heq_P
        refine ⟨heq_P, hall_hit (hCm _ heq_P) hEv fun Gₙ hGₙ hpr ↦ ?_⟩
        have hG_r := roPreFilter_generic hGₙ
        have hG_0n : IsGeneric (S.iters (0 + n)).poset (roPreFilter (S.iters n).poset Gₙ) :=
          isGeneric_iters_cast_bt S (Nat.zero_add n).symm hG_r.1
        have hfr0 : Tools.roFilter (S.iters (0 + n)).poset
            (roPreFilter (S.iters n).poset Gₙ) = Gₙ := by
          change roFilter (S.iters (0 + n)).poset (roPreFilter (S.iters n).poset Gₙ) = Gₙ
          rw [roFilter_eq_of_iters_eq S (Nat.zero_add n), hG_r.2.1]
        have hp_eq := roProjImage_eq_roFilter_preimage (S.emb 0 n) (Tools.ro_generic_of hG_0n).1
        rw [hfr0] at hp_eq
        have hpr_raw := roCompleteEmbed_preimage_roFilter_bc (S.emb 0 n) hG_0n
        rw [show roFilter (S.iters (0 + n)).poset (roPreFilter (S.iters n).poset Gₙ) = Gₙ from
          hfr0] at hpr_raw
        have hmem_pre : q ∈ emb0.preimage Gₙ := by
          have h : q ∈ projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ := hpr.symm ▸ hqG₀
          rw [hp_eq] at h
          change q ∈ (roCompleteEmbed (S.emb 0 n)).preimage Gₙ
          rw [hpr_raw]
          have hpre_eq : ∀ {a b : ℕ} (he : a = b) (p : ZFSet.{u}),
              p ∈ roPreFilter (S.iters a).poset Gₙ ↔ p ∈ roPreFilter (S.iters b).poset Gₙ :=
            by intro a b he; subst he; exact fun _ ↦ Iff.rfl
          obtain ⟨h1, p, hp, hpa⟩ := h
          exact ⟨h1, p, ⟨hp.1, (hpre_eq (Nat.zero_add n) _).mp hp.2⟩, hpa⟩
        exact (hf_read Gₙ hGₙ hpr _ heq_P).mp hmem_pre.2
      have hle : R₀.Le (apply (roProjGraph (S.emb 0 n)) (apply emb0.fn q)) q := by
        have hproj_eq_q : apply (roProjGraph (S.emb 0 n)) (apply emb0.fn q) = q :=
          roProjGraph_apply_roCompleteEmbed (S.emb 0 n) hqP
        rw [hproj_eq_q]; exact R₀.le_refl q hqP
      exact ⟨hqP, apply emb0.fn q, hq_in, hle⟩
    have hpr_gen := projImage_generic hπ0 hG_n_gen
    ext q; refine ⟨fun hq ↦ ?_, fun hq ↦ hsub hq⟩
    by_contra hno
    let D := ZFSet.sep (fun r ↦ R₀.Le r q ∨ ¬ R₀.Compat r q) R₀.P
    have hDm : D ∈ s.middle.carrier := by
      have _ := R₀.P_mem; have _ := R₀.le_mem
      have _ := TransitiveModel.trans R₀.P_mem (hpr_gen.subset hq)
      have hle := CapturePatterns.le_def R₀; have hcp := compat_def R₀
      exact sep_mem_of_definable (by zfdef [hle, hcp]) R₀.P_mem
    obtain ⟨r, hrG₀, hrD⟩ := hG₀.meets_dense D hDm fun p hp ↦ by
      by_cases hc : R₀.Compat p q
      · obtain ⟨w, hw, hwp, hwq⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwq⟩, hwp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hc⟩, R₀.le_refl p hp⟩
    rcases (ZFSet.mem_sep.mp hrD).2 with hrq | hinc
    · exact hno (hG₀.upward hrG₀ (hpr_gen.subset hq) hrq)
    · obtain ⟨w, hw, hwr, hwq⟩ := hpr_gen.directed (hsub hrG₀) hq
      exact hinc ⟨w, hpr_gen.subset hw, hwr, hwq⟩
  refine ⟨hG_n_gen, hproj_eq, ?_⟩
  have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp
    (iterZName_mem_tuples S n hG_n_gen)
  have hnf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz_n
  refine func_ext hzf hnf fun i hi ↦ ?_
  obtain ⟨i', rfl⟩ := index_cases hi
  have hfi := (mem_cantorRealsIn.mp (apply_mem_codomain hzf hi)).2
  have hni := (mem_cantorRealsIn.mp (apply_mem_codomain hnf hi)).2
  refine func_ext hfi hni fun j hj ↦ ?_
  obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
  have hbw : apply (apply (val G_n_ro (iterZName S n)) (zfNat i'.val)) (zfNat j') ∈ zfNat 2 :=
    apply_mem_codomain hfi hj
  obtain ⟨b, hb⟩ : ∃ b : ℕ, b < 2 ∧
      apply (apply (val G_n_ro (iterZName S n)) (zfNat i'.val)) (zfNat j') = zfNat b := by
    obtain ⟨b, hb⟩ := index_cases hbw; exact ⟨b.val, b.isLt, hb⟩
  rw [hb.2]
  have hcyl_ev := hasEval_cylCode (V := W₀) cantorRealsIn_mem i'.isLt j' b
  have hcyl_m : cylCode i'.val j' b ∈ W₀ := cylCode_mem i'.val j' b
  let φ := uniform_isPointwiseEvalRel.{u}.choose
  have hφ := uniform_isPointwiseEvalRel.{u}.choose_spec
  let ρ_c : ℕ → ZFSet.{u} := envOfList [check Rₙ.one (cylCode i'.val j' b),
    check Rₙ.one (zfNat n), iterZName S n, check Rₙ.one (zfNat 1)]
  have hρ_M : ∀ k, ρ_c k ∈ s.middle.carrier :=
    envOfList_forall (empty_mem _) fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl
      · exact check_mem Rₙ.one_mem (cylCode_mem i'.val j' b)
      · exact check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      · exact (iterZName_isName S n).mem
      · exact check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
  have hρ_N : ∀ k, IsName Rₙ.P (ρ_c k) :=
    envOfList_forall (isName_empty _) fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl
      · exact isName_check Rₙ.one_mem_P _
      · exact isName_check Rₙ.one_mem_P _
      · exact (iterZName_isName S n).isName
      · exact isName_check Rₙ.one_mem_P _
  have hreal_c : ∀ Gₙ, ∀ hGₙ : IsGeneric Rₙ Gₙ,
      Realize (s.middle.extend Rₙ hGₙ).carrier φ (val Gₙ ∘ ρ_c) ↔
        apply (apply (val Gₙ (iterZName S n)) (zfNat i'.val)) (zfNat j') = zfNat b := by
    intro Gₙ hGₙ
    have : TransitiveModel (s.middle.extend Rₙ hGₙ).carrier := (s.middle.extend Rₙ hGₙ).model
    have hρv : val Gₙ ∘ ρ_c =
        envOfList [cylCode i'.val j' b, zfNat n, val Gₙ (iterZName S n), zfNat 1] := by
      funext k; match k with
      | 0 => exact val_check hGₙ.one_mem _
      | 1 => exact val_check hGₙ.one_mem _
      | 2 => rfl
      | 3 => exact val_check hGₙ.one_mem _
      | _ + 4 => exact val_empty Gₙ
    rw [hρv]
    have hW := (hφ (s.middle.extend Rₙ hGₙ).carrier _ (envOfList_forall (empty_mem _) fun y hy ↦ by
      rcases List.mem_cons.mp hy with rfl | hy
      · exact subset_genericExtension _ hGₙ.one_mem (cylCode_mem i'.val j' b)
      rcases List.mem_cons.mp hy with rfl | hy
      · exact subset_genericExtension _ hGₙ.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      rcases List.mem_cons.mp hy with rfl | hy
      · exact (iterZName_isName S n).value hGₙ
      rcases List.mem_cons.mp hy with rfl | hy
      · exact subset_genericExtension _ hGₙ.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      exact (List.not_mem_nil hy).elim))
    have hcylW := hasEval_cylCode (V := (s.middle.extend Rₙ hGₙ).carrier)
      cantorRealsIn_mem i'.isLt j' b
    exact hW.trans ((isPointwiseEvalRel_iff (iterZName_mem_tuples S n hGₙ)).trans
      ((evalCodeOn_iff_pointwiseEvalRk hcylW (iterZName_mem_tuples S n hGₙ)).symm.trans
        (evalCodeOn_cylCode i'.isLt j' b (iterZName_mem_tuples S n hGₙ))))
  obtain ⟨q, hqG, hfq⟩ := (truth_lemma hG_n_gen φ hρ_M hρ_N).mp ((hreal_c G_n_ro hG_n_gen).mpr hb.2)
  have hev := hforce_imp hqG hcyl_m hcyl_ev fun Gₙ hGₙ _ hq' ↦
    (evalCodeOn_cylCode i'.isLt j' b (iterZName_mem_tuples S n hGₙ)).mpr
      ((hreal_c Gₙ hGₙ).mp ((truth_lemma hGₙ φ hρ_M hρ_N).mpr ⟨q, hq', hfq⟩))
  exact ((evalCodeOn_cylCode i'.isLt j' b hz_n).mp hev).symm

end TopologyByExample.Forcing.CaptureWideModels
