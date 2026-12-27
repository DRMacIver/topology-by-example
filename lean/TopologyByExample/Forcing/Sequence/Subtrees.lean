/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The nodes of a tree comparable with a given node

For a tree `T` of finite sequences and a node `t`, `subtreeAt T t` is the set of the nodes of `T`
which are initial segments or extensions of `t`. It belongs to every transitive model which contains
`T` and `t`, and it is a definable operation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S T s t : ZFSet.{u}}

/-- The nodes of `T` comparable with `t`. -/
def subtreeAt (T t : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun s ↦ s ⊆ t ∨ t ⊆ s) T

/-- The members of `subtreeAt T t` are the nodes comparable with `t`. -/
theorem mem_subtreeAt : s ∈ subtreeAt T t ↔ s ∈ T ∧ (s ⊆ t ∨ t ⊆ s) := ZFSet.mem_sep

/-- The set of nodes comparable with `t` is contained in the tree. -/
theorem subtreeAt_subset : subtreeAt T t ⊆ T := ZFSet.sep_subset

/-- The set of nodes comparable with a node belongs to the model. -/
theorem subtreeAt_mem (hT : T ∈ V) (ht : t ∈ V) : subtreeAt T t ∈ V :=
  sep_mem_of_definable (by zfdef) hT

/-- A smaller tree has fewer nodes comparable with `t`. -/
theorem subtreeAt_mono (h : S ⊆ T) : subtreeAt S t ⊆ subtreeAt T t := fun _ hs ↦
  mem_subtreeAt.mpr ⟨h (mem_subtreeAt.mp hs).1, (mem_subtreeAt.mp hs).2⟩

/-- The set of nodes comparable with a given one is a definable term. -/
theorem DefTerm.subtreeAt {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t)
    (hs : DefTerm V s) : DefTerm V fun ρ ↦ Forcing.subtreeAt (t ρ) (s ρ) :=
  .sep ht (.or (.subset' (.var 0) hs.shift) (.subset' hs.shift (.var 0)))

end TopologyByExample.Forcing
