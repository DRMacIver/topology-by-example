/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelExt
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerMain

/-!
# Compatibility lifting for Case 2 Borel-cone (`C_l ↾ B`) steps

Provides the two semantic bridge lemmas used in Case B (`δ ∈ dom u_q`, `0 < k`) of
`elemExtAt_borel_step`:

1. `exists_ro_generic_hitting_entry`: given `e ∈ entries s.middle.carrier true` and an
   `roPoset (S.iters m).poset`-generic `G_m` containing `roElem (S.iters m).poset p₀`
   (projecting to `G₀` at stage `0`), produces an `roPoset (S.iters (l + m)).poset`-generic
   `G_lm` projecting to `G₀` whose `read_tab_generic_of_padLeft` pullback `G_m'` contains
   `roElem (S.iters m).poset p₀` and whose first `l` generic reals satisfy the Cantor code
   of `apply (T m) e` over `G_m'`.
2. `bad_nonpos_of_compat_borel`: given `∀ r' ≤ r₀, (S'.iters (n + k)).poset.Compat (emb' r') q`
   on `S'` and a `P₀`-name `σ_bad` (whose evaluation in `W₀'` for any `G₀' ∋ p₀` implies
   `p_r ∈ G_n ∧ z_l ∈ val (normFilter G_n) τ_r` and rules out
   `p_q ∈ G_{n+k} ∧ z_l ∈ val (normFilter G_{n+k}) τ_q` on `G_{lnk}` extending `G₀'`),
   shows that `A_bad ∩ tuples W₀ c.X (zfNat (l + n))` is non-positive in `W₀`.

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

private theorem htake_mem_cb {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + m))) :
    takeFirst l m z ∈ tuples W (cantorRealsIn W) (zfNat l) :=
  (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr
    (tuple_func fun i ↦ apply_mem_codomain
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + m))).mp hz)
      (index_mem ⟨i.val, by omega⟩))

private theorem hconcat_tk_df_cb {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + m))) :
    concatTuple l m (takeFirst l m z) (dropFirst l m z) = z := by
  have htf := htake_mem_cb hz
  have hdf := dropFirst_mem_tuples cantorRealsIn_mem hz
  exact func_ext
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + m))).mp
      (concatTuple_mem_tuples cantorRealsIn_mem htf hdf))
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + m))).mp hz)
    fun idx hi ↦ by
      obtain ⟨j, rfl⟩ := index_cases hi
      by_cases hj : j.val < l
      · rw [apply_concatTuple_lt' hj]
        change apply (zfFinSeq l fun i ↦ apply z (zfNat i.val)) (zfNat j.val) = _
        exact tuple_apply _ ⟨j.val, hj⟩
      · have h' := apply_concatTuple_add' (l := l) (n := m)
          (z_l := takeFirst l m z) (v := dropFirst l m z) (i := j.val - l) (by omega)
        rw [show l + (j.val - l) = j.val by omega] at h'
        rw [h', apply_dropFirst (i := ⟨j.val - l, by omega⟩)]
        exact congrArg (apply z) (congrArg zfNat (Nat.add_sub_of_le (Nat.le_of_not_lt hj)))

private theorem htake_zero_cb {W : Set ZFSet.{u}} [TransitiveModel W] {l : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + 0))) :
    takeFirst l 0 z = z :=
  func_ext
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp (htake_mem_cb hz))
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hz)
    fun idx hi ↦ by
      obtain ⟨i, rfl⟩ := index_cases hi
      exact tuple_apply _ i

private theorem hdrop_zero_cb {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    dropFirst 0 n z = z := by
  have hdf : dropFirst 0 n z ∈ tuples W (cantorRealsIn W) (zfNat n) :=
    dropFirst_mem_tuples cantorRealsIn_mem (by simpa [Nat.zero_add] using hz)
  exact func_ext
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hdf)
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz)
    fun idx hi ↦ by
      obtain ⟨i, rfl⟩ := index_cases hi
      rw [apply_dropFirst (i := i)]
      simp

