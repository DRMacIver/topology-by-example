/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Marks
public import TopologyByExample.Theorems.ProductPathSections
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Tactic.NormNum

/-!
# Injective paths over the full grid

When the extra layer is absent and the full grid is retained at every
time, the base is a product. Its vertex factor has strict generalisations
everywhere, and its time factor is a nondegenerate real interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreBase.Space

variable {F X : Type} [TopologicalSpace F] [TopologicalSpace X] {v : F × Grid} {P : Bool}

private theorem convex_times (P : Bool) : Convex ℝ {t : ℝ | Allowed P t} := by
  intro a ha b hb s t hs ht hst
  exact ⟨(convex_Ici (𝕜 := ℝ) (0 : ℝ)) ha.1 hb.1 hs ht hst, fun hp ↦
    (convex_Iic (𝕜 := ℝ) (4 : ℝ)) (ha.2 hp) (hb.2 hp) hs ht hst⟩

/-- For a retraction onto the full product base by generalisations, the
two forms of path connectedness of the vertex space lift to the corresponding
injective path properties of the total space. -/
theorem injective_paths_over_product
    (r : X → Space v P true false) (i : Space v P true false → X)
    (hr : Continuous r) (hi : Continuous i) (hri : LeftInverse r i) (hs : ∀ x, i (r x) ⤳ x) :
    (PathConnectedSpace F → InjectivelyPathConnectedSpace X) ∧
      (LocallyPathConnectedSpace F → LocallyInjectivelyPathConnectedSpace X) := by
  let J := {t : ℝ | Allowed P t}
  have hconv : Convex ℝ J := convex_times P
  have : Nontrivial J :=
    ⟨⟨⟨0, zero_allowed⟩, ⟨1, zero_le_one, fun _ ↦ by norm_num⟩,
      fun e ↦ zero_ne_one (congrArg Subtype.val e)⟩⟩
  have : InjectivelyPathConnectedSpace J := injectivelyPathConnectedSpace_of_convex hconv
  have : PathConnectedSpace J := PathPreconnectedSpace.pathConnectedSpace
  have : LocallyPathConnectedSpace J := hconv.locallyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace J :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  let f (x : X) : (F × Grid) × J := ((r x).vertex, ⟨(r x).time, (r x).allowed⟩)
  let g (w : (F × Grid) × J) : Space v P true false :=
    ordinary w.2.val w.1 w.2.property fun h ↦ by cases h
  have hf : Continuous f := (continuous_vertex.comp hr).prodMk
    ((continuous_time.comp hr).subtype_mk _)
  have hg : Continuous g := ((continuous_subtypeVal.comp continuous_snd).prodMk
    (continuous_fst.prodMk continuous_const)).subtype_mk _
  have hfg : LeftInverse f (i ∘ g) := by
    intro w
    unfold f
    rw [comp_apply, hri]
    rfl
  have hspec (x : X) : i (g (f x)) ⤳ x := by
    have h : g (f x) ⤳ r x := spec.mpr ⟨rfl, specializes_rfl, fun ht ↦ by
      have he := ((r x).extra ht).1
      cases he⟩
    exact (h.map hi).trans (hs x)
  have hpred (y : F × Grid) : ∃ v, v ⤳ y ∧ v ≠ y :=
    ⟨(y.1, Grid.cap y.2 y.2), specializes_rfl.prod (Grid.cap_spec _ _),
      fun e ↦ Grid.cap_ne _ _ (congrArg Prod.snd e)⟩
  exact ⟨fun _ ↦ ProductPaths.injective_of_section _ _ (hi.comp hg) hfg hspec hpred,
    fun _ ↦ ProductPaths.locallyInjective_of_section _ _ hf (hi.comp hg) hfg hspec hpred⟩

end TopologyByExample.CoreBase.Space
