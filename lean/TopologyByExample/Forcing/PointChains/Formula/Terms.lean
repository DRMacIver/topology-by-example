/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Support
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# Uniform descriptions for the single-family order

The two projections from ordered pairs, sections of point families
and families of boxes are uniform terms. At one coordinate all families
of boxes have countable support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single.Formula

open TransitiveModel TreePoset CaptureFormula
open FarRelationRows (fst snd mem_fst mem_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {a b c : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem term_fst (ha : Term a) : Term fun V _ ρ ↦ fst (a V ρ) := by
  have h : Term.{u} fun _ _ ρ ↦ fst (ρ 0) := by
    refine Term.of_mem (fun _ _ _ h ↦ fst_mem (h 0)) ?_
    have h : Uniform.{u} fun V _ ρ ↦ ∃ x ∈ V, ∃ y ∈ V, ρ 1 = ZFSet.pair x y ∧ ρ 0 ∈ x := by
      uform_auto
    refine h.of_iff fun V _ ρ hρ ↦ ?_
    rw [mem_fst]
    refine ⟨fun ⟨x, _, y, _, h⟩ ↦ ⟨x, y, h⟩, fun ⟨x, y, h, hx⟩ ↦ ?_⟩
    change ρ 1 = ZFSet.pair x y at h
    obtain ⟨hxV, hyV⟩ := of_pair_mem (M := V) (h ▸ hρ 1)
    exact ⟨x, hxV, y, hyV, h, hx⟩
  exact h.substitute (.last ha)

theorem term_snd (ha : Term a) : Term fun V _ ρ ↦ snd (a V ρ) := by
  have h : Term.{u} fun _ _ ρ ↦ snd (ρ 0) := by
    refine Term.of_mem (fun _ _ _ h ↦ snd_mem (h 0)) ?_
    have h : Uniform.{u} fun V _ ρ ↦ ∃ x ∈ V, ∃ y ∈ V, ρ 1 = ZFSet.pair x y ∧ ρ 0 ∈ y := by
      uform_auto
    refine h.of_iff fun V _ ρ hρ ↦ ?_
    rw [mem_snd]
    refine ⟨fun ⟨x, _, y, _, h⟩ ↦ ⟨x, y, h⟩, fun ⟨x, y, h, hy⟩ ↦ ?_⟩
    change ρ 1 = ZFSet.pair x y at h
    obtain ⟨hxV, hyV⟩ := of_pair_mem (M := V) (h ▸ hρ 1)
    exact ⟨x, hxV, y, hyV, h, hy⟩
  exact h.substitute (.last ha)

theorem term_sec (ha : Term a) (hb : Term b) (hc : Term c) :
    Term fun V _ ρ ↦ sec V (a V ρ) (b V ρ) (c V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ sec V (ρ 0) (ρ 1) (ρ 2) := by
    refine Term.of_mem (fun V _ ρ h ↦ ?_) ?_
    · have hb := h 1
      have hc := h 2
      exact sep_mem_of_definable (by zfdef) (powersetIn_mem (h 0))
    · have h : Uniform.{u} fun V _ ρ ↦
          ρ 0 ∈ powersetIn V (ρ 1) ∧ ZFSet.pair (ρ 3) (ρ 0) ∈ ρ 2 := by uform_auto
      exact h.of_iff fun _ _ _ _ ↦ by rw [sec, ZFSet.mem_sep]
  exact h.substitute (.cons ha (.cons hb (.last hc)))

theorem term_boxes (ha : Term a) : Term fun V _ ρ ↦ bxs V (a V ρ) := by
  unfold bxs realsIn
  uform_auto [ha]

theorem one_fms : fms V {∅} = powersetIn V (bxs V {∅}) := by
  ext O
  have hx : ({∅} : ZFSet.{u}) ∈ V := singleton_mem (empty_mem V)
  rw [fms, ZFSet.mem_sep]
  exact and_iff_left_of_imp fun _ ↦ ⟨_, (mem_powersetIn hx).mpr ⟨hx, fun _ h ↦ h⟩,
    isCountableIn_singleton (empty_mem V), fun _ _ _ h _ _ _ ↦ h⟩

theorem family : Uniform.{u} fun V _ ρ ↦ IsPointFamilyIn V (ρ 0) (ρ 1) := by
  have h := Uniform.of_pure (familyAt_def.{u} 0 1 2)
  exact (h.substitute (.cons .omega (.cons (.var 0) (.last (.var 1))))).of_iff
    fun _ _ _ _ ↦ familyAt_iff

end TopologyByExample.Forcing.PointProduct.Single.Formula