private theorem htake_concat_cb {W : Set ZFSet.{u}} [TransitiveModel W] {l n k : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + n + k))) :
    concatTuple l n (takeFirst l (n + k) z) (dropFirst l n (takeFirst (l + n) k z)) =
      takeFirst (l + n) k z := by
  have hz' : z ∈ tuples W (cantorRealsIn W) (zfNat (l + (n + k))) := by
    simpa [Nat.add_assoc] using hz
  have htk1 := htake_mem_cb hz'
  have htk2 := htake_mem_cb hz
  have hdf := dropFirst_mem_tuples cantorRealsIn_mem htk2
  exact func_ext
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
      (concatTuple_mem_tuples cantorRealsIn_mem htk1 hdf))
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp htk2)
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
          (z_l := takeFirst l (n + k) z) (v := dropFirst l n (takeFirst (l + n) k z)) hja
        rw [show l + (j.val - l) = j.val by omega] at h'
        rw [h', apply_dropFirst (i := ⟨j.val - l, hja⟩)]
        exact congrArg (apply (takeFirst (l + n) k z))
          (congrArg zfNat (Nat.add_sub_of_le (Nat.le_of_not_lt hj)))

private theorem htake_drop_eq_cb {W : Set ZFSet.{u}} [TransitiveModel W] {l n k : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + n + k))) :
    dropFirst l n (takeFirst (l + n) k z) =
      takeFirst n k (dropFirst l (n + k) (by simpa [Nat.add_assoc] using hz |> fun _ ↦ z)) := by
  have hz' : z ∈ tuples W (cantorRealsIn W) (zfNat (l + (n + k))) := by
    simpa [Nat.add_assoc] using hz
  have htk2 := htake_mem_cb hz
  have h1 := dropFirst_mem_tuples cantorRealsIn_mem htk2
  have h2 := htake_mem_cb (dropFirst_mem_tuples cantorRealsIn_mem hz')
  exact func_ext
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp h1)
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp h2)
    fun idx hi ↦ by
      obtain ⟨i, rfl⟩ := index_cases hi
      rw [apply_dropFirst (i := i)]
      have hl1 : apply (takeFirst (l + n) k z) (zfNat (l + i.val)) = apply z (zfNat (l + i.val)) :=
        tuple_apply _ ⟨l + i.val, by omega⟩
      have hl2 : apply (takeFirst n k (dropFirst l (n + k) z)) (zfNat i.val) =
          apply (dropFirst l (n + k) z) (zfNat i.val) := tuple_apply _ i
      rw [hl1, hl2, apply_dropFirst (i := ⟨i.val, by omega⟩)]

private theorem hro_proj0_eq_cb {S : RemapStageData s c P_tag δ}
    {a b : ℕ} (h : a = b) {G : Set ZFSet.{u}} :
    projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 a)) G =
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 b)) G := by
  subst h; rfl

