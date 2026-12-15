/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.RectangleIVT

/-!
# Finitely supported real sequences (TBE-OP-10617)

The real sequences that vanish from some index on form a linear subspace `X` of the product
`ℝ^ℕ`. With the subspace topology, `X` is metrizable (a subspace of a countable product of
metrizable spaces) and is a real topological vector space, hence contractible and so simply
connected. It is the union of the closed sets `Vₙ` of sequences vanishing from index `n` on, and
each `Vₙ` has empty interior: from any of its points one can move a little in the direction of the
`n`-th unit vector and leave `Vₙ`. So `X` is not a Baire space, and TBE-OP-10617 holds.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10617

/-- The real sequences that vanish from some index on. -/
def finSupp : Submodule ℝ (ℕ → ℝ) where
  carrier := {f | ∃ N : ℕ, ∀ i, N ≤ i → f i = 0}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro f g ⟨M, hM⟩ ⟨N, hN⟩
    refine ⟨max M N, fun i hi ↦ ?_⟩
    simp [hM i ((le_max_left _ _).trans hi), hN i ((le_max_right _ _).trans hi)]
  smul_mem' := by
    rintro c f ⟨N, hN⟩
    exact ⟨N, fun i hi ↦ by simp [hN i hi]⟩

/-- The `n`-th unit vector lies in `finSupp`. -/
theorem single_mem (n : ℕ) : (Pi.single n 1 : ℕ → ℝ) ∈ finSupp :=
  ⟨n + 1, fun i hi ↦ Pi.single_eq_of_ne (by omega) _⟩

/-- The sequences of `finSupp` vanishing from index `n` on. -/
def layer (n : ℕ) : Set finSupp := {f | ∀ i, n ≤ i → (f : ℕ → ℝ) i = 0}

/-- Each layer is closed. -/
theorem isClosed_layer (n : ℕ) : IsClosed (layer n) := by
  have : layer n = ⋂ i ∈ Ici n, {f : finSupp | (f : ℕ → ℝ) i = 0} := by
    ext f; simp [layer]
  rw [this]
  exact isClosed_biInter fun i _ ↦
    isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const

/-- Each layer has empty interior. -/
theorem interior_layer (n : ℕ) : interior (layer n) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun g hg ↦ ?_
  set e : finSupp := ⟨Pi.single n 1, single_mem n⟩
  have hcont : Continuous fun t : ℝ ↦ g + t • e := by fun_prop
  have hmem : interior (layer n) ∈ 𝓝 (g + (0 : ℝ) • e) := by
    rw [zero_smul, add_zero]; exact isOpen_interior.mem_nhds hg
  have hev : ∀ᶠ t : ℝ in 𝓝[≠] 0, g + t • e ∈ interior (layer n) :=
    nhdsWithin_le_nhds (hcont.continuousAt.preimage_mem_nhds hmem)
  obtain ⟨t, ht, ht0⟩ := (hev.and self_mem_nhdsWithin).exists
  have h1 := interior_subset ht n le_rfl
  have h2 := (interior_subset hg : g ∈ layer n) n le_rfl
  simp only [Submodule.coe_add, Submodule.coe_smul, Pi.add_apply, Pi.smul_apply, e,
    Pi.single_eq_same, smul_eq_mul, mul_one, h2, zero_add] at h1
  exact ht0 h1

/-- The layers cover `finSupp`. -/
theorem iUnion_layer : ⋃ n, layer n = univ :=
  eq_univ_of_forall fun f ↦ mem_iUnion.2 f.property

/-- `finSupp` is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace finSupp := by
  intro _
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed isClosed_layer iUnion_layer
  simp [interior_layer] at hn

/-- TBE-OP-10617 holds: there is a metrizable, simply connected space that is not Baire. -/
theorem curated100Frontier10617 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10617 :=
  ⟨finSupp, inferInstance, Topology.IsEmbedding.subtypeVal.metrizableSpace, inferInstance,
    not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10617
