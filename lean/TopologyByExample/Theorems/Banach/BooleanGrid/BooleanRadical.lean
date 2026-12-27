/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanWord
public import TopologyByExample.Theorems.Banach.BooleanGrid.WordLimits
public import Mathlib.Analysis.Normed.Group.Uniform

/-!
# A nonzero element killed by every reflexive representation

The marker and the identity in the countable Boolean grid group can
be approximated by permutations of the same commuting array. Therefore
every strongly continuous linear isometric representation on a reflexive
space identifies them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Multiplicative Metric Topology
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.BooleanGrid

/-- All increasing evaluations of the two permutations simultaneously
approximate the marker and the identity. -/
theorem hasPermutedWords_marker : HasPermutedWords (ofAdd marker) 1 := by
  intro U hU W hW
  obtain ⟨ε, hε, hu⟩ := Metric.mem_nhds_iff.mp (show ofAdd ⁻¹' U ∈ 𝓝 marker from hU)
  obtain ⟨δ, hδ, hw⟩ := Metric.mem_nhds_iff.mp (show ofAdd ⁻¹' W ∈ 𝓝 (0 : Carrier) from hW)
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (lt_min hε hδ)
  have hc : ((m + 1 : ℕ) : ℝ)⁻¹ < min ε δ := by
    simpa only [Nat.cast_add, Nat.cast_one, one_div] using hm
  refine ⟨letter m, fun _ _ _ _ ↦ Commute.all .., rows m, (rows m).reverse,
    (List.reverse_perm _).symm, ?_, ?_⟩
  · intro ns hn hp
    exact hu (mem_ball.mpr ((dist_word_marker hn hp).trans_lt (lt_min_iff.mp hc).1))
  · intro ns _ hp
    exact hw (mem_ball.mpr ((dist_reverse_word_zero m hp).trans_lt (lt_min_iff.mp hc).2))

/-- Every reflexive action fixes the marker in its kernel. -/
theorem act_marker {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (hV : IsReflexive V)
    (π : StrongLinearAction (Multiplicative Carrier) V) : π.act (ofAdd marker) = π.act 1 :=
  hasPermutedWords_marker.act_eq hV π

/-- The countable metrizable Boolean grid group has no injective strongly
continuous isometric representation on a reflexive space. -/
theorem not_injective {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (hV : IsReflexive V)
    (π : StrongLinearAction (Multiplicative Carrier) V) :
    ¬ Function.Injective (fun g v ↦ π.act g v) :=
  fun hi ↦ marker_ne_zero (ofAdd.injective (hi (funext fun v ↦
    DFunLike.congr_fun (act_marker hV π) v)))

end TopologyByExample.Banach.BooleanGrid
