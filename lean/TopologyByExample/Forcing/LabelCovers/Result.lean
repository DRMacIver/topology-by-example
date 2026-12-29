/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Properties
import TopologyByExample.Forcing.LabelCovers.Iteration
import TopologyByExample.Forcing.LabelCovers.Ground
import TopologyByExample.Forcing.LabelCovers.Free
import TopologyByExample.Forcing.LabelCovers.Step
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An extension with free sets for block relations and a covering algebra

Start with the algebra built under CH. At each stage use an order certified to preserve its
three tests. The resulting filter axiom gives an uncountable free set for each block relation.
The distinguished sets of the algebra still resist finite deletions, since that condition only
refers to finite sets of ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

theorem Algebra.mono {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {X B H : ZFSet.{u}} (h : Algebra V X B H) (hs : V ⊆ W) (ho : aleph1In W = aleph1In V) :
    Algebra W X B H := by
  refine ⟨h.top, h.sub, h.bot, h.union, h.diff, ho.symm ▸ h.func, ?_⟩
  rw [ho, finSubsetsIn_eq_of_subset hs aleph1In_mem]
  exact h.free

/-- The free-set property and the covering algebra hold simultaneously. -/
theorem exists_freeBlocksIn_labelsIn :
    ∃ N : CTM.{u}, FreeBlocksIn N.carrier ∧ LabelsIn N.carrier := by
  obtain ⟨M, -, hg, -, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨X, B, H, h, ha⟩ := exists_good_algebra (gchIn_implies_chIn hg)
  obtain ⟨φ, hφ⟩ := exists_test.{u}
  obtain ⟨T, ht, hh⟩ := exists_iteration
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) φ h
  obtain ⟨G, hG, -⟩ := exists_generic M (T.poset T.index_top) (T.poset T.index_top).one_mem_P
  have h' := ht.good hφ h _ T.index_top G hG
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M T.mem T.func _ T.index_top) hG
  exact ⟨M.extend _ hG, freeBlocksIn_of_filters (fun _ ↦ keeps h') (ht.filters hφ h hh hG),
    h'.labelsIn (ha.mono (subset_genericExtension _ hG.one_mem) h1)⟩

assert_standard_axioms exists_freeBlocksIn_labelsIn

end TopologyByExample.Forcing.LabelCovers
