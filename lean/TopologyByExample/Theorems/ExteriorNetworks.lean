/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallNetworks
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SparseTwin049
import Mathlib.Tactic.TypeStar

/-!
# Counting Gδ points using exteriors

In a semi-Hausdorff space the exterior of a regular open set need not
contain a point omitted by the set. Its closure does contain that point.
Sampling these exteriors gives a network under countable tightness and
Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.SmallNetworks

variable {X : Type*} [TopologicalSpace X] [LindelofSpace X] [CountablyTightSpace X]

/-- Countable intersections of closures of countable subsets of a dense set
form a network under semi-Hausdorff separation. -/
theorem exterior_network [SemiHausdorffSpace X] {D : Set X} (hd : Dense D)
    (x : X) (V : Set X) (ho : IsOpen V) (hx : x ∈ V) :
    ∃ f : ℕ → ℕ → D, x ∈ ⋂ n, closure (range fun k ↦ (f n k).val) ∧
      (⋂ n, closure (range fun k ↦ (f n k).val)) ⊆ V := by
  let I := {U : Set X // IsRegularOpen U ∧ x ∉ U}
  have : Nonempty I := ⟨⟨∅, isRegularOpen_iff.mpr (by simp), notMem_empty _⟩⟩
  have hcov : Vᶜ ⊆ ⋃ i : I, i.val := by
    intro y hy
    obtain ⟨U, hu, h, hm⟩ :=
      SemiHausdorffSpace.out (show y ≠ x from fun he ↦ hy (he.symm ▸ hx))
    exact mem_iUnion.mpr ⟨⟨U, hu, hm⟩, h⟩
  obtain ⟨U, hu⟩ := ho.isClosed_compl.isLindelof.indexed_countable_subcover
    (fun i : I ↦ i.val) (fun i ↦ i.property.1.isOpen) hcov
  have sample (n : ℕ) : ∃ p : ℕ → D, x ∈ closure (range fun k ↦ (p k).val) ∧
      closure (range fun k ↦ (p k).val) ⊆ (U n).valᶜ := by
    have hs : x ∈ closure (closure (U n).val)ᶜ := by
      rw [closure_compl, isRegularOpen_iff.mp (U n).property.1]
      exact (U n).property.2
    have ht := closure_minimal (hd.open_subset_closure_inter
      (isClosed_closure (s := (U n).val)).isOpen_compl) isClosed_closure hs
    obtain ⟨A, ha, hc, hx⟩ := CountablyTightSpace.out _ _ ht
    obtain ⟨g, rfl⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hx⟩)
    let p (k : ℕ) : D := ⟨g k, (ha (mem_range_self k)).2⟩
    refine ⟨p, hx, closure_minimal ?_ (U n).property.1.isOpen.isClosed_compl⟩
    exact ha.trans (inter_subset_left.trans (compl_subset_compl.mpr subset_closure))
  choose f hf hs using sample
  refine ⟨f, mem_iInter.mpr hf, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨n, h⟩ := mem_iUnion.mp (hu hn)
  exact hs n (mem_iInter.mp hy n) h

/-- Exterior samples from a dense set of size at most continuum code Gδ points. -/
theorem semiHausdorff [SemiHausdorffSpace X] (hd : Cardinals.density X ≤ 𝔠)
    (h : ∀ x : X, IsGδ ({x} : Set X)) : #X ≤ 𝔠 := by
  obtain ⟨D, hD, hsize⟩ := Cardinals.exists_dense_mk_le_density X
  exact of_network (fun f : ℕ → ℕ → D ↦ ⋂ n, closure (range fun k ↦ (f n k).val))
    (PiBounds.seq_size (PiBounds.seq_size (hsize.trans hd))) (exterior_network hD) h

/-- The Hausdorff case of the Arhangel'skiĭ–Šapirovskiĭ bound at ℵ₀. -/
theorem hausdorff [T2Space X] (h : ∀ x : X, IsGδ ({x} : Set X)) : #X ≤ 𝔠 := by
  apply OpenProblems.Solutions.TbeOp0521.card_le_two_pow_of (κ := ℵ₀) le_rfl
  · intro U ho hu
    obtain ⟨V, hv, hc, he⟩ := (isLindelof_univ (X := X)).elim_countable_subcover_image
      (c := id) ho (by rw [sUnion_eq_biUnion] at hu; exact hu.ge)
    refine ⟨V, hv, le_aleph0_iff_set_countable.mpr hc, univ_subset_iff.mp ?_⟩
    rw [sUnion_eq_biUnion]
    exact he
  · intro A x hx
    obtain ⟨B, hb, hc, he⟩ := CountablyTightSpace.out _ _ hx
    exact ⟨B, hb, le_aleph0_iff_set_countable.mpr hc, he⟩
  · intro x
    obtain ⟨U, ho, he⟩ := (h x).eq_iInter_nat
    exact ⟨range U, forall_mem_range.mpr ho, by rw [sInter_range, ← he],
      le_aleph0_iff_set_countable.mpr (countable_range _)⟩

end TopologyByExample.SmallNetworks
