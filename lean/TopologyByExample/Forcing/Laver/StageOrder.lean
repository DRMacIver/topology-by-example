/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.StageBasic

/-!
# Comparison at a successor coordinate

A refinement of a successor condition must refine its restriction
and force the corresponding comparison at the last coordinate.
Transitivity of this last comparison follows from the two-step order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverAgreement

open TransitiveModel


namespace Stage

variable (s : Stage.{u})

variable {p q r : ZFSet.{u}}

/-- The name at the last coordinate and its typing in the earlier forcing. -/
theorem coord (hp : p ∈ s.post.P) (ha : s.α ∈ dom p) :
    apply p s.α ∈ s.Q.B ∧ ForcesMem s.pre (restrict p s.α) (apply p s.α) s.Q.qP :=
  ((mem_csIterP (laverIterSpec s.M) s.hi).mp hp).2.2.2.2 _ (ZFSet.mem_insert _ _) ha

/-- Restricting a condition from the later order fixes it if it is
already a condition of the earlier order. -/
theorem restrict_old (hp : p ∈ s.pre.P) : restrict p s.α = p := by
  have h := (mem_csIterP (laverIterSpec s.M) s.lo).mp hp
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
  obtain ⟨x, y, rfl⟩ := h.2.1.1 _ hz
  exact pair_mem_restrict.mpr ⟨hz, h.2.2.1 (mem_dom.mpr ⟨y, hz⟩)⟩

/-- A comparison with an earlier condition restricts to a comparison
with that same condition. -/
theorem le_old (hp : p ∈ s.pre.P) (h : s.post.Le r p) :
    s.pre.Le (restrict r s.α) p := by
  have hr := csIter_le_restrict (laverIterSpec s.M) s.lo s.hi h
  rwa [s.restrict_old hp] at hr

/-- It suffices to compare with the restriction, and if the last
coordinate is present, to force the remaining comparison as well. -/
theorem le_of_restrict (hp : p ∈ s.post.P) (h : s.post.Le r (restrict p s.α))
    (hf : s.α ∈ dom p → s.α ∈ dom r ∧
      ForcesMem s.pre (restrict r s.α) (opairName ∅ (apply r s.α) (apply p s.α)) s.Q.qLe) :
    s.post.Le r p := by
  have hpr := (mem_csIterP (laverIterSpec s.M) s.hi).mp hp
  have hle := (csIterPoset_le_iff (laverIterSpec s.M) s.hi).mp h
  have hmem (β) (hβ : β ∈ s.α) (hd : β ∈ dom p) : β ∈ dom (restrict p s.α) := by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hd, hβ⟩
  refine (csIterPoset_le_iff (laverIterSpec s.M) s.hi).mpr
    ⟨h.mem_left, hp, fun β hβ ↦ ?_, fun β hb hβ ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp (hpr.2.2.1 hβ) with rfl | h'
    · exact (hf hβ).1
    exact hle.2.2.1 (hmem _ h' hβ)
  rcases ZFSet.mem_insert_iff.mp hb with rfl | h'
  · exact (hf hβ).2
  have he := hle.2.2.2 β hb (hmem _ h' hβ)
  rwa [apply_restrict hpr.2.1 hβ h'] at he

/-- Combine a forced comparison with a refinement of its stronger
side by passing to the two-step order. -/
theorem le_of_forced (hp : p ∈ s.post.P) (ha : s.α ∈ dom p)
    (hpr : restrict p s.α ∈ s.pre.P) (hrp : s.post.Le r (restrict p s.α))
    (hrq : s.post.Le r q) (haq : s.α ∈ dom q)
    (hf : ForcesMem s.pre (restrict r s.α)
      (opairName ∅ (apply q s.α) (apply p s.α)) s.Q.qLe) :
    s.post.Le r p := by
  have hle := (csIterPoset_le_iff (laverIterSpec s.M) s.hi).mp hrq
  have har := hle.2.2.1 haq
  have h₁ : s.pre.Le (restrict r s.α) (restrict q s.α) :=
    csIter_le_restrict (laverIterSpec s.M) s.lo s.hi hrq
  have h₂ : s.pre.Le (restrict r s.α) (restrict p s.α) := s.le_old hpr hrp
  have h₃ := hle.2.2.2 s.α (ZFSet.mem_insert _ _) haq
  let F (v : ZFSet.{u}) := ZFSet.pair (restrict r s.α) (apply v s.α)
  let P := twoStepPoset s.M s.pre s.Q
  have hmem (v) (hv : v ∈ s.post.P) (ha : s.α ∈ dom v)
      (he : s.pre.Le (restrict r s.α) (restrict v s.α)) : F v ∈ P.P :=
    mem_twoStepP.mpr ⟨he.mem_left, (s.coord hv ha).1, (s.coord hv ha).2.mono he⟩
  have hr := s.pre.le_refl _ h₁.mem_left
  have hq := hmem _ hrq.mem_right haq h₁
  have h₄ : P.Le (F r) (F q) := twoStepPoset_le_iff.mpr
    ⟨hmem _ hrq.mem_left har hr, hq, hr, h₃⟩
  have h₅ : P.Le (F q) (F p) := twoStepPoset_le_iff.mpr
    ⟨hq, hmem _ hp ha h₂, hr, hf⟩
  exact s.le_of_restrict hp hrp fun _ ↦
    ⟨har, (twoStepPoset_le_iff.mp (h₄.trans h₅)).2.2.2⟩

end Stage

end TopologyByExample.Forcing.LaverAgreement
