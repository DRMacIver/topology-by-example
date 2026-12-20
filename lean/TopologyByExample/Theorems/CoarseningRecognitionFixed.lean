/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningRecognition
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Connected cocountable coarsenings

For a nonempty compact metrizable space, the coarsening has the fixed-point
property precisely when it is connected. Both conditions are equivalent to
having no isolated point in the original space except possibly the chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.CocountableAt

variable {X : Type*} [TopologicalSpace X] {p : Nonempty X → X}

private theorem empty_of_countable [T1Space X] [BaireSpace X] {x : X}
    (h : ∀ y : X, IsOpen ({y} : Set X) → y = x) {U : Set X} (ho : IsOpen U)
    (hc : U.Countable) (hx : x ∉ U) : U = ∅ := by
  have hn (y : X) (hy : y ∈ U) : IsNowhereDense ({y} : Set X) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    apply eq_empty_of_forall_notMem
    intro z hz
    have he : z = y := interior_subset hz
    subst z
    have he' : interior ({y} : Set X) = {y} :=
      subset_antisymm interior_subset (singleton_subset_iff.mpr hz)
    exact hx ((h y (he' ▸ isOpen_interior)) ▸ hy)
  have hi := interior_biUnion_of_isClosed (f := fun y ↦ ({y} : Set X))
    (fun _ _ ↦ isClosed_singleton) hc hn
  rwa [biUnion_of_singleton, ho.interior_eq] at hi

section Fixed

variable [CompactSpace X] [MetrizableSpace X] [a : Nonempty X]

/-- When no other point is isolated, every self-map moving the chosen point is constant. -/
theorem constant_of_moves (h : ∀ x : X, IsOpen ({x} : Set X) → x = p a)
    (f : C(CocountableAt X p, CocountableAt X p)) (hm : f (mk (p a)) ≠ mk (p a)) :
    ∀ y, f y = f (mk (p a)) := by
  intro y
  let g := val ∘ f ∘ includeX p
  have hg : Continuous g := continuous_val_comp (f.continuous.comp (includeX p).continuous)
  suffices g y.val = g (p a) from congrArg mk this
  by_contra hne
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation (Ne.symm hne)
  have ho : IsOpen (val ⁻¹' (U \ {p a}) : Set (CocountableAt X p)) :=
    ⟨hU.sdiff isClosed_singleton, fun _ hm ↦ (hm.2 rfl).elim⟩
  have he : g (p a) ≠ p a := fun e ↦ hm (congrArg mk e)
  have hc : (g ⁻¹' (U \ {p a}))ᶜ.Countable :=
    (ho.preimage f.continuous).2 a (show g (p a) ∈ U \ {p a} from ⟨hu, he⟩)
  have hcount : (g ⁻¹' V).Countable := by
    apply hc.mono
    intro t ht
    exact fun (hz : g t ∈ U \ {p a}) ↦ disjoint_left.mp hd hz.1 ht
  have h0 := empty_of_countable h (hV.preimage hg) hcount (fun hv' ↦ disjoint_left.mp hd hu hv')
  exact (show (g ⁻¹' V).Nonempty from ⟨y.val, hv⟩).ne_empty h0

/-- The coarsening has the fixed-point property if no other point is isolated. -/
theorem fixedPoint_of_isolated (h : ∀ x : X, IsOpen ({x} : Set X) → x = p a) :
    FixedPointProperty (CocountableAt X p) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases he : f (mk (p a)) = mk (p a)
  · exact ⟨_, he⟩
  · exact ⟨f (mk (p a)), constant_of_moves h ⟨f, hf⟩ he _⟩

omit [CompactSpace X] in
/-- Any isolated point distinct from the chosen point disconnects the coarsening. -/
theorem isolated_of_connected (h : PreconnectedSpace (CocountableAt X p)) :
    ∀ x : X, IsOpen ({x} : Set X) → x = p a := by
  intro x hx
  by_contra he
  have : UniqueSequentialLimitsSpace (CocountableAt X p) := uniqueSequentialLimits
  have : T1Space (CocountableAt X p) := t1Space_of_uniqueSequentialLimitsSpace
  have hopen : IsOpen ({mk x} : Set (CocountableAt X p)) := by
    refine ⟨?_, fun _ hm ↦ (he (congrArg val (Eq.symm hm))).elim⟩
    convert hx using 1
    ext z
    exact ⟨fun e ↦ congrArg val e, fun e ↦ congrArg mk e⟩
  have hall := IsClopen.eq_univ ⟨isClosed_singleton, hopen⟩ (singleton_nonempty _)
  have hm : mk (p a) ∈ ({mk x} : Set (CocountableAt X p)) := hall.symm ▸ mem_univ _
  exact he (congrArg val (Eq.symm hm))

/-- The connected coarsenings are exactly those with the fixed-point property. -/
theorem connected_iff_fixedPoint : PreconnectedSpace (CocountableAt X p) ↔
    FixedPointProperty (CocountableAt X p) :=
  ⟨fun h ↦ fixedPoint_of_isolated (isolated_of_connected h),
    fun _ ↦ PolishSpaces.fixedPointProperty_preconnected⟩

/-- The coarsening is connected precisely when all isolated points lie at the chosen point. -/
theorem connected_iff_isolated : PreconnectedSpace (CocountableAt X p) ↔
    ∀ x : X, IsOpen ({x} : Set X) → x = p a :=
  ⟨isolated_of_connected, fun h ↦ connected_iff_fixedPoint.mpr (fixedPoint_of_isolated h)⟩

/-- Spaces with no isolated points have coarsenings with the fixed-point property. -/
theorem fixedPoint_of_no_isolated (h : ¬ HasIsolatedPoint X) :
    FixedPointProperty (CocountableAt X p) :=
  fixedPoint_of_isolated fun x hx ↦ (h ⟨x, hx⟩).elim

end Fixed

/-- The coarsening preserves total path disconnectedness of compact metrizable spaces. -/
theorem totallyPathDisconnected [CompactSpace X] [MetrizableSpace X]
    [TotallyPathDisconnectedSpace X] : TotallyPathDisconnectedSpace (CocountableAt X p) := by
  refine ⟨fun x y ⟨f⟩ ↦ congrArg mk (TotallyPathDisconnectedSpace.eq_of_joined x.val y.val ?_)⟩
  exact ⟨⟨⟨val ∘ f, continuous_val_comp f.continuous⟩,
    congrArg val f.source, congrArg val f.target⟩⟩

/-- If the original T₁ space is totally disconnected, the chosen point disperses
its coarsening whenever the latter is connected. -/
theorem dispersionPoint [a : Nonempty X] [T1Space X] [TotallyDisconnectedSpace X]
    (h : PreconnectedSpace (CocountableAt X p)) : HasDispersionPoint (CocountableAt X p) := by
  refine { toPreconnectedSpace := h, exists_point := ⟨mk (p a), fun S hs hc ↦ ?_⟩ }
  have hv : ContinuousOn val S := by
    intro x hx
    have hne : x.val ≠ p a := fun he ↦ hs hx (congrArg mk he)
    apply ContinuousAt.continuousWithinAt
    rw [ContinuousAt, nhds_eq hne]
    exact tendsto_map'_iff.mpr tendsto_id
  have hsub := (hc.image val hv).subsingleton
  exact fun x hx y hy ↦ congrArg mk (hsub (mem_image_of_mem val hx) (mem_image_of_mem val hy))

end TopologyByExample.CocountableAt
