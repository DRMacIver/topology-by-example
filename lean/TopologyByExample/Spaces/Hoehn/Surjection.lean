/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Agreement
public import TopologyByExample.Spaces.Hoehn.Interval
import Mathlib.Topology.Maps.Proper.Basic

/-!
# The limit map from an inverse sequence of intervals

For each interval thread, compactness yields a star thread satisfying every
estimate. The estimates determine that thread uniquely, and the graph is
closed. In the reverse direction we prescribe an arbitrary star thread.
Surjectivity of each finite path gives a compatible interval prefix of any
required length. This suffices even without surjectivity of the interval bonds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open SequentialInverseLimit unitInterval

namespace Approximation

variable (P : Approximation)

theorem total (y : IntervalLimit P.bond) : ∃ x, P.Related y.val x := by
  let S := {z : (ℕ → I) × Space | z.1 = y.val}
  have hs : IsClosed S := isClosed_eq continuous_fst continuous_const
  have h (N : ℕ) : ∃ w x, (w, x) ∈ S ∧ w ∈ compatibleThrough (X := fun _ ↦ I) P.bond N ∧
      stage N x = P.path N (w N) := by
    obtain ⟨x, hx⟩ := surjective_stage N (P.path N (y.val N))
    exact ⟨y.val, x, rfl, fun n _ ↦ y.property n, hx⟩
  obtain ⟨w, x, (he : w = y.val), _, hx⟩ := P.compact_extension hs h
  exact ⟨x, he ▸ hx⟩

theorem onto_relation (x : Space) : ∃ y : IntervalLimit P.bond, P.Related y.val x := by
  let S := {z : (ℕ → I) × Space | z.2 = x}
  have hs : IsClosed S := isClosed_eq continuous_snd continuous_const
  have h (N : ℕ) : ∃ w z, (w, z) ∈ S ∧ w ∈ compatibleThrough (X := fun _ ↦ I) P.bond N ∧
      stage N z = P.path N (w N) := by
    obtain ⟨s, hs⟩ := P.onto N (stage N x)
    refine ⟨fill (X := fun _ ↦ I) P.bond N (fun _ ↦ s), x, rfl,
      fill_mem_prefix (X := fun _ ↦ I) P.bond N _, ?_⟩
    rw [fill_eq_above (X := fun _ ↦ I) P.bond N _ _ le_rfl, hs]
  obtain ⟨w, z, (he : z = x), hw, hx⟩ := P.compact_extension hs h
  exact ⟨⟨_, hw⟩, he ▸ hx⟩

/-- The continuous surjection induced by a family of approximate paths. -/
theorem surjection : ∃ f : C(IntervalLimit P.bond, Space), Surjective f := by
  choose f hf using P.total
  let g (z : IntervalLimit P.bond × Space) := (z.1.val, z.2)
  have hc : Continuous g := by unfold g; fun_prop
  have hgraph : f.graph = ⋂ N, g ⁻¹' {z | P.through N z.1 z.2} := by
    ext z
    rw [mem_iInter]
    change f z.1 = z.2 ↔ P.Related z.1.val z.2
    exact ⟨fun h ↦ h ▸ hf z.1, P.unique (hf _)⟩
  have hclosed : IsClosed f.graph := by
    rw [hgraph]
    exact isClosed_iInter fun N ↦ (P.closed_through N).preimage hc
  refine ⟨⟨f, continuous_of_isClosed_graph hclosed⟩, ?_⟩
  intro x
  obtain ⟨y, hy⟩ := P.onto_relation x
  exact ⟨y, P.unique (hf _) hy⟩

end Approximation

/-- The turning-word limit is a continuous image of a nontrivial interval limit. -/
theorem continuous_image :
    ∃ (g : ℕ → C(I, I)) (f : C(IntervalLimit g, Space)), Surjective f := by
  obtain ⟨P⟩ := approximation
  exact ⟨P.bond, P.surjection⟩

end TopologyByExample.Hoehn
