/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierCircle
import TopologyByExample.Theorems.ThreeIntervals

/-!
# Unlinked subsets of a Jordan curve

Two sets of angles are unlinked if the second lies in a single gap
of the first. Once a point of the first set is chosen as a cut, at
most two disjoint connected subsets of the punctured circle can meet
both sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {S A B : Set X}

/-- The part of the second set on the curve lies in a single component
of what remains after removing the first set. This condition ignores
all parts of either set off the curve. -/
def UnlinkedOn (S A B : Set X) : Prop :=
  ∀ x ∈ S ∩ B, S ∩ B ⊆ connectedComponentIn (S \ A) x

/-- A punctured Jordan curve has a continuous injective real coordinate. -/
theorem exists_continuousOn_injOn_real_of_isJordanCurve (hs : IsJordanCurve S)
    {p : X} (hp : p ∈ S) :
    ∃ f : X → ℝ, ContinuousOn f (S \ {p}) ∧ InjOn f (S \ {p}) := by
  obtain ⟨a, g, he, hr⟩ := exists_isEmbedding_Ioo_of_isJordanCurve hs hp
  rw [← hr]
  exact exists_continuousOn_injOn_real_of_embedding
    (IsEmbedding.subtypeVal.comp he.toHomeomorph.symm.isEmbedding)

/-- If three disjoint connected subsets of a Jordan curve all meet two
unlinked sets, their union covers the first set on the curve. -/
theorem UnlinkedOn.subset_union_of_three (h : UnlinkedOn S A B) (hs : IsJordanCurve S)
    {U V W : Set X} (hu : U ⊆ S) (hv : V ⊆ S) (hw : W ⊆ S)
    (hU : IsPreconnected U) (hV : IsPreconnected V) (hW : IsPreconnected W)
    (huv : Disjoint U V) (huw : Disjoint U W) (hvw : Disjoint V W)
    (hua : (U ∩ A).Nonempty) (hva : (V ∩ A).Nonempty) (hwa : (W ∩ A).Nonempty)
    (hub : (U ∩ B).Nonempty) (hvb : (V ∩ B).Nonempty) (hwb : (W ∩ B).Nonempty) :
    S ∩ A ⊆ U ∪ V ∪ W := by
  rintro p ⟨hp, hpa⟩
  by_contra hn
  obtain ⟨f, hf, hi⟩ := exists_continuousOn_injOn_real_of_isJordanCurve hs hp
  obtain ⟨x, hx, hxb⟩ := hub
  let T := connectedComponentIn (S \ A) x
  have hb : S ∩ B ⊆ T := h x ⟨hu hx, hxb⟩
  have ht : T ⊆ S \ A := connectedComponentIn_subset _ _
  have htp : T ⊆ S \ {p} := ht.trans (sdiff_subset_sdiff_right (singleton_subset_iff.mpr hpa))
  have not_sub {D : Set X} (hD : (D ∩ A).Nonempty) : ¬ D ⊆ T := by
    obtain ⟨y, hy, ha⟩ := hD
    exact fun hd ↦ (ht (hd hy)).2 ha
  have sub {D : Set X} (hs' : D ⊆ S) (hD : D ⊆ U ∪ V ∪ W) : D ⊆ S \ {p} :=
    fun y hy ↦ ⟨hs' hy, fun he ↦ hn ((show y = p from he) ▸ hD hy)⟩
  obtain ⟨y, hy, hyb⟩ := hvb
  obtain ⟨z, hz, hzb⟩ := hwb
  rcases three_intervals hf hi htp isPreconnected_connectedComponentIn
      (sub hu fun _ h ↦ Or.inl (Or.inl h)) (sub hv fun _ h ↦ Or.inl (Or.inr h))
      (sub hw fun _ h ↦ Or.inr h) hU hV hW huv huw hvw
      ⟨x, hx, hb ⟨hu hx, hxb⟩⟩ ⟨y, hy, hb ⟨hv hy, hyb⟩⟩ ⟨z, hz, hb ⟨hw hz, hzb⟩⟩ with
      he | he | he
  · exact not_sub hua he
  · exact not_sub hva he
  · exact not_sub hwa he

end TopologyByExample
