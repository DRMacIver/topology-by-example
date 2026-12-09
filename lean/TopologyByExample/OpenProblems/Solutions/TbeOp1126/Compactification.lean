/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1126.LexGroup
public import Mathlib.Topology.Order.Completion
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Order.DenselyOrdered

/-!
# The Dedekind completion of `LexGroup` as a compactification

`LexCut` is the Dedekind–MacNeille completion of the densely ordered group `LexGroup`, with its
order topology. It is a complete linear order, so it is compact and Hausdorff, and as a linearly
ordered space it is completely normal. The principal cut map `LexGroup → LexCut` is a topological
embedding (`isEmbedding_principal`): since `LexGroup` and its completion are densely ordered, every
cut strictly between two points is approximated by principal cuts, so the induced topology is the
order topology. Its range is dense (`dense_range_principal`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- The Dedekind completion of `LexGroup`. -/
abbrev LexCut : Type := DedekindCut LexGroup

namespace LexCut

/-- The order topology on `LexCut`. -/
noncomputable instance : TopologicalSpace LexCut := Preorder.topology _

instance : OrderTopology LexCut := ⟨rfl⟩

/-- `LexCut` has two distinct points. -/
instance : Nontrivial LexCut :=
  ⟨⟨principal 0, principal (LexGroup.unit ⊥),
    (principal_lt_principal.2 (LexGroup.unit_pos ⊥)).ne⟩⟩

/-- `LexCut` is compact, Hausdorff and completely normal. -/
example : CompactSpace LexCut ∧ T2Space LexCut ∧ CompletelyNormalSpace LexCut :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- The principal cut map `LexGroup → LexCut` is a topological embedding. -/
theorem isEmbedding_principal : IsEmbedding (principal : LexGroup → LexCut) := by
  refine ⟨⟨(induced_topology_eq_preorder principal_lt_principal ?_ ?_).symm⟩,
    fun _ _ h ↦ principal_inj.1 h⟩
  · intro a b _ hb _
    obtain ⟨c, hbc, hca⟩ := exists_between hb
    obtain ⟨y, hby, hyc⟩ := lt_iff_exists.1 hbc
    exact ⟨y, principal_lt_principal.1 (hyc.trans_lt hca), hby.le⟩
  · intro a b _ hb _
    obtain ⟨c, hac, hcb⟩ := exists_between hb
    obtain ⟨y, hcy, hyb⟩ := lt_iff_exists'.1 hcb
    exact ⟨y, principal_lt_principal.1 (hac.trans_le hcy), hyb.le⟩

/-- The principal cuts are dense in `LexCut`. -/
theorem dense_range_principal : Dense (range (principal : LexGroup → LexCut)) := by
  refine dense_of_exists_between fun a b hab ↦ ?_
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨y, hay, hyc⟩ := lt_iff_exists.1 hac
  exact ⟨principal y, mem_range_self y, hay, hyc.trans_lt hcb⟩

end LexCut

end TopologyByExample.OpenProblems.Solutions.TbeOp1126
