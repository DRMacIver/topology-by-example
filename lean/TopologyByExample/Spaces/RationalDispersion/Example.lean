/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalDispersion.VerticalSplit
public import TopologyByExample.Spaces.RationalDispersion.RimFan
public import TopologyByExample.Spaces.RationalDispersion.Compactification

/-!
# A dispersion point inside a rational continuum

Collapse the points of height zero. The vertical separation argument
then gives connectedness. A basis with discrete frontiers yields a
compactification by countable separators. The construction is based on
D. S. Lipham, Dispersion points and rational curves, Example 1
(arXiv:1904.04463v8). Here the cuts may overlap but their jump columns
are distinct, and the compactification is obtained directly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function TopologicalSpace

namespace TopologyByExample.RationalDispersion

theorem Pattern.connected (P : Pattern) : ConnectedSpace P.fan := by
  apply isConnected_iff_connectedSpace.mp
  refine ⟨⟨_, P.apex.property⟩, ?_⟩
  rintro U V hu hv hs ⟨_, ⟨p, hp, rfl⟩, hu'⟩ ⟨_, ⟨q, hq, rfl⟩, hv'⟩
  by_contra hn
  have hh : Split P (P.cone ⁻¹' U) (P.cone ⁻¹' V) :=
    ⟨hu.preimage P.cone_cont, hv.preimage P.cone_cont,
      fun _ h ↦ hs (mem_image_of_mem _ h),
      fun _ h h₁ h₂ ↦ hn ⟨_, mem_image_of_mem _ h, h₁, h₂⟩⟩
  rcases hs P.apex.property with he | he
  · have h : ∀ x, (x, 0) ∈ P.cone ⁻¹' U := by
      intro x
      rw [mem_preimage, P.cone_zero]
      exact he
    exact disjoint_left.mp (hh.bottom_side h) hq hv'
  have h : ∀ x, (x, 0) ∈ P.cone ⁻¹' V := by
    intro x
    rw [mem_preimage, P.cone_zero]
    exact he
  exact disjoint_left.mp (hh.swap.bottom_side h) hp hu'

/-- In a space with a dispersion point two disjoint connected subsets
cannot both be nondegenerate. -/
theorem dispersion_biconnected {X : Type} [TopologicalSpace X] (p : X)
    (hp : TotallyDisconnectedSpace ↥(({p} : Set X)ᶜ)) {A B : Set X} (ha : IsConnected A)
    (hb : IsConnected B) (hd : Disjoint A B) : A.Subsingleton ∨ B.Subsingleton := by
  have ht := totallyDisconnectedSpace_subtype_iff.mp hp
  by_cases h : p ∈ A
  · refine Or.inr (ht B ?_ hb.2)
    rintro x hx rfl
    exact disjoint_left.mp hd h hx
  refine Or.inl (ht A ?_ ha.2)
  rintro x hx rfl
  exact h hx

/-- A nondegenerate connected space with a dispersion point and a dense
embedding in a metrizable continuum with countable separators. -/
theorem exists_rational_dispersion :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (p : X) (e : X → Y),
      Nontrivial X ∧ ConnectedSpace X ∧ TotallyDisconnectedSpace ↥(({p} : Set X)ᶜ) ∧
      IsEmbedding e ∧ DenseRange e ∧ Nontrivial Y ∧ CompactSpace Y ∧ ConnectedSpace Y ∧
      T2Space Y ∧ MetrizableSpace Y ∧ CountableSeparators Y := by
  obtain ⟨P⟩ := exists_pattern
  have : Nontrivial P.fan := P.nontrivial
  have : ConnectedSpace P.fan := P.connected
  obtain ⟨Y, t, e, he, hd, hc, h₂, hm, hs⟩ := P.rim.compactification
  have : Nontrivial Y := he.injective.nontrivial
  have : PreconnectedSpace Y := hd.preconnectedSpace he.continuous
  exact ⟨P.fan, Y, inferInstance, t, P.apex, e, P.nontrivial, P.connected, P.punctured,
    he, hd, inferInstance, hc, ⟨inferInstance⟩, h₂, hm, hs⟩

end TopologyByExample.RationalDispersion
