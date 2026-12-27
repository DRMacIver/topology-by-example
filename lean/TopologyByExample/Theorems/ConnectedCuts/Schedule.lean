/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Data.Nat.Pairing
import Mathlib.Basic.Countable.Basic

/-!
# Scheduling the double fans in a Polish space

Take a countable sum of copies of Baire space. For every ordered pair of
basic cylinders we reserve a fresh component beyond both of theirs. Two
sequences in that component will have a common limit, and their matching
partners will lie in the specified cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

open TopologicalSpace

/-- The source of the matching. -/
abbrev Source := ℕ × (ℕ → ℕ)

theorem polish_source : PolishSpace Source := inferInstance

/-- A cylinder cut out by a component and an initial segment of the sequence. -/
def cylinder (x : Source) (k : ℕ) : Set Source := {x.1} ×ˢ PiNat.cylinder x.2 k

theorem cylinder_clopen (x : Source) (k : ℕ) : IsClopen (cylinder x k) := by
  refine ⟨isClosed_singleton.prod ?_, (isOpen_discrete _).prod (PiNat.isOpen_cylinder _ _ _)⟩
  rw [PiNat.cylinder_eq_pi]
  exact isClosed_set_pi (fun _ _ ↦ isClosed_singleton)

theorem cylinder_mem (x : Source) (k : ℕ) : x ∈ cylinder x k :=
  ⟨rfl, PiNat.self_mem_cylinder _ _⟩

theorem cylinder_subset {x : Source} {U : Set Source} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ k, cylinder x k ⊆ U := by
  have hc : Continuous (fun f : ℕ → ℕ ↦ (x.1, f)) := continuous_const.prodMk continuous_id
  have hb := PiNat.isTopologicalBasis_cylinders (fun _ ↦ ℕ)
  have hmem : x.2 ∈ (fun f : ℕ → ℕ ↦ (x.1, f)) ⁻¹' U := hx
  obtain ⟨_, ⟨y, k, rfl⟩, hy, h⟩ := hb.exists_subset_of_mem_open hmem (ho.preimage hc)
  rw [← PiNat.mem_cylinder_iff_eq.mp hy] at h
  refine ⟨k, ?_⟩
  rintro ⟨i, f⟩ ⟨hi, hf⟩
  change i = x.1 at hi
  subst i
  exact h hf

theorem zero_dimensional_source : ZeroDimensionalSpace Source := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  intro x U hx ho
  obtain ⟨k, hk⟩ := cylinder_subset ho hx
  exact ⟨_, cylinder_clopen x k, cylinder_mem _ _, hk⟩

/-- A component and a finite prefix. -/
abbrev Prefix := ℕ × (Σ k : ℕ, Fin k → ℕ)

/-- A pair of cylinders, one for each side of the double fan. -/
abbrev Request := Bool → Prefix

/-- The cylinder through a point, encoded as finite data. -/
def prefixOf (x : Source) (k : ℕ) : Prefix := (x.1, ⟨k, fun i ↦ x.2 i.val⟩)

/-- Reserve an index large enough for both specified components. -/
def reserve (r : Request) : ℕ :=
  Nat.pair (max (r false).1 (r true).1) ((exists_injective_nat Request).choose r)

theorem reserve_injective : Injective reserve :=
  fun _ _ h ↦ (exists_injective_nat Request).choose_spec (Nat.pair_eq_pair.mp h).2

theorem reserve_le (r : Request) (i : Bool) : (r i).1 ≤ reserve r := by
  apply le_trans _ (Nat.left_le_pair _ _)
  cases i
  · exact le_max_left _ _
  · exact le_max_right _ _

open Classical in
/-- All requests occur, and unused rows attach to the initial component. -/
def schedule (n : ℕ) : Request :=
  if h : ∃ r, reserve r = n then h.choose else fun _ ↦ (0, ⟨0, Fin.elim0⟩)

theorem schedule_reserve (r : Request) : schedule (reserve r) = r := by
  have h : ∃ s, reserve s = reserve r := ⟨r, rfl⟩
  rw [schedule, dite_eq_left h]
  exact reserve_injective h.choose_spec

theorem schedule_le (n : ℕ) (i : Bool) : (schedule n i).1 ≤ n := by
  unfold schedule
  split
  · next h => exact (reserve_le h.choose i).trans_eq h.choose_spec
  · exact Nat.zero_le _

end TopologyByExample.ConnectedCuts.Fan
