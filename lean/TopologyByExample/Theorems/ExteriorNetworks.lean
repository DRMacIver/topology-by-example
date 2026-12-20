/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallNetworks
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin049
import Mathlib.Tactic.TypeStar

/-!
# Counting Gδ points using exteriors

In a semi-Hausdorff space the exterior of a regular open set need not
contain a point omitted by the set. Its closure does contain that point.
Sampling these exteriors gives a network under countable tightness and
meta-Lindelöfness. Restricting to the closure of a countable subset
of the dense set gives a Lindelöf subspace in which we can take the samples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.SmallNetworks

section MetaLindelof

variable {X : Type*} [TopologicalSpace X] [h : MetaLindelofSpace X]

/-- Point-countable refinements give Lindelöf closures of countable sets. -/
theorem lindelof_closure {C : Set X} (hc : C.Countable) : IsLindelof (closure C) := by
  refine isLindelof_of_countable_subcover fun U ho hu ↦ ?_
  let B := insert (closure C)ᶜ (range U)
  have op : ∀ b ∈ B, IsOpen b := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact isClosed_closure.isOpen_compl
    · exact ho i
  have cov : ⋃₀ B = univ := by
    rw [sUnion_insert, sUnion_range, eq_univ_iff_forall]
    intro x
    exact or_iff_not_imp_left.mpr fun h ↦ hu (not_not.mp h)
  obtain ⟨V, hv, hp⟩ := h.refineCover B op cov
  let S := ⋃ y ∈ C, {v ∈ V 0 | y ∈ v}
  have hs : S.Countable := hc.biUnion fun y _ ↦ hp y
  have href (v : S) : ∃ i, v.val ⊆ U i := by
    obtain ⟨y, hy, hv', hym⟩ := mem_iUnion₂.mp v.property
    obtain ⟨b, hb, hsub⟩ := (hv 0).refines _ hv'
    rcases hb with rfl | ⟨i, rfl⟩
    · exact (hsub hym (subset_closure hy)).elim
    exact ⟨i, hsub⟩
  choose f hf using href
  have : Countable S := hs.to_subtype
  refine ⟨range f, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨v, hv', hxv⟩ := mem_sUnion.mp
    (show x ∈ ⋃₀ V 0 by rw [(hv 0).cover]; exact mem_univ _)
  obtain ⟨y, hyv, hy⟩ := mem_closure_iff.mp hx v ((hv 0).isOpen v hv') hxv
  let w : S := ⟨v, mem_iUnion₂.mpr ⟨y, hy, hv', hyv⟩⟩
  exact mem_iUnion₂.mpr ⟨_, mem_range_self w, hf w hxv⟩

variable [CountablyTightSpace X]

/-- Countable intersections of closures of countable subsets of a dense set
form a network under semi-Hausdorff separation and meta-Lindelöfness. -/
theorem exterior_network_meta [SemiHausdorffSpace X] {D : Set X} (hd : Dense D)
    (x : X) (V : Set X) (ho : IsOpen V) (hx : x ∈ V) :
    ∃ f : ℕ → ℕ → D, x ∈ ⋂ n, closure (range fun k ↦ (f n k).val) ∧
      (⋂ n, closure (range fun k ↦ (f n k).val)) ⊆ V := by
  obtain ⟨C, hC, hc, hcx⟩ := CountablyTightSpace.out _ _ (hd x)
  have hl := (lindelof_closure hc).inter_right ho.isClosed_compl
  let I := {U : Set X // IsRegularOpen U ∧ x ∉ U}
  have : Nonempty I := ⟨⟨∅, isRegularOpen_iff.mpr (by simp), notMem_empty _⟩⟩
  have hcov : closure C ∩ Vᶜ ⊆ ⋃ i : I, i.val := by
    intro y hy
    obtain ⟨U, hu, h, hm⟩ :=
      SemiHausdorffSpace.out (show y ≠ x from fun he ↦ hy.2 (he.symm ▸ hx))
    exact mem_iUnion.mpr ⟨⟨U, hu, hm⟩, h⟩
  obtain ⟨U, hu⟩ := hl.indexed_countable_subcover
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
  obtain ⟨g, rfl⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hcx⟩)
  let p (k : ℕ) : D := ⟨g k, hC (mem_range_self k)⟩
  let F : ℕ → ℕ → D := (Nat.casesOn · p f)
  refine ⟨F, mem_iInter.mpr ?_, fun y hy ↦ ?_⟩
  · rintro (_ | n)
    · exact hcx
    exact hf n
  by_contra hn
  obtain ⟨n, h⟩ := mem_iUnion.mp (hu ⟨mem_iInter.mp hy 0, hn⟩)
  exact hs n (mem_iInter.mp hy (n + 1)) h

/-- In a semi-Hausdorff, meta-Lindelöf, countably tight space, exterior samples
from a dense set of size at most continuum code Gδ points. -/
theorem semiHausdorff_meta [SemiHausdorffSpace X] (hd : Cardinals.density X ≤ 𝔠)
    (h : ∀ x : X, IsGδ ({x} : Set X)) : #X ≤ 𝔠 := by
  obtain ⟨D, hD, hsize⟩ := Cardinals.exists_dense_mk_le_density X
  exact of_network (fun f : ℕ → ℕ → D ↦ ⋂ n, closure (range fun k ↦ (f n k).val))
    (PiBounds.seq_size (PiBounds.seq_size (hsize.trans hd))) (exterior_network_meta hD) h

end MetaLindelof

variable {X : Type*} [TopologicalSpace X] [LindelofSpace X] [CountablyTightSpace X]

/-- Countable intersections of closures of countable subsets of a dense set
form a network under semi-Hausdorff separation. -/
theorem exterior_network [SemiHausdorffSpace X] {D : Set X} (hd : Dense D)
    (x : X) (V : Set X) (ho : IsOpen V) (hx : x ∈ V) :
    ∃ f : ℕ → ℕ → D, x ∈ ⋂ n, closure (range fun k ↦ (f n k).val) ∧
      (⋂ n, closure (range fun k ↦ (f n k).val)) ⊆ V := by
  have := para_of_lindelof (X := X)
  have := meta_of_para (X := X)
  exact exterior_network_meta hd x V ho hx

/-- Exterior samples from a dense set of size at most continuum code Gδ points. -/
theorem semiHausdorff [SemiHausdorffSpace X] (hd : Cardinals.density X ≤ 𝔠)
    (h : ∀ x : X, IsGδ ({x} : Set X)) : #X ≤ 𝔠 := by
  have := para_of_lindelof (X := X)
  have := meta_of_para (X := X)
  exact semiHausdorff_meta hd h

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
