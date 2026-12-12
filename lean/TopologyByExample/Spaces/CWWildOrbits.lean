/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildWedge

/-!
# Orbits in a wedge at a unique cut point

If two connected summands have no cut points, every homeomorphism of the wedge
fixes the gluing point. A homeomorphism taking one point of the punctured
second summand to another preserves that summand. Thus infinitely many orbits
of the summand remain distinct in the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open WedgeAt

instance nontrivial (f : C(I, I)) : Nontrivial (Cylinder f) :=
  ⟨base f 0, base f 1, fun h ↦ zero_ne_one (congrArg proj h)⟩

/-- A surjective attaching map ensures that the cylinder has no cut points. -/
theorem no_cut {f : C(I, I)} (hf : Surjective f) (p : Cylinder f) :
    IsPreconnected ({p}ᶜ : Set (Cylinder f)) := by
  let q : I × I → Cylinder f := fun z ↦ sheet f z.1 z.2
  have hq : Surjective q := by
    rintro ⟨_, (⟨x, rfl⟩ | ⟨z, rfl⟩)⟩
    · obtain ⟨t, rfl⟩ := hf x
      exact ⟨(t, 0), sheet_zero _⟩
    · exact ⟨z, rfl⟩
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  rw [← image_preimage_eq ({p}ᶜ : Set (Cylinder f)) hq]
  refine IsPreconnected.image ?_ q continuous_sheet.continuousOn
  by_cases hp : ht p = 0
  · have h := isPreconnected_univ (α := I) |>.prod (isPreconnected_Ioi (a := (0 : I)))
    apply h.subset_closure
    · intro z hz he
      have h0 : z.2 = 0 := (congrArg ht (show q z = p from he)).trans hp
      exact (show 0 < z.2 from hz.2).ne' h0
    rw [closure_prod_eq, closure_univ, closure_Ioi' (show (Ioi (0 : I)).Nonempty from
      ⟨1, zero_lt_one⟩)]
    exact fun _ _ ↦ ⟨trivial, unitInterval.nonneg'⟩
  obtain ⟨⟨t, h⟩, rfl⟩ := hq p
  have he : q ⁻¹' ({q (t,h)}ᶜ : Set (Cylinder f)) = {(t,h)}ᶜ := by
    ext ⟨s, k⟩
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
    apply not_congr
    refine ⟨fun e ↦ ?_, congrArg q⟩
    have e' : k = h := congrArg ht e
    subst k
    have heq := congrArg ratio e
    change ratio (sheet f s h) = ratio (sheet f t h) at heq
    rw [ratio_sheet (show h ≠ 0 from hp), ratio_sheet (show h ≠ 0 from hp)] at heq
    exact Prod.ext (Subtype.ext heq) rfl
  rw [he]
  exact prod_compl_singleton_isPreconnected _ _

/-- The oscillating cylinder has no cut points. -/
theorem oscillating_no_cut (p : OscillatingCylinder) :
    IsPreconnected ({p}ᶜ : Set OscillatingCylinder) := by
  refine no_cut (fun y ↦ intermediate_value_univ 0 1 teeth.continuous ?_) p
  rw [teeth_zero, teeth_one]
  exact ⟨unitInterval.nonneg', unitInterval.le_one'⟩

variable {X Y : Type} {x : X} {y : Y}

private abbrev L (x : X) (y : Y) : Set (WedgeAt X Y x y) := inl '' {x}ᶜ
private abbrev R (x : X) (y : Y) : Set (WedgeAt X Y x y) := inr '' {y}ᶜ

private theorem sides : L x y ∪ R x y = ({glue}ᶜ : Set (WedgeAt X Y x y)) := by
  ext z
  constructor
  · rintro (⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩) he
    · exact hu (inl_injective (he.trans inl_base.symm))
    · exact hv (inr_injective (he.trans inr_base.symm))
  · intro h
    cases z with
    | glue => exact (h rfl).elim
    | left u => exact Or.inl ⟨_, u.property, inl_of_ne u.property⟩
    | right v => exact Or.inr ⟨_, v.property, inr_of_ne v.property⟩

private theorem disjoint : Disjoint (L x y) (R x y) := by
  apply Set.disjoint_left.mpr
  rintro _ ⟨_, hu, rfl⟩ ⟨_, _, he⟩
  exact hu (inl_eq_inr_iff.mp he.symm).1

variable [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y]

omit [T1Space Y] in
private theorem openL : IsOpen (L x y) :=
  isOpen_image_inl_of_notMem isClosed_singleton.isOpen_compl (by simp)

omit [T1Space X] in
private theorem openR : IsOpen (R x y) :=
  isOpen_image_inr_of_notMem isClosed_singleton.isOpen_compl (by simp)

variable [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X] [PreconnectedSpace Y]
  (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X))
  (hy : ∀ z : Y, IsPreconnected ({z}ᶜ : Set Y))


omit [Nontrivial X] [Nontrivial Y] [T1Space X] [T1Space Y] in
/-- A cut point of a wedge is either the gluing point or a cut point on one side. -/
theorem cut_cases (z₀ : WedgeAt X Y x y)
    (hc : ¬IsPreconnected ({z₀}ᶜ : Set (WedgeAt X Y x y))) :
    z₀ = glue ∨ (∃ a : X, z₀ = inl a ∧ ¬IsPreconnected ({a}ᶜ : Set X)) ∨
      (∃ b : Y, z₀ = inr b ∧ ¬IsPreconnected ({b}ᶜ : Set Y)) := by
  by_cases he : z₀ = glue
  · exact Or.inl he
  have hm : z₀ ∈ L x y ∪ R x y := by rw [sides]; exact he
  rcases hm with ⟨a, ha, heq⟩ | ⟨b, hb, heq⟩
  · refine Or.inr (Or.inl ⟨a, heq.symm, fun ha' ↦ hc ?_⟩)
    rw [← heq]
    have he' : ({inl a}ᶜ : Set (WedgeAt X Y x y)) = inl '' {a}ᶜ ∪ inr '' univ := by
      ext z
      constructor
      · intro hz
        have hz' : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
        rcases hz' with ⟨u, rfl⟩ | ⟨v, rfl⟩
        · exact Or.inl ⟨u, fun h ↦ hz (congrArg inl h), rfl⟩
        · exact Or.inr ⟨v, trivial, rfl⟩
      rintro (⟨_, hu, rfl⟩ | ⟨_, _, rfl⟩) hz
      · exact hu (inl_injective hz)
      · exact ha (inl_eq_inr_iff.mp hz.symm).1
    rw [he']
    exact (ha'.image _ WedgeAt.continuous_inl.continuousOn).union'
      ⟨glue, ⟨x, Ne.symm ha, inl_base⟩, ⟨y, trivial, inr_base⟩⟩
      (isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn)
  · refine Or.inr (Or.inr ⟨b, heq.symm, fun hb' ↦ hc ?_⟩)
    rw [← heq]
    have he' : ({inr b}ᶜ : Set (WedgeAt X Y x y)) = inl '' univ ∪ inr '' {b}ᶜ := by
      ext z
      constructor
      · intro hz
        have hz' : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
        rcases hz' with ⟨u, rfl⟩ | ⟨v, rfl⟩
        · exact Or.inl ⟨u, trivial, rfl⟩
        · exact Or.inr ⟨v, fun h ↦ hz (congrArg inr h), rfl⟩
      rintro (⟨_, _, rfl⟩ | ⟨_, hv, rfl⟩) hz
      · exact hb (inl_eq_inr_iff.mp hz).2
      · exact hv (inr_injective hz)
    rw [he']
    exact (isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn).union'
      ⟨glue, ⟨x, trivial, inl_base⟩, ⟨y, Ne.symm hb, inr_base⟩⟩
      (hb'.image _ WedgeAt.continuous_inr.continuousOn)

/-- A displaced gluing point must map to a cut point of one of the summands. -/
theorem glue_cut (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y) :
    e glue = glue ∨ (∃ a : X, e glue = inl a ∧ ¬IsPreconnected ({a}ᶜ : Set X)) ∨
      (∃ b : Y, e glue = inr b ∧ ¬IsPreconnected ({b}ᶜ : Set Y)) := by
  have hg : ¬IsPreconnected ({glue}ᶜ : Set (WedgeAt X Y x y)) := by
    intro h
    rw [← sides] at h
    obtain ⟨u, hu⟩ := exists_ne x
    obtain ⟨v, hv⟩ := exists_ne y
    have ul : inl u ∈ L x y := ⟨u, hu, rfl⟩
    have vr : inr v ∈ R x y := ⟨v, hv, rfl⟩
    exact Set.disjoint_left.mp disjoint ul
      (h.subset_right_of_subset_union openL openR disjoint Subset.rfl
        ⟨_, Or.inr vr, vr⟩ (Or.inl ul))
  have hc : ¬IsPreconnected ({e glue}ᶜ : Set (WedgeAt X Y x y)) := by
    intro h
    apply hg
    have hi := h.image e.symm e.symm.continuous.continuousOn
    change IsPreconnected (e.symm.toEquiv '' _ ) at hi
    rw [Equiv.image_compl, image_singleton] at hi
    simpa using hi
  exact cut_cases _ hc

include hx hy in
/-- In a wedge of connected nontrivial spaces without cut points, the gluing point
is fixed by every homeomorphism. -/
theorem fixes (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y) : e glue = glue := by
  rcases glue_cut e with he | ⟨z, _, h⟩ | ⟨z, _, h⟩
  · exact he
  · exact (h (hx z)).elim
  · exact (h (hy z)).elim

omit [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X] [PreconnectedSpace Y] in
include hy in
private theorem preserves_side (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y)
    (hg : e glue = glue) {u v : Y} (he : e (inr u) = inr v) (hv : v ≠ y) (z : Y) :
    inr (retractRight (e (inr z))) = e (inr z) := by
  have hu : u ≠ y := by
    rintro rfl
    rw [inr_base, hg] at he
    exact hv (inr_injective (he.symm.trans inr_base.symm))
  by_cases h : z = y
  · rw [h, inr_base, hg]; exact inr_base
  have hp : IsPreconnected (e '' R x y) :=
    ((hy y).image _ WedgeAt.continuous_inr.continuousOn).image _ e.continuous.continuousOn
  have hsub : e '' R x y ⊆ L x y ∪ R x y := by
    rw [sides]
    rintro _ ⟨w, hw, rfl⟩ heq
    have hw' : w ∈ L x y ∪ R x y := Or.inr hw
    rw [sides] at hw'
    exact hw' (e.injective (heq.trans hg.symm))
  have hr := hp.subset_right_of_subset_union openL openR disjoint hsub
    ⟨inr v, ⟨inr u, ⟨u, hu, rfl⟩, he⟩, v, hv, rfl⟩
  obtain ⟨t, _, ht⟩ := hr (mem_image_of_mem e (show inr z ∈ R x y from ⟨z, h, rfl⟩))
  rw [← ht, retractRight_inr]

omit [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X] [PreconnectedSpace Y] in
include hy in
/-- A homeomorphism fixing the gluing point cannot merge distinct orbits on the right. -/
theorem restrict_orbit (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y)
    (hg : e glue = glue) {u v : Y} (he : e (inr u) = inr v) : ∃ h : Y ≃ₜ Y, h u = v := by
  by_cases hu : u = y
  · rw [hu, inr_base, hg] at he
    exact ⟨Homeomorph.refl _, hu.trans (inr_injective (inr_base.trans he))⟩
  have hv : v ≠ y := by
    rintro rfl
    rw [inr_base] at he
    exact hu (inr_injective ((e.injective (he.trans hg.symm)).trans inr_base.symm))
  refine ⟨{
    toFun := fun z ↦ retractRight (e (inr z))
    invFun := fun z ↦ retractRight (e.symm (inr z))
    left_inv := fun z ↦ by
      dsimp only
      rw [preserves_side hy e hg he hv, e.symm_apply_apply, retractRight_inr]
    right_inv := fun z ↦ by
      dsimp only
      rw [preserves_side hy e.symm (e.symm_apply_eq.mpr hg.symm)
        (e.symm_apply_eq.mpr he.symm) hu,
        e.apply_symm_apply, retractRight_inr]
    continuous_toFun := continuous_retractRight.comp (e.continuous.comp WedgeAt.continuous_inr)
    continuous_invFun := continuous_retractRight.comp
      (e.symm.continuous.comp WedgeAt.continuous_inr) }, ?_⟩
  change retractRight (e (inr u)) = v
  rw [he, retractRight_inr]

include hx hy in
/-- Distinct orbits in the second summand remain distinct in the wedge. -/
theorem wedge_infinite_orbits (hinf : ¬FinitelyManyOrbitsSpace Y) :
    ¬FinitelyManyOrbitsSpace (WedgeAt X Y x y) := by
  intro h
  have := h.out
  let F : Quotient (homeoOrbitSetoid Y) → Quotient (homeoOrbitSetoid (WedgeAt X Y x y)) :=
    fun q ↦ Quotient.mk _ (inr q.out)
  apply hinf
  refine ⟨Finite.of_injective F ?_⟩
  intro p q he
  obtain ⟨e, he⟩ := Quotient.exact he
  have h' : Quotient.mk (homeoOrbitSetoid Y) p.out = Quotient.mk _ q.out :=
    Quotient.sound (restrict_orbit hy e (fixes hx hy e) he)
  simpa using h'

include hy in
/-- If the left summand has only finitely many cut points, infinitely many orbits on
the right still force infinitely many orbits on the wedge. -/
theorem infinite_of_finite_cuts (hX : {a : X | ¬IsPreconnected ({a}ᶜ : Set X)}.Finite)
    (hinf : ¬FinitelyManyOrbitsSpace Y) : ¬FinitelyManyOrbitsSpace (WedgeAt X Y x y) := by
  intro h
  obtain ⟨S, hS, hrep⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  let T : Set (WedgeAt X Y x y) := insert glue (inl '' {a : X | ¬IsPreconnected ({a}ᶜ : Set X)})
  have ht : T.Finite := (hX.image inl).insert _
  have hm (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y) : e glue ∈ T := by
    rcases glue_cut e with he | ⟨a, he, ha⟩ | ⟨b, he, hb⟩
    · exact Or.inl he
    · exact Or.inr ⟨a, ha, he.symm⟩
    · exact (hb (hy b)).elim
  have hs (q : Quotient (homeoOrbitSetoid Y)) :
      ∃ p : S, ∃ e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y, e p.val = inr q.out := by
    obtain ⟨p, hp, e, he⟩ := hrep (inr q.out)
    exact ⟨⟨p, hp⟩, e, he⟩
  choose p e he using hs
  let F : Quotient (homeoOrbitSetoid Y) → S × T :=
    fun q ↦ (p q, ⟨(e q).symm glue, hm (e q).symm⟩)
  have := hS.to_subtype
  have := ht.to_subtype
  apply hinf
  refine ⟨Finite.of_injective F ?_⟩
  intro u v huv
  have hp : p u = p v := congrArg Prod.fst huv
  have hg : (e u).symm glue = (e v).symm glue := congrArg (fun z ↦ z.2.val) huv
  let g := (e u).symm.trans (e v)
  have hfix : g glue = glue := by simp [g, hg]
  have hmap : g (inr u.out) = inr v.out := by
    rw [← he u]
    simp [g, hp, he]
  have h' : Quotient.mk (homeoOrbitSetoid Y) u.out = Quotient.mk _ v.out :=
    Quotient.sound (restrict_orbit hy g hfix hmap)
  simpa using h'

end TopologyByExample.Wild
