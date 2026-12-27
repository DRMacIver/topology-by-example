/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Span
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.UniformSpace.Compact
import TopologyByExample.Spaces.UniversalHI.Components

/-!
# Clopen pieces omitting horizontal slices

Surjective semispan zero controls the components of each compact set disjoint
from the diagonal. Each component misses a horizontal slice. A finite clopen
cover with this property admits a uniform scale of local constancy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

universe u

/-- A compact set off the diagonal has a finite clopen cover whose members each
miss one horizontal slice. -/
theorem SurjectiveSemispanZero.exists_slice_cover {X : Type u} [TopologicalSpace X] [T2Space X]
    (hs : SurjectiveSemispanZero X) {K : Set (X × X)} (hk : IsCompact K)
    (hsep : ∀ p ∈ K, p.1 ≠ p.2) :
    ∃ (ι : Type u) (_ : Finite ι) (V : ι → Set K) (y : ι → X),
      (∀ i, IsClopen (V i)) ∧ (∀ p, ∃ i, p ∈ V i) ∧
      ∀ i, ∀ p ∈ V i, p.val.2 ≠ y i := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have h (p : K) : ∃ (U : Set K) (y : X), IsClopen U ∧ p ∈ U ∧ ∀ q ∈ U, q.val.2 ≠ y := by
    let C := Subtype.val '' connectedComponent p
    have hc : IsConnected C :=
      isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
    have hk' : IsCompact C := isClosed_connectedComponent.isCompact.image continuous_subtypeVal
    have hne : Prod.snd '' C ≠ univ := by
      intro he
      obtain ⟨q, hq, he'⟩ := hs C hk' hc he
      exact hsep q (Subtype.coe_image_subset _ _ hq) he'
    obtain ⟨y, hy⟩ := (Set.ne_univ_iff_exists_notMem _).mp hne
    obtain ⟨U, hu, hp, hd⟩ := UniversalHI.clopen_separation (isClosed_singleton (x := p))
      ((isClosed_singleton (x := y)).preimage (continuous_snd.comp continuous_subtypeVal)) (by
        rintro _ rfl q hq hq'
        exact hy ⟨q.val, mem_image_of_mem _ hq', hq⟩)
    exact ⟨U, y, hu, hp rfl, fun _ hq he ↦ disjoint_left.mp hd hq he⟩
  choose V y hv hp hm using h
  obtain ⟨T, ht⟩ := isCompact_univ.elim_finite_subcover V (fun i ↦ (hv i).isOpen)
    (fun p _ ↦ mem_iUnion.mpr ⟨p, hp p⟩)
  refine ⟨T, inferInstance, fun i ↦ V i.val, fun i ↦ y i.val, fun i ↦ hv _, ?_, fun i ↦ hm _⟩
  intro p
  obtain ⟨q, hq, h⟩ := mem_iUnion₂.mp (ht (mem_univ p))
  exact ⟨⟨q, hq⟩, h⟩

/-- In a compact metric space, all sufficiently close pairs lie in exactly the
same members of a finite family of clopen sets. -/
theorem uniform_clopens {K ι : Type*} [MetricSpace K] [CompactSpace K] [Finite ι]
    {V : ι → Set K} (hv : ∀ i, IsClopen (V i)) :
    ∃ δ > 0, ∀ ⦃p q : K⦄, dist p q < δ → ∀ i, p ∈ V i ↔ q ∈ V i := by
  let W := ⋂ i, (V i ×ˢ V i) ∪ ((V i)ᶜ ×ˢ (V i)ᶜ)
  have hw : IsOpen W := isOpen_iInter_of_finite fun i ↦
    ((hv i).isOpen.prod (hv i).isOpen).union
      ((hv i).compl.isOpen.prod (hv i).compl.isOpen)
  have hd : diagonal K ⊆ W := by
    rintro ⟨p, q⟩ (he : p = q)
    subst q
    refine mem_iInter.mpr fun i ↦ ?_
    by_cases h : p ∈ V i
    · exact .inl ⟨h, h⟩
    · exact .inr ⟨h, h⟩
  have h := hw.mem_nhdsSet.mpr hd
  rw [nhdsSet_diagonal_eq_uniformity, Metric.mem_uniformity_dist] at h
  obtain ⟨δ, hδ, h⟩ := h
  refine ⟨δ, hδ, ?_⟩
  intro p q hpq i
  rcases mem_iInter.mp (h hpq) i with h | h
  · exact iff_of_true h.1 h.2
  · exact iff_of_false h.1 h.2

end TopologyByExample.HISpanZero
