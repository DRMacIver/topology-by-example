/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.LineMotion

/-!
# Moving a graph by a controlled homeomorphism

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.Banach.Shrinking

variable {E : Type*} [MetricSpace E] [AddCommGroup E] [Module ℝ E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

/-- Two sufficiently close graphs differ by a small homeomorphism that
preserves the parameter. Closeness need only be measured in the range. -/
theorem exists_graph_motion (P : Type*) [TopologicalSpace P] {U : Set (E × E)}
    (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ V : Set (E × E), IsOpen V ∧ (∀ x, (x, x) ∈ V) ∧
      ∀ a b : P → E, Continuous a → Continuous b → (∀ p, (a p, b p) ∈ V) →
        ∃ e : E × P ≃ₜ E × P, (∀ p, e (a p, p) = (b p, p)) ∧
          ∀ u, (u.1, (e u).1) ∈ U := by
  obtain ⟨m, hm, hp, hz, hs⟩ := exists_step_size ho hd
  obtain ⟨b, hb, hbb, hL, V, hV, h0, h1⟩ := exists_line_bound hm hp hz
  refine ⟨(fun p : E × E ↦ (p.1, p.2 - p.1)) ⁻¹' V,
    hV.preimage (continuous_fst.prodMk (continuous_snd.sub continuous_fst)),
    fun x ↦ by simpa using h0 x, ?_⟩
  intro f g hf hg hv
  obtain ⟨e, he⟩ := exists_line_motion (hg.sub hf) hb hL
  refine ⟨e, fun p ↦ ?_, ?_⟩
  · rw [he]
    simp [h1 (f p, g p - f p) (hv p)]
  rintro ⟨x, p⟩
  rw [he]
  exact hs x (g p - f p)
    ⟨b (x, g p - f p), (hbb _).1.le, (hbb _).2.1⟩ (hbb _).2.2

end TopologyByExample.Banach.Shrinking
