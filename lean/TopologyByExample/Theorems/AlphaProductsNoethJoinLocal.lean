/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Localising the α-properties at a family of converging sets

A subspace through the limit that contains all but finitely many
points of each given set suffices. In particular, the subspaces may
form a sequentially open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem capture_traces {f : Y → X} (hi : Injective f)
    {s : ℕ → Set X} (hf : ∀ n, (s n \ range f).Finite)
    {A : Set Y} (hc : Captures (fun n ↦ f ⁻¹' s n) A k) : Captures s (f '' A) k := by
  have rem (n : ℕ) (h : (f ⁻¹' s n \ A).Finite) : (s n \ f '' A).Finite := by
    refine ((hf n).union (h.image f)).subset ?_
    rintro x ⟨hx, hn⟩
    by_cases hr : x ∈ range f
    · obtain ⟨y, rfl⟩ := hr
      exact .inr ⟨y, ⟨hx, fun he ↦ hn (mem_image_of_mem _ he)⟩, rfl⟩
    exact .inl ⟨hx, hr⟩
  have he (n) : s n ∩ f '' A = f '' (f ⁻¹' s n ∩ A) := by
    rw [inter_comm, ← image_inter_preimage, inter_comm]
  cases k <;> simp only [Captures] at hc ⊢
  · exact fun n ↦ rem n (hc n)
  · exact hc.mono fun n hn ↦ rem n hn
  · exact fun n ↦ he n ▸ (hc n).image hi.injOn
  · refine hc.mono ?_
    intro n hn
    rw [mem_ofPred, he]
    exact hn.image hi.injOn
  refine hc.mono ?_
  intro n hn
  rw [mem_ofPred, he]
  exact hn.image _

/-- To solve a given α-problem, it suffices to have a subspace with
the property containing the limit and almost all of each input. -/
theorem of_embedding_at {f : Y → X} (he : IsEmbedding f) (h : Space k Y)
    (y : Y) (s : ℕ → Set X)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges (f y) (s n))
    (hd : k = .half → Pairwise (Disjoint on s))
    (hf : ∀ n, (s n \ range f).Finite) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges (f y) A ∧ Captures s A k := by
  let t (n) := f ⁻¹' s n
  have ht (n) : (t n).Countable ∧ (t n).Infinite ∧ Converges y (t n) := by
    refine ⟨(hs n).1.preimage he.injective, ?_, ?_⟩
    · apply Infinite.of_image f
      rw [show t n = f ⁻¹' s n from rfl, image_preimage_eq_inter_range]
      simpa only [sdiff_sdiff_right_self] using (hs n).2.1.sdiff (hf n)
    intro U hu
    rw [he.isInducing.nhds_eq_comap] at hu
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
    exact (((hs n).2.2 V hv).preimage he.injective.injOn).subset fun _ hz ↦
      ⟨hz.1, fun e ↦ hz.2 (hsub e)⟩
  obtain ⟨A, ha, hc, hi, ht', hcap⟩ := h.out y t ht (fun hk _ _ hn ↦
    disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp (hd hk hn) hx hy)
  refine ⟨f '' A, image_subset_iff.mpr ?_, hc.image _, hi.image he.injective.injOn,
    ?_, capture_traces he.injective hf hcap⟩
  · rw [preimage_iUnion]
    exact ha
  intro U hu
  refine ((ht' _ (he.continuous.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
  exact ⟨z, ⟨hz, hn⟩, rfl⟩

end TopologyByExample.Alpha
