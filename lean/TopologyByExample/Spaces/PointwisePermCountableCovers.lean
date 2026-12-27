/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermWitnesses
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Data.Nat.Pairing

/-!
# Countable covers of the countably supported group

Repeat every cover member infinitely often and pick a witness outside
the current member in each unresolved cell. On an unresolved branch
the witnesses would converge, contradicting the repetition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem countable_partition (hs : d.Supported) (hc : d.ContainsCountable)
    (U : Set (Set d.Space)) (hu : U.Countable) (ho : ∀ u ∈ U, IsOpen u) (hv : ⋃₀ U = univ) :
    ∃ V : d.Space → Set d.Space,
      (∀ g, g ∈ V g ∧ IsOpen (V g) ∧ ∃ u ∈ U, V g ⊆ u) ∧
      ∀ g f, f ∈ V g → V f = V g := by
  classical
  have hm (g : d.Space) : ∃ u ∈ U, g ∈ u :=
    mem_sUnion.mp (hv.symm ▸ mem_univ g)
  obtain ⟨u, h, -⟩ := hm 1
  obtain ⟨L, he⟩ := hu.exists_eq_range ⟨u, h⟩
  let Q := fun C : Set d.Space ↦ ∃ u ∈ U, C ⊆ u
  have ha (n : ℕ) (C : Set d.Space) : ∃ g, ¬Q C → g ∈ C ∧ g ∉ L n.unpair.1 := by
    by_cases hq : Q C
    · exact ⟨1, fun h' ↦ (h' hq).elim⟩
    have hn : ¬C ⊆ L n.unpair.1 := fun h ↦ hq ⟨_, he.symm ▸ mem_range_self n.unpair.1, h⟩
    obtain ⟨g, hg⟩ := not_subset.mp hn
    exact ⟨g, fun _ ↦ hg⟩
  choose a ha' using ha
  obtain ⟨P, hp⟩ := d.scheduled_plan hs hc a a
  refine d.partition P Q fun g ↦ ?_
  by_contra! hn
  have hx (n) := ha' n _ (hn n)
  obtain ⟨f, hf, -⟩ := hp g (fun n ↦ (hx n).1) (fun n ↦ (hx n).1)
  obtain ⟨v, hv, hf'⟩ := hm f
  obtain ⟨j, rfl⟩ : v ∈ range L := he ▸ hv
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hf.eventually ((ho _ hv).eventually_mem hf'))
  exact (hx (Nat.pair j k)).2 (by simpa using hk _ (Nat.right_le_pair j k))

theorem restricted_countably_paracompact (hs : d.Supported) (hc : d.ContainsCountable) :
    CountablyParacompactSpace d.Space := by
  constructor
  intro U hu ho hv
  obtain ⟨V, hV, he⟩ := d.countable_partition hs hc U hu ho hv
  refine ⟨range V, forall_mem_range.mpr fun g ↦ (hV g).2.1,
    eq_univ_of_forall fun g ↦ mem_sUnion.mpr ⟨_, mem_range_self g, (hV g).1⟩, ?_,
    forall_mem_range.mpr fun g ↦ (hV g).2.2⟩
  intro x
  refine ⟨V x, (hV x).2.1.mem_nhds (hV x).1,
    (finite_singleton (⟨_, mem_range_self x⟩ : range V)).subset ?_⟩
  rintro ⟨_, ⟨g, rfl⟩⟩ ⟨y, hy, hx⟩
  exact Subtype.ext ((he _ _ hy).symm.trans (he _ _ hx))

end Data

end TopologyByExample.PointwisePerm
