/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.LipschitzComposition
public import TopologyByExample.Theorems.BanachCK.LipschitzRank
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Absorbing c₀ sums at finite rank

Over an infinite index set, a c₀ sum absorbs an additional c₀ sum
with nonempty indices of at most the original cardinality. This passes
to every homogeneously bi-Lipschitz equivalent space. In particular
C(K,E) is equivalent to all such c₀ sums of itself for compact Hausdorff
K of finite rank, with no separability or completeness assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Cardinal
open scoped ZeroAtInfty

namespace TopologyByExample

namespace Banach.HomogeneousBiLipschitzEquivalent

open BanachCK

variable {I J E F : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace J] [DiscreteTopology J] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A space modeled on c₀ is equivalent to a c₀ sum of itself whenever
the original index absorbs the new index. -/
theorem selfC0_of_prod (h : HomogeneousBiLipschitzEquivalent E C₀(J, F)) (e : (I × J) ≃ J) :
    HomogeneousBiLipschitzEquivalent C₀(I, E) E :=
  ((h.zeroAtInfty I).trans (of_equiv
    ((C0.curryEquiv (𝕜 := ℝ) (ι := I) (ι' := J) (E := F)).symm.trans
      (C0.reindex e)))).trans h.symm

/-- It suffices that the additional nonempty index set injects into the
original infinite one. -/
theorem selfC0_of_embedding [Infinite J] [Nonempty I]
    (h : HomogeneousBiLipschitzEquivalent E C₀(J, F)) (e : I ↪ J) :
    HomogeneousBiLipschitzEquivalent C₀(I, E) E := by
  obtain ⟨i⟩ := ‹Nonempty I›
  have he : #(J × J) = #J := by rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk J)]
  obtain ⟨a⟩ := Cardinal.eq.mp he
  have hf : Injective (fun p : I × J ↦ (e p.1, p.2)) :=
    fun _ _ h ↦ Prod.ext (e.injective (congrArg Prod.fst h)) (congrArg (@Prod.snd J J) h)
  have hg : Injective (fun j : J ↦ (i, j)) := fun _ _ h ↦ congrArg Prod.snd h
  obtain ⟨u, hu⟩ := Embedding.schroeder_bernstein (a.injective.comp hf) hg
  exact h.selfC0_of_prod (Equiv.ofBijective u hu)

end Banach.HomogeneousBiLipschitzEquivalent

namespace BanachCK

open Banach

variable (E K : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace K]
  [CompactSpace K] [T2Space K] [Infinite K] [FiniteCantorBendixsonRankSpace K]

/-- A space of vector-valued functions at finite rank absorbs a c₀ sum
indexed by any nonempty set of cardinality at most that of its domain. -/
theorem homogeneous_selfC0_of_finiteRank {I : Type*} [TopologicalSpace I] [DiscreteTopology I]
    [Nonempty I] (e : I ↪ K) : HomogeneousBiLipschitzEquivalent C₀(I, C(K, E)) C(K, E) := by
  have : Infinite (WithDiscreteTopology K) :=
    Infinite.of_injective _ (WithTopology.equiv K ⊥).symm.injective
  exact (homogeneous_c0_of_finiteRank E K).selfC0_of_embedding
    (e.trans (WithTopology.equiv K ⊥).symm.toEmbedding)

/-- In particular, every such space absorbs a countable c₀ sum. -/
theorem homogeneous_selfC0_nat_of_finiteRank :
    HomogeneousBiLipschitzEquivalent C₀(ℕ, C(K, E)) C(K, E) :=
  homogeneous_selfC0_of_finiteRank E K (Infinite.natEmbedding K)

end BanachCK

end TopologyByExample
