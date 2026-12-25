/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanTower
public import TopologyByExample.Forcing.CaptureWideModels.IndExtReadTower
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeBound
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeGen
public import TopologyByExample.Forcing.Tools.ElemGeneric
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic
public import TopologyByExample.Forcing.CaptureWideModels.RemapFanBuild

/-!
# Elementary coupling, `HasIndExt`, and `IndExtState.step_fan` for Laver-fan (`L`) steps

Completes the Laver-fan (`L`) successor step on `IndExtState`:

1. `evalLaverNice`: evaluates a `laverNiceB` name directly against any filter `G`
   (including an `N`-generic filter `G_x`), agreeing with `val (normFilter P G)`
   when `G` is full generic (`evalLaverNice_eq_val`).
2. `coupleFanFilter`: couples an `N`-generic prefix filter `G_x` on `(S.iters n).poset`
   with the Laver generic filter `K` on `F_0.poset` (no `ForcesMem`, no `node ∈ b_K`),
   with `coupleFanFilter_mem_ext`, `coupleFanFilter_directed`,
   `coupleFanFilter_matchesBase`, and `coupleFanFilter_extendsElem`.
3. `fan_winning_tree_hit` & `coupleFanFilter_isElemGeneric`: proves `N`-genericity
   of `coupleFanFilter` via `Tools.couple_isElemGeneric_of_maxAntichain` and a
   well-founded winning-tree induction via `readMatches_of_tower` (no `hTrace` hypothesis!).
4. `indGenAt_fan_step`, `elemExtAt_fan_step`, `hasIndExt_fan_step`: preserve
   `IndGenAt`, `ElemExtAt`, and `HasIndExt` with the same countable forbidden set
   `V₀' = V₀`.
