/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Forced

/-!
# Bounded parts of conditions

Let `σ` be a cut at which threads are formed. The bounded part of a condition with an earlier tail
is obtained by restricting its prefix to `σ`. Extensions of the bounded part whose prefix and tail
are bounded by `σ` are compatible with the condition.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {A Q : ForcingPoset M.carrier}
  {C c c' h j k p q y θ η σ : ZFSet.{u}}

/-- Cuts below `σ` give layers. -/
theorem Cut.adm (hσ : σ ∈ F.κ) (hη : F.Cut σ η) (hj : F.Seg j) (hσj : σ ⊆ j) : F.Adm η j := by
  have hσo := F.κ_ord.mem hσ
  have hησ := hσo.isTransitive _ hη.1
  exact ⟨⟨hησ.trans (F.κ_ord.isTransitive _ hσ), hσo.mem hη.1⟩, hj, hη.2.1,
    hη.2.1.trans (hησ.trans hσj), hη.2.2, fun _ h ↦ ZFSet.mem_insert_of_mem _ (hσj (hησ h))⟩

/-- Layers grow with the cuts. -/
theorem IsSystem.conds_mono (hC : F.IsSystem C) {i i' j' : ZFSet.{u}} (hi : F.Seg i)
    (hi' : F.Seg i') (hii : i ⊆ i') (hjj : j ⊆ j') : F.conds C i j ⊆ F.conds C i' j' := by
  intro c hc
  obtain ⟨q, h, hq, hh, rfl⟩ := (mem_conds hC.mem hi.mem).mp hc
  exact (mem_conds hC.mem hi'.mem).mpr ⟨q, h, ⟨hq.1, hq.2.trans hjj⟩, hh.mono hii, rfl⟩

variable (hC : F.IsSystem C) (hA : F.IsPoset C F.κ F.κ A) (hσ : σ ∈ F.κ) (hZ : σ ∈ F.Z)
  (hj : F.Seg j) (hσj : σ ⊆ j)

include hC hA hσ hZ hj hσj

/-- Conditions bounded by `σ` below the bounded part of a condition can be glued to it. -/
theorem exists_glue (hq : F.Pre j q) (hh : InH C (insert σ σ) h)
    (hy : y ∈ F.conds C (insert σ σ) σ) (hle : A.Le y (restrict q σ ∪ h)) :
    ∃ s k, F.Pre j s ∧ y = restrict y F.κ ∪ k ∧ InH C (insert σ σ) k ∧ A.Le (s ∪ k) y ∧
      A.Le (s ∪ k) (q ∪ h) := by
  obtain ⟨r, k, hr, hk, rfl⟩ := (mem_conds hC.mem (adm_succ hσ hZ).seg.mem).mp hy
  have hs := insert_subset_κ hσ
  have hb : F.b ⊆ σ := (adm_succ hσ hZ).base'
  have h₁ := (hA.le_pre hC hσ hr hk (pre_restrict hσ hq.1) hh).mp hle
  obtain ⟨s, hs₁, hs₂⟩ := F.glue σ hσ hb q hq.1 r hr.1 hr.2 h₁.1
  have h₂ := hj.le_restrict hs₁.mem_left
  have hsj := hj.pre hs₁.mem_left
  have h₃ : F.P.Le (restrict s j) q := by
    rcases hj.cases with h | rfl
    · have := F.restrict_mono _ _ hs₁ j h
      rwa [hq.restrict_eq] at this
    · rwa [restrict_κ hs₁.mem_left]
  have h₄ : F.P.Le (restrict s j) r := by
    rcases hj.cases with h | rfl
    · have := F.restrict_mono _ _ hs₂ j h
      rwa [Pre.restrict_eq (F := F) ⟨hr.1, hr.2.trans hσj⟩] at this
    · rwa [restrict_κ hs₁.mem_left]
  refine ⟨_, k, hsj, by rw [restrict_union hr.1 (hC.isTail hs hk)], hk, ?_, ?_⟩
  · exact (hA.le_iff' hC hsj.1 (hk.mono hs) hr.1 (hk.mono hs)).mpr (LE.of_le hC (hk.mono hs) h₄)
  · exact (hA.le_iff' hC hsj.1 (hk.mono hs) hq.1 (hh.mono hs)).mpr
      ⟨h₃, (orders_κ hC).mono _ _ h₄ _ _ (hk.mono hs) (hh.mono hs) h₁.2⟩

/-- Conditions with tails born before a cut below `σ` have bounded parts. -/
theorem bdd_conds (hη : F.Cut σ η) : Bdd A (F.conds C (insert σ σ) σ) (F.conds C η j) := by
  intro c hc
  have hησ := hη.subset hσ
  have hs := insert_subset_κ hσ
  have had := hη.adm hσ hj hσj
  have hU := (adm_succ hσ hZ).seg
  obtain ⟨q, h, hq, hh, rfl⟩ := (mem_conds hC.mem had.seg.mem).mp hc
  have hr := pre_restrict hσ hq.1
  have hhκ := (hh.mono hησ).mono hs
  refine ⟨restrict q σ ∪ h, (mem_conds hC.mem had.seg.mem).mpr ⟨_, h, ⟨hr.1, hr.2.trans hσj⟩, hh,
    rfl⟩, (mem_conds hC.mem hU.mem).mpr ⟨_, h, hr, hh.mono hησ, rfl⟩, ?_, fun a ha haU hle ↦ ?_,
    fun y hy hyU hle ↦ ?_⟩
  · exact (hA.le_iff' hC hq.1 hhκ hr.1 hhκ).mpr (LE.of_le hC hhκ (F.le_restrict q hq.1 σ hσ))
  · obtain ⟨r, k, hr', hk, rfl⟩ := hC.exists_split hσ had.seg ha haU
    have h₁ := (hA.le_iff' hC hq.1 hhκ hr'.1 ((hk.mono hησ).mono hs)).mp hle
    exact (hA.le_iff' hC hr.1 hhκ hr'.1 ((hk.mono hησ).mono hs)).mpr
      (h₁.pre hC hσ (hh.mono hησ) (hk.mono hησ) hr')
  · obtain ⟨s, k, hs', he, hk, h₁, h₂⟩ := exists_glue hC hA hσ hZ hj hσj hq (hh.mono hησ) hyU hle
    obtain ⟨r, k', hr', hk', rfl⟩ := hC.exists_split hσ had.seg hy hyU
    have h₃ : k = k' := by
      have h₄ := above_union hr'.1 (hC.isTail hs (hk'.mono hησ))
      rw [he, above_union (by rw [restrict_union hr'.1 (hC.isTail hs (hk'.mono hησ))]
                              exact hr'.1) (hC.isTail hs hk)] at h₄
      exact h₄
    exact ⟨s ∪ k, (mem_conds hC.mem had.seg.mem).mpr ⟨s, k, hs', h₃ ▸ hk', rfl⟩, h₁, h₂⟩

/-- The bounded part of a reduct of a bounded condition is a reduct. -/
theorem redTo_bounded (hη : F.Cut σ η) (hq : F.Pre j q) (hh : InH C η h)
    (hp : p ∈ F.conds C (insert σ σ) σ) (hred : RedTo A.P A.le (F.conds C η j) (q ∪ h) p) :
    RedTo A.P A.le (F.conds C η j) (restrict q σ ∪ h) p := by
  have hησ := hη.subset hσ
  have hs := insert_subset_κ hσ
  have had := hη.adm hσ hj hσj
  have hr := pre_restrict hσ hq.1
  have hU := (adm_succ hσ hZ).seg
  refine ⟨(mem_conds hC.mem had.seg.mem).mpr ⟨_, h, ⟨hr.1, hr.2.trans hσj⟩, hh, rfl⟩,
    fun k' hk' hle ↦ ?_⟩
  obtain ⟨r, k, hr', hk, rfl⟩ := (mem_conds hC.mem had.seg.mem).mp hk'
  have hrσ := pre_restrict hσ hr'.1
  have hkκ := (hk.mono hησ).mono hs
  have hhκ := (hh.mono hησ).mono hs
  have h₁ := (hA.le_iff' hC hr'.1 hkκ hr.1 hhκ).mp hle
  have hk₁ : restrict r σ ∪ k ∈ F.conds C (insert σ σ) σ :=
    (mem_conds hC.mem hU.mem).mpr ⟨_, k, hrσ, hk.mono hησ, rfl⟩
  have h₂ : A.Le (restrict r σ ∪ k) (restrict q σ ∪ h) := (hA.le_iff' hC hrσ.1 hkκ hr.1 hhκ).mpr
    (h₁.pre hC hσ (hk.mono hησ) (hh.mono hησ) hr)
  obtain ⟨s, k₂, hs', he, hk₂, h₃, h₄⟩ := exists_glue hC hA hσ hZ hj hσj hq (hh.mono hησ) hk₁ h₂
  have h₅ : k₂ = k := by
    have h₄ := above_union hrσ.1 (hC.isTail hs (hk.mono hησ))
    rw [he, above_union (by rw [restrict_union hrσ.1 (hC.isTail hs (hk.mono hησ))]
                            exact hrσ.1) (hC.isTail hs hk₂)] at h₄
    exact h₄
  subst h₅
  obtain ⟨y, -, h₅, h₆⟩ := hred.2 (s ∪ k₂) ((mem_conds hC.mem had.seg.mem).mpr
    ⟨s, k₂, hs', hk, rfl⟩) h₄
  obtain ⟨t, l, ht, hl, h₇, h₈⟩ := hA.exists_bounded hC hσ hZ hk₁ hp (A.le_trans h₅ h₃) h₆
  obtain ⟨s', l', -, -, -, h₉, h₁₀⟩ := exists_glue hC hA hσ hZ hj hσj hr' (hk.mono hησ)
    ((mem_conds hC.mem hU.mem).mpr ⟨t, l, ht, hl, rfl⟩) h₇
  exact ⟨_, h₉.mem_left, h₁₀, A.le_trans h₉ h₈⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed
