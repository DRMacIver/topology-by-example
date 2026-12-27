/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricExtension.PathMetric
public import TopologyByExample.Theorems.MetricExtension.Shortcuts

/-!
# Extension of partial isometries in a finite metric space

We give the diameter-one version of Solecki's extension theorem. The same finite space
works for all partial isometries. The proof uses the graph covers of Hubička, Konečný and
Nešetřil, *A combinatorial proof of the extension property for partial isometries*.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MetricExtension

/-- Every finite metric space of diameter at most one lies isometrically inside another
such space on which all partial isometries of the original space extend to isometries. -/
theorem exists_finite_extension (A : Type) [MetricSpace A] [Finite A] (hd : ∀ a b : A,
    dist a b ≤ 1) :
    ∃ (V : Type) (_ : Finite V) (_ : MetricSpace V) (e : A → V),
      (∀ x y : V, dist x y ≤ 1) ∧ Isometry e ∧
      ∀ (s : Set A) (f : s → A), Isometry f → ∃ σ : V ≃ᵢ V, ∀ x : s, σ (e x) = e (f x) := by
  obtain ⟨n, hn⟩ := Graph.exists_bound A hd
  obtain ⟨V, hV, G, e, he, hG⟩ := Graph.exists_sound A n
  let := G.metric
  refine ⟨V, hV, G.metric, e, G.travel_le_one, isometry_iff_dist_eq.mpr ?_, ?_⟩
  · intro a b
    by_cases h : a = b
    · rw [h, dist_self, dist_self]
    exact hn hG (he.edge h)
  · intro s f hf
    obtain ⟨σ, hp, hσ⟩ := he.extend s f hf
    exact ⟨⟨σ, isometry_iff_dist_eq.mpr hp.travel_eq⟩, hσ⟩

end TopologyByExample.MetricExtension
