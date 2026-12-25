/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitUncountable
public import TopologyByExample.Forcing.CaptureWideModels.LimitReadAssembly
public import TopologyByExample.Forcing.CaptureWideModels.LimitReadTab
public import TopologyByExample.Forcing.CaptureWideModels.LimitStat2
public import TopologyByExample.Forcing.CaptureWideModels.PosExtCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanMain
public import TopologyByExample.Forcing.CaptureWideModels.IndExtState

/-!
# Countable-cofinality (`cf(δ) = ω`) limit step on `IndExtState`

Provides the `cf(δ) = ω` limit-stage closure theorems on `IndExtState`:

1. `read_tab_limit_cf_omega` and `read_cond_limit_cf_omega`: unconditionally
   derive `TowerRO.read_tab` and `TowerRO.read_cond` at a `cf(δ) = ω` limit
   cut `δ` directly from coherent stage `IndExtState`s along a cofinal
   `seq : ℕ → ZFSet`, using `rawReadTab_of_roReadTab`, `Singular.select_rel`,
   `PairIter.exists_limit_read_table_uncond`, and `roReadTab_of_rawReadTab`.
2. `code_nonpos_false_limit_cf_omega`: derives `TowerRO.code_nonpos_false` via
   `code_nonpos_false_of_witness`.
3. `towerRO_limit_cf_omega`: assembles `TowerRO S` using
   `towerRO_quotient_of_code_laws`, `code_nonpos_false_limit_cf_omega`,
   `read_cond_limit_cf_omega`, and `read_tab_limit_cf_omega`.
4. `hasPosExt_limit_cf_omega`: wraps `PosExtCfOmega.hasPosExt_of_elem_extension`.
5. `sections_limit_cf_omega` and `localizes_limit_cf_omega`: wrap
   `PairIter.sections_cf_omega` and `PairIter.localizes_in_of_stage_family`.
