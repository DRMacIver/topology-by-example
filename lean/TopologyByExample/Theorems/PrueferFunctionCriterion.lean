/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferFunctionNecessity
public import TopologyByExample.Theorems.PrueferFunctionSufficiency

/-!
# A finite-set characterisation of point-countable π-bases in Cp

A domain test assigns one finite set to each point. If no
continuous real function is injective on uncountably many of those
sets, the function space admits a point-countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal Cardinals

theorem PointCountablePiBase.transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : PointCountablePiBase X) (e : X ≃ₜ Y) : PointCountablePiBase Y := by
  obtain ⟨B, hb, hc⟩ := h
  let T (U : Set X) := e '' U
  refine ⟨T '' B, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨e.isOpenMap _ (hb.1 _ hu).1, (hb.1 _ hu).2.image e⟩
  · rintro V ho ⟨y, hy⟩
    obtain ⟨U, hu, hs⟩ := hb.2 _ (ho.preimage e.continuous)
      ⟨e.symm y, by simpa using hy⟩
    exact ⟨T U, mem_image_of_mem _ hu, image_subset_iff.mpr hs⟩
  intro y
  refine ((hc (e.symm y)).image T).mono ?_
  rintro _ ⟨⟨U, hu, rfl⟩, x, hx, rfl⟩
  exact ⟨U, ⟨hu, by simpa using hx⟩, rfl⟩

/-- A set covered by at most κ countable sets has size at most κ for infinite κ. -/
theorem countable_cover_bound {X D : Type} {κ : Cardinal} (hω : ℵ₀ ≤ κ) (hs : #D ≤ κ)
    (V : D → Set X) (hc : ∀ f, (V f).Countable) (h : ∀ x, ∃ f, x ∈ V f) : #X ≤ κ := by
  have he : (⋃ f, V f) = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (h x)
  rw [← mk_univ (α := X), ← he]
  exact (mk_iUnion_le V).trans ((mul_le_mul' hs
    (ciSup_le' fun f ↦ (hc f).le_aleph0.trans hω)).trans_eq (mul_eq_self hω))

variable {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X] [T1Space X] [Infinite X]

theorem criterion : PointCountablePiBase (Cp X) ↔ FiniteTests X :=
  ⟨tests_of_piBase, piBase_of_tests X⟩

theorem domain_le_density (h : PointCountablePiBase (Cp X)) :
    #X ≤ density (Cp X) := by
  obtain ⟨F, hf, -, hc⟩ := criterion.mp h
  obtain ⟨D, hd, hs⟩ := (density_le_iff (aleph0_le_density (Cp X))).mp le_rfl
  refine countable_cover_bound (aleph0_le_density _) hs
    (fun f : D ↦ {x | InjOn f.val.toFun (F x)}) (fun f ↦ hc f.val) fun x ↦ ?_
  obtain ⟨ho, hh⟩ := injectivity_tests (hf x)
  have : Nonempty (Cp X) := ⟨⟨ContinuousMap.const _ 0⟩⟩
  obtain ⟨f, hf, hm⟩ := hd.exists_mem_open ho hh.nonempty
  exact ⟨⟨f, hf⟩, hm⟩

end TopologyByExample.PrueferFunction
