/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakGeneration

/-!
# The canonical image in the weak-star bidual

Suppose a Banach space contains a norm-dense, weakly σ-compact subset.
Adding small bidual balls to the weakly compact pieces gives a countable
intersection of σ-compact sets. By completeness this intersection is
precisely the canonical image. In particular the image of any weakly
compactly generated Banach space is Kσδ in its weak-star bidual.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric NormedSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- A norm-dense weakly σ-compact subset yields a Kσδ description of the
canonical image in the weak-star bidual. -/
theorem exists_compact_iInter_iUnion_bidual {s : Set E}
    (hd : Dense s) (hs : IsSigmaCompact (toWeakSpace ℝ E '' s)) :
    ∃ K : ℕ → ℕ → Set (WeakDual ℝ (StrongDual ℝ E)), (∀ n m, IsCompact (K n m)) ∧
      range (inclusionInDoubleDualWeak ℝ E) = ⋂ n, ⋃ m, K n m := by
  obtain ⟨D, hD, he⟩ := hs
  let J := inclusionInDoubleDualWeak ℝ E
  let L := inclusionInDoubleDualLi ℝ (E := E)
  let W := toWeakSpace ℝ E
  let r (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  let B (n : ℕ) : Set (WeakDual ℝ (StrongDual ℝ E)) :=
    WeakDual.toStrongDual ⁻¹' closedBall 0 (r n)
  let P (z : WeakSpace ℝ E × WeakDual ℝ (StrongDual ℝ E)) := J z.1 + z.2
  have hc : Continuous P := (J.continuous.comp continuous_fst).add continuous_snd
  refine ⟨fun n m ↦ P '' (D m ×ˢ B n), fun n m ↦
    ((hD m).prod (WeakDual.isCompact_closedBall 0 (r n))).image hc, ?_⟩
  ext Φ
  constructor
  · rintro ⟨x, rfl⟩
    obtain ⟨x, rfl⟩ := W.surjective x
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp (hd x) (r n) (by unfold r; positivity)
    obtain ⟨m, hm⟩ := mem_iUnion.mp (he.symm ▸ mem_image_of_mem W hy)
    refine mem_iUnion.mpr ⟨m, (W y, J (W x) - J (W y)), ⟨hm, ?_⟩, add_sub_cancel ..⟩
    change L x - L y ∈ closedBall 0 (r n)
    rw [mem_closedBall_zero_iff, ← dist_eq_norm, L.isometry.dist_eq]
    exact hxy.le
  · intro hΦ
    suffices Φ.toStrongDual ∈ range L by
      obtain ⟨x, hx⟩ := this
      exact ⟨W x, congrArg StrongDual.toWeakDual hx⟩
    apply L.isometry.isClosedEmbedding.isClosed_range.closure_subset
    refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨_, ⟨x, ψ⟩, ⟨_, hψ⟩, rfl⟩ := mem_iUnion.mp (mem_iInter.mp hΦ n)
    refine ⟨L (W.symm x), mem_range_self _, ?_⟩
    change dist (L (W.symm x) + ψ.toStrongDual) (L (W.symm x)) < ε
    rw [dist_eq_norm, add_sub_cancel_left]
    exact (mem_closedBall_zero_iff.mp hψ).trans_lt hn

/-- The canonical image of a weakly compactly generated Banach space is Kσδ
in the weak-star topology of the bidual. -/
theorem IsWeaklyCompactlyGenerated.exists_compact_iInter_iUnion_bidual
    (h : IsWeaklyCompactlyGenerated E) :
    ∃ K : ℕ → ℕ → Set (WeakDual ℝ (StrongDual ℝ E)), (∀ n m, IsCompact (K n m)) ∧
      range (inclusionInDoubleDualWeak ℝ E) = ⋂ n, ⋃ m, K n m := by
  obtain ⟨s, hs, hd⟩ := h
  refine Banach.exists_compact_iInter_iUnion_bidual hd ?_
  change IsSigmaCompact (Submodule.map (toWeakSpace ℝ E).toLinearMap (Submodule.span ℝ s) :
    Set (WeakSpace ℝ E))
  rw [Submodule.map_span]
  exact isSigmaCompact_span hs.isSigmaCompact

end TopologyByExample.Banach
