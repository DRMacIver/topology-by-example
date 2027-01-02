/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Submatrix
public import TopologyByExample.Theorems.Transversal.Embedding
public import TopologyByExample.Theorems.AlphaCategory
import all TopologyByExample.Theorems.AlphaBlocks
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Ideal criteria for the two transversal dichotomies

The full selection hypothesis survives grouping disjoint finite blocks,
so the full dichotomy forces a nonmeagre cofinite-capture ideal on every
matrix satisfying that hypothesis. For the partial dichotomy the obstruction
can be expressed by equality with the ideal of finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

/-- Full selection survives replacing each disjoint finite block by its union. -/
theorem Transversal.HasFull.blocks (h : HasFull x s) (hs : Rows x s)
    {F : ℕ → Set ℕ} (hf : ∀ i, (F i).Finite ∧ (F i).Nonempty)
    (hp : Pairwise (Disjoint on F)) :
    HasFull x (fun n ↦ ⋃ i ∈ F n, s i) := by
  intro t ht hi
  have ex (n) : ∃ i ∈ F n, (t n ∩ s i).Infinite := by
    by_contra! hn
    refine hi n (((hf n).1.biUnion (fun i h ↦ hn i h)).subset ?_)
    intro z hz
    obtain ⟨i, him, hs⟩ := mem_iUnion₂.mp (ht n hz)
    exact mem_iUnion₂.mpr ⟨i, him, hz, hs⟩
  choose e he hi' using ex
  have hin : Injective e := fun i j hij ↦ by_contra fun hn ↦
    disjoint_left.mp (hp hn) (he i) (hij.symm ▸ he j)
  obtain ⟨A, ha, hm⟩ := h.reindex hs hin (fun _ ↦ Subset.rfl)
    (fun i ↦ t i ∩ s (e i)) (fun _ ↦ inter_subset_right) hi'
  refine ⟨A, ha, fun n hn ↦ ?_⟩
  obtain ⟨z, hz, hza⟩ := hm n hn
  exact ⟨z, hz.1, hza⟩

/-- Under the full dichotomy, robust full selection forces
nonmeagreness of the cofinite-capture ideal. -/
theorem FullAt.nonmeagre (h : FullAt x) (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (ht : HasFull x s) : ¬ IsMeagre (TallIdeal.codes (rowIdeal .cofinite x s)) := by
  apply rowIdeal.blocks_iff.mp
  intro F hf hp
  obtain ⟨hr, hdis⟩ := hs.blocks hd hf hp
  obtain ⟨A, ha, hc⟩ := h _ hr hdis (ht.blocks hs hf hp)
  refine ⟨{i | (s i \ A).Finite}, ⟨A, ha, fun _ hm ↦ hm⟩, ?_⟩
  change {n | ((⋃ i ∈ F n, s i) \ A).Finite}.Infinite at hc
  refine hc.mono fun n hn i hi ↦ Set.Finite.subset hn ?_
  exact fun _ hz ↦ ⟨mem_iUnion₂.mpr ⟨i, hi, hz.1⟩, hz.2⟩

/-- Nonmeagreness can replace successful amalgamation in the full dichotomy. -/
theorem fullAt_iff_nonmeagre :
    FullAt x ↔ ∀ s, Rows x s → Pairwise (Disjoint on s) → HasFull x s →
      ¬ IsMeagre (TallIdeal.codes (rowIdeal .cofinite x s)) := by
  refine ⟨fun h _ ↦ h.nonmeagre, fun h s hs hd ht ↦ ?_⟩
  have hb := rowIdeal.blocks_iff.mpr (h _ hs hd ht)
  obtain ⟨I, _, hi, A, ha, hm⟩ := hb.tall (fun {_ _} ↦ rowIdeal.lower) univ infinite_univ
  exact ⟨A, ha, hi.mono fun i him ↦ hm i him⟩

/-- The partial dichotomy thins a matrix with the smallest possible
infinite-intersection ideal to one with the smallest possible hit ideal. -/
theorem partialAt_iff_fin :
    PartialAt x ↔ ∀ s, Rows x s → Pairwise (Disjoint on s) →
      rowIdeal .infinite x s = {I | I.Finite} →
        ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
          rowIdeal .hit x t = {I | I.Finite} := by
  constructor
  · intro h s hs hd he
    by_contra! hn
    suffices ∃ A, Converges x A ∧ Captures s A .three by
      obtain ⟨A, ha, hc⟩ := this
      exact hc ((rowIdeal.fin_iff hs).mp he A ha)
    apply h s hs hd
    intro t ht hi
    have hr : Rows x t := fun i ↦ ⟨(hs i).1.mono (ht i), hi i, (hs i).2.2.subset (ht i)⟩
    have hbad := mt (rowIdeal.fin_iff hr).mpr (hn _ ht hi)
    push Not at hbad
    exact hbad
  intro h s hs hd ht
  by_contra hn
  have he : rowIdeal .infinite x s = {I | I.Finite} := by
    apply (rowIdeal.fin_iff hs).mpr
    exact fun A ha ↦ not_infinite.mp fun hi ↦ hn ⟨A, ha, hi⟩
  obtain ⟨t, hsub, hi, hfin⟩ := h s hs hd he
  have hr : Rows x t :=
    fun i ↦ ⟨(hs i).1.mono (hsub i), hi i, (hs i).2.2.subset (hsub i)⟩
  obtain ⟨A, ha, hc⟩ := ht _ hsub hi
  exact hc ((rowIdeal.fin_iff hr).mp hfin A ha)

end TopologyByExample.Alpha
