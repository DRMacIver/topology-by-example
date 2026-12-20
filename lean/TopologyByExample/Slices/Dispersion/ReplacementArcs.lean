/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Replacement
import Mathlib.Tactic.TypeStar

/-!
# Arcs through replaced points

When the endpoints project to different sites, choose a section through both
points. When both belong to the same fibre, use an arc inside the fibre.
The same argument in basic neighbourhoods proves local arc connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.Pilot.Replacement

variable {B : Type*} {F : B → Type*} [TopologicalSpace B] [T1Space B]
  [∀ b, TopologicalSpace (F b)] [∀ b, Nonempty (F b)]

private theorem arc_of_embedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (h : IsEmbedding f) (ha : ArcConnectedSpace X)
    {x y : Y} (hx : x ∈ range f) (hy : y ∈ range f) (hn : x ≠ y) :
    ∃ p : Path x y, IsEmbedding p := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  obtain ⟨p, hp⟩ := ha.exists_arc a b (fun e ↦ hn (congrArg f e))
  exact ⟨p.map h.continuous, h.comp hp⟩

/-- Arc connectedness of a union of nonempty arc connected fibre parts. -/
theorem arcConnected_of_traces {U : Set (Replacement F)} {V : Set B}
    (h : ∀ z ∈ U, z.base ∈ V) (hv : ArcConnectedSpace V)
    (hf : ∀ b ∈ V, ((mk b) ⁻¹' U).Nonempty ∧ ArcConnectedSpace ↥((mk b) ⁻¹' U)) :
    ArcConnectedSpace U := by
  refine ⟨?_⟩
  rintro ⟨⟨a, x⟩, hx⟩ ⟨⟨b, y⟩, hy⟩ hn
  have ha := h _ hx
  have hb := h _ hy
  by_cases he : a = b
  · subst b
    let f : ↥((mk a) ⁻¹' U) → U := fun t ↦ ⟨mk a t.val, t.property⟩
    have hem : IsEmbedding f :=
      IsEmbedding.subtypeVal.of_comp_iff.mp ((embedding_mk a).comp IsEmbedding.subtypeVal)
    exact arc_of_embedding hem (hf a ha).2 ⟨⟨x, hx⟩, rfl⟩ ⟨⟨y, hy⟩, rfl⟩ hn
  have hs (c : B) : ∃ t : F c, (c ∈ V → mk c t ∈ U) ∧
      (c = a → mk c t = mk a x) ∧ (c = b → mk c t = mk b y) := by
    by_cases e : c = a
    · subst c
      exact ⟨x, fun _ ↦ hx, fun _ ↦ rfl, fun eq ↦ (he eq).elim⟩
    by_cases e' : c = b
    · subst c
      exact ⟨y, fun _ ↦ hy, fun eq ↦ (e eq).elim, fun _ ↦ rfl⟩
    by_cases hm : c ∈ V
    · obtain ⟨t, ht⟩ := (hf c hm).1
      exact ⟨t, fun _ ↦ ht, fun eq ↦ (e eq).elim, fun eq ↦ (e' eq).elim⟩
    exact ⟨Classical.ofNonempty, fun eq ↦ (hm eq).elim, fun eq ↦ (e eq).elim,
      fun eq ↦ (e' eq).elim⟩
  choose s hs using hs
  let f : V → U := fun c ↦ ⟨select s c.val, (hs _).1 c.property⟩
  have hem : IsEmbedding f :=
    IsEmbedding.subtypeVal.of_comp_iff.mp ((embedding_select s).comp IsEmbedding.subtypeVal)
  exact arc_of_embedding hem hv ⟨⟨a, ha⟩, Subtype.ext ((hs a).2.1 rfl)⟩
    ⟨⟨b, hb⟩, Subtype.ext ((hs b).2.2 rfl)⟩ hn

/-- Arc connected fibres over an arc connected base suffice. -/
theorem arcConnectedSpace (hb : ArcConnectedSpace B) (hf : ∀ b, ArcConnectedSpace (F b)) :
    ArcConnectedSpace (Replacement F) := by
  apply (Homeomorph.arcConnectedSpace_iff (Homeomorph.Set.univ _)).mp
  refine arcConnected_of_traces (V := univ) (fun _ _ ↦ trivial)
    ((Homeomorph.arcConnectedSpace_iff (Homeomorph.Set.univ _)).mpr hb) ?_
  intro b _
  exact ⟨univ_nonempty, (Homeomorph.arcConnectedSpace_iff (Homeomorph.Set.univ _)).mpr (hf b)⟩

/-- The collar of a smaller open set on one fibre gives the required local basis. -/
theorem locallyArcConnectedSpace (hb : LocallyArcConnectedSpace B)
    (hf : ∀ b, ArcConnectedSpace (F b)) (hl : ∀ b, LocallyArcConnectedSpace (F b)) :
    LocallyArcConnectedSpace (Replacement F) := by
  refine ⟨?_⟩
  rintro ⟨a, x⟩ U hu hx
  obtain ⟨W, hw, ha, hs⟩ := collar hu hx
  obtain ⟨V, hv, hvx, hvw, hv'⟩ := hb.exists_open a W hw ha
  obtain ⟨T, ht, htx, htu, ht'⟩ := (hl a).exists_open x _ (hu.1 a) hx
  let P := base ⁻¹' V ∩ (mk a '' T ∪ base ⁻¹' {a}ᶜ : Set (Replacement F))
  refine ⟨P, (hv.preimage continuous_base).inter (extend_open ht),
    ⟨hvx, Or.inl (mem_image_of_mem _ htx)⟩, ?_, ?_⟩
  · rintro z ⟨hz, ⟨t, hm, rfl⟩ | hn⟩
    · exact htu hm
    · exact hs _ (hvw hz) hn
  refine arcConnected_of_traces (fun _ hz ↦ hz.1) hv' ?_
  intro b h
  by_cases e : b = a
  · subst b
    have he : mk a ⁻¹' P = T := by
      ext t
      simp [P, h]
    rw [he]
    exact ⟨⟨_, htx⟩, ht'⟩
  have he : mk b ⁻¹' P = univ := eq_univ_of_forall fun _ ↦ ⟨h, Or.inr e⟩
  rw [he]
  exact ⟨univ_nonempty, (Homeomorph.arcConnectedSpace_iff (Homeomorph.Set.univ _)).mpr (hf b)⟩

end TopologyByExample.Pilot.Replacement
