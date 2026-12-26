/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Biorthogonal

/-!
# Markushevich bases in separable spaces

A back-and-forth construction produces a biorthogonal system whose
linear span contains a given countable family of vectors and whose
common kernel annihilates a given countable family of functionals.
Use a dense sequence and norming functionals on that sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Banach

universe u

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A countable back-and-forth extension of the empty biorthogonal system. -/
theorem exists_biorthogonal_chain (z : ℕ → E) (g : ℕ → StrongDual ℝ E) :
    ∃ A : ℕ → Finset (E × StrongDual ℝ E), Monotone A ∧ (∀ n, IsBiorthogonal (A n)) ∧
      ∀ n, z n ∈ Submodule.span ℝ (Prod.fst '' (A (n + 1) : Set (E × StrongDual ℝ E))) ∧
        ∀ y : E, (∀ a ∈ A (n + 1), a.2 y = 0) → g n y = 0 := by
  let S := {A : Finset (E × StrongDual ℝ E) // IsBiorthogonal A}
  have he (n : ℕ) (A : S) : ∃ B : S, A.val ⊆ B.val ∧
      z n ∈ Submodule.span ℝ (Prod.fst '' (B.val : Set (E × StrongDual ℝ E))) ∧
      ∀ y : E, (∀ a ∈ B.val, a.2 y = 0) → g n y = 0 := by
    obtain ⟨C, hc, hac, hz⟩ := A.property.exists_extension_vector (z n)
    obtain ⟨B, hb, hcb, hg⟩ := hc.exists_extension_functional (g n)
    exact ⟨⟨B, hb⟩, hac.trans hcb,
      Submodule.span_mono (image_mono (Finset.coe_subset.mpr hcb)) hz, hg⟩
  choose step hs using he
  let A : ℕ → S := Nat.rec (motive := fun _ ↦ S) ⟨∅, ⟨by simp, by simp⟩⟩ step
  exact ⟨fun n ↦ (A n).val, monotone_nat_of_le_succ (fun n ↦ (hs n (A n)).1),
    fun n ↦ (A n).property, fun n ↦ (hs n (A n)).2⟩

/-- Functionals of norm at most one which norm a dense subset form a total family. -/
theorem eq_zero_of_norming_on_dense {ι : Type*} {z : ι → E} (hd : DenseRange z)
    {g : ι → StrongDual ℝ E} (hg : ∀ i, ‖g i‖ ≤ 1) (he : ∀ i, g i (z i) = ‖z i‖)
    {x : E} (hx : ∀ i, g i x = 0) : x = 0 := by
  have hb : ∀ y ∈ range z, ‖y‖ ≤ ‖y - x‖ := by
    rintro _ ⟨i, rfl⟩
    have h := (g i).le_of_opNorm_le (hg i) (z i - x)
    simpa [map_sub, hx, he] using h
  simpa using le_on_closure hb (by fun_prop) (by fun_prop) (hd x)

/-- Every separable real normed space has a Markushevich basis. -/
theorem hasMarkushevichBasis_of_separable (E : Type u) [NormedAddCommGroup E]
    [NormedSpace ℝ E] [SeparableSpace E] : HasMarkushevichBasis E := by
  obtain ⟨z, hz⟩ := exists_dense_seq E
  choose g hg he using fun i ↦ exists_dual_vector'' ℝ (z i)
  obtain ⟨A, hm, hb, hA⟩ := exists_biorthogonal_chain z g
  let I := ⋃ n, (A n : Set (E × StrongDual ℝ E))
  let x (i : I) := i.val.1
  let f (i : I) := i.val.2
  refine ⟨I, x, f, fun i ↦ ?_, fun i j hij ↦ ?_, ?_, fun y hy ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp i.property
    exact (hb n).diag _ hn
  · obtain ⟨m, hi⟩ := mem_iUnion.mp i.property
    obtain ⟨n, hj⟩ := mem_iUnion.mp j.property
    exact (hb (max m n)).off _ (hm (le_max_left m n) hi) _ (hm (le_max_right m n) hj)
      (fun e ↦ hij (Subtype.ext e))
  · apply Dense.mono _ hz
    rintro _ ⟨n, rfl⟩
    refine Submodule.span_mono ?_ (hA n).1
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨⟨a, mem_iUnion.mpr ⟨n + 1, ha⟩⟩, rfl⟩
  · exact eq_zero_of_norming_on_dense hz hg he fun n ↦
      (hA n).2 y fun a ha ↦ hy ⟨a, mem_iUnion.mpr ⟨n + 1, ha⟩⟩

end TopologyByExample.Banach
