/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer066
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer072
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer074
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Instances.AddCircle.Real

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer075`

DAG-level domain-clustered bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SingularFibers/Connected.lean
section _Consolidated_001

/-!
# Connected subsets of the resolution

A compact connected weakly infinite-dimensional subspace projects to one
vertical line. Any two different heights in its projection would force a
crossing of a singularity. At a single height, either the point is unique or
the one free coordinate embeds the subspace into the prescribed compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

open CoverTests

namespace Levels

variable {C : Type} [TopologicalSpace C] [TotallyDisconnectedSpace C]
  {l : Levels C} {o : Oscillation}
  {X : Type} [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X]
  {f : X → l.resolution o}

omit [CompactSpace X] in
private theorem base_eq (hf : Continuous f) (x y : X) :
    (f x).val.1.1 = (f y).val.1.1 := by
  let c : X → C := fun u ↦ (f u).val.1.1
  have hc : Continuous c := (continuous_subtypeVal.comp hf).fst.fst
  exact (isPreconnected_univ.image c hc.continuousOn).subsingleton
    (mem_image_of_mem c (mem_univ x)) (mem_image_of_mem c (mem_univ y))

private theorem height_not_lt (hw : IsWeaklyInfiniteDimensional X)
    (hf : Continuous f) (hi : Function.Injective f) (x y : X) :
    ¬ (f x).val.1.2 < (f y).val.1.2 := by
  intro hlt
  let p : X → C × unitInterval := fun u ↦ (f u).val.1
  have hp : Continuous p := (continuous_subtypeVal.comp hf).fst
  obtain ⟨n, t, hxt, hty, hz⟩ := l.dense (p x).1 _ _ hlt
  obtain ⟨u, _, hu⟩ := isPreconnected_univ.intermediate_value (mem_univ x) (mem_univ y)
    hp.snd.continuousOn (show t ∈ Icc (p x).2 (p y).2 from ⟨hxt.le, hty.le⟩)
  have hu' : p u = ((p x).1, t) := Prod.ext (base_eq hf u x) hu
  have hdx : 0 < l.d n (p x) :=
    lt_of_le_of_ne (l.nonneg n _) fun h ↦ hxt.ne (l.single n (p x).1 _ _ h.symm hz)
  let v : X → Cube := fun a ↦ (f a).val.2 n
  have hv : Continuous v := (continuous_apply n).comp (continuous_subtypeVal.comp hf).snd
  refine o.no_crossing hw ((l.cont n).comp hp) hv (fun a ↦ (f a).property n)
    ?_ (x := u) (y := x) ((congrArg (l.d n) hu').trans hz) hdx
  intro a ha b hb he
  have hab : (p a).1 = (p b).1 := base_eq hf a b
  have hb' : l.d n ((p a).1, (p b).2) = 0 := by rw [hab]; exact hb
  exact hi (eq_of_coord l o (Prod.ext hab (l.single n _ _ _ ha hb')) ha he)

/-- Every compact connected weakly infinite-dimensional space injecting continuously
into the resolution has at most one point. -/
theorem subsingleton_of_injection (hw : IsWeaklyInfiniteDimensional X)
    (hf : Continuous f) (hi : Function.Injective f) : Subsingleton X := by
  have hp (x y : X) : (f x).val.1 = (f y).val.1 :=
    Prod.ext (base_eq hf x y) (le_antisymm (le_of_not_gt (height_not_lt hw hf hi y x))
      (le_of_not_gt (height_not_lt hw hf hi x y)))
  constructor
  intro x y
  refine hi (Subtype.ext (Prod.ext (hp x y) (funext fun n ↦ ?_)))
  by_cases hz : l.d n (f x).val.1 = 0
  · have hd (a : X) : l.d n (f a).val.1 = 0 := by rw [hp a x]; exact hz
    let v : X → Cube := fun a ↦ (f a).val.2 n
    have hv : Continuous v := (continuous_apply n).comp (continuous_subtypeVal.comp hf).snd
    have he : IsEmbedding v := (hv.isClosedEmbedding fun a b h ↦
      hi (eq_of_coord l o (hp a b) (hd a) h)).isEmbedding
    have hH : range v ⊆ o.H := by
      rintro _ ⟨a, rfl⟩
      exact (((f a).property n).resolve_right fun h ↦ h.1.ne' (hd a)).2
    have ht := o.thin _ hH (isCompact_range hv) ((weak_iff_of_homeomorph he.toHomeomorph).mp hw)
    exact ht _ (image_subset_range v univ) (isPreconnected_univ.image v hv.continuousOn)
      (mem_image_of_mem v (mem_univ x)) (mem_image_of_mem v (mem_univ y))
  · have hy := (f y).property n
    rw [← hp x y] at hy
    exact (((f x).property n).resolve_left fun h ↦ hz h.1).2.trans
      (hy.resolve_left fun h ↦ hz h.1).2.symm

/-- Every compact weakly infinite-dimensional subspace of the resolution is
totally disconnected. Apply the connected case to each connected component. -/
theorem totallyDisconnected_of_weak {K : Set (l.resolution o)}
    (hk : IsCompact K) (hw : IsWeaklyInfiniteDimensional K) : IsTotallyDisconnected K := by
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hk
  apply totallyDisconnectedSpace_subtype_iff.mp
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  intro x
  have hc : IsClosed (connectedComponent x) := isClosed_connectedComponent
  have : CompactSpace ↥(connectedComponent x) := isCompact_iff_compactSpace.mp hc.isCompact
  have : PreconnectedSpace ↥(connectedComponent x) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  let f : connectedComponent x → l.resolution o := fun a ↦ a.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have hi : Function.Injective f := Subtype.val_injective.comp Subtype.val_injective
  have := subsingleton_of_injection (weak_of_isClosed hw hc) hf hi
  exact fun a ha b hb ↦ congrArg Subtype.val
    (Subsingleton.elim (⟨a, ha⟩ : connectedComponent x) ⟨b, hb⟩)

end Levels

end TopologyByExample.OpenProblems.SingularFibers

end

end _Consolidated_001

-- Source: TbeOp0336.lean
section _Consolidated_002

/-!
# Heath's negative answers to both parts of Question 2

We adapt Jo W. Heath, *A non-treelike continuum that is not the 2-to-1
image of any continuum*, Proc. Amer. Math. Soc. 124 (1996), 3571–3578,
§2, Lemmas 1–2 and Theorem 1. A crooked degree-two circle map built
from the scalar of TbeOp0502 yields an inverse limit with nested
intersecting subcontinua. A putative two-to-one map would restrict to a
connected preimage with uniformly separated pairs. We directly transport
binary labels over a double turn and descend along the next coordinate,
contradicting connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

/-- Heath's inverse limit refutes the proposed characterization. -/
theorem not_two_to_one : ¬ HeathEveryNonTreeLikeIsExactlyTwoToOneImage := by
  intro h
  obtain ⟨v⟩ := exists_scalar
  obtain ⟨X, t, f, hx, hf, h₂⟩ := h (Sol v) (metric v) (not_tree v)
  let := hx.1.2.1
  let := hx.1.2.2.1
  let := hx.2
  let _ := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨K, hK⟩ := reduce (nested v) hf h₂
  obtain ⟨ρ, hr, hg⟩ := separated (nested v) hf h₂ hK
  exact no_separated hf h₂ hK hr hg

/-- A two-fold cover or an exactly two-to-one retraction would in
particular supply an exactly two-to-one continuous map. -/
theorem not_retraction_or_cover : ¬ HeathEveryNonTreeLikeTwoToOneRetractionOrDoubleCover := by
  intro h
  apply not_two_to_one
  intro Y _ hy ht
  obtain ⟨X, t, f, hx, hf, h₂, _⟩ := h Y hy ht
  exact ⟨X, t, f, hx, hf, h₂⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_002
