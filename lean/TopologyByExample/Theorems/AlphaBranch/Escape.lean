/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Prime
public import TopologyByExample.Theorems.MengerNotHurewicz
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.TinyBundle051

/-!
# Why unbounded increasing enumerations obstruct α₂

A countable family of missing paths gives a Gδ separation at α₂.
The labels are therefore covered by countably many compact sets
avoiding these paths. Any continuous map on the complement of the
missing paths has eventually bounded image on the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

/-- Bounds for continuous functions defined off countably many missing
paths. The domain of continuity may strictly contain the label set. -/
theorem bounded_external (h : Space .two (branches T).compactum)
    {C : Set Bits} (hc : C.Countable) (hd : T ⊆ Cᶜ)
    {f : (Cᶜ : Set Bits) → ℕ → ℕ} (hf : Continuous f) :
    IsEventuallyBounded (range fun x : T ↦ f ⟨x, hd x.property⟩) := by
  obtain ⟨G, hg, hs, he⟩ := external h hc (disjoint_left.mpr fun _ hx ht ↦ hd ht hx)
  obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
  let K (n : ℕ) := (Subtype.val : (Cᶜ : Set Bits) → Bits) ⁻¹' (U n)ᶜ
  have hk (n) : IsCompact (K n) := by
    refine IsEmbedding.subtypeVal.isInducing.isCompact_preimage'
      (ho n).isClosed_compl.isCompact ?_
    exact fun x hx ↦ ⟨⟨x, fun hc ↦ hx (mem_iInter.mp (hs hc) n)⟩, rfl⟩
  choose g hg using fun i n ↦
    ((hk i).image ((continuous_apply n).comp hf)).bddAbove
  obtain ⟨b, hb⟩ := exists_bound_sequence g
  refine ⟨b, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, hi⟩ := not_forall.mp (mt mem_iInter.mpr (disjoint_right.mp he x.property))
  exact (hb i).mono fun n hn ↦ (hg i n (mem_image_of_mem _ hi)).trans hn

open ScaleSets

/-- The increasing enumerations of a family of infinite sets are
eventually bounded if the compactified branches of their range codes
have α₂. -/
theorem bounded_of_two_rangeCode {I : Type} {f : I → ℕ → ℕ}
    (hf : ∀ i, StrictMono (f i))
    (h : Space .two (branches (range fun i ↦ rangeCode (f i))).compactum) :
    IsEventuallyBounded (range f) := by
  have hd : (range fun i ↦ rangeCode (f i)) ⊆ (ScaleSets.finiteSupport)ᶜ := by
    rintro _ ⟨i, rfl⟩
    exact rangeCode_notMem_finiteSupport (hf i)
  apply (bounded_external h countable_finiteSupport hd continuous_supportEnum).mono
  rintro _ ⟨i, rfl⟩
  exact ⟨⟨_, mem_range_self i⟩, supportEnum_rangeCode (hf i)⟩

end TopologyByExample.Alpha.Branch
