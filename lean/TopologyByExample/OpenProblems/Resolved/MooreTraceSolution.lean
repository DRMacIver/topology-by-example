/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceExistence
public import TopologyByExample.OpenProblems.Resolved.TransversalFanAdapter
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216

/-!
# The continuum hypothesis gives separable Moore extensions

The same embedding works for all four questions without using
the extra hypothesis on the Moore space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.MooreTraceSolution

open Set Topology TopologicalSpace Cardinal
open Opit1SetTheoretic PearlTopologyProceedings2 MooreTraces

private theorem pointed {X : Type} [TopologicalSpace X] (h : IsMooreSpace X) :
    Develop.Moore X := by
  obtain ⟨hr, ht, G, hg, hb⟩ := h
  choose U hu hx using fun n (x : X) ↦
    mem_sUnion.mp (show x ∈ ⋃₀ G n by rw [(hg n).2]; exact mem_univ _)
  refine ⟨⟨hr, inferInstance⟩, ⟨U, fun n x ↦ ⟨(hg n).1 _ (hu n x), hx n x⟩, ?_⟩⟩
  intro x V hv
  obtain ⟨W, hs, ho, hw⟩ := mem_nhds_iff.mp hv
  obtain ⟨n, hn⟩ := hb x W ho hw
  exact ⟨n, fun y hy _ hp ↦ hs (hn ⟨_, ⟨hu n y, hy⟩, hp⟩)⟩

theorem from_ch (h : continuum.{0} = ℵ₁) {X : Type} [TopologicalSpace X]
    (hm : IsMooreSpace X) (hw : topWeight X ≤ 𝔠) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      IsMooreSpace Y ∧ SeparableSpace Y ∧ IsEmbedding e := by
  obtain ⟨B, hb, he⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight X
  obtain ⟨Y, t, e, hy, hs, hi⟩ := moore_extension (pointed hm) hb (he.trans_le (hw.trans_eq h))
  exact ⟨Y, t, e, CompactTraceAdapter.moore hy, hs, hi.isEmbedding⟩

/-- The positive consistency direction of TBE-OP-2562. -/
theorem op2562 (h : continuum.{0} = ℵ₁) : ReedNormalMooreWeightCEmbedsInSeparableMoore :=
  fun _ _ hm _ ↦ from_ch h hm

/-- The positive consistency direction of TBE-OP-3842. -/
theorem op3842 (h : continuum.{0} = ℵ₁) : RudinE4LocallyCompactMooreWeightCEmbedsSeparableMoore :=
  fun _ _ hm _ ↦ from_ch h hm

/-- The positive consistency direction of TBE-OP-4117. -/
theorem op4117 (h : continuum.{0} = ℵ₁) : RudinE4MetacompactMooreWeightCEmbedsSeparableMoore :=
  fun _ _ hm _ ↦ from_ch h hm

/-- The positive consistency direction of TBE-OP-4118. -/
theorem op4118 (h : continuum.{0} = ℵ₁) :
    RudinE4PointCountableBaseMooreWeightCEmbedsSeparableMoore :=
  fun _ _ hm _ ↦ from_ch h hm

end TopologyByExample.OpenProblems.Resolved.MooreTraceSolution
