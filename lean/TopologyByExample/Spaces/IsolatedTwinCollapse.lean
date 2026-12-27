/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinExceptions

/-!
# Continuous maps and the exceptional codes

A countable base with the Urysohn separation test detects only
countably many isolated pairs individually.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Topology TopologicalSpace TwinPatches

variable (D : Data)

theorem collapse (h : D.Selective) {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z]
    [T25Space Z] {f : D.Space → Z} (hf : Continuous f) :
    ∃ E : Set Code, E.Countable ∧
      ∀ a : D.extra, a.val ∉ E → f (D.lower a.val) = f (D.upper a) := by
  obtain ⟨U, hu⟩ := exists_seq_basis Z
  let V (n : ℕ) := f ⁻¹' closure (U n)
  have hc (n : ℕ) : IsClosed (V n) := isClosed_closure.preimage hf
  let I := {i : ℕ × ℕ | Disjoint (V i.1) (V i.2)}
  let E (i : ℕ × ℕ) := D.code '' V i.1 ∩ D.code '' V i.2
  refine ⟨⋃ i ∈ I, E i,
    (to_countable I).biUnion fun i hi ↦ D.overlap h (hc _) (hc _) hi, ?_⟩
  intro a ha
  by_contra hn
  obtain ⟨A, ha', B, hb', hd⟩ := exists_nhds_disjoint_closure hn
  obtain ⟨_, ⟨i, rfl⟩, hi, hi'⟩ := hu.mem_nhds_iff.mp ha'
  obtain ⟨_, ⟨j, rfl⟩, hj, hj'⟩ := hu.mem_nhds_iff.mp hb'
  have hm : (i, j) ∈ I := (hd.mono (closure_mono hi') (closure_mono hj')).preimage f
  exact ha (mem_iUnion₂.mpr ⟨(i, j), hm, ⟨D.lower a.val, subset_closure hi, rfl⟩,
    ⟨D.upper a, subset_closure hj, rfl⟩⟩)

theorem countable_of_injection (h : D.Selective)
    {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z] [T25Space Z]
    {f : D.Space → Z} (hf : Continuous f) (hi : Function.Injective f) :
    D.extra.Countable := by
  obtain ⟨E, he, hp⟩ := D.collapse h hf
  exact he.mono fun a ha ↦ Classical.byContradiction fun hn ↦
    D.different ⟨a, ha⟩ (hi (hp ⟨a, ha⟩ hn))

end TopologyByExample.IsolatedTwins.Data
