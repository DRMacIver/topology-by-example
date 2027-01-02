/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.BranchCover
public import TopologyByExample.Theorems.Transversal.Directed.CoverProducts
public import TopologyByExample.Theorems.Transversal.Product.Small
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Countable powers of the space on almost disjoint branches

The unrestricted full condition survives by finite support for whole
arrays. The partial one follows instead from finite support for individual
converging sets. Infinitely many nontrivial branches destroy α₄.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Reduction

open Cardinal hiding univ
open CardinalCharacteristics

namespace Branches

variable {I : Type} (B : Branches I) {T : I → TopologicalSpace ℕ} {a : ℕ}

theorem countable_powers (hi : #I < boundingNumber)
    (hu : ∀ i, @UnrestrictedFullAt ℕ (T i) a) (h₃ : ∀ i, @Selects ℕ (T i) .three a)
    (J : Type) [Countable J] :
    let := B.top T a
    UnrestrictedFullTransversalDichotomy (J → ℕ) ∧ PartialTransversalDichotomy (J → ℕ) := by
  let := B.top T a
  refine ⟨unrestrictedFull_pi_of_small (Y := fun _ : J ↦ ℕ)
    (mk_le_aleph0.trans_lt aleph0_lt_distributivityNumber)
    (fun _ ↦ B.unrestricted hi hu), ⟨fun x ↦ ?_⟩⟩
  exact partial_pi_of_three_cover x fun j ↦ B.cover hi h₃ (x j)

/-- On infinitely many distinct branches we can choose one infinite
converging set each so that every converging set misses all late choices. -/
theorem not_four [Infinite I] (hi : #I < boundingNumber)
    (hs : ∀ i, ∃ A, A.Infinite ∧ @Converges ℕ (T i) a A) :
    let := B.top T a
    ¬Space .four ℕ := by
  let := B.top T a
  let u := Infinite.natEmbedding I
  choose A ha hc using hs
  let s (n : ℕ) := B.code (u n) '' A (u n)
  have hr (n) : s n ⊆ range (B.code (u n)) := image_subset_range _ _
  obtain ⟨t, ht, hin, hg, he⟩ := B.thin hi u.injective hr fun n ↦
    (ha _).image (B.inj (u n)).injOn
  change ¬Space .four ℕ
  intro h
  have hh : Rows 0 t := fun n ↦ ⟨to_countable _, hin n,
    ((B.converges_code_iff T a (u n) _).mpr (hc _)).subset (ht n)⟩
  obtain ⟨S, -, -, -, hS, hm⟩ := h.out 0 t hh (by nofun)
  obtain ⟨F, hf, hF⟩ := B.support hi hS
  obtain ⟨L, hl⟩ := hF.bddAbove
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hf.eventually_all.mpr fun i _ ↦ he i)
  change {n | (t n ∩ S).Nonempty}.Infinite at hm
  obtain ⟨n, ⟨x, hx, hy⟩, hn'⟩ := hm.exists_gt (max L N)
  have hx' : x ∈ ⋃ i ∈ F, range (B.code i) := by
    by_contra hw
    exact (not_lt_of_ge (hl (show x ∈ S \ ⋃ i ∈ F, range (B.code i) from ⟨hy, hw⟩)))
      (((le_max_left _ _).trans_lt hn').trans (hg n hx))
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx'
  exact disjoint_left.mp (hn n ((le_max_right _ _).trans hn'.le) i hi) hxi hx

end Branches

end TopologyByExample.Alpha.Transversal.Reduction
