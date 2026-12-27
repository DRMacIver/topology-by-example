/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import Mathlib.Data.Set.Card

/-!
# Finite supports meeting a weakly compact set

Suppose a weakly compact set misses the span of every collection of
fewer than `n` members of a total biorthogonal system. Then it meets
the spans of only finitely many `n`-element collections. The open
cover is given by requiring `n` specified coordinates to be nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {v : ι → E} {f : ι → E →L[ℝ] ℝ}

/-- A biorthogonal system whose continuous linear forms separate points. -/
structure TotalBiorthogonal (v : ι → E) (f : ι → E →L[ℝ] ℝ) : Prop where
  /-- Each linear form is normalized on its matching vector. -/
  diag : ∀ i, f i (v i) = 1
  /-- Each linear form annihilates all other vectors of the system. -/
  off : ∀ i j, i ≠ j → f i (v j) = 0
  /-- The joint kernel is trivial. -/
  total : ∀ x : E, (∀ i, f i x = 0) → x = 0

namespace TotalBiorthogonal

variable (h : TotalBiorthogonal v f)

include h

/-- Coordinates outside a spanning family vanish. -/
theorem coord_zero_of_mem_span {s : Set ι} {x : E}
    (hx : x ∈ Submodule.span ℝ (v '' s)) {i : ι} (hi : i ∉ s) : f i x = 0 := by
  have hsub : Submodule.span ℝ (v '' s) ≤ (f i).ker := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨j, hj, rfl⟩
    exact h.off i j (fun he ↦ hi (he ▸ hj))
  exact hsub hx

/-- A vector with finitely many nonzero coordinates is in the span of
the corresponding vectors. -/
theorem mem_span_of_coord_zero {s : Finset ι} {x : E}
    (hx : ∀ i, i ∉ s → f i x = 0) :
    x ∈ Submodule.span ℝ (v '' (s : Set ι)) := by
  let y := ∑ i ∈ s, f i x • v i
  have hy : y ∈ Submodule.span ℝ (v '' (s : Set ι)) :=
    Submodule.sum_mem _ fun i hi ↦ Submodule.smul_mem _ _
      (Submodule.subset_span (mem_image_of_mem _ hi))
  suffices x - y = 0 from sub_eq_zero.mp this ▸ hy
  apply h.total
  intro i
  rw [map_sub, sub_eq_zero]
  by_cases hi : i ∈ s
  · unfold y
    rw [map_sum, Finset.sum_eq_single_of_mem i hi, map_smul, smul_eq_mul, h.diag, mul_one]
    intro j _ hj
    rw [map_smul, h.off i j hj.symm, smul_zero]
  · exact (hx i hi).trans (h.coord_zero_of_mem_span hy hi).symm

/-- Missing all smaller finite spans forces at least `n` nonzero
coordinates. -/
theorem exists_nonzero_coords {x : E} {n : ℕ}
    (hx : ∀ s : Finset ι, s.card < n → x ∉ Submodule.span ℝ (v '' (s : Set ι))) :
    ∃ s : Finset ι, s.card = n ∧ ∀ i ∈ s, f i x ≠ 0 := by
  let I := {i | f i x ≠ 0}
  have he : ∃ t, t ⊆ I ∧ t.Finite ∧ t.ncard = n := by
    rcases I.finite_or_infinite with hf | hi
    · apply exists_subset_ncard_eq
      by_contra! hn
      apply hx hf.toFinset (by rwa [← ncard_eq_toFinset_card _ hf])
      exact h.mem_span_of_coord_zero fun i hi ↦ by simpa [I] using hi
    · exact hi.exists_subset_ncard_eq n
  obtain ⟨t, ht, hf, hn⟩ := he
  exact ⟨hf.toFinset, by rwa [← ncard_eq_toFinset_card _ hf], fun _ hi ↦ ht (hf.mem_toFinset.mp hi)⟩

/-- Minimal finite supports meeting a weakly compact set form a finite family. -/
theorem finite_supports_of_isCompact {K : Set E} (hK : IsCompact (toWeakSpace ℝ E '' K))
    {n : ℕ} (hmiss : ∀ x ∈ K, ∀ s : Finset ι, s.card < n →
      x ∉ Submodule.span ℝ (v '' (s : Set ι))) :
    {s : {s : Finset ι // s.card = n} |
      ∃ x ∈ K, x ∈ Submodule.span ℝ (v '' (s.val : Set ι))}.Finite := by
  let V (s : {s : Finset ι // s.card = n}) : Set (WeakSpace ℝ E) :=
    ⋂ i ∈ s.val, {y | WeakSpace.pairing ℝ E y (f i) ≠ 0}
  have ho : ∀ s, IsOpen (V s) := by
    intro s
    apply isOpen_biInter_finset
    intro i _
    exact isOpen_ne_fun (by fun_prop) continuous_const
  have hc : toWeakSpace ℝ E '' K ⊆ ⋃ s, V s := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨s, hs, hne⟩ := h.exists_nonzero_coords (hmiss x hx)
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, mem_iInter₂.mpr hne⟩
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover V ho hc
  apply T.finite_toSet.subset
  rintro s ⟨x, hx, hxs⟩
  obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp (hT (mem_image_of_mem _ hx))
  have hts : t.val ⊆ s.val := by
    intro i hi
    by_contra hn
    exact mem_iInter₂.mp hxt i hi (h.coord_zero_of_mem_span hxs hn)
  have he : t = s := Subtype.ext (Finset.eq_of_subset_of_card_le hts
    (by rw [s.property, t.property]))
  exact he ▸ ht

end TotalBiorthogonal

end TopologyByExample.Banach
