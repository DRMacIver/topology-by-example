/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Prism
import TopologyByExample.Theorems.PathToArc

/-!
# Compact stars with arbitrary index set

Take the union of the coordinate axes in a Tychonoff cube. This is a
closed subspace. It contracts onto every point while fixing that point,
giving local path connectedness by the tube lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.PilotCompactStar

/-- Points with at most one nonzero coordinate. -/
@[expose] def axes (J : Type) : Set (J → I) := {x | ∀ i j, x i ≠ 0 → x j ≠ 0 → i = j}

/-- The compact star with arms indexed by `J`. -/
abbrev Space (J : Type) := ↥(axes J)

/-- The product of a compact star and an interval. -/
abbrev Cylinder (J : Type) := Space J × I

variable {J : Type}

/-- The common point of all the axes. -/
@[expose] def origin : Space J := ⟨fun _ ↦ 0, fun _ _ h ↦ (h rfl).elim⟩

instance : Nonempty (Space J) := ⟨origin⟩

/-- Closedness can be checked two coordinates at a time. -/
theorem isClosed_axes : IsClosed (axes J) := by
  have he : axes J = ⋂ i : J, ⋂ j : J, ⋂ _ : i ≠ j,
      {x : J → I | x i = 0} ∪ {x : J → I | x j = 0} := by
    ext x
    simp only [axes, mem_ofPred, mem_iInter, mem_union]
    exact ⟨fun h i j hn ↦ or_iff_not_imp_left.mpr fun hi ↦
      by_contra fun hj ↦ hn (h i j hi hj), fun h i j hi hj ↦
      by_contra fun hn ↦ (h i j hn).elim hi hj⟩
  rw [he]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_eq (continuous_apply j) continuous_const)

instance : CompactSpace (Space J) := isCompact_iff_compactSpace.mp isClosed_axes.isCompact

/-- Projection to one coordinate. -/
@[expose] def proj (i : J) : C(Space J, I) :=
  ⟨fun x ↦ x.val i, (continuous_apply i).comp continuous_subtypeVal⟩

open Classical in
/-- The copy of the interval on a particular arm. -/
@[expose] def arm (i : J) : C(I, Space J) where
  toFun t := ⟨fun j ↦ if j = i then t else 0, by
    intro j k hj hk
    by_cases e : j = i
    · by_cases d : k = i
      · exact e.trans d.symm
      exact (hk (ite_eq_right d)).elim
    exact (hj (ite_eq_right e)).elim⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro j
    by_cases he : j = i
    · simp only [ite_eq_left he]; exact continuous_id
    · simp only [ite_eq_right he]; exact continuous_const

/-- The distinguished coordinate recovers the position along an arm. -/
@[simp] theorem proj_arm (i : J) (t : I) : proj i (arm i t) = t :=
  ite_eq_left rfl

/-- Every other coordinate on an arm is zero. -/
theorem proj_other {i j : J} (h : i ≠ j) (t : I) : proj i (arm j t) = 0 :=
  ite_eq_right h

/-- All arms contain the origin. -/
@[simp] theorem arm_zero (i : J) : arm i 0 = origin := by
  apply Subtype.ext
  funext j
  change proj j (arm i 0) = 0
  rcases eq_or_ne j i with rfl | h
  · exact proj_arm _ _
  exact proj_other h _

/-- Each arm is embedded. -/
theorem embedding_arm (i : J) : IsEmbedding (arm i) :=
  .of_leftInverse (f := proj i) (proj_arm i) (proj i).continuous (arm i).continuous

/-- A nonzero coordinate determines the point. -/
theorem arm_proj {x : Space J} {i : J} (hi : proj i x ≠ 0) : arm i (proj i x) = x := by
  apply Subtype.ext
  funext j
  change proj j (arm i _) = proj j x
  rcases eq_or_ne j i with rfl | h
  · exact proj_arm _ _
  rw [proj_other h]
  exact Eq.symm (by_contra fun hj ↦ h (x.property j i hj hi))

variable [Nonempty J]

instance : Nontrivial (Space J) := (embedding_arm (Classical.arbitrary J)).injective.nontrivial

/-- Every point lies on some arm. -/
theorem cover (x : Space J) : ∃ i t, x = arm i t := by
  by_cases h : ∀ i, proj i x = 0
  · exact ⟨Classical.arbitrary J, 0, (Subtype.ext (funext h)).trans (arm_zero _).symm⟩
  obtain ⟨i, hi⟩ := not_forall.mp h
  exact ⟨i, _, (arm_proj hi).symm⟩

