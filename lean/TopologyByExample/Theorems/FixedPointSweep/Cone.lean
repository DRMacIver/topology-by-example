/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Mix
import Mathlib.Tactic.Module

/-!
# Coning a set carried by affine flats

Coning each flat to the same point raises the dimension bound by
at most one. This controls dual blocks without counting flags.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m k : ℕ} {S : Set (V m)}

/-- Union of the closed segments from a vertex to the indicated set. -/
def cone (c : V m) (S : Set (V m)) :=
  (fun p : ℝ × V m ↦ mix p.1 p.2 c) '' (Icc (0 : ℝ) 1 ×ˢ S)

theorem compact_cone (c : V m) (h : IsCompact S) : IsCompact (cone c S) :=
  (isCompact_Icc.prod h).image (by fun_prop)

theorem flats_cone (c : V m) (h : OnFlats k S) : OnFlats (k + 1) (cone c S) := by
  obtain ⟨T, ht, hd, he⟩ := h
  let f (p : V m × Submodule ℝ (V m)) := (c, p.2 ⊔ Submodule.span ℝ {p.1 - c})
  refine ⟨_, ht.image f, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    have hv : Module.finrank ℝ (Submodule.span ℝ {p.1 - c}) ≤ 1 := by
      simpa using finrank_span_le_ncard (R := ℝ) _ (Set.finite_singleton (p.1 - c))
    exact (p.2.finrank_add_le_finrank_add_finrank _).trans (Nat.add_le_add (hd p hp) hv)
  · rintro _ ⟨⟨t, x⟩, ⟨_, hx⟩, rfl⟩
    obtain ⟨p, hp, hy⟩ := he x hx
    refine ⟨_, mem_image_of_mem f hp, ?_⟩
    change mix t x c - c ∈ p.2 ⊔ Submodule.span ℝ {p.1 - c}
    rw [show mix t x c - c = t • ((x - p.1) + (p.1 - c)) by unfold mix; module]
    exact Submodule.smul_mem _ _ (Submodule.add_mem _ (Submodule.mem_sup_left hy)
      (Submodule.mem_sup_right (Submodule.subset_span (mem_singleton _))))

end TopologyByExample.FixedPointIndex.Sweep
