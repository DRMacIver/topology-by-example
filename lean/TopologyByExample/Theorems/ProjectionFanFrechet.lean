/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanCofinite

/-!
# Sequences through arms with finite exceptions

If points approach the hub along infinitely many arms, retain infinitely
many indices at each stage of a countable neighbourhood base. On the union
of these countably many selections the filter of indices is countably
generated. The argument also works with an extra first countable factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space

variable {ι A : Type}

private theorem thin {D : Set ι} (h : D.Infinite) :
    ∃ T ⊆ D, T.Countable ∧ T.Infinite := by
  have := h.to_subtype
  let f := Infinite.natEmbedding D
  exact ⟨range (Subtype.val ∘ f), range_subset_iff.mpr fun n ↦ (f n).prop, countable_range _,
    infinite_range_of_injective (Subtype.val_injective.comp f.injective)⟩

private theorem select {f : Filter A} [f.IsCountablyGenerated] {p : A → Prop} {i : A → ι}
    (h : ∃ᶠ z in comap i cofinite ⊓ f, p z) :
    ∃ u : ℕ → A, Tendsto u atTop (comap i cofinite ⊓ f) ∧ ∀ n, p (u n) := by
  obtain ⟨B, hb⟩ := f.exists_antitone_basis
  have hin (n : ℕ) : (i '' {z | z ∈ B n ∧ p z}).Infinite := by
    intro hf
    obtain ⟨z, hz, hp⟩ := frequently_iff.mp h (inter_mem
      (mem_inf_of_left (preimage_mem_comap hf.compl_mem_cofinite))
      (mem_inf_of_right (hb.mem n)))
    exact hz.1 ⟨z, ⟨hz.2, hp⟩, rfl⟩
  choose T ht hc hi using fun n ↦ thin (hin n)
  let D := ⋃ n, T n
  have := cofinite_trace (show D.Countable from countable_iUnion hc)
  have h' : ∃ᶠ z in comap i (cofinite ⊓ 𝓟 D) ⊓ f, p z := by
    apply frequently_iff.mpr
    rintro _ ⟨V, hv, U, hu, rfl⟩
    obtain ⟨n, hn⟩ := hb.mem_iff.mp hu
    obtain ⟨W, hw, hwv⟩ := mem_comap.mp hv
    obtain ⟨E, he, L, hl, rfl⟩ := mem_inf_iff.mp hw
    obtain ⟨j, hj, hje⟩ := (hi n).exists_notMem_finite (mem_cofinite.mp he)
    obtain ⟨z, ⟨hz, hp⟩, rfl⟩ := ht n hj
    exact ⟨z, ⟨hwv ⟨not_not.mp hje, mem_principal.mp hl (mem_iUnion.mpr ⟨n, hj⟩)⟩, hn hz⟩, hp⟩
  obtain ⟨u, hu, hp⟩ := exists_seq_forall_of_frequently h'
  exact ⟨u, hu.mono_right (inf_le_inf (comap_mono inf_le_left) le_rfl), hp⟩

private theorem seq_sup {f g : Filter A} [f.IsCountablyGenerated] [g.IsCountablyGenerated]
    {p : A → Prop} {i : A → ι} (h : ∃ᶠ z in f ⊔ (comap i cofinite ⊓ g), p z) :
    ∃ u : ℕ → A, Tendsto u atTop (f ⊔ (comap i cofinite ⊓ g)) ∧ ∀ n, p (u n) := by
  rcases frequently_sup.mp h with hf | hg
  · obtain ⟨u, hu, hp⟩ := exists_seq_forall_of_frequently hf
    exact ⟨u, hu.mono_right le_sup_left, hp⟩
  obtain ⟨u, hu, hp⟩ := select hg
  exact ⟨u, hu.mono_right le_sup_right, hp⟩

variable {X Y : Type} [TopologicalSpace X] [T1Space X] [FirstCountableTopology X]
  {P : Set X} {o : X} [Nonempty ι]

theorem frechet (hP : IsOpen P) :
    FrechetUrysohnSpace (Space (cofinite : Filter ι) P o) := by
  refine ⟨fun S z hz ↦ ?_⟩
  rw [mem_closure_iff_frequently] at hz
  suffices ∃ u : ℕ → _, Tendsto u atTop (𝓝 z) ∧ ∀ n, u n ∈ S by
    obtain ⟨u, hu, hs⟩ := this
    exact ⟨u, hs, hu⟩
  cases z with
  | hub =>
    rw [nhds_hub hP] at hz ⊢
    exact seq_sup hz
  | pt i y =>
    rw [nhds_pt] at hz ⊢
    exact exists_seq_forall_of_frequently hz

theorem frechet_prod [TopologicalSpace Y] [FirstCountableTopology Y] (hP : IsOpen P) :
    FrechetUrysohnSpace (Space (cofinite : Filter ι) P o × Y) := by
  refine ⟨fun S ⟨z, y⟩ hz ↦ ?_⟩
  rw [mem_closure_iff_frequently] at hz
  suffices ∃ u : ℕ → _, Tendsto u atTop (𝓝 (z, y)) ∧ ∀ n, u n ∈ S by
    obtain ⟨u, hu, hs⟩ := this
    exact ⟨u, hs, hu⟩
  rw [nhds_prod_eq] at hz ⊢
  cases z with
  | hub =>
    rw [nhds_hub hP, sup_prod, prod_eq_inf (comap index _ ⊓ _), comap_inf, comap_comap,
      inf_assoc] at hz ⊢
    exact seq_sup hz
  | pt i v =>
    rw [nhds_pt] at hz ⊢
    exact exists_seq_forall_of_frequently hz

end TopologyByExample.IndependentProjection.Fan
