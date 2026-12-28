/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.TypeStar

/-!
# Separation in a discrete tail extension

Projection and the clopen tails give the separation properties of the
original space. The new isolated points guarantee semiregularity even
if the original space lacked it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.DiscreteTailExtension

variable {X : Type*} [TopologicalSpace X]

/-- Every tail is clopen. -/
theorem clopen_tail (n : ℕ) : IsClopen (tail n : Set (DiscreteTailExtension X)) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr ?_), isOpen_tail n⟩
  intro x hx
  exact (hx (root_mem_tail x n)).elim

/-- The T₀ property is unchanged. -/
theorem t0_iff : T0Space (DiscreteTailExtension X) ↔ T0Space X :=
  ⟨fun _ ↦ embedding.isEmbedding.t0Space, fun _ ↦ inferInstance⟩

/-- The T₁ property is unchanged. -/
theorem t1_iff : T1Space (DiscreteTailExtension X) ↔ T1Space X := by
  refine ⟨fun _ ↦ embedding.isEmbedding.t1Space, fun _ ↦ ⟨fun z ↦ ?_⟩⟩
  induction z using induction with
  | leaf x n => exact (clopen_leaf x n).isClosed
  | root x =>
    rw [← image_singleton]
    exact embedding.isClosedMap _ isClosed_singleton

/-- The Hausdorff property is unchanged. -/
theorem t2_iff : T2Space (DiscreteTailExtension X) ↔ T2Space X := by
  refine ⟨fun _ ↦ embedding.isEmbedding.t2Space, fun _ ↦ ⟨fun a b hab ↦ ?_⟩⟩
  induction a using induction with
  | leaf x n =>
    exact ⟨_, _, open_leaf x n, (clopen_leaf x n).isClosed.isOpen_compl, rfl, hab.symm,
      disjoint_compl_right⟩
  | root x =>
    induction b using induction with
    | leaf y n =>
      exact ⟨_, _, (clopen_leaf y n).isClosed.isOpen_compl, open_leaf y n, hab, rfl,
        disjoint_compl_left⟩
    | root y =>
      obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
        (show x ≠ y from fun h ↦ hab (congrArg root h))
      exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj, hx, hy,
        hd.preimage proj⟩

/-- Regularity is unchanged. -/
theorem regular_iff : RegularSpace (DiscreteTailExtension X) ↔ RegularSpace X := by
  refine ⟨fun _ ↦ embedding.isInducing.regularSpace, fun _ ↦
    RegularSpace.of_exists_mem_nhds_isClosed_subset fun z U hu ↦ ?_⟩
  induction z using induction with
  | leaf x n =>
    exact ⟨_, (open_leaf x n).mem_nhds rfl, (clopen_leaf x n).isClosed,
      singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩
  | root x =>
    obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨W, hw, hxw, n, hb⟩ := isOpen_iff.mp hv x hx
    obtain ⟨K, hk, hc, ht⟩ := exists_mem_nhds_isClosed_subset (hw.mem_nhds hxw)
    exact ⟨_, inter_mem (continuous_proj.continuousAt hk)
      ((isOpen_tail n).mem_nhds (root_mem_tail x n)),
      (hc.preimage continuous_proj).inter (clopen_tail n).isClosed,
      (inter_subset_inter_left _ (preimage_mono ht)).trans (hb.trans hs)⟩

/-- Complete regularity is unchanged. -/
theorem completelyRegular_iff :
    CompletelyRegularSpace (DiscreteTailExtension X) ↔ CompletelyRegularSpace X := by
  classical
  refine ⟨fun _ ↦ embedding.isInducing.completelyRegularSpace,
    fun _ ↦ ⟨fun z K hk hz ↦ ?_⟩⟩
  induction z using induction with
  | leaf x n =>
    refine ⟨({leaf x n} : Set _).piecewise (fun _ ↦ 0) (fun _ ↦ 1),
      Continuous.piecewise ?_ continuous_const continuous_const, by simp, ?_⟩
    · simp [(clopen_leaf x n).frontier_eq]
    exact fun y hy ↦ piecewise_eq_of_notMem _ _ _ (fun h ↦ hz (h ▸ hy))
  | root x =>
    obtain ⟨U, hu, hx, n, hs⟩ := isOpen_iff.mp hk.isOpen_compl x hz
    obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular_isOpen x U hu hx
    refine ⟨(tail n).piecewise (f ∘ proj) (fun _ ↦ 1),
      Continuous.piecewise ?_ (hf.comp continuous_proj) continuous_const, ?_, ?_⟩
    · simp [(clopen_tail n).frontier_eq]
    · rw [piecewise_eq_of_mem _ _ _ (root_mem_tail x n)]
      exact h0
    intro y hy
    by_cases hm : y ∈ tail n
    · rw [piecewise_eq_of_mem _ _ _ hm]
      exact h1 (show proj y ∈ Uᶜ from fun h ↦ hs ⟨h, hm⟩ hy)
    exact piecewise_eq_of_notMem _ _ _ hm

/-- Projection cylinders restricted to tails are regular open. -/
theorem regular_block {V : Set X} (hv : IsOpen V) (n : ℕ) :
    IsRegularOpen (proj ⁻¹' V ∩ tail n) := by
  let B := proj ⁻¹' V ∩ tail n
  have h (x : X) (k : ℕ) (hx : leaf x k ∈ closure B) : leaf x k ∈ B := by
    obtain ⟨_, rfl, he⟩ := mem_closure_iff.mp hx _ (open_leaf x k) rfl
    exact he
  refine Subset.antisymm ?_
    (interior_maximal subset_closure ((hv.preimage continuous_proj).inter (isOpen_tail n)))
  intro z hz
  induction z using induction with
  | leaf x k => exact h x k (interior_subset hz)
  | root x =>
    obtain ⟨k, hk⟩ := ((tendsto_leaf x).eventually (isOpen_interior.eventually_mem hz)).exists
    exact ⟨(h x k (interior_subset hk)).1, root_mem_tail x n⟩

/-- Every discrete tail extension has a base of regular open sets. -/
theorem semiregular : SemiregularSpace (DiscreteTailExtension X) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro z U hz hu
  induction z using induction with
  | leaf x n =>
    exact ⟨_, IsClopen.isRegularOpen (clopen_leaf x n), rfl, singleton_subset_iff.mpr hz⟩
  | root x =>
    obtain ⟨V, hv, hx, n, hs⟩ := isOpen_iff.mp hu x hz
    exact ⟨_, regular_block hv n, ⟨hx, root_mem_tail x n⟩, hs⟩

/-- Scatteredness is unchanged by adding the isolated rows. -/
theorem scattered_iff : ScatteredSpace (DiscreteTailExtension X) ↔ ScatteredSpace X := by
  refine ⟨fun _ ↦ ScatteredSpace.of_injective embedding.injective embedding.continuous, fun _ ↦ ?_⟩
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : S ⊆ range root
  · exact ScatteredSpace.exists_isolated_of_isEmbedding embedding.isEmbedding h hs
  obtain ⟨z, hz, ho⟩ := not_subset.mp h
  exact ⟨_, hz, _, (open_off_root z ho).mem_nhds rfl, inter_subset_left⟩

end TopologyByExample.DiscreteTailExtension
