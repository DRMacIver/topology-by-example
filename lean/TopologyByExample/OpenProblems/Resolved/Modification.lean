/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.LocalCocycle
import TopologyByExample.OpenProblems.Resolved.CocycleDescent
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.SmallInd
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Decomposition
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic

/-!
# Modifications of compacta along zero-dimensional sets

A modification of a compact metrizable space replaces the points of a closed zero-dimensional set by
copies of a compactum of dimension at most two. It does not raise the dimension above two. When the
base and the fibres are acyclic for local cocycles and the fibres are connected, then the total
space is acyclic.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Modification

open Cocycle Solutions.TbeOp1242 TierS.Op0081

/-- The points of a modification over the exceptional set form a set of dimension at most two, and
so do the points over closed sets disjoint from it. -/
theorem small_modification {Z X L : Type} [TopologicalSpace Z] [CompactSpace Z]
    [MetrizableSpace Z] [TopologicalSpace X] [MetrizableSpace X]
    [TopologicalSpace L] [MetrizableSpace L] (hX : SmallInductiveDimLe 2 X)
    (hL : SmallInductiveDimLe 2 L) {C : Set X} (hC : IsClosed C) (hC0 : SmallInductiveDimLe 0 C)
    {p : Z → X} {q : Z → L} (hp : Continuous p) (hq : Continuous q)
    (hpq : ∀ z z', p z = p z' → q z = q z' → z = z') (hpC : ∀ z z', p z = p z' → p z ∉ C → z = z') :
    SmallInductiveDimLe 2 Z := by
  let _ := metrizableSpaceMetric X
  rcases C.eq_empty_or_nonempty with rfl | hne
  · exact smallInductiveDimLe_of_embedding (hp.isClosedEmbedding fun z z' h ↦
      hpC z z' h (notMem_empty _)).isEmbedding hX
  let F : Option ℕ → Set Z := fun o ↦ p ⁻¹' o.elim C fun n ↦ {x | 1 / ((n : ℝ) + 1) ≤
    Metric.infDist x C}
  have hF : ∀ o, IsClosed (F o) := by
    rintro (_ | n)
    · exact hC.preimage hp
    · exact (isClosed_le continuous_const (Metric.continuous_infDist_pt C)).preimage hp
  have h : TopologyByExample.CoveringDimLe (univ : Set Z) 2 := by
    refine Frames.coveringDimLe_of_subset_iUnion isClosed_univ F hF (fun z _ ↦ ?_) fun o ↦ ?_
    · by_cases hz : p z ∈ C
      · exact mem_iUnion.2 ⟨none, hz⟩
      · obtain ⟨n, hn⟩ := exists_nat_one_div_lt ((hC.notMem_iff_infDist_pos hne).1 hz)
        exact mem_iUnion.2 ⟨some n, hn.le⟩
    · have : CompactSpace (F o) := isCompact_iff_compactSpace.1 (hF o).isCompact
      refine DimBasic.coveringDimLe_iff.1 (Decomposition.coveringDimLe_iff_small.2 ?_)
      rcases o with _ | n
      · let e : F none → C × L := fun z ↦ (⟨p z.val, z.property⟩, q z.val)
        have he : Continuous e := by fun_prop
        exact smallInductiveDimLe_of_embedding (he.isClosedEmbedding fun z z' h ↦
          Subtype.ext (hpq _ _ (congrArg (fun x ↦ x.1.val) h) (congrArg Prod.snd h))).isEmbedding
          (SmallInd.prod_of_zero hC0 hL)
      · let e : F (some n) → X := fun z ↦ p z.val
        have he : Continuous e := by fun_prop
        refine smallInductiveDimLe_of_embedding (he.isClosedEmbedding fun z z' h ↦
          Subtype.ext (hpC _ _ h fun hz ↦ ?_)).isEmbedding hX
        have h1 : 1 / ((n : ℝ) + 1) ≤ Metric.infDist (p z.val) C := z.property
        rw [Metric.infDist_zero_of_mem hz] at h1
        exact absurd h1 (not_le.2 Nat.one_div_pos_of_nat)
  have : CompactSpace (univ : Set Z) := isCompact_iff_compactSpace.1 isCompact_univ
  exact (smallInductiveDimLe_congr (Homeomorph.Set.univ Z)).1
    (Decomposition.coveringDimLe_iff_small.1 (DimBasic.coveringDimLe_iff.2 h))

variable {A : Type} [AddCommGroup A]

theorem isOpen_boundsAt {Z : Type} [TopologicalSpace Z] (b : Z → A) (c : Z → Z → A) :
    IsOpen {w | BoundsAt b c w} := by
  refine isOpen_iff_mem_nhds.2 fun w ⟨U, hU, h⟩ ↦ ?_
  filter_upwards [eventually_mem_nhds_iff.2 hU] with y hy using ⟨U, hy, h⟩

/-- A cocycle is trivial near an acyclic fibre which is a retract. -/
theorem exists_boundsAt_fibre {Z L : Type} [TopologicalSpace Z] [TopologicalSpace L]
    (hL : Acyclic A L) {c : Z → Z → A} (hc : LocalCocycle c) {j : L → Z} {q : Z → L}
    (hj : Continuous j) (hq : Continuous q) (hqj : ∀ l, q (j l) = l) :
    ∃ β : Z → A, ∀ l, BoundsAt β c (j l) := by
  obtain ⟨b, hb⟩ := hL _ (hc.comp hj)
  refine ⟨fun w ↦ b (q w) + c (j (q w)) w, fun l ↦ ?_⟩
  obtain ⟨U, hU, hcU⟩ := hc (j l)
  obtain ⟨T, hT, hbT⟩ := hb l
  have hN : q ⁻¹' (T ∩ j ⁻¹' U) ∈ 𝓝 (j l) := by
    refine hq.continuousAt ?_
    rw [hqj]
    exact inter_mem hT (hj.continuousAt hU)
  refine ⟨_, inter_mem hU hN, fun y hy z hz ↦ ?_⟩
  have h1 := hcU _ hy.2.2 _ hy.1 _ hz.1
  have h2 := hcU _ hy.2.2 _ hz.2.2 _ hz.1
  have h3 : c (j (q y)) (j (q z)) = b (q z) - b (q y) := hbT _ hy.2.1 _ hz.2.1
  rw [h3, ← h1] at h2
  change c y z = (b (q z) + c (j (q z)) z) - (b (q y) + c (j (q y)) y)
  have h4 : c y z = (c (j (q y)) y + c y z) - c (j (q y)) y := by abel
  rw [h4, ← h2]
  abel

/-- A space with acyclic connected retracts as fibres over an acyclic space is acyclic. -/
theorem acyclic_of_fibres {Z X : Type} [TopologicalSpace Z] [TopologicalSpace X] [CompactSpace X]
    [T2Space X] {p : Z → X} (hp : Continuous p) (hcl : IsClosedMap p)
    (hs : Function.Surjective p) (hX : Acyclic A X)
    (hf : ∀ x, ∃ (L : Type) (_ : TopologicalSpace L) (j : L → Z) (q : Z → L), Continuous j ∧
      Continuous q ∧ (∀ l, q (j l) = l) ∧ range j = p ⁻¹' {x} ∧ PreconnectedSpace L ∧
      Acyclic A L) : Acyclic A Z := by
  intro c hc
  refine exists_boundsAt_of_descent hp hcl hs (fun x ↦ ?_) hX fun x ↦ ?_
  · obtain ⟨L, _, j, q, hj, -, -, hr, _, -⟩ := hf x
    rw [← hr]
    exact isPreconnected_range hj
  · obtain ⟨L, _, j, q, hj, hq, hqj, hr, -, hL⟩ := hf x
    obtain ⟨β, hβ⟩ := exists_boundsAt_fibre hL hc hj hq hqj
    obtain ⟨V, hV, h⟩ := exists_nhds_preimage_subset hcl (isOpen_boundsAt β c) (x := x)
      fun w hw ↦ by
        rw [← hr] at hw
        obtain ⟨l, rfl⟩ := hw
        exact hβ l
    exact ⟨V, hV, β, fun w hw ↦ h hw⟩

theorem acyclic_unit : Acyclic A Unit := fun c hc ↦
  ⟨fun _ ↦ 0, fun x ↦ ⟨univ, univ_mem, fun y _ z _ ↦ by simpa using hc.self x⟩⟩

end TopologyByExample.OpenProblems.Resolved.Modification
