/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottCodes
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Sequences
public import TopologyByExample.Operators.SparseTwin002

/-!
# Lindelöfness of the tower of marked supports

If a level needs uncountably many open sets, remove every open set of
parameters whose valid codes need only countably many. At a good point
of the remaining compact family, any covering neighbourhood of the
limiting support must catch a nearby valid code. A directed chain of
tail unions witnesses this using Scott openness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology PiNat TopologicalSpace

namespace TopologyByExample.MarkedScottSum

open ScottTower (C blank)

variable {A : Set C} {n : ℕ} {K : Set Parameters} {p : K}

section Cover

variable {ι : Type} (U : ι → Set (Tower A))

private def Small (n : ℕ) (S : Set Parameters) : Prop :=
  ∃ t : Set ι, t.Countable ∧ ∀ p ∈ S, ∀ h : Valid A n p, point h ∈ ⋃ i ∈ t, U i

private theorem kernel (n : ℕ) (hn : ¬Small U n univ) :
    ∃ K : Set Parameters, IsClosed K ∧ K.Nonempty ∧
      ∀ (p : K) (i : ι), p ∈ closure {q : K | ∃ h : Valid A n q.val, point h ∉ U i} := by
  let J := {V : Set Parameters // IsOpen V ∧ Small U n V}
  let W := ⋃ j : J, j.val
  have ho : IsOpen W := isOpen_iUnion fun j ↦ j.property.1
  obtain ⟨a, ha, hcov⟩ := (HereditarilyLindelofSpace.isLindelof W).elim_countable_subcover
    (fun j : J ↦ j.val) (fun j ↦ j.property.1) (Subset.refl W)
  choose t ht hc using fun j : J ↦ j.property.2
  have hw : Small U n W := by
    refine ⟨⋃ j ∈ a, t j, ha.biUnion fun j _ ↦ ht j, fun p hp hv ↦ ?_⟩
    obtain ⟨j, hj, hpj⟩ := mem_iUnion₂.mp (hcov hp)
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hc j p hpj hv)
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨j, hj, hi⟩, hu⟩
  refine ⟨Wᶜ, ho.isClosed_compl, ?_, ?_⟩
  · by_contra h
    exact hn ((eq_univ_of_forall (fun p ↦ by_contra fun hp ↦ h ⟨p, hp⟩) : W = univ) ▸ hw)
  intro p i
  refine mem_closure_iff.mpr fun V hv hp ↦ ?_
  obtain ⟨B, hb, rfl⟩ := isOpen_induced_iff.mp hv
  by_contra hm
  have hB : Small U n B := by
    obtain ⟨b, hbc, hbw⟩ := hw
    refine ⟨insert i b, hbc.insert i, fun q hq h ↦ ?_⟩
    by_cases hqw : q ∈ W
    · obtain ⟨k, hk, hu⟩ := mem_iUnion₂.mp (hbw q hqw h)
      exact mem_iUnion₂.mpr ⟨k, mem_insert_of_mem i hk, hu⟩
    refine mem_iUnion₂.mpr ⟨i, mem_insert _ _, ?_⟩
    exact Classical.byContradiction fun h' ↦ hm ⟨⟨q, hqw⟩, hq, h, h'⟩
  exact p.property (mem_iUnion.mpr ⟨⟨B, hb, hB⟩, hp⟩)

private theorem small_level (hA : IsMarking A) (ho : ∀ i, IsOpen (U i))
    (hc : univ ⊆ ⋃ i, U i) (n : ℕ) : Small U n univ := by
  by_contra hn
  obtain ⟨K, hk, hne, hK⟩ := kernel U n hn
  obtain ⟨p, hp⟩ := hA.good n hk hne
  obtain ⟨j, _⟩ := mem_iUnion.mp (hc (mem_univ (atom A blank)))
  obtain ⟨v, hv, hv'⟩ := mem_closure_iff_seq_limit.mp (hK p j)
  have hi := hp.isolates hv' (fun m ↦ (hv m).choose)
  let s : Tower A := ⟨_, ⟨n, p.val.1, rfl⟩, hi⟩
  obtain ⟨i, hsu⟩ := mem_iUnion.mp (hc (mem_univ s))
  obtain ⟨u, hu, hu'⟩ := mem_closure_iff_seq_limit.mp (hK p i)
  obtain ⟨m, hm⟩ := hp.meets hu' (fun m ↦ (hu m).choose) rfl (ho i) hsu
  exact (hu m).choose_spec hm

end Cover

/-- Simultaneously marking the branches preserves Lindelöfness of the tower. -/
theorem IsMarking.lindelof_tower (hA : IsMarking A) : LindelofSpace (Tower A) := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  choose t ht hcov using small_level U hA ho hc
  refine ⟨⋃ n, t n, countable_iUnion ht, fun s _ ↦ ?_⟩
  obtain ⟨n, p, h, rfl⟩ := hA.covers s
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hcov n p (mem_univ _) h)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨n, hi⟩, hu⟩

/-- Adjoining the second countable summand preserves Lindelöfness. -/
theorem IsMarking.lindelof (hA : IsMarking A) : LindelofSpace (Space A) := by
  have := hA.lindelof_tower
  have := SmythPowerdomain.secondCountableTopology (Y := A)
  infer_instance

end TopologyByExample.MarkedScottSum