omit [Nonempty J] in
private def liftArm (i : J) (u : I) :
    (ContinuousMap.const (Space J) (arm i u)).HomotopyRel ((arm i).comp (proj i)) {arm i u} where
  toFun p := arm i (Icc.convexComb u (proj i p.2) p.1)
  continuous_toFun := (arm i).continuous.comp (Icc.continuous_convexComb_prod.comp
    (continuous_const.prodMk (((proj i).continuous.comp continuous_snd).prodMk continuous_fst)))
  map_zero_left := by intro x; simp
  map_one_left := by intro x; simp
  prop' := by
    rintro t x (rfl : x = arm i u)
    simp [Icc.convexComb_eq]

open Classical in
omit [Nonempty J] in
private def liftAxes (i : J) (u : I) :
    ((arm i).comp (proj i)).HomotopyRel (ContinuousMap.id (Space J)) {arm i u} where
  toFun p := ⟨fun j ↦ if j = i then proj j p.2 else Icc.convexComb 0 (proj j p.2) p.1, by
    intro j k hj hk
    apply p.2.property j k
    · intro e
      have h : proj j p.2 = 0 := e
      exact hj (by simp [h, Icc.convexComb_eq])
    intro e
    have h : proj k p.2 = 0 := e
    exact hk (by simp [h, Icc.convexComb_eq])⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro j
    by_cases h : j = i
    · simp only [ite_eq_left h]
      exact (proj j).continuous.comp continuous_snd
    simp only [ite_eq_right h]
    exact Icc.continuous_convexComb_prod.comp
      (continuous_const.prodMk (((proj j).continuous.comp continuous_snd).prodMk continuous_fst))
  map_zero_left := by
    intro x
    apply Subtype.ext
    funext j
    by_cases h : j = i
    · subst j
      simp only [ite_true, ContinuousMap.comp_apply]
      exact (proj_arm _ _).symm
    simp only [ite_eq_right h, Icc.convexComb_zero]
    exact (proj_other h _).symm
  map_one_left := by
    intro x
    apply Subtype.ext
    funext j
    simp [proj]
  prop' := by
    rintro t x (rfl : x = arm i u)
    apply Subtype.ext
    funext j
    change (if j = i then proj j (arm i u) else Icc.convexComb 0 (proj j (arm i u)) t) =
      proj j (arm i (proj i (arm i u)))
    by_cases h : j = i
    · rw [ite_eq_left h, proj_arm]
    simp only [ite_eq_right h, proj_other h, Icc.convexComb_eq]

/-- Shrink all other arms while fixing the chosen arm, then contract that arm
to the chosen point. The displayed homotopy runs in reverse. -/
def pointed (x : Space J) :
    (ContinuousMap.const (Space J) x).HomotopyRel (ContinuousMap.id (Space J)) {x} := by
  apply Classical.choice
  obtain ⟨i, u, rfl⟩ := cover x
  exact ⟨(liftArm i u).trans (liftAxes i u)⟩

instance : ContractibleSpace (Space J) :=
  ⟨⟨{ toFun := ContinuousMap.const (Space J) ()
      invFun := ContinuousMap.const Unit origin
      left_inv := ⟨(pointed origin).toHomotopy⟩
      right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- Tracks of the pointed contraction stay inside a prescribed open set
for all sufficiently nearby starting points. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (Space J) := by
  apply locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr
  intro x U hu
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  let H := pointed y
  have hs : univ ×ˢ {y} ⊆ H ⁻¹' U := by
    rintro ⟨t, z⟩ ⟨_, hz⟩
    have : z = y := hz
    subst z
    rw [mem_preimage, H.eq_snd t rfl]
    exact (show JoinedIn U x y from hy).target_mem
  obtain ⟨A, B, _, hb, ha', hb', h⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton (hu.preimage H.continuous) hs
  refine Filter.mem_of_superset (hb.mem_nhds (hb' rfl)) fun z hz ↦ ?_
  exact (show JoinedIn U x y from hy).trans
    ⟨H.toHomotopy.evalAt z, fun t ↦ h ⟨ha' (mem_univ t), hz⟩⟩

/-- The compact star is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace (Space J) := by
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := Space J)
  infer_instance

/-- Open arc-connected sets form a basis. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace (Space J) := by
  have := locallyPathConnectedSpace (J := J)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := Space J)
  infer_instance

end TopologyByExample.PilotCompactStar
