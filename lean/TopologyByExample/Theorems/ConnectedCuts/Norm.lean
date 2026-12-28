/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Window
import Mathlib.Topology.Algebra.Monoid

/-!
# Parity along the cosets of a finite subspace

Summing over the coset through each vector gives a continuous linear
operator. Its kernel grows as the chosen subspace grows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open scoped Pointwise

/-- All binary functions on the vector space, including their values at zero. -/
abbrev Full := V → Scalar

namespace Window

instance : Countable Window :=
  Function.Injective.countable (f := fun W : Window ↦ W.property.toFinset) (by
    intro W T he
    change W.property.toFinset = T.property.toFinset at he
    apply Subtype.ext
    ext x
    change x ∈ (W.val : Set V) ↔ x ∈ (T.val : Set V)
    rw [← W.property.mem_toFinset, ← T.property.mem_toFinset, he])

/-- The zero subspace. -/
def trivial : Window := ⟨⊥, by simp⟩

instance : Nonempty Window := ⟨trivial⟩

/-- The sum of two finite subspaces. -/
def join (W T : Window) : Window :=
  ⟨W.val ⊔ T.val, (W.property.add T.property).subset (by
    intro v hv
    exact Submodule.mem_sup.mp hv)⟩

/-- Sum a binary function over the coset of each vector. -/
def norm (W : Window) : Full →ₗ[Scalar] Full where
  toFun f a := ∑ w ∈ W.property.toFinset, f (a + w)
  map_add' := by
    intro f g
    ext a
    exact Finset.sum_add_distrib
  map_smul' := by
    intro c f
    ext a
    exact (Finset.mul_sum W.property.toFinset (fun w ↦ f (a + w)) c).symm

theorem norm_apply (W : Window) (f : Full) (a : V) :
    W.norm f a = ∑ w ∈ W.property.toFinset, f (a + w) := rfl

theorem continuous_norm (W : Window) : Continuous W.norm := by
  apply continuous_pi
  intro a
  simp only [norm_apply]
  exact continuous_finsetSum _ fun w _ ↦ continuous_apply (a + w)

theorem closed_kernel (W : Window) : IsClosed {f | W.norm f = 0} :=
  isClosed_eq W.continuous_norm continuous_const

end Window

end TopologyByExample.ConnectedCuts.Boolean
