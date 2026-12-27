/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Basic
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Discrete families at limits of uncountable cofinality

Testing discreteness on proper initial segments suffices in a weakly
locally compact space. Any countable set of indices is bounded, and
local finiteness can be tested on compact neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiscreteLimit

open Set Cardinal Order Topology

variable {X I : Type*} [TopologicalSpace X] [LinearOrder I] {F : I → Set X}

private theorem bounded_countable (h : ℵ₀ < Order.cof I) {A : Set I} (ha : A.Countable) :
    ∃ i, A ⊆ Iio i := by
  by_contra hn
  have hc : IsCofinal A := by
    intro i
    by_contra hi
    exact hn ⟨i, fun a ha ↦ lt_of_not_ge (fun hia ↦ hi ⟨a, ha, hia⟩)⟩
  exact h.not_ge ((Order.cof_le hc).trans (le_aleph0_iff_set_countable.mpr ha))

/-- If every proper initial segment is locally finite then every compact set
meets only finitely many members of the whole family. -/
theorem finite_inter_of_initial (h : ℵ₀ < Order.cof I)
    (hf : ∀ i, LocallyFinite (fun j : Iio i ↦ F j.val)) {K : Set X} (hk : IsCompact K) :
    {j | (F j ∩ K).Nonempty}.Finite := by
  by_contra hi
  obtain ⟨A, ha, hc, hn⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨i, hi⟩ := bounded_countable h hc
  apply hn
  refine (((hf i).finite_nonempty_inter_compact hk).image Subtype.val).subset ?_
  exact fun j hj ↦ ⟨⟨j, hi hj⟩, ha hj, rfl⟩

/-- A discrete family at every proper initial segment is discrete at the limit
of uncountable cofinality. Neither tightness nor separation is required. -/
theorem discrete_of_initial [WeaklyLocallyCompactSpace X] (h : ℵ₀ < Order.cof I)
    (hd : ∀ i, ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {j : Iio i | (F j.val ∩ W).Nonempty}.Subsingleton) :
    ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {j : I | (F j ∩ W).Nonempty}.Subsingleton := by
  have hf (i : I) : LocallyFinite (fun j : Iio i ↦ F j.val) := by
    intro x
    obtain ⟨W, ho, hx, hw⟩ := hd i x
    exact ⟨W, ho.mem_nhds hx, hw.finite⟩
  intro x
  obtain ⟨K, hk, hnx⟩ := exists_compact_mem_nhds x
  obtain ⟨i, hi⟩ := bounded_countable h (finite_inter_of_initial h hf hk).countable
  obtain ⟨W, ho, hx, hw⟩ := hd i x
  refine ⟨W ∩ interior K, ho.inter isOpen_interior, ⟨hx, mem_interior_iff_mem_nhds.mpr hnx⟩, ?_⟩
  rintro j ⟨y, hy, hyw, hyk⟩ l ⟨z, hz, hzw, hzk⟩
  have hj : j ∈ Iio i := hi ⟨y, hy, interior_subset hyk⟩
  have hl : l ∈ Iio i := hi ⟨z, hz, interior_subset hzk⟩
  exact congrArg Subtype.val (hw (x := ⟨j, hj⟩) (y := ⟨l, hl⟩) ⟨y, hy, hyw⟩ ⟨z, hz, hzw⟩)

end TopologyByExample.DiscreteLimit
