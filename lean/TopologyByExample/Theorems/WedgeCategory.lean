/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LeafBundle001
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.HomeomorphInvariance
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Category in a closed-point wedge

A meagre wedge has meagre summands provided their basepoints are nonisolated.
In the other direction no restriction on isolated points is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.ClosedPointWedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem meagre_of_open_off_point {x : X} (hx : IsClosed ({x} : Set X))
    (hi : ¬ IsOpen ({x} : Set X)) {f : X → Y} (hf : IsEmbedding f)
    (ho : IsOpen (f '' {x}ᶜ)) (h : IsMeagre (univ : Set Y)) : IsMeagre (univ : Set X) := by
  let A : Set X := {x}ᶜ
  have he : IsOpenEmbedding (f ∘ (Subtype.val : A → X)) := by
    refine ⟨hf.comp IsEmbedding.subtypeVal, ?_⟩
    rwa [range_comp, Subtype.range_coe]
  have ha : IsMeagre (univ : Set A) := by
    simpa using h.preimage_of_isOpenMap he.continuous he.isOpenMap
  have hm : IsMeagre A := by
    simpa using IsInducing.subtypeVal.isMeagre_image ha
  have hn : NeBot (𝓝[≠] x) :=
    ⟨fun e ↦ hi ((isOpen_singleton_iff_punctured_nhds x).2 e)⟩
  have hs : IsNowhereDense ({x} : Set X) := by
    change interior (closure {x}) = ∅
    rw [hx.closure_eq, interior_singleton]
  simpa [A] using hm.union hs.isMeagre

open WedgeAt

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- Two meagre summands have meagre wedge. -/
theorem meagre (hx : IsMeagre (univ : Set X)) (hy : IsMeagre (univ : Set Y)) :
    IsMeagre (univ : Set (ClosedPointWedge X Y)) := by
  apply of_not_not
  intro hn
  apply (Homeomorph.secondCategory_iff equivWedgeAt).mp hn
  rw [← WedgeAt.range_inl_union_range_inr, ← image_univ, ← image_univ]
  have hl := isClosedEmbedding_inl (x₀ := canonicalBasepoint hX) (isClosed_canonicalBasepoint hY)
  have hr := isClosedEmbedding_inr (y₀ := canonicalBasepoint hY) (isClosed_canonicalBasepoint hX)
  exact (hl.isEmbedding.isInducing.isMeagre_image hx).union
    (hr.isEmbedding.isInducing.isMeagre_image hy)

/-- A meagre wedge has meagre left summand if that summand has no isolated points. -/
theorem meagre_left (hi : ¬ HasIsolatedPoint X)
    (h : IsMeagre (univ : Set (ClosedPointWedge X Y))) : IsMeagre (univ : Set X) := by
  have hx := isClosed_canonicalBasepoint hX
  apply meagre_of_open_off_point hx (fun ho ↦ hi ⟨_, ho⟩)
    (isClosedEmbedding_inl (x₀ := canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY)).isEmbedding
    (isOpen_image_inl_of_notMem hx.isOpen_compl (by simp))
  exact of_not_not fun hn ↦ (Homeomorph.secondCategory_iff equivWedgeAt).mpr hn h

/-- A meagre wedge has meagre right summand if that summand has no isolated points. -/
theorem meagre_right (hi : ¬ HasIsolatedPoint Y)
    (h : IsMeagre (univ : Set (ClosedPointWedge X Y))) : IsMeagre (univ : Set Y) := by
  have hy := isClosed_canonicalBasepoint hY
  apply meagre_of_open_off_point hy (fun ho ↦ hi ⟨_, ho⟩)
    (isClosedEmbedding_inr (y₀ := canonicalBasepoint hY)
      (isClosed_canonicalBasepoint hX)).isEmbedding
    (isOpen_image_inr_of_notMem hy.isOpen_compl (by simp))
  exact of_not_not fun hn ↦ (Homeomorph.secondCategory_iff equivWedgeAt).mpr hn h

omit [TopologicalSpace Y] hX hY in
private theorem not_isOpen_basepoint {Z : Type*} [TopologicalSpace Z] [hZ : HasClosedPoint Z]
    [PreconnectedSpace Z] (hd : ¬ DiscreteTopology Z) :
    ¬ IsOpen ({canonicalBasepoint hZ} : Set Z) := fun ho ↦ hd <| by
  have h := (isClopen_iff.mp ⟨isClosed_canonicalBasepoint hZ, ho⟩).resolve_left
    (singleton_nonempty _).ne_empty
  have : Subsingleton Z := subsingleton_univ_iff.mp (h ▸ subsingleton_singleton)
  infer_instance

/-- A meagre wedge has meagre left summand if that summand is connected and not discrete. -/
theorem meagre_left_of_connected [PreconnectedSpace X] (hd : ¬ DiscreteTopology X)
    (h : IsMeagre (univ : Set (ClosedPointWedge X Y))) : IsMeagre (univ : Set X) := by
  have hx := isClosed_canonicalBasepoint hX
  apply meagre_of_open_off_point hx (not_isOpen_basepoint hd)
    (isClosedEmbedding_inl (x₀ := canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY)).isEmbedding
    (isOpen_image_inl_of_notMem hx.isOpen_compl (by simp))
  exact of_not_not fun hn ↦ (Homeomorph.secondCategory_iff equivWedgeAt).mpr hn h

/-- A meagre wedge has meagre right summand if that summand is connected and not discrete. -/
theorem meagre_right_of_connected [PreconnectedSpace Y] (hd : ¬ DiscreteTopology Y)
    (h : IsMeagre (univ : Set (ClosedPointWedge X Y))) : IsMeagre (univ : Set Y) := by
  have hy := isClosed_canonicalBasepoint hY
  apply meagre_of_open_off_point hy (not_isOpen_basepoint hd)
    (isClosedEmbedding_inr (y₀ := canonicalBasepoint hY)
      (isClosed_canonicalBasepoint hX)).isEmbedding
    (isOpen_image_inr_of_notMem hy.isOpen_compl (by simp))
  exact of_not_not fun hn ↦ (Homeomorph.secondCategory_iff equivWedgeAt).mpr hn h

end TopologyByExample.ClosedPointWedge
