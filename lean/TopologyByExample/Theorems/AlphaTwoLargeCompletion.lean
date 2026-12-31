/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeDyadic
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Consolidated.GeneralLayer030

/-!
# Dyadic compactifications of separable countably compact groups

Reduce a separable Hausdorff group to a small universe and use the compact
completion theorem of Lucas Wiman together with the Ivanovskiĭ–Kuz'minov
theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.LargeTower


variable {X : Type*} [TopologicalSpace X] [SeparableSpace X] [T2Space X]

private theorem small [Nonempty X] : Small.{0} X := by
  obtain ⟨d, hd⟩ := TopologicalSpace.exists_dense_seq X
  refine small_of_injective (f := fun x ↦ comap d (𝓝 x)) ?_
  intro x y he
  by_contra hne
  obtain ⟨U, V, hu, hv, hxu, hyv, huv⟩ := t2_separation hne
  have hm : d ⁻¹' U ∈ comap d (𝓝 y) := by
    change comap d (𝓝 x) = comap d (𝓝 y) at he
    rw [← he]
    exact preimage_mem_comap (hu.mem_nhds hxu)
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hm
  obtain ⟨_, ⟨hw', hv'⟩, n, rfl⟩ := mem_closure_iff_nhds.mp (hd y) _
    (inter_mem hw (hv.mem_nhds hyv))
  exact disjoint_left.mp huv (hs hw') hv'

/-- A dense embedding into a dyadic compactum of a separable
countably compact Hausdorff space admitting a group structure. -/
theorem completion (X : Type*) [TopologicalSpace X] [SeparableSpace X]
    [T2Space X] [CountablyCompactSpace X] [AdmitsTopologicalGroupStructure X] :
    ∃ (K : Type) (_ : TopologicalSpace K) (_ : DyadicSpace K) (e : X → K),
      IsEmbedding e ∧ DenseRange e := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have : Small.{0} X := small
  let E := Shrink.{0} X
  let e : E ≃ X := (equivShrink X).symm
  let : TopologicalSpace E := TopologicalSpace.induced e inferInstance
  let f := e.toHomeomorphOfIsInducing ⟨rfl⟩
  have : T2Space E := f.isEmbedding.t2Space
  have : CountablyCompactSpace E := by
    apply isCountablyCompact_univ_iff.mp
    rw [← f.symm.surjective.range_eq, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image f.symm.continuous
  have : AdmitsTopologicalGroupStructure E :=
    (Homeomorph.admitsTopologicalGroupStructure_iff f).mpr inferInstance
  obtain ⟨g', hg'⟩ := AdmitsTopologicalGroupStructure.out (X := E)
  obtain ⟨K, kg, kt, hk, hc, ht, ι, hi, hd⟩ :=
    OpenProblems.Solutions.TbeOp0898.exists_compact_completion E
  exact ⟨K, kt, CompactGroup.dyadic, ι ∘ f.symm, hi.comp f.symm.isEmbedding,
    hd.comp f.symm.surjective.denseRange hi.continuous⟩

end TopologyByExample.Alpha.LargeTower
