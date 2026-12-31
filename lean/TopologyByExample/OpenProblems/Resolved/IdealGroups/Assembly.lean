/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Suitable
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Extract
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Stronger
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Cover

/-!
# The ideal obstruction in an embedded group

Transfer a right invariant ideal on a countable group, the complements
of identity neighborhoods and the sets converging to the identity to
the natural numbers. The ambient sequential space supplies extraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {G : Type} [TopologicalSpace G] [T2Space G] [SequentialSpace G]
  {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
  {J : Set H → Prop}

open FrechetGroups FrechetGroups.Nowhere

/-- Neighborhood complements that simultaneously preserve positivity. -/
def Splits (J : Set H → Prop) : Prop :=
  ∀ X : ℕ → Set H, ∃ d : Set H, dᶜ ∈ 𝓝 (1 : H) ∧ ∀ i, ¬ J (X i) → ¬ J (X i ∩ d)

/-- Assemble the index, covering and extraction tests for the ideal. -/
theorem obstruction {v : H → G} (hv : IsEmbedding v) (hj : Suitable J) (hs : Splits J)
    (ha : ∀ N : ℕ ⊕ (ℕ × H) → Set H, (∀ j, J (N j)) →
      ∃ E : Set H, E.Infinite ∧ Converges 1 E ∧ ∀ j, (E ∩ N j).Finite)
    (e : ℕ ≃ H) {g : H} (hg : g ≠ 1) :
    StrongObstruction {X | J (e '' X)} {d | (e '' d)ᶜ ∈ 𝓝 (1 : H)}
      {c | Converges 1 (e '' c)} (fun a b ↦ e.symm (twist g (e a) (e b))) where
  proper := by
    change ¬ J (e '' univ)
    rw [image_univ, e.surjective.range_eq]
    exact hj.proper
  small X hx := hj.small _ (hx.image e)
  lower X hx Y h := hj.lower _ hx _ (image_mono h)
  union X hx Y hy := by
    change J (e '' (X ∪ Y))
    rw [image_union]
    exact hj.union _ hx _ hy
  tests X hx N hn hc := by
    have hsub : e '' X ⊆ ⋃ j, e '' N j := by rw [← image_iUnion]; exact image_mono hc
    obtain ⟨Z, hi, hz⟩ := hj.tests (e '' X) hx (fun j ↦ e '' N j) hn hsub
    refine ⟨Z, hi, fun Y hy ↦ ?_⟩
    obtain ⟨i, h⟩ := hz (e '' Y) hy
    refine ⟨i, h.subset fun j hj ↦ ⟨hj.1, fun h' ↦ hj.2 ?_⟩⟩
    obtain ⟨_, ⟨⟨k, hk, rfl⟩, hky⟩, l, hl, he⟩ := h'
    exact ⟨k, ⟨hk, fun h ↦ hky (mem_image_of_mem _ h)⟩, e.injective he ▸ hl⟩
  split X := by
    obtain ⟨d, hd', hx⟩ := hs fun i ↦ e '' X i
    refine ⟨e ⁻¹' d, ?_, fun i hi ↦ ?_⟩
    · change (e '' (e ⁻¹' d))ᶜ ∈ 𝓝 (1 : H)
      rwa [image_preimage_eq _ e.surjective]
    · change ¬ J (e '' (X i ∩ e ⁻¹' d))
      rw [image_inter_preimage]
      exact hx i hi
  cover R hr := by
    let S := fun i a b ↦ R i (e.symm a) (e.symm b)
    have hS : ∀ i a b, a ≠ 1 → S i a b ∨ S i a (a * b⁻¹) := by
      intro i a b ha
      simpa only [S, e.apply_symm_apply, twist_of_ne g b ha] using hr i (e.symm a) (e.symm b)
    obtain ⟨c, hc, ht⟩ := cover_ideal (hj.small _ finite_empty) hj.lower
      hj.closed hj.right ha S hS
    refine ⟨e ⁻¹' c, ?_, fun i m ht' ↦ ?_⟩
    · change Converges 1 (e '' (e ⁻¹' c))
      rwa [image_preimage_eq _ e.surjective]
    · apply ht i _ ((finite_le_nat m).image e)
      refine hj.lower _ ht' _ ?_
      rintro a ⟨b, hb, hbm, hr⟩
      exact ⟨e.symm a, ⟨e.symm b, show e (e.symm b) ∈ c by simpa,
        lt_of_not_ge fun h ↦ hbm ⟨_, h, e.apply_symm_apply b⟩, hr⟩, e.apply_symm_apply a⟩
  orthogonal c hc d hd' := by
    rw [← finite_image_iff e.injective.injOn, image_inter e.injective]
    exact (hc _ hd').subset fun _ h ↦ ⟨h.1, fun ha ↦ ha h.2⟩
  extract A := by
    rcases OrderTwo.extract_of_embedding hv hg (e '' A) with ⟨d, hd', h⟩ | ⟨E, he, ht⟩
    · refine .inl ⟨e ⁻¹' d, ?_, fun a ha b ↦ ?_⟩
      · change (e '' (e ⁻¹' d))ᶜ ∈ 𝓝 (1 : H)
        rwa [image_preimage_eq _ e.surjective]
      · simpa only [mem_preimage, e.apply_symm_apply] using h _ (mem_image_of_mem e ha) (e b)
    · refine .inr ⟨fun i ↦ e ⁻¹' E i, fun i ↦ ⟨?_, ?_⟩, fun d hd' ↦ ?_⟩
      · intro k hk
        obtain ⟨l, hl, h⟩ := (he i).1 (show e k ∈ E i from hk)
        exact e.injective h ▸ hl
      · rw [← infinite_image_iff e.injective.injOn, image_preimage_eq _ e.surjective]
        exact (he i).2
      · obtain ⟨i, hi⟩ := ht (e '' d) hd'
        exact ⟨i, (finite_image_iff e.injective.injOn).mp (by rwa [image_preimage_inter])⟩

end TopologyByExample.OpenProblems.Resolved.IdealGroups
