/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Invariant

/-!
# The subgroup defined by avoiding finite sets

A function belongs to the subgroup if some coset-sum operator annihilates
it even when we forbid any prescribed finite list of nonzero vectors
from the summing subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open scoped Pointwise

/-- The finite avoidance condition on the coset sums. -/
def Avoids (f : Full) : Prop :=
  ∀ D : Set V, D.Finite → 0 ∉ D → ∃ W : Window, Disjoint (W.val : Set V) D ∧ W.norm f = 0

theorem Avoids.add {f g : Full} (hf : Avoids f) (hg : Avoids g) : Avoids (f + g) := by
  intro D hD h0
  obtain ⟨W, hd, hw⟩ := hf D hD h0
  have hz : (0 : V) ∉ D + (W.val : Set V) := by
    rintro ⟨x, hx, w, hw', he⟩
    change x + w = 0 at he
    have : x = w := by
      simpa only [add_assoc, ZModModule.add_self, add_zero, zero_add] using
        congrArg (· + w) he
    exact disjoint_left.mp hd (this.symm ▸ hw') hx
  obtain ⟨T, hd', ht⟩ := hg _ (hD.add W.property) hz
  refine ⟨W.join T, disjoint_left.mpr ?_, ?_⟩
  · intro x hx hx'
    obtain ⟨w, hw', t, ht', he⟩ := Submodule.mem_sup.mp hx
    apply disjoint_left.mp hd' ht'
    refine ⟨x, hx', w, hw', ?_⟩
    change x + w = t
    rw [← he, add_comm w, add_assoc, ZModModule.add_self, add_zero]
  · rw [map_add, Window.norm_mono (T := W.join T) le_sup_left hw,
      Window.norm_mono (T := W.join T) le_sup_right ht, zero_add]

/-- The norm hull on all vectors. -/
def fullHull : Submodule Scalar Full where
  carrier := {f | Avoids f}
  zero_mem' := by
    intro D _ h0
    exact ⟨Window.trivial, by simpa [Window.trivial] using h0, map_zero _⟩
  add_mem' := Avoids.add
  smul_mem' := by
    intro c f hf D hD h0
    obtain ⟨W, hd, hw⟩ := hf D hD h0
    exact ⟨W, hd, by rw [map_smul, hw, smul_zero]⟩

/-- Restriction of the norm hull to the nonzero coordinates. -/
def hull : Submodule Scalar Bits := fullHull.map restriction

theorem mem_fullHull {f : Full} : f ∈ fullHull ↔ Avoids f := Iff.rfl

end TopologyByExample.ConnectedCuts.Boolean
