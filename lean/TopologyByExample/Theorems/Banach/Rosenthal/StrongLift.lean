/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# Lifting actions to continuous maps and restricting to subspaces

A strongly continuous action by linear isometries acts pointwise on
continuous maps from a compact space. Invariant closed linear spans
can be specified by testing invariance only on the generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.StrongLinearAction

variable {G E : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup E] [NormedSpace ℝ E] (π : StrongLinearAction G E)

/-- The action on continuous functions with values in the representation space. -/
def onContinuousMaps (K : Type*) [TopologicalSpace K] [CompactSpace K] :
    StrongLinearAction G C(K, E) where
  act g :=
    { toFun f := ⟨fun x ↦ π.act g (f x), (π.act g).continuous.comp f.continuous⟩
      map_add' f h := ContinuousMap.ext fun x ↦ map_add (π.act g) (f x) (h x)
      map_smul' c f := ContinuousMap.ext fun x ↦ map_smul (π.act g) c (f x)
      norm_map' f := by
        let y : C(K, E) :=
          ⟨fun x ↦ π.act g (f x), (π.act g).continuous.comp f.continuous⟩
        apply le_antisymm
        · exact (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦
            ((π.act g).norm_map (f x)).trans_le (f.norm_coe_le_norm x)
        · exact (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦
            ((π.act g).norm_map (f x)).symm.trans_le (y.norm_coe_le_norm x) }
  one_act f := ContinuousMap.ext fun x ↦ π.one_act (f x)
  mul_act g h f := ContinuousMap.ext fun x ↦ π.mul_act g h (f x)
  continuous_act f := ContinuousMap.continuous_of_continuous_uncurry _ <|
    π.continuous.comp (continuous_fst.prodMk (f.continuous.comp continuous_snd))

/-- Restrict an action to an invariant subspace. -/
def restrict (S : Submodule ℝ E) (h : ∀ g, ∀ x ∈ S, π.act g x ∈ S) :
    StrongLinearAction G S where
  act g :=
    { toFun x := ⟨π.act g x.val, h g _ x.property⟩
      map_add' x y := Subtype.ext (map_add (π.act g) x.val y.val)
      map_smul' c x := Subtype.ext (map_smul (π.act g) c x.val)
      norm_map' x := (π.act g).norm_map x.val }
  one_act x := Subtype.ext (π.one_act x.val)
  mul_act g h x := Subtype.ext (π.mul_act g h x.val)
  continuous_act x := (π.continuous_act x.val).subtype_mk _

/-- To check invariance of a closed linear span it suffices to check the generators. -/
theorem invariant_closedSpan {s : Set E}
    (h : ∀ g, ∀ x ∈ s, π.act g x ∈ (Submodule.span ℝ s).topologicalClosure) :
    ∀ g, ∀ x ∈ (Submodule.span ℝ s).topologicalClosure,
      π.act g x ∈ (Submodule.span ℝ s).topologicalClosure := by
  intro g
  let S := (Submodule.span ℝ s).topologicalClosure
  change S ≤ S.comap (π.act g).toLinearMap
  exact Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr (h g))
    ((Submodule.isClosed_topologicalClosure _).preimage (π.act g).continuous)

end TopologyByExample.Banach.StrongLinearAction
