/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.OpenParts
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Split
import Mathlib.Topology.Algebra.Group.Neighborhood
import Mathlib.Data.Nat.Pairing

/-!
# Extraction by countably many rows

The points approachable by countably many rows, together with the
original set, are sequentially closed. Every neighborhood of such a
point contains all but finitely many terms of some row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

open Nowhere
open scoped Pointwise

private theorem one_row {X : Type} [TopologicalSpace X] [T2Space X] {x : X} {A : Set X}
    (hx : x ∈ seqClosure A) (hn : x ∉ A) :
    ∃ E : Set X, E ⊆ A ∧ E.Infinite ∧ Converges x E := by
  obtain ⟨u, hu, ht⟩ := hx
  have hs := range_subset_iff.mpr hu
  exact ⟨range u, hs, fun h ↦ hn (hs (h.isClosed.mem_of_tendsto ht
    (.of_forall fun n ↦ mem_range_self n))), converges_range ht⟩

/-- Countably many rows detect all neighborhoods of a point of accumulation. -/
theorem extract_rows {X : Type} [TopologicalSpace X] [T2Space X] [SequentialSpace X]
    {x : X} {A : Set X} (hx : x ∈ closure A) (hn : x ∉ A) :
    ∃ E : ℕ → Set X, (∀ i, E i ⊆ A ∧ (E i).Infinite) ∧
      ∀ U ∈ 𝓝 x, ∃ i, (E i \ U).Finite := by
  let P (y : X) := ∃ E : ℕ → Set X, (∀ i, E i ⊆ A ∧ (E i).Infinite) ∧
    ∀ U ∈ 𝓝 y, ∃ i, (E i \ U).Finite
  have hc : IsSeqClosed {y | y ∈ A ∨ P y} := by
    intro u y hu ht
    refine or_iff_not_imp_left.mpr fun hy ↦ ?_
    by_cases h : y ∈ seqClosure A
    · obtain ⟨E, he, hi, h'⟩ := one_row h hy
      exact ⟨fun _ ↦ E, fun _ ↦ ⟨he, hi⟩, fun U hU ↦ ⟨0, h' U hU⟩⟩
    have hp : ∀ᶠ n in atTop, P (u n) := by
      have hnot : ∀ᶠ i in atTop, u i ∉ A :=
        not_frequently.mp fun h' ↦ h (mem_seqClosure_of_frequently ht h')
      exact hnot.mono fun i hi ↦ (hu i).resolve_left hi
    obtain ⟨φ, hφ, h'⟩ := extraction_of_frequently_atTop hp.frequently
    choose E he ht' using h'
    refine ⟨fun n ↦ E n.unpair.1 n.unpair.2, fun _ ↦ he _ _, fun U hU ↦ ?_⟩
    obtain ⟨i, hi⟩ := ((ht.comp hφ.tendsto_atTop).eventually
      (eventually_mem_set.mpr (interior_mem_nhds.mpr hU))).exists
    obtain ⟨j, hj⟩ := ht' i U (mem_interior_iff_mem_nhds.mp hi)
    exact ⟨Nat.pair i j, by simpa only [Nat.unpair_pair] using hj⟩
  exact (closure_minimal (fun _ ha ↦ Or.inl ha) hc.isClosed hx).resolve_left hn

/-- The two extraction alternatives for a topological group embedded
in a Hausdorff sequential space. -/
theorem extract_of_embedding {G : Type} [TopologicalSpace G] [T2Space G] [SequentialSpace G]
    {H : Type} [Group H] [TopologicalSpace H] [T2Space H] [IsTopologicalGroup H]
    {e : H → G} (he : IsEmbedding e) {g : H} (hg : g ≠ 1) (A : Set H) :
    (∃ d : Set H, dᶜ ∈ 𝓝 (1 : H) ∧ ∀ a ∈ A, ∀ b, b ∈ d ∨ twist g a b ∈ d) ∨
    ∃ E : ℕ → Set H, (∀ i, E i ⊆ A ∧ (E i).Infinite) ∧
      ∀ d : Set H, dᶜ ∈ 𝓝 (1 : H) → ∃ i, (E i ∩ d).Finite := by
  by_cases h : 1 ∈ closure (A \ {1})
  · have hn : e 1 ∉ e '' (A \ {1}) := by
      rintro ⟨a, ha, he'⟩
      exact ha.2 (he.injective he')
    have hcl := image_closure_subset_closure_image he.continuous (mem_image_of_mem e h)
    obtain ⟨E, hE, ht⟩ := extract_rows hcl hn
    have he' (i) : e '' (e ⁻¹' E i) = E i :=
      image_preimage_eq_of_subset ((hE i).1.trans (image_subset_range _ _))
    refine .inr ⟨fun i ↦ e ⁻¹' E i, fun i ↦ ⟨?_, ?_⟩, fun d hd ↦ ?_⟩
    · intro a ha
      obtain ⟨b, hb, hba⟩ := (hE i).1 (show e a ∈ E i from ha)
      exact he.injective hba ▸ hb.1
    · intro hfin
      exact (hE i).2 (he' i ▸ hfin.image e)
    · rw [he.isInducing.nhds_eq_comap] at hd
      obtain ⟨U, hU, hu⟩ := mem_comap.mp hd
      obtain ⟨i, hi⟩ := ht U hU
      exact ⟨i, (hi.preimage he.injective.injOn).subset fun _ hx ↦
        ⟨hx.1, fun h' ↦ hu h' hx.2⟩⟩
  have hu : (closure (A \ {1}))ᶜ ∈ 𝓝 (1 : H) := isClosed_closure.isOpen_compl.mem_nhds h
  obtain ⟨W, hw, -, -, hww⟩ := exists_closed_nhds_one_inv_eq_mul_subset hu
  have hw' : W \ {g} ∈ 𝓝 (1 : H) :=
    inter_mem hw (isClosed_singleton.isOpen_compl.mem_nhds hg.symm)
  refine .inl ⟨(W \ {g})ᶜ, by simpa, fun a ha b ↦ ?_⟩
  by_cases hb : b ∈ W \ {g}
  swap
  · exact .inl hb
  right
  by_cases ha' : a = 1
  · simp [twist, ha']
  rw [twist_of_ne g b ha']
  intro h'
  have hmem : a ∈ W * W := by simpa using mul_mem_mul h'.1 hb.1
  exact hww hmem (subset_closure ⟨ha, ha'⟩)

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  {H : Subgroup G}

/-- Extraction inside a subgroup, using sequential order in the ambient group. -/
theorem extract [SequentialSpace G] {g : H} (hg : g ≠ 1) (A : Set H) :
    (∃ d : Set H, dᶜ ∈ 𝓝 (1 : H) ∧ ∀ a ∈ A, ∀ b, b ∈ d ∨ twist g a b ∈ d) ∨
    ∃ E : ℕ → Set H, (∀ i, E i ⊆ A ∧ (E i).Infinite) ∧
      ∀ d : Set H, dᶜ ∈ 𝓝 (1 : H) → ∃ i, (E i ∩ d).Finite :=
  extract_of_embedding IsEmbedding.subtypeVal hg A

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
