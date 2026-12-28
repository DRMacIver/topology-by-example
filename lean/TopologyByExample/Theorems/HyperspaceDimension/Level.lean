/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0932
import Mathlib.Tactic.TypeStar

/-!
# A Whitney level below the continua crossing a closed pair

A sufficiently low positive level partitions a nondegenerate hereditarily indecomposable
metric continuum into nondegenerate subcontinua. Every continuum meeting both members of
the prescribed pair contains a whole member of this partition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

open TopologyByExample.OpenProblems.Solutions.TbeOp0932

variable {Y : Type*} [TopologicalSpace Y]

/-- A continuously varying decomposition, fine enough for the given pair. -/
structure Level (C D : Set Y) where
  /-- The decomposition element through each point. -/
  q : C(Y, NonemptyCompacts Y)
  through : ∀ y, y ∈ q y
  connected : ∀ y, IsConnected (q y : Set Y)
  large : ∀ y, ¬ (q y : Set Y).Subsingleton
  constant : ∀ y z, z ∈ q y → q z = q y
  cross : ∀ K : Set Y, IsCompact K → IsConnected K → (K ∩ C).Nonempty → (K ∩ D).Nonempty →
    ∃ y, (q y : Set Y) ⊆ K

section Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X] [Nontrivial X] {C D : Set X}

/-- Uniform positive lower bound for the Whitney values on the crossing compacta and
on the top element, including the case when one side of the pair is empty. -/
theorem low_value {w : NonemptyCompacts X → ℝ} (hw : Continuous w) (hm : StrictMono w)
    (hz : ∀ x : X, w {x} = 0) (hc : IsClosed C) (hd : IsClosed D) (he : Disjoint C D) :
    ∃ t, 0 < t ∧ t < w ⊤ ∧ ∀ K : NonemptyCompacts X, ((K : Set X) ∩ C).Nonempty →
      ((K : Set X) ∩ D).Nonempty → t < w K := by
  let G := insert ⊤ ({K : NonemptyCompacts X | ((K : Set X) ∩ C).Nonempty} ∩
    {K : NonemptyCompacts X | ((K : Set X) ∩ D).Nonempty})
  have hG : IsClosed G := by
    rw [show G = _ from insert_eq _ _]
    exact isClosed_singleton.union ((NonemptyCompacts.isClosed_inter_nonempty_of_isClosed hc).inter
      (NonemptyCompacts.isClosed_inter_nonempty_of_isClosed hd))
  obtain ⟨M, hM, hmin⟩ := hG.isCompact.exists_isMinOn ⟨⊤, Or.inl rfl⟩ hw.continuousOn
  have hn : ¬ (M : Set X).Subsingleton := by
    rcases hM with rfl | ⟨⟨x, hx, hxc⟩, y, hy, hyd⟩
    · rw [NonemptyCompacts.coe_top, subsingleton_univ_iff]
      exact not_subsingleton _
    · exact fun h ↦ disjoint_left.mp he hxc ((h hx hy).symm ▸ hyd)
  obtain ⟨x, hx⟩ := M.nonempty
  have hl : ({x} : NonemptyCompacts X) < M :=
    lt_of_le_not_ge (NonemptyCompacts.singleton_le_iff.mpr hx)
      (fun h ↦ hn (subsingleton_of_subset_singleton h))
  obtain ⟨t, ht, hm'⟩ := exists_between ((hz x).symm.trans_lt (hm hl))
  exact ⟨t, ht, hm'.trans_le (hmin (Or.inl rfl)),
    fun _ h h' ↦ hm'.trans_le (hmin (Or.inr ⟨h, h'⟩))⟩

/-- Obtain the required decomposition from a fixed Whitney level. -/
theorem exists_level [ConnectedSpace X] (hn : HasNestedSubcontinua X)
    (hc : IsClosed C) (hd : IsClosed D) (he : Disjoint C D) :
    Nonempty (Level C D) := by
  obtain ⟨w, hw, hz, -, hm⟩ := exists_whitney_size X
  obtain ⟨t, ht, hl, hsmall⟩ := low_value hw hm hz hc hd he
  obtain ⟨q, hq, h⟩ := exists_continuous_level hn w hw hm hz ht hl
  refine ⟨⟨⟨q, hq⟩, fun y ↦ (h y).1, fun y ↦ (h y).2.1, ?_, ?_, ?_⟩⟩
  · intro y hy
    have heq : q y = {y} := SetLike.coe_injective
      ((subsingleton_iff_singleton (h y).1).mp hy)
    exact ht.ne ((hz y).symm.trans ((congrArg w heq.symm).trans (h y).2.2))
  · intro y z hz'
    exact level_unique hn hm (h z).2.1 (h y).2.1 ⟨z, (h z).1, hz'⟩
      ((h z).2.2.trans (h y).2.2.symm)
  · intro K hk hconn hkc hkd
    let M : NonemptyCompacts X := ⟨⟨K, hk⟩, hconn.nonempty⟩
    obtain ⟨y, hy⟩ := hconn.nonempty
    refine ⟨y, ?_⟩
    refine (hn _ _ (q y).isCompact (h y).2.1.2 hk hconn.2 ⟨y, (h y).1, hy⟩).resolve_right ?_
    intro hsub
    exact (hsmall M hkc hkd).not_ge ((hm.monotone (show M ≤ q y from hsub)).trans_eq (h y).2.2)

end Metric

end TopologyByExample.HyperspaceDimension
