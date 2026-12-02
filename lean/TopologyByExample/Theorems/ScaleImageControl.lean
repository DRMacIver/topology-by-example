/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPrefixes
public import Mathlib.Topology.Order.Compact

/-!
# Compact-core control of continuous scale images

For a Cantor subspace containing every finite-support sequence, continuity
on compact finite-support cores bounds an output coordinate whenever every
input has few true coordinates before a suitable common cutoff. This is the
finite-prefix control lemma used to prove the finite-power scale properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

variable {ι : Type*} [Finite ι] {A : Set (ℕ → Bool)}

/-- Forget the subspace membership of every coordinate in a tuple. -/
def tupleVal (x : ι → A) : ι → ℕ → Bool := fun i ↦ (x i).val

omit [Finite ι] in
/-- Coordinatewise subspace inclusion is a topological embedding. -/
theorem isEmbedding_tupleVal : IsEmbedding (tupleVal (ι := ι) (A := A)) :=
  IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal

/-- A compact core bounds a continuous natural-valued function near sparse finite prefixes. -/
theorem exists_sparse_prefix_bound (hA : finiteSupport ⊆ A)
    (Ψ : (ι → A) → ℕ) (hΨ : Continuous Ψ) (n : ℕ) :
    ∃ g : ℕ, ∀ x : ι → A,
      (∀ i, ((Finset.range g).filter fun k ↦ (x i).val k = true).card ≤ n) → Ψ x ≤ g := by
  classical
  let K : Set (ι → ℕ → Bool) := Set.univ.pi fun _ ↦ supportBound n
  have hK : IsCompact K := by
    simpa only [K, Set.pi, mem_univ, forall_true_left] using
      (isCompact_pi_infinite (fun _ : ι ↦ isCompact_supportBound n))
  have hKR : K ⊆ range (tupleVal (ι := ι) (A := A)) := by
    intro x hx
    exact ⟨fun i ↦ ⟨x i, hA (supportBound_subset_finiteSupport n (hx i (mem_univ i)))⟩, rfl⟩
  let L := tupleVal (ι := ι) (A := A) ⁻¹' K
  have hL : IsCompact L := isEmbedding_tupleVal.isInducing.isCompact_preimage' hK hKR
  obtain ⟨b, hb⟩ := (hL.image hΨ).bddAbove
  have ho : IsOpen {x : ι → A | Ψ x ≤ b} :=
    (isOpen_discrete {k : ℕ | k ≤ b}).preimage hΨ
  obtain ⟨U, hU, he⟩ := isEmbedding_tupleVal.isInducing.isOpen_iff.mp ho
  have hKU : K ⊆ U := by
    intro x hx
    obtain ⟨z, rfl⟩ := hKR hx
    have hz : z ∈ L := hx
    have hbound : Ψ z ≤ b := hb (mem_image_of_mem Ψ hz)
    exact (congrArg (fun S : Set (ι → A) ↦ z ∈ S) he).mpr hbound
  obtain ⟨m, hm⟩ := IsCompact.exists_uniform_prefix hK hU hKU
  refine ⟨max m b, ?_⟩
  intro x hx
  let y (i : ι) := truncate (x i).val (max m b)
  have hy : y ∈ K := fun i _ ↦ truncate_mem_supportBound (hx i)
  have hxy : tupleVal x ∈ prefixBox y m := by
    intro i k hk
    exact (truncate_apply_of_lt (x i).val (hk.trans_le (le_max_left _ _))).symm
  have hxU := hm y hy hxy
  have hbound : Ψ x ≤ b := (congrArg (fun S : Set (ι → A) ↦ x ∈ S) he).mp hxU
  exact hbound.trans (le_max_right _ _)

/-- Every continuous Baire-space-valued map has a common sequence of sparse-prefix bounds. -/
theorem exists_sparse_prefix_control (hA : finiteSupport ⊆ A)
    (Ψ : (ι → A) → ℕ → ℕ) (hΨ : Continuous Ψ) :
    ∃ g : ℕ → ℕ, ∀ x : ι → A, ∀ n,
      (∀ i, ((Finset.range (g n)).filter fun k ↦ (x i).val k = true).card ≤ n) →
      Ψ x n ≤ g n := by
  choose g hg using fun n ↦ exists_sparse_prefix_bound hA (fun x ↦ Ψ x n)
    ((continuous_apply n).comp hΨ) n
  exact ⟨g, fun x n ↦ hg n x⟩

end TopologyByExample.ScaleSets
