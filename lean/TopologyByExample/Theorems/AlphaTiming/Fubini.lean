/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Order
public import TopologyByExample.Theorems.AlphaTiming.Sections

/-!
# Appending a finite-set factor

Appending Fin on the right of a Fubini product preserves and reflects
the Katětov order. For reflection, select infinite parts of the input
fibres which have at most one exceptional output label apiece, uniformly
over all unions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

variable {I J : Set (Set ℕ)}

/-- The first coordinate in the coding of pairs by naturals. -/
def index (n : ℕ) := n.unpair.1

/-- The Fubini product I ⊗ Fin. Only the indices of infinite sections
count towards membership in I. -/
def fubini (I : Set (Set ℕ)) : Set (Set ℕ) :=
  {A | labels index A ∈ I}

/-- Inside a fixed fibre, the second coordinate parametrizes the points. -/
theorem mem_labels_index {A : Set ℕ} {i : ℕ} :
    i ∈ labels index A ↔ {j | Nat.pair i j ∈ A}.Infinite := by
  have hi : Injective (Nat.pair i) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  have he : {n ∈ A | index n = i} = Nat.pair i '' {j | Nat.pair i j ∈ A} := by
    ext n
    constructor
    · rintro ⟨hn, rfl⟩
      refine ⟨n.unpair.2, ?_, Nat.pair_unpair n⟩
      simpa only [mem_ofPred_eq, index, Nat.pair_unpair] using hn
    rintro ⟨j, hj, rfl⟩
    exact ⟨hj, by simp [index]⟩
  change {n ∈ A | index n = i}.Infinite ↔ _
  rw [he]
  exact ⟨Set.Infinite.of_image _, fun h ↦ h.image hi.injOn⟩

/-- The definition in terms of infinite vertical sections. -/
theorem mem_fubini {A : Set ℕ} :
    A ∈ fubini I ↔ {i | {j | Nat.pair i j ∈ A}.Infinite} ∈ I := by
  have he : labels index A = {i | {j | Nat.pair i j ∈ A}.Infinite} :=
    Set.ext fun _ ↦ mem_labels_index
  exact iff_of_eq (congrArg (· ∈ I) he)

/-- Appending Fin preserves the ideal laws. -/
theorem law_fubini (hi : Law I) : Law (fubini I) := by
  refine ⟨fun h ↦ hi.proper (hi.lower ?_ h), fun hs h ↦ hi.lower (labels_mono _ hs) h,
    fun h k ↦ hi.lower (labels_union _ _ _) (hi.union h k), fun {s} h ↦ hi.finite ?_⟩
  · exact fun _ _ ↦ mem_labels_index.mpr (infinite_univ.mono fun _ _ ↦ mem_univ _)
  apply finite_empty.subset
  intro i he
  exact he (h.subset fun _ hx ↦ hx.1)

/-- Forgetting the last coordinate witnesses a Katětov reduction. -/
theorem below_fubini (hi : Law I) : Below I (fubini I) := by
  refine ⟨index, fun s hs ↦ hi.lower ?_ hs⟩
  intro i he
  obtain ⟨n, hn, rfl⟩ := (show {n ∈ index ⁻¹' s | index n = i}.Infinite from he).nonempty
  exact hn

/-- Apply a reduction on the first coordinate and keep the second. -/
theorem Below.fubini (h : Below I J) : Below (fubini I) (fubini J) := by
  obtain ⟨f, hf⟩ := h
  let g (n : ℕ) := Nat.pair (f n.unpair.1) n.unpair.2
  refine ⟨g, fun A ha ↦ ?_⟩
  rw [mem_fubini] at ha ⊢
  simpa only [g, mem_preimage, Nat.unpair_pair, mem_ofPred_eq, preimage_ofPred_eq] using hf _ ha

/-- An arbitrary map on pairs can only witness a reduction if there
is already one on the first coordinates. -/
theorem fubini_below_iff (hi : Law I) (hj : Law J) :
    Below (fubini I) (fubini J) ↔ Below I J := by
  refine ⟨?_, Below.fubini⟩
  contrapose
  rw [not_below_iff hi hj, not_below_iff (law_fubini hi) (law_fubini hj)]
  intro h f
  let s (i : ℕ) := range (Nat.pair i)
  have hs (i) : (s i).Infinite :=
    infinite_range_of_injective fun _ _ he ↦ (Nat.pair_eq_pair.mp he).2
  obtain ⟨g, t, ht, ht', hw⟩ := thin_sections (index ∘ f) s hs
  obtain ⟨H, hH, hg⟩ := h g
  refine ⟨⋃ i ∈ H, t i, fun hn ↦ hH (hj.lower ?_ hn),
    hi.lower ((labels_image _ _ _).trans (hw H)) hg⟩
  intro i hi
  apply (ht' i).mono
  intro x hx
  obtain ⟨j, rfl⟩ := ht _ hx
  exact ⟨mem_iUnion₂.mpr ⟨i, hi, hx⟩, by simp [index]⟩

end TopologyByExample.Alpha.Timing