5. `IndExtState.step_fan`: full Case 1 Laver-fan (`L`) successor step on `IndExtState`
   (taking `hpow_P0` and `hmp_prev`, no `hTrace`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition Tools

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. `evalLaverNice`: evaluating `laverNiceB` names against any filter -/

/-- Direct evaluation of a `laverNiceB` name `τ` of a subset of `finSeqs ω`
against any filter `G` on `P` (in particular an `N`-generic filter `G_x`). -/
def evalLaverNice {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (G : Set ZFSet.{u}) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ r ∈ G, ZFSet.pair (check ∅ t) (normElem P.one r) ∈ τ)
    (finSeqs ZFSet.omega.{u})

/-- Membership in `evalLaverNice`. -/
theorem mem_evalLaverNice {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} {τ t : ZFSet.{u}} :
    t ∈ evalLaverNice P G τ ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ ∃ r ∈ G, ZFSet.pair (check ∅ t) (normElem P.one r) ∈ τ :=
  ZFSet.mem_sep

/-- For full `M`-generic `G` and `τ ∈ laverNiceB` over `normPoset P`,
`evalLaverNice P G τ = val (normFilter P G) τ`. -/
theorem evalLaverNice_eq_val {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {τ : ZFSet.{u}}
    (hτ : τ ∈ laverNiceB M.carrier (normPoset P).P (normPoset P).le) :
    evalLaverNice P G τ = val (normFilter P G) τ := by
  have hsub := ((mem_laverNiceB (normPoset P).P_mem).mp hτ).2.1
  have h1 : (normPoset P).one = ∅ := normPoset_one P
  have h0 : (∅ : ZFSet.{u}) ∈ normFilter P G := h1 ▸ (normFilter_generic hG).one_mem
  ext t; constructor
  · intro ht
    obtain ⟨_, r, hrG, hpair⟩ := mem_evalLaverNice.mp ht
    exact mem_val.mpr ⟨check ∅ t, normElem P.one r, hpair, ⟨r, hrG, rfl⟩, val_check h0 t⟩
  · intro ht
    obtain ⟨σ, p, hpair, hpG, he⟩ := mem_val.mp ht
    obtain ⟨hσc, _⟩ := ZFSet.pair_mem_prod.mp (hsub hpair)
    obtain ⟨u, hu, hσe⟩ := mem_finSeqsCkImg.mp hσc
    subst hσe
    obtain ⟨r, hrG, hpe⟩ := hpG
    subst hpe
    rw [val_check h0 u] at he
    exact ZFSet.mem_sep.mpr ⟨he ▸ hu, r, hrG, he ▸ hpair⟩

/-- Membership of `normElem one r` in any transitive model `W` containing `r`. -/
private theorem normElem_mem_w {W : Set ZFSet.{u}} [TransitiveModel W] {one r : ZFSet.{u}}
    (hr : r ∈ W) : normElem one r ∈ W := by
  unfold normElem; split_ifs
  · exact empty_mem W
  · simpa using upair_mem hr hr

/-- Definability of `ne = normElem one r` in any transitive model `W` containing `one`. -/
private theorem def_normElem_eq_w {W : Set ZFSet.{u}} [TransitiveModel W] {one : ZFSet.{u}}
    (hone : one ∈ W) : Definable2 W fun ne r ↦ ne = normElem one r := by
  have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have hsing : Definable2 W fun x p ↦ ∀ z ∈ W, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 W fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ W, z ∈ x ↔ z = p) := by zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ W, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ W
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    change (_ ∨ _) ↔ ρ 0 = normElem one (ρ 1)
    unfold normElem
    by_cases h1 : ρ 1 = one <;> simp [h1, hs_iff]

/-- `evalLaverNice P G τ ∈ W` in any transitive extension containing `G`, `P.one`, and `τ`. -/
theorem evalLaverNice_mem_ext {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {W : Set ZFSet.{u}} [TransitiveModel W] {G : Set ZFSet.{u}} {τ : ZFSet.{u}}
    (h1W : P.one ∈ W) (hτW : τ ∈ W)
    (hGm : ∃ g ∈ W, ∀ p, p ∈ G ↔ p ∈ g) :
    evalLaverNice P G τ ∈ W := by
  obtain ⟨g, hgW, hg⟩ := hGm
  have h1 : P.one ∈ W := h1W
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have hdef_chk : Definable2 W fun c t ↦ c = check ∅ t :=
    (definable2_check (M := W) (empty_mem W)).reindex fun | 0 => 1 | _ => 0
  have hdef_ne : Definable2 W fun ne r ↦ ne = normElem P.one r := def_normElem_eq_w h1
  have hdef : Definable1 W fun t ↦
      ∃ r ∈ g, ∃ c ∈ W, c = check ∅ t ∧ ∃ ne ∈ W, ne = normElem P.one r ∧
        ZFSet.pair c ne ∈ τ := by
    zfdef [hdef_chk, hdef_ne]
  exact sep_mem_of_definable (hdef.of_iff fun ρ hρ ↦ by
    have hcm := check_mem (empty_mem W) (hρ 0)
    constructor
    · rintro ⟨r, hr, _, _, rfl, _, _, rfl, hm⟩
      exact ⟨r, (hg r).mpr hr, hm⟩
    · rintro ⟨r, hr, hm⟩
      exact ⟨r, (hg r).mp hr, _, hcm, rfl, _,
        normElem_mem_w (TransitiveModel.trans hgW ((hg r).mp hr)), rfl, hm⟩)
    (finSeqs_mem_of_mem omega_mem)

/-! ### 2. Small elementary-submodel helpers -/

/-- `s.iters n` has `P.one ∈ N`. -/
private theorem stage_one_mem_N {S : RemapStageData s c P_tag δ} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm) (n : ℕ) :
    (S.iters n).poset.one ∈ gm.middleSubmodel :=
  iter_one_mem_elem mp n

/-- `∅ ∈ N` for any `ModelParams`. -/
private theorem empty_mem_N {S : RemapStageData s c P_tag δ} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm) :
    (∅ : ZFSet.{u}) ∈ gm.middleSubmodel := by
  have hθM := s.ground_sub gm.theta_mem
  have hωθ := omega_mem_of_aleph1_mem mp.theta_reg_M mp.aleph1_lt_theta
  exact elemSubmodel_empty_mem hθM mp.theta_reg_M hωθ mp.elem.2.2
    ⟨(S.iters 0).poset.P, mp.iterP_mem 0⟩

