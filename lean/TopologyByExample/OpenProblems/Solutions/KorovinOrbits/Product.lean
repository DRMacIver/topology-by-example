/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CompactnessVariants
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Subspaces of βℕ meeting only in ℕ have a non-pseudocompact product

If `X` and `Y` are subsets of `βℕ = Ultrafilter ℕ` containing the principal ultrafilters and
meeting only in them, then `X × Y` is not pseudocompact: the diagonal of `X × Y` is closed, and
it consists of the pairs `(n, n)`, each of which is isolated. This is the last step of Example 8
of C. Hernández, M. Tkachenko, *Three examples of pseudocompact quasitopological groups*,
Topology Appl. 153 (2006) 3615–3620, written out in our own words. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

/-- A principal ultrafilter is an isolated point of `βℕ`. -/
theorem isOpen_singleton_pure (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  have he : ({pure n} : Set (Ultrafilter ℕ)) = {u : Ultrafilter ℕ | {n} ∈ u} := by
    ext u
    simp only [mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    · intro hu
      exact (Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hu).elim
        fun m ⟨hm, h⟩ ↦ by rw [mem_singleton_iff.mp hm] at h; exact h
  rw [he]
  exact ultrafilter_isOpen_basic {n}

/-- Subspaces of `βℕ` containing `ℕ` and meeting only in `ℕ` have a non-pseudocompact
product. -/
theorem not_pseudocompactSpace_prod {X Y : Set (Ultrafilter ℕ)} (hX : range pure ⊆ X)
    (hY : range pure ⊆ Y) (hXY : X ∩ Y ⊆ range pure) : ¬PseudocompactSpace (X × Y) := by
  let Δ : Set (X × Y) := {z | z.1.val = z.2.val}
  have hc : IsClosed Δ :=
    isClosed_eq (continuous_subtypeVal.comp continuous_fst)
      (continuous_subtypeVal.comp continuous_snd)
  have hmem : ∀ z ∈ Δ, ∃ n : ℕ, z.1.val = pure n ∧ z.2.val = pure n := by
    intro z hz
    obtain ⟨n, hn⟩ := hXY ⟨z.1.property, hz ▸ z.2.property⟩
    exact ⟨n, hn.symm, hz ▸ hn.symm⟩
  let d : ℕ → X × Y := fun n ↦ (⟨pure n, hX ⟨n, rfl⟩⟩, ⟨pure n, hY ⟨n, rfl⟩⟩)
  have hd : Function.Injective d := fun m n h ↦
    Ultrafilter.pure_injective (congrArg (fun z : X × Y ↦ z.1.val) h)
  have hinf : Δ.Infinite := by
    refine infinite_of_injective_forall_mem hd fun n ↦ ?_
    rfl
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton hinf hc fun z hz ↦ ?_
  obtain ⟨n, h1, h2⟩ := hmem z hz
  have hz' : ({z} : Set (X × Y)) =
      (Subtype.val ⁻¹' {pure n}) ×ˢ (Subtype.val ⁻¹' {pure n}) := by
    ext w
    simp only [mem_singleton_iff, mem_prod, mem_preimage]
    constructor
    · rintro rfl
      exact ⟨h1, h2⟩
    · rintro ⟨hw1, hw2⟩
      exact Prod.ext (Subtype.ext (hw1.trans h1.symm)) (Subtype.ext (hw2.trans h2.symm))
  rw [hz']
  exact ((isOpen_singleton_pure n).preimage continuous_subtypeVal).prod
    ((isOpen_singleton_pure n).preimage continuous_subtypeVal)

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits
