/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowProjHom

/-!
# The homology of the blow-up

Outside the two highest degrees the homology of the blow-up is the direct sum of the homology
of the original space and that of the space of lines. In the two highest degrees we compare
the dimensions with those of the original space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology Metric Function

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

variable {M : Type} [TopologicalSpace M] {m : ℕ} (b : Ball M (m + 1))

/-- The image of the open ball. -/
noncomputable abbrev inside : Set M := b.map '' ball 0 1

theorem cover_original : inside b ∪ {centre b}ᶜ = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  by_cases h : x = centre b
  · exact Or.inl ⟨0, mem_ball_self one_pos, h.symm⟩
  · exact Or.inr h

theorem cover_blow : down b ⁻¹' inside b ∪ down b ⁻¹' {centre b}ᶜ = univ := by
  rw [← preimage_union, cover_original, preimage_univ]

section Homeomorphisms

variable [CompactSpace M] [T2Space M]

theorem nonempty_sphere : Nonempty (sphere (0 : E (m + 1)) 1) := by
  refine ⟨⟨fun _ ↦ 1, ?_⟩⟩
  rw [mem_sphere_zero_iff_norm, pi_norm_const, norm_one]

omit [CompactSpace M] in
/-- The open ball is embedded. -/
theorem exists_insideHomeo : ∃ h : ball (0 : E (m + 1)) 1 ≃ₜ inside b,
    ∀ v, (h v).val = b.map v.val := by
  let g : closedBall (0 : E (m + 1)) 1 → M := fun v ↦ b.map v.val
  have hg : Continuous g := b.cont.comp_continuous continuous_subtypeVal fun v ↦ v.property
  have : CompactSpace (closedBall (0 : E (m + 1)) 1) :=
    isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have hin (v : closedBall (0 : E (m + 1)) 1) (hv : g v ∈ inside b) : v.val ∈ ball 0 1 := by
    rcases (mem_closedBall.mp v.property).lt_or_eq with h | h
    · exact h
    · exact (b.sep v.val h hv).elim
  have hbij : Bijective ((inside b).restrictPreimage g) := by
    constructor
    · intro v w h
      exact Subtype.ext (Subtype.ext (b.inj (hin _ v.property) (hin _ w.property)
        (congrArg Subtype.val h)))
    · rintro ⟨x, v, hv, rfl⟩
      exact ⟨⟨⟨v, ball_subset_closedBall hv⟩, ⟨v, hv, rfl⟩⟩, rfl⟩
  let h := (isHomeomorph_iff_continuous_isClosedMap_bijective.mpr
    ⟨hg.restrictPreimage, hg.isClosedMap.restrictPreimage _, hbij⟩).homeomorph
  let k : ball (0 : E (m + 1)) 1 ≃ₜ (g ⁻¹' inside b) :=
    { toFun := fun v ↦ ⟨⟨v.val, ball_subset_closedBall v.property⟩, ⟨v.val, v.property, rfl⟩⟩
      invFun := fun v ↦ ⟨v.val.val, hin _ v.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _ }
  exact ⟨k.trans h, fun _ ↦ rfl⟩

omit [CompactSpace M] in
theorem contractible_inside : ContractibleSpace (inside b) := by
  obtain ⟨h, -⟩ := exists_insideHomeo b
  have : ContractibleSpace (ball (0 : E (m + 1)) 1) :=
    (convex_ball (0 : E (m + 1)) 1).contractibleSpace ⟨0, mem_ball_self one_pos⟩
  exact h.symm.contractibleSpace

omit [CompactSpace M] in
/-- The punctured ball is a homotopy sphere. -/
theorem exists_interEquiv : Nonempty (ContinuousMap.HomotopyEquiv
    (inside b ∩ {centre b}ᶜ : Set M) (EuclSphere (2 * m + 1))) := by
  obtain ⟨h, hh⟩ := exists_insideHomeo b
  let u : E (m + 1) ≃ₜ ball (0 : E (m + 1)) 1 := Homeomorph.unitBall
  let g := u.trans h
  have g0 : (g 0).val = centre b := by
    exact (hh _).trans (congrArg b.map Homeomorph.coe_unitBall_apply_zero)
  have h0 (v : E (m + 1)) : (g v).val = centre b ↔ v = 0 := by
    rw [← g0]
    exact ⟨fun e ↦ g.injective (Subtype.ext e), fun e ↦ by rw [e]⟩
  let i : (inside b ∩ {centre b}ᶜ : Set M) ≃ₜ ({0}ᶜ : Set (E (m + 1))) :=
    { toFun := fun y ↦ ⟨g.symm ⟨y.val, y.property.1⟩, fun e ↦ y.property.2 (by
        have := (h0 _).mpr e
        rwa [g.apply_symm_apply] at this)⟩
      invFun := fun v ↦ ⟨(g v.val).val, (g v.val).property, fun e ↦ v.property ((h0 _).mp e)⟩
      left_inv := fun y ↦ by
        have e := congrArg Subtype.val (g.apply_symm_apply ⟨y.val, y.property.1⟩)
        exact Subtype.ext e
      right_inv := fun v ↦ Subtype.ext (g.symm_apply_apply _)
      continuous_toFun :=
        (g.symm.continuous.comp (continuous_subtypeVal.subtype_mk _)).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.comp
        (g.continuous.comp continuous_subtypeVal)).subtype_mk _ }
  exact ⟨i.toHomotopyEquiv.trans
    ((puncturedEquiv (m + 1)).trans (roundSphere m).toHomotopyEquiv)⟩

