/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Mapping cones

Glue the cylinder on the source to the target at height zero and collapse its
top to a point. The height, the source coordinate on the open cylinder and
the projection onto the target away from the apex separate points.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology Filter Function
open scoped unitInterval

namespace TopologyByExample.Presentation

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, B))

/-- Height of a representative. -/
def level : B ⊕ (A × I) → I := Sum.elim (fun _ ↦ 0) Prod.snd

/-- Target coordinate of a representative. -/
def foot : B ⊕ (A × I) → B := Sum.elim id (f ∘ Prod.fst)

/-- The gluing relation on the disjoint union of the target and cylinder. -/
def coneSetoid : Setoid (B ⊕ (A × I)) where
  r x y := level x = level y ∧ (x = y ∨ level x = 0 ∧ foot f x = foot f y ∨ level x = 1)
  iseqv := by
    refine ⟨fun _ ↦ ⟨rfl, Or.inl rfl⟩, ?_, ?_⟩
    · intro x y h
      grind
    · intro x y z h h'
      grind

/-- Mapping cone of a continuous map. -/
def MapCone := Quotient (coneSetoid f)

namespace MapCone

/-- The quotient map defining the cone. -/
def mk (x : B ⊕ (A × I)) : MapCone f := Quotient.mk (coneSetoid f) x

/-- The inclusion of the target. -/
def incl (b : B) : MapCone f := mk f (.inl b)

/-- The cylinder parametrization. -/
def cyl (x : A × I) : MapCone f := mk f (.inr x)

/-- The point at height one. -/
def apex [Nonempty A] : MapCone f := cyl f (Classical.arbitrary A, 1)

@[elab_as_elim]
theorem inductionOn {f : C(A, B)} {motive : MapCone f → Prop} (z : MapCone f)
    (hi : ∀ b, motive (incl f b)) (hc : ∀ x, motive (cyl f x)) : motive z := by
  refine Quotient.inductionOn (s := coneSetoid f) z ?_
  exact Sum.rec hi hc

private theorem mk_eq_iff (x y : B ⊕ (A × I)) :
    mk f x = mk f y ↔ level x = level y ∧
      (x = y ∨ level x = 0 ∧ foot f x = foot f y ∨ level x = 1) :=
  Quotient.eq

theorem incl_injective : Injective (incl f) := by
  intro b c h
  simpa [level, foot] using (mk_eq_iff f (.inl b) (.inl c)).mp h

theorem cyl_eq_iff (x y : A × I) : cyl f x = cyl f y ↔
    x.2 = y.2 ∧ (x.1 = y.1 ∨ x.2 = 0 ∧ f x.1 = f y.1 ∨ x.2 = 1) := by
  simp only [cyl, mk_eq_iff, level, foot, Sum.elim_inr, Sum.inr.injEq, comp_apply]
  grind

theorem incl_eq_cyl_iff (b : B) (x : A × I) :
    incl f b = cyl f x ↔ x.2 = 0 ∧ b = f x.1 := by
  simp [incl, cyl, mk_eq_iff, level, foot, eq_comm]

@[simp] theorem cyl_zero (a : A) : cyl f (a, 0) = incl f (f a) :=
  ((incl_eq_cyl_iff f _ _).mpr ⟨rfl, rfl⟩).symm

@[simp] theorem cyl_one [Nonempty A] (a : A) : cyl f (a, 1) = apex f :=
  (cyl_eq_iff f _ _).mpr ⟨rfl, .inr (.inr rfl)⟩

theorem incl_ne_apex [Nonempty A] (b : B) : incl f b ≠ apex f :=
  fun h ↦ one_ne_zero ((incl_eq_cyl_iff f b (Classical.arbitrary A, 1)).mp h).1

/-- Cylinder height, with the target included at zero. -/
def height : MapCone f → I :=
  Quotient.lift (s := coneSetoid f) level (fun _ _ h ↦ h.1)

@[simp] theorem height_incl (b : B) : height f (incl f b) = 0 := rfl

@[simp] theorem height_cyl (x : A × I) : height f (cyl f x) = x.2 := rfl

@[simp] theorem height_apex [Nonempty A] : height f (apex f) = 1 := rfl

/-- Cylinder coordinate, assigned an arbitrary value at the ends. -/
def base [Nonempty A] (z : MapCone f) : A :=
  Sum.elim (fun _ ↦ Classical.arbitrary A) Prod.fst (Quotient.out (s := coneSetoid f) z)

theorem base_cyl [Nonempty A] (x : A × I) (h0 : x.2 ≠ 0) (h1 : x.2 ≠ 1) :
    base f (cyl f x) = x.1 := by
  have h := (mk_eq_iff f (.inr x) (Quotient.out (s := coneSetoid f) (cyl f x))).mp
    (Quotient.out_eq _).symm
  have he := h.2.resolve_right (not_or.mpr ⟨fun hn ↦ h0 hn.1, h1⟩)
  rw [base, ← he]
  rfl

