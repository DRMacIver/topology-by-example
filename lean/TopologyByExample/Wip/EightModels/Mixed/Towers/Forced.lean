/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Limit

/-!
# Generic conditions at a limit

Below the thread of the states the residual conditions of all levels are forced. So an extension of
the thread is generic for all members of the chain of submodels.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit NoNewReals

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {A Q : ForcingPoset M.carrier}
  {C H S₂ T W c c' c₀ d h j p p₀ q q₀ w x y z θ η σ 𝒩 Λ τ 𝒮 : ZFSet.{u}} {m n : ℕ}

variable (hC : F.IsSystem C) (hA : F.IsPoset C F.κ F.κ A) (hσ : σ ∈ F.κ) (hZ : σ ∈ F.Z)
  (hH : F.Conv σ H) (hΛ : ∀ n, nth Λ n = F.conds C (nth H n) j) (hσj : σ ⊆ j)
  (hD : RunData A Q θ T S₂ (F.conds C (insert σ σ) σ) c₀ p₀ 𝒩 Λ τ)

include hC hA hσ hZ hH hΛ hσj hD

/-- **Residual conditions are forced.** If every extension of `c` is compatible with the first
components of states of arbitrarily high level, then every extension of `c` is compatible, for each
level, with both components of a state. -/
theorem exists_residual (hL : IsLevels A Q W T S₂ (F.conds C (insert σ σ) σ) c₀ p₀ 𝒩 Λ τ 𝒮)
    (hlow : ∀ x ∈ F.conds C (insert σ σ) σ, A.Le x c → ∀ ν ∈ σ, ∃ n, ν ∈ nth H n ∧ ∃ c p,
      ZFSet.pair c p ∈ nth 𝒮 n ∧ ∃ y ∈ F.conds C (insert σ σ) σ, A.Le y x ∧ A.Le y c)
    (hx : x ∈ F.conds C (insert σ σ) σ) (hxc : A.Le x c) (n : ℕ) : ∃ c' p',
      ZFSet.pair c' p' ∈ nth 𝒮 n ∧ ∃ y ∈ F.conds C (insert σ σ) σ,
        A.Le y x ∧ A.Le y c' ∧ A.Le y p' := by
  have hσo := F.κ_ord.mem hσ
  have hs (n : ℕ) := (hH.cut n).subset hσ
  have hseg (n : ℕ) : F.Seg (nth H n) :=
    ⟨(hs n).trans (insert_subset_κ hσ), hσo.mem (hH.cut n).1⟩
  have hU {c : ZFSet.{u}} : c ∈ F.conds C (insert σ σ) σ ↔ ∃ q h, F.Pre σ q ∧
      InH C (insert σ σ) h ∧ c = q ∪ h := mem_conds hC.mem (adm_succ hσ hZ).seg.mem
  have hle {q' h' q h : ZFSet.{u}} (hq' : F.Pre σ q') (hh' : InH C (insert σ σ) h')
      (hq : F.Pre σ q) (hh : InH C (insert σ σ) h) := hA.le_pre hC hσ hq' hh' hq hh
  obtain ⟨m, hnm, c₁, p₁, h₁, y, hy, hyx, hyc⟩ := hlow x hx hxc _ (hH.cut n).1
  obtain ⟨c₂, p₂, h₂, hc₂, -⟩ := hL.down hD (hH.lt hnm).le h₁
  have hs₂ := hL.isState hD h₂
  have hp₂ := hD.mem_U _ (hD.mem n) _ hs₂.p_mem hs₂.p_N
  obtain ⟨q, e, hq, he, rfl⟩ := hU.mp hy
  obtain ⟨r, g, hr, hg, rfl⟩ := hU.mp hp₂
  obtain ⟨h, s, hh, hs', h₃, h₄⟩ := exists_amalgam hC hσ hZ he hg hq hr
    fun e' q' he' hq' h₃ ν hν ↦ by
      have hx' := (hle hq' he' hq he).mpr h₃
      obtain ⟨a, ha⟩ := hH.cofinal ν hν
      obtain ⟨b, hb, c₃, p₃, h₄, y', hy', hyx', hyc'⟩ := hlow _ (hU.mpr ⟨q', e', hq', he', rfl⟩)
        (A.le_trans hx' (A.le_trans hyx hxc)) _ (hH.cut (max a n)).1
      have hb := hH.lt hb
      obtain ⟨c₄, p₄, h₅, h₆, h₇⟩ := hL.down hD ((le_max_right a n).trans hb.le) h₄
      obtain rfl := hL.unique hD.layer h₅ h₂ (A.le_trans hyc' h₆)
        (A.le_trans hyx' (A.le_trans hx' (A.le_trans hyc hc₂)))
      have hs₃ := hL.isState hD h₄
      obtain ⟨k, hk, hck⟩ := hs₃.red
      have hred := (hk.mono hs₃.c_mem hck).weaken h₇
      obtain ⟨q₃, k₃, hq₃, hk₃, rfl⟩ := hC.exists_split hσ (hseg b) (hΛ b ▸ hs₃.c_mem) hs₃.c_U
      have h₈ : F.Rd C σ (nth H b) k₃ q₃ g r := by
        refine ⟨hk₃, hq₃, fun k' p' hk' hp' h₉ ↦ ?_⟩
        have hk'' := hk'.mono (hs b)
        obtain ⟨z, -, hz, hz'⟩ := hred.2 (p' ∪ k') (by
          rw [hΛ]
          exact (mem_conds hC.mem (hseg b).mem).mpr ⟨p', k', ⟨hp'.1, hp'.2.trans hσj⟩, hk', rfl⟩)
            ((hle hp' hk'' hq₃ (hk₃.mono (hs b))).mpr h₉)
        obtain ⟨t, l, ht, hl, h₁₀, h₁₁⟩ := hA.exists_bounded hC hσ hZ
          (hU.mpr ⟨p', k', hp', hk'', rfl⟩) hp₂ hz hz'
        exact ⟨l, t, hl, ht, (hle ht hl hr hg).mp h₁₁, (hle ht hl hp' hk'').mp h₁₀⟩
      obtain ⟨t, l, ht, hl, rfl⟩ := hU.mp hy'
      have h₉ := (hle ht hl hq₃ (hk₃.mono (hs b))).mp hyc'
      obtain ⟨k₀, r₀, h₁₀, h₁₁, -⟩ := exists_rd hC hσ (hH.cut b) hl ht hk₃ hk₃ hq₃ hq₃ h₉ h₉
      exact ⟨_, hH.cut b, hH.le ((le_max_left a n).trans hb.le) ha, k₀, r₀,
        h₁₀.weaken hC hσ hl he' ((hle ht hl hq' he').mp hyx'),
        h₈.mono hC hσ (hH.cut b) h₁₀.1 h₁₀.2.1 h₁₁⟩
  have h₅ := (hle hs' hh hq he).mpr h₃
  exact ⟨c₂, _, h₂, s ∪ h, hU.mpr ⟨s, h, hs', hh, rfl⟩, A.le_trans h₅ hyx,
    A.le_trans h₅ (A.le_trans hyc hc₂), (hle hs' hh hr hg).mpr h₄⟩

/-- **Generic conditions at a limit.** There is a bounded condition below `c₀` and `p₀` which is
generic for all members of the chain. -/
theorem exists_pGen_limit
    (ht : ∀ N ∈ T, ∀ u ∈ Q.P, ∃ v ∈ Q.P, Q.Le v u ∧ ∃ h, Tr Q v h N ∧ ∀ E ∈ N, ∃ n,
      nth τ n = ZFSet.pair E h ∧ h ∈ M.carrier ∧ (N = nth 𝒩 (n + 1) ∨ N ∈ nth 𝒩 (n + 1))) :
    ∃ c ∈ F.conds C (insert σ σ) σ, A.Le c c₀ ∧ A.Le c p₀ ∧
      ∀ N ∈ T, PGen A.le S₂ Q.P Q.le N c := by
  obtain ⟨W, 𝒮, hL⟩ := hD.exists_isLevels
  obtain ⟨q, h, hq, hh, hlow⟩ := exists_thread_states hC hA hσ hZ hH hΛ hσj hD hL
  have hU : q ∪ h ∈ F.conds C (insert σ σ) σ :=
    (mem_conds hC.mem (adm_succ hσ hZ).seg.mem).mpr ⟨q, h, hq, hh, rfl⟩
  have hl := (adm_succ hσ hZ).isLayer hC hA
  have key {x : ZFSet.{u}} := exists_residual (x := x) hC hA hσ hZ hH hΛ hσj hD hL hlow
  obtain ⟨c', p', hcp, y, hy, hyc, h₁, h₂⟩ := key hU (A.le_refl _ (hl.subset hU)) 0
  obtain ⟨rfl, rfl⟩ := (hL.zero _ _).mp hcp
  refine ⟨y, hy, h₁, h₂, hL.pGen hD (fun d hd hdy n ↦ ?_) ht⟩
  obtain ⟨d₁, hd₁, hdy₁, -⟩ := hl.red d y y hy hy hdy hdy
  obtain ⟨c₁, p₁, hcp₁, y₁, hy₁, h₃, -, h₄⟩ := key hd₁.1 (A.le_trans hdy₁ hyc) n
  obtain ⟨z, -, h₅, h₆⟩ := hd₁.2 y₁ hy₁ h₃
  obtain ⟨k, hk, h₇, h₈⟩ := hD.layer₂.red z d p₁ hd (hL.isState hD hcp₁).p_mem h₆
    (A.le_trans h₅ h₄)
  exact ⟨c₁, p₁, hcp₁, k, hk.1, h₇, h₈⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed
