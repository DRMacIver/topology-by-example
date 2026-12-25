/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelMix
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelRead
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelUniv
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Statements 2 & 3 across Case 2 Borel-cone (`C_l ↾ B`) steps

Preserves `IndGenAt`, `ElemExtAt`, and `HasIndExt` across a Case 2
`C_l ↾ B` successor step `S' : RemapStageData s c P_tag (insert δ δ)` over
`S : RemapStageData s c P_tag δ` keeping the same countable forbidden set
`V₀' = V₀`:

1. Projection and elementary-submodel helpers (`pair_le_res_borel`,
   `le_of_not_dom_borel`, `le_res_self_borel`, `proj_elem_of_borel`,
   `genericSubmodel_inter_HTheta`, `genericSubmodel_borel_sub`,
   and `indGenAt_borel_step`).
2. `exists_cone_cond_code_in_N0`: for any `p ∈ (S'.iters m).poset.P ∩ N`,
   constructs a Cantor code `C_p ∈ N₀` reading the ground condition
   `p_base ∈ G₁ ∧ z ∈ val (normFilter G₁) τ_p`.
3. `hcompat_borel_lift`: lifts `∀ r' ≤ r₀, Compat (emb' r') q` on `S'`
   to compatibility in `S.iters (l + n + k)`.
4. `elemExtAt_borel_step` and `hasIndExt_borel_step`.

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

/-! ### 1. Basic projections, `genericSubmodel` helpers, and `indGenAt_borel_step` -/

private theorem restrict_lt_mem_pool_br {u : ZFSet.{u}} (hu : u ∈ s.base.pool (insert δ δ))
    (hδM : δ ∈ s.middle.carrier) : restrict u δ ∈ s.base.pool δ :=
  mem_pool.mpr ((mem_pool.mp hu).cut hδM)

private theorem mem_pool_of_not_dom_br {u : ZFSet.{u}} (hu : u ∈ s.base.pool (insert δ δ))
    (hnd : δ ∉ dom u) : u ∈ s.base.pool δ :=
  mem_pool.mpr ⟨(mem_pool.mp hu).mem, (mem_pool.mp hu).sub, (mem_pool.mp hu).fn,
    fun _ hl ↦ (ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hl)).resolve_left
      fun h ↦ hnd (h ▸ hl),
    (mem_pool.mp hu).pattern⟩

private theorem restrict_self_pool_br {u : ZFSet.{u}} (hu : u ∈ s.base.pool δ) :
    restrict u δ = u :=
  ZFSet.ext fun z ↦
    ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
      obtain ⟨r, w, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
      exact pair_mem_restrict.mpr ⟨hz, (mem_pool.mp hu).bound (mem_dom.mpr ⟨w, hz⟩)⟩⟩

