/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ

/-!
# TBE-OP-5780: the lattice with two limit points is not core-compact

We prove `¬ FrontierMined.PartialMatchTwoLimitLatticeHasCoreCompact`. Let `U` be the basic
neighbourhood of the column limit made of that limit and all lattice points. An open set `V`
containing the column limit contains a whole column `N`. Cover `U` by the basic neighbourhood of
the column limit made of the columns after `N`, together with the singletons of all lattice points:
every finite subfamily misses some point of column `N`, so `V` is not way below `U`. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5780

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TwoLimitLattice

/-- TBE-OP-5780: the lattice with two limit points is not core-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchTwoLimitLatticeHasCoreCompact := by
  intro h
  obtain ⟨V, hV, hlimV, hVU, hway⟩ :=
    h.exists_wayBelowOpen _ (TwoLimitLattice.isOpen_limNhd false 0) (lim false) rfl
  obtain ⟨N, hN⟩ := hV false hlimV
  let f : ℕ → Set TwoLimitLattice := fun n ↦ {pt N n}
  let 𝒰 : Set (Set TwoLimitLattice) :=
    insert (limNhd false (N + 1)) (range fun p : ℕ × ℕ ↦ ({pt p.1 p.2} : Set TwoLimitLattice))
  have hopen : ∀ W ∈ 𝒰, IsOpen W := by
    rintro W (rfl | ⟨p, rfl⟩)
    · exact isOpen_limNhd false (N + 1)
    · exact isOpen_singleton_pt p.1 p.2
  have hcover : limNhd false 0 ⊆ ⋃₀ 𝒰 := by
    rintro (⟨m, n⟩ | i) hx
    · exact ⟨{pt m n}, Or.inr ⟨(m, n), rfl⟩, rfl⟩
    · exact ⟨limNhd false (N + 1), Or.inl rfl, hx⟩
  obtain ⟨ℱ, hℱ𝒰, hℱ, hVℱ⟩ := hway 𝒰 hopen hcover
  have hmem : ∀ n, f n ∈ ℱ := by
    intro n
    obtain ⟨W, hWℱ, hW⟩ := hVℱ (hN N n le_rfl)
    rcases hℱ𝒰 hWℱ with rfl | ⟨⟨a, b⟩, rfl⟩
    · exact absurd (show N + 1 ≤ N from hW) (Nat.not_succ_le_self N)
    · obtain ⟨rfl, rfl⟩ := pt.inj (Set.mem_singleton_iff.1 hW).symm
      exact hWℱ
  have hinj : Function.Injective f := fun a b hab ↦
    (pt.inj (Set.singleton_eq_singleton_iff.1 hab)).2
  have hfin : (Set.univ : Set ℕ).Finite :=
    (hℱ.preimage hinj.injOn).subset fun n _ ↦ hmem n
  exact Set.infinite_univ hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5780