omit [T2Space M] in
/-- The neighbourhood of the space of lines contracts to it. -/
theorem exists_linesEquiv : Nonempty (ContinuousMap.HomotopyEquiv
    (down b ⁻¹' inside b) (CP m)) :=
  ⟨((Homeomorph.setCongr (side_preimage b).symm).trans (sideHomeo b)).toHomotopyEquiv.trans
    (hyperplaneEquiv m)⟩

/-- Off the centre the space is unchanged. -/
theorem exists_outsideHomeo : ∃ h : (down b ⁻¹' {centre b}ᶜ) ≃ₜ ({centre b}ᶜ : Set M),
    ∀ z, (h z).val = down b z.val :=
  have := nonempty_sphere (m := m)
  ⟨downHomeo b, fun _ ↦ rfl⟩

end Homeomorphisms

section Homology

variable [CompactSpace M] [T2Space M] (R : Type) [CommRing R]

omit [CompactSpace M] in
theorem isOpen_centre : IsOpen ({centre b}ᶜ : Set M) := isClosed_singleton.isOpen_compl

omit [CompactSpace M] in
theorem inside_vanish (j : ℕ) (hj : 1 ≤ j) : Subsingleton (SingularHomology R (inside b) j) :=
  have := contractible_inside b
  contractible_singularHomology_subsingleton R hj

omit [CompactSpace M] in
theorem inter_vanish (j : ℕ) (hj : 1 ≤ j) (h : j ≠ 2 * m + 1) :
    Subsingleton (SingularHomology R (inside b ∩ {centre b}ᶜ : Set M) j) := by
  obtain ⟨e⟩ := exists_interEquiv b
  have := singularHomology_euclSphere_subsingleton R (2 * m + 1) (by omega) j (by omega) h
  exact (homotopyEquivSingularHomologyEquiv R e j).toEquiv.subsingleton

theorem inter_vanish_blow (j : ℕ) (hj : 1 ≤ j) (h : j ≠ 2 * m + 1) : Subsingleton
    (SingularHomology R (down b ⁻¹' inside b ∩ down b ⁻¹' {centre b}ᶜ : Set (Space b)) j) := by
  obtain ⟨e, he⟩ := exists_outsideHomeo b
  have := inter_vanish b R j hj h
  exact (homotopyEquivSingularHomologyEquiv R
    (interHomeo (inside b) e he).toHomotopyEquiv j).toEquiv.subsingleton

omit [CompactSpace M] in
theorem inter_connected : PathConnectedSpace (inside b ∩ {centre b}ᶜ : Set M) := by
  obtain ⟨e⟩ := exists_interEquiv b
  have := euclSphere_pathConnected (2 * m)
  exact pathConnectedSpace_of_homotopyEquiv e

theorem inter_connected_blow : PathConnectedSpace
    (down b ⁻¹' inside b ∩ down b ⁻¹' {centre b}ᶜ : Set (Space b)) := by
  obtain ⟨e, he⟩ := exists_outsideHomeo b
  have := inter_connected b
  exact pathConnectedSpace_of_homotopyEquiv (interHomeo (inside b) e he).toHomotopyEquiv

omit [CompactSpace M] in
theorem in_injective (j : ℕ) (h : j ≠ 2 * m + 1) :
    Injective (mayerVietorisIn R (inside b) ({centre b}ᶜ : Set M) j) := by
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · have := inter_connected b
    exact in_injective_of_connected R
  · have := inter_vanish b R j hj h
    exact in_injective_of_subsingleton R j

theorem in_injective_blow (j : ℕ) (h : j ≠ 2 * m + 1) :
    Injective (mayerVietorisIn R (down b ⁻¹' inside b) (down b ⁻¹' {centre b}ᶜ) j) := by
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · have := inter_connected_blow b
    exact in_injective_of_connected R
  · have := inter_vanish_blow b R j hj h
    exact in_injective_of_subsingleton R j

/-- In the other degrees the homology is a direct sum. -/
theorem homology_sum (j : ℕ) (h1 : j ≠ 2 * m + 1) (h2 : j + 1 ≠ 2 * m + 1) :
    Nonempty ((SingularHomology R (CP m) (j + 1) × SingularHomology R M (j + 1)) ≃ₗ[R]
      SingularHomology R (Space b) (j + 1)) := by
  have ho := b.isOpen_image
  have hv := isOpen_centre b
  have a1 := inter_vanish b R (j + 1) (by omega) h2
  have a2 := inter_vanish_blow b R (j + 1) (by omega) h2
  have a3 := inside_vanish b R (j + 1) (by omega)
  let e1 := outEquiv R ho hv (cover_original b) j (in_injective b R j h1)
  let e2 := outEquiv R (ho.preimage (down b).continuous) (hv.preimage (down b).continuous)
    (cover_blow b) j (in_injective_blow b R j h1)
  obtain ⟨u⟩ := exists_linesEquiv b
  obtain ⟨v, -⟩ := exists_outsideHomeo b
  let : Unique (SingularHomology R (inside b) (j + 1)) :=
    ⟨⟨0⟩, fun _ ↦ Subsingleton.elim _ _⟩
  let e3 : SingularHomology R ({centre b}ᶜ : Set M) (j + 1) ≃ₗ[R] SingularHomology R M (j + 1) :=
    (LinearEquiv.uniqueProd (M₂ := SingularHomology R (inside b) (j + 1))).symm.trans e1
  exact ⟨((homotopyEquivSingularHomologyEquiv R u (j + 1)).symm.prodCongr
    (e3.symm.trans (homotopyEquivSingularHomologyEquiv R v.toHomotopyEquiv (j + 1)).symm)).trans
      e2⟩

omit [T2Space M] in
theorem lines_vanish (j : ℕ) (hj : 1 ≤ j) (h : Odd j ∨ 2 * m < j) :
    Subsingleton (SingularHomology R (down b ⁻¹' inside b) j) := by
  obtain ⟨u⟩ := exists_linesEquiv b
  have := (homology_projective R m).1 j hj h
  exact (homotopyEquivSingularHomologyEquiv R u j).toEquiv.subsingleton

/-- One degree below the dimension. -/
theorem homology_below : Subsingleton (SingularHomology R (Space b) (2 * m + 1)) ↔
    Subsingleton (SingularHomology R M (2 * m + 1)) := by
  have ho := b.isOpen_image
  have hv := isOpen_centre b
  obtain ⟨e, he⟩ := exists_outsideHomeo b
  have a1 := inside_vanish b R (2 * m + 1) (by omega)
  have a2 := lines_vanish b R (2 * m + 1) (by omega) (Or.inl ⟨m, rfl⟩)
  rw [subsingleton_iff_cross R ho hv (cover_original b) (2 * m) (in_injective b R _ (by omega)),
    subsingleton_iff_cross R (ho.preimage (down b).continuous)
      (hv.preimage (down b).continuous) (cover_blow b) (2 * m)
      (in_injective_blow b R _ (by omega))]
  exact cross_surjective_iff R (down b) e he _

/-- In the highest degree the dimension is unchanged. -/
theorem homology_top [Module.Finite ℚ (SingularHomology ℚ M (2 * m + 1 + 1))]
    [Module.Finite ℚ (SingularHomology ℚ (Space b) (2 * m + 1 + 1))] :
    Module.finrank ℚ (SingularHomology ℚ (Space b) (2 * m + 1 + 1)) =
      Module.finrank ℚ (SingularHomology ℚ M (2 * m + 1 + 1)) := by
  have ho := b.isOpen_image
  have hv := isOpen_centre b
  obtain ⟨e, he⟩ := exists_outsideHomeo b
  have a1 := inside_vanish b ℚ (2 * m + 1) (by omega)
  have a2 := lines_vanish b ℚ (2 * m + 1) (by omega) (Or.inl ⟨m, rfl⟩)
  have a3 := inside_vanish b ℚ (2 * m + 1 + 1) (by omega)
  have a4 := lines_vanish b ℚ (2 * m + 1 + 1) (by omega) (Or.inr (by omega))
  have a5 := inter_vanish b ℚ (2 * m + 1 + 1) (by omega) (by omega)
  have a6 := inter_vanish_blow b ℚ (2 * m + 1 + 1) (by omega) (by omega)
  rw [finrank_above ho hv (cover_original b) (2 * m + 1),
    finrank_above (ho.preimage (down b).continuous) (hv.preimage (down b).continuous)
      (cover_blow b) (2 * m + 1), cross_finrank_ker (down b) e he,
    (homotopyEquivSingularHomologyEquiv ℚ e.toHomotopyEquiv (2 * m + 1 + 1)).finrank_eq]

theorem path_projective (m : ℕ) : PathConnectedSpace (CP m) := by
  have := euclSphere_pathConnected (2 * m)
  have h1 : PathConnectedSpace ({0}ᶜ : Set (E (m + 1))) := pathConnectedSpace_of_homotopyEquiv
    ((puncturedEquiv (m + 1)).trans (roundSphere m).toHomotopyEquiv)
  let f : ({0}ᶜ : Set (E (m + 1))) → CP m := fun v ↦ Projectivization.mk ℂ v.val v.property
  have hf : Continuous f := Projectivization.continuous_mk continuous_subtypeVal _
  refine Surjective.pathConnectedSpace (f := f) (fun y ↦ ⟨⟨y.rep, y.rep_ne_zero⟩, ?_⟩) hf
  exact y.mk_rep

/-- The blow-up of a connected space is connected. -/
theorem connected_blow [PreconnectedSpace M] : PreconnectedSpace (Space b) := by
  rw [preconnectedSpace_iff_clopen]
  have hU : IsPreconnected (down b ⁻¹' inside b) := by
    obtain ⟨u⟩ := exists_linesEquiv b
    have := path_projective m
    have := pathConnectedSpace_of_homotopyEquiv u
    exact isPreconnected_iff_preconnectedSpace.mpr inferInstance
  obtain ⟨e, he⟩ := exists_outsideHomeo b
  have key (S : Set (Space b)) (hS : IsClopen S) (h : S ∩ (down b ⁻¹' inside b) = ∅) :
      S = ∅ := by
    have hp (q : Space b) (hq : q ∈ S) : q ∈ down b ⁻¹' {centre b}ᶜ := by
      intro h1
      have : q ∈ S ∩ (down b ⁻¹' inside b) :=
        ⟨hq, 0, mem_ball_self one_pos, (show down b q = centre b from h1).symm⟩
      rw [h] at this
      exact this
    have h1 : IsClosed (down b '' S) := (down b).continuous.isClosedMap _ hS.isClosed
    have h2 : IsOpen (down b '' S) := by
      have h3 : down b '' S = Subtype.val '' (e '' (Subtype.val ⁻¹' S)) := by
        ext x
        constructor
        · rintro ⟨q, hq, rfl⟩
          exact ⟨e ⟨q, hp q hq⟩, ⟨⟨q, hp q hq⟩, hq, rfl⟩, he _⟩
        · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩
          exact ⟨q.val, hq, (he q).symm⟩
      rw [h3]
      exact (isOpen_centre b).isOpenEmbedding_subtypeVal.isOpenMap _
        (e.isOpenMap _ (hS.isOpen.preimage continuous_subtypeVal))
    rcases isClopen_iff.mp ⟨h1, h2⟩ with h3 | h3
    · exact image_eq_empty.mp h3
    · obtain ⟨q, hq, h4⟩ : centre b ∈ down b '' S := h3 ▸ mem_univ _
      exact (hp q hq h4).elim
  intro S hS
  rcases (down b ⁻¹' inside b).eq_empty_or_nonempty with h | h
  · refine Or.inl (key S hS ?_)
    rw [h, inter_empty]
  rcases disjoint_or_subset_of_isClopen hU hS with h1 | h1
  rotate_left
  · right
    refine compl_empty_iff.mp (key Sᶜ hS.compl ?_)
    exact disjoint_iff_inter_eq_empty.mp (disjoint_compl_left_iff_subset.mpr h1)
  · exact Or.inl (key S hS (disjoint_iff_inter_eq_empty.mp h1.symm))

end Homology

end TopologyByExample.OpenProblems.Resolved.BlowUp
