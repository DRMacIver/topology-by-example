/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Doubles
public import Mathlib.Data.Finsupp.Encodable

/-!
# Two bounded groups with mutual algebraic embeddings

In the countable sum of groups of order four, every element killed
by two is a double. The even coordinates can accommodate a Boolean
summand while the odd coordinates still hold the whole group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

open BohrEmbedding Finsupp Multiplicative

/-- A countable direct sum of cyclic groups of order four. -/
abbrev G₄ := Multiplicative (Four ℕ)

/-- A countable direct sum of cyclic groups of order two. -/
abbrev G₂ := Multiplicative (Two ℕ)

theorem twice (x : Two ℕ) : 2 • x = 0 := by
  ext i
  exact (by decide : ∀ a : ZMod 2, 2 • a = 0) (x i)

theorem is_double (x : Four ℕ) (h : 2 • x = 0) : ∃ y, 2 • y = x := by
  let f (z : ZMod 4) := if z = 0 then 0 else (1 : ZMod 4)
  refine ⟨mapRange f (by decide) x, ?_⟩
  ext i
  exact (by decide : ∀ z : ZMod 4, 2 • z = 0 → 2 • f z = z) _ (DFunLike.congr_fun h i)

/-- The obvious inclusion into the product. -/
def includeFour : G₄ →* G₂ × G₄ := MonoidHom.inr _ _

theorem includeFour_injective : Injective includeFour :=
  fun _ _ h ↦ congrArg Prod.snd h

/-- Interleave the two summands, sending the binary one to the doubles. -/
def weave : G₂ × G₄ →* G₄ where
  toFun x := ofAdd (mapDomain (fun n : ℕ ↦ 2 * n) (doubles x.1.toAdd) +
    mapDomain (fun n : ℕ ↦ 2 * n + 1) x.2.toAdd)
  map_one' := by simp
  map_mul' := by
    intro x y
    apply toAdd.injective
    simp only [Prod.fst_mul, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, map_add, mapDomain_add]
    abel

theorem weave_even (x : G₂ × G₄) (n : ℕ) :
    (weave x).toAdd (2 * n) = bit (x.1.toAdd n) := by
  have hi : Injective (fun n : ℕ ↦ 2 * n) := fun _ _ h ↦ by dsimp only at h; omega
  have hn : 2 * n ∉ Set.range (fun m : ℕ ↦ 2 * m + 1) := by
    rintro ⟨m, h⟩
    dsimp only at h
    omega
  simp only [weave, MonoidHom.coe_mk, OneHom.coe_mk, toAdd_ofAdd, Finsupp.add_apply]
  rw [mapDomain_of_notMem_range _ _ hn, add_zero]
  exact mapDomain_apply_of_injective hi _ n

theorem weave_odd (x : G₂ × G₄) (n : ℕ) :
    (weave x).toAdd (2 * n + 1) = x.2.toAdd n := by
  have hi : Injective (fun n : ℕ ↦ 2 * n + 1) := fun _ _ h ↦ by dsimp only at h; omega
  have hn : 2 * n + 1 ∉ Set.range (fun m : ℕ ↦ 2 * m) := by
    rintro ⟨m, h⟩
    dsimp only at h
    omega
  simp only [weave, MonoidHom.coe_mk, OneHom.coe_mk, toAdd_ofAdd, Finsupp.add_apply]
  rw [mapDomain_of_notMem_range _ _ hn, zero_add]
  exact mapDomain_apply_of_injective hi _ n

theorem weave_injective : Injective weave := by
  intro x y h
  refine Prod.ext (toAdd.injective (Finsupp.ext fun n ↦ ?_))
    (toAdd.injective (Finsupp.ext fun n ↦ ?_))
  · apply (show Injective bit from by unfold Injective; decide)
    rw [← weave_even, ← weave_even, h]
  rw [← weave_odd, ← weave_odd, h]

end TopologyByExample.OpenProblems.Resolved.BohrLocal
