/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowSpine
public import TopologyByExample.Theorems.SparseTwin062
import Mathlib.Topology.DiscreteSubset

/-!
# Closed specializations and the branch of a row

Past the branch point of a row, no point on the spine specializes to a
closed point. Assigning the first spine window containing each point
gives a neighbourhood assignment for which every closed discrete set
misses the entire tail.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Beyond the branch, all specializations lie on the spine and admit
further strict specializations. -/
theorem no_closed_specialization {r : A.Index} {n : ℕ} (hn : A.code r < n)
    {x : Space A S T} (hs : row r (some n) ⤳ x) : ¬ IsClosed ({x} : Set (Space A S T)) := by
  obtain ⟨i, rfl, hi⟩ := above_row hs
  cases i with
  | none => exact (hn.not_ge hi).elim
  | some m =>
    intro hc
    have ht : (row r (some m) : Space A S T) ⤳ row r (some (m + 1)) :=
      row_specializes.mpr (Nat.le_succ m)
    have he := mem_singleton_iff.mp (ht.mem_closed hc (mem_singleton _))
    exact m.succ_ne_self (Option.some.inj (row.inj he).2)

/-- The closed tail above a branch point has no closed point. -/
theorem not_vanDouwenDSpace : ¬ VanDouwenDSpace (Space A S T) := by
  classical
  intro h
  let r : A.Index := (A.p, 0)
  let n (x : Space A S T) := Nat.find (exists_spineWindow r x)
  let U (x : Space A S T) : Set (Space A S T) := spineWindow r (n x)
  obtain ⟨D, hc, hd, hcov⟩ := h U (fun x ↦
    ⟨Nat.find_spec (exists_spineWindow r x), open_spineWindow _ _⟩)
  have hm : spineTail r 0 ∈ ⋃ y ∈ D, U y := hcov.symm ▸ mem_univ _
  obtain ⟨y, hy, hu⟩ := mem_iUnion₂.mp hm
  have hcl : IsClosed ({y} : Set (Space A S T)) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hy) hd hc
  have hw : y ∈ spineWindow r 0 := fun hs ↦
    no_closed_specialization (Nat.lt_succ_self (A.code r))
      (specializes_iff_mem_closure.mpr hs) hcl
  have he : n y = 0 := Nat.eq_zero_of_le_zero (Nat.find_min' (exists_spineWindow r y) hw)
  change (spineTail r 0 : Space A S T) ∈ spineWindow r (n y) at hu
  rw [he] at hu
  exact spineTail_not_mem r 0 hu

end TopologyByExample.CoreCube.Space
