/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Extension
public import TopologyByExample.Forcing.OrbitPair.Result
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.FreeHechler.Souslin

/-!
# A labelled tower with either value of the Souslin hypothesis

The models have an uncountable Q-set and tower number strictly below
both the bounding and splitting numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitUT

open TransitiveModel OrbitPair OrbitReserve UniverseProfile

/-- A labelled tower and a free set principle without Souslin trees. -/
theorem exists_labelled_noTree :
    ∃ N : CTM.{u}, (withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧ LabelledIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨_, _, _, _, _, _, h⟩ := OrbitTree.exists_start hd
  have hi := CoherentTree.prod_hasCCC_comm (pointPoset_prod_hasCCC (first_hasCCC h))
  obtain ⟨N, -, -, -, ht, hf, hp⟩ := OrbitReserve.extension hg h (empty_mem M.carrier)
    (pointPoset M.carrier) (fun _ _ hu ↦ ZFSet.mem_singleton.mp hu) hi
  have hf' := hf rfl
  obtain ⟨hc, h₂⟩ := hp true (by simp [hf'.not_existsBinarySouslinTreeIn])
  exact ⟨N, hc, h₂, hf', ht⟩

/-- A labelled tower with a Souslin tree preserved throughout the iteration. -/
theorem exists_labelled_tree :
    ∃ N : CTM.{u}, (withQSet false true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LabelledIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨_, _, _, _, _, _, S, h, hs, ht, hi⟩ := exists_start_pair hd
  have ha : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hne : zfNat.{u} 1 ≠ zfNat 0 := fun he ↦ (by decide : 1 ≠ 0) (zfNat_injective he)
  obtain ⟨N, hv, hw, hc, hl, -, hp⟩ := OrbitReserve.extension hg h ha
    (souslinTreePoset S hs ht) (fun he ↦ (hne he).elim) (hi (first h) rfl rfl)
  have hT : ExistsBinarySouslinTreeIn N.carrier :=
    ⟨_, hv hs, isBinarySouslinTreeIn_of_hasCCC hv hw hs ht hc⟩
  obtain ⟨hc', h₂⟩ := hp false (by simp [hT])
  exact ⟨N, hc', h₂, hl⟩

assert_standard_axioms exists_labelled_noTree
assert_standard_axioms exists_labelled_tree

end TopologyByExample.Forcing.OrbitUT
