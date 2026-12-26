/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottCodes
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Theorems.Networks
import Mathlib.Topology.Sequences

/-!
# Counting the marks

For countably many marks, signal each equality of a leaf with a mark by
an extra bit. The resulting second countable parameter spaces map
continuously onto the levels, giving a countable network.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MarkedScottSum

open ScottTower (C)

variable {A : Set C} {n : ℕ}

private def signals (A : Set C) (n : ℕ) : Set (Parameters × (ℕ × A → Bool)) :=
  {z |
    Valid A n z.1 ∧ ∀ i (a : A), z.2 (i, a) = true ↔ leaf n i z.1.1 = a.val}

private abbrev Signalled (A : Set C) (n : ℕ) := ↥(signals A n)

private def project (z : Signalled A n) : Tower A := point z.property.1

private theorem continuous_project [Countable A] :
    Continuous (project (A := A) (n := n)) := by
  refine continuous_point (f := fun z : Signalled A n ↦ z.val.1)
    (continuous_fst.comp continuous_subtypeVal) (fun z ↦ z.property.1) ?_
  intro z i ha
  let a : A := ⟨leaf n i z.val.1.1, ha⟩
  have hc : Continuous fun t : Signalled A n ↦ t.val.2 (i, a) :=
    (continuous_apply _).comp (continuous_snd.comp continuous_subtypeVal)
  have he := (z.property.2 i a).mpr rfl
  filter_upwards [(hc.tendsto z).eventually_mem
    ((isOpen_discrete ({true} : Set Bool)).mem_nhds he)] with y hy
  exact (y.property.2 i a).mp hy

/-- For countably many marks the signal bits still form a second countable product. -/
theorem countable_network (hA : A.Countable) : CountableNetwork (Space A) := by
  classical
  have : Countable A := hA.to_subtype
  have := SmythPowerdomain.secondCountableTopology (Y := A)
  let D := (Σ n, Signalled A n) ⊕ SmythPowerdomain A
  let f : D → Space A := Sum.map (fun z ↦ project z.2) id
  have hf : Continuous f := (continuous_sigma_iff.mpr fun _ ↦ continuous_project).sumMap
    continuous_id
  have hs : Function.Surjective f := by
    rintro (p | q)
    · obtain ⟨n, x, h, rfl⟩ := IsMarking.covers (marking_countable hA) p
      let b (j : ℕ × A) := decide (leaf n j.1 x.1 = j.2.val)
      let z : Signalled A n := ⟨(x, b), h, fun i a ↦ by simp [b]⟩
      exact ⟨Sum.inl ⟨n, z⟩, rfl⟩
    exact ⟨Sum.inr q, rfl⟩
  refine ⟨⟨Set.image f '' countableBasis D, (countable_countableBasis D).image _, ?_⟩⟩
  intro x U ho hx
  obtain ⟨z, rfl⟩ := hs x
  obtain ⟨s, hs, hz, hu⟩ := (isBasis_countableBasis D).exists_subset_of_mem_open
    (show z ∈ f ⁻¹' U from hx) (ho.preimage hf)
  exact ⟨_, mem_image_of_mem _ hs, mem_image_of_mem _ hz, image_subset_iff.mpr hu⟩

end TopologyByExample.MarkedScottSum
