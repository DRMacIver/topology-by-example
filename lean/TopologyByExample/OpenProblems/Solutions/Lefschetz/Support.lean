/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Basic

/-!
# Finite support for maps of singular chains

We will approximate a self-map by a chain operator whose values in
each degree are supported on a common finite set of singular simplices.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {A B C X : Type*} [TopologicalSpace X] {n : ℕ}

/-- The basis vector indexed by a simplex or another label. -/
def vec (a : A) : A →₀ ℚ := Finsupp.single a 1

theorem expand (c : A →₀ ℚ) : c = ∑ i ∈ c.support, c i • vec i := by
  simp only [vec, Finsupp.smul_single, smul_eq_mul, mul_one]
  exact (Finsupp.sum_single c).symm

/-- A nonzero coefficient in the image must come from some basis vector
in the support of the input. -/
theorem mem_image_support (L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)) {c : A →₀ ℚ}
    {b : B} (hb : b ∈ (L c).support) : ∃ a ∈ c.support, b ∈ (L (vec a)).support := by
  classical
  by_contra! h
  have he := expand c
  apply Finsupp.mem_support_iff.mp hb
  rw [he, map_sum, Finsupp.finsetSum_apply]
  exact Finset.sum_eq_zero fun i hi ↦ by
    rw [map_smul, Finsupp.smul_apply, Finsupp.notMem_support_iff.mp (h i hi), smul_zero]

/-- Finite support uniformly over all inputs. -/
def FiniteOutput (L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)) : Prop :=
  ∃ t : Finset B, ∀ x, (L x).support ⊆ t

theorem finiteOutput_of_columns (L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)) (s : Finset B)
    (h : ∀ a, (L (vec a)).support ⊆ s) : FiniteOutput L := by
  refine ⟨s, fun x b hb ↦ ?_⟩
  obtain ⟨a, _, ha⟩ := mem_image_support L hb
  exact h a ha

theorem FiniteOutput.post {L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)} (h : FiniteOutput L)
    (M : (B →₀ ℚ) →ₗ[ℚ] (C →₀ ℚ)) : FiniteOutput (M.comp L) := by
  classical
  obtain ⟨t, ht⟩ := h
  refine ⟨t.biUnion fun b ↦ (M (vec b)).support, fun x i hi ↦ ?_⟩
  obtain ⟨b, hb, hu⟩ := mem_image_support M (c := L x) hi
  exact Finset.mem_biUnion.mpr ⟨b, ht _ hb, hu⟩

theorem FiniteOutput.pre {L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)} (h : FiniteOutput L)
    (M : (C →₀ ℚ) →ₗ[ℚ] (A →₀ ℚ)) : FiniteOutput (L.comp M) := by
  obtain ⟨t, ht⟩ := h
  exact ⟨t, fun x ↦ ht (M x)⟩

/-- A column-by-column choice among finitely many operators preserves the bound. -/
theorem finiteOutput_choice {ι : Type*} [Finite ι] (L : ι → (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ))
    (h : ∀ i, FiniteOutput (L i)) (M : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ))
    (hm : ∀ a, ∃ i, M (vec a) = L i (vec a)) : FiniteOutput M := by
  classical
  let := Fintype.ofFinite ι
  choose t ht using h
  apply finiteOutput_of_columns M (Finset.univ.biUnion t)
  intro a b hb
  obtain ⟨i, hi⟩ := hm a
  rw [hi] at hb
  exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, ht i _ hb⟩

theorem Supported.mono {U W : Set X} {c : Ch X n} (h : Supported U c) (hw : U ⊆ W) :
    Supported W c := fun s hs ↦ (h s hs).trans hw

/-- Every simplex in a boundary is a face of a simplex in the chain. -/
theorem mem_boundary {c : Ch X (n + 1)} {t : Simplex X n} (ht : t ∈ (bd X n c).support) :
    ∃ s ∈ c.support, ∃ i : Fin (n + 2), s.comp (stdFaceMap i) = t := by
  obtain ⟨s, hs, h⟩ := mem_image_support _ ht
  refine ⟨s, hs, ?_⟩
  classical
  by_contra! he
  apply Finsupp.mem_support_iff.mp h
  rw [vec, bd, concreteBoundary_single, Finsupp.finsetSum_apply]
  exact Finset.sum_eq_zero fun i _ ↦ by
    rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne (he i).symm, smul_zero]

theorem face_support {s : Simplex X (n + 1)} {t : Simplex X n}
    (ht : t ∈ (bd X n (vec s)).support) : ∃ i : Fin (n + 2), s.comp (stdFaceMap i) = t := by
  obtain ⟨u, hu, h⟩ := mem_boundary ht
  have : u = s := by simpa [vec] using hu
  exact this ▸ h

theorem Supported.boundary {U : Set X} {c : Ch X (n + 1)} (h : Supported U c) :
    Supported U (bd X n c) := by
  intro t ht
  obtain ⟨s, hs, i, rfl⟩ := mem_boundary ht
  exact fun _ ⟨x, hx⟩ ↦ h _ hs ⟨stdFaceMap i x, hx⟩

/-- Two linear maps that agree on the columns occurring in a chain agree on the chain. -/
theorem eq_on_support {V : Type*} [AddCommGroup V] [Module ℚ V]
    (L M : (A →₀ ℚ) →ₗ[ℚ] V) {c : A →₀ ℚ}
    (h : ∀ a ∈ c.support, L (vec a) = M (vec a)) : L c = M c := by
  have he := expand c
  rw [he, map_sum, map_sum]
  exact Finset.sum_congr rfl fun i hi ↦ by rw [map_smul, map_smul, h i hi]

end TopologyByExample.Lefschetz
