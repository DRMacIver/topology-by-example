/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorSupport

/-!
# Uniform finite prefixes around compact sets

Finite products of Cantor spaces have a basis obtained by fixing a common
finite prefix in every coordinate. Compactness makes this depth uniform
around any compact subset of an open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

variable {ι : Type*} [Finite ι]

/-- A common-depth prefix neighbourhood in a finite power of Cantor space. -/
def prefixBox (x : ι → ℕ → Bool) (n : ℕ) : Set (ι → ℕ → Bool) :=
  {y | ∀ i, ∀ k < n, y i k = x i k}

/-- Common-prefix neighbourhoods are open. -/
theorem isOpen_prefixBox (x : ι → ℕ → Bool) (n : ℕ) : IsOpen (prefixBox x n) := by
  have he : prefixBox x n = ⋂ i, (fun y : ι → ℕ → Bool ↦ y i) ⁻¹'
      PiNat.cylinder (x i) n := by
    ext y
    simp only [prefixBox, mem_ofPred_eq, mem_iInter, mem_preimage]
    rfl
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦
    (PiNat.isOpen_cylinder (fun _ ↦ Bool) (x i) n).preimage (continuous_apply i)

/-- Every open neighbourhood in a finite Cantor power contains a common-prefix neighbourhood. -/
theorem exists_prefixBox_subset {x : ι → ℕ → Bool} {U : Set (ι → ℕ → Bool)}
    (hU : IsOpen U) (hx : x ∈ U) : ∃ n, prefixBox x n ⊆ U := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨V, hV, hVU⟩ := isOpen_pi_iff'.mp hU x hx
  have hi (i : ι) : ∃ n, PiNat.cylinder (x i) n ⊆ V i := by
    obtain ⟨_, ⟨z, n, rfl⟩, hxz, hzV⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open
        (hV i).2 (hV i).1
    refine ⟨n, fun y hy ↦ hzV ?_⟩
    intro k hk
    exact (hy k hk).trans (hxz k hk)
  choose N hN using hi
  refine ⟨Finset.univ.sup N, ?_⟩
  intro y hy
  apply hVU
  intro i _
  apply hN i
  intro k hk
  exact hy i k (hk.trans_le (Finset.le_sup (Finset.mem_univ i)))

/-- A compact set in an open set has one prefix depth which works at every point. -/
theorem IsCompact.exists_uniform_prefix {K U : Set (ι → ℕ → Bool)}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ n, ∀ x ∈ K, prefixBox x n ⊆ U := by
  classical
  choose N hN using fun x : K ↦ exists_prefixBox_subset hU (hKU x.property)
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun x : K ↦ prefixBox x.val (N x))
    (fun x ↦ isOpen_prefixBox x.val _) (by
      intro x hx
      exact mem_iUnion.mpr ⟨⟨x, hx⟩, fun _ _ _ ↦ rfl⟩)
  refine ⟨F.sup N, ?_⟩
  intro x hx y hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hF hx)
  apply hN z
  intro i k hk
  exact (hy i k (hk.trans_le (Finset.le_sup hz))).trans (hxz i k hk)

end TopologyByExample.ScaleSets
