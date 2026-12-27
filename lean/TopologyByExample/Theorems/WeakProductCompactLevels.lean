/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSupports
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# σ-compactness is determined factor by factor

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem sigmaCompact_iff [∀ i, T1Space (X i)] :
    SigmaCompactSpace (Space b) ↔ ∀ i, SigmaCompactSpace (X i) := by
  refine ⟨fun _ i ↦ ?_, fun h ↦ ?_⟩
  · have hm := isSigmaCompact_range (continuous_coord (b := b) i)
    rw [(coord_surjective (b := b) i).range_eq, isSigmaCompact_univ_iff] at hm
    exact hm
  let K (n : ℕ) (i : I) := insert (b i) (compactCovering (X i) n)
  have hc (n : ℕ) : IsCompact (pi univ (K n)) :=
    isCompact_univ_pi fun i ↦ (isCompact_compactCovering (X i) _).insert _
  refine isSigmaCompact_iff_sigmaCompactSpace.mp ⟨fun n ↦ pi univ (K n) ∩ bound b n,
    fun n ↦ (hc n).inter_right (closed_bound n), Set.ext fun x ↦ ?_⟩
  refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · obtain ⟨n, -, hn⟩ := mem_iUnion.mp hx
    exact bound_subset n hn
  let y : Space b := ⟨x, hx⟩
  have hev : ∀ᶠ n : ℕ in atTop, ∀ i ∈ supp y, x i ∈ compactCovering (X i) n := by
    refine (eventually_all_finite (supp_finite y)).mpr fun i _ ↦ ?_
    obtain ⟨m, hm⟩ := exists_mem_compactCovering (x i)
    exact (eventually_ge_atTop m).mono fun _ hle ↦ compactCovering_subset _ hle hm
  obtain ⟨n, hm, hn⟩ := (hev.and (eventually_ge_atTop (supp y).ncard)).exists
  refine mem_iUnion.mpr ⟨n, fun i _ ↦ ?_, ?_⟩
  · by_cases hi : x i = b i
    · exact Or.inl hi
    exact Or.inr (hm i hi)
  exact (show {i | x i ≠ b i}.encard ≤ ↑(supp y).ncard from mem_bound y).trans
    (Nat.cast_le.mpr hn)

end TopologyByExample.WeakProduct
