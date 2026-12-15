/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import Mathlib.Analysis.Convex.Contractible

/-!
# A contractible metrizable space that is not Baire (TBE-OP-10874)

The finitely supported real sequences, with the topology of pointwise convergence inherited from
the countable product `ℕ → ℝ`, form a convex subset of a real topological vector space, hence a
contractible space, and a subspace of a metrizable space, hence metrizable. It is the countable
union of the closed sets of sequences vanishing from index `n` on, each of which has empty
interior: adding a small multiple of the `n`-th unit vector to one of its points leaves it while
staying arbitrarily close. Hence it is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10874

/-- The finitely supported real sequences, as a subset of `ℕ → ℝ`. -/
def finSupp : Set (ℕ → ℝ) := {f | ∃ N, ∀ m, N ≤ m → f m = 0}

/-- The witness space: finitely supported real sequences with the product topology. -/
abbrev Space : Type := finSupp

/-- The finitely supported sequences form a convex set. -/
theorem convexFinSupp : Convex ℝ finSupp := by
  rintro f ⟨N, hN⟩ g ⟨M, hM⟩ a b - - -
  refine ⟨max N M, fun m hm => ?_⟩
  simp [hN m (le_of_max_le_left hm), hM m (le_of_max_le_right hm)]

/-- The witness is contractible. -/
theorem contractible : ContractibleSpace Space :=
  convexFinSupp.contractibleSpace ⟨0, 0, fun _ _ => rfl⟩

/-- The sequences vanishing from index `n` on. -/
def tail (n : ℕ) : Set Space := {x | ∀ m, n ≤ m → (x : ℕ → ℝ) m = 0}

/-- Each `tail n` is closed. -/
theorem isClosedTail (n : ℕ) : IsClosed (tail n) := by
  have : tail n = ⋂ m, ⋂ (_ : n ≤ m), (fun x : Space => (x : ℕ → ℝ) m) ⁻¹' {0} := by
    ext x; simp [tail]
  rw [this]
  exact isClosed_iInter fun m => isClosed_iInter fun _ =>
    isClosed_singleton.preimage ((continuous_apply m).comp continuous_subtypeVal)

/-- Each `tail n` has empty interior. -/
theorem interiorTail (n : ℕ) : interior (tail n) = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  have hmem : ∀ k : ℕ, (x : ℕ → ℝ) + (1 / ((k : ℝ) + 1)) • Pi.single n 1 ∈ finSupp := by
    intro k
    obtain ⟨N, hN⟩ := x.property
    refine ⟨max N (n + 1), fun m hm => ?_⟩
    have hmn : m ≠ n := by omega
    simp [hN m (le_of_max_le_left hm), hmn]
  let g : ℕ → Space := fun k => ⟨_, hmem k⟩
  have hg : Tendsto g atTop (𝓝 x) := by
    rw [tendsto_subtype_rng]
    have h := (tendsto_const_nhds (x := (x : ℕ → ℝ))).add
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul_const (Pi.single n (1 : ℝ) : ℕ → ℝ))
    rw [zero_smul, add_zero] at h
    exact h
  obtain ⟨k, hk⟩ := (hg.eventually (mem_interior_iff_mem_nhds.1 hx)).exists
  have h1 := hk n le_rfl
  have h0 : (x : ℕ → ℝ) n = 0 := interior_subset hx n le_rfl
  simp only [g, Pi.add_apply, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one, h0,
    zero_add] at h1
  have : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
  linarith

/-- The witness is not a Baire space. -/
theorem notBaire : ¬ BaireSpace Space := by
  intro hB
  have hU : ⋃ n, tail n = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨N, hN⟩ := x.property
    exact mem_iUnion.2 ⟨N, hN⟩
  have : Nonempty Space := ⟨⟨0, 0, fun _ _ => rfl⟩⟩
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed isClosedTail hU
  rw [interiorTail n] at hn
  exact not_nonempty_empty hn

/-- TBE-OP-10874 has a positive answer: the finitely supported real sequences with the product
topology are contractible and metrizable but not Baire. -/
theorem curated100Frontier10874 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10874 :=
  ⟨Space, inferInstance, contractible, inferInstance, notBaire⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10874
