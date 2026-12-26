/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PPIModel
public import TopologyByExample.OpenProblems.Resolved.TightModel.Assembly
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Constructible.Condensation

/-!
# Joint consistency of the principles for the partition induction

Start in the constructible model, choose a merging Souslin tree and
perform the countable support iteration with Mathias forcing and
the two kinds of tree names. One final branch gives both P₂₂ on
stationary domains and the small-space principle, together with all
the partition and cardinal arithmetic hypotheses. The space selection
step follows Dow and Tall, *Hereditarily normal manifolds*, §3.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics


open Forcing Forcing.TransitiveModel Forcing.CoherentTree Forcing.TightIteration

private theorem power_of_arithmetic {V : Set ZFSet.{0}} [TransitiveModel V]
    (hc : ContinuumEqAleph2In V) (hp : PowerAleph1EqContinuumIn V) :
    PowBound V :=
  hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2

private theorem power_after_branch {N : CTM.{0}} {T : ZFSet.{0}}
    (ht : T ∈ N.carrier) (hs : IsBinarySouslinTreeIn N.carrier T) {H : Set ZFSet.{0}}
    (hh : IsGeneric (b3SouslinTreePoset T ht hs) H)
    (hc : ContinuumEqAleph2In N.carrier) (hp : PowerAleph1EqContinuumIn N.carrier) :
    PowBound (N.extend _ hh).carrier := by
  have h := (souslinTree_powerAleph1EqContinuumIn_iff N ht hs hh).mpr hp
  refine hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem h ?_
  rw [souslinTree_powersetIn_omega_eq N ht hs hh,
    ccc_aleph2In_eq N _ (b3SouslinTreePoset_hasCCC T ht hs) hh]
  exact hc.2.in_larger_model (subset_genericExtension _ hh.one_mem)

/-- The same countable transitive model realizes every hypothesis. -/
theorem iteration_model : ∃ N : CTM.{0}, JointModel N := by
  obtain ⟨M, hl, hc, _, hd⟩ := exists_ctm_constructible.{0}
  obtain ⟨T, ht, hs, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hd
  have hm' : Merging T := merging_of_internal ht hs hm
  obtain ⟨I, hi⟩ := campaign hc hl ht hs
  let P := csIterPoset M I (ZFSet.mem_insert _ _)
  obtain ⟨G, hg, _⟩ := exists_generic M P P.one_mem_P
  obtain ⟨c, hb, hsplit, hc', hp, hD⟩ := hi G hg
  let N := M.extend P hg
  let Q := b3SouslinTreePoset T c.last c.souslin
  obtain ⟨H, hh, _⟩ := exists_generic N Q Q.one_mem_P
  exact ⟨_, joint_of_tree N c.last c.souslin hh hb hsplit hc' hp hD
    (c.p22 hm' (power_of_arithmetic hc' hp) hh)
    (c.smallPPI hm' hh (power_after_branch c.last c.souslin hh hc' hp))⟩

/-- The certificate for the square-free form of the topological implication. -/
def iterationConsistent : ConsistentWithZFC (TreeArithmetic ∧ Remainder) :=
  consistentOfJoint iteration_model

end TopologyByExample.TightReflection
