/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Develop

/-!
# Developable spaces and Moore spaces under disjoint sums

A disjoint sum `X ⊕ Y` is developable (respectively a Moore space) if and only if both `X` and `Y`
are. A development of the sum is assembled from developments of the summands: the neighbourhood
chosen at a point of a summand is the image of the neighbourhood chosen in that summand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum of developable spaces is developable. -/
theorem developable_sum [Develop.Developable X] [Develop.Developable Y] :
    Develop.Developable (X ⊕ Y) := by
  obtain ⟨V, hV, hVb⟩ := Develop.Developable.out (X := X)
  obtain ⟨W, hW, hWb⟩ := Develop.Developable.out (X := Y)
  refine ⟨fun n z ↦ Sum.rec (fun a ↦ Sum.inl '' V n a) (fun b ↦ Sum.inr '' W n b) z, ?_, ?_⟩
  · intro n z
    rcases z with a | b
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ (hV n a).1, ⟨a, (hV n a).2, rfl⟩⟩
    · exact ⟨IsOpenEmbedding.inr.isOpenMap _ (hW n b).1, ⟨b, (hW n b).2, rfl⟩⟩
  · intro z U hU
    rcases z with a | b
    · obtain ⟨n, hn⟩ := hVb a (Sum.inl ⁻¹' U) (continuous_inl.continuousAt.preimage_mem_nhds hU)
      refine ⟨n, ?_⟩
      rintro (c | c) hc
      · obtain ⟨a', ha', h⟩ := hc
        have := Sum.inl_injective h
        subst this
        rintro _ ⟨u, hu, rfl⟩
        exact hn c ha' hu
      · obtain ⟨_, _, h⟩ := hc
        exact absurd h Sum.inr_ne_inl
    · obtain ⟨n, hn⟩ := hWb b (Sum.inr ⁻¹' U) (continuous_inr.continuousAt.preimage_mem_nhds hU)
      refine ⟨n, ?_⟩
      rintro (c | c) hc
      · obtain ⟨_, _, h⟩ := hc
        exact absurd h Sum.inl_ne_inr
      · obtain ⟨b', hb', h⟩ := hc
        have := Sum.inr_injective h
        subst this
        rintro _ ⟨u, hu, rfl⟩
        exact hn c hb' hu

/-- A summand of a developable sum is developable. -/
theorem developable_left_of_sum [Develop.Developable (X ⊕ Y)] : Develop.Developable X :=
  Develop.embedding (Y := X ⊕ Y) (IsEmbedding.inl (X := X) (Y := Y))

/-- A summand of a developable sum is developable. -/
theorem developable_right_of_sum [Develop.Developable (X ⊕ Y)] : Develop.Developable Y :=
  Develop.embedding (Y := X ⊕ Y) (IsEmbedding.inr (X := X) (Y := Y))

/-- A disjoint sum is developable iff both summands are. -/
theorem developable_sum_iff :
    Develop.Developable (X ⊕ Y) ↔ Develop.Developable X ∧ Develop.Developable Y :=
  ⟨fun _ ↦ ⟨developable_left_of_sum (X := X) (Y := Y), developable_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ developable_sum⟩

/-- A disjoint sum is a Moore space iff both summands are. -/
theorem moore_sum_iff : Develop.Moore (X ⊕ Y) ↔ Develop.Moore X ∧ Develop.Moore Y := by
  constructor
  · rintro ⟨⟨hr, ht⟩, hd⟩
    obtain ⟨hrX, hrY⟩ := regularSpace_sum_iff.mp hr
    obtain ⟨htX, htY⟩ := t2Space_sum_iff.mp ht
    obtain ⟨hdX, hdY⟩ := developable_sum_iff.mp hd
    exact ⟨⟨⟨hrX, htX⟩, hdX⟩, ⟨⟨hrY, htY⟩, hdY⟩⟩
  · rintro ⟨⟨⟨hrX, htX⟩, hdX⟩, ⟨⟨hrY, htY⟩, hdY⟩⟩
    exact ⟨⟨regularSpace_sum_iff.mpr ⟨hrX, hrY⟩, t2Space_sum_iff.mpr ⟨htX, htY⟩⟩,
      developable_sum_iff.mpr ⟨hdX, hdY⟩⟩

end TopologyByExample.SatX2
