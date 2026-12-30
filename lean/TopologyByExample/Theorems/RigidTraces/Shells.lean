/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Clopen shells about points of Baire space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open PiNat

/-- Ordinary Baire space. -/
abbrev Branch := ℕ → ℕ

/-- The clopen cylinder of branches agreeing through the first n coordinates. -/
def cyl (x : Branch) (n : ℕ) : Set Branch := cylinder x n

theorem clopen_cyl (x : Branch) (n : ℕ) : IsClopen (cyl x n) := by
  refine ⟨?_, isOpen_cylinder _ _ _⟩
  rw [cyl, cylinder_eq_pi]
  exact isClosed_set_pi fun _ _ ↦ isClosed_singleton

theorem self_mem_cyl (x : Branch) (n : ℕ) : x ∈ cyl x n := self_mem_cylinder _ _

theorem cyl_anti (x : Branch) : Antitone (cyl x) :=
  fun _ _ h ↦ cylinder_anti x h

theorem cyl_basis {x : Branch} {U : Set Branch} (h : U ∈ 𝓝 x) :
    ∃ n, cyl x n ⊆ U := by
  obtain ⟨V, ⟨y, n, rfl⟩, hx, hs⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ ℕ)).mem_nhds_iff.mp h
  exact ⟨n, (mem_cylinder_iff_eq.mp hx).subset.trans hs⟩

/-- A countable clopen π-base. -/
def cells (i : ℕ × ℕ) := cyl (denseSeq Branch i.1) i.2

theorem cells_clopen (i : ℕ × ℕ) : IsClopen (cells i) ∧ (cells i).Nonempty :=
  ⟨clopen_cyl _ _, _, self_mem_cyl _ _⟩

theorem cells_refine (U : Set Branch) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ i, cells i ⊆ U := by
  obtain ⟨j, hj⟩ := (denseRange_denseSeq Branch).exists_mem_open ho hn
  obtain ⟨n, h⟩ := cyl_basis (ho.mem_nhds hj)
  exact ⟨(j, n), h⟩

/-- The clopen set of points first differing at coordinate n. -/
def shell (x : Branch) (n : ℕ) := cyl x n \ cyl x (n + 1)

theorem clopen_shell (x : Branch) (n : ℕ) : IsClopen (shell x n) :=
  (clopen_cyl x n).inter (clopen_cyl x (n + 1)).compl

theorem nonempty_shell (x : Branch) (n : ℕ) : (shell x n).Nonempty := by
  refine ⟨update x n (x n + 1), update_mem_cylinder _ _ _, ?_⟩
  intro h
  have he := mem_cylinder_iff.mp h n n.lt_succ_self
  simp at he

theorem shell_unique {x z : Branch} {m n : ℕ} (hm : z ∈ shell x m)
    (hn : z ∈ shell x n) : m = n :=
  le_antisymm (le_of_not_gt fun h ↦ hn.2 (cyl_anti _ h hm.1))
    (le_of_not_gt fun h ↦ hm.2 (cyl_anti _ h hn.1))

theorem exists_shell {x z : Branch} (hz : z ≠ x) : ∃ n, z ∈ shell x n := by
  refine ⟨firstDiff z x, mem_cylinder_firstDiff _ _, ?_⟩
  intro h
  exact apply_firstDiff_ne hz (mem_cylinder_iff.mp h _ (Nat.lt_succ_self _))

/-- A union of relatively clopen selections, one per shell, has at
most the central point as a new point of its closure. -/
theorem closure_shells {x : Branch} {U : ℕ → Set Branch} (h : ∀ n, IsClosed (U n))
    (hs : ∀ n, U n ⊆ shell x n) : closure (⋃ n, U n) ⊆ insert x (⋃ n, U n) := by
  intro z hz
  by_cases he : z = x
  · exact .inl he
  obtain ⟨n, hn⟩ := exists_shell he
  have hh : z ∈ closure (U n) := by
    refine mem_closure_iff.mpr fun W ho hw ↦ ?_
    obtain ⟨y, ⟨hy, hm⟩, hu⟩ := mem_closure_iff.mp hz _ (ho.inter (clopen_shell x n).2) ⟨hw, hn⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hu
    exact ⟨y, hy, shell_unique (hs j hj) hm ▸ hj⟩
  exact .inr (mem_iUnion.mpr ⟨n, (h n).closure_subset hh⟩)

end TopologyByExample.RigidTraces
