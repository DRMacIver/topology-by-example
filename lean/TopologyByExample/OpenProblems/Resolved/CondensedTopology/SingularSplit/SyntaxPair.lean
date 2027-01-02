/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxMove

/-!
# Pairs of codes

Renaming preserves the constructors of ordered pairs and fixes countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Syntax

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B x : ZFSet.{u}}

variable {g : ZFSet.{u} → ZFSet.{u}} {y : ZFSet.{u}}

theorem upair (ha : A ∈ V) (hx : x ∈ W V A) (hy : y ∈ W V A) :
    ({x, y} : ZFSet.{u}) ∈ W V A := by
  have xh := trans (W_mem ha) hx
  have yh := trans (W_mem ha) hy
  refine of_countable ha (insert_mem xh (singleton_mem yh)) (isCountableIn_upair xh yh) ?_
  intro z hz
  simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
  exact hz.elim (fun h ↦ h.symm ▸ hx) (fun h ↦ h.symm ▸ hy)

theorem single (ha : A ∈ V) (hx : x ∈ W V A) : ({x} : ZFSet.{u}) ∈ W V A := by
  simpa using upair ha hx hx

theorem pair (ha : A ∈ V) (hx : x ∈ W V A) (hy : y ∈ W V A) :
    ZFSet.pair x y ∈ W V A := upair ha (single ha hx) (upair ha hx hy)

theorem move_upair (hl : Large V A) (hx : x ∈ V) (hy : y ∈ V) :
    move A g {x, y} = {move A g x, move A g y} := by
  ext t
  rw [mem_move (fun h ↦ hl _ h (isCountableIn_upair hx hy))]
  simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  constructor
  · rintro ⟨z, h | h, rfl⟩
    · exact Or.inl (congrArg _ h)
    · exact Or.inr (congrArg _ h)
  · rintro (rfl | rfl)
    · exact ⟨x, .inl rfl, rfl⟩
    · exact ⟨y, .inr rfl, rfl⟩

theorem move_single (hl : Large V A) (hx : x ∈ V) :
    move A g {x} = {move A g x} := by
  simpa using move_upair (g := g) hl hx hx

theorem move_pair (hl : Large V A) (hx : x ∈ V) (hy : y ∈ V) :
    move A g (ZFSet.pair x y) = ZFSet.pair (move A g x) (move A g y) := by
  unfold ZFSet.pair
  rw [move_upair hl (singleton_mem hx) (insert_mem hx (singleton_mem hy)), move_single hl hx,
    move_upair hl hx hy]

theorem support_ordinal (hl : Large V A) (hx : x ∈ aleph1In V) :
    support A x = ∅ := by
  induction x using ZFSet.inductionOn with | _ x ih
  ext y
  rw [mem_support (fun h ↦ hl _ h (isCountableIn_of_mem_aleph1In hx))]
  constructor
  · rintro ⟨z, hz, ht⟩
    rwa [ih z hz (isOrdinal_aleph1In.isTransitive _ hx hz)] at ht
  · simp

theorem move_ordinal (hl : Large V A) (hx : x ∈ aleph1In V) : move A g x = x :=
  move_fixed (by rw [support_ordinal hl hx]; simp)

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Syntax
