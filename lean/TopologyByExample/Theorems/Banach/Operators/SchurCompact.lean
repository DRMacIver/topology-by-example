/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.SchurBasic
public import TopologyByExample.Theorems.Banach.Reflexivity.EberleinSmulian

/-!
# Weak compactness in Schur spaces

A real normed space is Schur exactly when every weakly compact subset
is norm compact. The forward implication uses Eberlein–Šmulian.
Conversely, a convergent sequence together with its limit is compact,
and on a norm compact set the weak and norm topologies agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Convergence in the weak space tested against the continuous dual. -/
theorem tendsto_toWeakSpace_iff {ι : Type*} {l : Filter ι} {x : ι → E} {y : E} :
    Tendsto (toWeakSpace ℝ E ∘ x) l (𝓝 (toWeakSpace ℝ E y)) ↔
      ∀ f : StrongDual ℝ E, Tendsto (fun i ↦ f (x i)) l (𝓝 (f y)) := by
  rw [(LinearMap.IsWeak.isInducing (WeakSpace.pairing ℝ E)).tendsto_nhds_iff]
  exact tendsto_pi_nhds

/-- In a Schur space every weakly compact subset is norm compact. -/
theorem HasSchurProperty.isCompact (h : HasSchurProperty E) {s : Set E}
    (hs : IsCompact (toWeakSpace ℝ E '' s)) : IsCompact s := by
  apply isCompact_iff_isSeqCompact.mpr
  intro x hx
  obtain ⟨_, ⟨y, hy, rfl⟩, φ, hφ, ht⟩ :=
    isCompact_weak_iff_isSeqCompact.mp hs (x := toWeakSpace ℝ E ∘ x)
      (fun n ↦ mem_image_of_mem _ (hx n))
  exact ⟨y, hy, φ, hφ, h.tendsto (tendsto_toWeakSpace_iff.mp ht)⟩

/-- The compact-set characterization of the Schur property. -/
theorem hasSchurProperty_iff_isCompact :
    HasSchurProperty E ↔ ∀ s : Set E, IsCompact (toWeakSpace ℝ E '' s) → IsCompact s := by
  refine ⟨fun h _ ↦ h.isCompact, fun h x hx ↦ ?_⟩
  let s := insert 0 (range x)
  have ht : Tendsto (toWeakSpace ℝ E ∘ x) atTop (𝓝 (toWeakSpace ℝ E 0)) :=
    tendsto_toWeakSpace_iff.mpr fun f ↦ by rw [map_zero]; exact hx f
  have hs : IsCompact s := h s (by
    unfold s
    rw [image_insert_eq, ← range_comp]
    exact ht.isCompact_insert_range)
  have : CompactSpace s := isCompact_iff_compactSpace.mp hs
  let v : ℕ → s := fun n ↦ ⟨x n, mem_insert_of_mem _ (mem_range_self _)⟩
  let p : s := ⟨0, mem_insert _ _⟩
  have hi : Continuous (toWeakSpace ℝ E ∘ (Subtype.val : s → E)) :=
    WeakSpace.continuous_toWeakSpace.comp continuous_subtypeVal
  have he := (hi.isClosedEmbedding
    ((toWeakSpace ℝ E).injective.comp Subtype.val_injective)).isEmbedding
  have hv : Tendsto v atTop (𝓝 p) := he.tendsto_nhds_iff.mpr ht
  exact (continuous_subtypeVal.tendsto p).comp hv

end TopologyByExample.Banach
