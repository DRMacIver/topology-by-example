/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BaseEmbed
public import TopologyByExample.Forcing.CaptureWideModels.RoReadTab
public import TopologyByExample.Forcing.CaptureWideModels.LimitReadAssemble

/-!
# Assembling `StrongThetaTower` and `ReadTableTower` on `RemapStageData`

Connects `RemapStageData`, `BaseEmbed`, `RoReadTab`, `LimitReadAssemble`,
and `CaptureTheta.roTowerOfEmbed` at any `cf(δ) = ω` limit cut `δ`:

1. `RemapStageData.limit_strongThetaTower`: builds `StrongThetaTower s.middle c.X`
   on `n ↦ roPoset (S.iters n).poset` with `forget n k = roProjGraph (S.emb n k)`
   directly from `S.cccs`, `S.emb`, `S.emb_comm`, and `hquot`.
2. `RemapStageData.ro_read_tab_of_stage_tables`: combines `rawReadTab_of_roReadTab`,
   `PairIter.limit_read_table_of_stage_tables`, `roReadTab_of_rawReadTab`, and
   `val_iterZName` to produce `ReadTableTower.read_tab` for
   `roPoset (S.iters n).poset`.
3. `RemapStageData.limit_readTableTower_of_laws`: packages `limit_strongThetaTower`,
   `BaseEmbed.iterZName`, `ro_read_tab_of_stage_tables`, and the two tuple-code
   laws (`code_nonpos_false`, `code_pos_mem_quotient`) into a complete
   `ReadTableTower s.middle c.X` whose `order n = roPoset (S.iters n).poset` and
   `forget n k = roProjGraph (S.emb n k)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

namespace RemapStageData

/-- Build `StrongThetaTower s.middle c.X` on `n ↦ roPoset (S.iters n).poset`
with `forget n k = roProjGraph (S.emb n k)` directly from `S.emb_comm` and `hquot`. -/
@[nolint defsWithUnderscore]
def limit_strongThetaTower (S : RemapStageData s c P_tag δ)
    (hquot : ∀ (n : ℕ) (G : Set ZFSet.{u})
      (hG : IsGeneric (roPoset (S.iters n).poset) G) (k : ℕ),
      ∃ e ∈ (s.middle.extend (roPoset (S.iters n).poset) hG).carrier,
        ZFSet.IsFunc
          (positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k))
          (quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
            (roProjGraph (S.emb n k)) G) e ∧
        ∀ A ∈ positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k),
          ∀ B ∈ positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k),
            (quotientPoset (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
              (roProjGraph (S.emb n k)) (hasProjection_roProj (S.emb n k)) hG).Compat
              (apply e A) (apply e B) →
            Positive (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k)
              (A ∩ B)) :
    StrongThetaTower s.middle c.X :=
  roTowerOfEmbed (fun n ↦ (S.iters n).poset) S.cccs S.emb
    (fun n k r p hp ↦ by
      dsimp only
      have heq := S.emb_comm n k r hp
      have hm := (S.emb n (k + r)).apply_mem_P hp
      exact ⟨by rw [← heq]; exact (S.iters (n + (k + r))).poset.le_refl _ hm,
        by rw [← heq]; exact (S.iters (n + (k + r))).poset.le_refl _ hm⟩)
    hquot

/-- Helper: `roProjGraph (S.emb n 0)` acts as the identity on `(roPoset (S.iters n).poset).P`. -/
theorem apply_roProj_zero (S : RemapStageData s c P_tag δ) (n : ℕ)
    {A : ZFSet.{u}} (hA : A ∈ (roPoset (S.iters n).poset).P) :
    apply (roProjGraph (S.emb n 0)) A = A := by
  rw [roProjGraph_apply (S.emb n 0) hA]
  ext p; rw [mem_roProjFn]
  constructor
  · rintro ⟨hp, hden⟩
    refine (mem_roCarrier.mp hA).2.2.2 p hp fun p' hp' hle ↦ ?_
    obtain ⟨b, hb, hc⟩ := hden p' hp' hle
    rw [S.apply_emb_zero n hp'] at hc
    exact ⟨b, hb, hc⟩
  · intro hp
    have hpP := (mem_roCarrier.mp hA).2.1 hp
    exact ⟨hpP, fun p' hp' hle ↦ ⟨p, hp, by
      rw [S.apply_emb_zero n hp']
      exact ⟨p', hp', (S.iters n).poset.le_refl p' hp', hle⟩⟩⟩

/-- Helper: `roProjGraph (S.emb m (n + k))` composes functorially via `S.emb_comm`. -/
theorem apply_roProj_comp (S : RemapStageData s c P_tag δ) (m n k : ℕ)
    {A : ZFSet.{u}} (hA : A ∈ (roPoset (S.iters (m + (n + k))).poset).P) :
    apply (roProjGraph (S.emb m (n + k))) A =
      apply (roProjGraph (S.emb m n)) (apply (roProjGraph (S.emb (m + n) k)) A) := by
  have hA' : A ∈ (roPoset (S.iters (m + n + k)).poset).P := (Nat.add_assoc m n k).symm ▸ hA
  have hB : apply (roProjGraph (S.emb (m + n) k)) A ∈ (roPoset (S.iters (m + n)).poset).P :=
    apply_mem_codomain (hasProjection_roProj (S.emb (m + n) k)).func hA'
  rw [roProjGraph_apply (S.emb m (n + k)) hA,
    roProjGraph_apply (S.emb m n) hB,
    roProjGraph_apply (S.emb (m + n) k) hA']
  have hcomp_eq : ∀ q ∈ (S.iters m).poset.P,
      apply (S.emb m (n + k)).fn q = apply (S.emb (m + n) k).fn (apply (S.emb m n).fn q) :=
    fun q hq ↦ S.emb_comm m n k hq
  have hcast_c : ∀ {a b : ℕ} (h : a = b) (x y : ZFSet.{u}),
      (S.iters a).poset.Compat x y ↔ (S.iters b).poset.Compat x y := by
    rintro _ _ rfl _ _; exact Iff.rfl
  ext p; simp only [mem_roProjFn]
  constructor
  · rintro ⟨hp, hden⟩
    refine ⟨hp, fun p' hp' hle ↦ ?_⟩
    obtain ⟨b, hbA, hc⟩ := hden p' hp' hle
    rw [hcomp_eq p' hp'] at hc
    obtain ⟨w, hw, hw1, hw2⟩ := (hcast_c (Nat.add_assoc m n k).symm _ _).mp hc
    obtain ⟨q₀, hq₀, hq₀_red⟩ := (S.emb (m + n) k).reduction w hw
    have hcompat_q : (S.iters (m + n)).poset.Compat q₀ (apply (S.emb m n).fn p') := by
      by_contra hnc
      obtain ⟨z, hz, hz1, hz2⟩ := hq₀_red q₀ hq₀ ((S.iters (m + n)).poset.le_refl q₀ hq₀)
      exact (S.emb (m + n) k).incompat q₀ hq₀ _ ((S.emb m n).apply_mem_P hp') hnc
        ⟨z, hz, hz1, hz2.trans hw1⟩
    obtain ⟨q₁, hq₁, hq₁0, hq₁p⟩ := hcompat_q
    refine ⟨q₁, ⟨hq₁, fun q' hq' hq'1 ↦ ?_⟩, q₁, hq₁, hq₁p,
      (S.iters (m + n)).poset.le_refl q₁ hq₁⟩
    obtain ⟨z, hz, hz1, hz2⟩ := hq₀_red q' hq' (hq'1.trans hq₁0)
    exact ⟨b, hbA, z, hz, hz1, hz2.trans hw2⟩
  · rintro ⟨hp, hden⟩
    refine ⟨hp, fun p' hp' hle ↦ ?_⟩
    obtain ⟨q, ⟨hq, hqden⟩, r, hr, hrp', hrq⟩ := hden p' hp' hle
    obtain ⟨b, hbA, w, hw, hw1, hw2⟩ := hqden r hr hrq
    have hcomp_r : (S.iters (m + (n + k))).poset.Compat
        (apply (S.emb m (n + k)).fn p') b := by
      have hrw : (S.iters (m + n + k)).poset.Le w (apply (S.emb m (n + k)).fn p') := by
        rw [hcomp_eq p' hp']
        exact hw1.trans ((S.emb (m + n) k).mono r hr _ ((S.emb m n).apply_mem_P hp') hrp')
      exact (hcast_c (Nat.add_assoc m n k) _ _).mp ⟨w, hw, hrw, hw2⟩
    exact ⟨b, hbA, hcomp_r⟩

set_option linter.longDeclaration false in
/-- Assemble `ReadTableTower.read_tab` for `roPoset (S.iters n).poset` at a
`cf(δ) = ω` limit cut from:
- a base reading table on `(roPoset (extraZeroLift s c n)).P` in `W₀`, and
- a family `R_tbl ∈ W₀` of raw reading tables on `((S.iters n).stage k hk).poset.P`
  for all proper cuts `k ∈ δ`. -/
theorem ro_read_tab_of_stage_tables (S : RemapStageData s c P_tag δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    {n : ℕ} (hn : 0 < n)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    {f_base_raw R_tbl : ZFSet.{u}}
    (hfb_m : f_base_raw ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hfb_f : ZFSet.IsFunc (extraZeroLift s c n).P
      (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier (codeBase (zfNat n)))
      f_base_raw)
    (hfb_ev : ∀ a ∈ (extraZeroLift s c n).P,
      ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
          (zfNat n) (apply f_base_raw a) B)
    (hR_m : R_tbl ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hR_stage : ∀ k, ∀ hk : k ∈ δ,
      ZFSet.IsFunc ((S.iters n).stage k hk).poset.P
        (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (codeBase (zfNat n)))
        (apply R_tbl k) ∧
      ∀ q ∈ ((S.iters n).stage k hk).poset.P,
        ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
          HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
            (zfNat n) (apply (apply R_tbl k) q) B)
    (hfb_read : ∀ G, ∀ hG : IsGeneric (S.iters n).poset G,
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
        (roFilter (S.iters n).poset G) = G₀ →
      ∀ a ∈ (extraZeroLift s c n).P, ZFSet.pair a ∅ ∈ G ↔
        evalCodeOn (s.middle.extend (S.iters n).poset hG).carrier n
          (apply f_base_raw a) (val (roFilter (S.iters n).poset G) (iterZName S n)))
    (hR_read : ∀ G, ∀ hG : IsGeneric (S.iters n).poset G,
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
        (roFilter (S.iters n).poset G) = G₀ →
      ∀ k, ∀ hk : k ∈ δ, ∀ q ∈ ((S.iters n).stage k hk).poset.P,
        q ∈ G ↔ evalCodeOn (s.middle.extend (S.iters n).poset hG).carrier n
          (apply (apply R_tbl k) q) (val (roFilter (S.iters n).poset G) (iterZName S n))) :
    ∃ f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
      ZFSet.IsFunc (roPoset (S.iters n).poset).P
        (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (codeBase (zfNat n)))
        f_read ∧
      (∀ A ∈ (roPoset (S.iters n).poset).P,
        ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
          HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
            (zfNat n) (apply f_read A) B) ∧
      ∀ H, ∀ hH : IsGeneric (roPoset (S.iters n).poset) H,
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) H = G₀ →
        ∀ A ∈ (roPoset (S.iters n).poset).P, A ∈ H ↔
          evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hH).carrier n
            (apply f_read A) (val H (iterZName S n)) := by
  let W₀ := (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  obtain ⟨f_raw, hfr_m, hfr_f, hfr_ev, hfr_read⟩ :=
    PairIter.limit_read_table_of_stage_tables (W₀ := W₀) S.books S.iters hn hMW₀ hlim
      hfb_m hfb_f hfb_ev hR_m hR_stage
  obtain ⟨f_ro, hro_m, hro_f, hro_ev, hro_read⟩ :=
    roReadTab_of_rawReadTab (W₀ := W₀) (S.cccs n) hMW₀ hfr_m hfr_f hfr_ev
  refine ⟨f_ro, hro_m, hro_f, hro_ev, fun H hH hproj A hA ↦ ?_⟩
  let G := roPreFilter (S.iters n).poset H
  obtain ⟨hG, hHF, hCE⟩ := roPreFilter_generic hH
  have hW₀_sub : W₀ ⊆ (s.middle.extend (S.iters n).poset hG).carrier := by
    have haux : ∀ m (hm : m = 0 + n) (hHm : IsGeneric (roPoset (S.iters m).poset) H)
        (hGm : IsGeneric (S.iters m).poset (roPreFilter (S.iters m).poset H)),
        roFilter (S.iters m).poset (roPreFilter (S.iters m).poset H) = H →
        (s.middle.extend (S.iters m).poset hGm).carrier =
          (s.middle.extend (roPoset (S.iters m).poset) hHm).carrier →
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) H = G₀ →
        W₀ ⊆ (s.middle.extend (S.iters m).poset hGm).carrier := by
      rintro _ rfl hHm hGm hHFm hCEm hpm
      have hG₀_raw := (S.emb 0 n).preimage_isGeneric hGm
      have hG₀_ro := roProjImage_eq_roFilter_preimage (S.emb 0 n) hHm
      rw [hpm] at hG₀_ro
      obtain ⟨hG₀_r, hHF₀, hCE₀⟩ := roPreFilter_generic hG₀
      have hpre_eq : (S.emb 0 n).preimage (roPreFilter (S.iters (0 + n)).poset H) =
          roPreFilter (S.iters 0).poset G₀ := by
        have h1 := congrArg (roPreFilter (S.iters 0).poset) hG₀_ro
        rw [roPreFilter_roFilter_eq hG₀_raw] at h1
        exact h1.symm
      have hW₀_raw : W₀ = (s.middle.extend (S.iters 0).poset hG₀_raw).carrier := by
        have hCE₀' : (s.middle.extend (S.iters 0).poset hG₀_r).carrier = W₀ := hCE₀
        rw [← hCE₀']
        have aux : ∀ {F₁ F₂ : Set ZFSet.{u}} (hf : F₁ = F₂)
            (h1 : IsGeneric (S.iters 0).poset F₁) (h2 : IsGeneric (S.iters 0).poset F₂),
            (s.middle.extend (S.iters 0).poset h1).carrier =
              (s.middle.extend (S.iters 0).poset h2).carrier := by
          rintro _ _ rfl _ _; rfl
        exact aux hpre_eq.symm hG₀_r hG₀_raw
      intro x hx
      obtain ⟨τ, hτm, hτn, rfl⟩ := hW₀_raw ▸ hx
      exact ⟨(S.emb 0 n).mapName τ, (S.emb 0 n).mapName_mem hτm,
        (S.emb 0 n).isName_mapName hτn, (S.emb 0 n).val_mapName hτn⟩
    exact haux n (Nat.zero_add n).symm hH hG hHF hCE hproj
  have hz_mem : val H (iterZName S n) ∈
      tuples (s.middle.extend (S.iters n).poset hG).carrier
        (cantorRealsIn (s.middle.extend (S.iters n).poset hG).carrier) (zfNat n) := by
    have h := iterZName_mem_tuples S n hH
    have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
        W₁ = W₂ → ∀ {z}, z ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n) →
          z ∈ tuples W₂ (cantorRealsIn W₂) (zfNat n) := by
      rintro _ _ _ _ rfl _ hz; exact hz
    exact aux hCE.symm h
  have hraw_G : ∀ q ∈ (S.iters n).poset.P,
      q ∈ G ↔ evalCodeOn (s.middle.extend (S.iters n).poset hG).carrier n
        (apply f_raw q) (val H (iterZName S n)) := by
    have hprojG : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
        (roFilter (S.iters n).poset G) = G₀ := by rwa [hHF]
    have hveq : val (roFilter (S.iters n).poset G) (iterZName S n) = val H (iterZName S n) :=
      congrArg (fun F ↦ val F (iterZName S n)) hHF
    exact hfr_read G hG hW₀_sub (val H (iterZName S n)) hz_mem
      (fun a ha ↦ by rw [← hveq]; exact hfb_read G hG hprojG a ha)
      (fun k hk q hq ↦ by rw [← hveq]; exact hR_read G hG hprojG k hk q hq)
  have hiff := hro_read G hG hW₀_sub (val H (iterZName S n)) hz_mem hraw_G A hA
  rw [hHF] at hiff
  have haux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → ∀ {C z}, evalCodeOn W₁ n C z ↔ evalCodeOn W₂ n C z := by
    rintro _ _ _ _ rfl _ _; exact Iff.rfl
  exact hiff.trans (haux hCE)

end RemapStageData

end TopologyByExample.Forcing.CaptureWideModels
