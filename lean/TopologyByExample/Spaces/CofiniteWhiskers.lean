/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Spaces.UltrafilterCofinite
import all TopologyByExample.Spaces.UltrafilterCofinite

/-!
# A cofinite core with separate convergent sequences

Attaching isolated points to each member of a cofinite space gives regular open
separators while retaining a filtered family of compact saturated sets missing
its intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The limit points and their respective sequences. -/
inductive CofiniteWhiskers
  | root (n : ℕ)
  | isolated (n k : ℕ)

namespace CofiniteWhiskers

instance : Nonempty CofiniteWhiskers := ⟨root 0⟩
instance : Nontrivial CofiniteWhiskers := ⟨root 0, isolated 0 0, by simp⟩

instance : TopologicalSpace CofiniteWhiskers where
  IsOpen U := ∀ n, root n ∈ U → root ⁻¹' U ∈ cofinite ∧ isolated n ⁻¹' U ∈ cofinite
  isOpen_univ := by simp
  isOpen_inter U V hu hv n hn :=
    ⟨inter_mem (hu n hn.1).1 (hv n hn.2).1, inter_mem (hu n hn.1).2 (hv n hn.2).2⟩
  isOpen_sUnion S hs n hn := by
    obtain ⟨U, hu, hn⟩ := hn
    have h := subset_sUnion_of_mem hu
    exact ⟨mem_of_superset (hs U hu n hn).1 (preimage_mono h),
      mem_of_superset (hs U hu n hn).2 (preimage_mono h)⟩

private theorem clopen_point (n k : ℕ) : IsClopen {isolated n k} := by
  refine ⟨isOpen_compl_iff.mp ?_, fun _ h ↦ by simp at h⟩
  intro i _
  by_cases h : i = n <;> simp [preimage, h]

private def branch : CofiniteWhiskers → ℕ
  | root n | isolated n _ => n

private theorem regular {U : Set CofiniteWhiskers} (h : IsClopen U) : IsRegularOpen U := by
  rw [isRegularOpen_iff, h.1.closure_eq, h.2.interior_eq]

/-- The complement of any single branch separates all other roots from that root. -/
instance : SemiHausdorffSpace CofiniteWhiskers where
  out := by
    rintro (i | ⟨i, k⟩) (j | ⟨j, l⟩) hn
    · let U := {x | branch x ≠ j}
      have ho : IsOpen U := by
        intro n h
        have hne : n ≠ j := h
        simp [preimage, U, branch, hne]
      refine ⟨_, isRegularOpen_interior_closure U,
        interior_maximal subset_closure ho
          (show root i ∈ U from fun he ↦ hn (congrArg root he)), ?_⟩
      intro h
      obtain ⟨k, hk⟩ := Filter.nonempty_of_mem
        ((show IsOpen (interior (closure U)) from isOpen_interior) j h).2
      obtain ⟨x, hx, hxu⟩ := mem_closure_iff.mp (interior_subset
        (show isolated j k ∈ interior (closure U) from hk)) _ (clopen_point j k).2 rfl
      exact hxu (congrArg branch (show x = isolated j k from hx))
    · exact ⟨_, regular (clopen_point j l).compl, hn, fun h ↦ h rfl⟩
    · exact ⟨_, regular (clopen_point i k), rfl, Ne.symm hn⟩
    · exact ⟨_, regular (clopen_point i k), rfl, Ne.symm hn⟩

private theorem compact_root (S : Set ℕ) : IsCompact (root '' S) := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
  · simp
  have ht : Tendsto root cofinite (𝓝 (root n)) := by
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_of_superset (ho n hx).1 (preimage_mono hv)
  have hc := (ht.comp (Subtype.val_injective (p := (· ∈ S))).tendsto_cofinite
    ).isCompact_insert_range_of_cofinite
  simpa [range_comp, insert_eq_of_mem (mem_image_of_mem root hn)] using hc

/-- Cofinite subsets of the core give a counterexample to well-filteredness. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace CofiniteWhiskers := by
  have : T1Space CofiniteWhiskers := SemiHausdorffSpace.t1
  exact UltrafilterCofinite.not_wf root (fun _ _ ↦ root.inj) compact_root

end CofiniteWhiskers
end TopologyByExample
