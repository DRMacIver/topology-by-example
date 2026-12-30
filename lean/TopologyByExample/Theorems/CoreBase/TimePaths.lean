/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeExtension
public import TopologyByExample.Theorems.ProductPathSections
import TopologyByExample.Theorems.PathToArc
import Mathlib.Tactic.NormNum

/-!
# Injective paths after enlarging the time coordinate

With the whole grid available and no extra layer over zero, retain time
and the added coordinate together as one factor of the product. This factor
is Hausdorff when the added space is. Path connectedness and its local form
descend to both factors by quotient maps. The section over the product then
lifts them to the corresponding injective path conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreBase.TimeExtension

open CoreBase.Space

variable {F Z X : Type} [TopologicalSpace F] [TopologicalSpace Z] [TopologicalSpace X]
  [T2Space Z] [PathConnectedSpace X] {v : F × Grid} {P : Bool}

/-- Injective paths for a path connected space retracting onto an enlarged
full grid by generalisations. No contractibility of the extra coordinate
is required. -/
theorem injective_paths_over_product (E : TimeExtension Z)
    (r : X → E.Space v P true false) (i : E.Space v P true false → X)
    (hr : Continuous r) (hi : Continuous i) (hri : LeftInverse r i) (hs : ∀ x, i (r x) ⤳ x) :
    InjectivelyPathConnectedSpace X ∧
      (LocallyPathConnectedSpace X → LocallyInjectivelyPathConnectedSpace X) := by
  let J := {p : ℝ × Z | Allowed P p.1 ∧ p.2 ∈ E.fibre p.1}
  have : Nontrivial J :=
    ⟨⟨⟨(0, E.root), zero_allowed, E.mem _⟩,
      ⟨(1, E.root), ⟨zero_le_one, fun _ ↦ by norm_num⟩, E.mem _⟩,
      fun e ↦ zero_ne_one (congrArg (fun j : J ↦ j.val.1) e)⟩⟩
  let f (x : X) : (F × Grid) × J := ((r x).val.1.vertex,
    ⟨((r x).val.1.time, (r x).val.2), (r x).val.1.allowed, (r x).property⟩)
  let g (w : (F × Grid) × J) : E.Space v P true false :=
    ⟨(ordinary w.2.val.1 w.1 w.2.property.1 (fun h ↦ by cases h), w.2.val.2), w.2.property.2⟩
  have hf : Continuous f := by
    have hv := continuous_subtypeVal.comp hr
    exact (continuous_vertex.comp hv.fst).prodMk
      (((continuous_time.comp hv.fst).prodMk hv.snd).subtype_mk _)
  have hg : Continuous g := by
    have hw : Continuous (fun w : (F × Grid) × J ↦ w.2.val) :=
      continuous_subtypeVal.comp continuous_snd
    exact (((hw.fst.prodMk
      (continuous_fst.prodMk continuous_const)).subtype_mk _).prodMk hw.snd).subtype_mk _
  have hfg : LeftInverse f (i ∘ g) := by
    intro w
    unfold f
    rw [comp_apply, hri]
    rfl
  have hspec (x : X) : i (g (f x)) ⤳ x := by
    have hbase : (g (f x)).val.1 ⤳ (r x).val.1 := CoreBase.Space.spec.mpr
      ⟨rfl, specializes_rfl, fun ht ↦ by
        have he := ((r x).val.1.extra ht).1
        cases he⟩
    have h : g (f x) ⤳ r x := (subtype_specializes_iff _ _).mpr
      (hbase.prod (specializes_refl (r x).val.2))
    exact (h.map hi).trans (hs x)
  have hpred (y : F × Grid) : ∃ w, w ⤳ y ∧ w ≠ y :=
    ⟨(y.1, Grid.cap y.2 y.2), specializes_rfl.prod (Grid.cap_spec _ _),
      fun e ↦ Grid.cap_ne _ _ (congrArg Prod.snd e)⟩
  have : Nonempty (F × Grid) := ⟨v⟩
  have hq := IsQuotientMap.of_inverse (hi.comp hg) hf hfg
  have hY := isQuotientMap_fst.comp hq
  have hJ := _root_.isQuotientMap_snd.comp hq
  have : PathConnectedSpace (F × Grid) := hY.surjective.pathConnectedSpace hY.continuous
  have : PathConnectedSpace J := hJ.surjective.pathConnectedSpace hJ.continuous
  have : InjectivelyPathConnectedSpace J := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  refine ⟨ProductPaths.injective_of_section _ _ (hi.comp hg) hfg hspec hpred, ?_⟩
  intro _
  have : LocallyPathConnectedSpace (F × Grid) := hY.locallyPathConnectedSpace
  have : LocallyPathConnectedSpace J := hJ.locallyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace J :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  exact ProductPaths.locallyInjective_of_section _ _ hf (hi.comp hg) hfg hspec hpred

end TopologyByExample.CoreBase.TimeExtension
