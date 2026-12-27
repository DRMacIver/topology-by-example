/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSections
public import TopologyByExample.Spaces.JonesGraphOrder

/-!
# Horizontal sections determine self-homeomorphisms

Fixing a whole horizontal section fixes a horizontally dense
set. Its complement contains no connected subset of two or more
points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Example

variable (A : Example)

theorem intermediate_height (y : ℝ) {a b : ℝ} (h : a < b) :
    ∃ p : A.graph, p.val.2 = y ∧ a < A.axis p ∧ A.axis p < b := by
  obtain ⟨t, ht, ha⟩ := (A.level_bernstein y).dense.inter_open_nonempty
    (Ioo a b) isOpen_Ioo (nonempty_Ioo.mpr h)
  exact ⟨⟨(t, y), ha⟩, rfl, ht⟩

theorem pins {e : A.graph ≃ₜ A.graph} {y : ℝ}
    (h : ∀ p : A.graph, p.val.2 = y → e p = p) : e = Homeomorph.refl A.graph := by
  rcases orientation e with hi | hi
  · refine Homeomorph.ext fun p ↦ A.axis.injective ?_
    rcases lt_trichotomy (A.axis (e p)) (A.axis p) with ht | ht | ht
    · obtain ⟨z, hz, h₁, h₂⟩ := A.intermediate_height y ht
      have he := hi z p h₂
      rw [h _ hz] at he
      exact (h₁.not_gt he).elim
    · exact ht
    obtain ⟨z, hz, h₁, h₂⟩ := A.intermediate_height y ht
    have he := hi p z h₁
    rw [h _ hz] at he
    exact (h₂.not_gt he).elim
  obtain ⟨p, hp, -, hp'⟩ := A.intermediate_height y neg_one_lt_zero
  obtain ⟨q, hq, hq', -⟩ := A.intermediate_height y zero_lt_one
  have he := hi p q (hp'.trans hq')
  rw [h _ hp, h _ hq] at he
  exact ((hp'.trans hq').not_gt he).elim

theorem off_level (y : ℝ) {V : Set A.graph} (hv : IsPreconnected V)
    (hs : ∀ p ∈ V, p.val.2 ≠ y) : V.Subsingleton := by
  have bound (p q : A.graph) (hp : p ∈ V) (hq : q ∈ V) : A.axis q ≤ A.axis p := by
    by_contra! ht
    obtain ⟨z, hz, h₁, h₂⟩ := A.intermediate_height y ht
    obtain ⟨w, hw, he⟩ := hv.intermediate_value hp hq A.continuous_axis.continuousOn
      (show A.axis z ∈ Icc (A.axis p) (A.axis q) from ⟨h₁.le, h₂.le⟩)
    exact hs z (A.axis.injective he ▸ hw) hz
  exact fun p hp q hq ↦ A.axis.injective ((bound q p hq hp).antisymm (bound p q hp hq))

end Example

end TopologyByExample.JonesGraph
