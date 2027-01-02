/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerCardinals
public import TopologyByExample.Theorems.Transversal.Ideals
public import TopologyByExample.Theorems.Transversal.Product.Unrestricted
import all TopologyByExample.Theorems.AlphaBlocks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# Groupwise density of the infinite members of a row ideal

For these ideals groupwise density of the infinite members is exactly
nonmeagreness. Grouping the rows by finite blocks works even for overlapping
rows if the full dichotomy allows arbitrary overlaps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X} {q : Portion}

/-- Groupwise density of the infinite part of a row ideal characterises
nonmeagreness, including when the ideal contains all sets. -/
theorem rowIdeal.groupwiseDense_iff (hs : Rows x s) :
    GroupwiseDense {I | I.Infinite ∧ I ∈ rowIdeal q x s} ↔
      ¬IsMeagre (codes (rowIdeal q x s)) := by
  constructor
  · intro h hm
    obtain ⟨t, -, ht, hf⟩ := intervals_of_isMeagre (fun {_ _} ↦ lower) hm
    obtain ⟨I, hi, -, hI⟩ := h.2.2 t ht
    exact hi ((hf _ hI).subset fun n hn _ h ↦ mem_iUnion₂.mpr ⟨n, hn, h⟩)
  intro hn
  refine ⟨fun _ h ↦ h.1, ?_, ?_⟩
  · rintro A ⟨-, ha⟩ B hb hd
    exact ⟨hb, lower (fun _ he ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨he, h⟩)
      (union ha (finite hs hd))⟩
  intro t ht
  let F (i) := Ico (t i) (t (i + 1))
  have hd : Pairwise (Disjoint on F) := by
    intro i j hij
    refine disjoint_left.mpr fun _ hi hj ↦ ?_
    rcases lt_or_gt_of_ne hij with h | h
    · exact hi.2.not_ge ((ht.monotone h).trans hj.1)
    exact hj.2.not_ge ((ht.monotone h).trans hi.1)
  have hmem (i) : t i ∈ F i := left_mem_Ico.mpr (ht (Nat.lt_succ_self _))
  obtain ⟨A, ha, hi⟩ := blocks_iff.mpr hn F
    (fun i ↦ ⟨finite_Ico _ _, ⟨_, hmem i⟩⟩) hd
  refine ⟨_, hi, (hi.image ht.injective.injOn).mono ?_, lower (iUnion₂_subset fun _ h ↦ h) ha⟩
  rintro _ ⟨i, h, rfl⟩
  exact mem_iUnion₂.mpr ⟨i, h, hmem i⟩

/-- Full transversals on all thinnings give a groupwise dense family
of row sets admitting cofinite capture. -/
theorem FullAt.groupwiseDense (h : FullAt x) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) (ht : HasFull x s) :
    GroupwiseDense {I | I.Infinite ∧ I ∈ rowIdeal .cofinite x s} :=
  (rowIdeal.groupwiseDense_iff hs).mpr (h.nonmeagre hs hd ht)

/-- With unrestricted full transversals the conclusion holds for
overlapping rows too. Only the sets of indices in a block must be disjoint. -/
theorem UnrestrictedFullAt.groupwiseDense (h : UnrestrictedFullAt x)
    (hs : Rows x s) (ht : HasFull x s) :
    GroupwiseDense {I | I.Infinite ∧ I ∈ rowIdeal .cofinite x s} := by
  apply (rowIdeal.groupwiseDense_iff hs).mpr
  apply rowIdeal.blocks_iff.mp
  intro F hf hp
  have hr : Rows x (fun n ↦ ⋃ i ∈ F n, s i) := by
    intro n
    obtain ⟨i, hi⟩ := (hf n).2
    exact ⟨(hf n).1.countable.biUnion fun j _ ↦ (hs j).1,
      (hs i).2.1.mono (subset_iUnion₂ i hi), hs.finite_union (hf n).1⟩
  obtain ⟨A, ha, hc⟩ := h _ hr (ht.blocks hs hf hp)
  change {n | ((⋃ i ∈ F n, s i) \ A).Finite}.Infinite at hc
  refine ⟨{i | (s i \ A).Finite}, ⟨A, ha, fun _ hh ↦ hh⟩, hc.mono ?_⟩
  exact fun n hn i hi ↦ hn.subset fun _ hz ↦ ⟨mem_iUnion₂.mpr ⟨i, hi, hz.1⟩, hz.2⟩

end TopologyByExample.Alpha
