/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestCompact

/-!
# Noncompactness of all tip neighbourhoods for infinitely many tests

Each patch contains rows of arbitrarily large heights omitting
one fixed test. They form a closed discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem omit_closed (i : D.I) :
    IsClosed (row '' {r : D.Row | ∀ k, (i, k) ∉ r.graph}) := by
  refine isOpen_compl_iff.mp (D.open_iff.mpr fun y _ ↦ ⟨{i}, 0, ?_⟩)
  rintro _ hx ⟨r, hr, rfl⟩
  exact hr _ (hx.2 _ (Finset.mem_singleton_self i))

theorem no_compact_neighbourhood [Infinite D.I] (y : D.Y) {K : Set D.Space}
    (h : K ∈ 𝓝 (tip y)) : ¬ IsCompact K := by
  classical
  obtain ⟨U, hs, ho, hy⟩ := mem_nhds_iff.mp h
  obtain ⟨J, k, hj⟩ := D.open_iff.mp ho y hy
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset J
  intro hk
  have hd : IsDiscrete (K ∩ row '' {r : D.Row | ∀ v, (i, v) ∉ r.graph}) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨hx, ⟨r, hr, rfl⟩⟩
    exact ⟨_, D.row_open r,
      inter_eq_left.mpr (singleton_subset_iff.mpr ⟨hx, ⟨r, hr, rfl⟩⟩)⟩
  have hf := (hk.inter_right (D.omit_closed i)).finite hd
  let p (n : ℕ) := row (D.record (fun j ↦ D.label j y) J (k + n))
  have hp : Function.Injective p := by
    intro n m he
    exact Nat.add_left_cancel (congrArg Row.height (row.inj he))
  apply (infinite_range_of_injective hp)
  apply hf.subset
  rintro _ ⟨n, rfl⟩
  refine ⟨hs (hj (D.patch_mono y (Finset.Subset.refl _) (Nat.le_add_right k n)
    (D.realized y J _))), ⟨_, ?_, rfl⟩⟩
  intro v hv
  obtain ⟨j, hj, e⟩ := Finset.mem_image.mp hv
  exact hi ((Prod.mk.inj e).1 ▸ hj)

theorem locallyCompact_iff [Nonempty D.Y] :
    LocallyCompactSpace D.Space ↔ Finite D.I := by
  refine ⟨fun h ↦ ?_, D.locallyCompact⟩
  by_contra! hinf
  obtain ⟨y⟩ := ‹Nonempty D.Y›
  obtain ⟨K, hk, he⟩ := exists_compact_mem_nhds (tip y : D.Space)
  exact D.no_compact_neighbourhood y he hk

end TopologyByExample.FiniteTests.Data
