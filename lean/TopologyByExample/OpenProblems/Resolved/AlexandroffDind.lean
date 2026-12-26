/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AlexandroffUniversal
import TopologyByExample.OpenProblems.Resolved.AlexandroffFill
import TopologyByExample.OpenProblems.Resolved.PosetNodes

/-!
# Universal Alexandroff `T₀`-spaces of bounded weight and dimension `Dind`

We show that the existence of universal members, for all `k` and all infinite `τ`, of the class of
Alexandroff `T₀`-spaces of weight at most `τ` and dimension `Dind` at most `k` is independent of
ZFC. The dimension `Dind` of a partially ordered set with a least element is `0`, since the whole
space is a member of each of its open covers. So the question is about universal partially ordered
sets without restrictions, and the arguments for the covering dimension apply: such sets exist
under GCH, and there is none for `τ = ℵ₁` in the model obtained by adding `ℵ₂` Cohen reals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.AlexandroffUniversal

open OpenProblems.QagtPartQ3 AlexandroffDim Forcing.CohenEvade

/-- The dimension `Dind` of a partially ordered set with a least element vanishes. -/
theorem dindLe {X : Type} [TopologicalSpace X] [PartialOrder X] [Topology.IsUpperSet X] {b : X}
    (hb : ∀ x, b ≤ x) (k : ℕ) : DindLe k X := by
  refine ⟨fun j S ↦ S = ∅ ∨ (j ≠ 0 ∧ S = univ), Or.inr ⟨k.succ_ne_zero, rfl⟩,
    fun S h ↦ h.resolve_right fun h' ↦ h'.1 rfl, ?_⟩
  rintro j S (rfl | ⟨-, rfl⟩) r U hU hc
  · exact ⟨0, fun _ ↦ ∅, fun i ↦ i.elim0, fun i ↦ i.elim0, Or.inl (empty_sdiff _)⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hc (mem_univ b))
    refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i, ?_⟩,
      fun i j h ↦ (h (Subsingleton.elim i j)).elim, Or.inl ?_⟩
    · exact fun x _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hU i) (hb x) hi
    · rw [iUnion_const, sdiff_self]

/-- TBE-OP-4782: under GCH there are universal spaces for `Dind ≤ k`. -/
theorem op4782_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0DindLeK := by
  intro k τ hτ
  obtain ⟨T, _, b, hT, hb, hu⟩ := exists_bot h hτ
  let _ : TopologicalSpace T := Topology.upperSet T
  refine ⟨T, inferInstance, isAlexandroffSpace, t0Space, topWeight_le hT, dindLe hb k,
    fun X _ hA h0 hw _ ↦ ?_⟩
  obtain ⟨_, _⟩ := exists_order hA h0
  obtain ⟨e, he⟩ := hu X hw
  exact ⟨e, isEmbedding_iff.2 he⟩

/-- TBE-OP-4782: the evasion principle refutes the existence of universal spaces for `Dind ≤ k`. -/
theorem not_op4782 (h : Hypothesis) : ¬ GeorgiouUniversalAlexandroffT0DindLeK := by
  intro H
  obtain ⟨T, _, h1, h2, h3, -, h5⟩ := H 1 ℵ₁ le_aleph_one
  obtain ⟨A, g, hA, hg⟩ := exists_graph (noRepresentation h) T h1 h2 h3
  obtain ⟨X, _, _, _, i, b, hw, hb, hi⟩ := exists_bot_graph g hA
  obtain ⟨e, he⟩ := h5 X isAlexandroffSpace t0Space hw (dindLe hb 1)
  exact hg X e he i hi

/-- TBE-OP-4782: the existence of universal spaces for `Dind ≤ k` is independent of ZFC. -/
@[expose] noncomputable def op4782 :
    Forcing.SplitByConsistentHypotheses GeorgiouUniversalAlexandroffT0DindLeK :=
  split op4782_of_gch not_op4782

end TopologyByExample.OpenProblems.Resolved.AlexandroffUniversal
