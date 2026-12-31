/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalExtent.Bounds
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.HighLeverageImplications
import TopologyByExample.Theorems.SparseTwin013

/-!
# Countable extent in extremally disconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ExtremalExtent

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X] [T1Space X] [ExtremallyDisconnected X]

/-- If open subspaces are meta-Lindelöf, countable extent already
forces the countable chain condition. -/
theorem ccc (hml : ∀ O : Set X, IsOpen O → MetaLindelofSpace O)
    (he : ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D))
    (A : Set (Set X)) (ho : ∀ V ∈ A, IsOpen V ∧ V.Nonempty) (hd : A.PairwiseDisjoint id) :
    A.Countable := by
  by_contra hn
  obtain ⟨D, _, hc, hi, hk, _⟩ := cellular hml A ho hd hn
  exact hn (mk_le_aleph0_iff.mp
    (hk.symm.trans_le (mk_le_aleph0_iff.mpr (countableExtent_iff.mp he _ hc hi))))

/-- With complete normality the same hypotheses imply countable spread. -/
theorem countableSpread [CompletelyNormalSpace X]
    (hml : ∀ O : Set X, IsOpen O → MetaLindelofSpace O)
    (he : ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) : CountableSpread X := by
  refine ⟨fun D hd ↦ ?_⟩
  by_contra hn
  obtain ⟨E, _, hc, hi, hk⟩ := discrete hml hd hn
  exact hn (mk_le_aleph0_iff.mp
    (hk.symm.trans_le (mk_le_aleph0_iff.mpr (countableExtent_iff.mp he _ hc hi))))

/-- In the completely normal case, meta-Lindelöfness of the open
subspaces suffices for hereditary Lindelöfness. -/
theorem hereditarilyLindelof_of_meta [CompletelyNormalSpace X]
    (hml : ∀ O : Set X, IsOpen O → MetaLindelofSpace O)
    (he : ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) :
    HereditarilyLindelofSpace X := by
  have := countableSpread hml he
  refine HereditarilyLindelofSpace.of_forall_isOpen fun O ho ↦ ?_
  have := hml O ho
  have : CountableSpread O := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact isLindelof_iff_lindelofSpace.mpr HighLeverage.countableSpread_metaLindelof_implies_lindelof

/-- A hereditarily paracompact extremally disconnected T₁ space of
countable extent is hereditarily Lindelöf. -/
theorem hereditarilyLindelof [hp : HereditarilyParacompactSpace X]
    (he : ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) : HereditarilyLindelofSpace X := by
  apply hereditarilyLindelof_of_para _ he
  intro O _
  have := hp.out O
  exact para_of_paracompact

end TopologyByExample.ExtremalExtent