/-- `finSeqs ZFSet.omega ⊆ N` whenever `N ≺ H(θ)^{s.middle}` with `ω ∈ θ`. -/
private theorem finSeqs_omega_sub_N {S : RemapStageData s c P_tag δ} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm) :
    finSeqs ZFSet.omega.{u} ⊆ gm.middleSubmodel := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have h0N := empty_mem_N mp
  have hωsub := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have haux : ∀ n : ℕ, ∀ t, ZFSet.IsFunc (zfNat n) ZFSet.omega.{u} t → t ∈ gm.middleSubmodel := by
    intro n
    induction n with
    | zero =>
      intro t ht
      have hte : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      exact hte ▸ h0N
    | succ n ih =>
      intro t ht
      have hsub : restrict t (zfNat n) ∈ gm.middleSubmodel := by
        refine ih (restrict t (zfNat n)) ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
        · obtain ⟨hzt, l, hl, y, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (ht.1 hzt)).2⟩
        · obtain ⟨y, hy, huniq⟩ := ht.2 i (ZFSet.mem_insert_of_mem _ hi)
          exact ⟨y, pair_mem_restrict.mpr ⟨hy, hi⟩,
            fun y' hy' ↦ huniq y' (mem_restrict.mp hy').1⟩
      have hnm : zfNat.{u} n ∈ zfNat (n + 1) := ZFSet.mem_insert (zfNat n) (zfNat n)
      obtain ⟨y, hy, huniq⟩ := ht.2 (zfNat n) hnm
      have hyN : y ∈ gm.middleSubmodel := hωsub (ZFSet.pair_mem_prod.mp (ht.1 hy)).2
      have hpairN := elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωsub (zfNat_mem_omega n)) hyN
      have heq : t = insert (ZFSet.pair (zfNat n) y) (restrict t (zfNat n)) :=
        ZFSet.ext fun z ↦ by
          constructor
          · intro hz
            obtain ⟨i, hi, w, hw, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
            rcases ZFSet.mem_insert_iff.mp hi with rfl | hlt
            · rw [huniq w hz]; exact ZFSet.mem_insert _ _
            · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlt⟩)
          · intro hz
            rcases ZFSet.mem_insert_iff.mp hz with rfl | hr
            · exact hy
            · exact (mem_restrict.mp hr).1
      rw [heq]
      exact elemSubmodel_insert_mem_h hθM hθReg hωθ hEl hpairN hsub
  intro t ht
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  exact haux n t htf

/-- For any `S.iters n`, the canonical base-prefix equality `restrict u δ = u`
when `u ∈ s.base.pool δ`. -/
private theorem restrict_self_of_mem_pool {u : ZFSet.{u}} (hu : u ∈ s.base.pool δ) :
    restrict u δ = u :=
  ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
    obtain ⟨l, w, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
    exact mem_restrict.mpr ⟨hz, l, (mem_pool.mp hu).bound (mem_dom.mpr ⟨w, hz⟩), w, rfl⟩⟩

/-- For `u ∈ s.base.pool (insert δ δ)`,
`restrict (insert (ZFSet.pair δ e) (restrict u δ)) δ = restrict u δ`. -/
private theorem restrict_insert_delta_eq {δ u e : ZFSet.{u}} :
    restrict (insert (ZFSet.pair δ e) (restrict u δ)) δ = restrict u δ :=
  ZFSet.ext fun z ↦ by
    rw [mem_restrict, mem_restrict]
    constructor
    · rintro ⟨hz, l, hl, w, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hz with heq | hr
      · obtain ⟨hld, _⟩ := ZFSet.pair_inj.mp heq
        subst hld; exact (ZFSet.mem_irrefl l hl).elim
      · exact mem_restrict.mp hr
    · rintro ⟨hz, l, hl, w, rfl⟩
      exact ⟨ZFSet.mem_insert_of_mem _ (mem_restrict.mpr ⟨hz, l, hl, w, rfl⟩), l, hl, w, rfl⟩

/-! ### 3. `coupleFanFilter` and its filter properties -/

/-- The coupled filter on `(S'.iters n).poset` over `N` combining an `N`-generic
prefix filter `G_x` on `(S.iters n).poset` with the Laver generic filter `K`
on `F_0.poset`. -/
def coupleFanFilter (S : RemapStageData s c P_tag δ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (X : ℕ → ZFSet.{u}) (n : ℕ) (N : ZFSet.{u})
    (G_x : Set ZFSet.{u}) (K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ (S'.iters n).poset.P ∧ p ∈ N ∧
    ∃ a u, p = ZFSet.pair a u ∧
      ZFSet.pair a (restrict u δ) ∈ G_x ∧
      (δ ∈ dom u → evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ)) ∈ K) }

/-- Basic membership bound: `coupleFanFilter ⊆ (S'.iters n).poset.P ∩ N`. -/
theorem coupleFanFilter_subset {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {X : ℕ → ZFSet.{u}} {n : ℕ}
    {N : ZFSet.{u}} {G_x K : Set ZFSet.{u}} :
    ∀ p ∈ coupleFanFilter S S' X n N G_x K, p ∈ (S'.iters n).poset.P ∧ p ∈ N :=
  fun _ hp ↦ ⟨hp.1, hp.2.1⟩

