/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Answers
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Separation.GDelta

/-!
# Zero-dimensional ccc Corson compacta with nonparacompact subspaces

The countably many compact levels have dense union, so the countable chain
condition passes to the compactification. The point at infinity is not a
countable intersection of open sets since its complement is not σ-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology OnePoint TopologicalSpace

namespace TopologyByExample.GruenhageKoszmider

variable {A : Type} {G : System A}

/-- The separating family gives a clopen basis by compactness. -/
theorem zeroDimensional (G : System A) : ZeroDimensionalSpace (OnePoint (Space G)) := by
  have : TotallySeparatedSpace (OnePoint (Space G)) := by
    refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y h ↦ ?_
    by_contra h'
    refine h (clopens_separate x y fun i ↦ ⟨fun hx ↦ ?_, fun hy ↦ ?_⟩)
    · by_contra hy
      exact h' ⟨_, clopens_isClopen i, hx, hy⟩
    · by_contra hx
      exact h' ⟨_, (clopens_isClopen i).compl, hx, fun hc ↦ hc hy⟩
  infer_instance

/-- The open part would be σ-compact if the compactification were first countable. -/
theorem not_firstCountable (G : System A) [Uncountable A] :
    ¬ FirstCountableTopology (OnePoint (Space G)) := by
  intro hf
  have : SigmaCompactSpace (Space G) := by
    rw [← isSigmaCompact_univ_iff, isOpenEmbedding_coe.isEmbedding.isSigmaCompact_iff,
      image_univ, ← compl_infty]
    obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.1 (IsGδ.singleton (∞ : OnePoint (Space G)))
    rw [he, compl_iInter]
    exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (hu n).isClosed_compl.isCompact
  exact Space.not_paracompact (G := G) inferInstance

/-- Disjoint families of open sets are detected on countably many compact levels. -/
theorem ccc_open (hL : ∀ n, HereditarilyLindelofSpace (G.L n).Pt) :
    ∀ S : Set (Set (Space G)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  have h (n : ℕ) := countable_setOf_preimage_nonempty_of_ccc (Space.node_cont (G := G) n)
    countableChainCondition_of_hereditarilyLindelofSpace (fun s hs ↦ (ho s hs).1) hd
  refine (countable_iUnion h).mono fun s hs ↦ ?_
  obtain ⟨hsO, (a | ⟨n, x⟩), hx⟩ := ho s hs
  · obtain ⟨k, hk⟩ := (Space.isOpen_iff.1 hsO).2 a hx
    obtain ⟨n, hn, hna⟩ := G.unbounded a k
    obtain ⟨y, hy⟩ := G.nonempty a n hna
    exact mem_iUnion.2 ⟨n, hs, y, hk (show Space.node n y ∈ Space.tail G a k from
      ⟨hn, hna, hy⟩)⟩
  · exact mem_iUnion.2 ⟨n, hs, x, hx⟩

end TopologyByExample.GruenhageKoszmider

namespace TopologyByExample.OpenProblems.Resolved.CorsonAnswers

open GruenhageKoszmider CompactProfiles

/-- Model 7a gives a zero-dimensional ccc completely normal Corson compactum which
is neither first countable nor hereditarily paracompact. -/
theorem exists_ccc (h : Model) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ ¬ FirstCountableTopology X ∧ ¬ HereditarilyParacompactSpace X ∧
      CompletelyNormalSpace X ∧ ZeroDimensionalSpace X ∧ CorsonCompactSpace X := by
  obtain ⟨G, hL, hc, -⟩ := exists_system h.1 h.2.1 h.2.2.1
  exact ⟨OnePoint (Space G), inferInstance, inferInstance, inferInstance,
    ccc_onePoint_iff.2 (ccc_open hL), not_firstCountable G, not_hereditarilyParacompact G,
    completelyNormal G, zeroDimensional G, corson G hc⟩

/-- The ccc profile TBE-OP-5907 holds under the hypotheses of Model 7a. -/
theorem op5907 (h : Model) : CompactProfile0011001011111100010010000010 := by
  obtain ⟨X, t, hc, ht, hccc, hf, -, hn, hz, hco⟩ := exists_ccc h
  exact ⟨X, t, hc, ht, hccc, hf, hn, hz, hco⟩

end TopologyByExample.OpenProblems.Resolved.CorsonAnswers
