/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceFibres
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.SharedExtension
public import TopologyByExample.Theorems.FiniteLeafExtension
public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.LindelofExtension
public import TopologyByExample.Operators.SparseTwin001
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic.TypeStar

/-!
# The Δ property for point extensions

A finite remainder of an open subspace can be assigned a constant upper
bound. Adjoining isolated points also works when there is a retraction
onto the original subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite complement of an open subspace does not affect the Δ property. -/
theorem DeltaSetSpace.iff_open_finite_complement {f : X → Y}
    (hf : IsOpenEmbedding f) (hs : (range f)ᶜ.Finite) :
    DeltaSetSpace Y ↔ DeltaSetSpace X := by
  refine ⟨of_injective hf.continuous hf.injective, fun h ↦ iff_majorants.mpr fun u ↦ ?_⟩
  obtain ⟨g, hg, hc⟩ := iff_majorants.mp h (u ∘ f)
  obtain ⟨m, hm⟩ := (hs.image u).bddAbove
  let v (y : Y) := max m (extend f g (fun _ ↦ m) y)
  have hv (x : X) : v (f x) = max m (g x) := by simp only [v, hf.injective.extend_apply]
  have he (y : Y) (hy : y ∉ range f) : v y = m := by
    simp only [v, extend_apply' _ _ _ hy, max_self]
  refine ⟨v, fun y ↦ ?_, fun n ↦ isOpen_compl_iff.mp ?_⟩
  · by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      rw [hv]
      exact (hg x).trans (le_max_right _ _)
    rw [he _ hy]
    exact hm (mem_image_of_mem _ hy)
  by_cases hmn : m ≤ n
  · rw [show {y | v y ≤ n}ᶜ = f '' {x | g x ≤ n}ᶜ by
      ext y
      by_cases hy : y ∈ range f
      · obtain ⟨x, rfl⟩ := hy
        rw [hf.injective.mem_set_image]
        simp only [mem_compl_iff, mem_ofPred_eq, hv, max_le_iff, hmn, true_and]
      exact iff_of_false (fun h ↦ h ((he _ hy).le.trans hmn))
        (fun h ↦ hy (image_subset_range _ _ h))]
    exact hf.isOpenMap _ (hc n).isOpen_compl
  rw [show {y | v y ≤ n}ᶜ = univ from eq_univ_of_forall fun y hy ↦
    hmn ((le_max_left _ _).trans (show v y ≤ n from hy))]
  exact isOpen_univ

/-- The Δ property of the open extension. -/
theorem OpenExtension.deltaSet_iff : DeltaSetSpace (OpenExtension X) ↔ DeltaSetSpace X :=
  DeltaSetSpace.iff_open_finite_complement OpenExtension.isOpenEmbedding_some
    (by rw [OpenExtension.range_some, compl_compl]; exact finite_singleton _)

/-- The Δ property of the one-point compactification. -/
theorem DeltaSetSpace.onePoint_iff : DeltaSetSpace (OnePoint X) ↔ DeltaSetSpace X :=
  iff_open_finite_complement OnePoint.isOpenEmbedding_coe
    (by rw [OnePoint.compl_range_coe]; exact finite_singleton _)

/-- The Δ property of the one-point Lindelöf extension. -/
theorem LindelofExtension.deltaSet_iff :
    DeltaSetSpace (LindelofExtension X) ↔ DeltaSetSpace X :=
  DeltaSetSpace.iff_open_finite_complement LindelofExtension.isOpenEmbedding_point
    (by rw [LindelofExtension.range_point, compl_compl]; exact finite_singleton _)

namespace PrivateExtension

/-- The Δ property of the private extension. -/
theorem deltaSet_iff : DeltaSetSpace (PrivateExtension X) ↔ DeltaSetSpace X := by
  refine DeltaSetSpace.iff_isolated_retract embedding.isEmbedding continuous_proj
    (fun _ ↦ rfl) ?_
  rintro (x | ⟨x, i⟩) hz
  · exact (hz (mem_range_self x)).elim
  exact open_leaf x i

end PrivateExtension

namespace FiniteLeafExtension

/-- The Δ property of the private sequence extension. -/
theorem deltaSet_iff : DeltaSetSpace (FiniteLeafExtension X) ↔ DeltaSetSpace X := by
  refine DeltaSetSpace.iff_isolated_retract embedding.isEmbedding continuous_proj
    (fun _ ↦ rfl) ?_
  rintro (x | p) hz
  · exact (hz (mem_range_self x)).elim
  exact (clopen_leaf p).isOpen

end FiniteLeafExtension

namespace DiscreteTailExtension

/-- The Δ property of the discrete tail extension. -/
theorem deltaSet_iff : DeltaSetSpace (DiscreteTailExtension X) ↔ DeltaSetSpace X :=
  DeltaSetSpace.iff_isolated_retract embedding.isEmbedding continuous_proj leftInverse open_off_root

end DiscreteTailExtension

namespace AlexandroffDuplicate

/-- The Δ property of the Alexandroff duplicate. -/
theorem deltaSet_iff : DeltaSetSpace (AlexandroffDuplicate X) ↔ DeltaSetSpace X := by
  refine DeltaSetSpace.iff_isolated_retract innerEmbedding continuous_fst fst_inner ?_
  intro z hz
  induction z using AlexandroffDuplicate.induction with
  | inner x => exact (hz (mem_range_self x)).elim
  | outer x => exact isOpen_singleton_outer x

end AlexandroffDuplicate

namespace SharedExtension

/-- A shared point sees the whole original space in its closure, so the
original space must be finite. -/
theorem deltaSet_iff : DeltaSetSpace (SharedExtension X) ↔ Finite X := by
  constructor
  · intro h
    have hs : range (base : X → SharedExtension X) ⊆ closure {hub 0} := by
      rintro _ ⟨x, rfl⟩
      exact mem_closure_iff.mpr fun U hu hx ↦ ⟨hub 0, (hu.2 x hx).2 0, rfl⟩
    exact (finite_range_iff embedding.injective).mp ((h.finite_closure _).subset hs)
  intro h
  refine DeltaSetSpace.iff_majorants.mpr fun u ↦ ?_
  obtain ⟨m, hm⟩ := (finite_range (u ∘ base)).bddAbove
  refine ⟨fun y ↦ max m (u y), fun _ ↦ le_max_right _ _, fun n ↦ isOpen_compl_iff.mp ?_⟩
  by_cases hmn : m ≤ n
  · apply isOpen_iff_forall_mem_open.mpr
    rintro (x | x | i) hy
    · exact (hy (max_le hmn ((hm (mem_range_self x)).trans hmn))).elim
    · exact ⟨_, singleton_subset_iff.mpr hy, open_leaf x, rfl⟩
    exact ⟨_, singleton_subset_iff.mpr hy, open_hub i, rfl⟩
  rw [show {y | max m (u y) ≤ n}ᶜ = univ from eq_univ_of_forall fun y hy ↦
    hmn ((le_max_left m (u y)).trans hy)]
  exact isOpen_univ

end SharedExtension

end TopologyByExample
