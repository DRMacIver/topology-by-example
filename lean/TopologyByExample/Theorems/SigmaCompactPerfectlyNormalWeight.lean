/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
public import Mathlib.Topology.Compactness.SigmaCompact
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Perfectly normal σ-compact spaces have weight at most `𝔠`

Let `X` be perfectly normal and σ-compact, covered by compact sets `K n`.

* `X` is hereditarily Lindelöf, being Lindelöf and perfectly normal.
* Each `K n` is a compact perfectly normal subspace, so it has a base `B n` of cardinality at
  most `𝔠`; being hereditarily Lindelöf as well, each of its open sets is the union of countably
  many members of `B n`.
* An open set `U` of `X` is determined by its traces on the `K n`, and each trace by a countable
  subset of `B n`. There are at most `𝔠 ^ ℵ₀ = 𝔠` such choices, so `X` has at most `𝔠` open
  sets, and the family of all open sets is a base of cardinality at most `𝔠`.

No separation axiom is used.

Main result:
`TopologyByExample.weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- A perfectly normal σ-compact space has a base of cardinality at most `𝔠`. -/
theorem weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace {X : Type}
    [TopologicalSpace X] [PerfectlyNormalSpace X] [SigmaCompactSpace X] :
    WeightAtMostContinuum X := by
  let K : ℕ → Set X := compactCovering X
  have hK : ∀ n, CompactSpace (K n) := fun n ↦
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
  have hW : ∀ n, WeightAtMostContinuum (K n) := fun n ↦
    weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  choose B hB hBc using fun n ↦ (hW n).out
  have hL : ∀ n, HereditarilyLindelofSpace (K n) := fun n ↦
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  -- each open set of `K n` is the union of countably many members of `B n`
  have hcode : ∀ (n : ℕ) (V : Set (K n)), ∃ t : Set (B n), t.Countable ∧
      (IsOpen V → V = ⋃ b ∈ t, b.val) := by
    intro n V
    by_cases hV : IsOpen V
    · let ι := {b : B n // b.val ⊆ V}
      obtain ⟨s, hs, hsU⟩ :=
        eq_open_union_countable (fun i : ι ↦ i.val.val) fun i ↦ (hB n).isOpen i.val.property
      refine ⟨Subtype.val '' s, hs.image _, fun _ ↦ ?_⟩
      have hV' : V = ⋃ i : ι, i.val.val := by
        refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun i ↦ i.property)
        obtain ⟨b, hbB, hxb, hbV⟩ := (hB n).exists_subset_of_mem_open hx hV
        exact mem_iUnion.mpr ⟨⟨⟨b, hbB⟩, hbV⟩, hxb⟩
      rw [biUnion_image, hsU]
      exact hV'
    · exact ⟨∅, countable_empty, fun h ↦ (hV h).elim⟩
  choose code hcodec hcodeV using hcode
  let Φ : {U : Set X // IsOpen U} → ∀ n, {t : Set (B n) // #t ≤ ℵ₀} := fun U n ↦
    ⟨code n (Subtype.val ⁻¹' U.val), (hcodec n _).le_aleph0⟩
  have hΦ : Function.Injective Φ := by
    intro U U' h
    have htr : ∀ n, (Subtype.val ⁻¹' U.val : Set (K n)) = Subtype.val ⁻¹' U'.val := by
      intro n
      have hn := congrArg Subtype.val (congrFun h n)
      rw [hcodeV n _ (U.property.preimage continuous_subtypeVal),
        hcodeV n _ (U'.property.preimage continuous_subtypeVal)]
      exact congrArg (fun t : Set (B n) ↦ ⋃ b ∈ t, b.val) hn
    apply Subtype.ext
    ext x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (iUnion_compactCovering X ▸ mem_univ x : x ∈ ⋃ n, K n)
    exact Set.ext_iff.mp (htr n) ⟨x, hn⟩
  have hbound : ∀ n, #{t : Set (B n) // #t ≤ ℵ₀} ≤ 𝔠 := fun n ↦
    (mk_bounded_set_le _ _).trans <| (power_le_power_right (max_le (hBc n)
      aleph0_le_continuum)).trans continuum_power_aleph0.le
  have hcard : #{U : Set X // IsOpen U} ≤ 𝔠 := by
    refine (mk_le_of_injective hΦ).trans ?_
    rw [mk_pi]
    refine (prod_le_prod _ _ hbound).trans ?_
    simp [continuum_power_aleph0]
  exact ⟨⟨{U | IsOpen U}, isTopologicalBasis_opens, hcard⟩⟩

end TopologyByExample
