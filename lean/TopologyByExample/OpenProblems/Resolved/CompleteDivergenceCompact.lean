/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceTable
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA

/-!
# Compact C-closed spaces from binary tables

We use the construction in A. Dow, *Compact C-closed spaces need not be sequential*,
Theorem 3.1. In the closure of the natural rows, a countably compact set intersects the
kernel in a compact set. Only countably many points remain, so the set is Lindelöf.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Topology Set Filter
open TopologyByExample.BinarySplitting

namespace TopologyByExample.OpenProblems.Resolved.Dow

/-- Existence of a binary table with local determination, divergence and exit selection. -/
def Hypothesis : Prop := ∃ T : Table, T.Local ∧ T.Diverges ∧ T.Selects

namespace Table

variable (T : Table)

/-- Outside the cluster points, only points in the countable range occur. -/
theorem outside_kernel : closure (range T.row) \ T.kernel ⊆ range T.row := by
  rintro x ⟨hx, hn⟩
  by_contra h
  apply hn
  apply mapClusterPt_atTop_iff_forall_mem_closure.mpr
  intro i
  have hs : range T.row ⊆ T.row '' Iio i ∪ T.row '' Ici i := by
    rintro _ ⟨n, rfl⟩
    rcases lt_or_ge n i with hi | hi
    · exact .inl ⟨n, hi, rfl⟩
    · exact .inr ⟨n, hi, rfl⟩
  have he := closure_mono hs hx
  rw [closure_union, ((finite_Iio i).image T.row).isClosed.closure_eq] at he
  exact he.resolve_left fun hm ↦ h (image_subset_range _ _ hm)

/-- Every countably compact part of the closure of the rows is compact. -/
theorem compact_part (hl : T.Local) (hs : T.Selects) {A : Set (Node → Bool)}
    (ha : A ⊆ closure (range T.row)) (hc : IsCountablyCompact A) : IsCompact A := by
  have hclosed : IsClosed (A ∩ T.kernel) := by
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨u, hu, ht⟩ := T.approach hl hs inter_subset_right hx
    obtain ⟨y, hy, hp⟩ := hc.seq_clusterPt u (Eventually.of_forall fun n ↦ (hu n).1)
    have he : y = x := eq_of_nhds_neBot (hp.clusterPt.mono ht).neBot
    exact ⟨he ▸ hy, T.closed_kernel.mem_of_tendsto ht (Eventually.of_forall fun n ↦ (hu n).2)⟩
  have hcount : (A \ T.kernel).Countable :=
    (countable_range T.row).mono fun _ hx ↦ T.outside_kernel ⟨ha hx.1, hx.2⟩
  apply IsLindelof.isCompact hc
  simpa only [inter_union_sdiff] using hclosed.isCompact.isLindelof.union hcount.isLindelof

/-- The natural rows in their closure have no convergent subsequence. -/
theorem not_seqCompact (hd : T.Diverges) : ¬SeqCompactSpace (closure (range T.row)) := by
  intro hc
  let u (n : ℕ) : closure (range T.row) := ⟨T.row n, subset_closure (mem_range_self n)⟩
  obtain ⟨x, f, hf, ht⟩ := SeqCompactSpace.tendsto_subseq u
  obtain ⟨r, hr⟩ := decode x.val
  apply hd r f hf
  intro j
  have he : Tendsto (fun n ↦ T.row (f n) (path r j)) atTop (𝓝 (x.val (path r j))) :=
    (continuous_apply (path r j)).continuousAt.tendsto.comp
      (continuous_subtypeVal.continuousAt.tendsto.comp ht)
  rw [hr] at he
  exact he.eventually ((isOpen_discrete {r.bit j}).mem_nhds (mem_singleton _))

end Table

/-- The closed subspace of the cube realizes both failures. -/
theorem example_of_table (h : Hypothesis) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      (∀ A : Set X, CountablyCompactSpace A → IsCompact A) ∧ ¬SeqCompactSpace X := by
  obtain ⟨T, hl, hd, hs⟩ := h
  let D := closure (range T.row)
  have hc : IsCompact D := isClosed_closure.isCompact
  refine ⟨D, inferInstance, isCompact_iff_compactSpace.mp hc, inferInstance, ?_,
    T.not_seqCompact hd⟩
  intro A ha
  apply IsEmbedding.subtypeVal.isCompact_iff.mpr
  exact T.compact_part hl hs (Subtype.coe_image_subset _ _)
    ((isCountablyCompact_iff_countablyCompactSpace.mpr ha).image continuous_subtypeVal)

end TopologyByExample.OpenProblems.Resolved.Dow