set_option linter.longDeclaration false in
/-- Given a `BorelTable` entry `e ∈ entries s.middle.carrier true` and a generic `G_m` on
`roPoset (S.iters m).poset` containing `roElem (S.iters m).poset p₀` (projecting to `G₀`),
produces a generic `G_lm` on `roPoset (S.iters (l + m)).poset` projecting to `G₀` and a
pullback `G_m'` on `roPoset (S.iters m).poset` projecting to `G₀` such that
`roElem (S.iters m).poset p₀ ∈ G_m'`, `val G_m' (iterZName S m) = dropFirst l m z_{l+m}`,
and `takeFirst l m z_{l+m}` evaluates the Cantor code `val G_m' (apply (C_map m) e)` of
`apply (T m) e`. -/
theorem exists_ro_generic_hitting_entry
    {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l : ℕ} (hl : 0 < l)
    {B T : ℕ → ZFSet.{u}}
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) c.X (zfNat l) (B n) (T n))
    (hpe : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasPosExt (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    {m : ℕ} {C_map : ZFSet.{u}}
    (hCm_m : C_map ∈ s.middle.carrier)
    (hCm_f : ZFSet.IsFunc (entries s.middle.carrier true)
      (powersetIn s.middle.carrier
        (ZFSet.prod (dom (check (roPoset (S.iters m).poset).one (codeBase (zfNat l))))
          (roPoset (S.iters m).poset).P)) C_map)
    (hCm_sp : ∀ e ∈ entries s.middle.carrier true,
      ∀ G, ∀ hG : IsGeneric (roPoset (S.iters m).poset) G,
        let W := (s.middle.extend (roPoset (S.iters m).poset) hG).carrier
        val G (apply C_map e) ⊆ codeBase (zfNat l) ∧
        ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat l) (val G (apply C_map e)) A ∧
          A ∩ tuples W c.X (zfNat l) =
            val (normFilter (S.iters m).poset (roPreFilter (S.iters m).poset G)) (apply (T m) e))
    {p₀ e : ZFSet.{u}} (hp₀ : p₀ ∈ (S.iters m).poset.P)
    (he : e ∈ entries s.middle.carrier true)
    {G_m : Set ZFSet.{u}} (hGm : IsGeneric (roPoset (S.iters m).poset) G_m)
    (hp₀G : roElem (S.iters m).poset p₀ ∈ G_m) :
    let G₀ := projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) G_m
    ∃ G_lm, ∃ hG_lm : IsGeneric (roPoset (S.iters (l + m)).poset) G_lm,
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + m))) G_lm = G₀ ∧
      ∃ G_m', ∃ _hGm' : IsGeneric (roPoset (S.iters m).poset) G_m',
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) G_m' = G₀ ∧
        val G_m' (iterZName S m) = dropFirst l m (val G_lm (iterZName S (l + m))) ∧
        (s.middle.extend (roPoset (S.iters m).poset) _hGm').carrier ⊆
          (s.middle.extend (roPoset (S.iters (l + m)).poset) hG_lm).carrier ∧
        roElem (S.iters m).poset p₀ ∈ G_m' ∧
        evalCodeOn (s.middle.extend (roPoset (S.iters (l + m)).poset) hG_lm).carrier l
          (val G_m' (apply C_map e))
          (takeFirst l m (val G_lm (iterZName S (l + m)))) := by
  intro G₀
  let M := s.middle
  let RT := R.toReadTableTower
  have hXm : c.X ∈ M.carrier := s.ground_sub c.mem_X
  have hXsub : c.X ⊆ cantorRealsIn M.carrier := (baseTowerLift s c).X_sub_cantor
  have hEm : entries M.carrier true ∈ M.carrier := entries_mem true
  have hCBl_m : codeBase.{u} (zfNat l) ∈ M.carrier :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
  have hGm_c : IsGeneric (RT.order (0 + m)) G_m := by
    have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_m →
        IsGeneric (roPoset (S.iters b).poset) G_m := by rintro _ _ rfl; exact id
    exact aux (Nat.zero_add m).symm hGm
  have hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀ :=
    projImage_generic (RT.proj 0 m) hGm_c
  let W₀ := (M.extend (roPoset (S.iters 0).poset) hG₀).carrier
  let W_m := (M.extend (roPoset (S.iters m).poset) hGm).carrier
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hx₀ : c.X ∈ W₀ := hMW₀ hXm
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ := hXsub.trans (cantorRealsIn_sub_of_subset hMW₀)
  have hW₀_m : W₀ ⊆ W_m := ext_sub_of_proj0 R hG₀ hGm rfl
  obtain ⟨hGm_p, hWm_p⟩ := roPreFilter_generic hGm
  obtain ⟨_, A_e, _, hAe_ev, hAe_eq⟩ := hCm_sp e he G_m hGm
  have hAe_pos : Positive W_m c.X (zfNat l) (A_e ∩ tuples W_m c.X (zfNat l)) := by
    have hcond := (tbl m).cond _ (normFilter_generic hGm_p) he
    have hEqW : (M.extend (normPoset (S.iters m).poset) (normFilter_generic hGm_p)).carrier =
        W_m := (genericExtension_normFilter_eq hGm_p).trans hWm_p.2
    have hp := (mem_positives.mp (mem_restrictBelow.mp hcond).1).2
    rw [hAe_eq]
    exact (by intro V₁ V₂ _ _ h; subst h; exact id :
      ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {A},
        Positive V₁ c.X (zfNat l) A → Positive V₂ c.X (zfNat l) A) hEqW hp
  have hσ_m : apply C_map e ∈ M.carrier := apply_mem hCm_m (TransitiveModel.trans hEm he)
  have hσ_sub : apply C_map e ⊆ ZFSet.prod (dom (check (roPoset (S.iters m).poset).one
      (codeBase (zfNat l)))) (roPoset (S.iters m).poset).P :=
    ((mem_powersetIn (prod_mem (dom_mem (check_mem (roPoset (S.iters m).poset).one_mem
      hCBl_m)) (roPoset (S.iters m).poset).P_mem)).mp (apply_mem_codomain hCm_f he)).2
  have hσ_n : IsName (roPoset (S.iters m).poset).P (apply C_map e) := isName_iff.mpr fun z hz ↦ by
    obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hσ_sub hz)
    obtain ⟨_, hx⟩ := mem_dom.mp hc'
    obtain ⟨y, _, hye⟩ := mem_check.mp hx
    exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp hye).1 ▸
      isName_check (roPoset (S.iters m).poset).one_mem_P y⟩
  have hCe_m : val G_m (apply C_map e) ∈ W_m := (Name.mk hσ_m hσ_n).value hGm
  cases m with
  | zero =>
    have hGm0 : G_m = G₀ := by
      ext q; constructor
      · intro hq; exact ⟨hGm.subset hq, q, hq, by
          rw [S.apply_roProj_zero 0 (hGm.subset hq)]
          exact (roPoset (S.iters 0).poset).le_refl q (hGm.subset hq)⟩
      · rintro ⟨hq, r, hr, hle⟩
        rw [S.apply_roProj_zero 0 (hGm.subset hr)] at hle; exact hGm.upward hr hq hle
    have hWm0 : W_m = W₀ := by
      have aux : ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂)
          (h1 : IsGeneric (roPoset (S.iters 0).poset) F₁)
          (h2 : IsGeneric (roPoset (S.iters 0).poset) F₂),
          (M.extend (roPoset (S.iters 0).poset) h1).carrier =
          (M.extend (roPoset (S.iters 0).poset) h2).carrier := by rintro _ _ rfl _ _; rfl
      exact aux hGm0 hGm hG₀
    have hCe0 : val G_m (apply C_map e) ∈ W₀ := hWm0 ▸ hCe_m
    have hAe_ev0 : HasEval W₀ (cantorRealsIn W₀) (zfNat l) (val G_m (apply C_map e)) A_e :=
      (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {C A},
          HasEval V₁ (cantorRealsIn V₁) (zfNat l) C A →
          HasEval V₂ (cantorRealsIn V₂) (zfNat l) C A) hWm0 hAe_ev
    have hAe_pos0 : Positive W₀ c.X (zfNat l) (A_e ∩ tuples W₀ c.X (zfNat l)) :=
      (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
          Positive V₁ c.X (zfNat l) (A_e ∩ tuples V₁ c.X (zfNat l)) →
          Positive V₂ c.X (zfNat l) (A_e ∩ tuples V₂ c.X (zfNat l))) hWm0 hAe_pos
    obtain ⟨r_e, hr_e, hr_hit⟩ := R.code_pos_mem_quotient 0 l G₀ hG₀
      (val G_m (apply C_map e)) (A_e ∩ tuples W₀ c.X (zfNat l))
      hCe0 (hasEval_trace hx₀ hXsub₀ hAe_ev0) hAe_pos0
    obtain ⟨G_l, hG_l, hr_eG, hpr_l⟩ := exists_generic_of_mem_quotient (RT.proj 0 l) hG₀ hr_e
    have hz_l := hr_hit G_l hG_l hr_eG hpr_l
    have hG_lc : IsGeneric (roPoset (S.iters (l + 0)).poset) G_l := by
      have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_l →
          IsGeneric (roPoset (S.iters b).poset) G_l := by rintro _ _ rfl; exact id
      exact aux (by omega) hG_l
    have hpr_lc : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + 0))) G_l =
        G₀ := (hro_proj0_eq_cb (by omega)).trans hpr_l
    have hWn0_lnc : (M.extend (roPoset (S.iters 0).poset) hGm).carrier ⊆
        (M.extend (roPoset (S.iters (l + 0)).poset) hG_lc).carrier := by
      have hsub := ext_sub_of_proj0 R hG₀ hG_lc hpr_lc
      intro x hx; exact hsub (show x ∈ W₀ from hWm0 ▸ (show x ∈ W_m from hx))
    refine ⟨G_l, hG_lc, hpr_lc, G_m, hGm, rfl, ?_, hWn0_lnc, hp₀G, ?_⟩
    · have h0 : val G_m (iterZName S 0) = ∅ :=
        ZFSet.ext fun w ↦ ⟨fun hw ↦ by
          obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp
            (((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp
              (iterZName_mem_tuples S 0 hGm)).1 hw)
          exact (ZFSet.notMem_empty _ hi).elim, fun hw ↦ (ZFSet.notMem_empty _ hw).elim⟩
      have hd0 : dropFirst l 0 (val G_l (iterZName S (l + 0))) = ∅ :=
        ZFSet.ext fun w ↦ ⟨fun hw ↦ by
          obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp
            (((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp
              (dropFirst_mem_tuples cantorRealsIn_mem
                (iterZName_mem_tuples S (l + 0) hG_lc))).1 hw)
          exact (ZFSet.notMem_empty _ hi).elim, fun hw ↦ (ZFSet.notMem_empty _ hw).elim⟩
      rw [h0, hd0]
    · have hz_t := iterZName_mem_tuples S (l + 0) hG_lc
      rw [htake_zero_cb hz_t]
      have hd_eq : dropFirst 0 l (val G_l (iterZName S (0 + l))) = val G_l (iterZName S (l + 0)) :=
        (hdrop_zero_cb (by simpa [Nat.zero_add] using iterZName_mem_tuples S (0 + l) hG_l)).trans
          (by
            have aux : ∀ {a b : ℕ} (_ : a = b),
                val G_l (iterZName S a) = val G_l (iterZName S b) := by rintro _ _ rfl; rfl
            exact aux (Nat.zero_add l))
      rw [← hd_eq]
      have hcast : ∀ {a b : ℕ} (_ : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) G_l)
          (h2 : IsGeneric (roPoset (S.iters b).poset) G_l) (z : ZFSet.{u}),
          evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier l
            (val G_m (apply C_map e)) z →
          evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier l
            (val G_m (apply C_map e)) z := by rintro _ _ rfl _ _ _; exact id
      exact hcast (by omega) hG_l hG_lc _ hz_l
  | succ k =>
    let n := k + 1
    have hn_pos : 0 < n := Nat.succ_pos k
    let R₀ := roPoset (S.iters 0).poset
    let Rₙ := roPoset (S.iters n).poset
    obtain ⟨σ_r, hσr_m, hσr_n, hσr_spec⟩ := exists_read_tab_name R hn_pos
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
    have hf_ev : ∀ q ∈ Rₙ.P, ∃ A ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) A := fun q hq ↦ by
      rw [hf_app q hq]; exact hEv_r q hq
    have hf_read_all : ∀ G₁, ∀ hG₁ : IsGeneric Rₙ G₁,
        projImage R₀ (roProjGraph (S.emb 0 n)) G₁ = G₀ →
        ∀ q ∈ Rₙ.P, q ∈ G₁ ↔
          evalCodeOn (M.extend Rₙ hG₁).carrier n (apply f_read q) (val G₁ (iterZName S n)) :=
      fun G₁ hG₁ hp q hq ↦ by rw [hf_app q hq]; exact hRead_r G₁ hG₁ hp q hq
    let r₀ := roElem (S.iters n).poset p₀
    have hr₀_P : r₀ ∈ Rₙ.P := roElem_mem_ro _ hp₀
    have hfr_r0_m : apply f_read r₀ ∈ W₀ :=
      apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hr₀_P))
    obtain ⟨A_r0, _, hAr0_ev⟩ := hf_ev r₀ hr₀_P
    have hAr0_pad_m : padLeftCode l n (apply f_read r₀) ∈ W₀ := padLeftCode_mem hfr_r0_m
    obtain ⟨A_r0p, _, hAr0p_ev⟩ := hasEval_padLeftCode hfr_r0_m hAr0_ev (l := l) (n := n)
    let C_r0_nl := swapBlocksCode l n (padLeftCode l n (apply f_read r₀))
    have hCr0_nl_m : C_r0_nl ∈ W₀ := swapBlocksCode_mem hAr0_pad_m
    obtain ⟨A_r0nl, _, hAr0nl_ev⟩ := hasEval_swapBlocksCode hAr0_pad_m hAr0p_ev.1
    have hr0_ev_n : evalCodeOn W_m n (apply f_read r₀) (val G_m (iterZName S n)) :=
      (hf_read_all G_m hGm rfl r₀ hr₀_P).mp hp₀G
    have hCr0_y : ∀ y ∈ tuples W_m (cantorRealsIn W_m) (zfNat l),
        evalCodeOn W_m (n + l) C_r0_nl (concatTuple n l (val G_m (iterZName S n)) y) :=
      fun y hy ↦ (evalCodeOn_swapBlocksCode_iff hW₀_m hAr0_pad_m hAr0p_ev.1
          (iterZName_mem_tuples S n hGm) hy).mpr
        ((evalCodeOn_padLeftCode hW₀_m hfr_r0_m hAr0_ev hy
          (iterZName_mem_tuples S n hGm)).mpr hr0_ev_n)
    obtain ⟨C_univ, hCu_m, _, ⟨A_u, _, hAu_ev⟩, hCu_iff⟩ :=
      exists_univ_code_of_name (RT.ccc n) hMW₀ hn_pos hl hf_m hf_f hf_ev hσ_m hσ_n
        (fun G hG ↦ by
          obtain ⟨_, A, hAm, hEv, _⟩ := hCm_sp e he G hG
          exact ⟨A, hAm, hEv⟩)
    let C_tot := pairInterCode W₀ (n + l) C_univ C_r0_nl
    have hCt_m : C_tot ∈ W₀ := pairInterCode_mem_bcl hCu_m hCr0_nl_m
    have hCt_ev := hasEval_pairInterCode cantorRealsIn_mem hCu_m hCr0_nl_m hAu_ev hAr0nl_ev.1
    have hfib_pos : Positive W_m c.X (zfNat l)
        (ZFSet.sep (fun y ↦ evalCodeOn W_m (n + l) C_tot
          (concatTuple n l (val G_m (iterZName S n)) y)) (tuples W_m c.X (zfNat l))) :=
      positive_mono hAe_pos fun y hy ↦ ZFSet.mem_sep.mpr <| by
        obtain ⟨hyA, hyt⟩ := ZFSet.mem_inter.mp hy
        have hy_cr := tuples_sub_cantor (hW₀_m hx₀) (hXsub.trans (cantorRealsIn_sub_of_subset
          (subset_genericExtension _ hGm.one_mem))) _ (zfNat_mem_omega l) hyt
        have hCu_y := (hCu_iff G_m hGm hW₀_m (iterZName_mem_tuples S n hGm)
          (hf_read_all G_m hGm rfl) W_m (subset_refl _) y hy_cr).mpr
          ((evalCodeOn_iff_of_hasEval hAe_ev).mpr hyA)
        exact ⟨hyt, (evalCodeOn_pairInterCode_sub hW₀_m (n + l) hCu_m hCr0_nl_m hAu_ev
          hAr0nl_ev.1).mpr ⟨hCu_y, hCr0_y y hy_cr⟩⟩
    have hpos_nl := positive_of_fiber_pos R hn_pos hG₀ hGm rfl hCt_m hCt_ev hfib_pos
    have hpe₀' : HasPosExt W₀ c.X :=
      (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
          HasPosExt V₁ c.X → HasPosExt V₂ c.X)
        (roPreFilter_generic hG₀).2.2 (hpe _ (roPreFilter_generic hG₀).1)
    obtain ⟨A_sw, _, hAsw_ev, hAsw_pos⟩ := swap_pos_of_pos hx₀ hXsub₀ hpe₀' hCt_m hCt_ev hpos_nl
    obtain ⟨r_sw, hr_sw, hr_hit⟩ := R.code_pos_mem_quotient 0 (l + n) G₀ hG₀
      (swapBlocksCode n l C_tot) (A_sw ∩ tuples W₀ c.X (zfNat (l + n)))
      (swapBlocksCode_mem hCt_m) (hasEval_trace hx₀ hXsub₀ hAsw_ev) hAsw_pos
    obtain ⟨G_ln, hG_ln, hr_swG, hpr_ln⟩ :=
      exists_generic_of_mem_quotient (RT.proj 0 (l + n)) hG₀ hr_sw
    have hz_ln := hr_hit G_ln hG_ln hr_swG hpr_ln
    have hG_lnc : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln := by
      have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_ln →
          IsGeneric (roPoset (S.iters b).poset) G_ln := by rintro _ _ rfl; exact id
      exact aux (Nat.zero_add (l + n)) hG_ln
    have hpr_lnc : projImage R₀ (roProjGraph (S.emb 0 (l + n))) G_ln = G₀ := hpr_ln
    have hW₀_ln := ext_sub_of_proj0 R hG₀ hG_lnc hpr_lnc
    have hzc := iterZName_mem_tuples S (l + n) hG_lnc
    have htf_cr := htake_mem_cb hzc
    have hdf_cr := dropFirst_mem_tuples cantorRealsIn_mem hzc
    have hev_sw : evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hG_lnc).carrier
        (l + n) (swapBlocksCode n l C_tot) (val G_ln (iterZName S (l + n))) := by
      rw [← hdrop_zero_cb hzc]
      have hcast : ∀ {a b : ℕ} (_ : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) G_ln)
          (h2 : IsGeneric (roPoset (S.iters b).poset) G_ln),
          evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier (l + n)
            (swapBlocksCode n l C_tot) (dropFirst 0 (l + n) (val G_ln (iterZName S a))) →
          evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier (l + n)
            (swapBlocksCode n l C_tot) (dropFirst 0 (l + n) (val G_ln (iterZName S b))) := by
        rintro _ _ rfl _ _; exact id
      exact hcast (Nat.zero_add (l + n)) hG_ln hG_lnc hz_ln
    rw [← hconcat_tk_df_cb hzc] at hev_sw
    have htot_ev := (evalCodeOn_swapBlocksCode_iff hW₀_ln hCt_m hCt_ev htf_cr hdf_cr).mp hev_sw
    obtain ⟨hCu_ev, hr0_nl_ev⟩ :=
      (evalCodeOn_pairInterCode_sub hW₀_ln (n + l) hCu_m hCr0_nl_m hAu_ev hAr0nl_ev.1).mp htot_ev
    have hr0_ev_ln := (evalCodeOn_padLeftCode hW₀_ln hfr_r0_m hAr0_ev htf_cr hdf_cr).mp
      ((evalCodeOn_swapBlocksCode_iff hW₀_ln hAr0_pad_m hAr0p_ev.1 hdf_cr htf_cr).mp hr0_nl_ev)
    obtain ⟨hGn', hpr_n', hz_n'⟩ :=
      read_tab_generic_of_padLeft R hn_pos hG₀ hG_lnc hpr_lnc hf_m hf_f hf_ev hf_read_all
    let G_n' := { q | q ∈ Rₙ.P ∧ evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset)
      hG_lnc).carrier n (apply f_read q) (dropFirst l n (val G_ln (iterZName S (l + n)))) }
    have hWn'_ln : (M.extend Rₙ hGn').carrier ⊆
        (M.extend (roPoset (S.iters (l + n)).poset) hG_lnc).carrier := by
      let W_ln := (M.extend (roPoset (S.iters (l + n)).poset) hG_lnc).carrier
      let z_n := dropFirst l n (val G_ln (iterZName S (l + n)))
      have hz_n : z_n ∈ tuples W_ln (cantorRealsIn W_ln) (zfNat n) :=
        dropFirst_mem_tuples cantorRealsIn_mem hzc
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
      have hgset_m : genericSet Rₙ G_n' ∈ W_ln := by
        have hs := sep_mem_of_definable hdef_q (hW₀_ln (hMW₀ Rₙ.P_mem))
        convert hs using 1; ext q
        rw [mem_genericSet hGn'.subset, ZFSet.mem_sep]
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
      exact genericExtension_subset_of_mem Rₙ hGn'.subset (hMW₀.trans hW₀_ln) hgset_m
    exact ⟨G_ln, hG_lnc, hpr_lnc, G_n', hGn', hpr_n', hz_n', hWn'_ln, ⟨hr₀_P, hr0_ev_ln⟩,
      (hCu_iff G_n' hGn' (ext_sub_of_proj0 R hG₀ hGn' hpr_n') (iterZName_mem_tuples S n hGn')
        (hf_read_all G_n' hGn' hpr_n') _ hWn'_ln _ htf_cr).mp (by
          rw [show val G_n' (iterZName S n) =
              dropFirst l n (val G_ln (iterZName S (l + n))) from hz_n']
          exact hCu_ev)⟩

end TopologyByExample.Forcing.CaptureWideModels
