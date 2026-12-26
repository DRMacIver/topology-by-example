/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SpaceAction
public import TopologyByExample.OpenProblems.Resolved.TightModel.LadderSize

/-!
# Answering the stationary ideal request

In the branch extension every bounded initial segment of the
stationary set of recorded ordinals is covered modulo finite sets
by one of the columns selected on that branch.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


open TreePromises TreeTrace IdealRead

variable {x T a t h g : ZFSet.{u}} {ψ : ZFFormula} {H : Set ZFSet.{u}}

/-- A column of bits for an old countable set. -/
def Column (x T Ω a A : ZFSet.{u}) :=
  ∀ i ∈ Ω, bit x a i T ↔ i ∈ A

/-- Correctness of the guessed table for a stationary ideal name. -/
structure IdealGuess (D : Data V) (x : ZFSet.{u}) : Prop where
  /-- The argument is internal. -/
  mem : x ∈ V
  /-- Tree tag. -/
  tag : Marked x D.T
  /-- Ideal mode. -/
  mode : flag x
  /-- Domain labels. -/
  domain : ∀ i ∈ aleph1In V, ∀ t ∈ D.T, bit x ∅ i t ↔ ZFSet.pair t i ∈ D.X
  /-- Every assigned column represents an ideal label. -/
  sound : ∀ a, ∀ t ∈ D.T, bit x a (aleph1In V) t →
    ∃ A ∈ pool V, ZFSet.pair t A ∈ D.Y ∧ Column x D.T (aleph1In V) a A
  /-- Every ideal label can be found in an assigned column. -/
  complete : ∀ A ∈ pool V, ∀ t ∈ D.T, ZFSet.pair t A ∈ D.Y →
    ∃ a ∈ V, bit x a (aleph1In V) t ∧ Column x D.T (aleph1In V) a A

namespace IdealGuess

variable {E : Data M.carrier}

/-- The concrete order and its selected stationary set give the required effect. -/
theorem realizes (d : IdealGuess E x) (hv : E.Valid) (u : Schedule E f g C)
    (hg : IsGeneric u.ladder.poset G)
    (hh : IsGeneric (b3SouslinTreePoset E.T (u.ladder.tree_mem hg)
      (u.ladder.souslin_extension hg)) H) :
    Positive ((M.extend _ hg).extend _ hh).carrier (genericSet
      (b3SouslinTreePoset E.T (u.ladder.tree_mem hg) (u.ladder.souslin_extension hg)) H) x E.T := by
  let N := M.extend _ hg
  let W := N.extend _ hh
  have hn : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  have hw : N.carrier ⊆ W.carrier := subset_genericExtension _ hh.one_mem
  have hω : aleph1In W.carrier = aleph1In M.carrier :=
    (souslinTree_aleph1In_eq N _ _ hh).trans (proper_preserves_aleph1 M _ u.ladder.proper hg)
  have he := u.ladder.stationary hg (u.thick hv) (u.rich hv) hh
  have hm := trace_mem hh (W := W.carrier) (hw (hn aleph1In_mem))
    (hw (u.ladder.recorded_mem hg)) (genericSet_mem_genericExtension _ hh.toIsFilter)
  refine ⟨_, hm, he, fun i hi ↦ ?_, fun δ hδ ↦ ?_⟩
  · obtain ⟨hi, t, ht, h⟩ := mem_trace.mp hi
    exact ⟨t, (mem_genericSet hh.subset).mpr ht,
      (d.domain i hi t (hh.subset ht)).mpr (u.ladder.mem_recorded.mp h).1⟩
  change δ ∈ aleph1In W.carrier at hδ
  rw [hω] at hδ
  obtain ⟨s, hs, hcov⟩ := u.ladder.initial hg hh hδ
  have hh' : IsGeneric E.treePoset H := restrict_generic hn E.tree E.souslin hh
  obtain ⟨hb, t, ht, hy⟩ := mem_trace.mp (u.on_branch hh' hs)
  obtain ⟨a, ha, hbit, hc⟩ := d.complete _ hb t (hh.subset ht) hy
  obtain ⟨F, hf, hfin, hm'⟩ := CohenSymmetry.realise_finite (M := W.carrier) hcov
    (fun _ h ↦ trans hm (ZFSet.mem_inter.mp h.1).1)
  refine ⟨a, hw (hn ha), ⟨t, (mem_genericSet hh.subset).mpr ht, ?_⟩,
    F, hf, hfin, fun i hi hid hif ↦ (hc i (mem_trace.mp hi).1).mpr ?_⟩
  · change bit x a (aleph1In W.carrier) t
    rwa [hω]
  by_contra h
  exact hif ((hm' i).mpr ⟨ZFSet.mem_inter.mpr ⟨hi, hid⟩, h⟩)

/-- A valid ideal guess obliges the iteration to act. -/
theorem available (d : IdealGuess E x) (hc : CHIn M.carrier) (hb : PowBound M.carrier)
    (hv : E.Valid) (hψ : Interprets.{u} ψ Effect) : Available M ψ x := by
  obtain ⟨f, g, h⟩ := E.choose_all hv hc
  obtain ⟨C, hC, hcl, hz, hcut⟩ := E.sync h
  let u : Schedule E f g C := ⟨h, hC, hcl, hz, hcut⟩
  refine ⟨u.ladder.poset, rfl, u.ladder.pic, LadderSize.bound _ hb, fun G hg ↦ ?_⟩
  have hn : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine (action_iff _ hψ (hn E.tree) (hn d.mem) d.tag).mpr
    ⟨u.ladder.souslin_extension hg, fun H hh ↦ ?_⟩
  exact effect_of d.tag (fun _ ↦ d.realizes hv u hg hh) fun h ↦ (h d.mode).elim

end IdealGuess

end TopologyByExample.Forcing.TightIteration