6. `IndExtState.limit_cf_omega`: packages all five fields into
   `IndExtState s c P_tag δ θ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet PartitionForcing

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Unconditional `read_tab` and `read_cond` at `cf(δ) = ω` -/

/-- Finite-prefix padding of a `ZFSet` sequence with `∅`. -/
private def padEmptyC (n : ℕ) (ρ : ℕ → ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  if i < n then ρ i else ∅

/-- Definability of `Forces QP φ (ρ 0) (fun i ↦ padEmptyC (n + 1) ρ (i + 1))`. -/
private theorem definable_forces_padC {W : CTM.{u}} (QP : ForcingPoset W.carrier)
    (φ : ZFFormula) (n : ℕ) :
    DefinablePred W.carrier fun ρ ↦
      Forces QP φ (ρ 0) (fun i ↦ padEmptyC (n + 1) ρ (i + 1)) := by
  obtain ⟨ψ, σ, hσM, hψ⟩ := definable_forces QP φ
  refine ⟨ψ.reindex (fun m ↦ if m % 2 = 0 then
      let k := m / 2
      if k < n + 1 then 2 * k else 2 * 0 + 1
    else 2 * (m / 2 + 1) + 1),
    envCons ∅ σ, fun i ↦ by cases i with | zero => exact empty_mem _ | succ j => exact hσM j,
    fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envCons ∅ σ) ∘
      (fun m ↦ if m % 2 = 0 then
        let k := m / 2
        if k < n + 1 then 2 * k else 2 * 0 + 1
      else 2 * (m / 2 + 1) + 1) = interleave (padEmptyC (n + 1) ρ) σ := by
    funext m
    by_cases hp : m % 2 = 0
    · have hm : m = 2 * (m / 2) := by omega
      have hpad : padEmptyC (n + 1) ρ (m / 2) = if m / 2 < n + 1 then ρ (m / 2) else ∅ := rfl
      have hdiv : 2 * (m / 2) / 2 = m / 2 := by omega
      simp only [Function.comp_apply, hp, ↓reduceIte]
      rw [hm]; simp only [hdiv, interleave_even, hpad]
      by_cases hk : m / 2 < n + 1
      · simp only [hk, ↓reduceIte, interleave_even]
      · simp only [hk, ↓reduceIte, interleave_odd, envCons_zero]
    · have hm : m = 2 * (m / 2) + 1 := by omega
      have hdiv : (2 * (m / 2) + 1) / 2 = m / 2 := by omega
      simp only [Function.comp_apply, hp, ↓reduceIte]
      rw [hm]; simp only [hdiv, interleave_odd, envCons_succ]
  rw [hcomp]
  have hgM : ∀ i, padEmptyC (n + 1) ρ i ∈ W.carrier := fun i ↦ by
    unfold padEmptyC; split_ifs with h
    · exact hρ i
    · exact empty_mem _
  have heq0 : padEmptyC (n + 1) ρ 0 = ρ 0 := by unfold padEmptyC; simp
  simpa [heq0] using hψ (padEmptyC (n + 1) ρ) hgM

/-- Helper: `roProjImage` agrees on a stage cut `seq m` when `S` and `Sm` agree below `seq m`. -/
private theorem stage_roProj_eq_c (S : RemapStageData s c P_tag δ)
    {j : ZFSet.{u}} (Sj : RemapStageData s c P_tag j) (hj : j ∈ δ)
    (hkinds : restrict S.kinds j = restrict Sj.kinds j)
    (hres : ∀ m, restrict (S.books m) j = restrict (Sj.books m) j)
    {n k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀)
    {F₀ : Set ZFSet.{u}} (hF₀ : IsGeneric (S.iters n).poset F₀)
    (hF₀ro : roFilter (S.iters n).poset F₀ = G₀)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁)
    {F₁ : Set ZFSet.{u}} (hF₁ : IsGeneric (S.iters (n + k)).poset F₁)
    (hF₁_eq : roPreFilter (S.iters (n + k)).poset G₁ = F₁)
    (hproj : projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀)
    (hG₁j : IsGeneric (roPoset (Sj.iters (n + k)).poset)
      (roFilter (Sj.iters (n + k)).poset
        ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁)))
    (hF₀j' : IsGeneric (Sj.iters n).poset
      ((S.iters n).projFilter ((S.iters n).stage j hj) F₀))
    (hF₁j' : IsGeneric (Sj.iters (n + k)).poset
      ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁)) :
    projImage (roPoset (Sj.iters n).poset) (roProjGraph (Sj.emb n k))
      (roFilter (Sj.iters (n + k)).poset
        ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁)) =
      roFilter (Sj.iters n).poset ((S.iters n).projFilter ((S.iters n).stage j hj) F₀) := by
  have _ := hG₀
  have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) (Sj.iters n) hj (hres n)
  have hpeq_nk := pair_stage_poset_eq_of_res (S.iters (n + k)) (Sj.iters (n + k)) hj (hres (n + k))
  have hpre_full : (S.emb n k).preimage F₁ = F₀ := by
    have h1 := roProjImage_eq_roFilter_preimage (S.emb n k) hG₁
    rw [hproj] at h1
    have h2 := congrArg (roPreFilter (S.iters n).poset) h1
    have hpre_g := (S.emb n k).preimage_isGeneric hF₁
    rw [hF₁_eq, roPreFilter_roFilter_eq hpre_g, ← hF₀ro, roPreFilter_roFilter_eq hF₀] at h2
    exact h2.symm
  have hpre_j : (Sj.emb n k).preimage
      ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁) =
      (S.iters n).projFilter ((S.iters n).stage j hj) F₀ := by
    have h1 := stage_preimage_eq (S := S) (Sj := Sj) hj hkinds hres n k (G := F₁)
    have hproj_sj : ∀ {x : ZFSet.{u}}, x ∈ (Sj.iters (n + k)).poset.P →
        (x ∈ (S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁ ↔ x ∈ F₁) :=
      fun hx ↦ pair_projFilter_mem_iff (S.iters (n + k)) hF₁ hj (by rw [hpeq_nk]; exact hx)
    have hpre_eq_def : (Sj.emb n k).preimage
        ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁) =
        (Sj.emb n k).preimage { q | q ∈ (Sj.iters (n + k)).poset.P ∧ q ∈ F₁ } := by
      ext p; constructor
      · rintro ⟨hpP, hq⟩
        have hqP : apply (Sj.emb n k).fn p ∈ (Sj.iters (n + k)).poset.P :=
          (Sj.emb n k).apply_mem_P hpP
        exact ⟨hpP, hqP, (hproj_sj hqP).mp (by
          change _ ∈ ((S.iters (n + k)).stage j hj).poset.P ∧ _
          exact ⟨by rw [hpeq_nk]; exact hqP, hq.2⟩)⟩
      · rintro ⟨hpP, hqP, hq⟩
        exact ⟨hpP, ((hproj_sj hqP).mpr hq)⟩
    rw [hpre_eq_def, h1]
    ext p; constructor
    · rintro ⟨hpP, hp_full⟩
      exact (pair_projFilter_mem_iff (S.iters n) hF₀ hj (by rw [hpeq_n]; exact hpP)).mpr
        (hpre_full ▸ hp_full)
    · intro hp
      have hpP : p ∈ (Sj.iters n).poset.P := hF₀j'.subset hp
      exact ⟨hpP, hpre_full.symm ▸
        (pair_projFilter_mem_iff (S.iters n) hF₀ hj (by rw [hpeq_n]; exact hpP)).mp hp⟩
  refine (roProjImage_eq_roFilter_preimage (Sj.emb n k) hG₁j).trans ?_
  have hF₁j_ro : roPreFilter (Sj.iters (n + k)).poset
      (roFilter (Sj.iters (n + k)).poset
        ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁)) =
      (S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁ :=
    roPreFilter_roFilter_eq hF₁j'
  rw [hF₁j_ro, hpre_j]

set_option linter.longDeclaration false in
/-- Helper: pull a raw reading table for any stage `j ∈ δ` (given a `TowerRO` at `j`)
into the full extension `W₀ = s.middle[G₀]` so that it reads every
`q ∈ ((S.iters n).stage j).P`
against any `(S.iters n).poset`-generic `G` projecting to `G₀`. -/
private theorem stage_cond_read_in_W0 (S : RemapStageData s c P_tag δ)
    {j : ZFSet.{u}} (Sj : RemapStageData s c P_tag j) (Rj : TowerRO Sj) (hj : j ∈ δ)
    (hkinds : restrict S.kinds j = restrict Sj.kinds j)
    (hres : ∀ m, restrict (S.books m) j = restrict (Sj.books m) j)
    {n : ℕ} (hn : 0 < n)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    {q : ZFSet.{u}} (hq : q ∈ ((S.iters n).stage j hj).poset.P) :
    ∃ C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
      C ⊆ codeBase (zfNat n) ∧
      (∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
          (zfNat n) C B) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (S.iters n).poset G),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
          (roFilter (S.iters n).poset G) = G₀ →
        (q ∈ G ↔ evalCodeOn (s.middle.extend (S.iters n).poset hG).carrier n C
          (val (roFilter (S.iters n).poset G) (iterZName S n))) := by
  let F₀ := roPreFilter (S.iters 0).poset G₀
  obtain ⟨hF₀, hF₀ro, hCE₀⟩ := roPreFilter_generic hG₀
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) (Sj.iters 0) hj (hres 0)
  have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) (Sj.iters n) hj (hres n)
  let F₀j := (S.iters 0).projFilter ((S.iters 0).stage j hj) F₀
  have hF₀j := (S.iters 0).projFilter_generic ((S.iters 0).stage j hj)
    ((S.iters 0).ord.isTransitive j hj) hF₀
  have hF₀j' : IsGeneric (Sj.iters 0).poset F₀j := hpeq_0 ▸ hF₀j
  let G₀j := roFilter (Sj.iters 0).poset F₀j
  obtain ⟨hG₀j, hCE₀j⟩ := ro_generic_of hF₀j'
  have hqj : q ∈ (Sj.iters n).poset.P := hpeq_n ▸ hq
  let q_ro := roCone (Sj.iters n).poset q
  have hqro_P : q_ro ∈ (roPoset (Sj.iters n).poset).P := roCone_mem_ro hqj
  obtain ⟨C, hCj, hCsub, ⟨Bj, hBjm, hEvj⟩, hiff_j⟩ :=
    Rj.read_cond n hn q_ro hqro_P G₀j hG₀j
  have hsub_0 : (s.middle.extend (roPoset (Sj.iters 0).poset) hG₀j).carrier ⊆
      (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier := by
    rw [← hCE₀, hCE₀j]; exact pair_stage_carrier_sub (S.iters 0) hF₀ hj
  obtain ⟨B₀, hB₀m, hEv₀⟩ := hasEval_cantor_lift hsub_0 hCj hEvj
  refine ⟨C, hsub_0 hCj, hCsub, ⟨B₀, hB₀m, hEv₀⟩, fun G hG hproj ↦ ?_⟩
  let Fj := (S.iters n).projFilter ((S.iters n).stage j hj) G
  have hFj := (S.iters n).projFilter_generic ((S.iters n).stage j hj)
    ((S.iters n).ord.isTransitive j hj) hG
  have hFj' : IsGeneric (Sj.iters n).poset Fj := hpeq_n ▸ hFj
  let Gj := roFilter (Sj.iters n).poset Fj
  obtain ⟨hGj, hCEj⟩ := ro_generic_of hFj'
  have hq_iff_G : q ∈ G ↔ q_ro ∈ Gj := by
    have h1 := (pair_projFilter_mem_iff (S.iters n) hG hj hq).symm
    have h2 : q ∈ Fj ↔ roCone (Sj.iters n).poset q ∈ roFilter (Sj.iters n).poset Fj := by
      constructor
      · intro hqF
        exact ⟨hqro_P, q, hqF, mem_roCone_self hqj⟩
      · rintro ⟨_, p, hpF, hpq⟩
        have hp_le := (mem_roClose.mp hpq).2
        have hD := ZFSet.sep (fun r ↦ (Sj.iters n).poset.Le r q ∨
          ¬ (Sj.iters n).poset.Compat r p) (Sj.iters n).poset.P
        have hDm : ZFSet.sep (fun r ↦ (Sj.iters n).poset.Le r q ∨
            ¬ (Sj.iters n).poset.Compat r p) (Sj.iters n).poset.P ∈ s.middle.carrier := by
          have _ : q ∈ s.middle.carrier := TransitiveModel.trans (Sj.iters n).poset.P_mem hqj
          have _ : p ∈ s.middle.carrier :=
            TransitiveModel.trans (Sj.iters n).poset.P_mem (hFj'.subset hpF)
          exact sep_mem_of_definable
            (by zfdef [CapturePatterns.le_def (Sj.iters n).poset, compat_def (Sj.iters n).poset])
            (Sj.iters n).poset.P_mem
        obtain ⟨r, hrF, hrD⟩ := hFj'.meets_dense _ hDm fun w hw ↦ by
          by_cases hc : (Sj.iters n).poset.Compat w p
          · obtain ⟨u, hu, huw, hup⟩ := hc
            obtain ⟨a, ha, z, hz, hzu, hza⟩ := hp_le u hu hup
            exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl (ZFSet.mem_singleton.mp ha ▸ hza)⟩,
              hzu.trans huw⟩
          · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr hc⟩, (Sj.iters n).poset.le_refl w hw⟩
        rcases (ZFSet.mem_sep.mp hrD).2 with hrq | hnc
        · exact hFj'.upward hrF hqj hrq
        · obtain ⟨u, huF, hur, hup⟩ := hFj'.directed hrF hpF
          exact (hnc ⟨u, hFj'.subset huF, hur, hup⟩).elim
    exact h1.trans h2
  have hproj_j : projImage (roPoset (Sj.iters 0).poset) (roProjGraph (Sj.emb 0 n)) Gj = G₀j := by
    have haux : ∀ m (hm : m = 0 + n)
        (hGm : IsGeneric (S.iters m).poset G)
        (hGrm : IsGeneric (roPoset (S.iters m).poset) (roFilter (S.iters m).poset G)),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
          (roFilter (S.iters m).poset G) = G₀ →
        projImage (roPoset (Sj.iters 0).poset) (roProjGraph (Sj.emb 0 n))
          (roFilter (Sj.iters m).poset ((S.iters m).projFilter ((S.iters m).stage j hj) G)) =
          G₀j := by
      rintro _ rfl hGm hGrm hpm
      have hpeq_m := pair_stage_poset_eq_of_res (S.iters (0 + n)) (Sj.iters (0 + n))
        hj (hres (0 + n))
      have hFm_j : IsGeneric (Sj.iters (0 + n)).poset
          ((S.iters (0 + n)).projFilter ((S.iters (0 + n)).stage j hj) G) :=
        hpeq_m ▸ (S.iters (0 + n)).projFilter_generic ((S.iters (0 + n)).stage j hj)
          ((S.iters (0 + n)).ord.isTransitive j hj) hGm
      obtain ⟨hGm_j, _⟩ := ro_generic_of hFm_j
      exact stage_roProj_eq_c S Sj hj hkinds hres hG₀ hF₀ hF₀ro hGrm hGm
        (roPreFilter_roFilter_eq hGm) hpm hGm_j hF₀j' hFm_j
    exact haux n (Nat.zero_add n).symm hG (ro_generic_of hG).1 hproj
  have hz_eq : val Gj (iterZName Sj n) = val (roFilter (S.iters n).poset G) (iterZName S n) := by
    have hFj_set : Fj = { p | p ∈ (Sj.iters n).poset.P ∧ p ∈ G } := by
      ext p; constructor
      · intro hp
        have hpP : p ∈ (Sj.iters n).poset.P := hFj'.subset hp
        exact ⟨hpP,
          (pair_projFilter_mem_iff (S.iters n) hG hj (by rw [hpeq_n]; exact hpP)).mp hp⟩
      · rintro ⟨hpP, hpG⟩
        exact (pair_projFilter_mem_iff (S.iters n) hG hj (by rw [hpeq_n]; exact hpP)).mpr hpG
    have h1 := val_iterZName_stage_eq (S := S) (Sj := Sj) hj n (hres n) hG (hFj_set ▸ hFj')
    have h2 : val Gj (iterZName Sj n) =
        val (roFilter (Sj.iters n).poset { p | p ∈ (Sj.iters n).poset.P ∧ p ∈ G })
          (iterZName Sj n) :=
      congrArg (fun F' ↦ val (roFilter (Sj.iters n).poset F') _) hFj_set
    exact h2.trans h1.symm
  have hsub_n : (s.middle.extend (roPoset (Sj.iters n).poset) hGj).carrier ⊆
      (s.middle.extend (S.iters n).poset hG).carrier := by
    rw [hCEj]; exact pair_stage_carrier_sub (S.iters n) hG hj
  have hsub_0n_j : (s.middle.extend (roPoset (Sj.iters 0).poset) hG₀j).carrier ⊆
      (s.middle.extend (roPoset (Sj.iters n).poset) hGj).carrier := by
    have haux_sub : ∀ m (hm : m = 0 + n)
        (hGmj : IsGeneric (roPoset (Sj.iters m).poset) Gj),
        projImage (roPoset (Sj.iters 0).poset) (roProjGraph (Sj.emb 0 n)) Gj = G₀j →
        (s.middle.extend (roPoset (Sj.iters 0).poset) hG₀j).carrier ⊆
          (s.middle.extend (roPoset (Sj.iters m).poset) hGmj).carrier := by
      rintro _ rfl hGmj hpm
      have hπj := hasProjection_roProj (Sj.emb 0 n)
      obtain ⟨hK, hCEk⟩ := quotient_generic_of_proj hπj hGmj
      have hsub := subset_genericExtension
        (quotientPoset _ _ _ hπj (projImage_generic hπj hGmj)) hK.one_mem
      have hEq : (s.middle.extend (roPoset (Sj.iters 0).poset) hG₀j).carrier =
          (s.middle.extend (roPoset (Sj.iters 0).poset)
            (projImage_generic hπj hGmj)).carrier := by
        have aux : ∀ {H' : Set ZFSet.{u}} (_hh : H' = G₀j)
            (h1g : IsGeneric (roPoset (Sj.iters 0).poset) H')
            (h2g : IsGeneric (roPoset (Sj.iters 0).poset) G₀j),
            (s.middle.extend (roPoset (Sj.iters 0).poset) h2g).carrier =
              (s.middle.extend (roPoset (Sj.iters 0).poset) h1g).carrier := by
          rintro _ rfl _ _; rfl
        exact aux hpm (projImage_generic hπj hGmj) hG₀j
      exact fun x hx ↦ hCEk ▸ hsub (hEq ▸ hx)
    exact haux_sub n (Nat.zero_add n).symm hGj hproj_j
  obtain ⟨Bn, _, hEvn⟩ := hasEval_cantor_lift hsub_0n_j hCj hEvj
  have hz_in_j := iterZName_mem_tuples Sj n hGj
  rw [hq_iff_G, hiff_j Gj hGj hproj_j, ← hz_eq]
  exact (evalCodeOn_iff_of_sub_cantor hsub_n (hsub_0n_j hCj) hEvn hz_in_j).symm

set_option linter.longDeclaration false in
/-- Unconditional `TowerRO.read_tab` at a `cf(δ) = ω` limit cut `δ` from coherent
stage `TowerRO`s along a cofinal sequence `seq : ℕ → ZFSet`. -/
theorem read_tab_limit_cf_omega (S : RemapStageData s c P_tag δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (Sm : ∀ m, RemapStageData s c P_tag (seq m))
    (Rm : ∀ m, TowerRO (Sm m))
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (Sm m).kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((Sm m).books k) (seq m)) :
    ∀ (n : ℕ), 0 < n → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
      ∃ f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        ZFSet.IsFunc (roPoset (S.iters n).poset).P
          (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (codeBase (zfNat n))) f_read ∧
        (∀ q ∈ (roPoset (S.iters n).poset).P,
          ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
            HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
              (zfNat n) (apply f_read q) B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G ↔
            evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n
              (apply f_read q) (val G (iterZName S n)) := by
  intro n hn G₀ hG₀
  have hmain : ∀ m (hm : m = 0 + n) (h0m : 0 < m),
      ∃ f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        ZFSet.IsFunc (roPoset (S.iters m).poset).P
          (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (codeBase (zfNat m))) f_read ∧
        (∀ q ∈ (roPoset (S.iters m).poset).P,
          ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
            HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
              (zfNat m) (apply f_read q) B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters m).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          ∀ q ∈ (roPoset (S.iters m).poset).P, q ∈ G ↔
            evalCodeOn (s.middle.extend (roPoset (S.iters m).poset) hG).carrier m
              (apply f_read q) (val G (iterZName S m)) := by
    rintro _ rfl h0m
    let k := 0 + n
    let P := roPoset (S.iters 0).poset
    let Q := roPoset (S.iters k).poset
    let π := roProjGraph (S.emb 0 n)
    let hπ : HasProjection P Q π := hasProjection_roProj (S.emb 0 n)
    let QP := quotientPoset P Q π hπ hG₀
    let W₀ := s.middle.extend P hG₀
    have hMW₀ : s.middle.carrier ⊆ W₀.carrier := subset_genericExtension P hG₀.one_mem
    have hcb_m : codeBase.{u} (zfNat k) ∈ W₀.carrier :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
    have hpcb_m : powersetIn W₀.carrier (codeBase (zfNat k)) ∈ W₀.carrier :=
      powersetIn_mem hcb_m
    let τ_z := restrictNameL QP.P (iterZName S k)
    have hτ_z_m : τ_z ∈ W₀.carrier :=
      restrictNameL_mem QP.P_mem (hMW₀ (iterZName_isName S k).mem)
    have hτ_z_N : IsName QP.P τ_z := restrictNameL_isName
    let τ_G := ZFSet.sep (fun z ↦ ∃ p ∈ QP.P, z = ZFSet.pair (check QP.one p) p)
      (ZFSet.prod (RandomGuess.checks QP.one QP.P) QP.P)
    have hτ_G_m : τ_G ∈ W₀.carrier := by
      have hck := definable2_check (M := W₀.carrier) QP.one_mem
      have hck' : DefinablePred W₀.carrier fun ρ ↦ ρ 0 = check QP.one (ρ 1) :=
        hck.reindex (fun | 0 => 1 | _ => 0)
      have heq_p : DefinablePred W₀.carrier fun ρ ↦ ρ 2 = ZFSet.pair (ρ 0) (ρ 1) := by zfdef
      have hpair := DefinablePred.bex_const (TransitiveModel.trans (M := W₀.carrier)) QP.P_mem
        (DefinablePred.ex (hck'.and heq_p))
      exact sep_mem_of_definable (hpair.of_iff fun ρ _ ↦
        ⟨fun ⟨p, hp, _, _, h1, h2⟩ ↦ ⟨p, hp, h1 ▸ h2⟩,
         fun ⟨p, hp, h2⟩ ↦ ⟨p, hp, check QP.one p,
           check_mem QP.one_mem (TransitiveModel.trans QP.P_mem hp), rfl, h2⟩⟩)
        (prod_mem (RandomGuess.checks_mem QP.one_mem QP.P_mem) QP.P_mem)
    have hτ_G_N : IsName QP.P τ_G := isName_iff.mpr fun z hz ↦ by
      obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ⟨check QP.one p, p, rfl, hp, isName_check QP.one_mem_P p⟩
    have hval_G : ∀ {K : Set ZFSet.{u}} (hK : IsGeneric QP K),
        ∀ r ∈ QP.P, r ∈ val K τ_G ↔ r ∈ K := fun hK r hr ↦ by
      rw [mem_val]; constructor
      · rintro ⟨_, p, hsp, hpK, rfl⟩
        obtain ⟨_, p', _, he⟩ := ZFSet.mem_sep.mp hsp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rwa [val_check hK.one_mem]
      · intro hrK
        exact ⟨check QP.one r, r, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨r, hr, rfl⟩, hr⟩,
            r, hr, rfl⟩,
          hrK, val_check hK.one_mem r⟩
    let envEval (C : ZFSet.{u}) : ℕ → ZFSet.{u} :=
      fun i ↦ padEmptyC 8 (envCons ∅ (envCons (check QP.one C)
        (envCons (check QP.one (zfNat k)) (envCons τ_z
          (envCons (check QP.one (zfNat 0)) (envCons (check QP.one (zfNat 1))
            (envCons (check QP.one (zfNat 2))
              (fun _ ↦ check QP.one ZFSet.omega.{u})))))))) (i + 1)
    let envMem (A : ZFSet.{u}) : ℕ → ZFSet.{u} :=
      fun i ↦ padEmptyC 3 (envCons ∅ (envCons (check QP.one A) (fun _ ↦ τ_G))) (i + 1)
    let ReadsRO (A C : ZFSet.{u}) : Prop :=
      C ∈ W₀.carrier ∧
      (∃ B ∈ W₀.carrier, HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat k) C B) ∧
      ∀ r ∈ QP.P, Forces QP (.mem 0 1) r (envMem A) ↔ Forces QP pointwiseEvalZFF r (envEval C)
    have hReads_def : Definable2 W₀.carrier ReadsRO := by
      have hnw : zfNat.{u} k ∈ W₀.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
      have hdef_ev := CaptureBorelStep.def_hasEval (V := W₀.carrier) cantorRealsIn_mem hnw
      have hPB := powersetIn_mem (tuples_mem _ cantorRealsIn_mem _ hnw)
      have hhe : Definable2 W₀.carrier fun _ C ↦
          ∃ B ∈ W₀.carrier, HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat k) C B :=
        (DefinablePred.bex_const (TransitiveModel.trans (M := W₀.carrier)) hPB
          (hdef_ev.reindex (fun | 0 => 2 | _ => 0))).of_iff fun ρ _ ↦
          ⟨fun ⟨B, hB, hE⟩ ↦
            ⟨B, ((mem_powersetIn (tuples_mem _ cantorRealsIn_mem _ hnw)).mp hB).1, hE⟩,
           fun ⟨B, hBm, hE⟩ ↦ by
             have hBsub : B ⊆ tuples W₀.carrier (cantorRealsIn W₀.carrier) (zfNat k) := by
               rcases hE with ⟨_, _, E, hEm, _, _, _, _, hce, hroot, hval⟩
               rw [← hval]
               exact borel_sub cantorRealsIn_mem hnw
                 (IsCodeEval.borel cantorRealsIn_mem hnw hEm hce ∅ hroot)
             exact ⟨B,
               (mem_powersetIn (tuples_mem _ cantorRealsIn_mem _ hnw)).mpr
                 ⟨hBm, hBsub⟩, hE⟩⟩
      have hf_ev := definable_forces_padC QP pointwiseEvalZFF 7
      have hf_mem := definable_forces_padC QP (.mem 0 1) 2
      have hck := definable2_check (M := W₀.carrier) QP.one_mem
      have hfev_d : Definable2 W₀.carrier fun r C ↦
          Forces QP pointwiseEvalZFF r (envEval C) := by
        have h1 : Definable2 W₀.carrier fun r C ↦
            ∃ cC ∈ W₀.carrier, cC = check QP.one C ∧
            ∃ cn ∈ W₀.carrier, cn = check QP.one (zfNat k) ∧
            ∃ c0 ∈ W₀.carrier, c0 = check QP.one (zfNat 0) ∧
            ∃ c1 ∈ W₀.carrier, c1 = check QP.one (zfNat 1) ∧
            ∃ c2 ∈ W₀.carrier, c2 = check QP.one (zfNat 2) ∧
            ∃ cw ∈ W₀.carrier, cw = check QP.one ZFSet.omega.{u} ∧
            ∃ tz ∈ W₀.carrier, tz = τ_z ∧
            Forces QP pointwiseEvalZFF r
              (fun i ↦ padEmptyC 8 (envCons r (envCons cC (envCons cn (envCons tz
                (envCons c0 (envCons c1 (envCons c2 fun _ ↦ cw))))))) (i + 1)) := by
          have _ : zfNat.{u} k ∈ W₀.carrier := hnw
          have _ : zfNat.{u} 0 ∈ W₀.carrier :=
            TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
          have _ : zfNat.{u} 1 ∈ W₀.carrier :=
            TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
          have _ : zfNat.{u} 2 ∈ W₀.carrier :=
            TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
          have _ : ZFSet.omega.{u} ∈ W₀.carrier := omega_mem
          have _ := hτ_z_m
          have hF : DefinablePred W₀.carrier fun ρ ↦
              Forces QP pointwiseEvalZFF (ρ 7)
                (fun i ↦ padEmptyC 8
                  (envCons (ρ 7) (envCons (ρ 6) (envCons (ρ 5) (envCons (ρ 0)
                  (envCons (ρ 4) (envCons (ρ 3) (envCons (ρ 2) fun _ ↦ ρ 1))))))) (i + 1)) :=
            (hf_ev.reindex (fun
              | 0 => 7 | 1 => 6 | 2 => 5 | 3 => 0 | 4 => 4 | 5 => 3 | 6 => 2 | _ => 1)).of_iff
              fun ρ _ ↦ iff_of_eq (congrArg (Forces QP pointwiseEvalZFF (ρ 7))
                (funext fun i ↦ by
                match i with
                | 0 | 1 | 2 | 3 | 4 | 5 | 6 => simp [padEmptyC]
                | j + 7 => simp [padEmptyC]))
          zfdef [hck, hF]
        exact h1.of_iff fun ρ hρ ↦ by
          have heq : ∀ C, (fun i ↦ padEmptyC 8 (envCons (ρ 0) (envCons (check QP.one C)
              (envCons (check QP.one (zfNat k)) (envCons τ_z
                (envCons (check QP.one (zfNat 0)) (envCons (check QP.one (zfNat 1))
                  (envCons (check QP.one (zfNat 2))
                    fun _ ↦ check QP.one ZFSet.omega.{u}))))))) (i + 1)) = envEval C :=
            fun C ↦ funext fun i ↦ by
              match i with
              | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
              | j + 7 => simp [padEmptyC, envEval]
          exact ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, _, _, h5, _, _, h6, _, _, h7,
              h⟩ ↦ by subst h1 h2 h3 h4 h5 h6 h7; rwa [heq (ρ 1)] at h,
            fun h ↦ ⟨_, check_mem QP.one_mem (hρ 1), rfl, _, check_mem QP.one_mem hnw, rfl,
              _, check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)), rfl,
              _, check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1)), rfl,
              _, check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)), rfl,
              _, check_mem QP.one_mem omega_mem, rfl, τ_z, hτ_z_m, rfl, by rwa [heq (ρ 1)]⟩⟩
      have hfmem_d : Definable2 W₀.carrier fun r A ↦ Forces QP (.mem 0 1) r (envMem A) := by
        have h1 : Definable2 W₀.carrier fun r A ↦
            ∃ cA ∈ W₀.carrier, cA = check QP.one A ∧
            ∃ tg ∈ W₀.carrier, tg = τ_G ∧
            Forces QP (.mem 0 1) r
              (fun i ↦ padEmptyC 3 (envCons r (envCons cA fun _ ↦ tg)) (i + 1)) := by
          have _ := hτ_G_m
          have hF : DefinablePred W₀.carrier fun ρ ↦
              Forces QP (.mem 0 1) (ρ 2)
                (fun i ↦ padEmptyC 3 (envCons (ρ 2) (envCons (ρ 1) fun _ ↦ ρ 0)) (i + 1)) :=
            (hf_mem.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun ρ _ ↦
              iff_of_eq (congrArg (Forces QP (.mem 0 1) (ρ 2)) (funext fun i ↦ by
                match i with | 0 | 1 => simp [padEmptyC] | j + 2 => simp [padEmptyC]))
          zfdef [hck, hF]
        exact h1.of_iff fun ρ hρ ↦ by
          have heq : ∀ A, (fun i ↦ padEmptyC 3 (envCons (ρ 0) (envCons (check QP.one A)
              fun _ ↦ τ_G)) (i + 1)) = envMem A :=
            fun A ↦ funext fun i ↦ by
              match i with | 0 | 1 => rfl | j + 2 => simp [padEmptyC, envMem]
          exact ⟨fun ⟨_, _, h1, _, _, h2, h⟩ ↦ by subst h1 h2; rwa [heq (ρ 1)] at h,
            fun h ↦ ⟨_, check_mem QP.one_mem (hρ 1), rfl, τ_G, hτ_G_m, rfl,
              by rwa [heq (ρ 1)]⟩⟩
      have hCin : Definable2 W₀.carrier fun _ C ↦ C ∈ W₀.carrier :=
        ⟨.eq 0 0, fun _ ↦ ∅, fun _ ↦ empty_mem _, fun _ hρ ↦ iff_of_true (hρ 1) rfl⟩
      exact hCin.and (hhe.and
        (DefinablePred.ball_const (TransitiveModel.trans (M := W₀.carrier)) QP.P_mem
          ((hfmem_d.reindex (fun | 0 => 0 | _ => 1)).iff (hfev_d.reindex (fun | 0 => 0 | _ => 2)))))
    have htr_ev : ∀ {C B} (hCm : C ∈ W₀.carrier)
        (hEv : HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat k) C B)
        (K : Set ZFSet.{u}) (hK : IsGeneric QP K),
        let hK_Q := (generic_of_quotientPoset_generic hπ hG₀ hK).choose
        Realize (W₀.extend QP hK).carrier pointwiseEvalZFF (val K ∘ envEval C) ↔
          evalCodeOn (s.middle.extend Q hK_Q).carrier k C (val K (iterZName S k)) := by
      intro C B hCm hEv K hK
      have hK_Q := generic_of_quotientPoset_generic hπ hG₀ hK
      have hCE := hK_Q.choose_spec.2
      have hsubK : W₀.carrier ⊆ (W₀.extend QP hK).carrier :=
        subset_genericExtension QP hK.one_mem
      have hzv : val K τ_z = val K (iterZName S k) := val_restrictNameL hK.subset
      have hz_mem : val K (iterZName S k) ∈
          tuples (W₀.extend QP hK).carrier (cantorRealsIn (W₀.extend QP hK).carrier)
            (zfNat k) :=
        (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ∀ {z}, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat k) →
            z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat k) from
          by rintro _ _ _ _ rfl _ h; exact h)
          hCE.symm (iterZName_mem_tuples S k hK_Q.choose)
      have hval_eq : (val K ∘ envEval C) =
          envCons C (envCons (zfNat k) (envCons (val K (iterZName S k))
            (envCons (zfNat 0) (envCons (zfNat 1) (envCons (zfNat 2)
              (envCons ZFSet.omega.{u} (fun _ ↦ ∅))))))) := by
        funext i; match i with
        | 0 | 1 | 3 | 4 | 5 | 6 => simp [envEval, padEmptyC, val_check hK.one_mem]
        | 2 => simp [envEval, padEmptyC, hzv]
        | _ + 7 =>
          simp only [envEval, padEmptyC]
          exact ZFSet.ext fun z ↦
            ⟨fun h ↦ by
                obtain ⟨_, _, h', _, _⟩ := mem_val.mp h
                exact (ZFSet.notMem_empty _ h').elim,
             fun h ↦ (ZFSet.notMem_empty z h).elim⟩
      rw [hval_eq, realize_pointwiseEvalZFF (hsubK hCm) hz_mem]
      obtain ⟨_, _, hEvW⟩ := hasEval_cantor_lift hsubK hCm hEv
      exact (evalCodeOn_iff_pointwiseEvalRk hEvW hz_mem).symm.trans
        ((show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ∀ (z : ZFSet.{u}), evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z from
            by rintro _ _ _ _ rfl _; exact Iff.rfl) hCE _)
    have htr_mem : ∀ {A} (_hA : A ∈ Q.P) (K : Set ZFSet.{u}) (hK : IsGeneric QP K),
        Realize (W₀.extend QP hK).carrier (.mem 0 1) (val K ∘ envMem A) ↔ A ∈ K := by
      intro A _ K hK
      change (val K ∘ envMem A) 0 ∈ (val K ∘ envMem A) 1 ↔ A ∈ K
      have h0 : (val K ∘ envMem A) 0 = A := by simp [envMem, padEmptyC, val_check hK.one_mem]
      have h1 : (val K ∘ envMem A) 1 = val K τ_G := by simp [envMem, padEmptyC]
      rw [h0, h1]
      by_cases hAQP : A ∈ QP.P
      · exact hval_G hK A hAQP
      · constructor
        · intro hm
          obtain ⟨_, p, hsp, _, heq⟩ := mem_val.mp hm
          obtain ⟨_, p', hp', he⟩ := ZFSet.mem_sep.mp hsp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          rw [val_check hK.one_mem] at heq; subst heq; exact (hAQP hp').elim
        · intro hAK; exact (hAQP (hK.subset hAK)).elim
    -- Build `f_raw ∈ W₀` reading every `q` bounded below some cut `j ∈ δ`.
    have hreads_raw : ∀ q ∈ (S.iters k).poset.P,
        (∃ j, ∃ hj : j ∈ δ, q ∈ ((S.iters k).stage j hj).poset.P) →
        ∃ C ∈ powersetIn W₀.carrier (codeBase (zfNat k)),
          ReadsRO (roCone (S.iters k).poset q) C := by
      rintro q hq ⟨j, hj, hqj⟩
      obtain ⟨l, hl⟩ := hcof j hj
      have hjl : j ⊆ seq l :=
        ((S.iters k).ord.mem (hseq l)).isTransitive j hl
      have hql : q ∈ ((S.iters k).stage (seq l) (hseq l)).poset.P := by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hqj
        exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hjl)⟩
      obtain ⟨C, hCm, hCsub, ⟨B, hBm, hEv⟩, hiff_q⟩ :=
        stage_cond_read_in_W0 S (Sm l) (Rm l) (hseq l) (hkinds l) (hres l) h0m hG₀ hql
      let A := roCone (S.iters k).poset q
      have hA_ro : A ∈ Q.P := roCone_mem_ro hq
      refine ⟨C, (mem_powersetIn hcb_m).mpr ⟨hCm, hCsub⟩, hCm, ⟨B, hBm, hEv⟩,
        fun r hr ↦ ?_⟩
      have hρ1M : ∀ i, envMem A i ∈ W₀.carrier := fun
        | 0 => check_mem QP.one_mem (TransitiveModel.trans (hMW₀ Q.P_mem) hA_ro)
        | 1 => hτ_G_m | _ + 2 => empty_mem _
      have hρ1N : ∀ i, IsName QP.P (envMem A i) := fun
        | 0 => isName_check QP.one_mem_P A | 1 => hτ_G_N
        | _ + 2 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      have hρ2M : ∀ i, envEval C i ∈ W₀.carrier := fun
        | 0 => check_mem QP.one_mem hCm
        | 1 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
        | 2 => hτ_z_m
        | 3 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
        | 4 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
        | 5 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
        | 6 => check_mem QP.one_mem omega_mem | _ + 7 => empty_mem _
      have hρ2N : ∀ i, IsName QP.P (envEval C i) := fun
        | 0 => isName_check QP.one_mem_P C | 1 => isName_check QP.one_mem_P (zfNat k)
        | 2 => hτ_z_N | 3 => isName_check QP.one_mem_P (zfNat 0)
        | 4 => isName_check QP.one_mem_P (zfNat 1) | 5 => isName_check QP.one_mem_P (zfNat 2)
        | 6 => isName_check QP.one_mem_P ZFSet.omega.{u}
        | _ + 7 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      rw [forces_iff_forall_generic W₀ QP (.mem 0 1) hr hρ1M hρ1N,
        forces_iff_forall_generic W₀ QP pointwiseEvalZFF hr hρ2M hρ2N]
      refine forall_congr' fun K ↦ imp_congr_right fun hK ↦ imp_congr_right fun _ ↦ ?_
      have hK_Q := generic_of_quotientPoset_generic hπ hG₀ hK
      have hKq := hK_Q.choose
      obtain ⟨hG_raw, hG_ro, hCE_raw⟩ := roPreFilter_generic hKq
      let G := roPreFilter (S.iters k).poset K
      have hmem_iff : A ∈ K ↔ q ∈ G := by
        rw [← hG_ro]
        constructor
        · rintro ⟨_, p, hpG, hpA⟩
          have hp_le := (mem_roClose.mp hpA).2
          let D := ZFSet.sep (fun w ↦ (S.iters k).poset.Le w q ∨
            ¬ (S.iters k).poset.Compat w p) (S.iters k).poset.P
          have hDm : D ∈ s.middle.carrier := by
            have _ : q ∈ s.middle.carrier := TransitiveModel.trans (S.iters k).poset.P_mem hq
            have _ : p ∈ s.middle.carrier :=
              TransitiveModel.trans (S.iters k).poset.P_mem (hG_raw.subset hpG)
            exact sep_mem_of_definable
              (by zfdef [CapturePatterns.le_def (S.iters k).poset, compat_def (S.iters k).poset])
              (S.iters k).poset.P_mem
          obtain ⟨w, hwG, hwD⟩ := hG_raw.meets_dense D hDm fun u hu ↦ by
            by_cases hc : (S.iters k).poset.Compat u p
            · obtain ⟨v, hv, hvu, hvp⟩ := hc
              obtain ⟨a, ha, z, hz, hzv, hza⟩ := hp_le v hv hvp
              exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl (ZFSet.mem_singleton.mp ha ▸ hza)⟩,
                hzv.trans hvu⟩
            · exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, Or.inr hc⟩, (S.iters k).poset.le_refl u hu⟩
          rcases (ZFSet.mem_sep.mp hwD).2 with hwq | hnc
          · exact hG_raw.upward hwG hq hwq
          · obtain ⟨u, huG, huw, hup⟩ := hG_raw.directed hwG hpG
            exact (hnc ⟨u, hG_raw.subset huG, huw, hup⟩).elim
        · intro hqG; exact ⟨hA_ro, q, hqG, mem_roCone_self hq⟩
      have h1 := (htr_mem hA_ro K hK).trans hmem_iff
      have h2 := hiff_q G hG_raw (by
        have hEq := hG_ro
        have hproj_k : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) K = G₀ :=
          hK_Q.choose_spec.1
        have hemb_0n : ∀ {a b : ℕ}, a = b →
            roProjGraph (S.emb 0 a) = roProjGraph (S.emb 0 b) := by
          rintro _ _ rfl; rfl
        rw [hEq, hemb_0n (Nat.zero_add n)]
        exact hproj_k)
      have h3 : evalCodeOn (s.middle.extend (S.iters k).poset hG_raw).carrier k C
          (val (roFilter (S.iters k).poset G) (iterZName S k)) ↔
          evalCodeOn (s.middle.extend Q hKq).carrier k C (val K (iterZName S k)) := by
        rw [hG_ro]
        exact (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ∀ z, evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z from
            by rintro _ _ _ _ rfl _; exact Iff.rfl) hCE_raw _
      exact h1.trans ((h2.trans h3).trans (htr_ev hCm hEv K hK).symm)
    -- Select `f_base_raw` on `(extraZeroLift s c k).P` and `f_coord` on `(S.iters k).poset.P`.
    have h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty (S.iters k).ord with
          hlt | heq | hgt
      · exact hlt
      · exact (ZFSet.notMem_empty (seq 0) (heq.symm ▸ hseq 0)).elim
      · exact (ZFSet.notMem_empty δ hgt).elim
    let RelBase (a C : ZFSet.{u}) : Prop :=
      a ∈ (extraZeroLift s c k).P ∧ ReadsRO (roCone (S.iters k).poset (ZFSet.pair a ∅)) C
    let RelCoord (q C : ZFSet.{u}) : Prop :=
      (q ∈ (S.iters k).poset.P ∧
        (∃ j, ∃ hj : j ∈ δ, q ∈ ((S.iters k).stage j hj).poset.P) →
        ReadsRO (roCone (S.iters k).poset q) C) ∧
      (∃ B ∈ W₀.carrier, HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat k) C B)
    have hcone_d : Definable2 W₀.carrier fun q A ↦
        q ∈ (S.iters k).poset.P ∧ A = roCone (S.iters k).poset q := by
      have hle_W : Definable2 W₀.carrier (S.iters k).poset.Le := by
        have _ : (S.iters k).poset.le ∈ W₀.carrier := hMW₀ (S.iters k).poset.le_mem
        change Definable2 W₀.carrier fun a b ↦ ZFSet.pair a b ∈ (S.iters k).poset.le
        zfdef
      have h : Definable2 W₀.carrier fun q A ↦
          q ∈ (S.iters k).poset.P ∧ ∀ r ∈ W₀.carrier,
          r ∈ A ↔ r ∈ (S.iters k).poset.P ∧
            ∀ r' ∈ (S.iters k).poset.P, (S.iters k).poset.Le r' r →
              ∃ w ∈ (S.iters k).poset.P,
                (S.iters k).poset.Le w r' ∧ (S.iters k).poset.Le w q := by
        have _ : (S.iters k).poset.P ∈ W₀.carrier := hMW₀ (S.iters k).poset.P_mem
        zfdef [hle_W]
      refine h.of_iff fun ρ hρ ↦ and_congr_right fun hq ↦ ?_
      have hcm : roCone (S.iters k).poset (ρ 0) ∈ W₀.carrier :=
        hMW₀ (TransitiveModel.trans Q.P_mem (roCone_mem_ro hq))
      have hmem : ∀ r, r ∈ roCone (S.iters k).poset (ρ 0) ↔
          r ∈ (S.iters k).poset.P ∧
            ∀ r' ∈ (S.iters k).poset.P, (S.iters k).poset.Le r' r →
              ∃ w ∈ (S.iters k).poset.P,
                (S.iters k).poset.Le w r' ∧ (S.iters k).poset.Le w (ρ 0) := fun r ↦ by
        change r ∈ roClose (S.iters k).poset {ρ 0} ↔ _
        rw [mem_roClose]
        exact and_congr_right fun _ ↦ forall₂_congr fun r' _ ↦ forall_congr' fun _ ↦
          ⟨fun ⟨a, ha, w, hw, h1, h2⟩ ↦ ⟨w, hw, h1, ZFSet.mem_singleton.mp ha ▸ h2⟩,
           fun ⟨w, hw, h1, h2⟩ ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, w, hw, h1, h2⟩⟩
      constructor
      · intro hall; exact ZFSet.ext fun r ↦ by
          by_cases hr : r ∈ W₀.carrier
          · exact (hall r hr).trans (hmem r).symm
          · exact ⟨fun h1 ↦ (hr (TransitiveModel.trans (hρ 1) h1)).elim,
              fun h1 ↦ (hr (TransitiveModel.trans hcm h1)).elim⟩
      · intro he r _; rw [he]; exact hmem r
    have hRelBase_def : Definable2 W₀.carrier RelBase := by
      have h0W : (∅ : ZFSet.{u}) ∈ W₀.carrier := empty_mem _
      have hB0W : (extraZeroLift s c k).P ∈ W₀.carrier := hMW₀ (extraZeroLift s c k).P_mem
      have hPkW : (S.iters k).poset.P ∈ W₀.carrier := hMW₀ (S.iters k).poset.P_mem
      have hQW : Q.P ∈ W₀.carrier := hMW₀ Q.P_mem
      have hpair_d : DefinablePred W₀.carrier fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) ∅ := by
        have _ := h0W; zfdef
      have hinner : Definable2 W₀.carrier fun q C ↦
          ∃ A ∈ Q.P, (q ∈ (S.iters k).poset.P ∧ A = roCone (S.iters k).poset q) ∧
            ReadsRO A C :=
        DefinablePred.bex_const (TransitiveModel.trans (M := W₀.carrier)) hQW
          ((hcone_d.reindex (fun | 0 => 1 | _ => 0)).and
            (hReads_def.reindex (fun | 0 => 0 | _ => 2)))
      have hq_ex : Definable2 W₀.carrier fun a C ↦
          ∃ q ∈ (S.iters k).poset.P, q = ZFSet.pair a ∅ ∧
            ∃ A ∈ Q.P, (q ∈ (S.iters k).poset.P ∧ A = roCone (S.iters k).poset q) ∧
              ReadsRO A C :=
        DefinablePred.bex_const (TransitiveModel.trans (M := W₀.carrier)) hPkW
          (hpair_d.and (hinner.reindex (fun | 0 => 0 | _ => 2)))
      have ha_mem : Definable2 W₀.carrier fun a _ ↦ a ∈ (extraZeroLift s c k).P :=
        ⟨.mem 0 1, fun _ ↦ (extraZeroLift s c k).P, fun _ ↦ hB0W, fun _ _ ↦ Iff.rfl⟩
      refine DefinablePred.of_iff (ha_mem.and hq_ex) fun ρ _ ↦ ?_
      refine and_congr_right fun ha ↦ ?_
      constructor
      · rintro ⟨_, _, hqeq, _, _, ⟨_, hAeq⟩, hR⟩
        rw [hqeq] at hAeq; exact hAeq ▸ hR
      · intro hR
        have hp : ZFSet.pair (ρ 0) ∅ ∈ (S.iters k).poset.P :=
          ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩
        exact ⟨_, hp, rfl, _, roCone_mem_ro hp, ⟨hp, rfl⟩, hR⟩
    have hbdd_def : Definable1 W₀.carrier fun q ↦
        ∃ j ∈ δ, ∃ a ∈ (extraZeroLift s c k).P, ∃ u ∈ s.base.pool δ,
          q = ZFSet.pair a u ∧ dom u ⊆ j := by
      have _ : δ ∈ W₀.carrier := hMW₀ (S.iters k).mem
      have _ : (extraZeroLift s c k).P ∈ W₀.carrier := hMW₀ (extraZeroLift s c k).P_mem
      have _ : s.base.pool δ ∈ W₀.carrier := hMW₀ (s.base.pool_mem (S.iters k).mem)
      zfdef
    have hRelCoord_def : Definable2 W₀.carrier RelCoord := by
      have _ : (S.iters k).poset.P ∈ W₀.carrier := hMW₀ (S.iters k).poset.P_mem
      have _ : Q.P ∈ W₀.carrier := hMW₀ Q.P_mem
      have hhe : Definable2 W₀.carrier fun _ C ↦
          ∃ B ∈ W₀.carrier,
            HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat k) C B := by
        have hnw : zfNat.{u} k ∈ W₀.carrier :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega k)
        have hdef_ev := CaptureBorelStep.def_hasEval (V := W₀.carrier) cantorRealsIn_mem hnw
        have hPB := powersetIn_mem (tuples_mem _ cantorRealsIn_mem _ hnw)
        exact (DefinablePred.bex_const (TransitiveModel.trans (M := W₀.carrier)) hPB
          (hdef_ev.reindex (fun | 0 => 2 | _ => 0))).of_iff fun ρ _ ↦
          ⟨fun ⟨B, hB, hE⟩ ↦
            ⟨B, ((mem_powersetIn (tuples_mem _ cantorRealsIn_mem _ hnw)).mp hB).1, hE⟩,
           fun ⟨B, hBm, hE⟩ ↦ by
             have hBsub : B ⊆ tuples W₀.carrier (cantorRealsIn W₀.carrier) (zfNat k) := by
               rcases hE with ⟨_, _, E, hEm, _, _, _, _, hce, hroot, hval⟩
               rw [← hval]
               exact borel_sub cantorRealsIn_mem hnw
                 (IsCodeEval.borel cantorRealsIn_mem hnw hEm hce ∅ hroot)
             exact ⟨B,
               (mem_powersetIn (tuples_mem _ cantorRealsIn_mem _ hnw)).mpr
                 ⟨hBm, hBsub⟩, hE⟩⟩
      have hRR : Definable2 W₀.carrier fun q C ↦
          (q ∈ (S.iters k).poset.P ∧
            ∃ j ∈ δ, ∃ a ∈ (extraZeroLift s c k).P, ∃ u ∈ s.base.pool δ,
              q = ZFSet.pair a u ∧ dom u ⊆ j) →
          ∃ A ∈ Q.P, (q ∈ (S.iters k).poset.P ∧ A = roCone (S.iters k).poset q) ∧
            ReadsRO A C := by
        zfdef [hbdd_def, hcone_d, hReads_def]
      exact (hRR.and hhe).of_iff fun ρ _ ↦ and_congr_left fun _ ↦ by
        constructor
        · intro h1 ⟨hq, j, hj, hqj⟩
          obtain ⟨a, ha, u, hu, hqeq⟩ := ZFSet.mem_prod.mp hqj
          have huv := mem_pool.mp hu
          obtain ⟨_, _, ⟨_, hAeq⟩, hR⟩ := h1 ⟨hq, j, hj, a, ha, u,
            mem_pool.mpr (huv.mono ((S.iters k).ord.isTransitive j hj)), hqeq, huv.bound⟩
          exact hAeq ▸ hR
        · intro h1 ⟨hq, j, hj, a, ha, u, hu, hqeq, hsub⟩
          have huv := mem_pool.mp hu
          have hqj : ZFSet.pair a u ∈ ((S.iters k).stage j hj).poset.P :=
            ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
              ⟨huv.mem, huv.sub, huv.fn, hsub, huv.pattern⟩⟩
          exact ⟨_, roCone_mem_ro hq, ⟨hq, rfl⟩, h1 ⟨hq, j, hj, hqeq.symm ▸ hqj⟩⟩
    obtain ⟨f_base, hfb_m, hfb_f, hfb_S⟩ :=
      Singular.select_rel (hMW₀ (extraZeroLift s c k).P_mem) hpcb_m hRelBase_def fun a ha ↦ by
        have hp : ZFSet.pair a ∅ ∈ (S.iters k).poset.P :=
          ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩
        have hp0 : ZFSet.pair a ∅ ∈ ((S.iters k).stage ∅ h0_mem_δ).poset.P :=
          ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid ∅)⟩
        obtain ⟨C, hCp, hR⟩ := hreads_raw _ hp ⟨∅, h0_mem_δ, hp0⟩
        exact ⟨C, hCp, ha, hR⟩
    obtain ⟨f_coord, hfc_m, hfc_f, hfc_S⟩ :=
      Singular.select_rel (hMW₀ (S.iters k).poset.P_mem) hpcb_m hRelCoord_def fun q hq ↦ by
        by_cases hbdd : ∃ j, ∃ hj : j ∈ δ, q ∈ ((S.iters k).stage j hj).poset.P
        · obtain ⟨C, hCp, hR⟩ := hreads_raw q hq hbdd
          exact ⟨C, hCp, fun _ ↦ hR, hR.2.1⟩
        · have htop_m := topCode_mem (V := W₀.carrier) k
          have htop_ev := hasEval_topCode (V := W₀.carrier) cantorRealsIn_mem h0m
          refine ⟨topCode W₀.carrier k, (mem_powersetIn hcb_m).mpr
            ⟨htop_m, htop_ev.1⟩, fun h ↦ (hbdd h.2).elim,
            tuples W₀.carrier (cantorRealsIn W₀.carrier) (zfNat k),
            tuples_mem _ cantorRealsIn_mem _ (TransitiveModel.trans omega_mem (zfNat_mem_omega k)),
            htop_ev⟩
    obtain ⟨f_raw, hfr_m, hfr_f, hfr_ev, hfr_read⟩ :=
      (S.iters k).exists_limit_read_table_uncond h0m hMW₀ hfb_m hfb_f
        (fun a ha ↦ (hfb_S a (apply f_base a)
          (pair_apply_mem (isFunction_of_isFunc hfb_f)
            ((dom_eq_of_isFunc hfb_f).symm ▸ ha))).2.2.1)
        hfc_m hfc_f
        (fun q hq ↦ (hfc_S q (apply f_coord q)
          (pair_apply_mem (isFunction_of_isFunc hfc_f) ((dom_eq_of_isFunc hfc_f).symm ▸ hq))).2)
    obtain ⟨f_ro, hro_m, hro_f, hro_ev, hro_read⟩ :=
      roReadTab_of_rawReadTab (S.cccs k) hMW₀ hfr_m hfr_f hfr_ev
    refine ⟨f_ro, hro_m, hro_f, hro_ev, fun H hH hproj A hA ↦ ?_⟩
    let G := roPreFilter (S.iters k).poset H
    obtain ⟨hG, hHF, hCE⟩ := roPreFilter_generic hH
    have hW₀_sub : W₀.carrier ⊆ (s.middle.extend (S.iters k).poset hG).carrier := by
      have hG₀_raw := (S.emb 0 n).preimage_isGeneric hG
      have hG₀_ro := roProjImage_eq_roFilter_preimage (S.emb 0 n) hH
      rw [hproj] at hG₀_ro
      obtain ⟨hG₀_r, _, hCE₀⟩ := roPreFilter_generic hG₀
      have hpre_eq : (S.emb 0 n).preimage G = roPreFilter (S.iters 0).poset G₀ := by
        have h1 := congrArg (roPreFilter (S.iters 0).poset) hG₀_ro
        rw [roPreFilter_roFilter_eq hG₀_raw] at h1
        exact h1.symm
      have hW₀_raw : W₀.carrier = (s.middle.extend (S.iters 0).poset hG₀_raw).carrier :=
        hCE₀.symm.trans ((show ∀ {F₁ F₂ : Set ZFSet.{u}}, F₁ = F₂ →
          ∀ (h1 : IsGeneric (S.iters 0).poset F₁) (h2 : IsGeneric (S.iters 0).poset F₂),
          (s.middle.extend (S.iters 0).poset h1).carrier =
            (s.middle.extend (S.iters 0).poset h2).carrier from
          by rintro _ _ rfl _ _; rfl) hpre_eq.symm hG₀_r hG₀_raw)
      intro x hx
      obtain ⟨τ, hτm, hτn, rfl⟩ := hW₀_raw ▸ hx
      exact ⟨(S.emb 0 n).mapName τ, (S.emb 0 n).mapName_mem hτm,
        (S.emb 0 n).isName_mapName hτn, (S.emb 0 n).val_mapName hτn⟩
    have hz_mem : val H (iterZName S k) ∈
        tuples (s.middle.extend (S.iters k).poset hG).carrier
          (cantorRealsIn (s.middle.extend (S.iters k).poset hG).carrier) (zfNat k) :=
      (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → ∀ {z}, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat k) →
          z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat k) from by rintro _ _ _ _ rfl _ h; exact h)
        hCE.symm (iterZName_mem_tuples S k hH)
    have hread_of_RR : ∀ {q C} (hq : q ∈ (S.iters k).poset.P)
        (hR : ReadsRO (roCone (S.iters k).poset q) C),
        q ∈ G ↔ evalCodeOn (s.middle.extend (S.iters k).poset hG).carrier k C
          (val H (iterZName S k)) := by
      intro q C hq hR
      obtain ⟨hCm, ⟨B, _, hEv⟩, hfeq⟩ := hR
      have ⟨hK, _⟩ := quotient_generic_of_proj hπ hH
      have hK' : IsGeneric QP H :=
        (show ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
          ∀ (h1g : IsGeneric P H') (h2g : IsGeneric P G₀),
          IsGeneric (quotientPoset P Q π hπ h1g) H →
            IsGeneric (quotientPoset P Q π hπ h2g) H from
          by rintro _ rfl h1g h2g hk; cases Subsingleton.elim h1g h2g; exact hk)
          hproj (projImage_generic hπ hH) hG₀ hK
      have hA_ro := roCone_mem_ro hq
      have hρ1M : ∀ i, envMem (roCone (S.iters k).poset q) i ∈ W₀.carrier := fun
        | 0 => check_mem QP.one_mem (TransitiveModel.trans (hMW₀ Q.P_mem) hA_ro)
        | 1 => hτ_G_m | _ + 2 => empty_mem _
      have hρ1N : ∀ i, IsName QP.P (envMem (roCone (S.iters k).poset q) i) := fun
        | 0 => isName_check QP.one_mem_P _ | 1 => hτ_G_N
        | _ + 2 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      have hρ2M : ∀ i, envEval C i ∈ W₀.carrier := fun
        | 0 => check_mem QP.one_mem hCm
        | 1 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
        | 2 => hτ_z_m
        | 3 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
        | 4 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
        | 5 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
        | 6 => check_mem QP.one_mem omega_mem | _ + 7 => empty_mem _
      have hρ2N : ∀ i, IsName QP.P (envEval C i) := fun
        | 0 => isName_check QP.one_mem_P C | 1 => isName_check QP.one_mem_P (zfNat k)
        | 2 => hτ_z_N | 3 => isName_check QP.one_mem_P (zfNat 0)
        | 4 => isName_check QP.one_mem_P (zfNat 1) | 5 => isName_check QP.one_mem_P (zfNat 2)
        | 6 => isName_check QP.one_mem_P ZFSet.omega.{u}
        | _ + 7 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      have hmem_iff : q ∈ G ↔ roCone (S.iters k).poset q ∈ H := by
        rw [← hHF]
        constructor
        · intro hqG; exact ⟨hA_ro, q, hqG, mem_roCone_self hq⟩
        · rintro ⟨_, p, hpG, hpA⟩
          have hp_le := (mem_roClose.mp hpA).2
          let D := ZFSet.sep (fun w ↦ (S.iters k).poset.Le w q ∨
            ¬ (S.iters k).poset.Compat w p) (S.iters k).poset.P
          have hDm : D ∈ s.middle.carrier := by
            have _ : q ∈ s.middle.carrier := TransitiveModel.trans (S.iters k).poset.P_mem hq
            have _ : p ∈ s.middle.carrier :=
              TransitiveModel.trans (S.iters k).poset.P_mem (hG.subset hpG)
            exact sep_mem_of_definable
              (by zfdef [CapturePatterns.le_def (S.iters k).poset, compat_def (S.iters k).poset])
              (S.iters k).poset.P_mem
          obtain ⟨w, hwG, hwD⟩ := hG.meets_dense D hDm fun u hu ↦ by
            by_cases hc : (S.iters k).poset.Compat u p
            · obtain ⟨v, hv, hvu, hvp⟩ := hc
              obtain ⟨a, ha, z, hz, hzv, hza⟩ := hp_le v hv hvp
              exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl (ZFSet.mem_singleton.mp ha ▸ hza)⟩,
                hzv.trans hvu⟩
            · exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, Or.inr hc⟩, (S.iters k).poset.le_refl u hu⟩
          rcases (ZFSet.mem_sep.mp hwD).2 with hwq | hnc
          · exact hG.upward hwG hq hwq
          · obtain ⟨u, huG, huw, hup⟩ := hG.directed hwG hpG
            exact (hnc ⟨u, hG.subset huG, huw, hup⟩).elim
      have h1 := hmem_iff.trans (htr_mem hA_ro H hK').symm
      have h2 := truth_lemma hK' (.mem 0 1) hρ1M hρ1N
      have h3 : (∃ r ∈ H, Forces QP (.mem 0 1) r (envMem (roCone (S.iters k).poset q))) ↔
          (∃ r ∈ H, Forces QP pointwiseEvalZFF r (envEval C)) :=
        exists_congr fun r ↦ and_congr_right fun hr ↦ hfeq r (hK'.subset hr)
      have h4 := (truth_lemma hK' pointwiseEvalZFF hρ2M hρ2N).symm
      have h5 := htr_ev hCm hEv H hK'
      exact h1.trans (h2.trans (h3.trans (h4.trans (h5.trans
        ((show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ∀ z, evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z from
            by rintro _ _ _ _ rfl _; exact Iff.rfl) hCE.symm _)))))
    have hraw_G : ∀ q ∈ (S.iters k).poset.P,
        q ∈ G ↔ evalCodeOn (s.middle.extend (S.iters k).poset hG).carrier k
          (apply f_raw q) (val H (iterZName S k)) :=
      hfr_read G hG hW₀_sub (val H (iterZName S k)) hz_mem
        (fun a ha ↦ hread_of_RR
          (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩)
          (hfb_S a (apply f_base a)
            (pair_apply_mem (isFunction_of_isFunc hfb_f) ((dom_eq_of_isFunc hfb_f).symm ▸ ha))).2)
        (fun a ha u hu j hj ↦ by
          have hjδ : j ∈ δ := (mem_pool.mp hu).bound hj
          have hjm : insert j j ∈ s.middle.carrier :=
            TransitiveModel.trans (S.iters k).mem (hlim j hjδ)
          have hq_cut : ZFSet.pair a (restrict u (insert j j)) ∈ (S.iters k).poset.P :=
            ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
              (((mem_pool.mp hu).cut hjm).mono
                ((S.iters k).ord.isTransitive (insert j j) (hlim j hjδ)))⟩
          have hq_st : ZFSet.pair a (restrict u (insert j j)) ∈
              ((S.iters k).stage (insert j j) (hlim j hjδ)).poset.P :=
            ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hjm)⟩
          exact hread_of_RR hq_cut ((hfc_S _ (apply f_coord _)
            (pair_apply_mem (isFunction_of_isFunc hfc_f)
              ((dom_eq_of_isFunc hfc_f).symm ▸ hq_cut))).1
            ⟨hq_cut, insert j j, hlim j hjδ, hq_st⟩))
    have hiff := hro_read G hG hW₀_sub (val H (iterZName S k)) hz_mem hraw_G A hA
    rw [hHF] at hiff
    exact hiff.trans
      ((show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → ∀ {C z}, evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z from
        by rintro _ _ _ _ rfl _ _; exact Iff.rfl) hCE)
  exact hmain n (Nat.zero_add n).symm hn

/-- Unconditional `TowerRO.read_cond` at a `cf(δ) = ω` limit cut `δ`, derived
directly from `read_tab_limit_cf_omega`. -/
theorem read_cond_limit_cf_omega (S : RemapStageData s c P_tag δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (Sm : ∀ m, RemapStageData s c P_tag (seq m))
    (Rm : ∀ m, TowerRO (Sm m))
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (Sm m).kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((Sm m).books k) (seq m)) :
    ∀ (n : ℕ), 0 < n → ∀ (q : ZFSet.{u}),
      q ∈ (roPoset (S.iters n).poset).P → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
      ∃ C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        C ⊆ codeBase (zfNat n) ∧
        (∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
          HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
            (zfNat n) C B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          (q ∈ G ↔ evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n C
            (val G (iterZName S n))) := by
  intro n hn q hq G₀ hG₀
  obtain ⟨f_read, _, hf_f, hf_ev, hf_read⟩ :=
    read_tab_limit_cf_omega S hlim seq hseq hcof Sm Rm hkinds hres n hn G₀ hG₀
  have hcb_m : codeBase.{u} (zfNat n) ∈
      (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hCp := (mem_powersetIn hcb_m).mp (apply_mem_codomain hf_f hq)
  exact ⟨apply f_read q, hCp.1, hCp.2, hf_ev q hq, fun G hG hproj ↦ hf_read G hG hproj q hq⟩

/-! ### 2. `TowerRO`, `HasPosExt`, `Sections`, `LocalizesIn`, and `IndExtState.limit_cf_omega` -/

/-- `TowerRO.code_nonpos_false` at a `cf(δ) = ω` limit cut from the
witness-avoidance property (via `IndExtState.code_nonpos_false_of_witness`). -/
theorem code_nonpos_false_limit_cf_omega (S : RemapStageData s c P_tag δ)
    (hwit : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))) →
        ∀ E₀ ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier,
          E₀ ⊆ c.X →
          IsCountableIn (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier E₀ →
          ∃ y ∈ tuples (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
              (zfNat k),
            Distinct (zfNat k) y ∧ CaptureVertices.Avoids (zfNat k) y E₀ ∧
            evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier k C y) :
    ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))) := by
  intro n k G₀ hG₀ C B hCm hEv hnp G₁ hG₁ hproj
  let W₀ := (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hX₀ : c.X ∈ W₀ := hMW₀ (s.ground_sub c.mem_X)
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ := fun z hz ↦ by
    obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
    exact mem_cantorRealsIn.mpr ⟨hMW₀ hzm, hzf⟩
  obtain ⟨Bc, _, hEc, hBinter⟩ := hasEval_lift_to_cantor hX₀ hXsub₀ hCm hEv
  exact code_nonpos_false_of_witness hX₀ hEc (by rwa [hBinter])
    (hwit n k G₀ hG₀ C B hCm hEv G₁ hG₁ hproj)

/-- Complete `TowerRO S` at a `cf(δ) = ω` limit cut `δ`, deriving `quotient`,
`read_cond`, and `read_tab` unconditionally from coherent stage `TowerRO`s and
the two tuple-code laws. -/
@[nolint defsWithUnderscore]
def towerRO_limit_cf_omega (S : RemapStageData s c P_tag δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (Sm : ∀ m, RemapStageData s c P_tag (seq m))
    (Rm : ∀ m, TowerRO (Sm m))
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (Sm m).kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((Sm m).books k) (seq m))
    (hnonpos : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))))
    (hpos_q : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
          (roProjGraph (S.emb n k)) G₀,
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
          r ∈ G₁ →
          projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
          evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
            (dropFirst n k (val G₁ (iterZName S (n + k))))) :
    TowerRO S where
  quotient := towerRO_quotient_of_code_laws S hnonpos hpos_q
  code_nonpos_false := hnonpos
  code_pos_mem_quotient := hpos_q
  read_cond := read_cond_limit_cf_omega S hlim seq hseq hcof Sm Rm hkinds hres
  read_tab := read_tab_limit_cf_omega S hlim seq hseq hcof Sm Rm hkinds hres

/-- `HasPosExt` at a `cf(δ) = ω` limit cut from countable elementary submodel
extensions (direct wrapper around `PosExtCfOmega.hasPosExt_of_elem_extension`). -/
theorem hasPosExt_limit_cf_omega (S : RemapStageData s c P_tag δ)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hext : ∀ r l B,
      B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
      ∃ θ₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsRegularCardinalIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀ ∧
      ∃ N ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsCountableElemSubmodel (s.middle.extend (S.iters 0).poset hG₀).carrier N
          (heredCardLtIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀) ∧
        c.X ∈ N ∧ B ∈ N ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a → a ∈ N ∧ a ∈ c.X) →
          ∀ x_out ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat m),
            Distinct (zfNat m) x_out →
            (∀ j : Fin m, apply x_out (zfNat j.val) ∉ N) →
            ∀ y ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l),
              Distinct (zfNat l) y →
              (∀ q : Fin l, apply y (zfNat q.val) ∉ N) →
              (∀ j : Fin m, ∀ q : Fin l,
                apply x_out (zfNat j.val) ≠ apply y (zfNat q.val)) →
              concatTuple m l x_out y ∈
                pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec →
              Positive (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l)
                (ZFSet.sep (fun z ↦
                  concatTuple m l x_out z ∈
                    pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec)
                  (tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l)))) :
    HasPosExt (s.middle.extend (S.iters 0).poset hG₀).carrier c.X :=
  hasPosExt_of_elem_extension (subset_genericExtension _ hG₀.one_mem (s.ground_sub c.mem_X)) hext

/-- `CaptureTraces.Sections` at a `cf(δ) = ω` limit cut of `S`, wrapping
`PairIter.sections_cf_omega`. -/
theorem sections_limit_cf_omega (S : RemapStageData s c P_tag δ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {J : ZFSet.{u}} (hJ : J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hJc : IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J)
    (hcov : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
          Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
          (∀ k ∈ J, Y k ⊆ c.X) ∧
          (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
          ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
            t ∈ A →
            ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X :=
  (S.iters 0).sections_cf_omega (s.ground_sub c.mem_X) hG₀ hJ hJc hcov

/-- `LocalizesIn` at a `cf(δ) = ω` limit cut of `S`, uniting countably many
ground lists along a countable ground index set `J` via
`PairIter.localizes_in_of_stage_family`. -/
theorem localizes_limit_cf_omega (S : RemapStageData s c P_tag δ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hfix : FixedCounts s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hloc_fam : ∀ (d : ℕ → ℕ) (γ : ZFSet.{u}), Width s.middle.carrier d γ →
      Grows d → (∀ n, 1 ≤ d n) → (widths s.middle.carrier).Wide d →
      ∀ Y ∈ s.middle.carrier, ∀ F ∈ s.middle.carrier,
        F ⊆ ZFSet.prod ZFSet.omega.{u} Y → BoundedIn (Bound s.middle.carrier) F →
        ∀ f ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
          ZFSet.IsFunc ZFSet.omega.{u} Y f → f ⊆ F →
          ∃ J ∈ s.middle.carrier, IsCountableIn s.middle.carrier J ∧
          ∃ L : ZFSet.{u} → ZFSet.{u},
            Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = L k) ∧
            (∀ k ∈ J, L k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
            (∀ k ∈ J, L k ⊆ F) ∧
            (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (L k)) ∧
            (∀ p ∈ f, ∃ k ∈ J, p ∈ L k) ∧
            (∀ U ∈ s.middle.carrier, U ⊆ F → IsCountableIn s.middle.carrier U →
              (∀ k ∈ J, L k ⊆ U) → Slim s.middle.carrier Y d U)) :
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
      (s.middle.extend (S.iters 0).poset hG₀).carrier := by
  intro d γ hd hg h1 hw Y hY F hF hFY hFb f hf hff hfF
  obtain ⟨J, hJm, hJc, L, hL_def, hL_mem, hL_sub, hL_cnt, hcov, hslim⟩ :=
    hloc_fam d γ hd hg h1 hw Y hY F hF hFY hFb f hf hff hfF
  obtain ⟨U, hUm, hUF, hUc, hLU⟩ :=
    (S.iters 0).localizes_in_of_stage_family hG₀ hfix hJm hJc hF hL_def hL_mem hL_sub hL_cnt
  exact ⟨U, hslim U hUm hUF hUc hLU, fun p hp ↦ by
    obtain ⟨k, hk, hpk⟩ := hcov p hp
    exact hLU k hk hpk⟩

set_option linter.longDeclaration false in
/-- Countable-cofinality (`cf(δ) = ω`) limit step on `IndExtState`, assembling
`TowerRO` (with `read_tab`, `read_cond`, and `quotient` derived unconditionally
from coherent stage `IndExtState`s along `seq`), `hasPosExt`, `sections`,
`localizes`, and `ind_ext`. -/
@[nolint defsWithUnderscore]
def IndExtState.limit_cf_omega (S : RemapStageData s c P_tag δ)
    (params : ZFSet.{u}) (hparams : params ∈ s.middle.carrier)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hnonpos : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))))
    (hpos_q : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
          (roProjGraph (S.emb n k)) G₀,
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
          r ∈ G₁ →
          projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
          evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
            (dropFirst n k (val G₁ (iterZName S (n + k)))))
    (hpos_ext : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      HasPosExt (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (hsec : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (hloc : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hind_ext : HasIndExt S params θ) :
    IndExtState s c P_tag δ θ where
  stage := S
  params := params
  params_mem := hparams
  towerRO := towerRO_limit_cf_omega S hlim seq hseq hcof
    (fun m ↦ (stm m).stage) (fun m ↦ (stm m).towerRO) hkinds hres hnonpos hpos_q
  hasPosExt := hpos_ext
  sections := hsec
  localizes := hloc
  ind_ext := hind_ext

end TopologyByExample.Forcing.CaptureWideModels
