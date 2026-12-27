/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinSeparators
public import Mathlib.Topology.Algebra.Indicator

/-!
# A clopen test for continuous Urysohn separation

A locally constant choice of separating clopen sets supplies
continuous variation in the uniform norm.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.UrysohnSeparators

open Set Filter Topology

/-- One may choose only two-valued functions if a clopen set separating
each ordered pair can be chosen locally constantly. -/
theorem strong_of_clopen {X : Type*} [TopologicalSpace X] [T2Space X]
    (V : Pairs X → Set X) (hc : ∀ p, IsClopen (V p))
    (hs : ∀ p, p.val.1 ∈ V p ∧ p.val.2 ∉ V p)
    (hl : ∀ p, ∀ᶠ q in 𝓝 p, V q = V p) : Strong X := by
  let f (p : Pairs X) : C(X, ℝ) :=
    ⟨(V p).indicator (fun _ ↦ 1), (hc p).continuous_indicator continuous_const⟩
  refine ⟨inferInstance, f, fun p ↦ ⟨1, fun x ↦ ?_⟩, fun p ↦ ?_, fun p ε hε ↦ ?_⟩
  · by_cases h : x ∈ V p <;> simp [f, h]
  · simp [f, (hs p).1, (hs p).2]
  obtain ⟨U, hu, ho, hp⟩ := mem_nhds_iff.mp (hl p)
  refine ⟨U, ho, hp, fun q hq x ↦ ?_⟩
  have he : V q = V p := hu hq
  simpa [f, he] using hε

end TopologyByExample.UrysohnSeparators
