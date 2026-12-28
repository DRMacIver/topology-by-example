/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Answer
import TopologyByExample.OpenProblems.Resolved.KatetovSquareAndQSets
import TopologyByExample.Theorems.Separation
import TopologyByExample.OpenProblems.Resolved.OffDiagonal

/-!
# Compacta with hereditarily normal square may all be metrizable

A compact Hausdorff space `X` with hereditarily normal square is perfectly normal, by Katětov's
theorem, and so it is first countable. In an extension by a Souslin tree of a model of a restricted
form of Martin's axiom, first countable hereditarily normal compacta are hereditarily paracompact.
So the complement of the diagonal in `X × X` is paracompact there, and `X` is metrizable.

This consistency result is due to P. Larson and S. Todorčević, *Katětov's problem*, Trans. Amer.
Math. Soc. 354 (2002), 1783–1791.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.KatetovSquare

/-- In the model every compact Hausdorff space with hereditarily normal square is metrizable. -/
theorem metrizableSpace_of_square (h : TreeIncidence.H) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CompletelyNormalSpace (X × X)] : MetrizableSpace X := by
  have : PerfectlyNormalSpace X := KatetovSquareAndQSets.perfect_of_square
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have hp : HereditarilyParacompactSpace (X × X) := by
    by_contra hn
    exact TreeIncidence.op4818 h ⟨X × X, inferInstance, inferInstance, inferInstance,
      inferInstance, hn, inferInstance⟩
  have := hp.out (OffDiagonal.Off X)
  exact OffDiagonal.metrizableSpace

/-- In the model every compact Hausdorff space with hereditarily normal square has a continuous map
with at most two points in each fibre onto a metrizable space, the identity map. This is the
statement of TBE-OP-1333. -/
theorem op1333_of_tree (h : TreeIncidence.H) :
    CompactaAndHomogeneity.KatetovHereditarilyNormalSquarePremetricTwo := by
  intro X _ _ _ _
  exact ⟨X, inferInstance, metrizableSpace_of_square h, id, continuous_id, Function.surjective_id,
    fun y a b _ ha hb _ ↦ .inl (ha.trans hb.symm)⟩

end TopologyByExample.OpenProblems.Resolved.KatetovSquare
