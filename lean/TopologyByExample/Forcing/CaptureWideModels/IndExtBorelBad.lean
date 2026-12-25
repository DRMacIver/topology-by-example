/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelCompat

/-!
# Ruling out the bad Case B set via compatibility on `S'`

Proves `bad_nonpos_of_compat_borel`: given `∀ r' ≤ r₀, Compat (emb' r') q` on
`S' : RemapStageData s c P_tag (insert δ δ)` (with `δ ∈ dom u_r`, `δ ∈ dom u_q`,
and `0 < k`), any `P₀`-name `σ_bad` whose evaluation below `p₀ ∈ G₀` implies
the `r₀` cone condition at stage `l + n` and is disjoint from the `q` cone
condition at stage `l + (n + k)` must have non-positive trace on `c.X^(l + n)`
in `W₀`.

Uses `exists_ro_generic_hitting_entry` (from `IndExtBorelCompat.lean`) together
with `code_imp_of_sub_padLeft` / `code_imp_of_sub_zero` so that `z_l' ∈ c.X^l`
is never needed explicitly.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

private theorem htake_mem_bd {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + m))) :
    takeFirst l m z ∈ tuples W (cantorRealsIn W) (zfNat l) :=
  (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr
    (tuple_func fun i ↦ apply_mem_codomain
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + m))).mp hz)
      (index_mem ⟨i.val, by omega⟩))

private theorem hdrop_zero_bd {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    dropFirst 0 n z = z :=
  func_ext
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp
      (dropFirst_mem_tuples cantorRealsIn_mem (by simpa [Nat.zero_add] using hz)))
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz)
    fun idx hi ↦ by
      obtain ⟨i, rfl⟩ := index_cases hi
      rw [apply_dropFirst (i := i)]; simp

private theorem htake_concat_bd {W : Set ZFSet.{u}} [TransitiveModel W] {l n k : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + (n + k)))) :
    concatTuple l n (takeFirst l (n + k) z)
      (takeFirst n k (dropFirst l (n + k) z)) =
      takeFirst (l + n) k (by simpa [Nat.add_assoc] using hz |> fun _ ↦ z) := by
  have hz' : z ∈ tuples W (cantorRealsIn W) (zfNat (l + n + k)) := by
    simpa [Nat.add_assoc] using hz
  have htf1 := htake_mem_bd hz
  have hdf := dropFirst_mem_tuples cantorRealsIn_mem hz
  have htn := htake_mem_bd hdf
  have htf2 := htake_mem_bd hz'
  exact func_ext
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
      (concatTuple_mem_tuples cantorRealsIn_mem htf1 htn))
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp htf2)
    fun idx hi ↦ by
      obtain ⟨j, rfl⟩ := index_cases hi
      by_cases hj : j.val < l
      · rw [apply_concatTuple_lt' hj]
        have h1 : apply (takeFirst l (n + k) z) (zfNat j.val) = apply z (zfNat j.val) :=
          tuple_apply _ ⟨j.val, hj⟩
        have h2 : apply (takeFirst (l + n) k z) (zfNat j.val) = apply z (zfNat j.val) :=
          tuple_apply _ ⟨j.val, by omega⟩
        rw [h1, h2]
      · have hja : j.val - l < n := by omega
        have h' := apply_concatTuple_add' (l := l) (n := n)
          (z_l := takeFirst l (n + k) z)
          (v := takeFirst n k (dropFirst l (n + k) z)) hja
        rw [show l + (j.val - l) = j.val by omega] at h'
        rw [h']
        have h1 : apply (takeFirst n k (dropFirst l (n + k) z)) (zfNat (j.val - l)) =
            apply (dropFirst l (n + k) z) (zfNat (j.val - l)) := tuple_apply _ ⟨j.val - l, hja⟩
        have h2 : apply (takeFirst (l + n) k z) (zfNat j.val) = apply z (zfNat j.val) :=
          tuple_apply _ ⟨j.val, j.isLt⟩
        rw [h1, h2, apply_dropFirst (i := ⟨j.val - l, by omega⟩)]
        exact congrArg (apply z) (congrArg zfNat (Nat.add_sub_of_le (Nat.le_of_not_lt hj)))

/-- Build the `f_read` function from `exists_read_tab_name` over `G₀`. -/
theorem readFn_of_sigma {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {n : ℕ} (hn : 0 < n) {σ_r : ZFSet.{u}}
    (hσr_m : σ_r ∈ s.middle.carrier) (hσr_n : IsName (roPoset (S.iters 0).poset).P σ_r)
    (hσr_spec : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      let W₀ := (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      (∀ q ∈ (roPoset (S.iters n).poset).P, ∃ A ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) (readSlice (val G₀ σ_r) q n) A) ∧
      ∀ Gₙ, ∀ hGₙ : IsGeneric (roPoset (S.iters n).poset) Gₙ,
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) Gₙ = G₀ →
        ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ Gₙ ↔
          evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hGₙ).carrier n
            (readSlice (val G₀ σ_r) q n) (val Gₙ (iterZName S n)))
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀) :
    let _ := R
    let _ := hn
    let R₀ := roPoset (S.iters 0).poset
    let Rₙ := roPoset (S.iters n).poset
    let W₀ := (s.middle.extend R₀ hG₀).carrier
    ∃ f_read ∈ W₀, ZFSet.IsFunc Rₙ.P (powersetIn W₀ (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ Rₙ.P, apply f_read q = readSlice (val G₀ σ_r) q n) ∧
      (∀ q ∈ Rₙ.P, ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) A) ∧
      (∀ Gₙ, ∀ hGₙ : IsGeneric Rₙ Gₙ,
        projImage R₀ (roProjGraph (S.emb 0 n)) Gₙ = G₀ →
        ∀ q ∈ Rₙ.P, q ∈ Gₙ ↔
          evalCodeOn (s.middle.extend Rₙ hGₙ).carrier n (apply f_read q)
            (val Gₙ (iterZName S n))) := by
  intro _ _ R₀ Rₙ W₀
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension R₀ hG₀.one_mem
  obtain ⟨hEv_r, hRead_r⟩ := hσr_spec G₀ hG₀
  have hval_r_m : val G₀ σ_r ∈ W₀ := (Name.mk hσr_m hσr_n).value hG₀
  have hCBn_m : codeBase.{u} (zfNat n) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  let f_read := ZFSet.pairSep (fun q C ↦ C = readSlice (val G₀ σ_r) q n) Rₙ.P
    (powersetIn W₀ (codeBase (zfNat n)))
  have hrm : ∀ q ∈ Rₙ.P, readSlice (val G₀ σ_r) q n ∈ powersetIn W₀ (codeBase (zfNat n)) :=
    fun q hq ↦ (mem_powersetIn hCBn_m).mpr
      ⟨sep_mem_of_definable
        (by have _ := hval_r_m; have _ := hMW₀ (TransitiveModel.trans Rₙ.P_mem hq); zfdef)
        hCBn_m, ZFSet.sep_subset⟩
  have hf_m : f_read ∈ W₀ := by
    have _ := hval_r_m; have _ := hCBn_m
    have hd : Definable2 W₀ fun q C ↦ (∀ w ∈ C, w ∈ codeBase (zfNat n)) ∧
        ∀ w ∈ codeBase (zfNat n), w ∈ C ↔ ZFSet.pair q w ∈ val G₀ σ_r := by zfdef
    exact pairSep_mem (hd.of_iff fun ρ _ ↦ ⟨fun ⟨hs, hi⟩ ↦ ZFSet.ext fun w ↦
        ⟨fun hw ↦ ZFSet.mem_sep.mpr ⟨hs w hw, (hi w (hs w hw)).mp hw⟩,
         fun hw ↦ (hi w (ZFSet.mem_sep.mp hw).1).mpr (ZFSet.mem_sep.mp hw).2⟩,
      fun he ↦ ⟨fun w hw ↦ (ZFSet.mem_sep.mp (he ▸ hw)).1,
        fun w hw ↦ by
          rw [he]; exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,
            fun h ↦ ZFSet.mem_sep.mpr ⟨hw, h⟩⟩⟩⟩)
      (hMW₀ Rₙ.P_mem) (powersetIn_mem hCBn_m)
  have hf_f : ZFSet.IsFunc Rₙ.P (powersetIn W₀ (codeBase (zfNat n))) f_read :=
    ⟨Filling.pairSep_subset, fun q hq ↦ ⟨readSlice (val G₀ σ_r) q n,
      Filling.pair_mem_pairSep.mpr ⟨hq, hrm q hq, rfl⟩,
      fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩
  have hf_app : ∀ q ∈ Rₙ.P, apply f_read q = readSlice (val G₀ σ_r) q n := fun q hq ↦
    apply_eq_of_mem (isFunction_of_isFunc hf_f)
      (Filling.pair_mem_pairSep.mpr ⟨hq, hrm q hq, rfl⟩)
  exact ⟨f_read, hf_m, hf_f, hf_app,
    fun q hq ↦ by rw [hf_app q hq]; exact hEv_r q hq,
    fun Gₙ hGₙ hp q hq ↦ by rw [hf_app q hq]; exact hRead_r Gₙ hGₙ hp q hq⟩

/-- Helper: `read_tab_generic_of_padLeft` pullback extension satisfies `Wₙ ⊆ W_ln`. -/
theorem read_tab_ext_sub {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l n : ℕ} {G₀ G_ln : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln)
    (hproj₀ : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n))) G_ln = G₀)
    {f_read : ZFSet.{u}}
    (hf_m : f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hf_ev : ∀ q ∈ (roPoset (S.iters n).poset).P,
      ∃ A ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
          (zfNat n) (apply f_read q) A)
    {G_n : Set ZFSet.{u}} (hGn : IsGeneric (roPoset (S.iters n).poset) G_n)
    (hGn_eq : G_n = { q | q ∈ (roPoset (S.iters n).poset).P ∧
      evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier n
        (apply f_read q) (dropFirst l n (val G_ln (iterZName S (l + n)))) }) :
    (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier ⊆
      (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier := by
  let Rₙ := roPoset (S.iters n).poset
  let W₀ := (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
  let W_ln := (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hW₀_ln : W₀ ⊆ W_ln := ext_sub_of_proj0 R hG₀ hG_ln hproj₀
  let z_n := dropFirst l n (val G_ln (iterZName S (l + n)))
  have hz_n : z_n ∈ tuples W_ln (cantorRealsIn W_ln) (zfNat n) :=
    dropFirst_mem_tuples cantorRealsIn_mem (iterZName_mem_tuples S (l + n) hG_ln)
  have hz_n_m : z_n ∈ W_ln :=
    TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hz_n
  have h1m_ln : zfNat.{u} 1 ∈ W_ln := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have hnm_ln : zfNat.{u} n ∈ W_ln := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  obtain ⟨ψ, hψ⟩ := uniform_isPointwiseEvalRel.{u}
  have hdef_q : Definable1 W_ln fun q ↦
      IsPointwiseEvalRel W_ln (apply f_read q) (zfNat n) z_n (zfNat 1) := by
    let idx : ℕ → ℕ := fun i ↦ match i with | 0 => 0 | 1 => 1 | 2 => 3 | _ => 5
    have hpar_m : ∀ i, envOfList [zfNat n, z_n, zfNat 1] i ∈ W_ln :=
      envOfList_forall (empty_mem W_ln) fun w hw ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl <;> assumption
    have hdef_C : Definable1 W_ln fun C ↦
        IsPointwiseEvalRel W_ln C (zfNat n) z_n (zfNat 1) := by
      refine ⟨ψ.reindex idx, envOfList [zfNat n, z_n, zfNat 1], hpar_m, fun ρ hρ ↦ ?_⟩
      rw [Forcing.realize_reindex]
      have h1 := (hψ W_ln (interleave ρ (envOfList [zfNat n, z_n, zfNat 1]) ∘ idx)
        (fun i ↦ interleave_mem hρ hpar_m (idx i))).symm
      exact Iff.trans (by
        dsimp only [Function.comp_apply, idx, interleave, envOfList]; rfl) h1
    have _ := hW₀_ln hf_m; zfdef [hdef_C, def_app, app_mem]
  have hgset_m : genericSet Rₙ G_n ∈ W_ln := by
    have hs := sep_mem_of_definable hdef_q (hW₀_ln (hMW₀ Rₙ.P_mem))
    convert hs using 1; ext q
    rw [mem_genericSet hGn.subset, ZFSet.mem_sep, hGn_eq]
    simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨hq, hev⟩
      obtain ⟨Aq, -, hAq⟩ := hf_ev q hq
      obtain ⟨_, -, hAq_ln⟩ := hasEval_cantor_lift hW₀_ln
        (apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hq))) hAq
      exact ⟨hq, (isPointwiseEvalRel_iff hz_n).mpr
        ((evalCodeOn_iff_pointwiseEvalRk hAq_ln hz_n).mp hev)⟩
    · rintro ⟨hq, hpt⟩
      obtain ⟨Aq, -, hAq⟩ := hf_ev q hq
      obtain ⟨_, -, hAq_ln⟩ := hasEval_cantor_lift hW₀_ln
        (apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hq))) hAq
      exact ⟨hq, (evalCodeOn_iff_pointwiseEvalRk hAq_ln hz_n).mpr
        ((isPointwiseEvalRel_iff hz_n).mp hpt)⟩
  exact genericExtension_subset_of_mem Rₙ hGn.subset (hMW₀.trans hW₀_ln) hgset_m

