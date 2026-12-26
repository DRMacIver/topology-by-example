/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCompact
public import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.TinyBundle029

/-!
# Sequences in powers of directional intervals

Countable powers are first countable. Uncountable powers fail even
sequentiality, as shown by a dense subspace of countable support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {ι : Type*}

/-- Countable support is sequentially closed and dense, but omits some constants
on an uncountable index set. -/
theorem countable_of_sequential_power {X : Type*} [TopologicalSpace X] [T1Space X]
    [Nontrivial X] (h : SequentialSpace (ι → X)) : Countable ι := by
  classical
  obtain ⟨a, b, hba⟩ := exists_pair_ne X
  let A := {x : ι → X | {i | x i ≠ b}.Countable}
  have hs : IsSeqClosed A := by
    intro u p hu hp
    refine (countable_iUnion (t := fun n ↦ {i | u n i ≠ b}) hu).mono ?_
    intro i hi
    have hpi : p i ∈ ({b} : Set X)ᶜ := hi
    obtain ⟨n, hn⟩ := ((tendsto_pi_nhds.mp hp i).eventually
      (isOpen_compl_singleton.eventually_mem hpi)).exists
    exact mem_iUnion.mpr ⟨n, hn⟩
  have hd : (fun _ ↦ a) ∈ closure A := by
    apply mem_closure_iff.mpr
    intro U ho hx
    obtain ⟨F, u, hu, ht⟩ := isOpen_pi_iff.mp ho _ hx
    let x (i : ι) := if i ∈ F then a else b
    refine ⟨x, ht (fun i hi ↦ ?_), F.finite_toSet.countable.mono ?_⟩
    · simpa only [x, ite_eq_left (show i ∈ F from hi)] using (hu i hi).2
    intro i hi
    by_contra h'
    exact hi (ite_eq_right (show i ∉ F from h'))
  have hc : (fun _ ↦ a) ∈ A := hs.isClosed.closure_subset_iff.mpr Subset.rfl hd
  exact countable_univ_iff.mp (hc.mono fun _ _ ↦ hba)

/-- The two inward endpoints are distinct. -/
instance : Nontrivial Space :=
  ⟨⟨⟨right 0, Or.inr (Or.inl rfl)⟩, ⟨left 1, Or.inr (Or.inr rfl)⟩,
    fun e ↦ by cases congrArg Subtype.val e⟩⟩

/-- All powers have a compact open basis. -/
theorem prespectral (ι : Type*) : PrespectralSpace (ι → Space) :=
  prespectralSpace_pi_of_compact

/-- Countability of the coordinates is exactly the criterion for sequentiality. -/
theorem sequential_iff : SequentialSpace (ι → Space) ↔ Countable ι :=
  ⟨countable_of_sequential_power, fun _ ↦ inferInstance⟩

/-- Countability of the coordinates is exactly the Fréchet–Urysohn criterion. -/
theorem frechet_iff : FrechetUrysohnSpace (ι → Space) ↔ Countable ι :=
  ⟨fun _ ↦ sequential_iff.mp inferInstance, fun _ ↦ inferInstance⟩

/-- Countability of the coordinates is exactly the first-countability criterion. -/
theorem firstCountable_iff : FirstCountableTopology (ι → Space) ↔ Countable ι :=
  ⟨fun _ ↦ sequential_iff.mp inferInstance, fun _ ↦ inferInstance⟩

/-- An uncountable power is not sequential. -/
theorem not_sequential (ι : Type*) [Uncountable ι] : ¬SequentialSpace (ι → Space) :=
  fun h ↦ not_countable_iff.mpr ‹Uncountable ι› (sequential_iff.mp h)

end TopologyByExample.DirectionalInterval
