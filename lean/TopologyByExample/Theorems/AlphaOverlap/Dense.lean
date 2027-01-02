/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Preserve
public import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds

/-!
# Preserving all allowed games at once

Insist on preserving every defence even after removing any finite
number of extra rows. The resulting infinite sets of indices form a
dense open family for almost inclusion. Thus fewer than 𝔥 starting
sets can be handled simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

variable {s t : ℕ → Set D} {δ : Scale} {C : Set D}

private def good (δ : Scale) (s t : ℕ → Set D) (C : Set D) : Set (Set ℕ) :=
  {J | J.Infinite ∧ ∀ E : Set ℕ, E.Finite → Rich δ s (C \ portion t (E ∪ J))}

private theorem remove_union (t : ℕ → Set D) (A B : Set ℕ) (C : Set D) (k : ℕ) :
    {z ∈ C \ portion t (A ∪ B) | k ≤ z.1} =
      {z ∈ C \ portion t A | k ≤ z.1} \ portion t B := by
  rw [portion_union]
  ext z
  simp only [mem_ofPred_eq, Set.mem_sdiff, mem_union, not_or]
  tauto

private theorem good_dense (ht : Short δ t)
    (h : ∀ E : Set ℕ, E.Finite → Rich δ s (C \ portion t E)) :
    DenseOpenFamily (good δ s t C) := by
  refine ⟨fun _ h ↦ h.1, ?_, ?_⟩
  · intro A ha B hb hba
    refine ⟨hb, fun E he ↦ (ha.2 (E ∪ (B \ A)) (he.union hba)).mono
      (sdiff_subset_sdiff Subset.rfl (portion_mono t ?_))⟩
    rintro i (hi | hi)
    · exact .inl (.inl hi)
    by_cases hn : i ∈ A
    · exact .inr hn
    exact .inl (.inr ⟨hi, hn⟩)
  intro I hi
  by_contra hn
  have : Countable (Iio δ.bound) := (countable_Iio_of_lt_omega_one δ.countable).to_subtype
  let P (a : Finset ℕ × ℕ × Iio δ.bound) (J : Set ℕ) :=
    Spoil s (· ⊆ ∅) a.2.2.val {z ∈ C \ portion t (↑a.1 ∪ J) | a.2.1 ≤ z.1}
  have hm (a) : Monotone (P a) := by
    intro A B ha hh
    refine hh.subset (fun _ _ h₁ h₂ ↦ h₁.trans h₂) ?_
    exact fun _ hz ↦ ⟨sdiff_subset_sdiff Subset.rfl
      (portion_mono t (union_subset_union Subset.rfl ha)) hz.1, hz.2⟩
  have bad (J : Set ℕ) (hj : J ⊆ I) (hJ : J.Infinite) : ∃ a, P a J := by
    have he : ¬ ∀ E : Set ℕ, E.Finite → Rich δ s (C \ portion t (E ∪ J)) :=
      fun h ↦ hn ⟨J, ⟨hJ, h⟩, hj⟩
    unfold Rich at he
    push Not at he
    obtain ⟨E, he, k, d, hd⟩ := he
    exact ⟨(he.toFinset, k, d), by simpa only [P, he.coe_toFinset] using hd⟩
  obtain ⟨⟨F, k, d⟩, E, -, he, M, -, hi, hw⟩ := fix_witness hi P hm bad
  obtain ⟨J, hj, hJ, hs⟩ := (h (↑F ∪ E) (F.finite_toSet.union he)).preserve ht hi k d
  have hq := hw J hj hJ
  simp only [P, ← union_assoc, remove_union t (↑F ∪ E) J] at hq
  exact hs (spoil_sdiff.mp hq)

/-- Simultaneous thinning for fewer than 𝔥 starting sets. When
every finite subunion can be deleted, some infinite subunion can
be deleted while leaving all these sets rich. -/
theorem common_subunion {ι : Type} (hc : #ι < distributivityNumber) (A : ι → Set D)
    (ht : Short δ t) (h : ∀ i E, E.Finite → Rich δ s (A i \ portion t E)) :
    ∃ J : Set ℕ, J.Infinite ∧ ∀ i, Rich δ s (A i \ portion t J) := by
  let G (i : ι) := good δ s t (A i)
  have hd (i) : DenseOpenFamily (G i) := good_dense ht (h i)
  by_contra! hn
  have hs : distributivityNumber ≤ #(range G) := by
    refine csInf_le' ⟨range G, ?_, ⟨univ, infinite_univ, ?_⟩, rfl⟩
    · rintro _ ⟨i, rfl⟩
      exact hd i
    intro J _ hJ
    obtain ⟨i, hi⟩ := hn J hJ
    refine ⟨G i, mem_range_self i, fun h ↦ hi ?_⟩
    simpa only [empty_union] using h.2 ∅ finite_empty
  exact hc.not_ge (hs.trans mk_range_le)

end TopologyByExample.Alpha.Overlap
