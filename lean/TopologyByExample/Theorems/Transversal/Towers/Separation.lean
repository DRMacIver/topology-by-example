/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Exceedance
public import TopologyByExample.Theorems.CohenRowTraces.Separation
import Mathlib.Topology.Separation.GDelta
import TopologyByExample.Theorems.TinyBundle047

/-!
# Gδ separation from the interval partitions

A set satisfying the requirements of Problem 4.1 separates any
countable family in Baire space, including external points. This
is an ambient assertion in Baire space. Passing to the ranges in
Cantor space will only preserve the relative λ-set property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics RowGraphs

variable {X : Set (ℕ → ℕ)}

/-- The functions which do not eventually exceed f somewhere in each
interval form a Gδ set. All functions eventually dominated by f belong
to it. -/
private theorem separate_bound (h : ExceedancePartitions X) {f : ℕ → ℕ} (hf : StrictMono f) :
    ∃ D : Set (ℕ → ℕ), IsGδ D ∧ (∀ y, y ≤ᶠ[atTop] f → y ∈ D) ∧ (X ∩ D).Countable := by
  obtain ⟨hc, a, ha, hh⟩ := h.2 f hf
  let W (n) := ⋃ k ∈ Ico (a n) (a (n + 1)), {y : ℕ → ℕ | f k < y k}
  let F (m : ℕ) := ⋂ n ≥ m, W n
  have hclosed (m) : IsClosed (F m) := by
    apply isClosed_iInter
    intro n
    refine isClosed_iInter fun _ ↦ (finite_Ico _ _).isClosed_biUnion fun k _ ↦ ?_
    change IsClosed ((fun y : ℕ → ℕ ↦ y k) ⁻¹' Ioi (f k))
    exact (isClosed_discrete _).preimage (continuous_apply k)
  refine ⟨⋂ m, (F m)ᶜ, IsGδ.iInter_of_isOpen fun m ↦ (hclosed m).isOpen_compl, ?_, hc.mono ?_⟩
  · intro y hy
    obtain ⟨b, hb⟩ := eventually_atTop.mp hy
    refine mem_iInter.mpr fun m hmem ↦ ?_
    obtain ⟨k, hk, hlt⟩ := mem_iUnion₂.mp
      (mem_iInter₂.mp hmem (max m b) (le_max_left _ _))
    exact hlt.not_ge (hb k (((le_max_right _ _).trans (ha.id_le _)).trans hk.1))
  intro y hy
  refine ⟨hy.1, ?_⟩
  by_contra hn
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hh y hy.1 hn)
  apply mem_iInter.mp hy.2 m
  refine mem_iInter₂.mpr fun n hn' ↦ ?_
  obtain ⟨k, hk, hlt⟩ := hm n hn'
  exact mem_iUnion₂.mpr ⟨k, hk, hlt⟩

/-- The λ′ separation assertion in Baire space. -/
theorem ExceedancePartitions.separate (h : ExceedancePartitions X)
    {C : Set (ℕ → ℕ)} (hc : C.Countable) :
    ∃ G, IsGδ G ∧ C ⊆ G ∧ ∀ x ∈ X, x ∈ G → x ∈ C := by
  obtain ⟨f, hf⟩ := isEventuallyBounded_of_cardinal_lt
    (hc.le_aleph0.trans_lt aleph0_lt_boundingNumber)
  obtain ⟨D, hd, he, him⟩ := separate_bound h (rising_strict f)
  refine ⟨D ∩ ((X ∩ D) \ C)ᶜ, hd.inter (him.mono sdiff_subset).isGδ_compl, ?_, ?_⟩
  · intro y hy
    exact ⟨he _ ((hf _ hy).mono fun k hk ↦ hk.trans (le_rising f k)), fun hn ↦ hn.2 hy⟩
  exact fun x hx h' ↦ Classical.byContradiction fun hn ↦ h'.2 ⟨⟨hx, h'.1⟩, hn⟩

/-- Every countable subset is a relative Gδ set. -/
theorem ExceedancePartitions.lambda (h : ExceedancePartitions X)
    (C : Set X) (hc : C.Countable) : IsGδ C := by
  obtain ⟨G, hg, hs, he⟩ := h.separate (hc.image (Subtype.val : X → ℕ → ℕ))
  have hh : C = (Subtype.val : X → ℕ → ℕ) ⁻¹' G := by
    ext x
    refine ⟨fun hx ↦ hs (mem_image_of_mem _ hx), fun hx ↦ ?_⟩
    obtain ⟨y, hy, h'⟩ := he x x.property hx
    exact (Subtype.ext h' : y = x) ▸ hy
  rw [hh]
  exact hg.preimage continuous_subtypeVal

/-- In particular the Cohen trace principle alone gives the small size bound. -/
theorem ExceedancePartitions.size_of_traces (h : ExceedancePartitions X)
    (ht : SetTheory.CohenRowTraces.Traces) : #X ≤ ℵ₁ :=
  ht.weak_lambda fun A _ hA _ hd ↦ ⟨A, Subset.rfl,
    fun _ hb ha ↦ disjoint_left.mp hd ha hb, h.lambda _ hA, hA.isGδ_compl⟩

end TopologyByExample.Alpha
