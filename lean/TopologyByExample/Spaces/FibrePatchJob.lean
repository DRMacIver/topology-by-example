/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchBranch
public import TopologyByExample.Spaces.FibrePatchLocal

/-!
# Simultaneous requests for labelled limits

A request has countably many rows of pairs. The sets of common
limits in the code coordinates must allow continuum many choices
with no repetitions in either coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Filter PiNat Topology TopologicalSpace Function
open TwinPatches (cyl_clopen)

variable {Y : Type}

/-- Rows to be sampled at common column indices on the two sides. -/
abbrev Table (Y : Type) := ℕ → ℕ → Bool → Point Y

/-- A simultaneous limit for every row of the table. -/
def Target (r : Table Y) (a : Pair) : Prop :=
  ∀ n m, ∃ i, ∀ b, (r n i b).1 ∈ cylinder (a b) m

/-- A list of simultaneous targets with injective coordinate projections. -/
def Eligible (y : Bool → Y) (r : Table Y) : Prop :=
  ∃ g : Code → Pair, (∀ b, Injective fun t ↦ g t b) ∧
    ∀ t, (g t false, y false) ≠ (g t true, y true) ∧ Target r (g t)

variable [TopologicalSpace Y] [FirstCountableTopology Y]

/-- The two labels and a table with the required label and limit conditions.
The witnesses of eligibility are not part of the data. -/
structure Job (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] where
  /-- Prescribed labels at the two limit points. -/
  label : Bool → Y
  /-- Paired inputs for the selection. -/
  row : Table Y
  near : ∀ n i b, (row n i b).2 ∈ base (label b) n
  eligible : Eligible label row

/-- A fixed countable dense sequence in Cantor space. -/
def dense : ℕ → Code := (exists_dense_seq Code).choose

theorem dense_approx (a : Code) (m : ℕ) : ∃ i, dense i ∈ cylinder a m := by
  have ha : a ∈ closure (range dense) := (exists_dense_seq Code).choose_spec a
  obtain ⟨_, hy, i, rfl⟩ := mem_closure_iff_nhds.mp ha _
    ((cyl_clopen a m).2.mem_nhds (self_mem_cylinder _ _))
  exact ⟨_, hy⟩

/-- The fixed dense sequence at each of two different labels. -/
theorem job_exists [Nontrivial Y] : Nonempty (Job Y) := by
  obtain ⟨x, z, hne⟩ := exists_pair_ne Y
  let y : Bool → Y := fun b ↦ if b then z else x
  refine ⟨y, (fun _ i b ↦ (dense i, y b)), (fun n _ b ↦ base_mem (y b) n),
    (fun a _ ↦ a), (fun _ ↦ injective_id), fun a ↦ ?_⟩
  refine ⟨fun e ↦ hne (congrArg Prod.snd e), ?_⟩
  intro n m
  obtain ⟨i, hi⟩ := dense_approx a m
  exact ⟨i, fun _ ↦ hi⟩

/-- Every job has a common choice of column indices giving convergent
selections on both sides, each with code different from the limit. -/
def System.Rich (M : System Y) : Prop :=
  ∀ r : Job Y, ∃ (i : ℕ → ℕ) (a : Pair),
    (a false, r.label false) ≠ (a true, r.label true) ∧
    ∀ b, (∀ n, (r.row n (i n) b).1 ≠ a b) ∧
      Tendsto (fun n ↦ M.point (r.row n (i n) b)) atTop (𝓝 (M.point (a b, r.label b)))

end TopologyByExample.FibrePatches
