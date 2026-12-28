/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Sum of all nonempty finite chains

Each chain has the upper-set topology. Their disjoint sum has a locally
finite base but unbounded finite Cantor–Bendixson ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FiniteChainSum

/-- A point at height at most the index of its summand. -/
@[ext] structure Space where
  /-- The largest height of this chain. -/
  index : ℕ
  /-- The height of the point. -/
  level : ℕ
  /-- The point belongs to this chain. -/
  bound : level ≤ index

instance : Nontrivial Space :=
  ⟨⟨0, 0, le_rfl⟩, ⟨1, 0, Nat.zero_le _⟩, fun h ↦ Nat.zero_ne_one (congrArg Space.index h)⟩

theorem countable : Countable Space :=
  Function.Injective.countable (f := fun x : Space ↦ (x.index, x.level))
    fun _ _ h ↦ Space.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∀ y : Space, x.index = y.index → x.level ≤ y.level → y ∈ U
  isOpen_univ := fun _ _ _ _ _ ↦ trivial
  isOpen_inter _ _ hu hv := fun x hx y h k ↦ ⟨hu x hx.1 y h k, hv x hx.2 y h k⟩
  isOpen_sUnion S hs := by
    intro x hx y h k
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨U, hu, hs U hu x hx y h k⟩

private def ray (x : Space) := {y : Space | x.index = y.index ∧ x.level ≤ y.level}

private theorem ray_open (x : Space) : IsOpen (ray x) :=
  fun _ hy _ h k ↦ ⟨hy.1.trans h, hy.2.trans k⟩

theorem t0 : T0Space Space := by
  refine (t0Space_iff_inseparable _).mpr fun x y h ↦ ?_
  have hxy : y ∈ ray x := (h.mem_open_iff (ray_open x)).mp ⟨rfl, le_rfl⟩
  have hyx : x ∈ ray y := (h.mem_open_iff (ray_open y)).mpr ⟨rfl, le_rfl⟩
  exact Space.ext hxy.1 (le_antisymm hxy.2 hyx.2)

private def part (n : ℕ) := {x : Space | x.index = n}

private theorem part_open (n : ℕ) : IsOpen (part n) := fun _ hx _ h _ ↦ h.symm.trans hx

private theorem part_closed (n : ℕ) : IsClosed (part n) :=
  isOpen_compl_iff.mp fun _ hx _ h _ he ↦ hx (h.trans he)

private theorem part_finite (n : ℕ) : (part n).Finite := by
  let f (j : Fin (n + 1)) : Space := ⟨n, j.val, Nat.le_of_lt_succ j.isLt⟩
  refine (finite_range f).subset ?_
  rintro ⟨m, j, hj⟩ (rfl : m = n)
  exact ⟨⟨j, Nat.lt_succ_of_le hj⟩, rfl⟩

theorem locallyFiniteBase : HasLocallyFiniteBase Space := by
  have : LocallyFiniteSpace Space :=
    ⟨fun x ↦ ⟨_, (part_open x.index).mem_nhds rfl, part_finite x.index⟩⟩
  have : AlexandrovDiscrete Space := LocallyFiniteSpace.alexandrov
  apply HasPointFiniteBase.locallyFiniteBase
  exact HasPointFiniteBase.of_finite_closure fun x ↦ (part_finite x.index).subset
    (closure_minimal (singleton_subset_iff.mpr rfl) (part_closed x.index))

private theorem survives (k : ℕ) (x : Space) (hx : x.level + k ≤ x.index) :
    x ∈ cbDerivedSetIter k univ := by
  induction k generalizing x with
  | zero => exact mem_univ _
  | succ k ih =>
    let y : Space := ⟨x.index, x.level + 1, by omega⟩
    refine ⟨ih x (by omega), mem_closure_iff.mpr fun U hu hxU ↦ ?_⟩
    refine ⟨y, hu x hxU y rfl (Nat.le_succ _), ih y ?_, fun he ↦ ?_⟩
    · change x.level + 1 + k ≤ x.index
      omega
    exact Nat.succ_ne_self _ (congrArg Space.level he)

theorem not_finiteRank : ¬FiniteCantorBendixsonRankSpace Space := by
  rintro ⟨k, hk⟩
  have hm := survives k ⟨k, 0, Nat.zero_le _⟩ (Nat.zero_add k).le
  exact notMem_empty _ (hk ▸ hm)

end TopologyByExample.FiniteChainSum
