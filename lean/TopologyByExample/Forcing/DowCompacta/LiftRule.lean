/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Instructions
public import TopologyByExample.Forcing.QSetIteration.Lift

/-!
# The stage instructions in a larger model

The domains of both neighbourhood orders use only ground parameters
and finite subsets. The interpretation of the instructions is
unchanged after commuting an independent forcing with an initial
segment of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {W v B m d g Z R : ZFSet.{u}}

/-- An unchanged list of labels presents the same order. -/
theorem Rule.mono (h : Rule V W v B m d g Z R) (hs : V ⊆ U)
    (hw : W ∈ V) (hv : v ∈ V) (hB : B ∈ V) (hm : m ∈ V) (hd : d ∈ V)
    (hg : g ∈ V) (hz : Z ∈ V) : Rule U W v B m d g Z R := by
  have hh := square_mem hw hv hB hg hd
  have ht := targets_mem hd (apply_mem hv (apply_mem hm hd)) hz
  constructor
  · intro hb
    dsimp only [BlockRule, blockDomain]
    rw [finSubsetsIn_eq_of_subset hs hd,
      finSubsetsIn_eq_of_subset hs (blocks_mem (finSubsetsIn_mem hd) hh ht),
      finSubsetsIn_eq_of_subset hs (tags_mem hd)]
    exact h.1 hb
  intro hb
  dsimp only [ColourRule, colourDomain]
  rw [finSubsetsIn_eq_of_subset hs (triples_mem hd)]
  exact h.2 hb

variable {M : CTM.{u}} {T : ForcingPoset M.carrier} {J K : Set ZFSet.{u}}
  {b : Book M}

/-- Commuting the filters preserves the value of every name for a relation. -/
theorem commute_listed (hj : IsGeneric T J) {c : Book (M.extend T hj)}
    (h1 : aleph1In (M.extend T hj).carrier = aleph1In M.carrier)
    {ha : b.Index d} {ha' : c.Index d} (he : c.poset ha' = (b.poset ha).after hj)
    (hk : IsGeneric (c.poset ha') K) :
    ∃ hk' : IsGeneric (b.poset ha) K,
      (M.extend _ hk').carrier ⊆ ((M.extend _ hj).extend _ hk).carrier ∧
      genericSet (c.poset ha') K = genericSet (b.poset ha) K ∧
      ∀ F, c.listed ha' F K = b.listed ha F K := by
  obtain ⟨hk', ht, he'⟩ := Product.commute_eq hj he hk
  refine ⟨hk', ?_, ?_, fun F ↦ ?_⟩
  · rw [he']
    exact subset_genericExtension _ ht.one_mem
  · rw [he]
    rfl
  unfold Book.listed fsEvalRel
  rw [he, h1]
  rfl

end TopologyByExample.Forcing.DowCompacta
