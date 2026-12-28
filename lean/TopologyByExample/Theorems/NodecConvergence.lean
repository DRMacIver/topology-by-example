/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpace
public import TopologyByExample.Theorems.CpDevelopable
public import TopologyByExample.Theorems.NodecCompactSets
import all TopologyByExample.Theorems.NodecCompactSets
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sequence selection and open expansions in nodec spaces

In a Hausdorff nodec space, a compact neighbourhood can be shrunk
to avoid all but one nonisolated point. Under limit point compactness
the whole space has just finitely many nonisolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Decreasing sequences of empty intersection eventually consist of open sets. -/
theorem deltaSet_of_limitPointCompact (h : NodecSpace X)
    (hl : ∀ D : Set X, D.Infinite → ∃ x, AccPt x (𝓟 D)) : DeltaSetSpace X := by
  classical
  let D := {x : X | ¬ IsOpen ({x} : Set X)}
  have hf : D.Finite := by
    by_contra hn
    obtain ⟨E, _, hi, hc, hd⟩ := h.infinite_closed_discrete hn (fun _ hx ↦ hx)
    obtain ⟨x, hx⟩ := hl E hi
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx
  intro H hm he
  have ex (x : D) : ∃ n, x.val ∉ H n := by
    by_contra! hx
    exact (he.subset (mem_iInter.mpr hx) : x.val ∈ (∅ : Set X))
  choose k hk using ex
  have := hf.to_subtype
  obtain ⟨N, hN⟩ := (finite_range k).bddAbove
  refine ⟨fun i ↦ if N ≤ i then H i else univ, fun i ↦ ?_,
    eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · dsimp only
    split
    · rename_i hi
      refine ⟨?_, subset_rfl⟩
      rw [← biUnion_of_singleton (H i)]
      exact isOpen_biUnion fun y hy ↦ by_contra fun e ↦
        hk ⟨y, e⟩ (hm ((hN (mem_range_self _)).trans hi) hy)
    exact ⟨isOpen_univ, subset_univ _⟩
  apply show x ∉ ⋂ i, H i by rw [he]; exact notMem_empty _
  refine mem_iInter.mpr fun i ↦ hm (le_max_right N i) ?_
  simpa only [ite_eq_left (le_max_left N i)] using mem_iInter.mp hx (max N i)

private theorem compact_at [LocallyCompactSpace X] (h : NodecSpace X) (x : X) :
    ∃ K : Set X, x ∈ interior K ∧ ∀ U, IsOpen U → x ∈ U → (K \ U).Finite := by
  obtain ⟨C, hc, hxc⟩ := exists_compact_mem_nhds x
  let D := {y ∈ C | ¬ IsOpen ({y} : Set X)}
  have hd : D.Finite := h.finite_nonisolated hc (fun _ hy ↦ hy.1) (fun _ hy ↦ hy.2)
  obtain ⟨K, hk, hxk, hs⟩ := exists_compact_subset
    (isOpen_interior.sdiff (hd.sdiff (t := {x})).isClosed)
    (show x ∈ interior C \ (D \ {x}) from
      ⟨mem_interior_iff_mem_nhds.mpr hxc, fun he ↦ he.2 rfl⟩)
  refine ⟨K, hxk, fun U hu hx ↦ (hk.diff hu).finite ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
    ⟨{y}, ?_, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hy)⟩
  exact by_contra fun hn ↦ (hs hy.1).2
    ⟨⟨interior_subset (hs hy.1).1, hn⟩, fun he ↦ hy.2 ((show y = x from he).symm ▸ hx)⟩

/-- Distinct choices in one compact neighbourhood, allowing repetitions
of the limit itself, suffice for strict Fréchet selection. -/
theorem strict_of_locallyCompact [LocallyCompactSpace X] (h : NodecSpace X) :
    StrictlyFrechetUrysohn X := by
  classical
  intro A x hx
  obtain ⟨K, hxk, hf⟩ := h.compact_at x
  by_cases hp : ∀ n, x ∈ A n
  · exact ⟨fun _ ↦ x, hp, tendsto_const_nhds⟩
  obtain ⟨k, hk⟩ := not_forall.mp hp
  have hi (n : ℕ) (hn : x ∉ A n) : (K ∩ A n).Infinite := by
    intro hfin
    obtain ⟨y, ⟨hyK, hy⟩, hyA⟩ := mem_closure_iff.mp (hx n) _
      (isOpen_interior.inter hfin.isClosed.isOpen_compl)
      ⟨hxk, fun he ↦ hn he.2⟩
    exact hy ⟨interior_subset hyK, hyA⟩
  let r (n : ℕ) := if x ∈ A n then k else n
  have hr (n : ℕ) : x ∉ A (r n) := by
    unfold r
    split <;> assumption
  obtain ⟨a, ha, hm⟩ := Alpha.choose_distinct (fun n ↦ K ∩ A (r n)) (fun n ↦ hi _ (hr n))
  refine ⟨fun n ↦ if x ∈ A n then x else a n, fun n ↦ ?_, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
  · dsimp only
    split
    · assumption
    rename_i hn
    simpa only [r, ite_eq_right hn] using (hm n).2
  have hev : ∀ᶠ n in atTop, a n ∉ K \ U := by
    rw [← Nat.cofinite_eq_atTop]
    change (a ⁻¹' (K \ U))ᶜ ∈ cofinite
    have hpre := (hf U ho hu).preimage ha.injOn
    exact mem_cofinite.mpr (by simpa only [compl_compl] using hpre)
  refine hev.mono fun n hn ↦ ?_
  change (if x ∈ A n then x else a n) ∈ U
  split
  · exact hu
  exact by_contra fun he ↦ hn ⟨(hm n).1, he⟩

end TopologyByExample.NodecSpace
