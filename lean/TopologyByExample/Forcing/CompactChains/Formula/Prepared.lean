/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Presentation
public import TopologyByExample.Forcing.CompactChains.Formula.Basic

/-!
# A uniform description of the prepared levels

A point list specifies all the ultrafilter data for the point order.
Besides the decreasing sequence of levels we require each level to be
closed under adherence. The existence of the sets needed for lower
bounds follows from pointedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Formula

open TransitiveModel TreePoset FarRelationRows

theorem setting : Uniform.{u} fun V _ ρ ↦
    PointList V (ρ 0) (ρ 1) ∧ PointSetting V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      PointList V (ρ 0) (ρ 1) ∧ ρ 2 ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧
      (∀ ξ ∈ aleph1In V, At (ρ 2) ξ ∅) ∧
      (∀ ξ ∈ aleph1In V, ∀ β ∈ aleph1In V, ∀ α ∈ β, At (ρ 2) ξ β → At (ρ 2) ξ α) ∧
      (∀ β ∈ aleph1In V, ∃ ξ ∈ aleph1In V, At (ρ 2) ξ β) ∧
      ∀ δ ∈ aleph1In V, ∅ ∈ δ → ∀ K ∈ realsIn V, CompactPoints.Meets V (ρ 1) (ρ 2) δ K →
        ∃ ξ ∈ aleph1In V, (∀ α ∈ δ, At (ρ 2) ξ α) ∧
          ∀ A ∈ realsIn V, Far (ρ 0) A K → ¬ In (ρ 1) ξ A := by
    unfold CompactPoints.Meets At Far In realsIn
    uform_auto [pointList]
  refine h.of_iff fun V _ ρ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨S, hs, hz, ha, he, hc⟩
    refine ⟨S, S.toFarRel, S.far_empty, S.filt_mem, S.filt_sub,
      fun h ↦ (S.isUltra (S.in_reals h).1).nonempty h,
      fun h ↦ (S.isUltra (S.in_reals h).1).inter h,
      fun h ↦ (S.isUltra (S.in_reals h).1).up h, fun h ↦ (S.isUltra h).ultra,
      hρ 2, hs, fun h ↦ hz _ h, fun h h' ↦ ?_, fun h ↦ he _ h,
      fun h h₀ ↦ hc _ h h₀ _⟩
    obtain ⟨hξ, hβ⟩ := ZFSet.pair_mem_prod.mp (hs h')
    exact ha _ hξ _ hβ _ h h'
  · rintro ⟨S, P⟩
    exact ⟨S, P.seq_sub, fun _ ↦ P.at_zero, fun _ _ _ _ _ ↦ P.at_anti,
      fun _ ↦ P.exists_at, fun _ h h₀ _ ↦ P.common h h₀⟩

theorem levels : Uniform.{u} fun V _ ρ ↦ LevelClosed V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ α ∈ aleph1In V, ∀ x ∈ aleph1In V,
      (∀ A ∈ realsIn V, (∀ η ∈ aleph1In V, At (ρ 2) η α → In (ρ 1) η A) →
        ∀ a ∈ realsIn V, In (ρ 1) x a → ¬ Far (ρ 0) A a) → At (ρ 2) x α := by
    unfold At In Far realsIn
    uform_auto
  exact h.of_iff fun _ _ _ _ ↦ by
    simp only [LevelClosed, Adh, ZFSet.mem_sep, and_imp]

theorem close : Uniform.{u} fun V _ ρ ↦ Close V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Close At In Far realsIn
  uform_auto

theorem pointed : Uniform.{u} fun V _ ρ ↦ Pointed V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Pointed Inside Within At In Far co realsIn
  uform_auto

theorem prepared : Uniform.{u} fun V _ ρ ↦ Prepared V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (PointList V (ρ 0) (ρ 1) ∧ PointSetting V (ρ 0) (ρ 1) (ρ 2)) ∧
      LevelClosed V (ρ 0) (ρ 1) (ρ 2) ∧ CHIn V ∧ NoFree V (ρ 0) ∧
      Close V (ρ 0) (ρ 1) (ρ 2) ∧ Pointed V (ρ 0) (ρ 1) (ρ 2) :=
    setting.and (levels.and (FormulaMeta.u_chIn.and (noFree.and (close.and pointed))))
  refine h.of_iff fun _ _ _ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨⟨L, S⟩, hl, hc, hn, hC, hp⟩
    exact ⟨S, L, hl, hc, hn, hC, hp, S.supplied hp⟩
  · exact fun E ↦ ⟨⟨E.points, E.setting⟩, E.levels, E.ch, E.noFree, E.close, E.pointed⟩

end TopologyByExample.Forcing.CompactPoints.Cells.Formula
