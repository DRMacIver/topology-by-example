/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SimonRetract.Space

/-!
# Simon's compactum is projective

Two disjoint open sets are separated on the dense tree by one clopen
set. Indeed, taking the clopen neighbourhoods in turn, we may delete
the finitely many earlier neighbourhoods from the other side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.SimonRetract

open Set Filter Topology

private theorem choose_patches (z : ℕ → K) {U : Set K} (ho : IsOpen U) :
    ∃ A : ℕ → Set ℕ, (∀ i, patch (A i) ⊆ U) ∧ ∀ i, z i ∈ U → A i ∈ (z i).val := by
  have h (i) : ∃ A, patch A ⊆ U ∧ (z i ∈ U → A ∈ (z i).val) := by
    by_cases hi : z i ∈ U
    · obtain ⟨A, ha, hs⟩ := patch_subset ho hi
      exact ⟨A, hs, fun _ ↦ ha⟩
    · exact ⟨∅, fun x h ↦ (Filter.empty_notMem (f := (x.val : Filter ℕ)) h).elim,
        fun h ↦ (hi h).elim⟩
  choose A hA hA' using h
  exact ⟨A, hA, hA'⟩

private theorem separate (U V : Set K) (hu : IsOpen U) (hv : IsOpen V) (h : Disjoint U V) :
    ∃ C : Set K, IsClopen C ∧ U ⊆ C ∧ V ⊆ Cᶜ := by
  obtain ⟨e, he⟩ := exists_surjective_nat (List ℕ)
  let z := point ∘ e
  have hz : DenseRange z := by
    unfold DenseRange z
    rw [range_comp, he.range_eq, image_univ]
    exact dense_point
  obtain ⟨A, hA, hA'⟩ := choose_patches z hu
  obtain ⟨B, hB, hB'⟩ := choose_patches z hv
  let C := ⋃ i, A i \ ⋃ j ≤ i, B j
  refine ⟨patch C, clopen_patch _, ?_, ?_⟩
  · refine (hz.open_subset_closure_inter hu).trans (closure_minimal ?_ (clopen_patch C).isClosed)
    rintro _ ⟨hi, i, rfl⟩
    have hh : ∀ᶠ n in (z i).val, ∀ j ∈ Iic i, n ∉ B j :=
      (eventually_all_finite (finite_Iic i)).mpr fun j _ ↦
        Ultrafilter.compl_mem_iff_notMem.mpr fun hj ↦ disjoint_left.mp h hi (hB j hj)
    apply mem_of_superset (inter_mem (hA' i hi) hh)
    rintro n ⟨hn, hn'⟩
    refine mem_iUnion.mpr ⟨i, hn, ?_⟩
    intro hb
    obtain ⟨j, hj, hbj⟩ := mem_iUnion₂.mp hb
    exact hn' j hj hbj
  · refine (hz.open_subset_closure_inter hv).trans
      (closure_minimal ?_ (clopen_patch C).isOpen.isClosed_compl)
    rintro _ ⟨hi, i, rfl⟩
    have hh : ∀ᶠ n in (z i).val, ∀ j ∈ Iic i, n ∉ A j :=
      (eventually_all_finite (finite_Iic i)).mpr fun j _ ↦
        Ultrafilter.compl_mem_iff_notMem.mpr fun hj ↦ disjoint_left.mp h (hA j hj) hi
    intro hc
    obtain ⟨n, hn, hn', hn''⟩ := Filter.nonempty_of_mem (inter_mem hc (inter_mem (hB' i hi) hh))
    obtain ⟨j, hj, hj'⟩ := mem_iUnion.mp hn
    rcases le_total j i with hji | hij
    · exact hn'' j hji hj
    · exact hj' (mem_iUnion₂.mpr ⟨i, hij, hn'⟩)

instance : ExtremallyDisconnected K where
  open_closure U hu := by
    obtain ⟨C, hc, h₁, h₂⟩ := separate U (closure U)ᶜ hu isClosed_closure.isOpen_compl
      (disjoint_compl_right.mono_left subset_closure)
    rw [Subset.antisymm (closure_minimal h₁ hc.isClosed) (compl_subset_compl.mp h₂)]
    exact hc.isOpen

end TopologyByExample.OpenProblems.Resolved.SimonRetract
