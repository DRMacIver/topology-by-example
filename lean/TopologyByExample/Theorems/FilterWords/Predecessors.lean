/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Stars
public import TopologyByExample.Theorems.DeltaSetSpace
public import TopologyByExample.Theorems.WeaklySigmaDiscrete

/-!
# Open cones and finite predecessor sets

Every word belongs to only finitely many cones. This point-finite
family of neighbourhoods gives the Δ property and a weakly
σ-discrete decomposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- Cones are point-finite, with at most one ancestor at each length. -/
theorem finite_ancestors (s : Tree F) : {t | s ∈ cone t}.Finite := by
  refine Set.Finite.of_finite_image (f := fun t : Tree F ↦ List.length t)
    ((finite_Iic (List.length s)).subset ?_) ?_
  · rintro _ ⟨t,ht,rfl⟩
    exact length_le ht
  intro t ht u hu he
  exact (List.suffix_of_suffix_length_le ht hu (le_of_eq he)).eq_of_length he

/-- Expand each set in the decreasing sequence by the cones at its
points. No word can remain in the expansion indefinitely. -/
theorem delta_space : DeltaSetSpace (Tree F) := by
  intro H hm hh
  let U (n : ℕ) := ⋃ s ∈ H n, cone s
  refine ⟨U,fun n ↦ ⟨isOpen_biUnion fun _ _ ↦ isOpen_cone _,
    fun s hs ↦ mem_iUnion₂.mpr ⟨s,hs,self_mem_cone _⟩⟩,?_⟩
  refine eq_empty_iff_forall_notMem.mpr fun s hs ↦ ?_
  have hev : ∀ᶠ n in atTop, ∀ t ∈ {t | s ∈ cone t}, t ∉ H n := by
    refine (finite_ancestors s).eventually_all.mpr fun t _ ↦ ?_
    have hn : t ∉ ⋂ n, H n := by rw [hh]; exact notMem_empty _
    obtain ⟨n,hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    exact (eventually_ge_atTop n).mono fun m hle h ↦ hn (hm hle h)
  obtain ⟨n,hn⟩ := hev.exists
  obtain ⟨t,ht,hs'⟩ := mem_iUnion₂.mp (mem_iInter.mp hs n)
  exact hn t hs' ht

/-- Each bounded initial segment of the levels is closed. -/
theorem closed_short (n : ℕ) : IsClosed {s : Tree F | List.length s < n} := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun s hs ↦ ?_)
  exact Eventually.of_forall fun a t ht he ↦ hs
    (lt_of_le_of_lt (length_le (cone_subset (ext_mem_cone a s) ht)) he)

/-- Levels form a weakly σ-discrete decomposition, with closed
initial segments and discrete individual levels. -/
theorem weakly_sigma_discrete : WeaklySigmaDiscreteSpace (Tree F) := by
  let D (n : ℕ) := {s : Tree F | List.length s = n}
  refine ⟨D,fun n ↦ ?_,fun n ↦ ?_,eq_univ_of_forall
    (fun s ↦ mem_iUnion.mpr ⟨List.length s,rfl⟩)⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun s hs ↦
      ⟨_,isOpen_cone s,subset_antisymm ?_ (singleton_subset_iff.mpr ⟨self_mem_cone _,hs⟩)⟩
    rintro t ⟨ht,he⟩
    exact (List.IsSuffix.eq_of_length ht (Eq.trans hs (Eq.symm he))).symm
  have he : (⋃ i < n, D i) = {s : Tree F | List.length s < n} := by
    ext s
    simp [D]
  rw [he]
  exact closed_short n

end TopologyByExample.FilterTree
