/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Growth

/-!
# Closing a countable initial segment under choices

Number the data by countable ordinals. A club of initial segments
contains witnesses for all requests whose parameters are already
available in the segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CaptureVertices

/-- Numbering a collection by countable ordinals. -/
structure Ranked (V : Set ZFSet.{u}) [TransitiveModel V] (B r : ZFSet.{u}) : Prop where
  /-- The collection belongs to the model. -/
  mem : B ∈ V
  /-- The numbering belongs to the model. -/
  graph : r ∈ V
  /-- Each member has a distinct countable ordinal. -/
  inj : IsInjection B (aleph1In V) r

/-- The part with ordinal number less than the given stage. -/
def early (B r δ : ZFSet.{u}) := ZFSet.sep (fun x ↦ apply r x ∈ δ) B

variable {r δ x y : ZFSet.{u}}

theorem mem_early : x ∈ early B r δ ↔ x ∈ B ∧ apply r x ∈ δ := ZFSet.mem_sep

theorem early_sub : early B r δ ⊆ B := ZFSet.sep_subset

namespace Ranked

variable (h : Ranked V B r)
include h

theorem rank (hx : x ∈ B) : apply r x ∈ aleph1In V := apply_mem_codomain h.inj.1 hx

theorem appears (hx : x ∈ B) : ∀ᶠ δ in clubs V, x ∈ early B r δ :=
  (club_above (h.rank hx)).mono fun _ he ↦ mem_early.mpr ⟨hx, he⟩

theorem growth : Growth V (early B r) := by
  have hm := h.graph
  have hb := h.mem
  have he : Definable2 V fun δ x ↦ x ∈ early B r δ := by
    simp_rw [mem_early]
    zfdef [def_app, app_mem]
  have hv {δ} (hd : δ ∈ aleph1In V) : early B r δ ∈ V := by
    have ht := trans aleph1In_mem hd
    exact sep_mem_of_definable (by zfdef [def_app, app_mem]) h.mem
  refine ⟨fun _ hd ↦ hv hd, he, ?_, fun _ _ hs _ hx ↦
    mem_early.mpr ⟨early_sub hx, hs (mem_early.mp hx).2⟩, ?_⟩
  · intro δ hd
    have ht := trans aleph1In_mem hd
    have hd' : Definable2 V fun x y ↦ y = apply r x := by zfdef [def_app, app_mem]
    obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (hv hd) ht hd'
      (fun x hx ↦ ⟨_, (mem_early.mp hx).2, rfl⟩)
    refine isCountableIn_of_hasInjectionIn (hv hd) ht
      ⟨_, hf, isInjection_of_apply_inj hff ?_⟩ (isCountableIn_of_mem_aleph1In hd)
    intro x hx y hy hxy
    exact h.inj.apply_inj (early_sub hx) (early_sub hy)
      ((he x hx).symm.trans (hxy.trans (he y hy)))
  intro δ hd x hx
  obtain ⟨η, hη, h⟩ := enlarge_in hd (mem_early.mp hx).2
  exact ⟨_, hη, mem_early.mpr ⟨early_sub hx, h⟩⟩

/-- A definable relation has early witnesses for all early inputs on a club. -/
theorem choose {F : ZFSet.{u} → ZFSet.{u}} (hf : Growth V F)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R) :
    ∀ᶠ δ in clubs V, ∀ x ∈ F δ, (∃ y ∈ B, R x y) → ∃ y ∈ early B r δ, R x y := by
  let Q (x η : ZFSet.{u}) := (∃ y ∈ B, R x y) → ∃ y ∈ B, apply r y = η ∧ R x y
  have hb := h.mem
  have hg := h.graph
  have hq : Definable2 V Q := by unfold Q; zfdef [hr, def_app, app_mem]
  have hh (δ) (_ : δ ∈ aleph1In V) (x) (_ : x ∈ F δ) : ∃ η ∈ aleph1In V, Q x η := by
    by_cases he : ∃ y ∈ B, R x y
    · obtain ⟨y, hy, he⟩ := he
      exact ⟨_, h.rank hy, fun _ ↦ ⟨_, hy, rfl, he⟩⟩
    exact ⟨_, omega_subset_aleph1In ZFSet.omega_zero, fun h ↦ (he h).elim⟩
  filter_upwards [hf.reflect hq hh] with δ he x hx hv
  obtain ⟨η, hη, hr⟩ := he x hx
  obtain ⟨y, hy, rfl, h⟩ := hr hv
  exact ⟨_, mem_early.mpr ⟨hy, hη⟩, h⟩

end Ranked

end TopologyByExample.Forcing.CaptureSmall
