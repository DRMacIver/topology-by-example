/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReflectIntervals

/-!
# Reflecting families of sets with arbitrarily late intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerReflect MillerGrouping

/-- At an early Miller stage, each member of D contains a family in
that stage satisfying the interval condition for all its functions. -/
theorem millerReflect_grouping (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) {D : ZFSet.{u}}
    (hd : D ∈ (M.extend _ hG).carrier)
    (hsmall : HasInjectionIn (M.extend _ hG).carrier D (aleph1In (M.extend _ hG).carrier))
    (h : ∀ d ∈ D, d ⊆ powersetIn (M.extend _ hG).carrier ZFSet.omega ∧
      ∀ f ∈ omegaFunsIn (M.extend _ hG).carrier, ∃ a ∈ d, Intervals f a) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∀ d ∈ D,
      ∃ E ∈ (millerReflectStage M hG hα).carrier, E ⊆ d ∧
        E ⊆ powersetIn (millerReflectStage M hG hα).carrier ZFSet.omega ∧
        ∀ f ∈ omegaFunsIn (millerReflectStage M hG hα).carrier, ∃ a ∈ E, Intervals f a := by
  obtain ⟨C, hc, S, hs, hss, hh, hcover⟩ := representatives (N := (M.extend _ hG).carrier)
    _ hG hd rfl hsmall
  have hgood : GoodNames M (M.extend _ hG).carrier G C S := fun σ hσ ↦
    ⟨(hh σ hσ).1, (hh σ hσ).2.1, h _ (hh σ hσ).2.2⟩
  obtain ⟨α, hα, ht⟩ := reflect_names M hG hCH hc hs hss hgood
  refine ⟨α, hα, fun d hd ↦ ?_⟩
  obtain ⟨σ, hσ, rfl⟩ := hcover d hd
  have hdef := trace_early_def M hG hα hc (hh σ hσ).1
  refine ⟨_, sep_mem_of_definable hdef (powersetIn_mem omega_mem), fun a ha ↦ ?_,
    ZFSet.sep_subset, fun f hf ↦ ?_⟩
  · obtain ⟨has, he⟩ := ZFSet.mem_sep.mp ha
    exact (trace_sound M hG hα hc (hh σ hσ).1 (hh σ hσ).2.1 he
      ((mem_powersetIn omega_mem).mp has).2).1
  · obtain ⟨a, ha, hi, he⟩ := ht σ hσ f hf
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, he⟩, hi⟩

end TopologyByExample.Forcing
