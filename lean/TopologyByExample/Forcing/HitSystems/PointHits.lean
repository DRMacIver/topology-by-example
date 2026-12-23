/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Hits by single points

A system of neighbourhoods on `ω₁` has hits of width `1` if and only if, for each set of countable
ordinals not covered by finitely many sets of the system, all late points belong to its closure.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit

/-- All late points belong to the closure of each set which is not covered by finitely many sets of
the system. -/
@[expose] def HitsPoints (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ aleph1In N → (∀ c ∈ codes N, ∃ y ∈ Y, ¬ Cov N T c y) →
    ∃ β ∈ aleph1In N, ∀ a ∈ aleph1In N, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ y ∈ Y, Nb T a n y

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

/-- The systems with hits of width `1` are those in which the sets of points not covered by finitely
many sets of the system have all late points in their closure. -/
theorem isHitIn_one_iff_hitsPoints : IsHitIn 1 N T ↔ HitsPoints N T := by
  constructor
  · intro h Y hY hYs hYl
    have hd : Definable1 N fun F ↦ ∃ y ∈ Y, y ∈ F ∧ ∀ x ∈ F, x = y := by zfdef
    have hS {F : ZFSet.{u}} : F ∈ ZFSet.sep (fun F ↦ ∃ y ∈ Y, y ∈ F ∧ ∀ x ∈ F, x = y)
        (finSets N) ↔ ∃ y ∈ Y, F = {y} := by
      refine ZFSet.mem_sep.trans ⟨fun ⟨_, y, hy, hyF, h⟩ ↦ ⟨y, hy, ZFSet.ext fun x ↦
        ⟨fun hx ↦ ZFSet.mem_singleton.mpr (h x hx), fun hx ↦ ZFSet.mem_singleton.mp hx ▸ hyF⟩⟩, ?_⟩
      rintro ⟨y, hy, rfl⟩
      exact ⟨mem_finSets.mpr ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hYs hy, by simp⟩, y, hy,
        ZFSet.mem_singleton.mpr rfl, fun x ↦ ZFSet.mem_singleton.mp⟩
    obtain ⟨β, hβ, hl⟩ := h _ (sep_mem_of_definable hd finSets_mem) ZFSet.sep_subset
      (.inr ⟨1, le_rfl, fun F hF ↦ by
        obtain ⟨y, -, rfl⟩ := hS.mp hF
        simp⟩) fun c hc ↦ by
          obtain ⟨y, hy, hcy⟩ := hYl c hc
          exact ⟨_, hS.mpr ⟨y, hy, rfl⟩, fun x hx hcx ↦ hcy (ZFSet.mem_singleton.mp hx ▸ hcx)⟩
    refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
    obtain ⟨F, hF, hFa⟩ := hl a ha hβa n hn
    obtain ⟨y, hy, rfl⟩ := hS.mp hF
    exact ⟨y, hy, hFa y (ZFSet.mem_singleton.mpr rfl)⟩
  · intro h Y hY hYs hYn hYu
    have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N :=
      isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero omega_mem_aleph1In
    by_cases hY0 : ∅ ∈ Y
    · exact ⟨∅, h0, fun _ _ _ _ _ ↦ ⟨∅, hY0, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩⟩
    obtain ⟨hw, -⟩ | ⟨k, hk, hYk⟩ := hYn
    · exact (ENat.one_ne_top hw).elim
    have hW := aleph1In_mem (M := N)
    obtain ⟨β, hβ, hl⟩ := h (ZFSet.sep (fun y ↦ ∃ F ∈ Y, y ∈ F) (aleph1In N))
      (sep_mem_of_definable (by zfdef) hW) ZFSet.sep_subset fun c hc ↦ by
        obtain ⟨F, hF, hcF⟩ := hYu c hc
        obtain ⟨y, hy⟩ := (ZFSet.eq_empty_or_nonempty F).resolve_left fun he ↦ hY0 (he ▸ hF)
        exact ⟨y, ZFSet.mem_sep.mpr ⟨(mem_finSets.mp (hYs hF)).1 hy, F, hF, hy⟩, hcF y hy⟩
    refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
    obtain ⟨y, hy, hay⟩ := hl a ha hβa n hn
    obtain ⟨-, F, hF, hyF⟩ := ZFSet.mem_sep.mp hy
    refine ⟨F, hF, fun x hx ↦ ?_⟩
    exact Set.encard_le_one_iff.mp ((hYk F hF).trans hk) x y hx hyF ▸ hay

end TopologyByExample.Forcing.SubOstaszewski