private theorem books_eq_lt_borel {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    (j : ℕ) {r : ZFSet.{u}} (hr : r ∈ δ) :
    apply (S'.books j) r = apply (S.books j) r := by
  have hm := pair_apply_mem (S.iters j).fn ((S.iters j).domain hr)
  have h2 : ZFSet.pair r (apply (S.books j) r) ∈ restrict (S'.books j) δ := by
    rw [hres j]; exact pair_mem_restrict.mpr ⟨hm, hr⟩
  exact apply_eq_of_mem (S'.iters j).fn (mem_restrict.mp h2).1

private theorem pair_mem_N_coords_br {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {a u : ZFSet.{u}} (hpN : ZFSet.pair a u ∈ gm.middleSubmodel) :
    a ∈ gm.middleSubmodel ∧ u ∈ gm.middleSubmodel :=
  elemSubmodel_pair_proj_mem (s.ground_sub gm.theta_mem) mp.theta_reg_M mp.elem.2.2 hpN

/-- Reflexivity of `PairTest` at coordinate `δ` for a Case 2 `BorelTable`. -/
private theorem pairTest_refl_borel {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {l : ℕ} {B T : ℕ → ZFSet.{u}}
    (tbl : ∀ j, BorelTable (normPoset (S.iters j).poset) c.X (zfNat l) (B j) (T j))
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (T j) true)
    {j : ℕ} {a u e : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c j).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) :
    PairTest (S'.books j) δ a u e e := by
  have hp : normElem (S.iters j).poset.one (ZFSet.pair a u) ∈ (normPoset (S.iters j).poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  exact (htest_iff j a ha u hu e he e he).mpr
    (((tbl j).row_iff hp he he).mpr fun _ _ _ _ h ↦ h)

/-- Projection of `PairIter` order `≤` from `insert δ δ` to `δ`. -/
theorem pair_le_res_borel {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {j : ℕ}
    (hres : ∀ m, restrict (S'.books m) δ = restrict (S.books m) δ)
    {a b u v : ZFSet.{u}}
    (hle : (S'.iters j).poset.Le (ZFSet.pair a u) (ZFSet.pair b v)) :
    (S.iters j).poset.Le (ZFSet.pair a (restrict u δ)) (ZFSet.pair b (restrict v δ)) := by
  obtain ⟨ha, hu, hb, hv, hab, hext⟩ := (S'.iters j).le_iff.mp hle
  have hur : restrict u δ ∈ s.base.pool δ := restrict_lt_mem_pool_br hu (S.iters j).mem
  have hvr : restrict v δ ∈ s.base.pool δ := restrict_lt_mem_pool_br hv (S.iters j).mem
  refine (S.iters j).le_iff.mpr ⟨ha, hur, hb, hvr, hab, ?_, ?_⟩
  · intro r hr
    have hrδ : r ∈ δ := (mem_pool.mp hvr).bound hr
    obtain ⟨w, hw⟩ := mem_dom.mp hr
    have hrv : r ∈ dom v := mem_dom.mpr ⟨w, (mem_restrict.mp hw).1⟩
    obtain ⟨w', hw'⟩ := mem_dom.mp (hext.1 hrv)
    exact mem_dom.mpr ⟨w', pair_mem_restrict.mpr ⟨hw', hrδ⟩⟩
  · intro r hr
    have hrδ : r ∈ δ := (mem_pool.mp hvr).bound hr
    obtain ⟨w, hw⟩ := mem_dom.mp hr
    have hrv : r ∈ dom v := mem_dom.mpr ⟨w, (mem_restrict.mp hw).1⟩
    have hru_d : r ∈ dom u := hext.1 hrv
    have hap : apply (restrict v δ) r = apply v r :=
      (apply_eq_of_mem (mem_pool.mp hvr).fn hw).trans
        (apply_eq_of_mem (mem_pool.mp hv).fn (mem_restrict.mp hw).1).symm
    have hapu : apply (restrict u δ) r = apply u r :=
      apply_eq_of_mem (mem_pool.mp hur).fn
        (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu).fn hru_d, hrδ⟩)
    rw [hap, hapu]
    have hres_u : restrict (restrict u δ) r = restrict u r := ZFSet.ext fun z ↦ by
      constructor
      · intro hz
        obtain ⟨r', w', rfl⟩ := (mem_pool.mp hur).fn.1 z (mem_restrict.mp hz).1
        exact pair_mem_restrict.mpr ⟨(mem_restrict.mp (mem_restrict.mp hz).1).1,
          (pair_mem_restrict.mp hz).2⟩
      · intro hz
        obtain ⟨r', w', rfl⟩ := (mem_pool.mp hu).fn.1 z (mem_restrict.mp hz).1
        have hr'r := (pair_mem_restrict.mp hz).2
        exact pair_mem_restrict.mpr
          ⟨pair_mem_restrict.mpr ⟨(mem_restrict.mp hz).1,
            (S.iters j).ord.isTransitive r hrδ hr'r⟩, hr'r⟩
    rw [hres_u]
    exact (pairTest_congr (books_eq_lt_borel hres j hrδ)).mp (hext.2 r hrv)

/-- For `u ∈ s.base.pool δ` and `δ ∉ dom v`, `PairIter` order on `insert δ δ`
agrees with `PairIter` order on `δ`. -/
theorem le_of_not_dom_borel {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {j : ℕ}
    (hres : ∀ m, restrict (S'.books m) δ = restrict (S.books m) δ)
    {a b u v : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c j).P) (hu : u ∈ s.base.pool δ)
    (hb : b ∈ (extraZeroLift s c j).P) (hv : v ∈ s.base.pool (insert δ δ))
    (hnd : δ ∉ dom v) :
    (S'.iters j).poset.Le (ZFSet.pair a u) (ZFSet.pair b v) ↔
      (S.iters j).poset.Le (ZFSet.pair a u) (ZFSet.pair b (restrict v δ)) := by
  have hsub_d : δ ⊆ insert δ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hres_v : restrict v δ = v := restrict_self_pool_br (mem_pool_of_not_dom_br hv hnd)
  rw [hres_v, (S'.iters j).le_iff, (S.iters j).le_iff]
  have hu' : u ∈ s.base.pool (insert δ δ) := mem_pool.mpr ((mem_pool.mp hu).mono hsub_d)
  have hvδ : v ∈ s.base.pool δ := mem_pool_of_not_dom_br hv hnd
  constructor
  · rintro ⟨_, _, _, _, hab, hdom, hpt⟩
    refine ⟨ha, hu, hb, hvδ, hab, hdom, fun r hr ↦ ?_⟩
    exact (pairTest_congr (books_eq_lt_borel hres j ((mem_pool.mp hvδ).bound hr))).mp (hpt r hr)
  · rintro ⟨_, _, _, _, hab, hdom, hpt⟩
    refine ⟨ha, hu', hb, hv, hab, hdom, fun r hr ↦ ?_⟩
    exact (pairTest_congr (books_eq_lt_borel hres j ((mem_pool.mp hvδ).bound hr))).mpr (hpt r hr)

/-- Every condition `(a, u) ∈ (S'.iters j).poset.P` extends `(a, restrict u δ)`. -/
theorem le_res_self_borel {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {j : ℕ}
    {a u : ZFSet.{u}} (hp : ZFSet.pair a u ∈ (S'.iters j).poset.P) :
    (S'.iters j).poset.Le (ZFSet.pair a u) (ZFSet.pair a (restrict u δ)) := by
  obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hp
  have hur : restrict u δ ∈ s.base.pool (insert δ δ) :=
    mem_pool.mpr (((mem_pool.mp hu).cut (S.iters j).mem).mono
      fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
  exact (S'.iters j).le_iff.mpr ⟨ha, hu, ha, hur, (extraZeroLift s c j).le_refl a ha,
    (S'.iters j).extends_of_subset ha (mem_pool.mp hu) (mem_pool.mp hur)
      fun _ h ↦ (mem_restrict.mp h).1⟩

set_option linter.longDeclaration false in
/-- Projecting an `N`-generic filter `G_x'` on `(S'.iters n).poset` down to
`(S.iters n).poset` preserves `IsElemGeneric`, `MatchesBase`, and `ExtendsElem`. -/
theorem proj_elem_of_borel {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {l : ℕ} {B T : ℕ → ZFSet.{u}}
    (tbl : ∀ j, BorelTable (normPoset (S.iters j).poset) c.X (zfNat l) (B j) (T j))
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
    (hiterP'N : ∀ j, (S'.iters j).poset.P ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (_hG₀' : IsGeneric (S'.iters 0).poset G₀')
    {n : ℕ} {x : ZFSet.{u}} {G_x' : Set ZFSet.{u}}
    (hGx' : IsElemGeneric (S'.iters n).poset gm.middleSubmodel G_x')
    (hbase' : MatchesBase S' n gm.middleSubmodel x G_x')
    (hext' : ExtendsElem S' 0 n gm.middleSubmodel G₀' G_x') :
    let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
    let G_x : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' }
    IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x ∧
    MatchesBase S n gm.middleSubmodel x G_x ∧
    ExtendsElem S 0 n gm.middleSubmodel G₀ G_x := by
  intro G₀ G_x
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hδN := delta_mem_N' mp
  have hsub_P : ∀ {j} {p}, p ∈ (S.iters j).poset.P → p ∈ (S'.iters j).poset.P :=
    fun {j} {p} hp ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩
  have hle_sub : ∀ {j} {p q}, (S.iters j).poset.Le p q → (S'.iters j).poset.Le p q :=
    fun {j} {p q} hle ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hle.mem_left
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hle.mem_right
      have hnd : δ ∉ dom v := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hv).bound h)
      have hv' : v ∈ s.base.pool (insert δ δ) :=
        mem_pool.mpr ((mem_pool.mp hv).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
      exact (le_of_not_dom_borel hres ha hu hb hv' hnd).mpr
        ((restrict_self_pool_br hv).symm ▸ hle)
  have hGx_gen : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x := by
    refine ⟨fun p hp ↦ ⟨hp.1, (hGx'.subset p hp.2).2⟩,
      ⟨(S.iters n).poset.one_mem_P, hGx'.one_mem⟩,
      fun hp hqP hqN hle ↦ ⟨hqP, hGx'.upward hp.2 (hsub_P hqP) hqN (hle_sub hle)⟩,
      fun hp₁ hp₂ ↦ ?_,
      fun D hDN hDd ↦ ?_⟩
    · obtain ⟨r, hrG', hr1, hr2⟩ := hGx'.directed hp₁.2 hp₂.2
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hGx'.subset r hrG').1
      have hvr := restrict_lt_mem_pool_br hv (S.iters n).mem
      have hr_resP : ZFSet.pair b (restrict v δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, hvr⟩
      have ⟨hbN, hvN⟩ := pair_mem_N_coords_br mp (hGx'.subset _ hrG').2
      have hr_resN : ZFSet.pair b (restrict v δ) ∈ gm.middleSubmodel :=
        elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN
          (elemSubmodel_restrict_mem_h hθM hθReg hEl hvN hδN)
      have hr_resG' : ZFSet.pair b (restrict v δ) ∈ G_x' :=
        hGx'.upward hrG' (hsub_P hr_resP) hr_resN
          (le_res_self_borel (S := S) (S' := S') (hGx'.subset _ hrG').1)
      obtain ⟨a₁, _, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hp₁.1
      obtain ⟨a₂, _, u₂, hu₂, rfl⟩ := ZFSet.mem_prod.mp hp₂.1
      exact ⟨ZFSet.pair b (restrict v δ), ⟨hr_resP, hr_resG'⟩,
        restrict_self_pool_br hu₁ ▸ pair_le_res_borel hres hr1,
        restrict_self_pool_br hu₂ ▸ pair_le_res_borel hres hr2⟩
    · let D' := ZFSet.sep (fun p ↦ ∃ a u, p = ZFSet.pair a u ∧
        ZFSet.pair a (restrict u δ) ∈ D) (S'.iters n).poset.P
      have hD'_N : D' ∈ gm.middleSubmodel := by
        have hres_d := def_restrict_eq_fan (W := s.middle.carrier) (S.iters n).mem
        have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
            ∃ a ∈ heredCardLtIn s.middle.carrier θ,
              ∃ u ∈ heredCardLtIn s.middle.carrier θ,
                ρ 0 = ZFSet.pair a u ∧ ZFSet.pair a (restrict u (ρ 1)) ∈ ρ 2) := by
          have hpair_d : HThetaFormula s.middle.carrier θ (fun τ ↦
              τ 2 = ZFSet.pair (τ 1) (τ 0)) := by htheta_auto
          have hrm_d : HThetaFormula s.middle.carrier θ (fun τ ↦
              ZFSet.pair (τ 1) (restrict (τ 0) (τ 3)) ∈ τ 4) := by
            have hres_h : HThetaFormula s.middle.carrier θ (fun σ ↦
                σ 0 = restrict (σ 1) (σ 4)) := by
              have h1 : HThetaFormula s.middle.carrier θ (fun σ ↦
                  ∀ z ∈ σ 0, z ∈ σ 1 ∧ ∃ k ∈ σ 4,
                    ∃ y ∈ heredCardLtIn s.middle.carrier θ, z = ZFSet.pair k y) := by
                htheta_auto
              have h2 : HThetaFormula s.middle.carrier θ (fun σ ↦
                  ∀ z ∈ σ 1, (∃ k ∈ σ 4,
                    ∃ y ∈ heredCardLtIn s.middle.carrier θ, z = ZFSet.pair k y) → z ∈ σ 0) := by
                htheta_auto
              exact (h1.and h2).of_iff fun σ hσ ↦ by
                constructor
                · rintro ⟨ha, hb⟩; exact ZFSet.ext fun z ↦
                    ⟨fun hz ↦ by
                      obtain ⟨hz1, k, hk, y, _, rfl⟩ := ha z hz
                      exact pair_mem_restrict.mpr ⟨hz1, hk⟩,
                     fun hz ↦ by
                      have hz1 := (mem_restrict.mp hz).1
                      obtain ⟨k, hk, y, he⟩ := (mem_restrict.mp hz).2
                      have hzH := hH _ (hσ 1) hz1
                      have hkw : ZFSet.pair k y ∈ heredCardLtIn s.middle.carrier θ := he ▸ hzH
                      have hyH := hH _ (hH _ hkw (ZFSet.mem_pair.mpr (.inr rfl)))
                        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
                      exact hb z hz1 ⟨k, hk, y, hyH, he⟩⟩
                · intro he; exact ⟨fun z hz ↦ by
                    rw [he] at hz
                    have hz1 := (mem_restrict.mp hz).1
                    obtain ⟨k, hk, y, he'⟩ := (mem_restrict.mp hz).2
                    have hzH := hH _ (hσ 1) hz1
                    have hkw : ZFSet.pair k y ∈ heredCardLtIn s.middle.carrier θ := he' ▸ hzH
                    have hyH := hH _ (hH _ hkw (ZFSet.mem_pair.mpr (.inr rfl)))
                      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
                    exact ⟨hz1, k, hk, y, hyH, he'⟩,
                  fun z hz ⟨k, hk, y, _, he'⟩ ↦ by
                    rw [he]; exact mem_restrict.mpr ⟨hz, k, hk, y, he'⟩⟩
            have hpm : HThetaFormula s.middle.carrier θ (fun σ ↦
                ZFSet.pair (σ 2) (σ 0) ∈ σ 5) := by htheta_auto
            exact (HThetaFormula.ex (hres_h.and hpm)).of_iff fun τ hτ ↦
              ⟨fun ⟨_, _, hr, hp⟩ ↦ hr ▸ hp,
               fun hp ↦ ⟨restrict (τ 0) (τ 3),
                 subset_mem_heredCardLtIn_of_mem hθM hθReg.1
                   (restrict_mem ((mem_heredCardLtIn hθM hθReg.1).mp (hτ 0)).1
                     ((mem_heredCardLtIn hθM hθReg.1).mp (hτ 3)).1)
                   (hτ 0) (fun _ hz ↦ (mem_restrict.mp hz).1), rfl, hp⟩⟩
          exact (HThetaFormula.ex (HThetaFormula.ex (hpair_d.and hrm_d))).of_iff fun _ _ ↦ Iff.rfl
        have hdef_D' : Definable1 s.middle.carrier (fun p ↦
            ∃ a u, p = ZFSet.pair a u ∧ ZFSet.pair a (restrict u δ) ∈ D) := by
          have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
          have _ := (S.iters n).mem
          have hd : Definable1 s.middle.carrier (fun p ↦
              ∃ a ∈ s.middle.carrier, ∃ u ∈ s.middle.carrier, p = ZFSet.pair a u ∧
                ∃ ur ∈ s.middle.carrier, ur = restrict u δ ∧ ZFSet.pair a ur ∈ D) := by
            zfdef [hres_d]
          exact hd.of_iff fun ρ hρ ↦
            ⟨fun ⟨a, _, u, _, heq, _, _, hre, hD⟩ ↦ ⟨a, u, heq, hre ▸ hD⟩,
             fun ⟨a, u, heq, hD⟩ ↦ by
              have hpr : ZFSet.pair a u ∈ s.middle.carrier := by rw [← heq]; exact hρ 0
              have haM := TransitiveModel.trans (TransitiveModel.trans hpr
                (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
              have huM := TransitiveModel.trans (TransitiveModel.trans hpr
                (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              exact ⟨a, haM, u, huM, heq, _, restrict_mem huM (S.iters n).mem, rfl, hD⟩⟩
        have hdl : ∀ z ∈ ([δ, D] : List ZFSet.{u}), z ∈ gm.middleSubmodel := fun z hz ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption
        exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl (hiterP'N n) hfm hdef_D'
          [δ, D] hdl (fun p hp ↦ by
            have hpH := hH _ (hEl.1 (hiterP'N n)) hp
            dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]
            constructor
            · rintro ⟨a, _, u, _, heq, hD⟩; exact ⟨a, u, heq, hD⟩
            · rintro ⟨a, u, heq, hD⟩
              have hprH : ZFSet.pair a u ∈ heredCardLtIn s.middle.carrier θ := by
                rw [← heq]; exact hpH
              exact ⟨a, hH _ (hH _ hprH (ZFSet.mem_pair.mpr (.inl rfl)))
                (ZFSet.mem_singleton.mpr rfl),
               u, hH _ (hH _ hprH (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), heq, hD⟩)
      have hD'_den : (S'.iters n).poset.IsDense D' := fun p hp ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        have hur := restrict_lt_mem_pool_br hu (S.iters n).mem
        obtain ⟨q, hqD, hqle⟩ := hDd _ (ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩)
        obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hqle.mem_left
        by_cases hδu : δ ∈ dom u
        · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          have hpt := pairTest_refl_borel tbl htest_iff hb hv heu
          have hle1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ
            (fun _ hl ↦ books_eq_lt_borel hres n hl) hb hv ha hu heu hqle (fun _ ↦ hpt)
          have hmem1 : ZFSet.pair b (insert (ZFSet.pair δ (apply u δ)) v) ∈
              (S'.iters n).poset.P :=
            ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr
              (PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hv) heu)⟩
          have hres1 : restrict (insert (ZFSet.pair δ (apply u δ)) v) δ = v :=
            ZFSet.ext fun z ↦ ⟨fun hz ↦ by
              rcases ZFSet.mem_insert_iff.mp (mem_restrict.mp hz).1 with rfl | hzv
              · exact (ZFSet.mem_irrefl δ (pair_mem_restrict.mp hz).2).elim
              · exact hzv,
            fun hzv ↦ by
              obtain ⟨r, w, rfl⟩ := (mem_pool.mp hv).fn.1 z hzv
              exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzv,
                (mem_pool.mp hv).bound (mem_dom.mpr ⟨w, hzv⟩)⟩⟩
          exact ⟨_, ZFSet.mem_sep.mpr ⟨hmem1, b, _, rfl, hres1.symm ▸ hqD⟩, hle1⟩
        · have hle0 : (S.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair a u) := by
            rwa [restrict_self_pool_br (mem_pool_of_not_dom_br hu hδu)] at hqle
          have hv' : v ∈ s.base.pool (insert δ δ) :=
            mem_pool.mpr ((mem_pool.mp hv).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
          have hle1 := (le_of_not_dom_borel hres hb hv ha hu hδu).mpr
            (by rwa [restrict_self_pool_br (mem_pool_of_not_dom_br hu hδu)])
          exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hv'⟩, b, v, rfl,
            (restrict_self_pool_br hv).symm ▸ hqD⟩, hle1⟩
      obtain ⟨p, hpG', hpD'⟩ := hGx'.meets_dense D' hD'_N hD'_den
      obtain ⟨hpP', a, u, rfl, haD⟩ := ZFSet.mem_sep.mp hpD'
      have ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP'
      have hur := restrict_lt_mem_pool_br hu (S.iters n).mem
      have ⟨haN, huN⟩ := pair_mem_N_coords_br mp (hGx'.subset _ hpG').2
      have hresP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
      have hresN : ZFSet.pair a (restrict u δ) ∈ gm.middleSubmodel :=
        elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
          (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
      exact ⟨_, ⟨hresP, hGx'.upward hpG' (hsub_P hresP) hresN
        (le_res_self_borel (S := S) (S' := S') hpP')⟩, haD⟩
  have hbase : MatchesBase S n gm.middleSubmodel x G_x := fun a haP haN ↦
    (⟨fun h ↦ h.2, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨haP, mem_pool.mpr (s.base.empty_valid _)⟩, h⟩⟩ : ZFSet.pair a ∅ ∈ G_x ↔ _).trans
      (hbase' a haP haN)
  have hext : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x := fun p hpP hpN ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
    have hu' : u ∈ s.base.pool (insert δ δ) :=
      mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    have hpP' : ZFSet.pair a u ∈ (S'.iters 0).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu'⟩
    obtain ⟨a', u', he1, he2, hdom_e⟩ := hemb_fst 0 n a ha u hu' hpP'
    have hnd : δ ∉ dom u := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hu).bound h)
    have hnd' : δ ∉ dom u' := fun h ↦ hnd (hdom_e.mp h)
    rw [restrict_self_pool_br hu] at he2
    have hmem_e : ZFSet.pair a' u' ∈ (S'.iters n).poset.P := by
      have h : apply (S'.emb 0 n).fn (ZFSet.pair a u) ∈ (S'.iters (0 + n)).poset.P :=
        (S'.emb 0 n).apply_mem_P hpP'
      simpa only [he1, Nat.zero_add] using h
    obtain ⟨ha', hu'n⟩ := ZFSet.pair_mem_prod.mp hmem_e
    constructor
    · rintro ⟨_, hpG'⟩
      obtain ⟨r, hrG', hrle⟩ := (hext' _ hpP' hpN).mp hpG'
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hGx'.subset r hrG').1
      have hvr := restrict_lt_mem_pool_br hv (S.iters n).mem
      have hr_resP : ZFSet.pair b (restrict v δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, hvr⟩
      have ⟨hbN, hvN⟩ := pair_mem_N_coords_br mp (hGx'.subset _ hrG').2
      have hr_resN : ZFSet.pair b (restrict v δ) ∈ gm.middleSubmodel :=
        elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN
          (elemSubmodel_restrict_mem_h hθM hθReg hEl hvN hδN)
      have hr_resG' : ZFSet.pair b (restrict v δ) ∈ G_x' :=
        hGx'.upward hrG' (hsub_P hr_resP) hr_resN
          (le_res_self_borel (S := S) (S' := S') (hGx'.subset _ hrG').1)
      have hle_r := pair_le_res_borel hres (he1 ▸ hrle)
      rw [he2] at hle_r
      exact ⟨ZFSet.pair b (restrict v δ), ⟨hr_resP, hr_resG'⟩, hle_r⟩
    · rintro ⟨r, hrG, hrle⟩
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hrG.1
      have hle' : (S'.iters n).poset.Le (ZFSet.pair b v)
          (apply (S'.emb 0 n).fn (ZFSet.pair a u)) := by
        rw [he1]
        have hrle' : (S.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair a' (restrict u' δ)) := by
          simpa only [he2, Nat.zero_add] using hrle
        exact (le_of_not_dom_borel hres hb hv ha' hu'n hnd').mpr hrle'
      exact ⟨hpP, (hext' _ hpP' hpN).mpr ⟨ZFSet.pair b v, hrG.2,
        by simpa only [Nat.zero_add] using hle'⟩⟩
  exact ⟨hGx_gen, hbase, hext⟩

/-- For any ccc poset `P` and `N ≺ H(θ)^M` containing `P.P, P.le, P.one`,
`genericSubmodel P N G ∩ H(θ)^M = N`. -/
theorem genericSubmodel_inter_HTheta {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hccc : HasCCC M.carrier P)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (h1N : P.one ∈ N)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {w : ZFSet.{u}}
    (hwH : w ∈ heredCardLtIn M.carrier θ) (hwN0 : w ∈ genericSubmodel P N G) :
    w ∈ N := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨τ, hτN, hτis, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hwN0
  have hτM : τ ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτN)).1
  have hwM : val G τ ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hwH).1
  have hGN := elem_generic_inter hθM hθReg h1θ hEl hccc hPN hLeN h1N hG
  obtain ⟨φe, hφe⟩ := exists_formula_forcesEq_H (M := M.carrier)
  obtain ⟨φc, hφc⟩ := exists_formula_check_H (M := M.carrier)
  -- `ψ(p, v, P.P, P.le, P.one, τ)` says `ForcesEq P p τ (check P.one v)`.
  let ψ : ZFFormula :=
    .ex (.and (φc.reindex fun | 0 => 5 | 1 => 2 | _ => 0)
              (φe.reindex fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 6 | _ => 0))
  have hψ : ∀ p v, p ∈ heredCardLtIn M.carrier θ → v ∈ heredCardLtIn M.carrier θ →
      (Realize { z | z ∈ heredCardLtIn M.carrier θ } ψ
        (envCons p (envCons v (envCons P.P (envCons P.le (envCons P.one (fun _ ↦ τ)))))) ↔
       ForcesEq P p τ (check P.one v)) := fun p v hp hv ↦ by
    simp only [ψ, realize_ex, realize_and, realize_reindex, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨cv, hcv, hc, he⟩
      have hce : cv = check P.one v :=
        (hφc hθM hθReg hωθ (hEl.1 h1N) hv hcv
          (envCons cv (envCons p (envCons v (envCons P.P (envCons P.le
            (envCons P.one (fun _ ↦ τ)))))) ∘ fun | 0 => 5 | 1 => 2 | _ => 0) rfl rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ <;>
            simp [envCons_zero, envCons_succ, hEl.1 h1N, hv, hcv])).mp hc
      exact hce ▸ (hφe hθM hθReg hωθ P (hEl.1 hPN) (hEl.1 hLeN) hp (hEl.1 hτN) hcv
        (envCons cv (envCons p (envCons v (envCons P.P (envCons P.le
          (envCons P.one (fun _ ↦ τ)))))) ∘
          fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 6 | _ => 0)
        rfl rfl rfl rfl rfl (fun i ↦ by
          rcases i with _ | _ | _ | _ | _ <;>
            simp [envCons_zero, envCons_succ, hEl.1 hPN, hEl.1 hLeN, hp, hEl.1 hτN, hcv])).mp he
    · intro hf
      have hcv := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) hv
      exact ⟨check P.one v, hcv,
        (hφc hθM hθReg hωθ (hEl.1 h1N) hv hcv
          (envCons (check P.one v) (envCons p (envCons v (envCons P.P (envCons P.le
            (envCons P.one (fun _ ↦ τ)))))) ∘ fun | 0 => 5 | 1 => 2 | _ => 0) rfl rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ <;>
            simp [envCons_zero, envCons_succ, hEl.1 h1N, hv, hcv])).mpr rfl,
        (hφe hθM hθReg hωθ P (hEl.1 hPN) (hEl.1 hLeN) hp (hEl.1 hτN) hcv
          (envCons (check P.one v) (envCons p (envCons v (envCons P.P (envCons P.le
            (envCons P.one (fun _ ↦ τ)))))) ∘
            fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 6 | _ => 0)
          rfl rfl rfl rfl rfl (fun i ↦ by
            rcases i with _ | _ | _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hEl.1 hPN, hEl.1 hLeN, hp, hEl.1 hτN, hcv])).mpr
          hf⟩
  let D := ZFSet.sep (fun p ↦ (∃ v ∈ heredCardLtIn M.carrier θ, ForcesEq P p τ (check P.one v)) ∨
    ∀ q ∈ P.P, P.Le q p → ∀ v ∈ heredCardLtIn M.carrier θ, ¬ ForcesEq P q τ (check P.one v)) P.P
  have hDm : D ∈ M.carrier := by
    have _ := P.P_mem; have _ := hτM
    have _ : heredCardLtIn M.carrier θ ∈ M.carrier := heredCardLtIn_mem hθM
    have hf := definable3_forcesEq P
    have hck := definable2_check (M := M.carrier) P.one_mem
    have hle := CapturePatterns.le_def P
    have hd : Definable1 M.carrier fun p ↦
        (∃ v ∈ heredCardLtIn M.carrier θ, ∃ cv ∈ M.carrier, cv = check P.one v ∧
          ForcesEq P p τ cv) ∨
        ∀ q ∈ P.P, P.Le q p → ∀ v ∈ heredCardLtIn M.carrier θ,
          ∀ cv ∈ M.carrier, cv = check P.one v → ¬ ForcesEq P q τ cv := by zfdef [hf, hck, hle]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ by
      refine or_congr (exists_congr fun v ↦ and_congr_right fun hv ↦
        ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
         fun h ↦ ⟨_, check_mem P.one_mem ((mem_heredCardLtIn hθM hθReg.1).mp hv).1, rfl, h⟩⟩)
        (forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦ forall₂_congr fun v hv ↦
          ⟨fun h hf ↦ h _ (check_mem P.one_mem ((mem_heredCardLtIn hθM hθReg.1).mp hv).1) rfl hf,
           fun h _ _ he hf ↦ h (he ▸ hf)⟩)) P.P_mem
  have hDN : D ∈ N := by
    have hDH : D ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDm (hEl.1 hPN) ZFSet.sep_subset
    -- `φD(p, P.P, P.le, P.one, τ)` encodes membership in `D` inside `H(θ)^M`.
    have hpm_ht : HThetaFormula M.carrier θ fun σ ↦ ZFSet.pair (σ 0) (σ 1) ∈ σ 3 := by
      htheta_auto
    obtain ⟨φpm, hφpm⟩ := hpm_ht
    let φD : ZFFormula :=
      .or (.ex (ψ.reindex fun | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5))
          (.all (.imp (.mem 0 2)
            (.imp φpm
              (.all (.not (ψ.reindex fun
                | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6))))))
    have hρN : ∀ i, envCons P.P (envCons P.le (envCons P.one (fun _ ↦ τ))) i ∈ N := fun i ↦ by
      rcases i with _ | _ | _ | _ <;> assumption
    exact elemSubmodel_sep_mem hEl hH (φ := φD) hρN hPN hDH ZFSet.sep_subset fun p hp ↦ by
      have hpH := hH _ (hEl.1 hPN) hp
      simp only [φD, realize_or, realize_ex, realize_all, realize_imp, realize_mem, realize_not,
        realize_reindex, Set.mem_ofPred_eq, envCons_zero, envCons_succ]
      have h1 : ∀ v ∈ heredCardLtIn M.carrier θ,
          Realize { z | z ∈ heredCardLtIn M.carrier θ } ψ
            (envCons p (envCons v (envCons P.P (envCons P.le (envCons P.one (fun _ ↦ τ)))))) ↔
          ForcesEq P p τ (check P.one v) := fun v hv ↦ hψ p v hpH hv
      refine (ZFSet.mem_sep.trans (and_iff_right hp)).trans (or_congr
        (exists_congr fun v ↦ and_congr_right fun hv ↦ by
          have hfe : (envCons v (envCons p (envCons P.P (envCons P.le
              (envCons P.one (fun _ ↦ τ))))) ∘
              fun | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5) =
            envCons p (envCons v (envCons P.P (envCons P.le (envCons P.one (fun _ ↦ τ))))) :=
            funext fun i ↦ by
              rcases i with _ | _ | _ | _ | n <;> simp [envCons_zero, envCons_succ]
              cases n <;> rfl
          rw [hfe]; exact (h1 v hv).symm)
        (forall_congr' fun q ↦ by
          have hq_iff : ∀ hq : q ∈ P.P,
              (Realize { z | z ∈ heredCardLtIn M.carrier θ } φpm
                (envCons q (envCons p (envCons P.P (envCons P.le
                  (envCons P.one (fun _ ↦ τ)))))) ↔ P.Le q p) := fun hq ↦
            hφpm _ (fun i ↦ by
              have hqH := hH _ (hEl.1 hPN) hq
              rcases i with _ | _ | _ | _ | n <;>
                simp [envCons_zero, envCons_succ, hqH, hpH, hEl.1 hPN, hEl.1 hLeN]
              cases n <;> simp [envCons_zero, envCons_succ, hEl.1 h1N, hEl.1 hτN])
          have h2 : ∀ hq : q ∈ P.P, ∀ v ∈ heredCardLtIn M.carrier θ,
              Realize { z | z ∈ heredCardLtIn M.carrier θ } ψ
                (envCons v (envCons q (envCons p (envCons P.P (envCons P.le
                  (envCons P.one (fun _ ↦ τ)))))) ∘
                  fun | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6) ↔
              ForcesEq P q τ (check P.one v) := fun hq v hv ↦ by
            have hqH := hH _ (hEl.1 hPN) hq
            have hfe : (envCons v (envCons q (envCons p (envCons P.P (envCons P.le
                (envCons P.one (fun _ ↦ τ)))))) ∘
                fun | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6) =
              envCons q (envCons v (envCons P.P (envCons P.le (envCons P.one (fun _ ↦ τ))))) :=
              funext fun i ↦ by
                rcases i with _ | _ | _ | _ | n <;> simp [envCons_zero, envCons_succ]
                cases n <;> rfl
            rw [hfe]; exact hψ q v hqH hv
          constructor
          · intro h hqH hq hpr v hv hfe
            exact h hq ((hq_iff hq).mp hpr) v hv ((h2 hq v hv).mp hfe)
          · intro h hq hle v hv hfe
            have hqH := hH _ (hEl.1 hPN) hq
            exact h hqH hq ((hq_iff hq).mpr hle) v hv ((h2 hq v hv).mpr hfe)))
  have hDd : P.IsDense D := fun p hp ↦ by
    by_cases hc : ∃ q ∈ P.P, P.Le q p ∧ ∃ v ∈ heredCardLtIn M.carrier θ,
        ForcesEq P q τ (check P.one v)
    · obtain ⟨q, hqP, hqp, hv⟩ := hc
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, .inl hv⟩, hqp⟩
    · push Not at hc
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hc⟩, P.le_refl p hp⟩
  obtain ⟨p, hpGN, hpD⟩ := hGN.meets_dense D hDN hDd
  rcases (ZFSet.mem_sep.mp hpD).2 with hex | hno
  · let f_idx : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5
    have hcomp_eq : ∀ v,
        envCons v (envCons p (envCons P.P (envCons P.le (envCons P.one (fun _ ↦ τ))))) ∘ f_idx =
        envCons p (envCons v (envCons P.P (envCons P.le (envCons P.one (fun _ ↦ τ))))) :=
      fun v ↦ funext fun i ↦ by
        rcases i with _ | _ | _ | _ | n <;> simp [f_idx, envCons_zero, envCons_succ]
        cases n <;> rfl
    have hρpN : ∀ i, envCons p (envCons P.P (envCons P.le (envCons P.one (fun _ ↦ τ)))) i ∈ N :=
      fun i ↦ by
        rcases i with _ | _ | _ | _ | _ <;>
          simp [envCons_zero, envCons_succ, hpGN.2, hPN, hLeN, h1N, hτN]
    obtain ⟨v, hvN, hvR⟩ := elemSubmodel_witness hEl (φ := ψ.reindex f_idx) hρpN
      (by obtain ⟨v, hvH, hvF⟩ := hex
          exact ⟨v, hvH, by
            rw [realize_reindex, hcomp_eq v]
            exact (hψ p v (hEl.1 hpGN.2) hvH).mpr hvF⟩)
    rw [realize_reindex, hcomp_eq v] at hvR
    have hvF := (hψ p v (hEl.1 hpGN.2) (hEl.1 hvN)).mp hvR
    have hvM : v ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hvN)).1
    have hveq : val G τ = v := by
      have := (truth_eq hG hτM (check_mem P.one_mem hvM) hτis
        (isName_check P.one_mem_P v)).mpr ⟨p, hpGN.1, hvF⟩
      rwa [val_check hG.one_mem] at this
    exact hveq ▸ hvN
  · obtain ⟨r, hrG, hr⟩ := (truth_eq hG hτM (check_mem P.one_mem hwM) hτis
      (isName_check P.one_mem_P (val G τ))).mp (by rw [val_check hG.one_mem])
    obtain ⟨w, hwG, hwp, hwr⟩ := hG.directed hpGN.1 hrG
    exact (hno w (hG.subset hwG) hwp (val G τ) hwH (hr.mono hwr)).elim

/-- `genericSubmodel P₀ N G₀ ⊆ genericSubmodel P₀' N G₀'` for a Case 2 step. -/
theorem genericSubmodel_borel_sub {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {N : ZFSet.{u}} {G₀' : Set ZFSet.{u}}
    (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    (hG₀ : IsGeneric (S.iters 0).poset { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }) :
    genericSubmodel (S.iters 0).poset N { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' } ⊆
      genericSubmodel (S'.iters 0).poset N G₀' := by
  let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
  have hsub_P : (S.iters 0).poset.P ⊆ (S'.iters 0).poset.P := fun p hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono
      fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩
  have his_mono : ∀ {σ}, IsName (S.iters 0).poset.P σ → IsName (S'.iters 0).poset.P σ := by
    intro σ
    induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
    | ind _ ih =>
      intro hσ
      refine isName_iff.mpr fun z hz ↦ ?_
      obtain ⟨π, p, rfl, hp, hπ⟩ := isName_iff.mp hσ z hz
      exact ⟨π, p, rfl, hsub_P hp, ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hz⟩)) rfl hπ⟩
  have hval_eq : ∀ {σ}, IsName (S.iters 0).poset.P σ → val G₀ σ = val G₀' σ := by
    intro σ
    induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
    | ind _ ih =>
      intro hσ
      refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
      · obtain ⟨π, p, hπp, hpG, rfl⟩ := Forcing.mem_val.mp hz
        obtain ⟨_, _, he, _, hπ⟩ := isName_iff.mp hσ (ZFSet.pair π p) hπp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact Forcing.mem_val.mpr ⟨π, p, hπp, hpG.2,
          (ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hπp⟩)) rfl hπ).symm⟩
      · obtain ⟨π, p, hπp, hpG', rfl⟩ := Forcing.mem_val.mp hz
        obtain ⟨_, _, he, hpP, hπ⟩ := isName_iff.mp hσ (ZFSet.pair π p) hπp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact Forcing.mem_val.mpr ⟨π, p, hπp, ⟨hpP, hpG'⟩,
          ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hπp⟩)) rfl hπ⟩
  intro w hw
  obtain ⟨σ, hσN, hσis, rfl⟩ := (mem_genericSubmodel_iff (S.iters 0).poset hG₀.one_mem).mp hw
  exact (mem_genericSubmodel_iff (S'.iters 0).poset hG₀'.one_mem).mpr
    ⟨σ, hσN, his_mono hσis, (hval_eq hσis).symm⟩

/-- `IndGenAt` across a Case 2 Borel-cone step, keeping `V₀' = V₀`. -/
theorem indGenAt_borel_step {S' : RemapStageData s c P_tag (insert δ δ)}
    {params' : ZFSet.{u}} {gm : GoodCutModel s θ} (mp' : ModelParams S' params' gm)
    (R' : TowerRO S')
    (hpow_P0' : powersetIn s.middle.carrier (S'.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmb0N' : ∀ n, (S'.emb 0 n).fn ∈ gm.middleSubmodel)
    (hemb_appN' : ∀ n, ∀ p ∈ (S'.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb 0 n).fn p ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    (V₀ : ZFSet.{u}) :
    IndGenAt S' gm G₀' hG₀' V₀ :=
  indGenAt_of_towerRO mp' R' hpow_P0' hEmb0N' hemb_appN' hG₀' V₀

/-! ### 2. `exists_cone_cond_code_in_N0`: reading `p ∈ P'_m ∩ N` into `N₀` -/

/-- `val G σ` translated from a `normPoset P`-name in `dom (check ∅ U) × (normPoset P).P`
to a nice `P`-name in `dom (check P.one U) × P.P`. -/
theorem exists_unnorm_nice_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {U τ : ZFSet.{u}} (hUm : U ∈ M.carrier) (hτm : τ ∈ M.carrier)
    (hτ_sub : τ ⊆ ZFSet.prod (dom (check ∅ U)) (normPoset P).P) :
    ∃ τ' ∈ M.carrier,
      τ' = ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ p ∈ P.P,
        z = ZFSet.pair (check P.one u) p ∧
        ZFSet.pair (check ∅ u) (normElem P.one p) ∈ τ) (ZFSet.prod (dom (check P.one U)) P.P) ∧
      τ' ⊆ ZFSet.prod (dom (check P.one U)) P.P ∧
      IsName P.P τ' ∧
      ∀ G, ∀ _hG : IsGeneric P G, val G τ' = val (normFilter P G) τ := by
  let pool := ZFSet.prod (dom (check P.one U)) P.P
  have hpm : pool ∈ M.carrier := prod_mem (dom_mem (check_mem P.one_mem hUm)) P.P_mem
  let τ' := ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ p ∈ P.P,
    z = ZFSet.pair (check P.one u) p ∧
    ZFSet.pair (check ∅ u) (normElem P.one p) ∈ τ) pool
  have hτ'm : τ' ∈ M.carrier := by
    have _ := hUm; have _ := P.P_mem; have _ := hτm
    have hck1 := definable2_check (M := M.carrier) P.one_mem
    have hck0 := definable2_check (M := M.carrier) (empty_mem M.carrier)
    have hne : Definable2 M.carrier fun y p ↦ y = normElem P.one p := by
      have _ := P.one_mem
      have hd : Definable2 M.carrier fun y p ↦
          (p = P.one ∧ y = ∅) ∨ (p ≠ P.one ∧ ∀ w ∈ M.carrier, w ∈ y ↔ w = p) := by zfdef
      exact hd.of_iff fun ρ hρ ↦ by
        dsimp only [normElem]; split_ifs with hp
        · simp [hp]
        · simp only [hp, false_and, false_or, ne_eq, not_false_eq_true, true_and]
          exact ⟨fun h ↦ ZFSet.ext fun w ↦
            ⟨fun hw ↦ ZFSet.mem_singleton.mpr ((h w (TransitiveModel.trans (hρ 0) hw)).mp hw),
             fun hw ↦ (h w (ZFSet.mem_singleton.mp hw ▸ hρ 1)).mpr (ZFSet.mem_singleton.mp hw)⟩,
           fun h w _ ↦ by rw [h, ZFSet.mem_singleton]⟩
    have hd : Definable1 M.carrier fun z ↦ ∃ u ∈ U, ∃ p ∈ P.P,
        ∃ c1 ∈ M.carrier, c1 = check P.one u ∧
        ∃ c0 ∈ M.carrier, c0 = check ∅ u ∧
        ∃ np ∈ M.carrier, np = normElem P.one p ∧
        z = ZFSet.pair c1 p ∧ ZFSet.pair c0 np ∈ τ := by zfdef [hck1, hck0, hne]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
      exists_congr fun u ↦ and_congr_right fun hu ↦
      exists_congr fun p ↦ and_congr_right fun hp ↦ by
        have huM := TransitiveModel.trans hUm hu
        have hpM := TransitiveModel.trans P.P_mem hp
        constructor
        · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, he, hm⟩; exact ⟨he, hm⟩
        · rintro ⟨he, hm⟩
          exact ⟨_, check_mem P.one_mem huM, rfl, _, check_mem (empty_mem M.carrier) huM, rfl,
            _, (by dsimp only [normElem]; split_ifs
                   · exact empty_mem _
                   · exact singleton_mem hpM),
            rfl, he, hm⟩) hpm
  have hτ'is : IsName P.P τ' := isName_iff.mpr fun z hz ↦ by
    obtain ⟨_, u, _, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨check P.one u, p, rfl, hp, isName_check P.one_mem_P u⟩
  refine ⟨τ', hτ'm, rfl, ZFSet.sep_subset, hτ'is, fun G hG ↦ ZFSet.ext fun w ↦ ?_⟩
  constructor
  · intro hw
    obtain ⟨c', p, hcp, hpG, rfl⟩ := Forcing.mem_val.mp hw
    obtain ⟨_, u, _, _, _, he, hm⟩ := ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hG.one_mem]
    have h1 : val (normFilter P G) (check ∅ u) = u :=
      val_check (⟨P.one, hG.one_mem, by simp [normElem]⟩ : (∅ : ZFSet.{u}) ∈ normFilter P G) u
    exact Forcing.mem_val.mpr ⟨check ∅ u, normElem P.one p, hm, ⟨p, hpG, rfl⟩, h1⟩
  · intro hw
    obtain ⟨c', np, hcp, hnpG, rfl⟩ := Forcing.mem_val.mp hw
    obtain ⟨hc', _⟩ := ZFSet.pair_mem_prod.mp (hτ_sub hcp)
    obtain ⟨_, hx⟩ := mem_dom.mp hc'
    obtain ⟨u, hu, he⟩ := mem_check.mp hx
    have hc'eq : c' = check ∅ u := (ZFSet.pair_inj.mp he).1
    obtain ⟨p, hpG, rfl⟩ := hnpG
    have h1 : val (normFilter P G) (check ∅ u) = u :=
      val_check (⟨P.one, hG.one_mem, by simp [normElem]⟩ : (∅ : ZFSet.{u}) ∈ normFilter P G) u
    rw [hc'eq] at hcp ⊢
    exact Forcing.mem_val.mpr ⟨check P.one u, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨P.one, mem_check.mpr ⟨u, hu, rfl⟩⟩,
        hG.subset hpG⟩, u, hu, p, hG.subset hpG, rfl, hcp⟩,
      hpG, (val_check hG.one_mem u).trans
        (val_check (⟨P.one, hG.one_mem, by simp [normElem]⟩ : (∅ : ZFSet.{u}) ∈ normFilter P G)
          u).symm⟩

/-- `N`-elementarity version of `exists_unnorm_nice_name`. -/
theorem unnorm_nice_name_mem_N {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N U τ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (h1N : P.one ∈ N) (hUN : U ∈ N) (hτN : τ ∈ N)
    (hτ_sub : τ ⊆ ZFSet.prod (dom (check ∅ U)) (normPoset P).P) :
    ∃ τ' ∈ N, τ' ⊆ ZFSet.prod (dom (check P.one U)) P.P ∧
      IsName P.P τ' ∧
      ∀ G, ∀ _hG : IsGeneric P G, val G τ' = val (normFilter P G) τ := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hUm : U ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hUN)).1
  have hτm : τ ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτN)).1
  obtain ⟨τ', hτ'm, hτ_eq_sep, hτ'sub, hτ'is, hτ'eq⟩ := exists_unnorm_nice_name hUm hτm hτ_sub
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨U, hUN⟩
  have hck1N : check P.one U ∈ N := check_mem_N hθM hθReg hωθ hEl h1N hUN
  have hdomN : dom (check P.one U) ∈ N := by
    have hR : HThetaFormula M.carrier θ fun ρ ↦
        (∀ x ∈ ρ 0, ∃ y ∈ heredCardLtIn M.carrier θ, ZFSet.pair x y ∈ ρ 1) ∧
        (∀ p ∈ ρ 1, ∃ x ∈ ρ 0, ∃ y ∈ heredCardLtIn M.carrier θ, p = ZFSet.pair x y) := by
      htheta_auto
    exact (elem_witness_of_HTheta hθM hθReg hωθ hEl hR (l := [check P.one U])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rw [hz]; exact hck1N)
      ⟨∅, h0N⟩
      ⟨dom (check P.one U), dom_mem_heredCardLtIn_h hθM hθReg.1 (hEl.1 hck1N),
        fun x hx ↦ by
          obtain ⟨y, hp⟩ := mem_dom.mp hx
          exact ⟨y, hH _ (hH _ (hH _ (hEl.1 hck1N) hp) (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hp⟩,
        fun p hp ↦ by
          obtain ⟨x, _, he⟩ := mem_check.mp hp
          exact ⟨check P.one x, mem_dom.mpr ⟨P.one, he ▸ hp⟩, P.one, hEl.1 h1N, he⟩⟩).elim
      fun w ⟨hwN, ha, hb⟩ ↦ by
        have he : w = dom (check P.one U) := ZFSet.ext fun x ↦
          ⟨fun hx ↦ let ⟨y, _, hp⟩ := ha x hx; mem_dom.mpr ⟨y, hp⟩,
           fun hx ↦ by
            obtain ⟨y, hp⟩ := mem_dom.mp hx
            obtain ⟨x', hx', _, _, he⟩ := hb (ZFSet.pair x y) hp
            exact (ZFSet.pair_inj.mp he).1 ▸ hx'⟩
        exact he ▸ hwN
  have hpoolN : ZFSet.prod (dom (check P.one U)) P.P ∈ N := by
    have hR : HThetaFormula M.carrier θ fun ρ ↦
        (∀ z ∈ ρ 0, ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, z = ZFSet.pair x y) ∧
        (∀ x ∈ ρ 1, ∀ y ∈ ρ 2, ZFSet.pair x y ∈ ρ 0) := by htheta_auto
    exact (elem_witness_of_HTheta hθM hθReg hωθ hEl hR (l := [dom (check P.one U), P.P])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
      ⟨∅, h0N⟩
      ⟨ZFSet.prod (dom (check P.one U)) P.P,
        prod_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hdomN) (hEl.1 hPN),
        fun z hz ↦ let ⟨x, hx, y, hy, he⟩ := ZFSet.mem_prod.mp hz; ⟨x, hx, y, hy, he⟩,
        fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩).elim
      fun w ⟨hwN, ha, hb⟩ ↦ by
        have he : w = ZFSet.prod (dom (check P.one U)) P.P := ZFSet.ext fun z ↦
          ⟨fun hz ↦ let ⟨x, hx, y, hy, he⟩ := ha z hz; he ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
           fun hz ↦ let ⟨x, hx, y, hy, he⟩ := ZFSet.mem_prod.mp hz; he ▸ hb x hx y hy⟩
        exact he ▸ hwN
  obtain ⟨φc, hφc⟩ := exists_formula_check_H (M := M.carrier)
  have hne_ht : HThetaFormula M.carrier θ fun ρ ↦
      (ρ 2 = ρ 1 ∧ ρ 0 = ρ 3) ∨ (ρ 2 ≠ ρ 1 ∧ ρ 0 = {ρ 2}) := by htheta_auto
  obtain ⟨φn, hφn⟩ := hne_ht
  have hpr_ht : HThetaFormula M.carrier θ fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2) := by htheta_auto
  have hpm_ht : HThetaFormula M.carrier θ fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 := by htheta_auto
  obtain ⟨φpr, hφpr⟩ := hpr_ht
  obtain ⟨φpm, hφpm⟩ := hpm_ht
  -- Formula `φD(z, U, P.P, P.one, ∅, τ)` asserting `z ∈ τ'`.
  let φD : ZFFormula :=
    .ex (.and (.mem 0 2) (.ex (.and (.mem 0 4)
      (.ex (.and (φc.reindex fun | 0 => 6 | 1 => 2 | _ => 0)
        (.ex (.and (φc.reindex fun | 0 => 8 | 1 => 3 | _ => 0)
          (.ex (.and (φn.reindex fun | 0 => 0 | 1 => 8 | 2 => 3 | _ => 9)
            (.and (φpr.reindex fun | 0 => 5 | 1 => 2 | _ => 3)
                  (φpm.reindex fun | 0 => 1 | 1 => 0 | _ => 10)))))))))))
  have hτ'N : τ' ∈ N := by
    have hτ'H : τ' ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hτ'm (hEl.1 hpoolN) hτ'sub
    have hρN : ∀ i, envCons U (envCons P.P (envCons P.one (envCons ∅ (fun _ ↦ τ)))) i ∈ N :=
      fun i ↦ by rcases i with _ | _ | _ | _ | _ <;> simp [envCons_zero, envCons_succ,
        hUN, hPN, h1N, h0N, hτN]
    exact elemSubmodel_sep_mem hEl hH (φ := φD) hρN hpoolN hτ'H hτ'sub fun z hz ↦ by
      have hzH := hH _ (hEl.1 hpoolN) hz
      rw [hτ_eq_sep, ZFSet.mem_sep, and_iff_right hz]
      simp only [φD, realize_ex, realize_and, realize_mem, realize_reindex, Set.mem_ofPred_eq,
        envCons_zero, envCons_succ]
      refine exists_congr fun u ↦ ?_
      constructor
      · rintro ⟨hu, p, hp, he, hm⟩
        have huH := hH _ (hEl.1 hUN) hu
        have hpH := hH _ (hEl.1 hPN) hp
        have hc1H := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) huH
        have hc0H := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h0N) huH
        have hnpH : normElem P.one p ∈ heredCardLtIn M.carrier θ := by
          dsimp only [normElem]; split_ifs
          · exact hEl.1 h0N
          · exact singleton_mem_heredCardLtIn hθM hθReg hωθ hpH
        refine ⟨huH, hu, p, hpH, hp, check P.one u, hc1H, ?_, check ∅ u, hc0H, ?_,
          normElem P.one p, hnpH, ?_, ?_, ?_⟩
        · exact (hφc hθM hθReg hωθ (hEl.1 h1N) huH hc1H _ rfl rfl rfl
            (fun i ↦ by rcases i with _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hEl.1 h1N, huH, hc1H])).mpr rfl
        · exact (hφc hθM hθReg hωθ (hEl.1 h0N) huH hc0H _ rfl rfl rfl
            (fun i ↦ by rcases i with _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hEl.1 h0N, huH, hc0H])).mpr rfl
        · exact (hφn _ (fun i ↦ by
            rcases i with _ | _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hnpH, hEl.1 h1N, hpH, hEl.1 h0N])).mpr
            (by dsimp only [normElem]; split_ifs with h <;> simp [h])
        · exact (hφpr _ (fun i ↦ by
            rcases i with _ | _ | _ <;> simp [envCons_zero, envCons_succ, hzH, hc1H, hpH])).mpr he
        · exact (hφpm _ (fun i ↦ by
            rcases i with _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hc0H, hnpH, hEl.1 hτN])).mpr hm
      · rintro ⟨huH, hu, p, hpH, hp, c1, hc1H, hfc1, c0, hc0H, hfc0, np, hnpH, hfnp, hfpr, hfpm⟩
        have hc1e : c1 = check P.one u := (hφc hθM hθReg hωθ (hEl.1 h1N) huH hc1H _ rfl rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ <;>
            simp [envCons_zero, envCons_succ, hEl.1 h1N, huH, hc1H])).mp hfc1
        have hc0e : c0 = check ∅ u := (hφc hθM hθReg hωθ (hEl.1 h0N) huH hc0H _ rfl rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ <;>
            simp [envCons_zero, envCons_succ, hEl.1 h0N, huH, hc0H])).mp hfc0
        have hnpe : np = normElem P.one p := by
          have := (hφn _ (fun i ↦ by
            rcases i with _ | _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hnpH, hEl.1 h1N, hpH, hEl.1 h0N])).mp hfnp
          dsimp only [normElem]; split_ifs with h
          · exact this.elim (·.2) (fun hn ↦ (hn.1 h).elim)
          · exact this.elim (fun he ↦ (h he.1).elim) (·.2)
        have hze : z = ZFSet.pair c1 p := (hφpr _ (fun i ↦ by
          rcases i with _ | _ | _ <;> simp [envCons_zero, envCons_succ, hzH, hc1H, hpH])).mp hfpr
        have hmem : ZFSet.pair c0 np ∈ τ := (hφpm _ (fun i ↦ by
          rcases i with _ | _ | _ <;>
            simp [envCons_zero, envCons_succ, hc0H, hnpH, hEl.1 hτN])).mp hfpm
        exact ⟨hu, p, hp, hc1e ▸ hze, hc0e ▸ hnpe ▸ hmem⟩
  exact ⟨τ', hτ'N, hτ'sub, hτ'is, hτ'eq⟩

end TopologyByExample.Forcing.CaptureWideModels