/-- `(S'.iters n).poset.one ∈ coupleFanFilter`. -/
theorem coupleFanFilter_one_mem {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp' : ModelParams S' params gm)
    {X : ℕ → ZFSet.{u}} {n : ℕ} {G_x K : Set ZFSet.{u}}
    (h1Gx : (S.iters n).poset.one ∈ G_x) :
    (S'.iters n).poset.one ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K := by
  have hre : restrict (∅ : ZFSet.{u}) δ = ∅ :=
    ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  refine ⟨(S'.iters n).poset.one_mem_P, stage_one_mem_N mp' n,
    (extraZeroLift s c n).one, ∅, rfl, ?_, fun h ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ hy).elim⟩
  rw [hre]; exact h1Gx

/-- `coupleFanFilter` belongs to any transitive extension containing its parameters. -/
theorem coupleFanFilter_mem_ext {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {X : ℕ → ZFSet.{u}} {n : ℕ}
    {N : ZFSet.{u}} {G_x K : Set ZFSet.{u}} {W : Set ZFSet.{u}} [TransitiveModel W]
    (hPm : (S'.iters n).poset.P ∈ W) (hNm : N ∈ W) (hδW : δ ∈ W) (hXm : X n ∈ W)
    (h1W : (S.iters n).poset.one ∈ W)
    (hGx_m : ∃ g ∈ W, ∀ p, p ∈ G_x ↔ p ∈ g)
    (hK_m : ∃ k ∈ W, ∀ T, T ∈ K ↔ T ∈ k) :
    ∃ g' ∈ W, ∀ p, p ∈ coupleFanFilter S S' X n N G_x K ↔ p ∈ g' := by
  obtain ⟨g, hgW, hg⟩ := hGx_m
  obtain ⟨k, hkW, hk⟩ := hK_m
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have hres_d := def_restrict_eq_fan (W := W) hδW
  have hdom_d := def_mem_dom_fan (W := W) hδW
  have hdef_chk : Definable2 W fun c t ↦ c = check ∅ t :=
    (definable2_check (M := W) (empty_mem W)).reindex fun | 0 => 1 | _ => 0
  have hdef_ne : Definable2 W fun ne r ↦ ne = normElem (S.iters n).poset.one r :=
    def_normElem_eq_w h1W
  have heval_d : Definable2 W fun T u ↦
      ∀ t ∈ W, t ∈ T ↔ t ∈ finSeqs ZFSet.omega.{u} ∧
        ∃ r ∈ g, ∃ c ∈ W, c = check ∅ t ∧ ∃ ne ∈ W, ne = normElem (S.iters n).poset.one r ∧
          ZFSet.pair c ne ∈ apply (X n) (apply u δ) := by
    zfdef [hdef_chk, hdef_ne, def_app, app_mem]
  have hdef_body : Definable1 W fun p ↦
      p ∈ (S'.iters n).poset.P → p ∈ N ∧ ∃ a ∈ W, ∃ u ∈ W, p = ZFSet.pair a u ∧
        (∃ ur ∈ W, ur = restrict u δ ∧ ZFSet.pair a ur ∈ g) ∧
        (δ ∈ dom u → ∃ T ∈ k,
          ∀ t ∈ W, t ∈ T ↔ t ∈ finSeqs ZFSet.omega.{u} ∧
            ∃ r ∈ g, ∃ c ∈ W, c = check ∅ t ∧ ∃ ne ∈ W, ne = normElem (S.iters n).poset.one r ∧
              ZFSet.pair c ne ∈ apply (X n) (apply u δ)) := by
    zfdef [hres_d, hdom_d, heval_d]
  refine ⟨ZFSet.sep (fun p ↦ p ∈ N ∧ ∃ a u, p = ZFSet.pair a u ∧
    ZFSet.pair a (restrict u δ) ∈ g ∧
    (δ ∈ dom u → evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ)) ∈ k))
    (S'.iters n).poset.P, ?_, fun p ↦ ?_⟩
  · have hdef_p : Definable1 W fun p ↦
        p ∈ (S'.iters n).poset.P ∧ (p ∈ N ∧ ∃ a u, p = ZFSet.pair a u ∧
          ZFSet.pair a (restrict u δ) ∈ g ∧
          (δ ∈ dom u → evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ)) ∈ k)) := by
      have h1 : Definable1 W fun p ↦ p ∈ (S'.iters n).poset.P := by zfdef
      refine (h1.and (h1.imp hdef_body)).of_iff fun ρ hρ ↦
        and_congr_right fun hpP ↦
          (imp_iff_right hpP).trans ((imp_iff_right hpP).trans (and_congr_right fun _ ↦ ?_))
      constructor
      · rintro ⟨a, _, u, hum, hpeq, ⟨ur, _, hureq, hgr⟩, himp⟩
        refine ⟨a, u, hpeq, hureq ▸ hgr, fun hδu ↦ ?_⟩
        obtain ⟨T, hTk, hTiff⟩ := himp hδu
        have hTm := TransitiveModel.trans hkW hTk
        have hval_m : apply u δ ∈ W := by
          have hu_pool := (ZFSet.pair_mem_prod.mp (hpeq ▸ hpP)).2
          exact TransitiveModel.trans (ran_mem hum)
            (mem_ran.mpr ⟨δ, pair_apply_mem (mem_pool.mp hu_pool).fn hδu⟩)
        have hev_m := evalLaverNice_mem_ext (P := (S.iters n).poset) h1W
          (apply_mem hXm hval_m) ⟨g, hgW, hg⟩
        have heq : T = evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ)) :=
          ZFSet.ext fun t ↦ by
            by_cases ht : t ∈ W
            · refine (hTiff t ht).trans ?_
              rw [mem_evalLaverNice]
              exact and_congr_right fun _ ↦ exists_congr fun r ↦
                ⟨fun ⟨hrg, _, _, hc, _, _, hne, hm⟩ ↦ ⟨(hg r).mpr hrg, hc ▸ hne ▸ hm⟩,
                 fun ⟨hrg, hm⟩ ↦ ⟨(hg r).mp hrg, _, check_mem (empty_mem W) ht, rfl,
                   _, normElem_mem_w (TransitiveModel.trans hgW ((hg r).mp hrg)), rfl, hm⟩⟩
            · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hTm h1)).elim,
                fun h1 ↦ (ht (TransitiveModel.trans hev_m h1)).elim⟩
        exact heq ▸ hTk
      · rintro ⟨a, u, hpeq, hgr, himp⟩
        have hpu : ZFSet.pair a u ∈ W := hpeq ▸ hρ 0
        have ham : a ∈ W := TransitiveModel.trans (TransitiveModel.trans hpu
          (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        have hum : u ∈ W := TransitiveModel.trans (TransitiveModel.trans hpu
          (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        refine ⟨a, ham, u, hum, hpeq, ⟨restrict u δ, restrict_mem hum hδW, rfl, hgr⟩, fun hδu ↦ ?_⟩
        have hTk := himp hδu
        refine ⟨evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ)), hTk, fun t ht ↦ ?_⟩
        rw [mem_evalLaverNice]
        exact and_congr_right fun _ ↦ exists_congr fun r ↦
          ⟨fun ⟨hrg, hm⟩ ↦ ⟨(hg r).mp hrg, _, check_mem (empty_mem W) ht, rfl,
             _, normElem_mem_w (TransitiveModel.trans hgW ((hg r).mp hrg)), rfl, hm⟩,
           fun ⟨hrg, _, _, hc, _, _, hne, hm⟩ ↦ ⟨(hg r).mpr hrg, hc ▸ hne ▸ hm⟩⟩
    have hsep := sep_mem_of_definable hdef_p hPm
    have hseq : ZFSet.sep (fun p ↦ p ∈ (S'.iters n).poset.P ∧
        (p ∈ N ∧ ∃ a u, p = ZFSet.pair a u ∧
          ZFSet.pair a (restrict u δ) ∈ g ∧
          (δ ∈ dom u → evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ)) ∈ k)))
        (S'.iters n).poset.P =
      ZFSet.sep (fun p ↦ p ∈ N ∧ ∃ a u, p = ZFSet.pair a u ∧
        ZFSet.pair a (restrict u δ) ∈ g ∧
        (δ ∈ dom u → evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ)) ∈ k))
        (S'.iters n).poset.P :=
      ZFSet.ext fun z ↦ by simp only [ZFSet.mem_sep]; exact ⟨fun ⟨h1, _, h2⟩ ↦ ⟨h1, h2⟩,
        fun ⟨h1, h2⟩ ↦ ⟨h1, h1, h2⟩⟩
    rwa [← hseq]
  · simp only [coupleFanFilter, ZFSet.mem_sep, Set.mem_ofPred_eq, hg, hk]

/-- Upward closure of `coupleFanFilter` inside `(S'.iters n).poset.P ∩ N`. -/
theorem coupleFanFilter_upward {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hres : ∀ m, restrict (S'.books m) δ = restrict (S.books m) δ)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ k, CaptureIteration.Table (normPoset (S.iters k).poset) m (U k) (X k) true)
    (htest_iff : ∀ k, ∀ a ∈ (extraZeroLift s c k).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books k) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters k).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters k).poset).P
            (normPoset (S.iters k).poset).le (X k) true)
    {n : ℕ} {G_x K : Set ZFSet.{u}}
    (hX_mem : X n ∈ gm.middleSubmodel)
    (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hK_up : ∀ {T₁ T₂}, T₁ ∈ K → T₁ ⊆ T₂ → T₂ ∈ K)
    {p q : ZFSet.{u}} (hp : p ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K)
    (hqP : q ∈ (S'.iters n).poset.P) (hqN : q ∈ gm.middleSubmodel)
    (hle : (S'.iters n).poset.Le p q) :
    q ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix0 := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix0.aleph1]; exact h1θ
  have hδN : δ ∈ gm.middleSubmodel := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  obtain ⟨hpP, _, a, u, rfl, hpGx, hpK⟩ := hp
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hqP
  obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP
  have ⟨hbN, hvN⟩ := elemSubmodel_pair_proj_mem hθM hθReg mp.elem.2.2 hqN
  have hqresP : ZFSet.pair b (restrict v δ) ∈ (S.iters n).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hv).cut (S.iters n).mem)⟩
  have hqresN : ZFSet.pair b (restrict v δ) ∈ gm.middleSubmodel :=
    elemSubmodel_pair_mem hθM hθReg (omega_mem_of_aleph1_mem hθReg h1θ) mp.elem.2.2 hbN
      (elemSubmodel_restrict_mem_h hθM hθReg mp.elem.2.2 hvN hδN)
  have hres_le := pair_le_res_fan (hres n) hle
  have hqresGx : ZFSet.pair b (restrict v δ) ∈ G_x := hGx.upward hpGx hqresP hqresN hres_le
  refine ⟨hqP, hqN, b, v, rfl, hqresGx, fun hδv ↦ ?_⟩
  have hδu : δ ∈ dom u := ((S'.iters n).le_iff.mp hle).2.2.2.2.2.1 hδv
  have hpt := ((S'.iters n).le_iff.mp hle).2.2.2.2.2.2 δ hδv
  have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
    (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
  have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
    (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
  have hrow := (htest_iff n a ha (restrict u δ)
    (mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)) _ heu _ hev).mp hpt
  have hsub : evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ)) ⊆
      evalLaverNice (S.iters n).poset G_x (apply (X n) (apply v δ)) := fun t ht ↦ by
    obtain ⟨htf, r, hrG, hpair⟩ := mem_evalLaverNice.mp ht
    obtain ⟨r', hr'G, hr'r, hr'p⟩ := hGx.directed hrG hpGx
    have hforced : ∀ G₁, ∀ hG₁ : IsGeneric (S.iters n).poset G₁,
        r' ∈ G₁ → t ∈ val (normFilter (S.iters n).poset G₁) (apply (X n) (apply v δ)) :=
      fun G₁ hG₁ hr'1 ↦ by
        have hsubG := ((L n).row_iff (mem_normDom.mpr ⟨_, hres_le.mem_left, rfl⟩) heu hev).mp hrow
          (normFilter (S.iters n).poset G₁) (normFilter_generic hG₁)
          ⟨_, hG₁.upward hr'1 ((hGx.subset _ hpGx).1) hr'p, rfl⟩
        have ht1 : t ∈ val (normFilter (S.iters n).poset G₁) (apply (X n) (apply u δ)) := by
          rw [← evalLaverNice_eq_val hG₁ (apply_mem_codomain (L n).indexes.1 heu)]
          exact mem_evalLaverNice.mpr ⟨htf, r, hG₁.upward hr'1 ((hGx.subset _ hrG).1) hr'r, hpair⟩
        exact hsubG ht1
    -- Density inside N picks a witness in G_x forcing `t ∈ apply (X n) (apply v δ)`.
    have hE_den : (S.iters n).poset.IsDense
        (ZFSet.sep (fun w ↦ (∃ w₀ ∈ (S.iters n).poset.P,
          (S.iters n).poset.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one w₀) ∈
            apply (X n) (apply v δ)) ∨
          ∀ w₀ ∈ (S.iters n).poset.P, (S.iters n).poset.Compat w w₀ →
            ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one w₀) ∉
              apply (X n) (apply v δ)) (S.iters n).poset.P) := fun w hw ↦ by
      by_cases hc : ∃ w₀ ∈ (S.iters n).poset.P, (S.iters n).poset.Compat w w₀ ∧
          ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one w₀) ∈ apply (X n) (apply v δ)
      · obtain ⟨w₀, hw₀, ⟨z, hz, hzw, hzw₀⟩, hm⟩ := hc
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl ⟨w₀, hw₀, hzw₀, hm⟩⟩, hzw⟩
      · push Not at hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hc⟩, (S.iters n).poset.le_refl w hw⟩
    have hθReg := mp.theta_reg_M
    have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
    have hEl := mp.elem.2.2
    have hP₀N := mp.iterP_mem n
    have hL₀N := mp.iterLe_mem n
    have h1₀N := stage_one_mem_N mp n
    have h0N := empty_mem_N mp
    have htN : t ∈ gm.middleSubmodel := finSeqs_omega_sub_N mp htf
    have hcktN : check ∅ t ∈ gm.middleSubmodel := by
      have hcH := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h0N) (hEl.1 htN)
      have hfc : HThetaFormula s.middle.carrier θ (fun ρ ↦ ρ 0 = check (ρ 1) (ρ 2)) :=
        HThetaFormula.eq (HThetaTerm.var 0)
          (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2))
      obtain ⟨c, hcN, hce⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfc
        (l := [∅, t]) (by simp [h0N, htN]) ⟨∅, h0N⟩ ⟨check ∅ t, hcH, rfl⟩
      exact hce ▸ hcN
    have hvδN : apply v δ ∈ gm.middleSubmodel := elemSubmodel_apply_mem_h hθM hθReg hEl hvN hδN
    have hXvδN : apply (X n) (apply v δ) ∈ gm.middleSubmodel :=
      elemSubmodel_apply_mem_h hθM hθReg hEl hX_mem hvδN
    have hE_N : ZFSet.sep (fun w ↦ (∃ w₀ ∈ (S.iters n).poset.P,
          (S.iters n).poset.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one w₀) ∈
            apply (X n) (apply v δ)) ∨
          ∀ w₀ ∈ (S.iters n).poset.P, (S.iters n).poset.Compat w w₀ →
            ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one w₀) ∉
              apply (X n) (apply v δ)) (S.iters n).poset.P ∈ gm.middleSubmodel := by
      have hH := heredCardLtIn_isTransitive hθM hθReg.1
      have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
          (∃ w₀ ∈ ρ 1, ZFSet.pair (ρ 0) w₀ ∈ ρ 2 ∧
            ZFSet.pair (ρ 4) (normElemFn (ρ 5) w₀) ∈ ρ 3) ∨
          (∀ w₀ ∈ ρ 1, (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z w₀ ∈ ρ 2) →
            ZFSet.pair (ρ 4) (normElemFn (ρ 5) w₀) ∉ ρ 3)) := by htheta_auto
      have h1m : (S.iters n).poset.one ∈ s.middle.carrier :=
        TransitiveModel.trans (S.iters n).poset.P_mem (S.iters n).poset.one_mem_P
      have hdef_ne := def_normElem_eq_w (W := s.middle.carrier) h1m
      have hdef_E : Definable1 s.middle.carrier (fun w ↦
          (∃ w₀ ∈ (S.iters n).poset.P,
            (S.iters n).poset.Le w w₀ ∧
              ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one w₀) ∈
                apply (X n) (apply v δ)) ∨
          ∀ w₀ ∈ (S.iters n).poset.P, (S.iters n).poset.Compat w w₀ →
            ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one w₀) ∉
              apply (X n) (apply v δ)) := by
        have hP := (S.iters n).poset.P_mem
        have hL := (S.iters n).poset.le_mem
        have hck := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hcktN)).1
        have hX := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hXvδN)).1
        have hd : Definable1 s.middle.carrier (fun w ↦
            (∃ w₀ ∈ (S.iters n).poset.P, ZFSet.pair w w₀ ∈ (S.iters n).poset.le ∧
              ∃ ne ∈ s.middle.carrier, ne = normElem (S.iters n).poset.one w₀ ∧
                ZFSet.pair (check ∅ t) ne ∈ apply (X n) (apply v δ)) ∨
            ∀ w₀ ∈ (S.iters n).poset.P,
              (∃ z ∈ (S.iters n).poset.P,
                ZFSet.pair z w ∈ (S.iters n).poset.le ∧ ZFSet.pair z w₀ ∈ (S.iters n).poset.le) →
              ∀ ne ∈ s.middle.carrier, ne = normElem (S.iters n).poset.one w₀ →
                ZFSet.pair (check ∅ t) ne ∉ apply (X n) (apply v δ)) := by zfdef [hdef_ne]
        refine hd.of_iff fun ρ _ ↦ or_congr
          (exists_congr fun w₀ ↦ and_congr_right fun hw₀ ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
             fun hm ↦ ⟨_, normElem_mem_w (TransitiveModel.trans hP hw₀), rfl, hm⟩⟩)
          (forall_congr' fun w₀ ↦ imp_congr_right fun hw₀ ↦ imp_congr_right fun _ ↦
            ⟨fun hall hm ↦ hall _ (normElem_mem_w (TransitiveModel.trans hP hw₀)) rfl hm,
             fun hno _ _ he ↦ he ▸ hno⟩)
      refine elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hP₀N hfm hdef_E
        [(S.iters n).poset.P, (S.iters n).poset.le, apply (X n) (apply v δ),
          check ∅ t, (S.iters n).poset.one]
        (by simp [hP₀N, hL₀N, hXvδN, hcktN, h1₀N]) fun _ _ ↦ by
          dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
    obtain ⟨w, hwG, hwE⟩ := hGx.meets_dense _ hE_N hE_den
    rcases (ZFSet.mem_sep.mp hwE).2 with ⟨w₀, hw₀P, hww₀, hm⟩ | hno
    · have hw₀H := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hP₀N) hw₀P
      have hwN : w ∈ gm.middleSubmodel := (hGx.subset _ hwG).2
      have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
          ρ 0 ∈ ρ 2 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 ∧
            ZFSet.pair (ρ 5) (normElemFn (ρ 6) (ρ 0)) ∈ ρ 4) := by htheta_auto
      obtain ⟨w₀', hw₀'N, hw₀'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [w, (S.iters n).poset.P, (S.iters n).poset.le, apply (X n) (apply v δ),
          check ∅ t, (S.iters n).poset.one])
        (by simp [hwN, hP₀N, hL₀N, hXvδN, hcktN, h1₀N]) ⟨w, hwN⟩
        ⟨w₀, hw₀H, hw₀P, hww₀, hm⟩
      exact mem_evalLaverNice.mpr ⟨htf, w₀', hGx.upward hwG hw₀'R.1 hw₀'N hw₀'R.2.1, hw₀'R.2.2⟩
    · exfalso
      obtain ⟨z, hzG, hzw, hzr'⟩ := hGx.directed hwG hr'G
      obtain ⟨G₁, hG₁, hz1⟩ := exists_generic s.middle (S.iters n).poset ((hGx.subset _ hzG).1)
      have ht2 := hforced G₁ hG₁ (hG₁.upward hz1 ((hGx.subset _ hr'G).1) hzr')
      rw [← evalLaverNice_eq_val hG₁ (apply_mem_codomain (L n).indexes.1 hev)] at ht2
      obtain ⟨_, w₀, hw₀G1, hm⟩ := mem_evalLaverNice.mp ht2
      obtain ⟨z', hz', hz'z, hz'w₀⟩ := hG₁.directed hz1 hw₀G1
      exact hno w₀ (hG₁.subset hw₀G1) ⟨z', hG₁.subset hz', hz'z.trans hzw, hz'w₀⟩ hm
  exact hK_up (hpK hδu) hsub

/-- `coupleFanFilter` matches `On (zfNat n) x` on base conditions whenever `G_x` does. -/
theorem coupleFanFilter_matchesBase {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {X : ℕ → ZFSet.{u}} {n : ℕ}
    {N x : ZFSet.{u}} {G_x K : Set ZFSet.{u}}
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hbase : MatchesBase S n N x G_x) :
    MatchesBase S' n N x (coupleFanFilter S S' X n N G_x K) := by
  intro a ha haN
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool (insert δ δ) := mem_pool.mpr (s.base.empty_valid _)
  have hpP : ZFSet.pair a ∅ ∈ (S'.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩
  have hpN : ZFSet.pair a ∅ ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N
  have hre : restrict (∅ : ZFSet.{u}) δ = ∅ :=
    ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  constructor
  · rintro ⟨_, _, a', u', heq, hGx, _⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rw [hre] at hGx
    exact (hbase a ha haN).mp hGx
  · intro hon
    refine ⟨hpP, hpN, a, ∅, rfl, ?_, fun h ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ hy).elim⟩
    rw [hre]
    exact (hbase a ha haN).mpr hon

/-- `coupleFanFilter` extends `G_x` (and hence `G₀' ∩ N` when `G_x` extends `G₀ ∩ N`). -/
theorem coupleFanFilter_extends_pref {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {gm : GoodCutModel s θ}
    (hres : ∀ m, restrict (S'.books m) δ = restrict (S.books m) δ)
    {X : ℕ → ZFSet.{u}} {n : ℕ} {G_x K : Set ZFSet.{u}}
    (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x) :
    ∀ p ∈ (S.iters n).poset.P, p ∈ gm.middleSubmodel →
      (p ∈ G_x ↔ ∃ q ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K,
        (S'.iters n).poset.Le q p) := by
  intro p hpP hpN
  constructor
  · intro hpGx
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
    have hpP' : ZFSet.pair a u ∈ (S'.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩
    have hnd : δ ∉ dom u := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hu).bound h)
    refine ⟨ZFSet.pair a u, ⟨hpP', hpN, a, u, rfl, ?_, fun h ↦ (hnd h).elim⟩,
      (S'.iters n).poset.le_refl _ hpP'⟩
    rwa [restrict_self_of_mem_pool hu]
  · rintro ⟨q, ⟨_, _, b, v, rfl, hqGx, _⟩, hqp⟩
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
    have hle := pair_le_res_fan (hres n) hqp
    rw [restrict_self_of_mem_pool hu] at hle
    exact hGx.upward hqGx hpP hpN hle

end TopologyByExample.Forcing.CaptureWideModels