/-- Projection towards the target, with an arbitrary value at the apex. -/
def proj (z : MapCone f) : B := foot f (Quotient.out (s := coneSetoid f) z)

private theorem proj_mk (x : B ⊕ (A × I)) (h : level x ≠ 1) :
    proj f (mk f x) = foot f x := by
  have he := (mk_eq_iff f x (Quotient.out (s := coneSetoid f) (mk f x))).mp
    (Quotient.out_eq _).symm
  rcases he.2 with e | ⟨_, e⟩ | e
  · exact congrArg (foot f) e.symm
  · exact e.symm
  · contradiction

@[simp] theorem proj_incl (b : B) : proj f (incl f b) = b :=
  proj_mk f (.inl b) zero_ne_one

theorem proj_cyl (x : A × I) (h : x.2 ≠ 1) : proj f (cyl f x) = f x.1 :=
  proj_mk f (.inr x) h

instance : TopologicalSpace (MapCone f) :=
  inferInstanceAs (TopologicalSpace (Quotient (coneSetoid f)))

instance [CompactSpace A] [CompactSpace B] : CompactSpace (MapCone f) :=
  inferInstanceAs (CompactSpace (Quotient (coneSetoid f)))

theorem quotient_mk : IsQuotientMap (mk f) := isQuotientMap_quotient_mk' (s := coneSetoid f)

@[fun_prop] theorem continuous_incl : Continuous (incl f) :=
  (quotient_mk f).continuous.comp continuous_inl

@[fun_prop] theorem continuous_cyl : Continuous (cyl f) :=
  (quotient_mk f).continuous.comp continuous_inr

theorem continuous_iff {Z : Type*} [TopologicalSpace Z] (g : MapCone f → Z) :
    Continuous g ↔ Continuous (g ∘ incl f) ∧ Continuous (g ∘ cyl f) :=
  (quotient_mk f).continuous_iff.trans continuous_sum_dom

@[fun_prop] theorem continuous_height : Continuous (height f) :=
  (continuous_iff f _).mpr ⟨continuous_const, continuous_snd⟩

/-- The open mapping cylinder, obtained by deleting the apex. -/
def lower : Set (MapCone f) := {z | height f z ≠ 1}

/-- The open cone, obtained by deleting the target. -/
def upper : Set (MapCone f) := {z | height f z ≠ 0}

theorem isOpen_lower : IsOpen (lower f) := isOpen_ne_fun (continuous_height f) continuous_const

theorem isOpen_upper : IsOpen (upper f) := isOpen_ne_fun (continuous_height f) continuous_const

theorem cover : lower f ∪ upper f = univ := by
  refine eq_univ_of_forall fun z ↦ or_iff_not_imp_left.mpr fun h ↦ ?_
  exact fun e ↦ h (fun e' ↦ zero_ne_one (e.symm.trans e'))

theorem continuousOn_base [Nonempty A] :
    ContinuousOn (base f) {z | height f z ≠ 0 ∧ height f z ≠ 1} := by
  apply ((quotient_mk f).continuousOn_isOpen_iff ((isOpen_upper f).inter (isOpen_lower f))).mpr
  have hc : Continuous (Sum.elim (fun _ : B ↦ Classical.arbitrary A) (Prod.fst : A × I → A)) :=
    continuous_sum_dom.mpr ⟨continuous_const, continuous_fst⟩
  refine hc.continuousOn.congr ?_
  rintro (b | x) h
  · exact (h.1 rfl).elim
  · exact base_cyl f x h.1 h.2

theorem continuousOn_proj : ContinuousOn (proj f) (lower f) := by
  apply ((quotient_mk f).continuousOn_isOpen_iff (isOpen_lower f)).mpr
  have hc : Continuous (foot f) :=
    continuous_sum_dom.mpr ⟨continuous_id, f.continuous.comp continuous_fst⟩
  exact hc.continuousOn.congr fun x hx ↦ proj_mk f x hx

theorem eq_incl_of_height_zero {z : MapCone f} (h : height f z = 0) :
    z = incl f (proj f z) := by
  induction z using inductionOn with
  | hi b => simp
  | hc x =>
    change x.2 = 0 at h
    rw [proj_cyl f x (by rw [h]; exact zero_ne_one)]
    exact ((incl_eq_cyl_iff f _ x).mpr ⟨h, rfl⟩).symm

