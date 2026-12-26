/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Encode

/-!
# Cantor–Bernstein for an inclusion in a transitive model

Given an injection from Y to a subset κ, move just the elements of
the least forward invariant set containing the complement of κ.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ Y f : ZFSet.{u}}

private theorem invariant (hk : κ ∈ V) (hy : Y ∈ V) (hs : κ ⊆ Y)
    (hm : f ∈ V) (hf : IsInjection Y κ f) :
    ∃ R ∈ V, R ⊆ Y ∧ ∀ y ∈ Y, y ∈ R ↔ y ∉ κ ∨ ∃ x ∈ R, ZFSet.pair x y ∈ f := by
  let Closed (Z : ZFSet.{u}) := (∀ x ∈ Y, x ∉ κ → x ∈ Z) ∧
    ∀ x ∈ Z, ∀ y ∈ κ, ZFSet.pair x y ∈ f → y ∈ Z
  have hc : Definable1 V Closed := by
    unfold Closed
    zfdef
  let R := ZFSet.sep (fun x ↦ ∀ Z ∈ V, Closed Z → x ∈ Z) Y
  have hr : R ∈ V := sep_mem_of_definable (by zfdef [hc]) hy
  have hry : R ⊆ Y := fun _ h ↦ (ZFSet.mem_sep.mp h).1
  have hu : Closed R := by
    refine ⟨fun x hx hn ↦ ZFSet.mem_sep.mpr ⟨hx, fun _ _ h ↦ h.1 _ hx hn⟩, ?_⟩
    intro x hx y hy' h
    exact ZFSet.mem_sep.mpr ⟨hs hy', fun Z hz hc' ↦
      hc'.2 _ ((ZFSet.mem_sep.mp hx).2 Z hz hc') _ hy' h⟩
  let S := ZFSet.sep (fun y ↦ y ∉ κ ∨ ∃ x ∈ R, ZFSet.pair x y ∈ f) Y
  have hsm : S ∈ V := sep_mem_of_definable (by zfdef) hy
  have hsr : S ⊆ R := by
    intro y h
    obtain ⟨hy', h⟩ := ZFSet.mem_sep.mp h
    rcases h with hn | ⟨x, hx, he⟩
    · exact hu.1 _ hy' hn
    exact hu.2 _ hx _ (ZFSet.pair_mem_prod.mp (hf.1.1 he)).2 he
  have hsc : Closed S :=
    ⟨fun _ hx hn ↦ ZFSet.mem_sep.mpr ⟨hx, .inl hn⟩, fun x hx _ hy he ↦
      ZFSet.mem_sep.mpr ⟨hs hy, .inr ⟨x, hsr hx, he⟩⟩⟩
  exact ⟨_, hr, hry, fun _ h ↦
    ⟨fun hx ↦ (ZFSet.mem_sep.mp ((ZFSet.mem_sep.mp hx).2 _ hsm hsc)).2,
      fun hh ↦ hsr (ZFSet.mem_sep.mpr ⟨h, hh⟩)⟩⟩

/-- A set containing κ and injecting into κ has a bijection from κ in the model. -/
theorem reindex (hk : κ ∈ V) (hy : Y ∈ V) (hs : κ ⊆ Y) (hi : HasInjectionIn V Y κ) :
    HasBijectionIn V κ Y := by
  obtain ⟨f, hm, hf⟩ := hi
  obtain ⟨R, hr, hRy, hu⟩ := invariant hk hy hs hm hf
  let P (x y : ZFSet.{u}) := (x ∈ R ∧ ZFSet.pair x y ∈ f) ∨ (x ∉ R ∧ x = y)
  have hd : Definable2 V P := by
    unfold P
    zfdef
  have total : ∀ x ∈ Y, ∃ y ∈ κ, P x y := by
    intro x hx
    by_cases h : x ∈ R
    · exact ⟨_, apply_mem_codomain hf.1 hx, .inl ⟨h, edge hf.1 hx⟩⟩
    exact ⟨x, Classical.byContradiction fun hn ↦ h ((hu _ hx).mpr (.inl hn)), .inr ⟨h, rfl⟩⟩
  obtain ⟨g, hg, hg', hp⟩ := exists_selector_of_definable hy hk hd total
  have he {x y} (hx : x ∈ Y) (hxy : ZFSet.pair x y ∈ g) : P x y :=
    apply_eq_of_mem (isFunction_of_isFunc hg') hxy ▸ hp x hx
  apply hasBijectionIn_symm hy hk
  refine ⟨_, hg, ⟨hg', ?_⟩, hg', ?_⟩
  · intro x hx y hy' z hz h₁ h₂
    rcases he hx h₁ with ⟨hxr, hxf⟩ | ⟨hxr, rfl⟩ <;>
      rcases he hy' h₂ with ⟨hyr, hyf⟩ | ⟨hyr, hey⟩
    · exact hf.2 _ hx _ hy' _ hz hxf hyf
    · subst y
      exact (hyr ((hu _ (hs hz)).mpr (.inr ⟨_, hxr, hxf⟩))).elim
    · exact (hxr ((hu _ hx).mpr (.inr ⟨_, hyr, hyf⟩))).elim
    exact hey.symm
  intro y hy'
  by_cases h : y ∈ R
  · obtain ⟨x, hx, hxy⟩ := ((hu _ (hs hy')).mp h).resolve_left (not_not.mpr hy')
    have hx' := hRy hx
    have hgx := (hp x hx').resolve_right (fun hn ↦ hn.1 hx)
    have eq := (isFunction_of_isFunc hf.1).2 _ _ _ hgx.2 hxy
    exact ⟨_, hx', eq ▸ edge hg' hx'⟩
  have eq := ((hp y (hs hy')).resolve_left (fun ha ↦ h ha.1)).2
  have hyy := edge hg' (hs hy')
  rw [← eq] at hyy
  exact ⟨y, hs hy', hyy⟩

end TopologyByExample.Forcing.IncidenceTable
