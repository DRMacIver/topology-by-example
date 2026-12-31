/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Suitable
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Data.Finset.Range

/-!
# Closed discrete sets inside sets without compact closure

Shrink an open cover of the closure to a countable cover by closed
neighborhoods. Points of the set escaping successive finite unions of
these neighborhoods form an infinite closed discrete subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {X : Type} [TopologicalSpace X]

/-- Sets with compact closure. -/
def Bounded (A : Set X) : Prop := IsCompact (closure A)

/-- In a countable regular Hausdorff space, a set without compact closure
contains an infinite closed discrete subset. -/
theorem discrete_of_unbounded [Countable X] [T3Space X] {A : Set X} (hn : ¬ Bounded A) :
    ∃ D ⊆ A, D.Infinite ∧ IsClosed D ∧ IsDiscrete D := by
  classical
  have hne : (closure A).Nonempty := ne_empty_iff_nonempty.mp fun h ↦
    hn (show IsCompact (closure A) by rw [h]; exact isCompact_empty)
  rw [Bounded, isCompact_iff_finite_subcover] at hn
  push Not at hn
  obtain ⟨ι, U, ho, hu, hf⟩ := hn
  obtain ⟨g, hg⟩ := (to_countable (closure A)).exists_eq_range hne
  choose k hk using fun n ↦ mem_iUnion.mp (hu (show g n ∈ closure A from
    hg.symm ▸ mem_range_self n))
  choose V hv hc hs using fun n ↦ exists_mem_nhds_isClosed_subset
    ((ho _).mem_nhds (hk n))
  let K (n : ℕ) := ⋃ i ∈ Finset.range (n + 1), V i
  have hx (n : ℕ) : ¬ A ⊆ K n := by
    intro h
    have hcl : IsClosed (K n) := isClosed_biUnion_finset fun i _ ↦ hc i
    apply hf ((Finset.range (n + 1)).image k)
    intro x hx
    obtain ⟨i, hi, hV⟩ := mem_iUnion₂.mp (closure_minimal h hcl hx)
    exact mem_biUnion (Finset.mem_image_of_mem _ hi) (hs i hV)
  choose d hd he using fun n ↦ not_subset.mp (hx n)
  have hfin (x : X) : ∃ W ∈ 𝓝 x, (d ⁻¹' W).Finite := by
    by_cases hm : x ∈ closure A
    · obtain ⟨i, rfl⟩ := (show x ∈ range g from hg ▸ hm)
      exact ⟨V i, hv i, (finite_lt_nat i).subset fun n h ↦
        lt_of_not_ge fun h' ↦ he n (mem_biUnion (Finset.mem_range.mpr
          (Nat.lt_succ_of_le h')) h)⟩
    exact ⟨(closure A)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hm,
      finite_empty.subset fun n h ↦ (h (subset_closure (hd n))).elim⟩
  refine ⟨range d, range_subset_iff.mpr hd, ?_, ?_⟩
  · intro h
    choose W hw hw' using hfin
    exact infinite_univ ((h.biUnion fun x _ ↦ hw' x).subset
      (show (univ : Set ℕ) ⊆ _ from fun n _ ↦
        mem_biUnion (mem_range_self n) (show d n ∈ W (d n) from mem_of_mem_nhds (hw _))))
  rw [← compl_mem_codiscrete_iff, codiscrete, codiscreteWithin_iff_locallyFiniteComplementWithin]
  intro x _
  obtain ⟨W, hw, hf⟩ := hfin x
  refine ⟨W, hw, (hf.image d).subset ?_⟩
  simp only [Set.sdiff_eq, compl_compl, univ_inter]
  rintro _ ⟨hx, n, rfl⟩
  exact ⟨n, hx, rfl⟩

end TopologyByExample.OpenProblems.Resolved.IdealGroups
