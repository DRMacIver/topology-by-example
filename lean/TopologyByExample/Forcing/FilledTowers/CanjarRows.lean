/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FilledTowers.Profiles
public import TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.FilledTowers.CanjarBook
import TopologyByExample.Forcing.FilledTowers.Unbounded
import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Cardinals.CountablePowers

/-!
# A nontrivial automorphism with a small bounding number and a large splitting number

The initial Cohen extension supplies labels for an unbounded family. At each
successor stage an ultrafilter order preserves unboundedness with labels and
adds an unsplit set. At the remaining stages the tower forcings preserve the
same property and together supply the automorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile CanjarQSet

/-- Adding `ℵ₁` Cohen reals supplies labels while preserving the starting assumptions. -/
theorem MixedTower.Ground.cohen {M : CTM.{u}} (h : MixedTower.Ground M)
    {G : Set ZFSet.{u}} (hg : IsGeneric (addOne M) G) : MixedTower.Ground (M.extend _ hg) := by
  have hc : HasCCC M.carrier (addOne M) := cohenPoset_hasCCC aleph1In_mem
  obtain ⟨T, ht, hs⟩ := h.tree
  refine ⟨?_, ⟨T, subset_genericExtension _ hg.one_mem ht,
    cohenPoset_preserves_binarySouslinTree M aleph1In_mem hg ht hs⟩,
    fun hp ↦ h.large (power_le_of_extension M _ hg (ccc_alephNatIn_eq M _ hc hg) hp)⟩
  rw [CHIn, ccc_aleph1In_eq M _ hc hg]
  exact ch_ccc_powerset_omega_bound M _ hc aleph1In_mem omega_subset_aleph1In
    (hasInjectionIn_funsIn_omega_aleph1_of_ch h.ch)
    (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hg

/-- **Cell 3 with a Souslin tree and no uncountable Q-set.** Both choices of
the power of the first uncountable cardinal allow a nontrivial automorphism. -/
theorem exists_nontrivialAutomorphism_canjar_tree (power : Bool) : ∃ N : CTM.{u},
    (withTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M₀, h₀⟩ := MixedTower.exists_ground.{u}
  obtain ⟨G, hg, -⟩ := exists_generic M₀ _ (addOne M₀).one_mem_P
  have he := cohenExtension hg
  have hm := h₀.cohen hg
  obtain ⟨A, ha, hu, T, ht, htf, hAT⟩ := exists_input_of_ch he hm.ch
  obtain ⟨D, hdt, ok, hd⟩ := hm.code
  obtain ⟨B, hT, hb⟩ := MixedTower.exists_canjar_book ha hm.ch ok
  obtain ⟨j, hj, hJ⟩ := he.join
  have hunb := MixedTower.unbounded_extend ok hd hT he.data he.index hj hJ he.zero_finite
    (fun _ ↦ he.exists_bound) (fun y _ _ hk ↦ he.sdiff_mem hk y) he.isCountableIn_questions
    ha.mem ha.inc (fun _ _ ↦ MixedTower.spined_starts ha.down)
    (fun β hβ hβT K hK ↦ .inr (.inr fun h ↦ ((hb β hβ hβT K hK).1 h).keep)) hu
  refine MixedTower.exists_profiles power false false hm hdt ok hd hT ?_ fun _ hG ↦ ?_
  · exact fun β hβ hβT _ K hK ↦ ((hb β hβ hβT K hK).1 (hunb _ (B.index_lt hβ) K hK)).stage
      |>.isSigmaCentredIn rfl rfl
  obtain ⟨hbd, hs⟩ := bounding_and_not_splitting he ht htf hAT hunb
    (fun γ hγ ↦ ⟨_, succ_mem_aleph2In hγ, ZFSet.mem_insert _ _,
      hb _ _ (hdt.symm ▸ MixedTower.insert_notMem_limitStages γ)⟩) hG
  exact ⟨iff_of_false Bool.false_ne_true hs, iff_of_false Bool.false_ne_true (not_not_intro hbd)⟩

assert_standard_axioms exists_nontrivialAutomorphism_canjar_tree

end TopologyByExample.Forcing
