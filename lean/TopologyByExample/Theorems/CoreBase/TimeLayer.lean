/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeZero
public import TopologyByExample.Theorems.TaggedLayer.Paths
public import TopologyByExample.Theorems.ProductPathSections

/-!
# Injective paths when the time-zero fibre is enlarged

With the full grid available at all times, the base is the product of
the vertex grid and a time space with a second layer over zero. Local
path connectedness passes to the open layer. Cozero complementation
prevents isolated points in it. Together these give enough injective
paths to lift both path properties to all the attached points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreBase.TimeExtension

open CoreBase.Space

variable {F Z X : Type} [TopologicalSpace F] [TopologicalSpace Z] [TopologicalSpace X]
  (E : TimeExtension Z) {v : F × Grid} {P : Bool}

/-- The vertex coordinates split off from the tagged time space. -/
def layerProduct (v : F × Grid) (P : Bool) :
    E.Space v P false false ≃ₜ (F × Grid) × TaggedLayer.Space (E.atZero P) where
  toFun x := (x.val.1.vertex, ⟨(E.clock x, x.val.1.tag), fun h ↦ (x.val.1.extra h).2⟩)
  invFun y := ⟨(⟨(y.2.val.1.val.1, y.1, y.2.val.2), y.2.val.1.property.1,
    (fun h ↦ by cases h), fun h ↦ ⟨rfl, y.2.property h⟩⟩, y.2.val.1.val.2), y.2.val.1.property.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_vertex.comp E.continuous_proj).prodMk
    ((E.continuous_clock.prodMk (continuous_tag.comp E.continuous_proj)).subtype_mk _)
  continuous_invFun := by
    have hw : Continuous (fun w : (F × Grid) × TaggedLayer.Space (E.atZero P) ↦ w.2.val) :=
      continuous_subtypeVal.comp continuous_snd
    have hh := continuous_subtypeVal.comp hw.fst
    exact (((hh.fst.prodMk (continuous_fst.prodMk hw.snd)).subtype_mk _).prodMk
      hh.snd).subtype_mk _

/-- If the extra layer is present, local path connectedness and cozero
complementation replace the assumption that the fibre at zero is unchanged. -/
theorem injective_paths_over_layer [T2Space Z] [PathConnectedSpace X]
    [LocallyPathConnectedSpace X] (h : CozeroComplementedSpace (E.Space v P false false))
    (r : X → E.Space v P false false) (i : E.Space v P false false → X)
    (hr : Continuous r) (hi : Continuous i) (hri : LeftInverse r i) (hs : ∀ x, i (r x) ⤳ x) :
    InjectivelyPathConnectedSpace X ∧ LocallyInjectivelyPathConnectedSpace X := by
  let e := E.layerProduct v P
  let f := e ∘ r
  let g := i ∘ e.symm
  have hf : Continuous f := e.continuous.comp hr
  have hg : Continuous g := hi.comp e.symm.continuous
  have hfg : LeftInverse f g := by
    intro y
    exact (congrArg e (hri _)).trans (e.apply_symm_apply y)
  have hspec (x : X) : g (f x) ⤳ x := by
    change i (e.symm (e (r x))) ⤳ x
    rw [e.symm_apply_apply]
    exact hs x
  have hpred (y : F × Grid) : ∃ w, w ⤳ y ∧ w ≠ y :=
    ⟨(y.1, Grid.cap y.2 y.2), specializes_rfl.prod (Grid.cap_spec _ _),
      fun h ↦ Grid.cap_ne _ _ (congrArg Prod.snd h)⟩
  let D := E.atZero P
  have : Nonempty (F × Grid) := ⟨v⟩
  have : Nontrivial (TaggedLayer.Space D) := (TaggedLayer.leftInverse D).injective.nontrivial
  have hq := IsQuotientMap.of_inverse hg hf hfg
  have hY := isQuotientMap_fst.comp hq
  have hK := _root_.isQuotientMap_snd.comp hq
  have hJ := (IsQuotientMap.of_inverse (TaggedLayer.continuous_ordinary D)
    (TaggedLayer.continuous_proj D) (TaggedLayer.leftInverse D)).comp hK
  have : PathConnectedSpace (F × Grid) := hY.surjective.pathConnectedSpace hY.continuous
  have : LocallyPathConnectedSpace (F × Grid) := hY.locallyPathConnectedSpace
  have : PathConnectedSpace (E.Times P) := hJ.surjective.pathConnectedSpace hJ.continuous
  have : LocallyPathConnectedSpace (E.Times P) := hJ.locallyPathConnectedSpace
  have : LocallyPathConnectedSpace (TaggedLayer.Space D) := hK.locallyPathConnectedSpace
  have : LocallyPathConnectedSpace D :=
    (TaggedLayer.isOpenEmbedding_tagged D).locallyPathConnectedSpace
  have : PerfectSpace D := E.perfect_atZero h
  have : PerfectSpace (TaggedLayer.Space D) := TaggedLayer.perfectSpace D
  have : InjectivelyPathConnectedSpace (TaggedLayer.Space D) :=
    TaggedLayer.injectivelyPathConnectedSpace D
  have : LocallyInjectivelyPathConnectedSpace (TaggedLayer.Space D) :=
    TaggedLayer.locallyInjectivelyPathConnectedSpace D
  exact ⟨ProductPaths.injective_of_section _ _ hg hfg hspec hpred,
    ProductPaths.locallyInjective_of_section _ _ hf hg hfg hspec hpred⟩

end TopologyByExample.CoreBase.TimeExtension
