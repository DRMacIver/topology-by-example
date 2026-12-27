/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Amalgamation of convergent sets after adding finitely many points

At an old point it suffices to discard the finitely many new points of each
row. At any new point with cofinite neighbourhoods the union of all rows
converges. An isolated point admits no infinite convergent sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem captures_cofinite {f : X → Y} (hi : Injective f) (hc : (range f)ᶜ.Finite)
    {s : ℕ → Set Y} {A : Set X} (h : Captures (fun n ↦ f ⁻¹' s n) A k) :
    Captures s (f '' A) k := by
  have hfin (n) (hn : (f ⁻¹' s n \ A).Finite) : (s n \ f '' A).Finite := by
    apply ((hn.image f).union hc).subset
    rintro y ⟨hy, hn⟩
    refine or_iff_not_imp_right.mpr fun hr ↦ ?_
    obtain ⟨x, rfl⟩ := not_not.mp hr
    exact ⟨x, ⟨hy, fun he ↦ hn (mem_image_of_mem f he)⟩, rfl⟩
  have him (n) : f '' ((f ⁻¹' s n) ∩ A) ⊆ s n ∩ f '' A :=
    image_subset_iff.mpr fun x hx ↦ ⟨hx.1, mem_image_of_mem _ hx.2⟩
  have hinf (n) (hn : (f ⁻¹' s n ∩ A).Infinite) : (s n ∩ f '' A).Infinite :=
    (hn.image hi.injOn).mono (him n)
  cases k <;> simp only [Captures] at h ⊢
  · exact fun n ↦ hfin n (h n)
  · exact h.mono fun n hn ↦ hfin n hn
  · exact fun n ↦ hinf n (h n)
  · exact h.mono fun n hn ↦ hinf n hn
  exact h.mono fun n hn ↦ (hn.image f).mono (him n)

omit [TopologicalSpace Y] in
private theorem captures_union (s : ℕ → Set Y) (hs : ∀ n, (s n).Infinite) :
    Captures s (⋃ n, s n) k := by
  have hfin (n) : (s n \ ⋃ i, s i).Finite := by
    rw [sdiff_eq_empty.mpr (subset_iUnion s n)]
    exact finite_empty
  have hi (n) : (s n ∩ ⋃ i, s i).Infinite :=
    (hs n).mono fun _ h ↦ ⟨h, subset_iUnion s n h⟩
  cases k <;> simp only [Captures]
  · exact hfin
  · exact infinite_univ.mono fun i _ ↦ hfin i
  · exact hi
  · exact infinite_univ.mono fun i _ ↦ hi i
  exact infinite_univ.mono fun i _ ↦ (hi i).nonempty

/-- A cofinite embedding preserves all five α-properties if each omitted
point is isolated or has only cofinite neighbourhoods. -/
theorem finite_extension {f : X → Y} (hf : IsEmbedding f) (hc : (range f)ᶜ.Finite)
    (hp : ∀ y ∉ range f, IsOpen {y} ∨ cofinite ≤ 𝓝 y) : Space k Y ↔ Space k X := by
  refine ⟨fun _ ↦ of_embedding hf, fun h ↦ ⟨?_⟩⟩
  intro y s hs hd
  by_cases hy : y ∈ range f
  · obtain ⟨x, rfl⟩ := hy
    have hi := hf.injective
    let t (n : ℕ) := f ⁻¹' s n
    have ht (n) : (t n).Countable ∧ (t n).Infinite ∧ Converges x (t n) := by
      refine ⟨(hs n).1.preimage hi, fun he ↦ (hs n).2.1 ?_, ?_⟩
      · apply ((he.image f).union hc).subset
        intro z hz
        refine or_iff_not_imp_right.mpr fun hr ↦ ?_
        obtain ⟨w, rfl⟩ := not_not.mp hr
        exact ⟨w, hz, rfl⟩
      intro U hu
      rw [hf.isInducing.nhds_eq_comap] at hu
      obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
      exact (((hs n).2.2 _ hv).preimage hi.injOn).subset fun _ hz ↦
        ⟨hz.1, fun he ↦ hz.2 (hvu he)⟩
    obtain ⟨A, ha, hcnt, hinf, hconv, hk⟩ := h.out x t ht (fun he _ _ hn ↦
      disjoint_left.mpr fun _ hu hv ↦ disjoint_left.mp (hd he hn) hu hv)
    refine ⟨f '' A, image_subset_iff.mpr ?_, hcnt.image _, hinf.image hi.injOn,
      ?_, captures_cofinite hi hc hk⟩
    · rw [preimage_iUnion]
      exact ha
    intro V hv
    apply ((hconv _ (hf.continuous.continuousAt.preimage_mem_nhds hv)).image f).subset
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    exact ⟨z, ⟨hz, hn⟩, rfl⟩
  rcases hp y hy with ho | hcof
  · have he := (hs 0).2.2 _ (ho.mem_nhds (mem_singleton y))
    exact False.elim ((hs 0).2.1 ((he.union (finite_singleton y)).subset
      fun z hz ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hz, hn⟩))
  refine ⟨⋃ n, s n, Subset.rfl, countable_iUnion fun n ↦ (hs n).1,
    (hs 0).2.1.mono (subset_iUnion s 0), ?_, captures_union s fun n ↦ (hs n).2.1⟩
  exact fun U hu ↦ (mem_cofinite.mp (hcof hu)).subset fun _ hz ↦ hz.2

end TopologyByExample.Alpha
