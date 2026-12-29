/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Stage

/-!
# Definability of the state invariants

The recursion need only recognize a valid state. No choice made in deriving
its existence is incorporated into the defining formula.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem definable_frame : Definable2 V (Frame V) := by
  have hm : levels V ∈ V := levels_mem
  let P := fun a H ↦ a ∈ aleph1In V ∧ ZFSet.IsFunc (insert a a) (levels V) H ∧
    ∅ ∈ apply H ∅ ∧ (∀ b ∈ insert a a, Closed V b (apply H b)) ∧
    (∀ b ∈ insert a a, ∀ c ∈ insert a a, b ⊆ c →
      ∀ x ∈ apply H c, x ∩ b ∈ apply H b) ∧
    (∀ b ∈ insert a a, ∀ c ∈ insert a a, b ⊆ c →
      ∀ x ∈ apply H b, ∃ y ∈ apply H c, y ∩ b = x) ∧
    ∀ b ∈ insert a a, IsCountableIn V (forked H a b)
  have hd : Definable2 V P := by
    unfold P forked
    zfdef [definable1_isCountableIn]
  refine DefinablePred.of_iff hd fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨ha, hg, hz, hc, hd, hu, hf⟩
    exact ⟨ha, hρ 1, hg, hz, hc, hd, hu, hf⟩
  exact fun h ↦ ⟨h.small, h.graph, h.root, h.closed, h.down, h.onto, h.forks⟩

theorem definable_active : Definable3 V (Active V) := by
  let P := fun a K R ↦ IsCountableIn V R ∧ (∀ r ∈ R, Sound V a r) ∧
    (∀ r ∈ R, Grows V a K r) ∧ ∀ r ∈ R, ∀ q ∈ R, Sparse V r q
  have hd : Definable3 V P := by
    unfold P
    zfdef [definable1_isCountableIn, definable_sound, definable_grows, definable_sparse]
  refine DefinablePred.of_iff hd fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨hc, hs, hg, hp⟩
    exact ⟨hρ 2, hc, hs, hg, hp⟩
  exact fun h ↦ ⟨h.count, h.sound, h.grows, h.sparse⟩

end TopologyByExample.Forcing.SplittingLimit.Build