/-- Build `τ_map` and `C_map` at a single stage `m` for a Case 2 `BorelTable`. -/
theorem exists_ro_tbl_and_code_map {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l : ℕ} (hl : 0 < l) {B T : ℕ → ZFSet.{u}} {m : ℕ}
    (tbl : BorelTable (normPoset (S.iters m).poset) c.X (zfNat l) (B m) (T m)) :
    let Rₘ := roPoset (S.iters m).poset
    let Tx := tuples s.middle.carrier c.X (zfNat l)
    ∃ τ_map ∈ s.middle.carrier, ∃ C_map ∈ s.middle.carrier,
      ZFSet.IsFunc (entries s.middle.carrier true)
        (powersetIn s.middle.carrier (ZFSet.prod (dom (check Rₘ.one Tx)) Rₘ.P)) τ_map ∧
      ZFSet.IsFunc (entries s.middle.carrier true)
        (powersetIn s.middle.carrier (ZFSet.prod (dom (check Rₘ.one (codeBase (zfNat l)))) Rₘ.P))
        C_map ∧
      (∀ e ∈ entries s.middle.carrier true,
        IsName Rₘ.P (apply τ_map e) ∧
        ∀ G, ∀ _hG : IsGeneric (S.iters m).poset G,
          val (roFilter (S.iters m).poset G) (apply τ_map e) =
            val (normFilter (S.iters m).poset G) (apply (T m) e)) ∧
      (∀ e ∈ entries s.middle.carrier true,
        ∀ G, ∀ hG : IsGeneric Rₘ G,
          let W := (s.middle.extend Rₘ hG).carrier
          val G (apply C_map e) ⊆ codeBase (zfNat l) ∧
          ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat l) (val G (apply C_map e)) A ∧
            A ∩ tuples W c.X (zfNat l) =
              val (normFilter (S.iters m).poset (roPreFilter (S.iters m).poset G))
                (apply (T m) e)) := by
  intro Rₘ Tx
  have hEm : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
  have hXm : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hXsub : c.X ⊆ cantorRealsIn s.middle.carrier := (baseTowerLift s c).X_sub_cantor
  obtain ⟨τ_map, hτ_m, hτ_f, hτ_sp⟩ := exists_ro_tbl_map tbl
  obtain ⟨C_map, hC_m, hC_f, hC_sp⟩ := exists_borel_code_map (R.toReadTableTower.ccc m) hl
    hXm hXsub hEm hτ_m (fun e he ↦ (hτ_sp e he).1) (fun e he G hG ↦ by
      obtain ⟨hGp, hW⟩ := roPreFilter_generic hG
      have hve := (hτ_sp e he).2 (roPreFilter (S.iters m).poset G) hGp
      rw [hW.1] at hve; rw [hve]
      have hbor := (mem_positives.mp ((mem_restrictBelow.mp
        (tbl.cond _ (normFilter_generic hGp) he)).1)).1
      have hEqW : (s.middle.extend (normPoset (S.iters m).poset)
          (normFilter_generic hGp)).carrier = (s.middle.extend Rₘ hG).carrier :=
        (genericExtension_normFilter_eq hGp).trans hW.2
      have hbc : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
          (_ : W₁ = W₂), borel W₁ c.X (zfNat l) = borel W₂ c.X (zfNat l) := by
        intro W₁ W₂ _ _ h; subst h; rfl
      exact (hbc hEqW).subset hbor)
  refine ⟨τ_map, hτ_m, C_map, hC_m, hτ_f, hC_f, hτ_sp, fun e he G hG ↦ ?_⟩
  obtain ⟨hGp, hW⟩ := roPreFilter_generic hG
  obtain ⟨hsub, A, hAm, hEv, hEq⟩ := hC_sp e he G hG
  have hve := (hτ_sp e he).2 (roPreFilter (S.iters m).poset G) hGp
  rw [hW.1] at hve
  exact ⟨hsub, A, hAm, hEv, hEq.trans hve⟩

