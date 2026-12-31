/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.DiscreteCompactTest

/-!
# Subsets without Hausdorff separation in hereditarily paracompact spaces

Pass to the dense subspace in which the prescribed set is closed.
Neighbourhoods of any two of its points still meet. A locally finite
refinement there has only finitely many members reaching the set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakLimits

variable {X : Type*} [TopologicalSpace X] [HereditarilyParacompactSpace X]

/-- If no two points of a set have disjoint neighbourhoods, the set is compact. -/
theorem compact_of_meeting {A : Set X}
    (h : ∀ a ∈ A, ∀ b ∈ A, NeBot (𝓝 a ⊓ 𝓝 b)) : IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with he | ⟨a, ha⟩
  · rw [he]
    exact isCompact_empty
  let Z := A ∪ (closure A)ᶜ
  have hd : Dense Z := by
    intro y
    by_cases hy : y ∈ closure A
    · exact closure_mono (subset_union_left (t := (closure A)ᶜ)) hy
    exact subset_closure (Or.inr hy)
  let z : Z := ⟨a, Or.inl ha⟩
  have : ParacompactSpace Z := HereditarilyParacompactSpace.out Z
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i₀, -⟩ := mem_iUnion.mp (hc ha)
  let W i := (Subtype.val : Z → X) ⁻¹' (U i ∪ (closure A)ᶜ)
  have he : ⋃ i, W i = univ := by
    refine iUnion_eq_univ_iff.mpr fun b ↦ ?_
    rcases b.property with hb | hb
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hb)
      exact ⟨i, Or.inl hi⟩
    exact ⟨i₀, Or.inr hb⟩
  obtain ⟨V, hv, hcov, hlf, href⟩ := precise_refinement W
    (fun i ↦ ((ho i).union isClosed_closure.isOpen_compl).preimage continuous_subtypeVal) he
  obtain ⟨t, ht, hf⟩ := hlf z
  obtain ⟨P, hP, hp⟩ := isOpen_induced_iff.mp (isOpen_interior (s := t))
  have hpa : a ∈ P := show z ∈ (Subtype.val : Z → X) ⁻¹' P from
    hp.symm ▸ mem_interior_iff_mem_nhds.mpr ht
  refine ⟨hf.toFinset, fun b hb ↦ ?_⟩
  let w : Z := ⟨b, Or.inl hb⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov w
  have hbi : b ∈ U i := (href i hi).resolve_right (not_not.mpr (subset_closure hb))
  refine mem_iUnion₂.mpr ⟨i, hf.mem_toFinset.mpr ?_, hbi⟩
  obtain ⟨Q, hQ, hq⟩ := isOpen_induced_iff.mp (hv i)
  have hqb : b ∈ Q := show w ∈ (Subtype.val : Z → X) ⁻¹' Q from hq.symm ▸ hi
  have := h a ha b hb
  have hne : (P ∩ Q).Nonempty :=
    Filter.nonempty_of_mem (inter_mem_inf (hP.mem_nhds hpa) (hQ.mem_nhds hqb))
  obtain ⟨y, ⟨hy, hy'⟩, hyZ⟩ := hd.inter_open_nonempty _ (hP.inter hQ) hne
  refine ⟨⟨y, hyZ⟩, ?_, interior_subset ?_⟩
  · rw [← hq]
    exact hy'
  · rw [← hp]
    exact hy

/-- Any set of points with pairwise meeting neighbourhoods is a Noetherian subspace. -/
theorem noetherian_of_meeting {A : Set X}
    (h : ∀ a ∈ A, ∀ b ∈ A, NeBot (𝓝 a ⊓ 𝓝 b)) : NoetherianSpace A := by
  refine noetherianSpace_iff_isCompact.mpr fun D ↦ ?_
  rw [IsEmbedding.subtypeVal.isCompact_iff]
  apply compact_of_meeting
  rintro _ ⟨a, -, rfl⟩ _ ⟨b, -, rfl⟩
  exact h a a.property b b.property

/-- In particular, the limit set of an arbitrary proper filter is Noetherian. -/
theorem noetherian_limits (p : Filter X) [p.NeBot] : NoetherianSpace {x | p ≤ 𝓝 x} :=
  noetherian_of_meeting fun _ ha _ hb ↦ NeBot.mono (inferInstance : p.NeBot) (le_inf ha hb)

/-- Well-filteredness and T₁ rule out infinite sets of pairwise
nonseparated points. The bound may depend on the set. -/
theorem finite_of_meeting [T1Space X] [WellFilteredSpace X] {A : Set X}
    (h : ∀ a ∈ A, ∀ b ∈ A, NeBot (𝓝 a ⊓ 𝓝 b)) : A.Finite := by
  by_contra hi
  let e := (show A.Infinite from hi).natEmbedding _
  let f : ℕ → X := Subtype.val ∘ e
  have hr : range f ⊆ A := range_subset_iff.mpr fun n ↦ (e n).property
  obtain ⟨D, hd, hiD, hd'⟩ := CompactTests.infinite_discrete_subset (countable_range f)
    (infinite_range_of_injective (Subtype.val_injective.comp e.injective))
  have hk : IsCompact D := compact_of_meeting fun a ha b hb ↦ h a (hr (hd ha)) b (hr (hd hb))
  exact hiD (hk.finite hd')

/-- In the well-filtered T₁ case all proper filters have finite limit sets. -/
theorem finite_limits [T1Space X] [WellFilteredSpace X] (p : Filter X) [p.NeBot] :
    {x | p ≤ 𝓝 x}.Finite :=
  finite_of_meeting fun _ ha _ hb ↦ NeBot.mono (inferInstance : p.NeBot) (le_inf ha hb)

end TopologyByExample.WeakLimits