theorem eq_apex_of_height_one [Nonempty A] {z : MapCone f} (h : height f z = 1) :
    z = apex f := by
  induction z using inductionOn with
  | hi b => exact (zero_ne_one h).elim
  | hc x =>
    change x.2 = 1 at h
    exact (cyl_eq_iff f x (Classical.arbitrary A, 1)).mpr ⟨h, .inr (.inr h)⟩

theorem cyl_base_height [Nonempty A] {z : MapCone f} (h : height f z ≠ 0) :
    cyl f (base f z, height f z) = z := by
  induction z using inductionOn with
  | hi b => exact (h rfl).elim
  | hc x =>
    refine (cyl_eq_iff f _ _).mpr ⟨rfl, ?_⟩
    by_cases he : x.2 = 1
    · exact .inr (.inr he)
    exact .inl (base_cyl f x h he)

instance [Nonempty A] [T2Space A] [T2Space B] : T2Space (MapCone f) := by
  refine t2Space_iff_disjoint_nhds.mpr fun z w hzw ↦ ?_
  by_cases ht : height f z = height f w
  · by_cases h0 : height f z = 0
    · have h0' := ht.symm.trans h0
      have hne : proj f z ≠ proj f w := fun he ↦ hzw
        ((eq_incl_of_height_zero f h0).trans
          ((congrArg (incl f) he).trans (eq_incl_of_height_zero f h0').symm))
      have hp := continuousOn_proj f
      exact Tendsto.disjoint
        (hp.continuousAt ((isOpen_lower f).mem_nhds (show height f z ≠ 1 by simp [h0])))
        (disjoint_nhds_nhds.mpr hne)
        (hp.continuousAt ((isOpen_lower f).mem_nhds (show height f w ≠ 1 by simp [h0'])))
    have h0' : height f w ≠ 0 := by rwa [← ht]
    have h1 : height f z ≠ 1 := fun he ↦ hzw ((eq_apex_of_height_one f he).trans
      (eq_apex_of_height_one f (ht.symm.trans he)).symm)
    have h1' : height f w ≠ 1 := by rwa [← ht]
    have hne : base f z ≠ base f w := by
      intro he
      exact hzw ((cyl_base_height f h0).symm.trans (by rw [he, ht, cyl_base_height f h0']))
    have ho := (isOpen_upper f).inter (isOpen_lower f)
    have hb := continuousOn_base f
    exact Tendsto.disjoint (hb.continuousAt (ho.mem_nhds ⟨h0, h1⟩))
      (disjoint_nhds_nhds.mpr hne) (hb.continuousAt (ho.mem_nhds ⟨h0', h1'⟩))
  exact Tendsto.disjoint (continuous_height f).continuousAt (disjoint_nhds_nhds.mpr ht)
    (continuous_height f).continuousAt

theorem isClosedEmbedding_incl [Nonempty A] [T2Space A] [T2Space B] [CompactSpace B] :
    IsClosedEmbedding (incl f) :=
  (continuous_incl f).isClosedEmbedding (incl_injective f)

variable {Z : Type*} [TopologicalSpace Z]

/-- Extend a target map over its mapping cone by a specified homotopy to a constant. -/
def lift (g : C(B, Z)) (H : C(A × I, Z)) (h0 : ∀ a, H (a, 0) = g (f a))
    (h1 : ∀ a b, H (a, 1) = H (b, 1)) : C(MapCone f, Z) := by
  let G := Sum.elim (⇑g) (⇑H)
  have hz : ∀ x, level x = 0 → G x = g (foot f x) := by
    rintro (b | ⟨a, t⟩) ht
    · rfl
    · change t = 0 at ht
      subst t
      exact h0 a
  have hr : ∀ x y, (coneSetoid f).r x y → G x = G y := by
    rintro x y ⟨he, h | ⟨h, hc⟩ | h⟩
    · rw [h]
    · rw [hz x h, hz y (he.symm.trans h), hc]
    · have hy := he.symm.trans h
      rcases x with b | ⟨a,t⟩
      · exact (zero_ne_one h).elim
      rcases y with b | ⟨b,u⟩
      · exact (zero_ne_one hy).elim
      change t = 1 at h
      change u = 1 at hy
      subst t u
      exact h1 a b
  exact ⟨Quotient.lift (s := coneSetoid f) G hr,
    (continuous_iff f _).mpr ⟨g.continuous, H.continuous⟩⟩

@[simp] theorem lift_incl (g : C(B, Z)) (H : C(A × I, Z)) (h0 h1) (b : B) :
    lift f g H h0 h1 (incl f b) = g b := rfl

@[simp] theorem lift_cyl (g : C(B, Z)) (H : C(A × I, Z)) (h0 h1) (x : A × I) :
    lift f g H h0 h1 (cyl f x) = H x := rfl

end MapCone

end TopologyByExample.Presentation
