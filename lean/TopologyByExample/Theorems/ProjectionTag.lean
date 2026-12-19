/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Operators.WedgeAt
import TopologyByExample.Spaces.TinyBundle020
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.SparseTwin031

/-!
# Attaching a two-sphere at a point fixed by a contraction

Extend the contraction by the identity on the sphere. This determines
the homology and local homotopy conditions of the attachment. Paths
in the fibres of the retraction rule out an H-space multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds WedgeAt

/-- Semilocal contractibility passes across a homotopy equivalence. -/
theorem semiContractible_of_equiv {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (e : ContinuousMap.HomotopyEquiv A B) (h : LocalHomotopy.SemiContractible B) :
    LocalHomotopy.SemiContractible A := by
  intro x
  obtain ⟨U, hu, hn⟩ := h (e.toFun x)
  let V := e.toFun ⁻¹' U
  refine ⟨V, e.toFun.continuous.continuousAt hu, ?_⟩
  let f : C(V, U) := ⟨fun v ↦ ⟨e.toFun v, v.prop⟩,
    (e.toFun.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨y, hy⟩ := (hn.comp_left f).comp_right e.invFun
  let i : C(V, A) := ⟨Subtype.val, continuous_subtypeVal⟩
  exact ⟨y, (e.left_inv.symm.comp (.refl i)).trans hy⟩

namespace Tag

/-- The sphere used to exclude H-space structures. -/
abbrev S := EuclSphere 2

variable {X : Type} [TopologicalSpace X] {s : S} {x : X}

/-- A contraction relative to the attachment point, starting at the constant map. -/
abbrev Contraction (x : X) :=
  (ContinuousMap.const X x).HomotopyRel (ContinuousMap.id X) {x}

local notation "W" => WedgeAt S X s x

private def deform (H : Contraction x) (t : I) (w : W) : W :=
  paste inl (fun y ↦ inr (H (t, y))) w

private theorem deform_inr (H : Contraction x) (t : I) (y : X) :
    deform H t (inr y : W) = inr (H (t, y)) := by
  apply paste_inr
  rw [show H (t, x) = x from H.eq_snd t rfl, inl_base, inr_base]

variable [T1Space X]

private theorem continuous_deform (H : Contraction x) :
    Continuous (fun z : I × W ↦ deform H z.1 z.2) := by
  let A : Set (I × W) := univ ×ˢ range inl
  let B : Set (I × W) := univ ×ˢ range inr
  have ha : IsClosed A :=
    isClosed_univ.prod (isClosedEmbedding_inl isClosed_singleton).isClosed_range
  have hb : IsClosed B :=
    isClosed_univ.prod (isClosedEmbedding_inr isClosed_singleton).isClosed_range
  have hab : A ∪ B = univ := by
    unfold A B
    rw [← prod_union, WedgeAt.range_inl_union_range_inr, univ_prod_univ]
  rw [← continuousOn_univ, ← hab]
  refine ContinuousOn.union_of_isClosed ?_ ?_ ha hb
  · refine continuous_snd.continuousOn.congr ?_
    rintro ⟨t, _⟩ ⟨_, u, rfl⟩
    exact paste_inl _ _ _
  · have hc : Continuous (fun z : I × W ↦
        (inr (H (z.1, retractRight z.2)) : W)) :=
      WedgeAt.continuous_inr.comp (H.continuous.comp
        (continuous_fst.prodMk (continuous_retractRight.comp continuous_snd)))
    refine hc.continuousOn.congr ?_
    rintro ⟨t, _⟩ ⟨_, p, rfl⟩
    dsimp only
    rw [deform_inr, retractRight_inr]

omit [TopologicalSpace X] [T1Space X] in
/-- The two closed pieces cover the attachment. -/
theorem parts (w : W) : w ∈ range inl ∪ range inr := by
  rw [WedgeAt.range_inl_union_range_inr]
  trivial

/-- Collapse the contractible summand to the attachment point. -/
def equiv (H : Contraction x) : ContinuousMap.HomotopyEquiv W S where
  toFun := ⟨retractLeft, continuous_retractLeft⟩
  invFun := ⟨inl, WedgeAt.continuous_inl⟩
  left_inv := by
    refine ⟨⟨⟨fun z ↦ deform H z.1 z.2, continuous_deform H⟩, ?_, ?_⟩⟩
    · intro z
      change deform H 0 z = inl (retractLeft z)
      rcases parts z with ⟨q, rfl⟩ | ⟨p, rfl⟩
      · simp [deform]
      rw [deform_inr, H.apply_zero, retractLeft_inr, inl_base]
      exact inr_base
    intro z
    change deform H 1 z = z
    rcases parts z with ⟨q, rfl⟩ | ⟨p, rfl⟩
    · simp [deform]
    rw [deform_inr, H.apply_one]
    rfl
  right_inv := by
    have eq : (⟨retractLeft, continuous_retractLeft⟩ : C(W, S)).comp
        ⟨inl, WedgeAt.continuous_inl⟩ = ContinuousMap.id S := ContinuousMap.ext retractLeft_inl
    rw [eq]

omit [T1Space X] in
/-- The retraction has path-connected fibres. -/
theorem not_hSpace (H : Contraction x) : ¬ AdmitsHSpaceStructure W := by
  have := sphere_cwComplexSpace
  have := PolishSpaces.sphere_homogeneous
  intro h
  apply sphere_not_hSpace
  refine hSpace_of_fiber_paths ⟨retractLeft, continuous_retractLeft⟩
    ⟨inl, WedgeAt.continuous_inl⟩ retractLeft_inl ?_ h
  intro z
  rcases parts z with ⟨u, rfl⟩ | ⟨p, rfl⟩
  · exact ⟨ContinuousMap.const _ (inl u), by simp, rfl, fun _ ↦ rfl⟩
  refine ⟨⟨fun t ↦ inr (H (t, p)),
    WedgeAt.continuous_inr.comp (H.continuous.comp (continuous_id.prodMk continuous_const))⟩,
    ?_, ?_, ?_⟩
  · simp
  · simp
  · intro t
    exact (retractLeft_inr _).trans (retractLeft_inr _).symm

/-- All rational Betti numbers are finite, and eventually zero. -/
theorem finite (H : Contraction x) : FiniteRationalHomology W := by
  have := sphere_cwComplexSpace
  let e := equiv (s := s) H
  obtain ⟨_, h⟩ := cw_compact_hasEuler_all S
  obtain ⟨N, hn⟩ := Filter.eventually_atTop.mp (h ℚ).bounded
  refine ⟨⟨N, fun n hN ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hn n hN
    exact (homotopyEquivSingularHomologyEquiv ℚ e n).toEquiv.subsingleton
  · have := (h ℚ).finite n
    exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ e n).symm

end Tag

end TopologyByExample.IndependentProjection
