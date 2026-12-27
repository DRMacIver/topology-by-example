/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerCoding
public import TopologyByExample.Spaces.GammaTowerPrediction
public import TopologyByExample.Spaces.GammaTowerEmbedding

/-!
# An obstruction to complete normality

Normality on the successor subspace would predict the next bit on
uncountably many branches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Tree.Coding

open Set Filter Function Order PsiPartitions


variable (D : Coding)

theorem earlier_red (i : OmegaOne) :
    ∀ᶠ n in atTop, D.path (succ i) n = true →
      before (D.path (succ i)) n ∈ D.coloured.inc i := by
  filter_upwards [D.exact (succ i) i, avoid_branch (D.path_ne_lt (lt_succ i)).symm]
    with n hi hj hn
  refine ⟨Or.inr ((D.mem_red _ n).mpr hn), ?_⟩
  rintro (hm | ⟨k, _, hk⟩)
  · exact (lt_succ i).asymm (hi.mp hm)
  exact hj ⟨k, hk⟩

theorem not_normal : ¬ NormalSpace D.coloured.increments.Space := by
  intro h
  let A := {i : OmegaOne | IsSuccLimit i}
  obtain ⟨Z, hz⟩ := D.coloured.increments.normalSpace_iff.mp h A
  apply no_prediction (D.path_injective.comp succ_strictMono.injective) Z
  intro i hi
  have hn : succ i ∉ A := fun h' ↦ (lt_irrefl _) (IsSuccLimit.succ_lt h' (lt_succ i))
  filter_upwards [D.earlier_red i, D.later_blue (lt_succ (succ i)),
    avoid_finite (D.path (succ i)) (hz.1 i hi), avoid_finite (D.path (succ i)) (hz.2 _ hn)]
    with n hr hb hp hq
  exact ⟨fun h' ↦ by_contra fun hn' ↦ hq ⟨hb hn', h'⟩,
    fun h' ↦ by_contra fun hn' ↦ hp ⟨hr h', hn'⟩⟩

theorem not_completelyNormal : ¬ CompletelyNormalSpace D.coloured.Space :=
  fun h ↦ D.not_normal (D.coloured.psi_normal h)

end TopologyByExample.GammaTowers.Tree.Coding