/-- If `w = (a_w, u_w) ≤ r'` in `(S'.iters m).poset` with `δ ∈ dom u_r'`,
then `w` projects below `r'` in `(S.iters m).poset` and its `T m` entry is forced
to be a subset of `r'`'s `T m` entry. -/
theorem entry_sub_of_le_borel {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {l : ℕ} {B T : ℕ → ZFSet.{u}}
    (_hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    (tbl : ∀ j, BorelTable (normPoset (S.iters j).poset) c.X (zfNat l) (B j) (T j))
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (T j) true)
    {m : ℕ} {a_w u_w a_r u_r : ZFSet.{u}}
    (hle : (S'.iters m).poset.Le (ZFSet.pair a_w u_w) (ZFSet.pair a_r u_r))
    (hδr : δ ∈ dom u_r)
    {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters m).poset G)
    (hwG : ZFSet.pair a_w (restrict u_w δ) ∈ G) :
    val (normFilter (S.iters m).poset G) (apply (T m) (apply u_w δ)) ⊆
      val (normFilter (S.iters m).poset G) (apply (T m) (apply u_r δ)) := by
  obtain ⟨ha_w, hu_w, -, hu_r, -, hext⟩ := (S'.iters m).le_iff.mp hle
  have hδw : δ ∈ dom u_w := hext.1 hδr
  have he_w := valid_entry_mem hu_w hδw
  have he_r := valid_entry_mem hu_r hδr
  have hwr_p : restrict u_w δ ∈ s.base.pool δ :=
    mem_pool.mpr ((mem_pool.mp hu_w).cut (S.iters m).mem)
  have hpt : PairTest (S'.books m) δ a_w (restrict u_w δ) (apply u_w δ) (apply u_r δ) :=
    hext.2 δ hδr
  have hrow := (htest_iff m a_w ha_w (restrict u_w δ) hwr_p
    (apply u_w δ) he_w (apply u_r δ) he_r).mp hpt
  have hp_norm : normElem (S.iters m).poset.one (ZFSet.pair a_w (restrict u_w δ)) ∈
      (normPoset (S.iters m).poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a_w (restrict u_w δ), ZFSet.pair_mem_prod.mpr ⟨ha_w, hwr_p⟩, rfl⟩
  have hnf_G := normFilter_generic hG
  have hp_in_nf : normElem (S.iters m).poset.one (ZFSet.pair a_w (restrict u_w δ)) ∈
      normFilter (S.iters m).poset G := ⟨_, hwG, rfl⟩
  exact ((tbl m).row_iff hp_norm he_w he_r).mp hrow _ hnf_G hp_in_nf

set_option maxHeartbeats 600000 in
-- Checking `Forces.mono`, `truth_lemma`, and `evalCodeOn_abs` across four nested
-- generic extensions exceeds the default 200k heartbeat limit during elaboration.
set_option linter.longDeclaration false in
/-- Main Case B contradiction lemma: if `∀ r' ≤ r₀, Compat (emb' r') q` on `S'` and
`σ_bad` (below `p₀ ∈ G₀`) implies the `r₀` cone condition at `l + n` while excluding the
`q` cone condition at `l + (n + k)`, then `σ_bad` evaluates to a non-positive set in `W₀`. -/
theorem bad_nonpos_of_compat_borel {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} (R : TowerRO S)
    {l : ℕ} (hl : 0 < l) {B T : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    (tbl : ∀ j, BorelTable (normPoset (S.iters j).poset) c.X (zfNat l) (B j) (T j))
    (hpe : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasPosExt (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (T j) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (T (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (T n) (apply u δ)))
    {n k : ℕ} {a_r u_r a_q u_q : ZFSet.{u}}
    (hr₀ : ZFSet.pair a_r u_r ∈ (S'.iters n).poset.P) (hδr : δ ∈ dom u_r)
    (hq : ZFSet.pair a_q u_q ∈ (S'.iters (n + k)).poset.P) (hδq : δ ∈ dom u_q)
    (hcompat_all : ∀ r' ∈ (S'.iters n).poset.P,
      (S'.iters n).poset.Le r' (ZFSet.pair a_r u_r) →
      (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn r') (ZFSet.pair a_q u_q))
    {p₀ σ_bad A_bad : ZFSet.{u}}
    (hp₀P : p₀ ∈ (S.iters 0).poset.P)
    (hσb_m : σ_bad ∈ s.middle.carrier) (hσb_n : IsName (roPoset (S.iters 0).poset).P σ_bad)
    (hσb_ev : ∀ G₀', ∀ hG₀' : IsGeneric (roPoset (S.iters 0).poset) G₀',
      roElem (S.iters 0).poset p₀ ∈ G₀' →
      val G₀' σ_bad ⊆ codeBase (zfNat (l + n)) ∧
      ∃ A ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀').carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀').carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀').carrier)
          (zfNat (l + n)) (val G₀' σ_bad) A)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hp₀G₀ : roElem (S.iters 0).poset p₀ ∈ G₀)
    (hAb_ev : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
      (zfNat (l + n)) (val G₀ σ_bad) A_bad)
    (hσb_imp_r : ∀ G_ln, ∀ hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln,
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n))) G_ln = G₀ →
      evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier
        (l + n) (val G₀ σ_bad) (val G_ln (iterZName S (l + n))) →
      ∀ G_n, ∀ hGn : IsGeneric (roPoset (S.iters n).poset) G_n,
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G_n = G₀ →
        val G_n (iterZName S n) = dropFirst l n (val G_ln (iterZName S (l + n))) →
        (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier ⊆
          (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier →
        roElem (S.iters n).poset (ZFSet.pair a_r (restrict u_r δ)) ∈ G_n ∧
        takeFirst l n (val G_ln (iterZName S (l + n))) ∈
          val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset G_n))
            (apply (T n) (apply u_r δ)))
    (hσb_disj : ∀ G₀', ∀ _hG₀' : IsGeneric (roPoset (S.iters 0).poset) G₀',
      roElem (S.iters 0).poset p₀ ∈ G₀' →
      ∀ G_lnk, ∀ hG_lnk : IsGeneric (roPoset (S.iters (l + (n + k))).poset) G_lnk,
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + (n + k)))) G_lnk = G₀' →
        ∀ G_nk, ∀ hG_nk : IsGeneric (roPoset (S.iters (n + k)).poset) G_nk,
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (n + k))) G_nk = G₀' →
          val G_nk (iterZName S (n + k)) = dropFirst l (n + k)
            (val G_lnk (iterZName S (l + (n + k)))) →
          (s.middle.extend (roPoset (S.iters (n + k)).poset) hG_nk).carrier ⊆
            (s.middle.extend (roPoset (S.iters (l + (n + k))).poset) hG_lnk).carrier →
          roElem (S.iters (n + k)).poset (ZFSet.pair a_q (restrict u_q δ)) ∈ G_nk →
          evalCodeOn (s.middle.extend (roPoset (S.iters (l + (n + k))).poset) hG_lnk).carrier
            (l + n) (val G₀' σ_bad)
            (takeFirst (l + n) k
              (by simpa [Nat.add_assoc] using val G_lnk (iterZName S (l + (n + k))))) →
          False) :
    ¬ Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat (l + n))
        (A_bad ∩ tuples (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X
          (zfNat (l + n))) := by
  intro hpos
  let M := s.middle
  let RT := R.toReadTableTower
  let R₀ := roPoset (S.iters 0).poset
  let Rₙ := roPoset (S.iters n).poset
  let R_nk := roPoset (S.iters (n + k)).poset
  let W₀ := (M.extend R₀ hG₀).carrier
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension R₀ hG₀.one_mem
  have hXm : c.X ∈ M.carrier := s.ground_sub c.mem_X
  have hx₀ : c.X ∈ W₀ := hMW₀ hXm
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ :=
    (baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1m : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hωm (zfNat_mem_omega 1)
  have hEm : entries M.carrier true ∈ M.carrier := entries_mem true
  have hpe₀' : HasPosExt W₀ c.X :=
    (by intro V₁ V₂ _ _ h; subst h; exact id :
      ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
        HasPosExt V₁ c.X → HasPosExt V₂ c.X)
      (roPreFilter_generic hG₀).2.2 (hpe _ (roPreFilter_generic hG₀).1)
  have hCb_m : val G₀ σ_bad ∈ W₀ := (Name.mk hσb_m hσb_n).value hG₀
  have hCb_sub := (hσb_ev G₀ hG₀ hp₀G₀).1
  -- Hit `A_bad` to get a full `G_ln` extending `G₀` satisfying `val G₀ σ_bad`.
  obtain ⟨r_b, hr_b, hr_hit⟩ := R.code_pos_mem_quotient 0 (l + n) G₀ hG₀
    (val G₀ σ_bad) (A_bad ∩ tuples W₀ c.X (zfNat (l + n)))
    hCb_m (hasEval_trace hx₀ hXsub₀ hAb_ev) hpos
  obtain ⟨G_ln, hG_ln, hr_bG, hpr_ln⟩ := exists_generic_of_mem_quotient (RT.proj 0 (l + n)) hG₀ hr_b
  have hz_ln_raw := hr_hit G_ln hG_ln hr_bG hpr_ln
  have hG_lnc : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln := by
    have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_ln →
        IsGeneric (roPoset (S.iters b).poset) G_ln := by rintro _ _ rfl; exact id
    exact aux (Nat.zero_add (l + n)) hG_ln
  have hpr_lnc : projImage R₀ (roProjGraph (S.emb 0 (l + n))) G_ln = G₀ := hpr_ln
  let W_ln := (M.extend (roPoset (S.iters (l + n)).poset) hG_lnc).carrier
  have hW₀_ln : W₀ ⊆ W_ln := ext_sub_of_proj0 R hG₀ hG_lnc hpr_lnc
  have hz_ln_t := iterZName_mem_tuples S (l + n) hG_lnc
  have hbad_ln : evalCodeOn W_ln (l + n) (val G₀ σ_bad) (val G_ln (iterZName S (l + n))) := by
    rw [← hdrop_zero_bd hz_ln_t]
    have hcast : ∀ {a b : ℕ} (_ : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) G_ln)
        (h2 : IsGeneric (roPoset (S.iters b).poset) G_ln),
        evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier (l + n)
          (val G₀ σ_bad) (dropFirst 0 (l + n) (val G_ln (iterZName S a))) →
        evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier (l + n)
          (val G₀ σ_bad) (dropFirst 0 (l + n) (val G_ln (iterZName S b))) := by
      rintro _ _ rfl _ _; exact id
    exact hcast (Nat.zero_add (l + n)) hG_ln hG_lnc hz_ln_raw
  -- Build `τ_map`/`C_map` at stages `n` and `n + k`.
  obtain ⟨τ_map_n, hτn_m, C_map_n, hCn_m, hτn_f, hCn_f, hτn_sp, hCn_sp⟩ :=
    exists_ro_tbl_and_code_map R hl (tbl n)
  obtain ⟨_, _, C_map_nk, hCnk_m, _, hCnk_f, _, hCnk_sp⟩ :=
    exists_ro_tbl_and_code_map R hl (tbl (n + k))
  -- Build the pullback generic `G_n` at stage `n` with `Wₙ ⊆ W_ln`.
  have hex_Gn : ∃ G_n, ∃ hGn : IsGeneric Rₙ G_n,
      projImage R₀ (roProjGraph (S.emb 0 n)) G_n = G₀ ∧
      val G_n (iterZName S n) = dropFirst l n (val G_ln (iterZName S (l + n))) ∧
      (M.extend Rₙ hGn).carrier ⊆ W_ln ∧
      (∀ (C₁ A₁ C₂ A₂ : ZFSet.{u}),
        C₁ ∈ (M.extend Rₙ hGn).carrier → C₂ ∈ (M.extend Rₙ hGn).carrier →
        HasEval (M.extend Rₙ hGn).carrier (cantorRealsIn (M.extend Rₙ hGn).carrier)
          (zfNat l) C₁ A₁ →
        HasEval (M.extend Rₙ hGn).carrier (cantorRealsIn (M.extend Rₙ hGn).carrier)
          (zfNat l) C₂ A₂ →
        evalCodeOn W_ln l C₁ (takeFirst l n (val G_ln (iterZName S (l + n)))) →
        evalCodeOn W_ln l C₂ (takeFirst l n (val G_ln (iterZName S (l + n)))) →
        Positive (M.extend Rₙ hGn).carrier c.X (zfNat l)
          ((A₁ ∩ tuples (M.extend Rₙ hGn).carrier c.X (zfNat l)) ∩
           (A₂ ∩ tuples (M.extend Rₙ hGn).carrier c.X (zfNat l)))) := by
    cases n with
    | zero =>
      refine ⟨G₀, hG₀, by
          ext q; constructor
          · rintro ⟨hq, r, hr, hle⟩
            rw [S.apply_roProj_zero 0 (hG₀.subset hr)] at hle; exact hG₀.upward hr hq hle
          · intro hq; exact ⟨hG₀.subset hq, q, hq, by
              rw [S.apply_roProj_zero 0 (hG₀.subset hq)]
              exact R₀.le_refl q (hG₀.subset hq)⟩,
        func_ext
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp (iterZName_mem_tuples S 0 hG₀))
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp
            (dropFirst_mem_tuples cantorRealsIn_mem hz_ln_t))
          fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim,
        hW₀_ln, fun C₁ A₁ C₂ A₂ hC₁ hC₂ hE₁ hE₂ h1 h2 ↦ by
          have hz_tk : takeFirst l 0 (val G_ln (iterZName S (l + 0))) =
              val G_ln (iterZName S (l + 0)) :=
            func_ext
              ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp (htake_mem_bd hz_ln_t))
              ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hz_ln_t)
              fun idx hi ↦ by obtain ⟨i, rfl⟩ := index_cases hi; exact tuple_apply _ i
          exact pos_inter_of_both_eval_zero R hG₀ hG_lnc hpr_lnc hC₁ hC₂ hE₁ hE₂
            (hz_tk ▸ h1) (hz_tk ▸ h2)⟩
    | succ n' =>
      have hn_pos : 0 < n' + 1 := Nat.succ_pos n'
      obtain ⟨σ_rn, hσrn_m, hσrn_n, hσrn_sp⟩ := exists_read_tab_name R hn_pos
      obtain ⟨f_rn, hfrn_m, hfrn_f, _, hfrn_ev, hfrn_rd⟩ := readFn_of_sigma R hn_pos hσrn_m hσrn_n
        hσrn_sp hG₀
      obtain ⟨hGn, hpr_n, hz_n⟩ :=
        read_tab_generic_of_padLeft R hn_pos hG₀ hG_lnc hpr_lnc hfrn_m hfrn_f hfrn_ev hfrn_rd
      have hWn_ln := read_tab_ext_sub R hG₀ hG_lnc hpr_lnc hfrn_m hfrn_ev hGn rfl
      refine ⟨_, hGn, hpr_n, hz_n, hWn_ln, fun C₁ A₁ C₂ A₂ hC₁ hC₂ hE₁ hE₂ h1 h2 ↦
        pos_inter_of_both_eval_padLeft R hl hG₀ hG_lnc hpr_lnc hpe₀' hfrn_m hfrn_f hfrn_ev
          hfrn_rd hGn hpr_n hz_n (fun q hq ↦ by simp [Set.mem_ofPred_eq, hq])
          hC₁ hC₂ hE₁ hE₂ hWn_ln h1 h2⟩
  obtain ⟨G_n, hGn, hpr_n, hz_n, hWn_ln, hpos_inter⟩ := hex_Gn
  obtain ⟨hr_in_Gn, hzl_in_r⟩ := hσb_imp_r G_ln hG_lnc hpr_lnc hbad_ln G_n hGn hpr_n hz_n hWn_ln
  let Wₙ := (M.extend Rₙ hGn).carrier
  have hW₀_n : W₀ ⊆ Wₙ := ext_sub_of_proj0 R hG₀ hGn hpr_n
  obtain ⟨hGn_p, hWn_p⟩ := roPreFilter_generic hGn
  have hEqW_n : (M.extend (normPoset (S.iters n).poset) (normFilter_generic hGn_p)).carrier =
      Wₙ := (genericExtension_normFilter_eq hGn_p).trans hWn_p.2
  -- Build the fiber code `C_fib` of `val G₀ σ_bad` at `z_n`.
  have hz_ln_m := hW₀_ln hCb_m
  have htf_cr := htake_mem_bd hz_ln_t
  obtain ⟨C_fib, A_fib0, hCfib_m, _, hAfib0_ev, hfib_iff, hhit_fib⟩ :
      ∃ C_fib A_fib0, C_fib ∈ Wₙ ∧ A_fib0 ∈ Wₙ ∧
        HasEval Wₙ (cantorRealsIn Wₙ) (zfNat l) C_fib A_fib0 ∧
        (∀ u ∈ tuples Wₙ (cantorRealsIn Wₙ) (zfNat l),
          evalCodeOn Wₙ l C_fib u ↔
            evalCodeOn Wₙ (l + n) (val G₀ σ_bad) (concatTuple l n u (val G_n (iterZName S n)))) ∧
        evalCodeOn W_ln l C_fib (takeFirst l n (val G_ln (iterZName S (l + n)))) := by
    cases n with
    | zero =>
      have hWm0 : Wₙ = W₀ := by
        have aux : ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂) (h1 : IsGeneric R₀ F₁)
            (h2 : IsGeneric R₀ F₂), (M.extend R₀ h1).carrier = (M.extend R₀ h2).carrier := by
          rintro _ _ rfl _ _; rfl
        have hGe : G_n = G₀ := by
          ext q; constructor
          · intro hq
            have : q ∈ projImage R₀ (roProjGraph (S.emb 0 0)) G_n :=
              ⟨hGn.subset hq, q, hq, by
                rw [S.apply_roProj_zero 0 (hGn.subset hq)]; exact R₀.le_refl q (hGn.subset hq)⟩
            rwa [hpr_n] at this
          · intro hq
            rw [← hpr_n] at hq
            obtain ⟨hqP, r, hr, hle⟩ := hq
            rw [S.apply_roProj_zero 0 (hGn.subset hr)] at hle; exact hGn.upward hr hqP hle
        exact aux hGe hGn hG₀
      have hz_tk : takeFirst l 0 (val G_ln (iterZName S (l + 0))) =
          val G_ln (iterZName S (l + 0)) :=
        func_ext
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp htf_cr)
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hz_ln_t)
          fun idx hi ↦ by obtain ⟨i, rfl⟩ := index_cases hi; exact tuple_apply _ i
      obtain ⟨_, A_b0, hAb0_m, hAb0_ev⟩ := hσb_ev G₀ hG₀ hp₀G₀
      have hAb_m : A_bad ∈ W₀ := (HasEval.unique hAb_ev hAb0_ev) ▸ hAb0_m
      refine ⟨val G₀ σ_bad, A_bad, hW₀_n hCb_m, hW₀_n hAb_m,
        (by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            HasEval V₁ (cantorRealsIn V₁) (zfNat l) (val G₀ σ_bad) A_bad →
            HasEval V₂ (cantorRealsIn V₂) (zfNat l) (val G₀ σ_bad) A_bad) hWm0.symm hAb_ev,
        fun u hut ↦ ?_, by rw [hz_tk]; exact hbad_ln⟩
      have hct : concatTuple l 0 u (val G_n (iterZName S 0)) = u :=
        func_ext
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + 0))).mp
            (concatTuple_mem_tuples cantorRealsIn_mem hut (iterZName_mem_tuples S 0 hGn)))
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hut)
          fun idx hi ↦ by
            obtain ⟨i, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' i.isLt
      rw [hct]; exact Iff.rfl
    | succ n' =>
      obtain ⟨_, -, hAb_evn⟩ := hasEval_cantor_lift hW₀_n hCb_m hAb_ev
      have hz_m := iterZName_mem_tuples S (n' + 1) hGn
      obtain ⟨C_fib, hCfb_m, _, ⟨A_fib, hAf_m, hAf_ev⟩, hfib_iff⟩ :=
        exists_substConstTailCode hl (hW₀_n hCb_m) hAb_evn hz_m
      have hhit : evalCodeOn W_ln l C_fib (takeFirst l (n' + 1)
          (val G_ln (iterZName S (l + (n' + 1))))) := by
        refine (hfib_iff W_ln hWn_ln _ htf_cr).mpr ?_
        have hct : concatTuple l (n' + 1) (takeFirst l (n' + 1)
            (val G_ln (iterZName S (l + (n' + 1))))) (val G_n (iterZName S (n' + 1))) =
            val G_ln (iterZName S (l + (n' + 1))) := by
          rw [hz_n]
          exact func_ext
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + (n' + 1)))).mp
              (concatTuple_mem_tuples cantorRealsIn_mem htf_cr
                (dropFirst_mem_tuples cantorRealsIn_mem hz_ln_t)))
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + (n' + 1)))).mp hz_ln_t)
            fun idx hi ↦ by
              obtain ⟨j, rfl⟩ := index_cases hi
              by_cases hj : j.val < l
              · rw [apply_concatTuple_lt' hj]; exact tuple_apply _ ⟨j.val, hj⟩
              · have hja : j.val - l < n' + 1 := by omega
                have h' := apply_concatTuple_add' (l := l) (n := n' + 1)
                  (z_l := takeFirst l (n' + 1) (val G_ln (iterZName S (l + (n' + 1)))))
                  (v := dropFirst l (n' + 1) (val G_ln (iterZName S (l + (n' + 1))))) hja
                rw [show l + (j.val - l) = j.val by omega] at h'
                rw [h', apply_dropFirst (i := ⟨j.val - l, hja⟩)]
                exact congrArg (apply (val G_ln (iterZName S (l + (n' + 1)))))
                  (congrArg zfNat (Nat.add_sub_of_le (Nat.le_of_not_lt hj)))
        rw [hct]; exact hbad_ln
      exact ⟨C_fib, A_fib, hCfb_m, hAf_m, hAf_ev, hfib_iff Wₙ (fun _ h ↦ h), hhit⟩
  -- Intersect `A_fib` with `val (normFilter G_n) (apply (T n) (apply u_r δ))`.
  have he_r : apply u_r δ ∈ entries M.carrier true :=
    valid_entry_mem (ZFSet.pair_mem_prod.mp hr₀).2 hδr
  obtain ⟨_, A_r, _, hAr_ev, hAr_eq⟩ := hCn_sp (apply u_r δ) he_r G_n hGn
  have hCr_m : val G_n (apply C_map_n (apply u_r δ)) ∈ Wₙ := by
    have hsub := ((mem_powersetIn (prod_mem (dom_mem (check_mem Rₙ.one_mem
      (codeBase_mem (TransitiveModel.trans hωm (zfNat_mem_omega l))))) Rₙ.P_mem)).mp
      (apply_mem_codomain hCn_f he_r)).2
    have hsn : IsName Rₙ.P (apply C_map_n (apply u_r δ)) := isName_iff.mpr fun z hz ↦ by
      obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      obtain ⟨_, hx⟩ := mem_dom.mp hc'; obtain ⟨y, _, hy⟩ := mem_check.mp hx
      exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp hy).1 ▸ isName_check Rₙ.one_mem_P y⟩
    exact (Name.mk (apply_mem hCn_m (TransitiveModel.trans hEm he_r)) hsn).value hGn
  have hAr_ev_ln : evalCodeOn W_ln l (val G_n (apply C_map_n (apply u_r δ)))
      (takeFirst l n (val G_ln (iterZName S (l + n)))) := by
    have hz_tk_X : takeFirst l n (val G_ln (iterZName S (l + n))) ∈ tuples Wₙ c.X (zfNat l) := by
      have htm_eq : (M.extend (normPoset (S.iters n).poset)
          (normFilter_generic hGn_p)).carrier = Wₙ := hEqW_n
      exact (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {t},
          t ∈ tuples V₁ c.X (zfNat l) → t ∈ tuples V₂ c.X (zfNat l)) htm_eq
        (borel_sub (V := (M.extend (normPoset (S.iters n).poset)
            (normFilter_generic hGn_p)).carrier)
          (subset_genericExtension _ (normFilter_generic hGn_p).one_mem hXm)
          (subset_genericExtension _ (normFilter_generic hGn_p).one_mem
            (TransitiveModel.trans hωm (zfNat_mem_omega l)))
          (mem_positives.mp (mem_restrictBelow.mp
            ((tbl n).cond _ (normFilter_generic hGn_p) he_r)).1).1 hzl_in_r)
    have htf_cr_n : takeFirst l n (val G_ln (iterZName S (l + n))) ∈
        tuples Wₙ (cantorRealsIn Wₙ) (zfNat l) :=
      tuples_sub_cantor (hW₀_n hx₀) (hXsub₀.trans (cantorRealsIn_sub_of_subset hW₀_n))
        _ (zfNat_mem_omega l) hz_tk_X
    have h1 : takeFirst l n (val G_ln (iterZName S (l + n))) ∈ A_r :=
      (ZFSet.mem_inter.mp (hAr_eq.symm ▸ hzl_in_r)).1
    have h2 : evalCodeOn Wₙ l (val G_n (apply C_map_n (apply u_r δ)))
        (takeFirst l n (val G_ln (iterZName S (l + n)))) :=
      (evalCodeOn_iff_of_hasEval hAr_ev).mpr h1
    have hAr_m : A_r ∈ Wₙ := (HasEval.unique hAr_ev
      (hCn_sp (apply u_r δ) he_r G_n hGn).2.choose_spec.2.1).symm ▸
      (hCn_sp (apply u_r δ) he_r G_n hGn).2.choose_spec.1
    obtain ⟨A_r_ln, hAr_ln_m, hAr_ev_ln'⟩ := hasEval_cantor_lift hWn_ln hCr_m hAr_ev
    exact (evalCodeOn_abs hWn_ln htf_cr_n ⟨A_r, hAr_m, hAr_ev⟩ ⟨A_r_ln, hAr_ln_m, hAr_ev_ln'⟩).mp h2
  have hpos_int := hpos_inter C_fib A_fib0 (val G_n (apply C_map_n (apply u_r δ))) A_r
    hCfib_m hCr_m hAfib0_ev hAr_ev hhit_fib hAr_ev_ln
  let A_int := (A_fib0 ∩ tuples Wₙ c.X (zfNat l)) ∩ (A_r ∩ tuples Wₙ c.X (zfNat l))
  have hAint_P : A_int ∈ ((tbl n).cone.poset (normFilter_generic hGn_p)).P := by
    have h1b : A_fib0 ∩ tuples Wₙ c.X (zfNat l) ∈ borel Wₙ c.X (zfNat l) :=
      HasEval.borel (hW₀_n hx₀) (TransitiveModel.trans (hW₀_n (hMW₀ hωm)) (zfNat_mem_omega l))
        (hasEval_trace (hW₀_n hx₀) (hXsub₀.trans (cantorRealsIn_sub_of_subset hW₀_n)) hAfib0_ev)
    have h2b : A_r ∩ tuples Wₙ c.X (zfNat l) ∈ borel Wₙ c.X (zfNat l) :=
      HasEval.borel (hW₀_n hx₀) (TransitiveModel.trans (hW₀_n (hMW₀ hωm)) (zfNat_mem_omega l))
        (hasEval_trace (hW₀_n hx₀) (hXsub₀.trans (cantorRealsIn_sub_of_subset hW₀_n)) hAr_ev)
    have hsub_B : A_int ⊆ val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset G_n))
        (B n) := fun _ hz ↦
      (mem_restrictBelow.mp ((tbl n).cond _ (normFilter_generic hGn_p) he_r)).2
        (hAr_eq ▸ (ZFSet.mem_inter.mp hz).2)
    exact mem_restrictBelow.mpr ⟨mem_positives.mpr
      ⟨(by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            A_int ∈ borel V₁ c.X (zfNat l) → A_int ∈ borel V₂ c.X (zfNat l)) hEqW_n.symm
          (CaptureStart.borel_inter (hW₀_n hx₀)
            (TransitiveModel.trans (hW₀_n (hMW₀ hωm)) (zfNat_mem_omega l)) h1b h2b),
       (by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            Positive V₁ c.X (zfNat l) A_int → Positive V₂ c.X (zfNat l) A_int) hEqW_n.symm
          hpos_int⟩, hsub_B⟩
  obtain ⟨e_t, he_t, he_t_eq⟩ := (tbl n).entry _ (normFilter_generic hGn_p) A_int hAint_P
  -- Force `τ_{e_t} ⊆ τ_r` and `∀ u ∈ τ_{e_t}, evalCodeOn (val G₀' σ_bad) (concat u z_n)`.
  let ψ_ev := uniform_isPointwiseEvalRel.{u}.choose
  have hψ_ev := uniform_isPointwiseEvalRel.{u}.choose_spec
  let hp_mem : ∀ a b f : ℕ, Forcing.PureDelta0.{u} fun ρ ↦ ZFSet.pair (ρ a) (ρ b) ∈ ρ f :=
    fun a b f ↦ (Forcing.PureDelta0.bex f (Forcing.PureDelta0.isPair (a + 1) (b + 1) 0)).of_iff
      fun ρ ↦ ⟨fun ⟨_, hp, he⟩ ↦ (he : _ = ZFSet.pair (ρ a) (ρ b)) ▸ hp,
        fun hp ↦ ⟨_, hp, rfl⟩⟩
  let hci_d0 : Forcing.PureDelta0.{u} fun ρ ↦
      IsConcatIn (ρ 1) (ρ 4) (ρ 3) (ρ 0) ∧
      (∀ p ∈ ρ 0, p ∈ ρ 1 ∨ ∃ q ∈ ρ 3, ∃ r ∈ ρ 4, ∃ i j y,
        q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y) :=
    (((Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.mem 0 1)).and
      (Forcing.PureDelta0.ball 3 (Forcing.PureDelta0.ball 5 (Forcing.PureDelta0.ball 1
        (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.ball 3 (Forcing.PureDelta0.ball 0
          (Forcing.PureDelta0.ball 4 (Forcing.PureDelta0.ball 0
            (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 4 2 7)
              (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 4 0 6)
                (hp_mem 2 0 8)))))))))))).and
      (Forcing.PureDelta0.ball 0 ((Forcing.PureDelta0.mem 0 2).or
        (Forcing.PureDelta0.bex 4 (Forcing.PureDelta0.bex 6 (Forcing.PureDelta0.bex 1
          (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 3 (Forcing.PureDelta0.bex 0
            (Forcing.PureDelta0.bex 4 (Forcing.PureDelta0.bex 0
              ((Forcing.PureDelta0.isPair 4 2 7).and
                ((Forcing.PureDelta0.isPair 4 0 6).and
                  (Forcing.PureDelta0.isPair 2 0 8)))))))))))))).of_iff fun ρ ↦ by
      simp only [envCons]
      have hpm : ∀ a b : ZFSet.{u}, ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := fun a b ↦ by
        unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
      have hlm : ∀ a b : ZFSet.{u}, a ∈ ({a, b} : ZFSet.{u}) := fun a b ↦ ZFSet.mem_insert _ _
      have hrm : ∀ a b : ZFSet.{u}, b ∈ ({a, b} : ZFSet.{u}) := fun a b ↦
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
      refine and_congr (and_congr_right fun _ ↦ ⟨fun h q hq r hr i j y hq' hr' ↦ ?_,
        fun h q hq r hr _ _ i _ _ _ j _ _ _ y _ hq' hr' ↦ h q hq r hr i j y hq' hr'⟩)
        ⟨fun h p hp ↦ ?_, fun h p hp ↦ ?_⟩
      · exact h q hq r hr {i, j} (hq' ▸ hpm i j) i (hlm i j) {i, j} (hq' ▸ hpm i j) j (hrm i j)
          {i, y} (hr' ▸ hpm i y) y (hrm i y) hq' hr'
      · rcases h p hp with hpu | ⟨q, hq, r, hr, _, _, i, _, _, _, j, _, _, _, y, _, hq', hr', hp'⟩
        · exact .inl hpu
        · exact .inr ⟨q, hq, r, hr, i, j, y, hq', hr', hp'⟩
      · rcases h p hp with hpu | ⟨q, hq, r, hr, i, j, y, hq', hr', hp'⟩
        · exact .inl hpu
        · exact .inr ⟨q, hq, r, hr, {i, j}, hq' ▸ hpm i j, i, hlm i j,
            {i, j}, hq' ▸ hpm i j, j, hrm i j,
            {i, y}, hr' ▸ hpm i y, y, hrm i y, hq', hr', hp'⟩
  let ψ_ci := hci_d0.exists_formula.choose
  have hψ_ci := hci_d0.exists_formula.choose_spec
  let φ_sub : ZFFormula :=
    .and (.all (.imp (.mem 0 7) (.mem 0 8)))
      (.all (.imp (.mem 0 1) (.ex (.and ψ_ci
        (ψ_ev.reindex fun | 0 => 5 | 1 => 6 | 2 => 0 | _ => 7)))))
  let σ_bad_n := (roCompleteEmbed (S.emb 0 n)).mapName σ_bad
  have hσbn_m : σ_bad_n ∈ M.carrier := (roCompleteEmbed (S.emb 0 n)).mapName_mem hσb_m
  have hσbn_n : IsName Rₙ.P σ_bad_n := by
    simpa [Nat.zero_add] using (roCompleteEmbed (S.emb 0 n)).isName_mapName hσb_n
  let subL := [apply τ_map_n e_t, check Rₙ.one (shiftIdxMap.{u} l n), iterZName S n, σ_bad_n,
    check Rₙ.one (zfNat (l + n)), check Rₙ.one (zfNat 1),
    apply τ_map_n e_t, apply τ_map_n (apply u_r δ)]
  have hsubL_m : ∀ i, envOfList subL i ∈ M.carrier :=
    envOfList_forall (empty_mem M.carrier) fun w hw ↦ by
      simp only [subL, List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact apply_mem hτn_m (TransitiveModel.trans hEm he_t)
      · exact check_mem Rₙ.one_mem (shiftIdxMap_mem l n)
      · exact (iterZName_isName S n).mem
      · exact hσbn_m
      · exact check_mem Rₙ.one_mem (TransitiveModel.trans hωm (zfNat_mem_omega (l + n)))
      · exact check_mem Rₙ.one_mem h1m
      · exact apply_mem hτn_m (TransitiveModel.trans hEm he_t)
      · exact apply_mem hτn_m (TransitiveModel.trans hEm he_r)
  have hsubL_n : ∀ i, IsName Rₙ.P (envOfList subL i) :=
    envOfList_forall (isName_empty _) fun w hw ↦ by
      simp only [subL, List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact (hτn_sp e_t he_t).1
      · exact isName_check Rₙ.one_mem_P _
      · exact (iterZName_isName S n).isName
      · exact hσbn_n
      · exact isName_check Rₙ.one_mem_P _
      · exact isName_check Rₙ.one_mem_P _
      · exact (hτn_sp e_t he_t).1
      · exact (hτn_sp (apply u_r δ) he_r).1
  -- Semantic realization of `φ_sub` in any `Rₙ`-generic extension containing `roElem emb(p₀)`.
  have hconcat_eq_bd : ∀ {W : Set ZFSet.{u}} [TransitiveModel W] {u z t : ZFSet.{u}},
      u ∈ tuples W (cantorRealsIn W) (zfNat l) →
      z ∈ tuples W (cantorRealsIn W) (zfNat n) →
      (IsConcatIn u z (shiftIdxMap.{u} l n) t ∧
        (∀ p ∈ t, p ∈ u ∨ ∃ q ∈ shiftIdxMap.{u} l n, ∃ r ∈ z, ∃ i j y,
          q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y)) →
      t = concatTuple l n u z := fun {W} _ {u z t} hu hz ⟨⟨h1, h2⟩, h3⟩ ↦ by
    have huf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hu
    have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz
    have hcf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
      (concatTuple_mem_tuples cantorRealsIn_mem hu hz)
    ext p; constructor
    · intro hp
      rcases h3 p hp with hpu | ⟨q, hq, r, hr, i, j, y, hq', hr', hp'⟩
      · obtain ⟨k, _, y, -, rfl⟩ := ZFSet.mem_prod.mp (huf.1 hpu)
        obtain ⟨i, rfl⟩ := index_cases ((dom_eq_of_isFunc huf) ▸ (mem_dom.mpr ⟨y, hpu⟩))
        have hy_eq := apply_eq_of_mem (isFunction_of_isFunc huf) hpu
        have hce : apply (concatTuple l n u z) (zfNat i.val) = y := by
          rw [apply_concatTuple_lt' i.isLt, ← hy_eq]
        exact hce ▸ pair_apply_mem (isFunction_of_isFunc hcf)
          ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_iff.mpr (by omega))
      · subst hq' hr' hp'
        obtain ⟨a, rfl, rfl⟩ := mem_shiftIdxMap.mp hq
        have hy_eq := apply_eq_of_mem (isFunction_of_isFunc hzf) hr
        have hce : apply (concatTuple l n u z) (zfNat (l + a.val)) = y := by
          rw [apply_concatTuple_add' a.isLt, ← hy_eq]
        exact hce ▸ pair_apply_mem (isFunction_of_isFunc hcf)
          ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_iff.mpr (by omega))
    · intro hp
      obtain ⟨k, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hp)
      have hk_dom := mem_dom.mpr ⟨y, hp⟩
      rw [dom_eq_of_isFunc hcf] at hk_dom
      obtain ⟨i, rfl⟩ := index_cases hk_dom
      have hy_eq := apply_eq_of_mem (isFunction_of_isFunc hcf) hp
      by_cases hlt : i.val < l
      · rw [apply_concatTuple_lt' hlt] at hy_eq
        exact h1 _ (hy_eq ▸ pair_apply_mem (isFunction_of_isFunc huf)
          ((dom_eq_of_isFunc huf).symm ▸ zfNat_mem_iff.mpr hlt))
      · have hj : i.val - l < n := by omega
        have hce := apply_concatTuple_add' (l := l) (n := n) (z_l := u) (v := z) hj
        rw [show l + (i.val - l) = i.val by omega] at hce
        rw [hce] at hy_eq
        exact h2 _ (mem_shiftIdxMap.mpr ⟨⟨i.val - l, hj⟩, rfl,
          congrArg zfNat (by change i.val = l + (i.val - l); omega)⟩)
          _ (hy_eq ▸ pair_apply_mem (isFunction_of_isFunc hzf)
            ((dom_eq_of_isFunc hzf).symm ▸ zfNat_mem_iff.mpr hj))
          _ _ _ rfl rfl
  have hsub_real : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Rₙ G),
      let G0 := projImage R₀ (roProjGraph (S.emb 0 n)) G
      Realize (M.extend Rₙ hG).carrier φ_sub (val G ∘ envOfList subL) ↔
      (val G (apply τ_map_n e_t) ⊆ val G (apply τ_map_n (apply u_r δ))) ∧
      ∀ u ∈ val G (apply τ_map_n e_t), ∃ t ∈ (M.extend Rₙ hG).carrier,
        (IsConcatIn u (val G (iterZName S n)) (shiftIdxMap.{u} l n) t ∧
          (∀ p ∈ t, p ∈ u ∨ ∃ q ∈ shiftIdxMap.{u} l n, ∃ r ∈ val G (iterZName S n),
            ∃ i j y, q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y)) ∧
        IsPointwiseEvalRel (M.extend Rₙ hG).carrier (val G0 σ_bad)
          (zfNat (l + n)) t (zfNat 1) := fun {G} hG ↦ by
    let G0 := projImage R₀ (roProjGraph (S.emb 0 n)) G
    have hv_b : val G σ_bad_n = val G0 σ_bad := by
      have h1 := (roCompleteEmbed (S.emb 0 n)).val_mapName hσb_n (G := G)
      have hG_0n : IsGeneric (roPoset (S.iters (0 + n)).poset) G :=
        (by rintro _ _ rfl; exact id :
          ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G →
            IsGeneric (roPoset (S.iters b).poset) G) (Nat.zero_add n).symm hG
      have hpre := roCompleteEmbed_preimage_eq (S.emb 0 n) hG_0n
      rw [h1, hpre]
    have htrG : IsTransitiveClass (M.extend Rₙ hG).carrier :=
      fun _ _ hx hy ↦ TransitiveModel.trans hx hy
    have hρ_mem : ∀ {u t : ZFSet.{u}}, u ∈ (M.extend Rₙ hG).carrier →
        t ∈ (M.extend Rₙ hG).carrier → ∀ i,
        envCons t (envCons u (val G ∘ envOfList subL)) i ∈ (M.extend Rₙ hG).carrier :=
      fun {u t} hu ht i ↦ match i with
        | 0 => ht | 1 => hu | k + 2 => (Name.mk (hsubL_m k) (hsubL_n k)).value hG
    have hρ_ev_eq : ∀ {u t : ZFSet.{u}},
        (envCons t (envCons u (val G ∘ envOfList subL)) ∘
          fun x ↦ match x with | 0 => 5 | 1 => 6 | 2 => 0 | _ => 7) =
        (fun | 0 => val G0 σ_bad | 1 => zfNat (l + n) | 2 => t | _ => zfNat 1) :=
      fun {_ _} ↦ funext fun i ↦ match i with
        | 0 => hv_b
        | 1 => val_check hG.one_mem (zfNat (l + n))
        | 2 => rfl
        | _ + 3 => val_check hG.one_mem (zfNat 1)
    have hρ_ev_mem : ∀ {u t : ZFSet.{u}}, t ∈ (M.extend Rₙ hG).carrier → ∀ i,
        (fun | 0 => val G0 σ_bad | 1 => zfNat (l + n) | 2 => t | _ => zfNat 1) i ∈
          (M.extend Rₙ hG).carrier :=
      fun {u t} ht i ↦ match i with
        | 0 => by rw [← hv_b]; exact (Name.mk hσbn_m hσbn_n).value hG
        | 1 => TransitiveModel.trans omega_mem (zfNat_mem_omega (l + n))
        | 2 => ht
        | _ + 3 => TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
    simp only [φ_sub, realize_and, realize_all]
    refine and_congr ?_ ⟨fun h u hu ↦ ?_, fun h u _ hu ↦ ?_⟩
    · constructor
      · intro h u hu
        have hum := TransitiveModel.trans ((Name.mk (apply_mem hτn_m
          (TransitiveModel.trans hEm he_t)) (hτn_sp e_t he_t).1).value hG) hu
        exact (realize_mem _ _ _ _).mp
          ((realize_imp _ _ _ _).mp (h u hum) ((realize_mem _ _ _ _).mpr hu))
      · intro h u hum
        exact (realize_imp _ _ _ _).mpr fun hm ↦
          (realize_mem _ _ _ _).mpr (h ((realize_mem _ _ _ _).mp hm))
    · have hum := TransitiveModel.trans ((Name.mk (apply_mem hτn_m
        (TransitiveModel.trans hEm he_t)) (hτn_sp e_t he_t).1).value hG) hu
      obtain ⟨t, ht, hconj⟩ := (realize_ex _ _ _).mp
        ((realize_imp _ _ _ _).mp (h u hum) ((realize_mem _ _ _ _).mpr hu))
      obtain ⟨hci, hev⟩ := (realize_and _ _ _ _).mp hconj
      refine ⟨t, ht, by
        have h' := (hψ_ci.2 _ htrG _ (hρ_mem hum ht)).mp hci
        change IsConcatIn u (val G (iterZName S n))
            (val G (check Rₙ.one (shiftIdxMap.{u} l n))) t ∧
          (∀ p ∈ t, p ∈ u ∨ ∃ q ∈ val G (check Rₙ.one (shiftIdxMap.{u} l n)),
            ∃ r ∈ val G (iterZName S n), ∃ i j y,
              q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y) at h'
        rwa [val_check hG.one_mem (shiftIdxMap.{u} l n)] at h', ?_⟩
      rw [Forcing.realize_reindex] at hev
      exact (hψ_ev _ _ (hρ_ev_mem (u := u) ht)).mp ((hρ_ev_eq (u := u) (t := t)) ▸ hev)
    · obtain ⟨hmem, hnot⟩ := (realize_and _ _ _ _).mp hu
      have hu' : u ∈ val G (apply τ_map_n e_t) := (realize_mem _ _ _ _).mp hmem
      have hum := TransitiveModel.trans ((Name.mk (apply_mem hτn_m
        (TransitiveModel.trans hEm he_t)) (hτn_sp e_t he_t).1).value hG) hu'
      obtain ⟨t, ht, hci, hev⟩ := h u hu'
      refine (realize_not _ _ _).mp hnot ((realize_ex _ _ _).mpr ⟨t, ht,
        (realize_and _ _ _ _).mpr ⟨(hψ_ci.2 _ htrG _ (hρ_mem hum ht)).mpr (by
          change IsConcatIn u (val G (iterZName S n))
              (val G (check Rₙ.one (shiftIdxMap.{u} l n))) t ∧
            (∀ p ∈ t, p ∈ u ∨ ∃ q ∈ val G (check Rₙ.one (shiftIdxMap.{u} l n)),
              ∃ r ∈ val G (iterZName S n), ∃ i j y,
                q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y)
          rwa [val_check hG.one_mem (shiftIdxMap.{u} l n)]), ?_⟩⟩)
      rw [Forcing.realize_reindex]
      exact (hρ_ev_eq (u := u) (t := t)).symm ▸ (hψ_ev _ _ (hρ_ev_mem (u := u) ht)).mpr hev
  have hsub_holds : Realize Wₙ φ_sub (val G_n ∘ envOfList subL) := by
    refine (hsub_real hGn).mpr ⟨?_, fun u hu ↦ ?_⟩
    · have h1 := (hτn_sp e_t he_t).2 _ hGn_p
      have h2 := (hτn_sp (apply u_r δ) he_r).2 _ hGn_p
      rw [hWn_p.1] at h1 h2
      rw [h1, h2, he_t_eq, ← hAr_eq]
      exact fun _ hz ↦ (ZFSet.mem_inter.mp hz).2
    · have hu_int : u ∈ A_int := by
        have h1 := (hτn_sp e_t he_t).2 _ hGn_p
        rw [hWn_p.1] at h1
        rw [← he_t_eq, ← h1]; exact hu
      have hu_X : u ∈ tuples Wₙ c.X (zfNat l) :=
        (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu_int).1).2
      have hut : u ∈ tuples Wₙ (cantorRealsIn Wₙ) (zfNat l) :=
        tuples_sub_cantor (hW₀_n hx₀) (hXsub₀.trans (cantorRealsIn_sub_of_subset hW₀_n))
          _ (zfNat_mem_omega l) hu_X
      have hz_t := iterZName_mem_tuples S n hGn
      let t_ct := concatTuple l n u (val G_n (iterZName S n))
      have hct_t : t_ct ∈ tuples Wₙ (cantorRealsIn Wₙ) (zfNat (l + n)) :=
        concatTuple_mem_tuples cantorRealsIn_mem hut hz_t
      have htm : t_ct ∈ Wₙ :=
        TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
          (TransitiveModel.trans (hW₀_n (hMW₀ hωm)) (zfNat_mem_omega (l + n)))) hct_t
      have hci_ct : IsConcatIn u (val G_n (iterZName S n)) (shiftIdxMap.{u} l n) t_ct ∧
          (∀ p ∈ t_ct, p ∈ u ∨ ∃ q ∈ shiftIdxMap.{u} l n, ∃ r ∈ val G_n (iterZName S n),
            ∃ i j y, q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y) := by
        refine ⟨(isConcatIn_iff cantorRealsIn_mem hut hz_t hct_t (fun _ h ↦ h)).mpr rfl, ?_⟩
        intro p hp
        have hctf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hct_t
        obtain ⟨k', _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hctf.1 hp)
        have hk_dom := mem_dom.mpr ⟨y, hp⟩
        rw [dom_eq_of_isFunc hctf] at hk_dom
        obtain ⟨i, rfl⟩ := index_cases hk_dom
        have hy_eq := apply_eq_of_mem (isFunction_of_isFunc hctf) hp
        by_cases hlt : i.val < l
        · rw [apply_concatTuple_lt' hlt] at hy_eq
          have huf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hut
          exact .inl (hy_eq ▸ pair_apply_mem (isFunction_of_isFunc huf)
            ((dom_eq_of_isFunc huf).symm ▸ zfNat_mem_iff.mpr hlt))
        · have hj : i.val - l < n := by omega
          have hce := apply_concatTuple_add' (l := l) (n := n) (z_l := u)
            (v := val G_n (iterZName S n)) hj
          rw [show l + (i.val - l) = i.val by omega] at hce
          rw [hce] at hy_eq
          have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz_t
          exact .inr ⟨ZFSet.pair (zfNat (i.val - l)) (zfNat i.val),
            mem_shiftIdxMap.mpr ⟨⟨i.val - l, hj⟩, rfl,
              congrArg zfNat (by change i.val = l + (i.val - l); omega)⟩,
            ZFSet.pair (zfNat (i.val - l)) y,
            hy_eq ▸ pair_apply_mem (isFunction_of_isFunc hzf)
              ((dom_eq_of_isFunc hzf).symm ▸ zfNat_mem_iff.mpr hj),
            zfNat (i.val - l), zfNat i.val, y, rfl, rfl, rfl⟩
      have hct_ev := (hfib_iff u hut).mp
        ((evalCodeOn_iff_of_hasEval hAfib0_ev).mpr
          (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu_int).1).1)
      obtain ⟨_, -, hAb_evn⟩ := hasEval_cantor_lift hW₀_n hCb_m hAb_ev
      exact ⟨t_ct, htm, hci_ct, by
        rw [hpr_n]
        exact (isPointwiseEvalRel_iff hct_t).mpr
          ((evalCodeOn_iff_pointwiseEvalRk hAb_evn hct_t).mp hct_ev)⟩
  obtain ⟨r_p, hr_pG, hr_pf⟩ := (truth_lemma hGn φ_sub hsubL_m hsubL_n).mp hsub_holds
  have hpr_ro : roElem (S.iters n).poset (ZFSet.pair a_r (restrict u_r δ)) ∈ G_n := hr_in_Gn
  have hemb_p0_G : apply (roCompleteEmbed (S.emb 0 n)).fn (roElem (S.iters 0).poset p₀) ∈ G_n := by
    have h1 : roElem (S.iters 0).poset p₀ ∈ (roCompleteEmbed (S.emb 0 n)).preimage G_n := by
      have hGn_0n : IsGeneric (roPoset (S.iters (0 + n)).poset) G_n :=
        (by rintro _ _ rfl; exact id :
          ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_n →
            IsGeneric (roPoset (S.iters b).poset) G_n) (Nat.zero_add n).symm hGn
      rw [roCompleteEmbed_preimage_eq (S.emb 0 n) hGn_0n, hpr_n]; exact hp₀G₀
    exact h1.2
  have hprP : ZFSet.pair a_r (restrict u_r δ) ∈ (S.iters n).poset.P := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp hr₀
    exact ZFSet.pair_mem_prod.mpr ⟨h1, mem_pool.mpr ((mem_pool.mp h2).cut (S.iters n).mem)⟩
  have hpr_in_pf : ZFSet.pair a_r (restrict u_r δ) ∈ roPreFilter (S.iters n).poset G_n :=
    (roElem_mem_roFilter_iff _ hGn_p hprP).mp (by rwa [hWn_p.1])
  obtain ⟨r1, hr1G, hr1_p, hr1_0⟩ := hGn.directed hr_pG hemb_p0_G
  obtain ⟨_, p0', hp0'G, hp0'_in⟩ := hWn_p.1.symm ▸ hr1G
  obtain ⟨p', hp'G, hp'_le_p0', hp'_le_r⟩ := hGn_p.directed hp0'G hpr_in_pf
  have hp'P := hGn_p.subset hp'G
  obtain ⟨a', ha', u', hu', hp'_eq⟩ := ZFSet.mem_prod.mp hp'P
  subst hp'_eq
  have hp'_ro_le_r1 : Rₙ.Le (roElem (S.iters n).poset (ZFSet.pair a' u')) r1 :=
    (roElem_mono hp'P (hGn_p.subset hp0'G) hp'_le_p0').trans
      (roCone_of_mem_ro (hGn.subset hr1G) hp0'_in)
  -- Verify `PairTest` for `(e_t, apply u_r δ)` at `(a', u')` and construct `r' ≤ r₀`.
  have hpt_tr : PairTest (S'.books n) δ a' u' e_t (apply u_r δ) := by
    have hp_norm : normElem (S.iters n).poset.one (ZFSet.pair a' u') ∈
        (normPoset (S.iters n).poset).P :=
      mem_normDom.mpr ⟨ZFSet.pair a' u', hp'P, rfl⟩
    refine (htest_iff n a' ha' u' hu' e_t he_t (apply u_r δ) he_r).mpr
      (((tbl n).row_iff hp_norm he_t he_r).mpr fun Gnf hGnf hpn ↦ ?_)
    have hG1 := unnormFilter_generic hGnf
    have hnf_eq : normFilter (S.iters n).poset (unnormFilter (S.iters n).poset Gnf) = Gnf :=
      normFilter_unnormFilter hGnf
    have hp'G1 : ZFSet.pair a' u' ∈ unnormFilter (S.iters n).poset Gnf := ⟨hp'P, hpn⟩
    have hG1r := (roElem_mem_roFilter_iff _ hG1 hp'P).mpr hp'G1
    have hpf1 := (truth_lemma (ro_generic_of hG1).1 φ_sub hsubL_m hsubL_n).mpr
      ⟨roElem (S.iters n).poset (ZFSet.pair a' u'), hG1r,
        Forces.mono hr_pf (hp'_ro_le_r1.trans hr1_p)⟩
    have hsub1 := ((hsub_real (ro_generic_of hG1).1).mp hpf1).1
    have h1 := (hτn_sp e_t he_t).2 _ hG1
    have h2 := (hτn_sp (apply u_r δ) he_r).2 _ hG1
    rw [← hnf_eq, ← h1, ← h2]
    exact hsub1
  obtain ⟨hr'P, hr'_le_pr⟩ := le_insert_entry_iet (S'.iters n) hδ ha' hu' he_t
  let r' := ZFSet.pair a' (insert (ZFSet.pair δ e_t) u')
  have hδ_not_u' : δ ∉ dom u' := fun hd ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hu').bound hd)
  have hres_u' : restrict (insert (ZFSet.pair δ e_t) u') δ = u' := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hz, hzd⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | h
      · obtain ⟨x, hx, _, he⟩ := hzd
        exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp he).1 ▸ hx)).elim
      · exact h
    · intro hz; obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hu').sub hz)
      exact ⟨ZFSet.mem_insert_of_mem _ hz, x, (mem_pool.mp hu').bound (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩
  have hr'_le_r0 : (S'.iters n).poset.Le r' (ZFSet.pair a_r u_r) := by
    obtain ⟨_, _, ha_r, hu_r, ha_le, hrext⟩ := (S.iters n).le_iff.mp hp'_le_r
    refine (S'.iters n).le_iff.mpr ⟨ha', (ZFSet.pair_mem_prod.mp hr'P).2,
      (ZFSet.pair_mem_prod.mp hr₀).1, (ZFSet.pair_mem_prod.mp hr₀).2, ha_le, ?_, ?_⟩
    · intro r hr
      by_cases hrd : r = δ
      · exact hrd ▸ mem_dom.mpr ⟨e_t, ZFSet.mem_insert _ _⟩
      · have hrr : r ∈ dom (restrict u_r δ) := by
          obtain ⟨w, hw⟩ := mem_dom.mp hr
          exact mem_dom.mpr ⟨w, pair_mem_restrict.mpr
            ⟨hw, (ZFSet.mem_insert_iff.mp
              ((mem_pool.mp (ZFSet.pair_mem_prod.mp hr₀).2).bound hr)).resolve_left hrd⟩⟩
        obtain ⟨w, hw⟩ := mem_dom.mp (hrext.1 hrr)
        exact mem_dom.mpr ⟨w, ZFSet.mem_insert_of_mem _ hw⟩
    · intro r hr
      by_cases hrd : r = δ
      · subst hrd
        have happ : apply (insert (ZFSet.pair r e_t) u') r = e_t :=
          apply_eq_of_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hr'P).2).fn (ZFSet.mem_insert _ _)
        rw [hres_u', happ]; exact hpt_tr
      · have hrr : r ∈ dom (restrict u_r δ) := by
          obtain ⟨w, hw⟩ := mem_dom.mp hr
          exact mem_dom.mpr ⟨w, pair_mem_restrict.mpr
            ⟨hw, (ZFSet.mem_insert_iff.mp
              ((mem_pool.mp (ZFSet.pair_mem_prod.mp hr₀).2).bound hr)).resolve_left hrd⟩⟩
        have hrδ : r ∈ δ := (mem_pool.mp (mem_pool.mpr
          ((mem_pool.mp (ZFSet.pair_mem_prod.mp hr₀).2).cut (S.iters n).mem))).bound hrr
        have h1 : restrict (insert (ZFSet.pair δ e_t) u') r = restrict u' r := by
          ext z; rw [mem_restrict, mem_restrict]; constructor
          · rintro ⟨hz, x, hxr, y, rfl⟩
            rcases ZFSet.mem_insert_iff.mp hz with he | h
            · exact (ZFSet.mem_irrefl δ ((s.base.ord.mem hδ).isTransitive.mem_trans
                ((ZFSet.pair_inj.mp he).1 ▸ hxr) hrδ)).elim
            · exact ⟨h, x, hxr, y, rfl⟩
          · rintro ⟨hz, hzd⟩; exact ⟨ZFSet.mem_insert_of_mem _ hz, hzd⟩
        have h2 : apply (insert (ZFSet.pair δ e_t) u') r = apply u' r :=
          apply_eq_of_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hr'P).2).fn
            (ZFSet.mem_insert_of_mem _ (pair_apply_mem (mem_pool.mp hu').fn (hrext.1 hrr)))
        have h3 : apply (restrict u_r δ) r = apply u_r r := by
          have hm := pair_apply_mem (mem_pool.mp (mem_pool.mpr
            ((mem_pool.mp (ZFSet.pair_mem_prod.mp hr₀).2).cut (S.iters n).mem))).fn hrr
          exact (apply_eq_of_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hr₀).2).fn
            (mem_restrict.mp hm).1).symm
        have h4 : restrict (restrict u_r δ) r = restrict u_r r := ZFSet.ext fun z ↦ by
          rw [mem_restrict, mem_restrict, mem_restrict]; constructor
          · rintro ⟨⟨hz, _⟩, hzd⟩; exact ⟨hz, hzd⟩
          · rintro ⟨hz, x, hxr, y, rfl⟩
            exact ⟨⟨hz, x, (s.base.ord.mem hδ).isTransitive.mem_trans hxr hrδ, y, rfl⟩,
              x, hxr, y, rfl⟩
        rw [h1, h2, ← h3]
        have hb : apply (S'.books n) r = apply (S.books n) r := by
          have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hrδ)
          have h2' : ZFSet.pair r (apply (S.books n) r) ∈ restrict (S'.books n) δ := by
            rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hrδ⟩
          exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2').1
        change PairTest (S'.books n) r a' (restrict u' r) (apply u' r) (apply (restrict u_r δ) r)
        rw [show PairTest (S'.books n) r = PairTest (S.books n) r from by
          ext; simp [PairTest, hb]]
        exact hrext.2 r hrr
  -- Apply `hcompat_all r'` to get `w ≤ emb' r', q`, then hit `w`'s entry at `n + k`!
  obtain ⟨w, hwP, hwr', hwq⟩ := hcompat_all r' hr'P hr'_le_r0
  obtain ⟨a_w, ha_w, u_w, hu_w, rfl⟩ := ZFSet.mem_prod.mp hwP
  obtain ⟨a_e, u_e, hemb_eq, hres_emb, hdom_emb⟩ :=
    hemb_fst n k a' ha' _ (ZFSet.pair_mem_prod.mp hr'P).2 hr'P
  have hδ_e : δ ∈ dom u_e := hdom_emb.mpr (mem_dom.mpr ⟨e_t, ZFSet.mem_insert _ _⟩)
  have hδ_w : δ ∈ dom u_w := ((S'.iters (n + k)).le_iff.mp (hemb_eq ▸ hwr')).2.2.2.2.2.1 hδ_e
  have he_w : apply u_w δ ∈ entries M.carrier true := valid_entry_mem hu_w hδ_w
  let p_w := ZFSet.pair a_w (restrict u_w δ)
  have hpwP : p_w ∈ (S.iters (n + k)).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha_w, mem_pool.mpr ((mem_pool.mp hu_w).cut (S.iters (n + k)).mem)⟩
  have hpw_le_q : (S.iters (n + k)).poset.Le p_w (ZFSet.pair a_q (restrict u_q δ)) :=
    pair_le_res_borel hres hwq
  have hpw_le_ep' : (S.iters (n + k)).poset.Le p_w (apply (S.emb n k).fn (ZFSet.pair a' u')) := by
    have := pair_le_res_borel hres (hemb_eq ▸ hwr')
    rw [hres_u'] at hres_emb
    exact hres_emb ▸ this
  obtain ⟨G_nk, hG_nk, hpw_Gnk⟩ := exists_generic M R_nk (roElem_mem_ro _ hpwP)
  obtain ⟨G_lnk, hG_lnk, hpr_lnk, G_nk', hG_nk', hpr_nk', hz_nk', hWnk'_lnk, hpw_Gnk', hev_ew⟩ :=
    exists_ro_generic_hitting_entry R hl tbl hpe hCnk_m hCnk_f hCnk_sp hpwP he_w hG_nk hpw_Gnk
  let G₀' := projImage R₀ (roProjGraph (S.emb 0 (n + k))) G_nk
  have hG₀' : IsGeneric R₀ G₀' := by
    have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_nk →
        IsGeneric (RT.order b) G_nk := by rintro _ _ rfl; exact id
    exact projImage_generic (RT.proj 0 (n + k)) (aux (Nat.zero_add (n + k)).symm hG_nk)
  have hcomp_0nk : ∀ {A : ZFSet.{u}}, A ∈ R₀.P →
      apply (roCompleteEmbed (S.emb n k)).fn (apply (roCompleteEmbed (S.emb 0 n)).fn A) =
        apply (roCompleteEmbed (S.emb 0 (n + k))).fn A := fun {A} hA ↦ by
    have haux : ∀ {a b c : ℕ} (_ : a = b) (_ : b + k = c)
        (e₁ : CompleteEmbedding (S.iters 0).poset (S.iters a).poset)
        (e₁₂ : CompleteEmbedding (S.iters 0).poset (S.iters c).poset),
        (∀ p ∈ (S.iters 0).poset.P, apply e₁₂.fn p = apply (S.emb a k).fn (apply e₁.fn p)) →
        apply (roCompleteEmbed e₁₂).fn A =
          apply (roCompleteEmbed (S.emb b k)).fn (apply (roCompleteEmbed e₁).fn A) := by
      rintro _ _ _ rfl rfl e₁ e₁₂ hc
      exact roCompleteEmbed_comp e₁ (S.emb _ k) e₁₂ hc hA
    exact (haux (Nat.zero_add n) (Nat.zero_add (n + k)).symm (S.emb 0 n) (S.emb 0 (n + k))
      (fun p hp ↦ S.emb_comm 0 n k hp)).symm
  have hpw_le_ep0 : R_nk.Le (roElem (S.iters (n + k)).poset p_w)
      (apply (roCompleteEmbed (S.emb 0 (n + k))).fn (roElem (S.iters 0).poset p₀)) := by
    have h1 := roElem_mono hpwP ((S.emb n k).apply_mem_P hp'P) hpw_le_ep'
    have h2 : roElem (S.iters (n + k)).poset (apply (S.emb n k).fn (ZFSet.pair a' u')) =
        apply (roCompleteEmbed (S.emb n k)).fn (roElem (S.iters n).poset (ZFSet.pair a' u')) :=
      (apply_roCompleteEmbed_roElem (S.emb n k) hp'P).symm
    have h3 : Rₙ.Le (roElem (S.iters n).poset (ZFSet.pair a' u'))
        (apply (roCompleteEmbed (S.emb 0 n)).fn (roElem (S.iters 0).poset p₀)) :=
      hp'_ro_le_r1.trans hr1_0
    have hA_mem : apply (roCompleteEmbed (S.emb 0 n)).fn (roElem (S.iters 0).poset p₀) ∈ Rₙ.P := by
      have h' := (roCompleteEmbed (S.emb 0 n)).apply_mem_P (roElem_mem_ro _ hp₀P)
      simpa [Rₙ, Nat.zero_add] using h'
    have h4 := (roCompleteEmbed (S.emb n k)).mono _ (roElem_mem_ro _ hp'P) _ hA_mem h3
    rw [← h2] at h4
    exact h1.trans ((hcomp_0nk (roElem_mem_ro _ hp₀P)) ▸ h4)
  have hp₀_G₀' : roElem (S.iters 0).poset p₀ ∈ G₀' := by
    have hGnk'_0 : IsGeneric (roPoset (S.iters (0 + (n + k))).poset) G_nk' :=
      (by rintro _ _ rfl; exact id :
        ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_nk' →
          IsGeneric (roPoset (S.iters b).poset) G_nk') (Nat.zero_add (n + k)).symm hG_nk'
    have hpr_eq : projImage R₀ (roProjGraph (S.emb 0 (n + k))) G_nk' = G₀' := hpr_nk'
    rw [← hpr_eq, ← roCompleteEmbed_preimage_eq (S.emb 0 (n + k)) hGnk'_0]
    have hA_mem : apply (roCompleteEmbed (S.emb 0 (n + k))).fn (roElem (S.iters 0).poset p₀) ∈
        R_nk.P := by
      have h' := (roCompleteEmbed (S.emb 0 (n + k))).apply_mem_P (roElem_mem_ro _ hp₀P)
      simpa [R_nk, Nat.zero_add] using h'
    exact ⟨roElem_mem_ro _ hp₀P, hG_nk'.upward hpw_Gnk' hA_mem hpw_le_ep0⟩
  have hpq_Gnk' : roElem (S.iters (n + k)).poset (ZFSet.pair a_q (restrict u_q δ)) ∈ G_nk' :=
    hG_nk'.upward hpw_Gnk' (roElem_mem_ro _ (ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp hq).1, mem_pool.mpr ((mem_pool.mp (ZFSet.pair_mem_prod.mp hq).2).cut
        (S.iters (n + k)).mem)⟩))
      (roElem_mono hpwP (ZFSet.pair_mem_prod.mpr
        ⟨(ZFSet.pair_mem_prod.mp hq).1, mem_pool.mpr
          ((mem_pool.mp (ZFSet.pair_mem_prod.mp hq).2).cut (S.iters (n + k)).mem)⟩) hpw_le_q)
  -- Derive `evalCodeOn W_{lnk} (l + n) (val G₀' σ_bad) (takeFirst ... z_{l+n+k})`.
  let W₀' := (M.extend R₀ hG₀').carrier
  let W_nk' := (M.extend R_nk hG_nk').carrier
  let W_lnk := (M.extend (roPoset (S.iters (l + (n + k))).poset) hG_lnk).carrier
  have hW₀'_nk' : W₀' ⊆ W_nk' := ext_sub_of_proj0 R hG₀' hG_nk' hpr_nk'
  have hW₀'_lnk : W₀' ⊆ W_lnk := ext_sub_of_proj0 R hG₀' hG_lnk hpr_lnk
  obtain ⟨hGnk'_p, hWnk'_p⟩ := roPreFilter_generic hG_nk'
  let G_n' := (roCompleteEmbed (S.emb n k)).preimage G_nk'
  have hGn' : IsGeneric Rₙ G_n' := (roCompleteEmbed (S.emb n k)).preimage_isGeneric hG_nk'
  have hpr_n' : projImage R₀ (roProjGraph (S.emb 0 n)) G_n' = G₀' := by
    have hGn'_0 : IsGeneric (roPoset (S.iters (0 + n)).poset) G_n' :=
      (by rintro _ _ rfl; exact id :
        ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_n' →
          IsGeneric (roPoset (S.iters b).poset) G_n') (Nat.zero_add n).symm hGn'
    have hGnk'_0 : IsGeneric (roPoset (S.iters (0 + (n + k))).poset) G_nk' :=
      (by rintro _ _ rfl; exact id :
        ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_nk' →
          IsGeneric (roPoset (S.iters b).poset) G_nk') (Nat.zero_add (n + k)).symm hG_nk'
    have hpr_eq : projImage R₀ (roProjGraph (S.emb 0 (n + k))) G_nk' = G₀' := hpr_nk'
    rw [← hpr_eq, ← roCompleteEmbed_preimage_eq (S.emb 0 n) hGn'_0,
      ← roCompleteEmbed_preimage_eq (S.emb 0 (n + k)) hGnk'_0]
    ext p; constructor
    · rintro ⟨hp, _, hpG⟩
      exact ⟨hp, (hcomp_0nk hp) ▸ hpG⟩
    · rintro ⟨hp, hpG⟩
      have hA_mem : apply (roCompleteEmbed (S.emb 0 n)).fn p ∈ Rₙ.P := by
        have h' := (roCompleteEmbed (S.emb 0 n)).apply_mem_P hp
        simpa [Rₙ, Nat.zero_add] using h'
      exact ⟨hp, hA_mem, (hcomp_0nk hp).symm ▸ hpG⟩
  have hGn'_p : (S.emb n k).preimage (roPreFilter (S.iters (n + k)).poset G_nk') =
      roPreFilter (S.iters n).poset G_n' := by
    have hGnp := (roPreFilter_generic hGn').1
    ext p; constructor
    · rintro ⟨hp, hq⟩
      refine (roElem_mem_roFilter_iff _ hGnp hp).mp ?_
      rw [(roPreFilter_generic hGn').2.1]
      exact ⟨roElem_mem_ro _ hp, by
        rw [apply_roCompleteEmbed_roElem (S.emb n k) hp]
        exact (roElem_mem_roFilter_iff _ hGnk'_p ((S.emb n k).apply_mem_P hp)).mpr hq |>
          (hWnk'_p.1 ▸ ·)⟩
    · intro hpG
      have hp := hGnp.subset hpG
      have hro : roElem (S.iters n).poset p ∈ G_n' := by
        rw [← (roPreFilter_generic hGn').2.1]
        exact (roElem_mem_roFilter_iff _ hGnp hp).mpr hpG
      refine ⟨hp, (roElem_mem_roFilter_iff _ hGnk'_p ((S.emb n k).apply_mem_P hp)).mp ?_⟩
      rw [hWnk'_p.1, ← apply_roCompleteEmbed_roElem (S.emb n k) hp]
      exact hro.2
  have hpw_le_ep'_ro : R_nk.Le (roElem (S.iters (n + k)).poset p_w)
      (apply (roCompleteEmbed (S.emb n k)).fn (roElem (S.iters n).poset (ZFSet.pair a' u'))) :=
    (apply_roCompleteEmbed_roElem (S.emb n k) hp'P).symm ▸
      roElem_mono hpwP ((S.emb n k).apply_mem_P hp'P) hpw_le_ep'
  have hp'_in_Gn' : roElem (S.iters n).poset (ZFSet.pair a' u') ∈ G_n' :=
    ⟨roElem_mem_ro _ hp'P, hG_nk'.upward hpw_Gnk'
      ((roCompleteEmbed (S.emb n k)).apply_mem_P (roElem_mem_ro _ hp'P)) hpw_le_ep'_ro⟩
  have hsub_et_bad := ((hsub_real hGn').mp ((truth_lemma hGn' φ_sub hsubL_m hsubL_n).mpr
    ⟨roElem (S.iters n).poset (ZFSet.pair a' u'), hp'_in_Gn',
      Forces.mono hr_pf (hp'_ro_le_r1.trans hr1_p)⟩)).2
  -- Build the fiber code `C_bad_fib ∈ W_nk'` for `val G₀' σ_bad` at `val G_n' (iterZName S n)`.
  obtain ⟨hCb'_sub, A_b', hAb'_m, hAb'_ev⟩ := hσb_ev G₀' hG₀' hp₀_G₀'
  have hCb'_m : val G₀' σ_bad ∈ W₀' := (Name.mk hσb_m hσb_n).value hG₀'
  have hWn'_nk' : (M.extend Rₙ hGn').carrier ⊆ W_nk' := by
    have hpre_eq := roCompleteEmbed_preimage_eq (S.emb n k) hG_nk'
    have hsub := projImage_ext_sub (RT.proj n k) hG_nk'
    have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
        (a : IsGeneric Rₙ H₁) (b : IsGeneric Rₙ H₂),
        (M.extend Rₙ a).carrier = (M.extend Rₙ b).carrier := by rintro _ _ rfl _ _; rfl
    exact fun x hx ↦ hsub ((aux hpre_eq hGn' (projImage_generic (RT.proj n k) hG_nk')) ▸ hx)
  have hz_nk'_t := iterZName_mem_tuples S (n + k) hG_nk'
  have hz_n'_eq : val G_n' (iterZName S n) = takeFirst n k (val G_nk' (iterZName S (n + k))) := by
    have h1 := iterZName_dropLast S n k hG_nk'
    rw [← roCompleteEmbed_preimage_eq (S.emb n k) hG_nk'] at h1
    rw [← h1]
    exact func_ext
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp
        (dropLast_mem_tuples cantorRealsIn_mem hz_nk'_t))
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp (htake_mem_bd hz_nk'_t))
      fun idx hi ↦ by
        obtain ⟨i, rfl⟩ := index_cases hi
        have ht : apply (takeFirst n k (val G_nk' (iterZName S (n + k)))) (zfNat i.val) =
            apply (val G_nk' (iterZName S (n + k))) (zfNat i.val) := tuple_apply _ i
        rw [ht]
        exact apply_dropLast
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp hz_nk'_t)
          (zfNat_mem_iff.mpr i.isLt)
  have hz_n'_t := iterZName_mem_tuples S n hGn'
  obtain ⟨C_bf, A_bf, hCbf_m, _, hAbf_ev, hbf_iff⟩ :
      ∃ C_bf A_bf, C_bf ∈ W_nk' ∧ A_bf ∈ W_nk' ∧
        HasEval W_nk' (cantorRealsIn W_nk') (zfNat l) C_bf A_bf ∧
        ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W_nk' ⊆ W' →
          ∀ u ∈ tuples W' (cantorRealsIn W') (zfNat l),
            evalCodeOn W' l C_bf u ↔
              evalCodeOn W' (l + n) (val G₀' σ_bad)
                (concatTuple l n u (val G_n' (iterZName S n))) := by
    cases n with
    | zero =>
      obtain ⟨A_b0nk, hAb0nk_m, hAb'_evnk⟩ := hasEval_cantor_lift hW₀'_nk' hCb'_m hAb'_ev
      refine ⟨val G₀' σ_bad, A_b0nk, hW₀'_nk' hCb'_m, hAb0nk_m,
        by simpa [Nat.add_zero] using hAb'_evnk,
        fun W' _ _ u hut ↦ ?_⟩
      have hct : concatTuple l 0 u (val G_n' (iterZName S 0)) = u :=
        func_ext
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + 0))).mp
            (concatTuple_mem_tuples cantorRealsIn_mem hut
              (cantor_tuples_sub (hWn'_nk'.trans ‹_›) 0 hz_n'_t)))
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hut)
          fun idx hi ↦ by
            obtain ⟨i, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' i.isLt
      rw [hct]; exact Iff.rfl
    | succ n' =>
      obtain ⟨_, -, hAb'_evnk⟩ := hasEval_cantor_lift hW₀'_nk' hCb'_m hAb'_ev
      obtain ⟨C_bf, hCbf_m', _, ⟨A_bf, hAbf_m, hAbf_ev⟩, hiff⟩ :=
        exists_substConstTailCode hl (hW₀'_nk' hCb'_m) hAb'_evnk
          (cantor_tuples_sub hWn'_nk' (n' + 1) hz_n'_t)
      exact ⟨C_bf, A_bf, hCbf_m', hAbf_m, hAbf_ev, hiff⟩
  -- `val (normFilter G_nk') (apply (T (n+k)) e_w) ⊆ A_bf ∩ tuples W_nk' c.X (zfNat l)`.
  obtain ⟨_, A_w, _, hAw_ev, hAw_eq⟩ := hCnk_sp (apply u_w δ) he_w G_nk' hG_nk'
  have hCw_m : val G_nk' (apply C_map_nk (apply u_w δ)) ∈ W_nk' := by
    have hsub := ((mem_powersetIn (prod_mem (dom_mem (check_mem R_nk.one_mem
      (codeBase_mem (TransitiveModel.trans hωm (zfNat_mem_omega l))))) R_nk.P_mem)).mp
      (apply_mem_codomain hCnk_f he_w)).2
    have hsn : IsName R_nk.P (apply C_map_nk (apply u_w δ)) := isName_iff.mpr fun z hz ↦ by
      obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      obtain ⟨_, hx⟩ := mem_dom.mp hc'; obtain ⟨y, _, hy⟩ := mem_check.mp hx
      exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp hy).1 ▸ isName_check R_nk.one_mem_P y⟩
    exact (Name.mk (apply_mem hCnk_m (TransitiveModel.trans hEm he_w)) hsn).value hG_nk'
  have hsub_w_bf : A_w ∩ tuples W_nk' c.X (zfNat l) ⊆ A_bf ∩ tuples W_nk' c.X (zfNat l) := by
    intro u hu
    obtain ⟨_, huX⟩ := ZFSet.mem_inter.mp hu
    have hu_w : u ∈ val (normFilter (S.iters (n + k)).poset
        (roPreFilter (S.iters (n + k)).poset G_nk')) (apply (T (n + k)) (apply u_w δ)) :=
      hAw_eq ▸ hu
    have hu_e := entry_sub_of_le_borel hres tbl htest_iff (hemb_eq ▸ hwr') hδ_e
      hGnk'_p (by
        have := (roElem_mem_roFilter_iff _ hGnk'_p hpwP).mp (by rwa [hWnk'_p.1])
        exact this) hu_w
    have hu_et : u ∈ val (normFilter (S.iters n).poset
        ((S.emb n k).preimage (roPreFilter (S.iters (n + k)).poset G_nk')))
        (apply (T n) e_t) := by
      have hv := hval_emb n k a' ha' _ (ZFSet.pair_mem_prod.mp hr'P).2 hr'P
        (mem_dom.mpr ⟨e_t, ZFSet.mem_insert _ _⟩) a_e u_e hemb_eq _ hGnk'_p
      have happ_t : apply (insert (ZFSet.pair δ e_t) u') δ = e_t :=
        apply_eq_of_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hr'P).2).fn (ZFSet.mem_insert _ _)
      rw [happ_t] at hv; exact hv ▸ hu_e
    have hu_et' : u ∈ val G_n' (apply τ_map_n e_t) := by
      rw [hGn'_p] at hu_et
      have hGnp := (roPreFilter_generic hGn').1
      have heq_f : roPreFilter (S.iters n).poset G_n' = roPreFilter (S.iters n).poset G_n' := rfl
      have hv := (hτn_sp e_t he_t).2 _ hGnp
      rw [(roPreFilter_generic hGn').2.1] at hv
      exact hv.symm ▸ hu_et
    obtain ⟨t, -, hci, hpt⟩ := hsub_et_bad u hu_et'
    have hu_cr := tuples_sub_cantor
      (hW₀'_nk' (subset_genericExtension R₀ hG₀'.one_mem (s.ground_sub c.mem_X)))
      ((baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset
        (subset_genericExtension _ hG_nk'.one_mem))) _ (zfNat_mem_omega l) huX
    have hu_X_n : u ∈ tuples (M.extend Rₙ hGn').carrier c.X (zfNat l) := by
      have hGnp := (roPreFilter_generic hGn').1
      have hnf := normFilter_generic hGnp
      have heq_wn : (M.extend (normPoset (S.iters n).poset) hnf).carrier =
          (M.extend Rₙ hGn').carrier :=
        (genericExtension_normFilter_eq hGnp).trans (roPreFilter_generic hGn').2.2
      have h1 := borel_sub (V := (M.extend (normPoset (S.iters n).poset) hnf).carrier)
        (subset_genericExtension _ hnf.one_mem hXm)
        (subset_genericExtension _ hnf.one_mem (TransitiveModel.trans hωm (zfNat_mem_omega l)))
        (mem_positives.mp (mem_restrictBelow.mp ((tbl n).cond _ hnf he_t)).1).1
        (by rwa [hGn'_p] at hu_et)
      exact (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
          u ∈ tuples V₁ c.X (zfNat l) → u ∈ tuples V₂ c.X (zfNat l)) heq_wn h1
    have hu_cr_n : u ∈ tuples (M.extend Rₙ hGn').carrier
        (cantorRealsIn (M.extend Rₙ hGn').carrier) (zfNat l) :=
      tuples_sub_cantor (V := (M.extend Rₙ hGn').carrier)
        (subset_genericExtension Rₙ hGn'.one_mem hXm)
        ((baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset
          (subset_genericExtension Rₙ hGn'.one_mem))) _ (zfNat_mem_omega l) hu_X_n
    have hteq : t = concatTuple l n u (val G_n' (iterZName S n)) :=
      hconcat_eq_bd hu_cr_n hz_n'_t hci
    rw [hteq] at hpt
    have hct_n := concatTuple_mem_tuples cantorRealsIn_mem hu_cr_n hz_n'_t
    obtain ⟨A_b'n, hAb'n_m, hAb'_evn⟩ := hasEval_cantor_lift (ext_sub_of_proj0 R hG₀' hGn' hpr_n')
      hCb'_m hAb'_ev
    have hev_n : evalCodeOn (M.extend Rₙ hGn').carrier (l + n) (val G₀' σ_bad)
        (concatTuple l n u (val G_n' (iterZName S n))) :=
      (evalCodeOn_iff_pointwiseEvalRk hAb'_evn hct_n).mpr
        ((isPointwiseEvalRel_iff hct_n).mp (by rwa [hpr_n'] at hpt))
    obtain ⟨A_b'nk, hAb'nk_m, hAb'_evnk⟩ := hasEval_cantor_lift hW₀'_nk' hCb'_m hAb'_ev
    have hev_nk := (evalCodeOn_abs hWn'_nk' hct_n ⟨A_b'n, hAb'n_m, hAb'_evn⟩
      ⟨A_b'nk, hAb'nk_m, hAb'_evnk⟩).mp hev_n
    exact ZFSet.mem_inter.mpr
      ⟨(evalCodeOn_iff_of_hasEval hAbf_ev).mp ((hbf_iff W_nk' (fun _ h ↦ h) u hu_cr).mpr hev_nk),
       huX⟩
  have hpe₀'' : HasPosExt W₀' c.X :=
    (by intro V₁ V₂ _ _ h; subst h; exact id :
      ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
        HasPosExt V₁ c.X → HasPosExt V₂ c.X)
      (roPreFilter_generic hG₀').2.2 (hpe _ (roPreFilter_generic hG₀').1)
  have hbf_ev_lnk : evalCodeOn W_lnk l C_bf
      (takeFirst l (n + k) (val G_lnk (iterZName S (l + (n + k))))) := by
    by_cases hnk : n + k = 0
    · have h0n : n = 0 := by omega
      subst h0n
      have h0k : k = 0 := by omega
      subst h0k
      have hW0_eq : W_nk' = W₀' := by
        have hGe : G_nk' = G₀' := by
          ext q; constructor
          · intro hq
            have : q ∈ projImage R₀ (roProjGraph (S.emb 0 0)) G_nk' :=
              ⟨hG_nk'.subset hq, q, hq, by
                rw [S.apply_roProj_zero 0 (hG_nk'.subset hq)]
                exact R₀.le_refl q (hG_nk'.subset hq)⟩
            rwa [show projImage R₀ (roProjGraph (S.emb 0 0)) G_nk' = G₀' from hpr_nk'] at this
          · intro hq
            have : q ∈ projImage R₀ (roProjGraph (S.emb 0 0)) G_nk' := by
              rwa [show projImage R₀ (roProjGraph (S.emb 0 0)) G_nk' = G₀' from hpr_nk']
            obtain ⟨hqP, r, hr, hle⟩ := this
            rw [S.apply_roProj_zero 0 (hG_nk'.subset hr)] at hle; exact hG_nk'.upward hr hqP hle
        exact (by rintro _ _ rfl _ _; rfl :
          ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂) (h1 : IsGeneric R₀ F₁) (h2 : IsGeneric R₀ F₂),
            (M.extend R₀ h1).carrier = (M.extend R₀ h2).carrier) hGe hG_nk' hG₀'
      have hz_tk : takeFirst l 0 (val G_lnk (iterZName S (l + 0))) =
          val G_lnk (iterZName S (l + 0)) :=
        func_ext
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp
            (htake_mem_bd (iterZName_mem_tuples S (l + 0) hG_lnk)))
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp
            (iterZName_mem_tuples S (l + 0) hG_lnk))
          fun idx hi ↦ by obtain ⟨i, rfl⟩ := index_cases hi; exact tuple_apply _ i
      have hres := code_imp_of_sub_zero R hG₀' hG_lnk hpr_lnk
        (hW0_eq ▸ hCw_m) (hW0_eq ▸ hCbf_m)
        (by
          exact (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {C A},
              HasEval V₁ (cantorRealsIn V₁) (zfNat l) C A →
              HasEval V₂ (cantorRealsIn V₂) (zfNat l) C A) hW0_eq hAw_ev)
        (by
          exact (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {C A},
              HasEval V₁ (cantorRealsIn V₁) (zfNat l) C A →
              HasEval V₂ (cantorRealsIn V₂) (zfNat l) C A) hW0_eq hAbf_ev)
        (by
          exact (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
              A_w ∩ tuples V₁ c.X (zfNat l) ⊆ A_bf ∩ tuples V₁ c.X (zfNat l) →
              A_w ∩ tuples V₂ c.X (zfNat l) ⊆ A_bf ∩ tuples V₂ c.X (zfNat l)) hW0_eq hsub_w_bf)
        (hz_tk ▸ hev_ew)
      have hz_tk' : takeFirst l (0 + 0) (val G_lnk (iterZName S (l + (0 + 0)))) =
          takeFirst l 0 (val G_lnk (iterZName S (l + 0))) := rfl
      rw [hz_tk']; exact hres
    · have hm_pos : 0 < n + k := Nat.pos_of_ne_zero hnk
      obtain ⟨σ_rm, hσrm_m, hσrm_n, hσrm_sp⟩ := exists_read_tab_name R hm_pos
      obtain ⟨f_rm, hfrm_m, hfrm_f, _, hfrm_ev, hfrm_rd⟩ := readFn_of_sigma R hm_pos hσrm_m hσrm_n
        hσrm_sp hG₀'
      exact code_imp_of_sub_padLeft R hl hG₀' hG_lnk hpr_lnk hpe₀'' hfrm_m hfrm_f hfrm_ev hfrm_rd
        hG_nk' hpr_nk' hz_nk' (fun q hq ↦ by
          constructor
          · intro hqG
            have h1 := (hfrm_rd G_nk' hG_nk' hpr_nk' q hq).mp hqG
            obtain ⟨Aq, -, hAq⟩ := hfrm_ev q hq
            obtain ⟨Aq_nk, hAqnk_m, hAq_nk⟩ := hasEval_cantor_lift hW₀'_nk'
              (apply_mem hfrm_m (subset_genericExtension _ hG₀'.one_mem
                (TransitiveModel.trans R_nk.P_mem hq))) hAq
            obtain ⟨Aq_lnk, hAqlnk_m, hAq_lnk⟩ := hasEval_cantor_lift hW₀'_lnk
              (apply_mem hfrm_m (subset_genericExtension _ hG₀'.one_mem
                (TransitiveModel.trans R_nk.P_mem hq))) hAq
            rw [← hz_nk']
            exact (evalCodeOn_abs hWnk'_lnk (iterZName_mem_tuples S (n + k) hG_nk')
              ⟨Aq_nk, hAqnk_m, hAq_nk⟩ ⟨Aq_lnk, hAqlnk_m, hAq_lnk⟩).mp h1
          · intro hev
            obtain ⟨Aq, -, hAq⟩ := hfrm_ev q hq
            obtain ⟨Aq_nk, hAqnk_m, hAq_nk⟩ := hasEval_cantor_lift hW₀'_nk'
              (apply_mem hfrm_m (subset_genericExtension _ hG₀'.one_mem
                (TransitiveModel.trans R_nk.P_mem hq))) hAq
            obtain ⟨Aq_lnk, hAqlnk_m, hAq_lnk⟩ := hasEval_cantor_lift hW₀'_lnk
              (apply_mem hfrm_m (subset_genericExtension _ hG₀'.one_mem
                (TransitiveModel.trans R_nk.P_mem hq))) hAq
            rw [← hz_nk'] at hev
            exact (hfrm_rd G_nk' hG_nk' hpr_nk' q hq).mpr
              ((evalCodeOn_abs hWnk'_lnk (iterZName_mem_tuples S (n + k) hG_nk')
                ⟨Aq_nk, hAqnk_m, hAq_nk⟩ ⟨Aq_lnk, hAqlnk_m, hAq_lnk⟩).mpr hev))
        hCw_m hCbf_m hAw_ev hAbf_ev hsub_w_bf hWnk'_lnk hev_ew
  have hbad_lnk : evalCodeOn W_lnk (l + n) (val G₀' σ_bad)
      (takeFirst (l + n) k
        (by simpa [Nat.add_assoc] using val G_lnk (iterZName S (l + (n + k))))) := by
    have h1 := (hbf_iff W_lnk hWnk'_lnk _ (htake_mem_bd
      (iterZName_mem_tuples S (l + (n + k)) hG_lnk))).mp hbf_ev_lnk
    have heq_t : concatTuple l n (takeFirst l (n + k) (val G_lnk (iterZName S (l + (n + k)))))
        (val G_n' (iterZName S n)) =
        takeFirst (l + n) k
          (by simpa [Nat.add_assoc] using val G_lnk (iterZName S (l + (n + k)))) := by
      rw [hz_n'_eq, hz_nk']
      exact htake_concat_bd (iterZName_mem_tuples S (l + (n + k)) hG_lnk)
    rwa [heq_t] at h1
  exact hσb_disj G₀' hG₀' hp₀_G₀' G_lnk hG_lnk hpr_lnk G_nk' hG_nk' hpr_nk' hz_nk' hWnk'_lnk
    hpq_Gnk' hbad_lnk

end TopologyByExample.Forcing.CaptureWideModels
