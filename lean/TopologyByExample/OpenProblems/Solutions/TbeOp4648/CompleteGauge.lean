/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic

/-!
# An isolated zero-distance class

Baire category gives a uniformly isolated zero-distance class in every complete
pseudometric on a nonempty countable set.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

/-- Some zero-distance equivalence class of a complete pseudometric on a countable set
is uniformly separated from its complement. -/
theorem exists_isolated_class {X : Type*} [Nonempty X] [Countable X] (p : X → X → ℝ)
    (hdiag : ∀ x, p x x = 0) (hsym : ∀ x y, p x y = p y x)
    (htri : ∀ x y z, p x z ≤ p x y + p y z)
    (hcomplete : ∀ s : ℕ → X,
      (∀ ε : ℝ, 0 < ε → ∃ N, ∀ m ≥ N, ∀ n ≥ N, p (s m) (s n) < ε) →
        ∃ x : X, ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, p (s n) x < ε) :
    ∃ a : X, ∃ r > 0, ∀ x y : X, p x y < r → (p x a = 0 ↔ p y a = 0) := by
  let : PseudoMetricSpace X :=
    { dist := p, dist_self := hdiag, dist_comm := hsym, dist_triangle := htri }
  have : CompleteSpace X := Metric.complete_of_cauchySeq_tendsto fun s hs ↦ by
    obtain ⟨x, hx⟩ := hcomplete s (Metric.cauchySeq_iff.mp hs)
    exact ⟨x, Metric.tendsto_atTop.mpr hx⟩
  let C (x : X) := {y : X | p y x = 0}
  have hC (x : X) : IsClosed (C x) :=
    isClosed_eq (f := fun y : X ↦ dist y x) (continuous_id.dist continuous_const) continuous_const
  have hcover : ⋃ x, C x = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hdiag y⟩
  obtain ⟨a, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hC hcover
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hz)
  have hza : p z a = 0 := interior_subset hz
  have hforward (x y : X) (hxy : p x y < r) (hx : p x a = 0) : p y a = 0 := by
    apply hball
    change p y z < r
    have h₁ := htri y x z
    have h₂ := htri x a z
    rw [hsym y x] at h₁
    rw [hx, hsym a z, hza] at h₂
    linarith
  exact ⟨a, r, hr, fun x y hxy ↦
    ⟨hforward x y hxy, hforward y x ((hsym x y) ▸ hxy)⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4648
