/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness5.Hull
import TopologyByExample.Forcing.TightnessModels.IncreasingEnumeration
import TopologyByExample.Wip.CountableTightness5.Closure

/-!
# Hereditarily separable spaces from families without left-separated sequences

If the points of a space on `ω₁` belong to a family of subsets of `ω₁` which is not left-separated,
then the space is hereditarily separable. Suppose that `L` has no countable dense subset. Then for
each `β < ω₁` some point `x β` of `L` has a neighbourhood without points of `L` below `β`. If `C` is
an uncountable set of ordinals closed under `x`, then the points `x β` for `β` in `C` form a
left-separated sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U Y L i : ZFSet.{u}}

/-- **Hereditary separability.** If all traces of points belong to a family which is not
left-separated, then each set of points has a countable dense subset. -/
theorem exists_countable_dense (hU : U ∈ V) (hi : i ∈ V) (hY : Y ∈ V)
    (hT : ∀ x ∈ aleph1In V, trace V U i x ∈ Y) (hn : ¬ LeftSeparatedIn V (aleph1In V) Y)
    (hL : L ∈ V) (hLs : L ⊆ aleph1In V) : ∃ D ∈ ctbl V (aleph1In V), D ⊆ L ∧
      ∀ x ∈ L, ∀ γ ∈ aleph1In V, At U i γ x → ∃ y ∈ D, At U i γ y := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  -- a point of `L` with a neighbourhood without points of `L` below `β`
  let Q (β x : ZFSet.{u}) : Prop := x ∈ L ∧ ∃ γ ∈ aleph1In V, ZFSet.pair i (ZFSet.pair γ x) ∈ U ∧
    ∀ y ∈ β, y ∈ L → ¬ ZFSet.pair i (ZFSet.pair γ y) ∈ U
  have hQ : Definable2 V Q := by unfold Q; zfdef
  have hQe (β) (hβ : β ∈ aleph1In V) : ∃ x ∈ aleph1In V, Q β x := by
    have hβV := trans h1 hβ
    have hD : ZFSet.sep (· ∈ L) β ∈ V := sep_mem_of_definable (by zfdef) hβV
    have hDL : ZFSet.sep (· ∈ L) β ⊆ L := fun _ h ↦ (ZFSet.mem_sep.mp h).2
    obtain ⟨x, hx, γ, hγ, h, h'⟩ := hno _ ((mem_ctbl h1).mpr ⟨hD, fun _ h ↦ hLs (hDL h),
      isCountableIn_of_subset hD hβV ZFSet.sep_subset (isCountableIn_of_mem_aleph1In hβ)⟩) hDL
    exact ⟨x, hLs hx, hx, γ, hγ, h, fun y hy hyL ↦ h' y (ZFSet.mem_sep.mpr ⟨hy, hyL⟩)⟩
  obtain ⟨f, hf, hff, hfQ⟩ := exists_selector_of_definable h1 h1 hQ hQe
  obtain ⟨C, hC, hC1, hCu, hCc⟩ := exists_closure_points (V := V)
    (Q := fun a η ↦ ∀ β ∈ a, (∀ x ∈ a, x = β) → ZFSet.pair β η ∈ f) (by zfdef) fun a ha ↦ by
      have ha1 := ((mem_finSubsetsIn_iff h1).mp ha).1
      by_cases h : ∃ β ∈ a, ∀ x ∈ a, x = β
      · obtain ⟨β, hβ, h⟩ := h
        exact ⟨_, apply_mem_codomain hff (ha1 hβ), fun β' hβ' _ ↦ h β' hβ' ▸
          mem_of_func hff (ha1 hβ')⟩
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun β hβ h' ↦ (h ⟨β, hβ, h'⟩).elim⟩
  have hfC {β δ} (hδ : δ ∈ C) (hβ : β ∈ δ) : apply f β ∈ δ := by
    have hβ1 := hO.isTransitive.mem_trans hβ (hC1 hδ)
    obtain ⟨η, hη, h⟩ := hCc δ hδ {β} ((mem_finSubsetsIn_iff h1).mpr
      ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hβ1, (Set.finite_singleton β).subset fun x hx ↦
        ZFSet.mem_singleton.mp hx⟩) fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hβ
    rwa [← ((pair_mem_func hff).mp (h β (ZFSet.mem_singleton.mpr rfl)
      fun x hx ↦ ZFSet.mem_singleton.mp hx)).2]
  obtain ⟨e, he, hef, hem, -⟩ := exists_increasing_enumeration hC hC1 hCu
  have hea {α} (hα : α ∈ aleph1In V) := apply_mem_codomain hef hα
  -- the sequence of traces
  obtain ⟨s, hs, hsf, hsP⟩ := exists_selector_of_definable h1 hY (P := fun α w ↦
    ∃ β ∈ aleph1In V, ZFSet.pair α β ∈ e ∧ ∃ x ∈ aleph1In V, ZFSet.pair β x ∈ f ∧
      ∀ γ ∈ aleph1In V, γ ∈ w ↔ ZFSet.pair i (ZFSet.pair γ x) ∈ U) (by zfdef) fun α hα ↦ by
        have hβ := hC1 (hea hα)
        have hx := apply_mem_codomain hff hβ
        exact ⟨_, hT _ hx, _, hβ, mem_of_func hef hα, _, hx, mem_of_func hff hβ,
          fun γ hγ ↦ mem_trace.trans (and_iff_right hγ)⟩
  have hsm {α γ} (hα : α ∈ aleph1In V) (hγ : γ ∈ aleph1In V) :
      γ ∈ apply s α ↔ At U i γ (apply f (apply e α)) := by
    obtain ⟨β, -, h2, x, -, h3, h4⟩ := hsP α hα
    rw [((pair_mem_func hef).mp h2).2] at h3
    rw [((pair_mem_func hff).mp h3).2] at h4
    exact h4 γ hγ
  refine hn ⟨s, hs, hsf, fun α hα ↦ ⟨_, apply_mem_codomain hsf hα, mem_of_func hsf hα, ?_⟩⟩
  obtain ⟨-, γ, hγ, h2, h3⟩ := hfQ _ (hC1 (hea hα))
  refine ⟨γ, (hsm hα hγ).mpr h2, fun β hβ w _ hβw ↦ ?_⟩
  have hβ1 := hO.isTransitive.mem_trans hβ hα
  rw [((pair_mem_func hsf).mp hβw).2, hsm hβ1 hγ]
  exact h3 _ (hfC (hea hα) (hem α hα β hβ)) (hfQ _ (hC1 (hea hβ1))).1

end TopologyByExample.Forcing.SpacePromise
