/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.OpcSequentialFan
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.CoverMorePara

/-!
# The one-point compactification of the sequential fan (TBE-OP-9493)

The one-point compactification `X` of the sequential fan is KC (every compact set is closed), but
the vertex and the point at infinity cannot be separated by disjoint open sets, so the compact
space `X` is not Hausdorff and hence its square is not KC.

Every point of `X` other than the vertex and the point at infinity is isolated, and a space in
which all but finitely many points are isolated is hereditarily paracompact: in a subspace,
choose a member of the given cover at each of the finitely many non-isolated points, and add the
singletons of the points they miss (`TopologyByExample.CoverMore.almostDiscrete`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9493

open SequentialFan OpcSequentialFan

/-- The one-point compactification of the sequential fan is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (OnePoint SequentialFan) := by
  refine CoverMore.almostDiscrete
    ({∞, ((vertex : SequentialFan) : OnePoint SequentialFan)} : Set (OnePoint SequentialFan))
    (toFinite _) fun x hx ↦ ?_
  induction x using OnePoint.rec with
  | infty => exact (hx (Or.inl rfl)).elim
  | coe y =>
    have hy : y ≠ vertex := fun h ↦ hx (Or.inr (by rw [h]; rfl))
    obtain ⟨m, n, rfl⟩ := exists_pt_of_ne hy
    refine OpcSequentialFan.isOpen_iff.2
      ⟨fun h ↦ (coe_ne_infty _ (mem_singleton_iff.1 h).symm).elim, fun h ↦ ?_⟩
    exact absurd (coe_injective (mem_singleton_iff.1 h)).symm (pt_ne_vertex m n)

/-- The one-point compactification of the sequential fan is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space (OnePoint SequentialFan) := by
  intro _
  obtain ⟨U, V, hU, hV, hiU, hvV, hUV⟩ :=
    t2_separation (coe_ne_infty (vertex : SequentialFan)).symm
  obtain ⟨N, hN⟩ := (OpcSequentialFan.isOpen_iff.1 hU).1 hiU
  have hfin := (OpcSequentialFan.isOpen_iff.1 hV).2 hvV N
  obtain ⟨n, hn⟩ := hfin.infinite_compl.nonempty
  exact hUV.notMem_of_mem_left (hN N n le_rfl) (not_not.1 hn)

/-- The square of the one-point compactification of the sequential fan is not KC. -/
theorem not_kcSquare : ¬ KCSquare (OnePoint SequentialFan) := fun _ ↦
  not_t2Space t2Space_of_compactSpace_of_kcSquare

/-- `TBE-OP-9493`: there is a hereditarily paracompact KC space whose square is not KC. -/
theorem curated100Frontier9493 : OpenProblems.FrontierMined.Curated100Frontier9493 :=
  ⟨OnePoint SequentialFan, inferInstance, hereditarilyParacompactSpace,
    DomainTheorySeedValues.opcSequentialFan_kcSpace, not_kcSquare⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9493
