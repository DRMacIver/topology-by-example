/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# Coding continuous functions by open sets

A sequence of parameters for an open universal can code the inverse
images of a countable base of the real line. On the subspace of valid
codes, the resulting evaluation map is jointly continuous.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Galway

open Opit2Ch57To70

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A subspace of the countable power of an open parameter space
parametrizes all real-valued continuous functions. -/
public theorem lift_continuous (h : HasOpenUniversal X Y) :
    ∃ A : Set (ℕ → Y), HasContinuousUniversal X A := by
  classical
  obtain ⟨U, hu, hU⟩ := h
  obtain ⟨D, hd⟩ := exists_seq_basis ℝ
  let A : Set (ℕ → Y) := {y | ∃ f : X → ℝ, ∀ n x, f x ∈ D n ↔ (y n, x) ∈ U}
  let F : A × X → ℝ := fun z ↦ Classical.choose z.1.property z.2
  have hf (y : A) (n : ℕ) (x : X) : F (y, x) ∈ D n ↔ (y.val n, x) ∈ U :=
    Classical.choose_spec y.property n x
  refine ⟨A, F, hd.continuous_iff.mpr ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    have he : F ⁻¹' D n = (fun z : A × X ↦ (z.1.val n, z.2)) ⁻¹' U := by
      ext z
      exact hf z.1 n z.2
    rw [he]
    exact hu.preimage (((continuous_apply n).comp
      (continuous_subtypeVal.comp continuous_fst)).prodMk continuous_snd)
  · intro f hfc
    choose y hy using fun n : ℕ ↦ hU (f ⁻¹' D n) ((hd.isOpen (mem_range_self n)).preimage hfc)
    have hc (n : ℕ) (x : X) : f x ∈ D n ↔ (y n, x) ∈ U :=
      (Set.ext_iff.mp (hy n) x).symm
    let a : A := ⟨y, f, hc⟩
    refine ⟨a, fun x ↦ ?_⟩
    by_contra hne
    obtain ⟨_, ⟨n, rfl⟩, hn, hs⟩ := hd.exists_subset_of_mem_open
      (show F (a, x) ∈ ({f x} : Set ℝ)ᶜ from hne) isOpen_compl_singleton
    exact hs ((hc n x).mpr ((hf a n x).mp hn)) rfl

/-- In particular, the zero set of the evaluation map is universal for zero sets. -/
public theorem lift_zero (h : HasOpenUniversal X Y) :
    ∃ A : Set (ℕ → Y), HasZeroSetUniversal X A := by
  obtain ⟨A, F, hf, hF⟩ := lift_continuous h
  refine ⟨A, {z | F z = 0}, ⟨⟨F, hf⟩, rfl⟩, ?_⟩
  rintro _ ⟨f, rfl⟩
  obtain ⟨a, ha⟩ := hF f f.continuous
  refine ⟨a, ?_⟩
  ext x
  change F (a, x) = 0 ↔ f x = 0
  rw [ha x]

end TopologyByExample.OpenProblems.Resolved.Galway
