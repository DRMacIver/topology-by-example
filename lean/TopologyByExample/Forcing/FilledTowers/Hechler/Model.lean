/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FilledTowers.Profiles
import TopologyByExample.Forcing.FilledTowers.Hechler.Bits
import TopologyByExample.Forcing.HechlerSouslin.Model

/-!
# A nontrivial automorphism with a small splitting number and a large bounding number

Use a mixed tower with single bits and Hechler orders. The bits provide a small
splitting family, and every family of functions of size at most ℵ₁ is bounded by
a later Hechler real. The tree from the ground model survives throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u


namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile Hechler MixedTower

/-- **Cell 5 with a Souslin tree and no uncountable Q-set.** Both choices of
the power of the first uncountable cardinal allow a nontrivial automorphism. -/
theorem exists_nontrivialAutomorphism_hechler_tree (power : Bool) : ∃ N : CTM.{u},
    (withTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, hm⟩ := MixedTower.exists_ground.{u}
  obtain ⟨D, hdt, ok, hd⟩ := hm.code
  obtain ⟨A, ha⟩ := Hechler.exists_listing hm.ch
  obtain ⟨B, h⟩ := WithHechler.exists_book M ok hd ha
  have hc : MixedTower.Centred D B := by
    intro β hβ ht hg K hk
    by_cases ho : β ∈ aleph1In M.carrier
    · let P := fsStagePoset M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ) hg.1 hk
      exact ((h.coin β hβ ht ho K hk).centred P.le_mem
        omega_subset_aleph1In).isSigmaCentredIn rfl rfl
    obtain ⟨e, he, hc⟩ := h.always (hβ := hβ) ht ho K hk
    exact hc.isSigmaCentredIn rfl rfl he
  refine MixedTower.exists_profiles power true true hm hdt ok hd h.tower hc fun G hg ↦
    ⟨iff_of_true rfl (h.splitting hdt hg), iff_of_true rfl ?_⟩
  obtain ⟨X, hx, hs⟩ := Hechler.exists_eventuallySplits hm.ch
  refine (HechlerSouslin.not_bounding_and_not_meagreCovering M B.mem B.func hx hs ?_ hg).1
  intro γ hγ
  obtain ⟨δ, hδ, hγδ, hOδ⟩ : ∃ δ ∈ aleph2In M.carrier, γ ∈ insert δ δ ∧
      δ ∉ aleph1In M.carrier := by
    by_cases ho : γ ∈ aleph1In M.carrier
    · exact ⟨_, aleph1In_mem_aleph2In, ZFSet.mem_insert_of_mem _ ho, ZFSet.mem_irrefl _⟩
    exact ⟨_, hγ, ZFSet.mem_insert _ _, ho⟩
  have hi := isLimitOrdinal_aleph2In.2.2 δ hδ
  exact ⟨_, hi, hγδ, h.always (hβ := hi) (hdt ▸ insert_notMem_limitStages _)
    (fun h ↦ hOδ (isOrdinal_aleph1In.isTransitive _ h (ZFSet.mem_insert _ _)))⟩

assert_standard_axioms exists_nontrivialAutomorphism_hechler_tree

end TopologyByExample.Forcing
