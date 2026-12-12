/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Trees

/-!
# Absolute extension into finite arc hulls

In a dendroid the intersection of one rooted arc with a union of other
rooted arcs is connected. Tietze extension on the arc and its subcontinua
therefore lets us glue extensions along that intersection. We use the
pasting argument implemented for TBE-OP-0058 in the ambient product of
the dendroid and the source of the map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

private theorem extend_path {p : I → X} (hp : IsEmbedding p ∨ ∀ t, p t = p 0)
    {e : X → Y} (he : IsEmbedding e) {A : Set X} (hc : IsConnected A)
    (ha : A ⊆ range p) : ExtendsInto (e '' A) := by
  rcases hp with h | h
  · refine extendsInto_subarc (he.comp h) (hc.image _ he.continuous.continuousOn) ?_
    rw [range_comp]
    exact image_mono ha
  · have hs : A ⊆ {p 0} := by
      apply ha.trans
      rintro _ ⟨t, rfl⟩
      exact h t
    rw [hc.nonempty.subset_singleton_iff.mp hs, image_singleton]
    exact extendsInto_singleton _

/-- Extension into a finite tree within an arbitrary metric ambient space
containing the dendroid. -/
theorem TreeMap.extendsInto_image (T : TreeMap X) (hX : IsDendroid X)
    {e : X → Y} (he : IsEmbedding e) : ExtendsInto (e '' T.carrier) := by
  let D (i : T.index) := range (T.path i)
  have ha (i : T.index) : T.root ∈ D i := ⟨0, T.source i⟩
  have h (s : Set T.index) (hs : s.Finite) :
      IsCompact ({T.root} ∪ ⋃ i ∈ s, D i) ∧ IsConnected ({T.root} ∪ ⋃ i ∈ s, D i) ∧
        ExtendsInto (e '' ({T.root} ∪ ⋃ i ∈ s, D i)) := by
    induction s, hs using Set.Finite.induction_on with
    | empty =>
      rw [biUnion_empty, union_empty, image_singleton]
      exact ⟨isCompact_singleton, isConnected_singleton, extendsInto_singleton _⟩
    | @insert i s _ _ ih =>
      rw [biUnion_insert, union_left_comm, image_union]
      have hk := isCompact_range (T.cont i)
      have hc := isConnected_range (T.cont i)
      have hm : (D i ∩ ({T.root} ∪ ⋃ j ∈ s, D j)).Nonempty := ⟨T.root, ha i, .inl rfl⟩
      refine ⟨hk.union ih.1, IsConnected.union hm hc ih.2.1,
        (extend_path (T.simple i) he hc Subset.rfl).union ih.2.2
          (hk.image he.continuous).isClosed (ih.1.image he.continuous).isClosed ?_⟩
      rw [← image_inter he.injective]
      exact extend_path (T.simple i) he
        ⟨hm, hereditary hX _ _ hk hc.isPreconnected ih.1 ih.2.1.isPreconnected⟩
        inter_subset_left
  let : Finite T.index := T.finite
  have hr : T.root ∈ T.carrier := by
    obtain ⟨i, _⟩ := mem_iUnion.mp (T.cover ▸ T.mem T.root : T.map T.root ∈ ⋃ i, D i)
    rw [T.cover]
    exact mem_iUnion.mpr ⟨i, ha i⟩
  have ht := (h univ (toFinite _)).2.2
  rw [biUnion_univ, show (⋃ i, D i) = T.carrier from T.cover.symm,
    union_eq_self_of_subset_left (singleton_subset_iff.mpr hr)] at ht
  exact ht

/-- A map of a closed subset of a metric space into a finite arc hull extends
continuously over the whole space with values in that hull. -/
theorem TreeMap.extend (T : TreeMap X) (hX : IsDendroid X) {F : Set Y}
    (hF : IsClosed F) {f : Y → X} (hf : ContinuousOn f F) (hm : MapsTo f F T.carrier) :
    ∃ g : Y → X, Continuous g ∧ (∀ y, g y ∈ T.carrier) ∧ EqOn g f F := by
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨f, continuous_of_discreteTopology, fun y ↦ isEmptyElim y, eqOn_refl _ _⟩
  obtain ⟨y₀⟩ := h
  let e : X → X × Y := fun x ↦ (x, y₀)
  have he : IsEmbedding e :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  obtain ⟨k, hk, hkT, hkf⟩ := T.extendsInto_image hX he _ (hF.preimage continuous_snd)
    (e ∘ f ∘ Prod.snd)
    (he.continuous.comp_continuousOn (hf.comp continuous_snd.continuousOn (mapsTo_preimage _ _)))
    (fun _ hz ↦ mem_image_of_mem _ (hm hz))
  refine ⟨fun y ↦ (k (T.root, y)).1,
    (hk.comp (continuous_const.prodMk continuous_id)).fst, ?_, ?_⟩
  · intro y
    obtain ⟨x, hx, heq⟩ := hkT (T.root, y)
    change (k (T.root, y)).1 ∈ T.carrier
    rw [← heq]
    exact hx
  · intro y hy
    exact congrArg Prod.fst (hkf (x := (T.root, y)) hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0718
