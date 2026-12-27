/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointBasic
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# A locally finite play visits each compact set finitely often

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X] {p : ℕ → X}

theorem Escapes.finite (h : Escapes p) {K : Set X} (hk : IsCompact K) :
    (p ⁻¹' K).Finite := by
  choose U ho hm hf using h
  obtain ⟨F, he⟩ := hk.elim_finite_subcover U ho
    fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩
  refine (F.finite_toSet.biUnion fun x _ ↦ hf x).subset ?_
  intro i hi
  obtain ⟨x, hx, hix⟩ := mem_iUnion₂.mp (he hi)
  exact mem_iUnion₂.mpr ⟨x, hx, hix⟩

theorem escapes_of_compact [WeaklyLocallyCompactSpace X]
    (h : ∀ K : Set X, IsCompact K → (p ⁻¹' K).Finite) : Escapes p := by
  intro x
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds x
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hm,
    (h K hk).subset (preimage_mono interior_subset)⟩

/-- Once a compact set has been prescribed one can still select a
point of a locally finite sequence outside it. -/
theorem Escapes.avoids (h : Escapes p) {K : Set X} (hk : IsCompact K) :
    ∃ i, p i ∉ K := (h.finite hk).infinite_compl.nonempty

theorem Escapes.blocked (h : Escapes p) {K : Set X} (hk : IsCompact K)
    (hf : ∀ n, ∃ i ≥ n, p i ∈ K) : False := by
  obtain ⟨n, hn⟩ := (h.finite hk).bddAbove
  obtain ⟨i, hi, hm⟩ := hf (n + 1)
  exact (Nat.not_lt_of_ge (hn hm)) hi

end TopologyByExample.CompactPoint
