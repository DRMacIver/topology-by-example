/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Pattern
public import TopologyByExample.Theorems.RigidHI.Pure
public import TopologyByExample.Theorems.RigidHI.Saturated
import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Detecting the exceptional fibres by dimension

A proper subcontinuum meets at most finitely many exceptional
fibres. Away from them it has a neighborhood embedding in the
base. Thus it can be pure only if it lies in one fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

variable {B : Type*} [TopologicalSpace B]

theorem Pattern.finite_marks {a : Index → B} (h : Pattern a)
    {F : Set B} (hk : IsCompact F) (hc : IsPreconnected F) (hp : F ≠ univ) :
    (F ∩ range a).Finite := by
  rcases (F ∩ range a).eq_empty_or_nonempty with he | ⟨_, hb, i, rfl⟩
  · rw [he]
    exact finite_empty
  refine ((finite_group i.1).image a).subset ?_
  rintro _ ⟨hx, j, rfl⟩
  exact ⟨j, mem_group.mpr ((h.same i j).mp ⟨F, hk, hc, hp, hb, hx⟩).symm, rfl⟩

namespace Condensation

variable {B C X : Type*} [MetricSpace B] [TopologicalSpace C] (D : Condensation Index B C)
  [TopologicalSpace X] [CompactSpace X] [T2Space X]

theorem pure_image_subset (hb : CoveringDimLe B 1) (hx : Pure X) {f : X → D.Space}
    (hf : Continuous f) (hi : Injective f)
    (hs : (range (D.p ∘ f) ∩ range D.a).Finite) :
    range (D.p ∘ f) ⊆ range (D.p ∘ f) ∩ range D.a := by
  let g := D.p ∘ f
  have hg : Continuous g := D.p.continuous.comp hf
  rintro _ ⟨x, rfl⟩
  by_contra hn
  obtain ⟨K, hK, hk, hs⟩ := exists_mem_nhds_isClosed_subset
    ((hs.isClosed.isOpen_compl.preimage hg).mem_nhds (x := x) hn)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  have he : Injective (fun z : K ↦ g z.val) := by
    intro z w e
    exact Subtype.ext (hi (D.one_point e fun hz ↦ hs z.property ⟨mem_range_self _, hz⟩))
  have h := hx K hk (PolishSpaces.coveringDimLe_of_isClosedEmbedding
    ((hg.comp continuous_subtypeVal).isClosedEmbedding he) hb)
  exact (nonempty_of_mem (mem_interior_iff_mem_nhds.mpr hK)).ne_empty h

variable [Nontrivial B] [ConnectedSpace B] [ConnectedSpace X]

theorem pure_in_fibre (ha : Pattern D.a) (hb : CoveringDimLe B 1)
    (hx : Pure X) {f : X → D.Space} (hf : Continuous f) (hi : Injective f)
    (hp : range f ≠ univ) : ∃ i, ∀ x, D.p (f x) = D.a i := by
  have hg := D.p.continuous.comp hf
  have h := (isConnected_range hg).2
  have he : range (D.p ∘ f) ≠ univ := by
    rw [range_comp]
    exact D.proper_image (isCompact_range hf) hp
  have hs := ha.finite_marks (isCompact_range hg) h he
  have hl := D.pure_image_subset hb hx hf hi hs
  have hu := h.isDiscrete_iff_subsingleton.mp (hs.subset hl).isDiscrete
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨i, hi⟩ := (hl (mem_range_self x)).2
  exact ⟨i, fun y ↦ (hu (mem_range_self y) (mem_range_self x)).trans hi.symm⟩

end Condensation

end TopologyByExample.RigidHI
