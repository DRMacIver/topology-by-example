/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaBranches
public import TopologyByExample.Theorems.LambdaPrimePolishImages
public import TopologyByExample.Theorems.RadialMore

/-!
# No countable weak base on the space of λ′-branches

A weak base would code the indexing set as the projection of a closed
set in a Polish space, contrary to the λ′ property and uncountability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LambdaBranches

open OpenProblems.Solutions.TbeOp0149
open LambdaPrimeFan (tests tests_spec)

private theorem cylinder (s : Point) : IsClopen {b : Cantor | s ∈ path b} := by
  have he : {b : Cantor | s ∈ path b} =
      ⋂ i : Fin s.len, (fun b : Cantor ↦ b i) ⁻¹' {s.bit i} := by
    ext b
    simp only [mem_iInter, mem_preimage, mem_singleton_iff, mem_ofPred_eq, path]
  rw [he]
  exact isClopen_iInter_of_finite fun i ↦
    (show IsClopen ({s.bit i} : Set Bool) from
      ⟨isClosed_singleton, isOpen_discrete _⟩).preimage (continuous_apply _)

private def codes (B : Point → ℕ → Set Point) : Set (Cantor × (Point → ℕ)) :=
  {q | ∀ s ∉ path q.1, B s (q.2 s) ⊆ (path q.1)ᶜ}

private theorem closed_codes (B : Point → ℕ → Set Point) : IsClosed (codes B) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro q hq
  have he : ∃ s t, s ∉ path q.1 ∧ t ∈ B s (q.2 s) ∧ t ∈ path q.1 := by
    by_contra! h
    exact hq fun s hs t ht ↦ h s t hs ht
  obtain ⟨s, t, hs, ht, h⟩ := he
  have h₁ : ∀ᶠ z in 𝓝 q, s ∉ path z.1 :=
    ((cylinder s).isClosed.isOpen_compl.preimage continuous_fst).mem_nhds hs
  have h₂ : ∀ᶠ z in 𝓝 q, t ∈ path z.1 :=
    ((cylinder t).isOpen.preimage continuous_fst).mem_nhds h
  have ht' : Continuous fun z : Cantor × (Point → ℕ) ↦ z.2 s :=
    (continuous_apply s).comp continuous_snd
  have h₃ : ∀ᶠ z in 𝓝 q, z.2 s = q.2 s :=
    ((isOpen_discrete ({q.2 s} : Set ℕ)).preimage ht').eventually_mem (x := q) rfl
  filter_upwards [h₁, h₂, h₃] with z hz hz' he
  exact fun h' ↦ h' s hz (he.symm ▸ ht) hz'

/-- A weak base would give a closed coding space with projection equal to
the uncountable λ′-set. -/
theorem not_weak : ¬ RadialMore.Weak Point := by
  rintro ⟨B, _, _, hB⟩
  let f (z : codes B) := z.val.1
  have hc : Continuous f := continuous_fst.comp continuous_subtypeVal
  have he : range f = tests := by
    apply Subset.antisymm
    · rintro _ ⟨z, rfl⟩
      exact (isClosed_path _).mp (isOpen_compl_iff.mp
        ((hB _).mpr fun s hs ↦ ⟨z.val.2 s, z.property s hs⟩))
    intro b hb
    have ho := (hB _).mp ((isClosed_path b).mpr hb).isOpen_compl
    have hx (s) : ∃ n, s ∉ path b → B s n ⊆ (path b)ᶜ := by
      by_cases h : s ∈ path b
      · exact ⟨0, fun hn ↦ (hn h).elim⟩
      obtain ⟨n, hn⟩ := ho s h
      exact ⟨n, fun _ ↦ hn⟩
    choose u hu using hx
    exact ⟨⟨(b, u), hu⟩, rfl⟩
  have : IsCompletelyMetrizableSpace Cantor := inferInstance
  have : IsCompletelyMetrizableSpace (Point → ℕ) := inferInstance
  have : PolishSpace (Cantor × (Point → ℕ)) := {}
  have : PolishSpace (codes B) := (closed_codes B).polishSpace
  have hl : LambdaPrime (range f) := he.symm ▸ tests_spec.1
  exact tests_spec.2 (he ▸ countable_polish_image hc hl)

end TopologyByExample.LambdaBranches
