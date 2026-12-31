/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Presentation
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Matching by the visible parts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O R R' z z' δ p q t : ZFSet.{u}}

variable {d : Presentation V O R z} {d' : Presentation W O R' z'}

/-- Two conditions have identical visible parts. -/
@[expose] def Matches (V W : Set ZFSet.{u}) (z z' δ p q : ZFSet.{u}) : Prop :=
  ∃ t, View V z δ p t ∧ View W z' δ q t

theorem Presentation.view_hechler (h : d.H) :
    View V z δ p t ↔ ∃ f, Hechler.Code V d.e p t f := by
  obtain ⟨ha, hp, -⟩ := d.hechler h
  rw [d.view_iff, ha, hp]
  simp only [cut, h.2, ne_eq, not_true_eq_false, and_false, ite_false]
  constructor
  · rintro ⟨s, hs, F, hf, hc, rfl⟩
    exact ⟨_, hs, hf, hc⟩
  · rintro ⟨F, hs, hf, hc⟩
    exact ⟨_, hs, _, hf, hc, rfl⟩

theorem match_hechler (h : d.H) (h' : d'.H) :
    Matches V W z z' δ p q ↔ Hechler.Match V W d.e d'.e p q := by
  simp only [Matches, Presentation.view_hechler h, Presentation.view_hechler h']
  exact ⟨fun ⟨t, ⟨f, hv⟩, g, hw⟩ ↦ ⟨t, f, g, hv, hw⟩,
    fun ⟨t, f, g, hv, hw⟩ ↦ ⟨t, ⟨f, hv⟩, g, hw⟩⟩

theorem Presentation.view_free (h : d.F) :
    View V z δ p t ↔ ∃ s f, FreePoset.Code V d.S d.e p s f ∧ t = s ∩ δ := by
  obtain ⟨-, ha, hp, -⟩ := d.free h
  rw [d.view_iff, ha, hp]
  simp only [cut, ite_eq_left (show d.n = ∅ ∧ d.S ≠ ∅ from h)]
  exact ⟨fun ⟨s, hs, f, hf, hc, eq⟩ ↦ ⟨s, f, ⟨hs, hf, hc⟩, eq⟩,
    fun ⟨s, f, ⟨hs, hf, hc⟩, eq⟩ ↦ ⟨s, hs, f, hf, hc, eq⟩⟩

theorem match_free (h : d.F) (h' : d'.F) :
    Matches V W z z' δ p q ↔ FreePoset.Match V W d.S d'.S d.e d'.e δ p q := by
  simp only [Matches, Presentation.view_free h, Presentation.view_free h']
  exact ⟨fun ⟨t, ⟨s, f, hv, h₁⟩, a, g, hw, h₂⟩ ↦ ⟨s, f, a, g, hv, hw, h₁.symm.trans h₂⟩,
    fun ⟨s, f, a, g, hv, hw, e⟩ ↦ ⟨_, ⟨s, f, hv, rfl⟩, a, g, hw, e⟩⟩

theorem Presentation.view_sep (h : d.Q) (hp : p ∈ O) :
    View V z δ p t ↔ t = FarRelationRows.fst (apply d.e p) := by
  obtain ⟨-, ha, hb, hc⟩ := d.separate h
  have hp' : p ∈ aleph1In V := by rwa [d.ordinal]
  rw [d.view_iff, ha, hb]
  simp only [cut, ite_eq_right (show ¬ (d.n = ∅ ∧ d.S ≠ ∅) from fun a ↦ h a.1),
    pair_mem_iff_apply_eq hc.func hp']
  constructor
  · rintro ⟨a, -, E, -, eq, rfl⟩
    rw [eq, FarRelationRows.fst_pair]
  · obtain ⟨a, ha, E, hE, eq, -⟩ := exists_of_mem_sepP (hc.mem hp')
    intro ht
    rw [eq, FarRelationRows.fst_pair] at ht
    exact ⟨_, ha, _, hE, eq, ht⟩

theorem match_sep (h : d.Q) (h' : d'.Q) (hp : p ∈ O) (hq : q ∈ O) :
    Matches V W z z' δ p q ↔ MatchQ V W d.e d'.e p q := by
  simp only [Matches, Presentation.view_sep h hp, Presentation.view_sep h' hq, MatchQ,
    exists_eq_left]

end TopologyByExample.Forcing.FreeQSet
