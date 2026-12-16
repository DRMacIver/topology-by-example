/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Topology.Covering.Basic
public import Mathlib.Topology.Subpath
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks

/-!
# `TopologyByExample.Spaces.Presentation.Bundle01`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.Presentation.Cone
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.Presentation.Cells
section _Consolidated_002

/-!
# Cells of the mapping cone of a map between bouquets

For a center-preserving map of finite bouquets, the mapping cone has two vertices,
one edge for each target petal and one edge joining the vertices, and one two-cell
for each source petal.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology Filter Function Metric
open scoped unitInterval

namespace TopologyByExample.Presentation

/-- The center makes every bouquet nonempty. -/
private instance {ι : Type} : Nonempty (Bouquet ι) := ⟨Bouquet.center⟩

private def scale (r : ℝ) : I := projIcc 0 1 zero_le_one ((r + 1) / 2)

private def unscale (r : ℝ) : ℝ := 2 * r - 1

private theorem continuous_scale : Continuous scale :=
  continuous_projIcc.comp ((continuous_id.add continuous_const).div_const 2)

private theorem continuous_unscale : Continuous unscale :=
  (continuous_const.mul continuous_id).sub continuous_const

private theorem scale_val {r : ℝ} (h : |r| ≤ 1) : (scale r : ℝ) = (r + 1) / 2 := by
  obtain ⟨hl, hu⟩ := abs_le.mp h
  exact congrArg Subtype.val (projIcc_of_mem zero_le_one ⟨by linarith, by linarith⟩)

private theorem scale_unscale (t : I) : scale (unscale t) = t := by
  have he : (unscale t + 1) / 2 = (t : ℝ) := by unfold unscale; ring
  unfold scale
  rw [he, projIcc_of_mem _ t.property]

private theorem abs_unscale_le (t : I) : |unscale t| ≤ 1 := by
  have := t.property
  unfold unscale
  exact abs_le.mpr ⟨by linarith [this.1], by linarith [this.2]⟩

private theorem scale_inside {r : ℝ} (h : |r| < 1) :
    0 < (scale r : ℝ) ∧ (scale r : ℝ) < 1 := by
  rw [scale_val h.le]
  obtain ⟨hl, hu⟩ := abs_lt.mp h
  exact ⟨by linarith, by linarith⟩

private theorem scale_ne_zero {r : ℝ} (h : |r| < 1) : scale r ≠ 0 :=
  unitInterval.coe_ne_zero.mp (scale_inside h).1.ne'

private theorem scale_ne_one {r : ℝ} (h : |r| < 1) : scale r ≠ 1 :=
  unitInterval.coe_ne_one.mp (scale_inside h).2.ne

private theorem scale_neg_one : scale (-1) = 0 := by
  apply Subtype.ext
  rw [scale_val (by norm_num)]
  norm_num

private theorem scale_one : scale 1 = 1 := by
  apply Subtype.ext
  rw [scale_val (by norm_num)]
  norm_num

private theorem abs_lt_of_mem_ball {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ ball 0 1)
    (j : Fin n) : |v j| < 1 := by
  simpa only [Real.norm_eq_abs] using
    (pi_norm_lt_iff zero_lt_one).mp (mem_ball_zero_iff.mp hv) j

private theorem point_closedBall {n : ℕ} (t : Fin n → I) :
    (fun j ↦ unscale (t j)) ∈ closedBall (0 : Fin n → ℝ) 1 := by
  rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
  intro j
  simpa only [Real.norm_eq_abs] using abs_unscale_le (t j)

private theorem eq_endpoint_of_abs_eq_one {r : ℝ} (h : |r| = 1) :
    scale r = 0 ∨ scale r = 1 := by
  rcases abs_choice r with he | he
  · right
    rw [← he, h, scale_one]
  · left
    have : r = -1 := by linarith
    rw [this, scale_neg_one]

private theorem sphere_endpoint {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ sphere 0 1) :
    ∃ j, scale (v j) = 0 ∨ scale (v j) = 1 := by
  have hc := mem_closedBall.mp (sphere_subset_closedBall hv)
  rw [dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one] at hc
  by_contra! h
  have hlt : v ∈ ball 0 1 := by
    rw [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro j
    by_contra! hj
    have he : |v j| = 1 := le_antisymm (by simpa only [← Real.norm_eq_abs] using hc j)
      (by simpa only [Real.norm_eq_abs] using hj)
    exact (eq_endpoint_of_abs_eq_one he).elim (h j).1 (h j).2
  exact (mem_ball.mp hlt).ne (mem_sphere.mp hv)

private def petalRadius {ι : Type} : Bouquet ι → ℝ
  | .center => 0
  | .pt _ r => r

private theorem petal_scale {ι : Type} (i : ι) {r : ℝ} (hr : |r| < 1) :
    Bouquet.petal i (scale r) = .pt i ⟨scale r, (scale_inside hr).1, (scale_inside hr).2⟩ :=
  Bouquet.petal_of_mem_Ioo i (scale_inside hr).1 (scale_inside hr).2

private theorem radius_continuousOn {ι : Type} (i : ι) :
    ContinuousOn petalRadius (Bouquet.openPetal i) := by
  rw [continuousOn_open_iff (Bouquet.isOpen_openPetal i)]
  intro U hU
  apply (Bouquet.isOpen_iff _).mpr
  intro j
  by_cases hji : j = i
  · subst j
    have he : Bouquet.petal i ⁻¹' (Bouquet.openPetal i ∩ petalRadius ⁻¹' U) =
        ({t : I | 0 < (t : ℝ) ∧ (t : ℝ) < 1} ∩ ((↑) : I → ℝ) ⁻¹' U) := by
      ext t
      by_cases ht : 0 < (t : ℝ) ∧ (t : ℝ) < 1
      · rw [mem_preimage, Bouquet.petal_of_mem_Ioo i ht.1 ht.2]
        exact ⟨fun h ↦ ⟨ht, h.2⟩, fun h ↦ ⟨⟨_, rfl⟩, h.2⟩⟩
      · rw [mem_preimage, Bouquet.petal_of_not_mem_Ioo i ht]
        constructor
        · rintro ⟨⟨_, e⟩, _⟩
          exact nomatch e
        · exact fun h ↦ (ht h.1).elim
    rw [he]
    exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
      (isOpen_Iio.preimage continuous_subtypeVal)).inter (hU.preimage continuous_subtypeVal)
  · have he : Bouquet.petal j ⁻¹' (Bouquet.openPetal i ∩ petalRadius ⁻¹' U) = ∅ := by
      ext t
      rw [mem_preimage, mem_empty_iff_false, iff_false]
      rintro ⟨⟨r, hr⟩, _⟩
      by_cases ht : 0 < (t : ℝ) ∧ (t : ℝ) < 1
      · rw [Bouquet.petal_of_mem_Ioo j ht.1 ht.2] at hr
        exact hji (Bouquet.pt.inj hr).1
      · rw [Bouquet.petal_of_not_mem_Ioo j ht] at hr
        exact nomatch hr
    rw [he]
    exact isOpen_empty

private abbrev ConeCell (ι κ : Type) : ℕ → Type
  | 0 => Bool
  | 1 => Option κ
  | 2 => ι
  | _ + 3 => Empty

variable {ι κ : Type} (f : C(Bouquet ι, Bouquet κ))

open MapCone

private def vertex (b : Bool) : MapCone f :=
  if b then apex f else incl f Bouquet.center

private def param : (n : ℕ) → ConeCell ι κ n → (Fin n → I) → MapCone f
  | 0, b, _ => vertex f b
  | 1, none, t => cyl f (Bouquet.center, t 0)
  | 1, some j, t => incl f (Bouquet.petal j (t 0))
  | 2, i, t => cyl f (Bouquet.petal i (t 1), t 0)
  | _ + 3, e, _ => e.elim

private def inclInv : MapCone f → Bouquet κ := invFun (incl f)

private theorem inclInv_incl (x : Bouquet κ) : inclInv f (incl f x) = x :=
  leftInverse_invFun (incl_injective f) x

private theorem continuousOn_inclInv [Finite κ] :
    ContinuousOn (inclInv f) (range (incl f)) := by
  have := Bouquet.compactSpace (ι := κ)
  have he := (isClosedEmbedding_incl f).isEmbedding.isInducing
  rw [← image_univ]
  exact he.continuousOn_image_iff.mpr
    (continuous_id.continuousOn.congr (fun x _ ↦ inclInv_incl f x))

private def coord : (n : ℕ) → ConeCell ι κ n → MapCone f → Fin n → ℝ
  | 0, _, _, j => j.elim0
  | 1, none, z, _ => height f z
  | 1, some _, z, _ => petalRadius (inclInv f z)
  | 2, _, z, j => Fin.cases (height f z : ℝ) (fun _ ↦ petalRadius (base f z)) j
  | _ + 3, e, _, _ => e.elim

private def chartFun (n : ℕ) (i : ConeCell ι κ n) (v : Fin n → ℝ) : MapCone f :=
  param f n i (fun j ↦ scale (v j))

private theorem recover_coord (n : ℕ) (i : ConeCell ι κ n) (v : Fin n → ℝ)
    (hv : v ∈ ball 0 1) (j : Fin n) : coord f n i (chartFun f n i v) j = scale (v j) := by
  match n, i with
  | 0, _ => exact j.elim0
  | 1, none =>
    have hj : j = 0 := Subsingleton.elim _ _
    subst j
    simp only [coord, chartFun, param, height_cyl]
  | 1, some i =>
    have hj : j = 0 := Subsingleton.elim _ _
    subst j
    simp only [coord, chartFun, param, inclInv_incl, petal_scale i (abs_lt_of_mem_ball hv 0)]
    rfl
  | 2, i =>
    have h0 := abs_lt_of_mem_ball hv 0
    have h1 := abs_lt_of_mem_ball hv 1
    refine Fin.cases ?_ (fun k ↦ ?_) j
    · simp only [coord, chartFun, param, Fin.cases_zero, height_cyl]
    · have hk : k = 0 := Subsingleton.elim _ _
      subst k
      change petalRadius (base f (cyl f (Bouquet.petal i (scale (v 1)), scale (v 0)))) =
        ↑(scale (v 1))
      rw [base_cyl f (Bouquet.petal i (scale (v 1)), scale (v 0))
        (scale_ne_zero h0) (scale_ne_one h0)]
      change petalRadius (Bouquet.petal i (scale (v 1))) = _
      rw [petal_scale i h1]
      rfl
  | _ + 3, i => exact i.elim

private theorem recover_point (n : ℕ) (i : ConeCell ι κ n) (v : Fin n → ℝ)
    (hv : v ∈ ball 0 1) : (fun j ↦ unscale (coord f n i (chartFun f n i v) j)) = v := by
  funext j
  rw [recover_coord f n i v hv j, scale_val (abs_lt_of_mem_ball hv j).le]
  unfold unscale
  ring

private def chart (n : ℕ) (i : ConeCell ι κ n) : PartialEquiv (Fin n → ℝ) (MapCone f) where
  toFun := chartFun f n i
  invFun z j := unscale (coord f n i z j)
  source := ball 0 1
  target := chartFun f n i '' ball 0 1
  map_source' v hv := mem_image_of_mem _ hv
  map_target' _ := by
    rintro ⟨v, hv, rfl⟩
    rwa [recover_point f n i v hv]
  left_inv' v hv := recover_point f n i v hv
  right_inv' _ := by
    rintro ⟨v, hv, rfl⟩
    rw [recover_point f n i v hv]

private theorem chart_continuous (n : ℕ) (i : ConeCell ι κ n) :
    Continuous (chart f n i) := by
  have hc : ∀ j : Fin n, Continuous (fun v : Fin n → ℝ ↦ scale (v j)) :=
    fun j ↦ continuous_scale.comp (continuous_apply j)
  match n, i with
  | 0, _ => exact continuous_const
  | 1, none => exact (continuous_cyl f).comp (continuous_const.prodMk (hc 0))
  | 1, some i => exact (continuous_incl f).comp ((Bouquet.continuous_petal i).comp (hc 0))
  | 2, i =>
    exact (continuous_cyl f).comp
      (((Bouquet.continuous_petal i).comp (hc 1)).prodMk (hc 0))
  | _ + 3, i => exact i.elim

private theorem coord_continuousOn [Finite κ] (n : ℕ)
    (i : ConeCell ι κ n) (j : Fin n) :
    ContinuousOn (fun z ↦ coord f n i z j) (chart f n i).target := by
  match n, i with
  | 0, _ => exact j.elim0
  | 1, none =>
    exact (continuous_subtypeVal.comp (continuous_height f)).continuousOn
  | 1, some i =>
    apply (radius_continuousOn i).comp
      ((continuousOn_inclInv f).mono ?_) ?_
    · rintro z ⟨v, _, rfl⟩
      exact ⟨_, rfl⟩
    · rintro z ⟨v, hv, rfl⟩
      have h := abs_lt_of_mem_ball hv 0
      change inclInv f (incl f (Bouquet.petal i (scale (v 0)))) ∈ Bouquet.openPetal i
      rw [inclInv_incl, petal_scale i h]
      exact ⟨_, rfl⟩
  | 2, i =>
    refine Fin.cases ?_ (fun k ↦ ?_) j
    · exact (continuous_subtypeVal.comp (continuous_height f)).continuousOn
    · apply (radius_continuousOn i).comp ((continuousOn_base f).mono ?_) ?_
      · rintro z ⟨v, hv, rfl⟩
        have h := abs_lt_of_mem_ball hv 0
        change height f (cyl f (_, scale (v 0))) ≠ 0 ∧
          height f (cyl f (_, scale (v 0))) ≠ 1
        exact ⟨scale_ne_zero h, scale_ne_one h⟩
      · rintro z ⟨v, hv, rfl⟩
        have h := abs_lt_of_mem_ball hv 0
        change base f (cyl f (Bouquet.petal i (scale (v 1)), scale (v 0))) ∈ Bouquet.openPetal i
        rw [base_cyl f (Bouquet.petal i (scale (v 1)), scale (v 0))
          (scale_ne_zero h) (scale_ne_one h)]
        change Bouquet.petal i (scale (v 1)) ∈ Bouquet.openPetal i
        rw [petal_scale i (abs_lt_of_mem_ball hv 1)]
        exact ⟨_, rfl⟩
  | _ + 3, i => exact i.elim

private def cellOf (z : MapCone f) : Σ n, ConeCell ι κ n :=
  if height f z = 0 then
    match inclInv f z with
    | .center => ⟨0, false⟩
    | .pt i _ => ⟨1, some i⟩
  else if height f z = 1 then ⟨0, true⟩
  else
    match base f z with
    | .center => ⟨1, none⟩
    | .pt i _ => ⟨2, i⟩

private theorem label_chart (n : ℕ) (i : ConeCell ι κ n) (v : Fin n → ℝ)
    (hv : v ∈ ball 0 1) : cellOf f (chart f n i v) = ⟨n, i⟩ := by
  match n, i with
  | 0, false => simp [chart, chartFun, param, vertex, cellOf, height_incl, inclInv_incl]
  | 0, true =>
    rw [show chart f 0 true v = cyl f (Bouquet.center, 1) from (cyl_one f _).symm]
    simp [cellOf]
  | 1, none =>
    have h := abs_lt_of_mem_ball hv 0
    simp [chart, chartFun, param, cellOf, height_cyl, scale_ne_zero h, scale_ne_one h,
      base_cyl f (Bouquet.center, scale (v 0)) (scale_ne_zero h) (scale_ne_one h)]
  | 1, some i =>
    simp [chart, chartFun, param, cellOf, height_incl, inclInv_incl,
      petal_scale i (abs_lt_of_mem_ball hv 0)]
  | 2, i =>
    have h := abs_lt_of_mem_ball hv 0
    simp only [chart, PartialEquiv.coe_mk, chartFun, param, cellOf, height_cyl, scale_ne_zero h,
      scale_ne_one h, ite_false]
    rw [base_cyl f (Bouquet.petal i (scale (v 1)), scale (v 0)) (scale_ne_zero h) (scale_ne_one h)]
    simp only [petal_scale i (abs_lt_of_mem_ball hv 1)]
  | _ + 3, i => exact i.elim

private theorem disjoint_cells :
    (univ : Set (Σ n, ConeCell ι κ n)).PairwiseDisjoint
      (fun ni ↦ chart f ni.1 ni.2 '' ball 0 1) := by
  rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
  apply disjoint_left.mpr
  rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
  exact hne ((label_chart f n i v hv).symm.trans
    ((congrArg (cellOf f) he).symm.trans (label_chart f m j w hw)))

private theorem param_mem_closed (n : ℕ) (i : ConeCell ι κ n) (t : Fin n → I) :
    param f n i t ∈ chart f n i '' closedBall 0 1 := by
  refine ⟨_, point_closedBall t, ?_⟩
  change param f n i (fun j ↦ scale (unscale (t j))) = param f n i t
  simp only [scale_unscale]

private theorem incl_mem_closed (b : Bouquet κ) :
    ∃ n < 2, ∃ i : ConeCell ι κ n, incl f b ∈ chart f n i '' closedBall 0 1 := by
  cases b with
  | center => exact ⟨0, by decide, false, param_mem_closed f 0 false (fun j ↦ j.elim0)⟩
  | pt i r =>
    let t : I := ⟨r, r.property.1.le, r.property.2.le⟩
    have ht := param_mem_closed f 1 (some i) (fun _ ↦ t)
    change incl f (Bouquet.petal i t) ∈ _ at ht
    rw [Bouquet.petal_of_mem_Ioo i r.property.1 r.property.2] at ht
    exact ⟨1, by decide, some i, ht⟩

private theorem boundary (hf : f Bouquet.center = Bouquet.center)
    (n : ℕ) (i : ConeCell ι κ n) :
    MapsTo (chart f n i) (sphere 0 1)
      (⋃ (m < n) (j : ConeCell ι κ m), chart f m j '' closedBall 0 1) := by
  intro v hv
  simp only [mem_iUnion, exists_prop]
  match n, i with
  | 0, _ =>
    obtain ⟨j, _⟩ := sphere_endpoint hv
    exact j.elim0
  | 1, none =>
    obtain ⟨j, hj⟩ := sphere_endpoint hv
    have hej : j = 0 := Subsingleton.elim _ _
    subst j
    change ∃ m < 1, ∃ j : ConeCell ι κ m, cyl f (_, scale (v 0)) ∈ _
    rcases hj with h | h
    · rw [h, cyl_zero, hf]
      exact ⟨0, by decide, false, param_mem_closed f 0 false (fun j ↦ j.elim0)⟩
    · rw [h, cyl_one]
      exact ⟨0, by decide, true, param_mem_closed f 0 true (fun j ↦ j.elim0)⟩
  | 1, some i =>
    obtain ⟨j, hj⟩ := sphere_endpoint hv
    have hej : j = 0 := Subsingleton.elim _ _
    subst j
    have he : Bouquet.petal i (scale (v 0)) = Bouquet.center :=
      hj.elim (fun h ↦ h ▸ Bouquet.petal_zero i) (fun h ↦ h ▸ Bouquet.petal_one i)
    change ∃ m < 1, ∃ j : ConeCell ι κ m, incl f (Bouquet.petal i (scale (v 0))) ∈ _
    rw [he]
    exact ⟨0, by decide, false, param_mem_closed f 0 false (fun j ↦ j.elim0)⟩
  | 2, i =>
    obtain ⟨j, hj⟩ := sphere_endpoint hv
    change ∃ m < 2, ∃ j : ConeCell ι κ m,
      cyl f (Bouquet.petal i (scale (v 1)), scale (v 0)) ∈ _
    fin_cases j
    · change scale (v 0) = 0 ∨ scale (v 0) = 1 at hj
      rcases hj with h | h
      · rw [h, cyl_zero]
        exact incl_mem_closed f _
      · rw [h, cyl_one]
        exact ⟨0, by decide, true, param_mem_closed f 0 true (fun j ↦ j.elim0)⟩
    · change scale (v 1) = 0 ∨ scale (v 1) = 1 at hj
      have he : Bouquet.petal i (scale (v 1)) = Bouquet.center :=
        hj.elim (fun h ↦ h ▸ Bouquet.petal_zero i) (fun h ↦ h ▸ Bouquet.petal_one i)
      rw [he]
      exact ⟨1, by decide, none, param_mem_closed f 1 none (fun _ ↦ scale (v 0))⟩
  | _ + 3, i => exact i.elim

private theorem cover :
    (⋃ (n : ℕ) (j : ConeCell ι κ n), chart f n j '' closedBall 0 1) = univ := by
  apply eq_univ_of_forall
  intro z
  simp only [mem_iUnion]
  induction z using MapCone.inductionOn with
  | hi b =>
    obtain ⟨m, _, j, hj⟩ := incl_mem_closed f b
    exact ⟨m, j, hj⟩
  | hc x =>
    obtain ⟨a, t⟩ := x
    cases a with
    | center => exact ⟨1, none, param_mem_closed f 1 none (fun _ ↦ t)⟩
    | pt i r =>
      let s : I := ⟨r, r.property.1.le, r.property.2.le⟩
      let u : Fin 2 → I := Fin.cases t (fun _ ↦ s)
      have hu := param_mem_closed f 2 i u
      change cyl f (Bouquet.petal i s, t) ∈ _ at hu
      rw [Bouquet.petal_of_mem_Ioo i r.property.1 r.property.2] at hu
      exact ⟨2, i, hu⟩

/-- The finite CW structure of the mapping cone of a center-preserving map of finite bouquets. -/
@[instance_reducible]
def mapConeCWComplex [Finite ι] [Finite κ]
    (hf : f Bouquet.center = Bouquet.center) : CWComplex (univ : Set (MapCone f)) := by
  refine CWComplex.mkFinite univ (ConeCell ι κ) (chart f)
    ?_ ?_ (fun _ _ ↦ rfl) (fun n i ↦ (chart_continuous f n i).continuousOn) ?_
    (disjoint_cells f) (boundary f hf) (cover f)
  · refine eventually_atTop.mpr ⟨3, ?_⟩
    intro n hn
    match n with
    | 0 | 1 | 2 => omega
    | _ + 3 => exact inferInstanceAs (IsEmpty Empty)
  · intro n
    match n with
    | 0 => exact inferInstanceAs (Finite Bool)
    | 1 => exact inferInstanceAs (Finite (Option κ))
    | 2 => exact ‹Finite ι›
    | _ + 3 => exact inferInstanceAs (Finite Empty)
  · intro n i
    apply continuousOn_pi.mpr
    intro j
    exact continuous_unscale.comp_continuousOn (coord_continuousOn f n i j)

/-- The mapping cone of a center-preserving map of finite bouquets is a CW complex. -/
theorem mapCone_cwComplexSpace [Finite ι] [Finite κ]
    (hf : f Bouquet.center = Bouquet.center) : CWComplexSpace (MapCone f) :=
  ⟨inferInstance, ⟨mapConeCWComplex f hf⟩⟩

/-- The mapping cone of any continuous map between finite bouquets is compact. -/
theorem mapCone_compactSpace [Finite ι] [Finite κ] : CompactSpace (MapCone f) := by
  have := Bouquet.compactSpace (ι := ι)
  have := Bouquet.compactSpace (ι := κ)
  infer_instance

end TopologyByExample.Presentation

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.Presentation.ConeHomology
section _Consolidated_003

/-!
# Acyclic mapping cones

Deleting the cone point leaves a space homotopy equivalent to the target. Deleting
the target gives a contractible cap. Their overlap retracts to the source, and the
inclusion of this overlap into the lower part realizes the attaching map. Thus a
homology equivalence gives an acyclic mapping cone by Mayer–Vietoris.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology Filter Function CategoryTheory
open scoped unitInterval

namespace TopologyByExample.Presentation.MapCone

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, B))

private theorem mul_ne_one (t u : I) (h : u ≠ 1) : t * u ≠ 1 :=
  ne_of_lt (lt_of_le_of_lt unitInterval.mul_le_right (lt_of_le_of_ne le_top h))

private theorem rise_ne_zero (t u : I) (h : u ≠ 0) : σ (t * σ u) ≠ 0 := by
  intro e
  have hw := congrArg unitInterval.symm e
  rw [unitInterval.symm_symm, unitInterval.symm_zero] at hw
  apply mul_ne_one t (σ u) _ hw
  intro he
  apply h
  simpa using congrArg unitInterval.symm he

private theorem lift_continuous {U : Set (MapCone f)} (ho : IsOpen U)
    (H : I × U → U) (g : I × B → MapCone f) (k : I × (A × I) → MapCone f)
    (hg : Continuous g) (hk : Continuous k)
    (hi : ∀ t b (h : incl f b ∈ U), (H (t, ⟨incl f b, h⟩)).val = g (t, b))
    (hc : ∀ t x (h : cyl f x ∈ U), (H (t, ⟨cyl f x, h⟩)).val = k (t, x)) :
    Continuous H := by
  apply ((quotient_mk f).restrictPreimage_isOpen ho).continuous_lift_prod_right
  apply Continuous.subtype_mk
  let E : I × (B ⊕ (A × I)) ≃ₜ (I × B) ⊕ (I × (A × I)) := Homeomorph.prodSumDistrib
  have h := ((hg.sumElim hk).comp E.continuous).comp
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd) :
      Continuous (fun z : I × (mk f ⁻¹' U) ↦ (z.1, z.2.val)))
  apply h.congr
  rintro ⟨t, ⟨b | x, hx⟩⟩
  · exact (hi t b hx).symm
  · exact (hc t x hx).symm

variable [Nonempty A]

/-- The complement of the target contracts to the apex. -/
theorem contractible_upper : ContractibleSpace (upper f) := by
  let H : I × upper f → upper f := fun p ↦
    ⟨cyl f (base f p.2.val, σ (p.1 * σ (height f p.2.val))),
      rise_ne_zero p.1 _ p.2.property⟩
  have hc : Continuous H := by
    apply lift_continuous f (isOpen_upper f) H (fun p ↦ incl f p.2)
      (fun p ↦ cyl f (p.2.1, σ (p.1 * σ p.2.2))) (by fun_prop) (by fun_prop)
    · exact fun _ _ h ↦ (h rfl).elim
    · intro t x h
      change cyl f (base f (cyl f x), σ (t * σ x.2)) = _
      by_cases he : x.2 = 1
      · simp [he]
      rw [base_cyl f x h he]
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨apex f, one_ne_zero⟩, ⟨ContinuousMap.Homotopy.symm
    ⟨⟨H, hc⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩⟩
  · apply Subtype.ext
    change cyl f (_, σ ((0 : I) * _)) = apex f
    simp
  · apply Subtype.ext
    change cyl f (_, σ ((1 : I) * _)) = z.val
    simp only [one_mul, unitInterval.symm_symm, cyl_base_height f z.property]

private def shrink (t : I) (z : lower f) : MapCone f :=
  if height f z.val = 0 then incl f (proj f z.val)
  else cyl f (base f z.val, t * height f z.val)

private theorem shrink_mem (t : I) (z : lower f) : shrink f t z ∈ lower f := by
  unfold shrink
  split
  · exact zero_ne_one
  · exact mul_ne_one t _ z.property

private theorem shrink_cyl (t : I) (x : A × I) (h : cyl f x ∈ lower f) :
    shrink f t ⟨cyl f x, h⟩ = cyl f (x.1, t * x.2) := by
  unfold shrink
  split
  · rename_i e
    change x.2 = 0 at e
    rw [proj_cyl f x h, e, mul_zero, cyl_zero]
  · rename_i e
    rw [base_cyl f x e h, height_cyl]

/-- The punctured cone deformation retracts onto the target. -/
def lowerEquiv : ContinuousMap.HomotopyEquiv (lower f) B where
  toFun := ⟨fun z ↦ proj f z.val, (continuousOn_proj f).comp_continuous continuous_subtypeVal
    fun z ↦ z.property⟩
  invFun := ⟨fun b ↦ ⟨incl f b, zero_ne_one⟩, by fun_prop⟩
  left_inv := by
    let H : I × lower f → lower f := fun z ↦ ⟨shrink f z.1 z.2, shrink_mem f z.1 z.2⟩
    have hc : Continuous H := by
      apply lift_continuous f (isOpen_lower f) H (fun p ↦ incl f p.2)
        (fun p ↦ cyl f (p.2.1, p.1 * p.2.2)) (by fun_prop) (by fun_prop)
      · intro t b h
        change shrink f t ⟨incl f b, h⟩ = incl f b
        simp [shrink]
      exact shrink_cyl f
    refine ⟨⟨⟨H, hc⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩
    · apply Subtype.ext
      change shrink f 0 z = incl f (proj f z.val)
      unfold shrink
      split
      · rfl
      · rename_i h
        have e := congrArg (proj f) (cyl_base_height f h)
        rw [proj_cyl f (base f z.val, height f z.val) z.property] at e
        rw [zero_mul, cyl_zero]
        exact congrArg (incl f) e
    · apply Subtype.ext
      change shrink f 1 z = z.val
      unfold shrink
      split
      · rename_i h
        exact (eq_incl_of_height_zero f h).symm
      · rename_i h
        rw [one_mul, cyl_base_height f h]
  right_inv := by
    convert ContinuousMap.Homotopic.refl (ContinuousMap.id B) using 1
    ext b
    exact proj_incl f b

private def mid : I := ⟨1 / 2, by norm_num, by norm_num⟩

private theorem mid_ne_zero : mid ≠ 0 :=
  unitInterval.coe_ne_zero.mp (by norm_num [mid])

private theorem mid_ne_one : mid ≠ 1 :=
  unitInterval.coe_ne_one.mp (by norm_num [mid])

private theorem blend_mem {s : I} (h1 : s ≠ 1) (h0 : s ≠ 0) (t : I) :
    Icc.convexComb mid s t ≠ 1 ∧ Icc.convexComb mid s t ≠ 0 := by
  have hs : s ∈ Ioo (0 : I) 1 :=
    ⟨lt_of_le_of_ne bot_le (Ne.symm h0), lt_of_le_of_ne le_top h1⟩
  have hm : mid ∈ Ioo (0 : I) 1 :=
    ⟨lt_of_le_of_ne bot_le (Ne.symm mid_ne_zero), lt_of_le_of_ne le_top mid_ne_one⟩
  have hi : Icc.convexComb mid s t ∈ Ioo (0 : I) 1 := by
    rcases le_total mid s with h | h
    · exact ⟨hm.1.trans_le (Icc.le_convexComb h t), (Icc.convexComb_le h t).trans_lt hs.2⟩
    rw [← Icc.convexComb_symm]
    exact ⟨hs.1.trans_le (Icc.le_convexComb h _), (Icc.convexComb_le h _).trans_lt hm.2⟩
  exact ⟨hi.2.ne, hi.1.ne'⟩

/-- The open cylinder is homotopy equivalent to its middle slice. -/
def interEquiv : ContinuousMap.HomotopyEquiv (lower f ∩ upper f : Set _) A where
  toFun := ⟨fun z ↦ base f z.val, (continuousOn_base f).comp_continuous continuous_subtypeVal
    fun z ↦ ⟨z.property.2, z.property.1⟩⟩
  invFun := ⟨fun a ↦ ⟨cyl f (a, mid), mid_ne_one, mid_ne_zero⟩, by fun_prop⟩
  left_inv := by
    let H : I × (lower f ∩ upper f : Set _) → (lower f ∩ upper f : Set _) := fun z ↦
      ⟨cyl f (base f z.2.val, Icc.convexComb mid (height f z.2.val) z.1),
        blend_mem z.2.property.1 z.2.property.2 z.1⟩
    have hc : Continuous H := by
      apply Continuous.subtype_mk
      apply (continuous_cyl f).comp
      apply Continuous.prodMk
      · exact (continuousOn_base f).comp_continuous (by fun_prop)
          fun z ↦ ⟨z.2.property.2, z.2.property.1⟩
      · exact Icc.continuous_convexComb_prod.comp
          (continuous_const.prodMk
            (((continuous_height f).comp (continuous_subtypeVal.comp continuous_snd)).prodMk
              continuous_fst))
    refine ⟨⟨⟨H, hc⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩
    · apply Subtype.ext
      change cyl f (_, Icc.convexComb mid _ 0) = cyl f (base f z.val, mid)
      rw [Icc.convexComb_zero]
    · apply Subtype.ext
      change cyl f (_, Icc.convexComb mid _ 1) = z.val
      rw [Icc.convexComb_one, cyl_base_height f z.property.2]
  right_inv := by
    convert ContinuousMap.Homotopic.refl (ContinuousMap.id A) using 1
    ext a
    exact base_cyl f (a, mid) mid_ne_zero mid_ne_one

instance [PathConnectedSpace B] : PathConnectedSpace (MapCone f) := by
  have := contractible_upper f
  have := pathConnectedSpace_of_homotopyEquiv (lowerEquiv f)
  have hu : IsPathConnected (lower f) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  have hv : IsPathConnected (upper f) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  exact pathConnectedSpace_iff_univ.mpr ((cover f) ▸ hu.union hv
    ⟨cyl f (Classical.arbitrary A, mid), mid_ne_one, mid_ne_zero⟩)

private theorem triangle : (lowerEquiv f).toFun.comp (mvInclUVToU (lower f) (upper f)) =
    f.comp (interEquiv f).toFun := by
  ext z
  change proj f z.val = f (base f z.val)
  have h := proj_cyl f (base f z.val, height f z.val) z.property.1
  rw [cyl_base_height f z.property.2] at h
  exact h

private theorem incl_bijective (n : ℕ) (h : Bijective (singularHomologyMap ℤ f n)) :
    Bijective (singularHomologyMap ℤ (mvInclUVToU (lower f) (upper f)) n) := by
  let i := singularHomologyMap ℤ (mvInclUVToU (lower f) (upper f)) n
  let p := homotopyEquivSingularHomologyEquiv ℤ (lowerEquiv f) n
  let q := homotopyEquivSingularHomologyEquiv ℤ (interEquiv f) n
  have he : (⇑p) ∘ i = (singularHomologyMap ℤ f n) ∘ q := by
    have hcomp := congrArg (fun g ↦ singularHomologyMap ℤ g n) (triangle f)
    rw [singularHomologyMap_comp, singularHomologyMap_comp] at hcomp
    exact funext fun x ↦ congrArg (fun k ↦ k x) hcomp
  have hb : Bijective ((⇑p) ∘ i) := he.symm ▸ h.comp q.bijective
  refine ⟨fun a b hab ↦ hb.1 (congrArg p hab), fun b ↦ ?_⟩
  obtain ⟨a, ha⟩ := hb.2 (p b)
  exact ⟨a, p.injective ha⟩

omit [Nonempty A] in
private theorem subsingleton_of_cover {X : Type} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [ContractibleSpace V] [PathConnectedSpace (U ∩ V : Set X)]
    (h : ∀ m, 1 ≤ m → Bijective (singularHomologyMap ℤ (mvInclUVToU U V) m)) (n : ℕ) :
    Subsingleton (SingularHomology ℤ X (n + 1)) := by
  have hinj : Injective (singularHomologyMap ℤ (mvInclUVToU U V) n) := by
    cases n with
    | zero =>
      intro a b hab
      have he := congrArg (singularHomologyZeroAug ℤ U) hab
      rw [singularHomologyZeroAug_naturality, singularHomologyZeroAug_naturality] at he
      exact (pathConnectedSingularHomologyZeroEquiv ℤ).injective he
    | succ m => exact (h _ (by omega)).1
  have hz (x : SingularHomology ℤ X (n + 1)) : x = 0 := by
    have hh := (mayerVietoris_exact_left ℤ hU hV hUV n _).mpr ⟨x, rfl⟩
    have hδ : mayerVietorisBoundary ℤ hU hV hUV n x = 0 := by
      apply hinj
      exact (congrArg Prod.fst hh).trans
        ((singularHomologyMap ℤ (mvInclUVToU U V) n).hom.map_zero.symm)
    obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℤ hU hV hUV n x).mp hδ
    obtain ⟨y, hy⟩ := (h (n + 1) (by omega)).2 p.1
    have : Subsingleton (SingularHomology ℤ V (n + 1)) :=
      contractible_singularHomology_subsingleton ℤ (by omega)
    rw [← hp]
    exact (mayerVietoris_exact_mid ℤ hU hV hUV _ p).mpr
      ⟨y, Prod.ext hy (Subsingleton.elim _ _)⟩
  exact ⟨fun a b ↦ (hz a).trans (hz b).symm⟩

omit [Nonempty A] in
/-- The mapping cone of a map between path-connected spaces inducing isomorphisms
on integral homology in every positive degree is acyclic. -/
theorem acyclic [PathConnectedSpace A] [PathConnectedSpace B]
    (h : ∀ n : ℕ, 1 ≤ n → Bijective (singularHomologyMap ℤ f n)) :
    AcyclicSpace (MapCone f) := by
  have := contractible_upper f
  have := pathConnectedSpace_of_homotopyEquiv (interEquiv f)
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ n =>
    exact subsingleton_of_cover (isOpen_lower f) (isOpen_upper f) (cover f)
      (fun m hm ↦ incl_bijective f m (h m hm)) n

end TopologyByExample.Presentation.MapCone

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.Presentation.Cover
section _Consolidated_004

/-!
# Finite coverings from parametrized configurations

An unordered configuration over each point defines a covering if the points
can be continuously numbered after pulling back along a compact presentation
of the base. Openness descends along the quotient. Distinct entries in any
one configuration form a closed set of pairs, giving local injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation

open Function

variable {X D T L : Type} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace T]

/-- The points of the varying configuration, tagged by their basepoints. -/
abbrev Sheets (s : X → Set T) := {p : X × T // p.2 ∈ s p.1}

/-- Forget the chosen point of the configuration. -/
def forget {s : X → Set T} (e : Sheets s) : X := e.val.1

/-- Numbering a finite configuration over a compact parametrization suffices
to prove that its projection is a covering. -/
theorem covering_of_numbering [T2Space X] [CompactSpace D] [T2Space T] [Finite L]
    (s : X → Set T) (p : D → X) (hp : Continuous p) (hs : Surjective p)
    (r : D → L → T) (hr : ∀ i, Continuous fun d ↦ r d i)
    (hi : ∀ d, Injective (r d)) (he : ∀ d, range (r d) = s (p d)) :
    IsCoveringMap (forget (s := s)) := by
  let e : L → D → Sheets s := fun i d ↦
    ⟨(p d, r d i), (he d) ▸ mem_range_self i⟩
  have hc (i : L) : Continuous (e i) := (hp.prodMk (hr i)).subtype_mk _
  have lift (d : D) (a : Sheets s) (ha : forget a = p d) : ∃ i, e i d = a := by
    have h : a.val.2 ∈ range (r d) := by rw [he, ← ha]; exact a.property
    obtain ⟨i, h⟩ := h
    exact ⟨i, Subtype.ext (Prod.ext ha.symm h)⟩
  have : CompactSpace (Sheets s) := by
    have hh : (⋃ i, range (e i)) = univ := by
      refine eq_univ_of_forall fun a ↦ ?_
      obtain ⟨d, hd⟩ := hs (forget a)
      obtain ⟨i, he'⟩ := lift d a hd.symm
      exact mem_iUnion.mpr ⟨i, d, he'⟩
    exact ⟨hh ▸ isCompact_iUnion (fun i ↦ isCompact_range (hc i))⟩
  have ho : IsOpenMap (forget (s := s)) := by
    intro U hU
    apply (hp.isClosedMap.isQuotientMap hp hs).isCoinducing.isOpen_preimage.mp
    have heq : p ⁻¹' (forget '' U) = ⋃ i, e i ⁻¹' U := by
      ext d
      constructor
      · rintro ⟨a, ha, he'⟩
        obtain ⟨i, rfl⟩ := lift d a he'
        exact mem_iUnion.mpr ⟨i, ha⟩
      · intro h
        obtain ⟨i, hi'⟩ := mem_iUnion.mp h
        exact ⟨e i d, hi', rfl⟩
    rw [heq]
    exact isOpen_iUnion fun i ↦ hU.preimage (hc i)
  let bad : Set (Sheets s × Sheets s) :=
    ⋃ i : {a : L × L // a.1 ≠ a.2}, range fun d ↦ (e i.val.1 d, e i.val.2 d)
  have hb : IsClosed bad := isClosed_iUnion_of_finite fun i ↦
    (isCompact_range ((hc i.val.1).prodMk (hc i.val.2))).isClosed
  rw [← isLocalHomeomorph_iff_isCoveringMap, isLocalHomeomorph_iff_isOpenEmbedding_restrict]
  intro a
  have ha : (a, a) ∉ bad := by
    intro h
    obtain ⟨i, d, hd⟩ := mem_iUnion.mp h
    have he' : e i.val.1 d = e i.val.2 d := (congrArg Prod.fst hd).trans
      (congrArg Prod.snd hd).symm
    exact i.property (hi d (congrArg (fun v : Sheets s ↦ v.val.2) he'))
  obtain ⟨U, hu, V, hv, huv⟩ := mem_nhds_prod_iff.mp (hb.isOpen_compl.mem_nhds ha)
  let W := interior (U ∩ V)
  have hw : IsOpen W := isOpen_interior
  refine ⟨W, hw.mem_nhds (mem_interior_iff_mem_nhds.mpr (inter_mem hu hv)),
    IsOpenEmbedding.of_continuous_injective_isOpenMap
      (continuous_subtypeVal.fst.comp continuous_subtypeVal) ?_ (ho.domRestrict hw)⟩
  intro b c h
  obtain ⟨d, hd⟩ := hs (forget b.val)
  obtain ⟨i, hi'⟩ := lift d b.val hd.symm
  obtain ⟨j, hj'⟩ := lift d c.val (h.symm.trans hd.symm)
  by_cases hij : i = j
  · subst j
    exact Subtype.ext (hi'.symm.trans hj')
  exact (huv (show (b.val, c.val) ∈ U ×ˢ V from
    ⟨(interior_subset b.property).1, (interior_subset c.property).2⟩)
      (mem_iUnion.mpr ⟨⟨(i, j), hij⟩, d, Prod.ext hi' hj'⟩)).elim

end TopologyByExample.Presentation

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.Presentation.Petals
section _Consolidated_005

/-!
# Homology of a bouquet map given by relator loops

Lift each petal to a single Cayley edge to identify its fundamental group class.
Thus two homomorphisms out of the fundamental group agree if they agree on the
petals. Naturality of the concrete cycle description of the Hurewicz map then
gives an integral homology test for maps out of a bouquet.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Presentation

open Bouquet CWComplexes

variable {ι : Type}

/-- The based loop going once along a petal. -/
def petalLoop (i : ι) : Path (center (ι := ι)) center :=
  ⟨⟨petal i, continuous_petal i⟩, petal_zero i, petal_one i⟩

/-- Evaluation of the petal loop. -/
@[simp] theorem petalLoop_apply (i : ι) (t : I) : petalLoop i t = petal i t := rfl

section Gluing

variable {X : Type*} [TopologicalSpace X] {x : X} (w : ι → Path x x)

/-- Evaluation by cases on the center and the open petals. -/
def glueFun : Bouquet ι → X
  | center => x
  | pt i r => w i ⟨r.val, r.property.1.le, r.property.2.le⟩

/-- Evaluation along the entire closed petal interval. -/
theorem glueFun_petal (i : ι) (t : I) : glueFun w (petal i t) = w i t := by
  rcases t.property.1.eq_or_lt with h | h
  · have ht : t = 0 := Subtype.ext h.symm
    rw [ht, petal_zero, Path.source]
    rfl
  rcases t.property.2.eq_or_lt with h' | h'
  · have ht : t = 1 := Subtype.ext h'
    rw [ht, petal_one, Path.target]
    rfl
  · rw [petal_of_mem_Ioo i h h']
    rfl

/-- The map from a bouquet specified by one based loop on each petal. -/
def glueLoops : C(Bouquet ι, X) :=
  ⟨glueFun w, (Bouquet.continuous_iff _).mpr fun i ↦
    (w i).continuous.congr fun t ↦ (glueFun_petal w i t).symm⟩

/-- The meeting point of a family of loops. -/
@[simp] theorem glueLoops_center : glueLoops w center = x := rfl

/-- Restriction of the glued map to a petal. -/
@[simp] theorem glueLoops_petal (i : ι) (t : I) : glueLoops w (petal i t) = w i t :=
  glueFun_petal w i t

end Gluing

variable (w : ι → Path (center (ι := ι)) center)

/-- The based self-map of a bouquet specified by relator loops. -/
def relatorMap : C(Bouquet ι, Bouquet ι) := glueLoops w

/-- The relator map is pointed. -/
@[simp] theorem relatorMap_center : relatorMap w center = center := rfl

/-- The relator map reads its prescribed loop on each petal. -/
@[simp] theorem relatorMap_petal (i : ι) (t : I) : relatorMap w (petal i t) = w i t :=
  glueLoops_petal w i t

/-- The Cayley tree identifies each petal with the inverse of a free generator,
because the group operation on based loops uses reverse concatenation. -/
theorem petalLoop_generator (i : ι) :
    fundamentalGroupMulEquiv (FundamentalGroup.fromPath (.mk (petalLoop i))) =
      (FreeGroup.of i)⁻¹ := by
  let e : CayleyTree.proj ⁻¹' {center (ι := ι)} := ⟨CayleyTree.vertex 1, rfl⟩
  have h := CayleyTree.isQuotientCoveringMap_proj.fundamentalGroupToMulOpposite_apply_mk_eq
    (e := e) (γ := petalLoop i) (g := FreeGroup.of i)
    (Γ := ⟨CayleyTree.edge 1 i, CayleyTree.continuous_edge 1 i⟩)
    (funext (CayleyTree.proj_edge 1 i)) (CayleyTree.edge_zero 1 i)
    (by change CayleyTree.edge 1 i 1 = FreeGroup.of i • CayleyTree.vertex 1
        simp [CayleyTree.edge_one, CayleyTree.smul_vertex])
  exact congrArg (mulOppositeInvEquiv (FreeGroup ι)) h

/-- A homomorphism from the fundamental group of a bouquet is determined by the petals. -/
theorem ext_petals {G : Type*} [Group G]
    (f g : FundamentalGroup (Bouquet ι) center →* G)
    (h : ∀ i : ι, f (FundamentalGroup.fromPath (.mk (petalLoop i))) =
      g (FundamentalGroup.fromPath (.mk (petalLoop i)))) : f = g := by
  let e := fundamentalGroupMulEquiv (ι := ι)
  have he : f.comp e.symm.toMonoidHom = g.comp e.symm.toMonoidHom := by
    apply FreeGroup.ext_hom
    intro i
    have hi : e.symm (FreeGroup.of i) =
        (FundamentalGroup.fromPath (.mk (petalLoop i)))⁻¹ := by
      apply e.injective
      rw [MulEquiv.apply_symm_apply, map_inv, show e _ = _ from petalLoop_generator i, inv_inv]
    change f (e.symm (FreeGroup.of i)) = g (e.symm (FreeGroup.of i))
    rw [hi, map_inv, map_inv, h i]
  ext a
  have ha := DFunLike.congr_fun he (e a)
  simpa using ha

section Naturality

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x : X}

/-- The image of a loop class in singular homology is natural in the space. -/
theorem hurewicz_loop_map (f : C(X, Y)) (γ : Path x x) :
    singularHomologyMap ℤ f 1
        (hurewiczHom x (FundamentalGroup.fromPath (.mk γ))).toAdd =
      (hurewiczHom (f x) (FundamentalGroup.fromPath (.mk (γ.map f.continuous)))).toAdd := by
  let a : concreteZSucc ℤ X 0 := ⟨pathChain γ, pathChain_mem_concreteZ1 γ⟩
  let b : concreteZSucc ℤ Y 0 := ⟨pathChain (γ.map f.continuous), pathChain_mem_concreteZ1 _⟩
  change singularHomologyMap ℤ f 1
      ((singularHomologySuccEquivConcrete ℤ X 0).symm (Submodule.Quotient.mk a)) =
    (singularHomologySuccEquivConcrete ℤ Y 0).symm (Submodule.Quotient.mk b)
  apply (singularHomologySuccEquivConcrete ℤ Y 0).injective
  rw [CWManifolds.singularHomologySuccEquivConcrete_map, LinearEquiv.apply_symm_apply]
  apply congrArg Submodule.Quotient.mk
  apply Subtype.ext
  change concreteMapChain ℤ f 1 (pathChain γ) = pathChain (γ.map f.continuous)
  rw [pathChain, concreteMapChain_single]
  rfl

/-- Every element of first integral homology is represented by a based loop. -/
theorem hurewicz_surjective [PathConnectedSpace X] (x : X) :
    Function.Surjective (hurewiczHom x) := by
  intro c
  obtain ⟨a, rfl⟩ := (hurewiczH1 x).surjective c
  obtain ⟨b, rfl⟩ := Group.Abelianization.surjective_of _ a
  exact ⟨b, rfl⟩

end Naturality

/-- The first homology class of a petal loop. -/
def petalClass (i : ι) : SingularHomology ℤ (Bouquet ι) 1 :=
  (hurewiczHom center (FundamentalGroup.fromPath (.mk (petalLoop i)))).toAdd

/-- The class of a loop in the abelianization of the bouquet group. -/
def loopAb (γ : Path (center (ι := ι)) center) :
    Group.Abelianization (FundamentalGroup (Bouquet ι) center) :=
  Group.Abelianization.of (FundamentalGroup.fromPath (.mk γ))

/-- Homology endomorphisms are determined by the images of the petal classes. -/
theorem ext_petalClasses (f g : SingularHomology ℤ (Bouquet ι) 1 →ₗ[ℤ]
    SingularHomology ℤ (Bouquet ι) 1) (h : ∀ i, f (petalClass i) = g (petalClass i)) :
    f = g := by
  have hfg := ext_petals
    ((AddMonoidHom.toMultiplicative f.toAddMonoidHom).comp (hurewiczHom center))
    ((AddMonoidHom.toMultiplicative g.toAddMonoidHom).comp (hurewiczHom center))
    (fun i ↦ congrArg Multiplicative.ofAdd (h i))
  exact LinearMap.ext fun a ↦ by
    obtain ⟨u, hu⟩ := hurewicz_surjective center (Multiplicative.ofAdd a)
    have ht : (hurewiczHom center u).toAdd = a := congrArg Multiplicative.toAdd hu
    rw [← ht]
    exact congrArg Multiplicative.toAdd (DFunLike.congr_fun hfg u)

/-- The homology image of a petal under the relator map reads the abelianized word. -/
theorem relatorMap_class (i : ι) :
    (singularHomologyMap ℤ (relatorMap w) 1).hom (petalClass i) =
      (hurewiczH1 center (loopAb (w i))).toAdd := by
  have he : (petalLoop i).map (relatorMap w).continuous = w i := by
    ext t
    exact relatorMap_petal w i t
  change singularHomologyMap ℤ (relatorMap w) 1
    (hurewiczHom center (FundamentalGroup.fromPath (.mk (petalLoop i)))).toAdd = _
  rw [hurewicz_loop_map, he]
  rfl

private theorem relatorMap_bijective_of_one
    (h : Function.Bijective (singularHomologyMap ℤ (relatorMap w) 1))
    (n : ℕ) (hn : 1 ≤ n) : Function.Bijective (singularHomologyMap ℤ (relatorMap w) n) := by
  by_cases he : n = 1
  · exact he.symm ▸ h
  have := singularHomology_ge_two_subsingleton (ι := ι) ℤ (n := n) (by omega)
  exact Function.bijective_of_subsingleton _

/-- The relator map induces an isomorphism on positive-degree homology if every
relator abelianizes to its corresponding generator. -/
theorem relatorMap_bijective (h : ∀ i, loopAb (w i) = loopAb (petalLoop i))
    (n : ℕ) (hn : 1 ≤ n) : Function.Bijective (singularHomologyMap ℤ (relatorMap w) n) := by
  apply relatorMap_bijective_of_one w _ n hn
  have he : (singularHomologyMap ℤ (relatorMap w) 1).hom = LinearMap.id := by
    apply ext_petalClasses
    intro i
    rw [relatorMap_class, h]
    rfl
  change Function.Bijective (singularHomologyMap ℤ (relatorMap w) 1).hom
  rw [he]
  exact Function.bijective_id

private theorem exists_assignment (v : ι → SingularHomology ℤ (Bouquet ι) 1) :
    ∃ g : SingularHomology ℤ (Bouquet ι) 1 →ₗ[ℤ] SingularHomology ℤ (Bouquet ι) 1,
      ∀ i, g (petalClass i) = v i := by
  have repr (i : ι) : ∃ γ : Path (center (ι := ι)) center,
      (hurewiczH1 center (loopAb γ)).toAdd = v i := by
    obtain ⟨a, ha⟩ := (hurewiczH1 center).surjective (Multiplicative.ofAdd (v i))
    obtain ⟨b, rfl⟩ := Group.Abelianization.surjective_of _ a
    rcases b with ⟨p⟩
    induction p using Path.Homotopic.Quotient.ind with
    | mk γ => exact ⟨γ, congrArg Multiplicative.toAdd ha⟩
  choose u hu using repr
  exact ⟨(singularHomologyMap ℤ (relatorMap u) 1).hom, fun i ↦
    (relatorMap_class u i).trans (hu i)⟩

/-- A pair of relators with exponent columns `(2, -3)` and `(-3, 5)` acts
invertibly on integral homology. The inverse matrix has columns `(5, 3)`
and `(3, 2)`. -/
theorem relatorMap_bijective_pair (u : Bool → Path (center (ι := Bool)) center)
    (h0 : loopAb (u false) = loopAb (petalLoop false) ^ 2 * (loopAb (petalLoop true) ^ 3)⁻¹)
    (h1 : loopAb (u true) = (loopAb (petalLoop false) ^ 3)⁻¹ * loopAb (petalLoop true) ^ 5)
    (n : ℕ) (hn : 1 ≤ n) : Function.Bijective (singularHomologyMap ℤ (relatorMap u) n) := by
  apply relatorMap_bijective_of_one u _ n hn
  let f := (singularHomologyMap ℤ (relatorMap u) 1).hom
  let a := petalClass false
  let b := petalClass true
  have ha : f a = 2 • a - 3 • b := by
    unfold f a
    rw [relatorMap_class, h0, map_mul, map_inv, map_pow, map_pow, toAdd_mul, toAdd_pow,
      toAdd_inv, toAdd_pow, sub_eq_add_neg]
    rfl
  have hb : f b = -(3 • a) + 5 • b := by
    unfold f b
    rw [relatorMap_class, h1, map_mul, map_inv, map_pow, map_pow, toAdd_mul, toAdd_inv,
      toAdd_pow, toAdd_pow]
    rfl
  obtain ⟨g, hg⟩ := exists_assignment (fun i : Bool ↦ if i then 3 • a + 2 • b else 5 • a + 3 • b)
  have ga : g a = 5 • a + 3 • b := hg false
  have gb : g b = 3 • a + 2 • b := hg true
  have hl : g.comp f = LinearMap.id := by
    apply ext_petalClasses
    rintro (_ | _)
    · change g (f a) = a
      rw [ha, map_sub, map_nsmul, map_nsmul, ga, gb]
      abel
    · change g (f b) = b
      rw [hb, map_add, map_neg, map_nsmul, map_nsmul, ga, gb]
      abel
  have hr : f.comp g = LinearMap.id := by
    apply ext_petalClasses
    rintro (_ | _)
    · change f (g a) = a
      rw [ga, map_add, map_nsmul, map_nsmul, ha, hb]
      abel
    · change f (g b) = b
      rw [gb, map_add, map_nsmul, map_nsmul, ha, hb]
      abel
  exact Function.bijective_iff_has_inverse.mpr ⟨g, LinearMap.congr_fun hl, LinearMap.congr_fun hr⟩

end TopologyByExample.Presentation

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.Presentation.Number
section _Consolidated_006

/-!
# Numbered sheets on a presentation complex

A finite configuration over the target bouquet extends over the mapping cone
when continuous numberings on the closed squares have the prescribed ranges on
the attaching edges and matching data on the sides and top. Numberings need
only agree as unordered configurations on the attaching edges.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Function
open scoped unitInterval

namespace TopologyByExample.Presentation

open Bouquet MapCone

private theorem petal_surjective (b : Bouquet Bool) : ∃ j t, petal j t = b := by
  cases b with
  | center => exact ⟨false, 0, petal_zero false⟩
  | pt j r =>
    let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
    exact ⟨j, t, petal_of_mem_Ioo j r.property.1 r.property.2⟩

private theorem extend_faces {Z : Type*} (w : Bool → Path (center (ι := Bool)) center)
    (g : Bouquet Bool → Z) (H : Bool → I → I → Z)
    (h0 : ∀ j t, H j t 0 = g (w j t))
    (hs : ∀ j t, H j 0 t = H false 0 t ∧ H j 1 t = H false 0 t)
    (h1 : ∀ j t, H j t 1 = H false 0 1) :
    ∃ G : MapCone (relatorMap w) → Z, (∀ x, G (incl (relatorMap w) x) = g x) ∧
      ∀ j t u, G (cyl (relatorMap w) (petal j t, u)) = H j t u := by
  let k : Bouquet Bool → I → Z
    | Bouquet.center => H false 0
    | pt j r => H j ⟨r.val, r.property.1.le, r.property.2.le⟩
  have hk (j : Bool) (t u : I) : k (petal j t) u = H j t u := by
    rcases t.property.1.eq_or_lt with h | h
    · rw [show t = 0 from Subtype.ext h.symm, petal_zero]
      exact (hs j u).1.symm
    rcases t.property.2.eq_or_lt with h' | h'
    · rw [show t = 1 from Subtype.ext h', petal_one]
      exact (hs j u).2.symm
    rw [petal_of_mem_Ioo j h h']
  let f := relatorMap w
  refine ⟨fun z ↦ if height f z = 0 then g (proj f z)
    else if height f z = 1 then H false 0 1 else k (base f z) (height f z), ?_, ?_⟩
  · intro b
    simp [f]
  · intro j t u
    by_cases hu : u = 0
    · subst u
      simp [f, h0]
    by_cases hu' : u = 1
    · subst u
      simp [f, h1]
    simp [f, hu, hu', base_cyl (relatorMap w) (petal j t, u) hu hu', hk]

/-- Compatible numbered configurations on the edges and faces of the presentation
give a covering of the whole mapping cone. -/
theorem cover_cone {T L : Type} [TopologicalSpace T] [T2Space T] [Finite L]
    (w : Bool → Path (center (ι := Bool)) center) (s : Bouquet Bool → Set T)
    (edge : Bool → I → L → T) (face : Bool → I → I → L → T)
    (ec : ∀ j i, Continuous fun t ↦ edge j t i) (ei : ∀ j t, Injective (edge j t))
    (er : ∀ j t, range (edge j t) = s (petal j t))
    (fc : ∀ j i, Continuous fun x : I × I ↦ face j x.1 x.2 i)
    (fi : ∀ j t u, Injective (face j t u)) (bottom : ∀ j t, range (face j t 0) = s (w j t))
    (side : ∀ j t i, face j 0 t i = face false 0 t i ∧ face j 1 t i = face false 0 t i)
    (top : ∀ j t i, face j t 1 i = face false 0 1 i) :
    ∃ S : MapCone (relatorMap w) → Set T, IsCoveringMap (forget (s := S)) ∧
      (∀ x, S (incl (relatorMap w) x) = s x) ∧
      ∀ j t u i, face j t u i ∈ S (cyl (relatorMap w) (petal j t, u)) := by
  obtain ⟨S, hS, hF⟩ := extend_faces w s (fun j t u ↦ range (face j t u)) bottom
    (fun j t ↦ ⟨congrArg range (funext fun i ↦ (side j t i).1),
      congrArg range (funext fun i ↦ (side j t i).2)⟩)
    (fun j t ↦ congrArg range (funext (top j t)))
  refine ⟨S, ?_, hS, fun j t u i ↦ by rw [hF]; exact mem_range_self i⟩
  let f := relatorMap w
  let D := (Bool × I) ⊕ (Bool × I × I)
  let p : D → MapCone f := Sum.elim
    (fun y ↦ incl f (petal y.1 y.2))
    (fun y ↦ cyl f (petal y.1 y.2.1, y.2.2))
  let r : D → L → T := Sum.elim (fun y ↦ edge y.1 y.2) (fun y ↦ face y.1 y.2.1 y.2.2)
  have hp : Continuous p := continuous_sum_dom.mpr ⟨continuous_prod_of_discrete_left.mpr
    (fun j ↦ (continuous_incl f).comp (continuous_petal j)), continuous_prod_of_discrete_left.mpr
    (fun j ↦ (continuous_cyl f).comp
      (((continuous_petal j).comp continuous_fst).prodMk continuous_snd))⟩
  have hs : Surjective p := by
    intro z
    induction z using MapCone.inductionOn with
    | hi b =>
      obtain ⟨j, t, rfl⟩ := petal_surjective b
      exact ⟨.inl (j, t), rfl⟩
    | hc x =>
      obtain ⟨b, u⟩ := x
      obtain ⟨j, t, rfl⟩ := petal_surjective b
      exact ⟨.inr (j, t, u), rfl⟩
  apply covering_of_numbering S p hp hs r
  · exact fun i ↦ continuous_sum_dom.mpr
      ⟨continuous_prod_of_discrete_left.mpr fun j ↦ ec j i,
        continuous_prod_of_discrete_left.mpr fun j ↦ fc j i⟩
  · rintro (⟨j,t⟩ | ⟨j,t,u⟩)
    · exact ei j t
    · exact fi j t u
  · rintro (⟨j,t⟩ | ⟨j,t,u⟩)
    · exact (er j t).trans (hS _).symm
    · exact (hF j t u).symm

end TopologyByExample.Presentation

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.Presentation.Sphere
section _Consolidated_007

/-!
# Detecting a nontrivial second homotopy group by lifting a square

A nontrivial double loop detects essential spheres in other spaces. We only
need a lift of the square with equal vertical edges and constant top edge.
If the bottom loop contracts in the fiber, close up this lift by whiskering
the rows along the vertical edge, then capping in the fiber at either end.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Presentation.Detection

open CWManifolds

private structure TestData where
  carrier : Type
  [top : TopologicalSpace carrier]
  [sep : T2Space carrier]
  base : carrier
  loop : Path (Path.refl base) (Path.refl base)
  essential : ¬loop.Homotopic (Path.refl (Path.refl base))

private theorem exists_testData : Nonempty TestData := by
  by_contra hex
  apply sphere_not_aspherical
  refine ⟨fun x n hn ↦ ?_⟩
  let i : Fin n := ⟨0, by omega⟩
  let M := {l : Fin n // l ≠ i}
  let j : M := ⟨⟨1, by omega⟩, by simp [i]⟩
  let A := ↥(GenLoop {l : M // l ≠ j} (EuclSphere 2) x)
  let y : A := GenLoop.const
  let e := GenLoop.loopHomeo (x := x) j
  let e' := Homeomorph.fundamentalGroupMulEquiv e GenLoop.const
  have he : e GenLoop.const = Path.refl y := by ext t u; rfl
  have htriv (g : FundamentalGroup (Path y y) (Path.refl y)) : g = 1 := by
    rcases g with ⟨p⟩
    induction p using Path.Homotopic.Quotient.ind with
    | mk γ =>
      apply congrArg CategoryTheory.End.of
      apply Path.Homotopic.Quotient.eq.mpr
      by_contra h
      exact hex ⟨{carrier := A, base := y, loop := γ, essential := h}⟩
  have hsub : Subsingleton (FundamentalGroup (Path y y) (e GenLoop.const)) := by
    rw [he]
    exact ⟨fun a b ↦ (htriv a).trans (htriv b).symm⟩
  exact ((homotopyGroupEquivFundamentalGroup (x := x) i).trans e'.toEquiv).subsingleton

private def witness : TestData := Classical.choice exists_testData

/-- A Hausdorff space admitting an essential double loop. -/
def Y := witness.carrier

@[no_expose] instance : TopologicalSpace Y := witness.top

instance : T2Space Y := witness.sep

/-- Base point of the detecting loop. -/
def y₀ : Y := witness.base

private def P : Path (Path.refl y₀) (Path.refl y₀) := witness.loop

/-- The detecting double loop, read as a square. -/
def test : C(I × I, Y) :=
  ⟨fun u ↦ P u.2 u.1, (Path.continuous_uncurry_iff.mpr P.continuous).comp continuous_swap⟩

@[simp] theorem test_zero_left (t : I) : test (0, t) = y₀ := (P t).source

@[simp] theorem test_one_left (t : I) : test (1, t) = y₀ := (P t).target

@[simp] theorem test_zero_right (s : I) : test (s, 0) = y₀ := by
  change P 0 s = _
  rw [P.source]
  rfl

@[simp] theorem test_one_right (s : I) : test (s, 1) = y₀ := by
  change P 1 s = _
  rw [P.target]
  rfl

section Rows

variable {Z : Type*} [TopologicalSpace Z] (H : C(I × I, Z))
  (hside : ∀ t, H (0, t) = H (1, t))

private def edge : Path (H (0, 0)) (H (0, 1)) :=
  ⟨⟨fun t ↦ H (0, t), by fun_prop⟩, rfl, rfl⟩

include hside in
private def row (t : I) : Path (edge H t) (edge H t) :=
  ⟨⟨fun s ↦ H (s, t), by fun_prop⟩, rfl, (hside t).symm⟩

private def strip (t : I) : Path (edge H 0) (edge H 0) :=
  let u := (edge H).subpath 0 t
  (u.trans (row H hside t)).trans u.symm

private theorem strip_continuous : Continuous (strip H hside) := by
  apply Path.continuous_uncurry_iff.mp
  let u (t : I) := (edge H).subpath 0 t
  have hu : Continuous (fun p : I × I ↦ u p.1 p.2) :=
    (edge H).subpath_continuous_family.comp
      (show Continuous (fun p : I × I ↦ ((0 : I), p)) by fun_prop)
  have hr : Continuous (fun p : I × I ↦ row H hside p.1 p.2) :=
    H.continuous.comp continuous_swap
  exact Path.trans_continuous_family _ (Path.trans_continuous_family u hu _ hr) _
    (Path.symm_continuous_family u hu)

private theorem strip_one (htop : ∀ s, H (s, 1) = H (0, 1)) :
    row H hside 1 = Path.refl (edge H 1) := by
  ext s
  exact htop s

private theorem strip_homotopic : (strip H hside 0).Homotopic (strip H hside 1) :=
  ⟨{ toContinuousMap := ⟨_, Path.continuous_uncurry_iff.mpr (strip_continuous H hside)⟩
     map_zero_left := fun _ ↦ rfl
     map_one_left := fun _ ↦ rfl
     prop' := by
       rintro t s (rfl | ht)
       · exact (strip H hside t).source.trans (strip H hside 0).source.symm
       · change s = 1 at ht
         subst s
         exact (strip H hside t).target.trans (strip H hside 0).target.symm }⟩

/-- A cylinder with constant top contracts its bottom loop as a based loop. -/
theorem null_of_square (htop : ∀ s, H (s, 1) = H (0, 1))
    (hside : ∀ t, H (0, t) = H (1, t)) {z : Z} (p : Path z z)
    (hp : ∀ s, p s = H (s, 0)) : p.Homotopic (Path.refl z) := by
  have hz : z = H (0, 0) := p.source.symm.trans (hp 0)
  subst z
  have hp' : p = row H hside 0 := by ext s; exact hp s
  rw [hp']
  have h := strip_homotopic H hside
  unfold strip at h
  simp only [Path.subpath_self, strip_one H hside htop] at h
  exact ((Path.Homotopic.trans_refl _).trans (.refl_trans _)).symm.trans (h.trans
    (((Path.Homotopic.trans_refl _).hcomp (.refl _)).trans (.trans_symm _)))

end Rows

/-- Turn a homotopy of squares relative to the boundary into a based homotopy
of loops in the based loop space. -/
private theorem homotopic_of_cube (F G : Path (Path.refl y₀) (Path.refl y₀))
    (K : C(I × I × I, Y)) (hzero : ∀ t s, K (0, t, s) = F t s)
    (hone : ∀ t s, K (1, t, s) = G t s)
    (htzero : ∀ u s, K (u, 0, s) = y₀) (htone : ∀ u s, K (u, 1, s) = y₀)
    (hszero : ∀ u t, K (u, t, 0) = y₀) (hsone : ∀ u t, K (u, t, 1) = y₀) :
    F.Homotopic G := by
  let k (p : I × I) : Path y₀ y₀ :=
    ⟨⟨fun s ↦ K (p.1, p.2, s), by fun_prop⟩, hszero _ _, hsone _ _⟩
  have hk : Continuous k :=
    Path.continuous_uncurry_iff.mp (K.continuous.comp
      (show Continuous (fun p : (I × I) × I ↦ (p.1.1, p.1.2, p.2)) by fun_prop))
  refine ⟨{ toContinuousMap := ⟨k, hk⟩
            map_zero_left := fun t ↦ Path.ext (funext (hzero t))
            map_one_left := fun t ↦ Path.ext (funext (hone t))
            prop' := ?_ }⟩
  rintro u t (rfl | ht)
  · change k (u, 0) = F 0
    rw [F.source]
    exact Path.ext (funext (htzero u))
  · change t = 1 at ht
    subst t
    change k (u, 1) = F 1
    rw [F.target]
    exact Path.ext (funext (htone u))

private def idPath : Path (0 : I) 1 := ⟨ContinuousMap.id _, rfl, rfl⟩

private def changeParams (a b : Path (0 : I) 1) :
    Path (Path.refl y₀) (Path.refl y₀) where
  toFun t := (P (b t)).reparam a a.continuous a.source a.target
  continuous_toFun := Path.continuous_uncurry_iff.mp
    ((Path.continuous_uncurry_iff.mpr P.continuous).comp
      (show Continuous (fun p : I × I ↦ (b p.1, a p.2)) by fun_prop))
  source' := by
    ext s
    change P (b 0) (a s) = _
    rw [b.source, P.source]
    rfl
  target' := by
    ext s
    change P (b 1) (a s) = _
    rw [b.target, P.target]
    rfl

private theorem changeParams_homotopic (a b : Path (0 : I) 1) :
    P.Homotopic (changeParams a b) := by
  let A := Path.Homotopy.reparam idPath a a.continuous a.source a.target
  let B := Path.Homotopy.reparam idPath b b.continuous b.source b.target
  let K : C(I × I × I, Y) :=
    ⟨fun u ↦ test (A (u.1, u.2.2), B (u.1, u.2.1)), by fun_prop⟩
  apply homotopic_of_cube _ _ K
  · intro t s
    change test (A (0, s), B (0, t)) = _
    exact congrArg test (congrArg₂ Prod.mk (A.map_zero_left s) (B.map_zero_left t))
  · intro t s
    change test (A (1, s), B (1, t)) = _
    exact congrArg test (congrArg₂ Prod.mk (A.map_one_left s) (B.map_one_left t))
  · intros; simp [K]
  · intros; simp [K]
  · intros; simp [K]
  · intros; simp [K]

section Obstruction

variable {Z : Type*} [TopologicalSpace Z] (m : C(Z, Y))

private theorem detect (a b : Path (0 : I) 1) {z : Z} (hz : m z = y₀)
    (J : Path (Path.refl z) (Path.refl z))
    (hJ : ∀ t s, m (J t s) = test (a s, b t)) : ¬AsphericalSpace Z := by
  intro hasph
  let f : GenLoop (Fin 2) Z z :=
    ⟨⟨fun p ↦ J (p 0) (p 1),
        (Path.continuous_uncurry_iff.mpr J.continuous).comp
          (show Continuous (fun p : Fin 2 → I ↦ (p 0, p 1)) by fun_prop)⟩, by
      rintro p ⟨i, hi⟩
      change J (p 0) (p 1) = z
      fin_cases i <;> rcases hi with h | h <;> simp_all only [Fin.zero_eta, Fin.mk_one,
        Path.source, Path.target, Path.refl_apply]⟩
  have hsub := hasph.out z 2 le_rfl
  have hhom : ContinuousMap.HomotopicRel f.val (GenLoop.const (x := z)).val
      (Cube.boundary (Fin 2)) :=
    Quotient.exact (@Subsingleton.elim (HomotopyGroup.Pi 2 Z z) hsub ⟦f⟧ ⟦GenLoop.const⟧)
  obtain ⟨L⟩ := hhom
  have ht : Continuous (fun p : I × I × I ↦ ![p.2.1, p.2.2]) := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_snd.fst
    · exact continuous_snd.snd
  let K : C(I × I × I, Y) :=
    ⟨fun p ↦ m (L (p.1, ![p.2.1, p.2.2])),
      m.continuous.comp (L.continuous.comp (continuous_fst.prodMk ht))⟩
  have hb (u t s : I) (h : ![t, s] ∈ Cube.boundary (Fin 2)) : K (u, t, s) = y₀ := by
    change m (L (u, ![t, s])) = _
    exact (congrArg m ((L.prop' u _ h).trans (GenLoop.boundary f _ h))).trans hz
  apply witness.essential
  apply (changeParams_homotopic a b).trans
  apply homotopic_of_cube _ _ K
  · intro t s
    change m (L (0, ![t, s])) = _
    exact (congrArg m (L.map_zero_left _)).trans (hJ t s)
  · intro t s
    change m (L (1, ![t, s])) = _
    exact (congrArg m (L.map_one_left _)).trans hz
  · exact fun u s ↦ hb u 0 s ⟨0, Or.inl rfl⟩
  · exact fun u s ↦ hb u 1 s ⟨0, Or.inr rfl⟩
  · exact fun u t ↦ hb u t 0 ⟨1, Or.inl rfl⟩
  · exact fun u t ↦ hb u t 1 ⟨1, Or.inr rfl⟩

private theorem cap {x y : Z} (u : Path x y) (p : Path y y) (hu : ∀ s, m (u s) = y₀)
    {z : {z // m z = y₀}} (p' : Path z z) (hp : ∀ s, (p' s).val = p s)
    (hnull : p'.Homotopic (Path.refl z)) :
    ∃ L : Path ((u.trans p).trans u.symm) (Path.refl x), ∀ t s, m (L t s) = y₀ := by
  let F := {z // m z = y₀}
  let x' : F := ⟨x, by simpa using hu 0⟩
  let u' : Path x' z :=
    ⟨⟨fun t ↦ ⟨u t, hu t⟩, by fun_prop⟩, Subtype.ext u.source, Subtype.ext <| by
        change u 1 = z.val
        rw [u.target]
        simpa using (hp 0).symm⟩
  let q := (u'.trans p').trans u'.symm
  have hq : q.Homotopic (Path.refl x') :=
    ((((Path.Homotopic.refl u').hcomp hnull).trans (.trans_refl _)).hcomp
      (.refl _)).trans (.trans_symm _)
  let f : C(F, Z) := ⟨Subtype.val, continuous_subtypeVal⟩
  have he : q.map f.continuous = (u.trans p).trans u.symm := by
    ext s
    change (q s).val = _
    unfold q
    simp only [Path.trans_apply]
    split_ifs <;> first | rfl | apply hp
  obtain ⟨L⟩ := hq
  rw [← he]
  let G := L.map f
  exact ⟨⟨⟨G.eval, Path.continuous_uncurry_iff.mp G.continuous⟩,
    G.eval_zero, G.eval_one⟩, fun t s ↦ (L (t, s)).property⟩

/-- A lift of the detecting square with coinciding sides and constant top
gives a nontrivial sphere if its bottom loop contracts inside the fiber. -/
theorem not_aspherical_of_test (H : C(I × I, Z)) (hm : ∀ s t, m (H (s, t)) = test (s, t))
    (htop : ∀ s, H (s, 1) = H (0, 1)) (hside : ∀ t, H (0, t) = H (1, t))
    {z : {z // m z = y₀}} (p : Path z z) (hp : ∀ s, (p s).val = H (s, 0))
    (hnull : p.Homotopic (Path.refl z)) : ¬AsphericalSpace Z := by
  have he (t) : m (edge H t) = y₀ := (hm 0 t).trans (test_zero_left t)
  have hu (t s) : m (((edge H).subpath 0 t) s) = y₀ := he _
  obtain ⟨L, hL⟩ : ∃ L : Path (strip H hside 0) (Path.refl (edge H 0)),
      ∀ t s, m (L t s) = y₀ :=
    cap m _ _ (hu 0) p hp hnull
  let b : {z // m z = y₀} := ⟨edge H 1, he 1⟩
  obtain ⟨R, hR⟩ : ∃ R : Path (strip H hside 1) (Path.refl (edge H 0)),
      ∀ t s, m (R t s) = y₀ :=
    cap m _ _ (hu 1) (Path.refl b) (fun s ↦ (htop s).symm) (.refl _)
  let G : Path (strip H hside 0) (strip H hside 1) :=
    ⟨⟨strip H hside, strip_continuous H hside⟩, rfl, rfl⟩
  let α := ((Path.refl 0).trans idPath).trans (Path.refl 1)
  let β := (Path.refl 0).trans (idPath.trans (Path.refl 1))
  have hG (t s) : m (G t s) = test (α s, t) := by
    change m (strip H hside t s) = _
    unfold strip α
    simp only [Path.trans_apply]
    split_ifs
    · exact (hu _ _).trans (test_zero_left _).symm
    · exact hm _ _
    · exact (hu _ _).trans (test_one_left _).symm
  apply detect m α β (he 0) (L.symm.trans (G.trans R))
  intro t s
  unfold β
  simp only [Path.trans_apply]
  split_ifs
  · exact (hL _ _).trans (test_zero_right _).symm
  · exact hG _ _
  · exact (hR _ _).trans (test_one_right _).symm

end Obstruction

end TopologyByExample.Presentation.Detection

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.Presentation.Walk
section _Consolidated_008

/-!
# Paths indexed by permutations

A path over each label goes from its labelled vertex to the vertex of the
permuted label. Concatenation changes the starting label of the second path.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation

variable {L X : Type} [TopologicalSpace X]

/-- A family of paths permuting the labelled vertices. -/
structure Walk (v : L → X) where
  /-- Permutation of the labels. -/
  perm : Equiv.Perm L
  /-- Paths from each vertex to the permuted vertex. -/
  path : ∀ i, Path (v i) (v (perm i))

namespace Walk

variable {v : L → X}

/-- Traverse the first family, then the second. -/
def seq (a b : Walk v) : Walk v :=
  ⟨b.perm * a.perm, fun i ↦ (a.path i).trans (b.path (a.perm i))⟩

/-- Reverse every path, relabelling by its endpoint. -/
def rev (a : Walk v) : Walk v :=
  ⟨a.perm⁻¹, fun i ↦ (a.path (a.perm.symm i)).symm.cast
    (congrArg v (a.perm.apply_symm_apply i).symm) rfl⟩

/-- The loop at a fixed label. -/
def loop (a : Walk v) (i : L) (h : a.perm i = i) : Path (v i) (v i) :=
  (a.path i).cast rfl (congrArg v h.symm)

/-- First relation, `a² b⁻³`. -/
def first (a b : Walk v) := (a.seq a).seq ((b.seq b).seq b).rev

/-- Second relation, `a² (b⁻¹ a)⁻⁵`. -/
def second (a b : Walk v) :=
  let c := b.rev.seq a
  (a.seq a).seq ((((c.seq c).seq c).seq c).seq c).rev

end Walk

end TopologyByExample.Presentation

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.Presentation.Algebra
section _Consolidated_009

/-!
# Closing the last relation among walks

Walks act by permutations of the homotopy classes of paths out of a
fixed vertex, keeping track of the labels of the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.Presentation.Walk

open Path.Homotopic
local notation "Q" => Path.Homotopic.Quotient

variable {X L : Type} [TopologicalSpace X] {v : L → X}

private abbrev State (v : L → X) (s : L) := Σ j, Q (v s) (v j)

private def action (s : L) (w : Walk v) : Equiv.Perm (State v s) :=
  Equiv.sigmaCongr w.perm fun j ↦
    { toFun := fun p ↦ p.trans (Path.Homotopic.Quotient.mk (w.path j))
      invFun := fun p ↦ p.trans (Path.Homotopic.Quotient.mk (w.path j)).symm
      left_inv := fun p ↦ by
        simp only [Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.trans_symm,
          Path.Homotopic.Quotient.trans_refl]
      right_inv := fun p ↦ by
        simp only [Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
          Path.Homotopic.Quotient.trans_refl] }

private theorem action_apply (s : L) (w : Walk v) (j : L) (p : Q (v s) (v j)) :
    action s w ⟨j, p⟩ = ⟨w.perm j, p.trans (Path.Homotopic.Quotient.mk (w.path j))⟩ := rfl

private theorem action_seq (s : L) (a b : Walk v) :
    action s (a.seq b) = action s b * action s a := by
  apply Equiv.ext
  rintro ⟨j, p⟩
  simp only [Equiv.Perm.mul_apply, action_apply, seq, Path.Homotopic.Quotient.mk_trans,
    Path.Homotopic.Quotient.trans_assoc]

private theorem action_rev (s : L) (w : Walk v) :
    action s w.rev = (action s w)⁻¹ := by
  apply Equiv.ext
  intro z
  obtain ⟨⟨j, p⟩, rfl⟩ := (action s w).surjective z
  change action s w.rev (action s w ⟨j, p⟩) = (action s w).symm (action s w ⟨j, p⟩)
  rw [(action s w).symm_apply_apply, action_apply, action_apply]
  have hj : w.rev.perm (w.perm j) = j := w.perm.symm_apply_apply _
  apply Sigma.ext hj
  induction p using Path.Homotopic.Quotient.ind with | mk p =>
  change Path.Homotopic.Quotient.mk ((p.trans (w.path j)).trans (w.rev.path (w.perm j))) ≍
    Path.Homotopic.Quotient.mk p
  have hp : Path.Homotopic.Quotient.mk ((p.trans (w.path j)).trans (w.rev.path (w.perm j))) ≍
      Path.Homotopic.Quotient.mk ((p.trans (w.path j)).trans (w.path j).symm) := by
    apply Path.Homotopic.hpath_hext
    intro t
    rw [Path.trans_apply (p.trans (w.path j)) (w.rev.path (w.perm j)) t,
      Path.trans_apply (p.trans (w.path j)) (w.path j).symm t]
    split
    · rfl
    · change (w.path (w.perm.symm (w.perm j))).symm _ = (w.path j).symm _
      exact congrArg (fun k ↦ (w.path k).symm _) (w.perm.symm_apply_apply j)
  exact hp.trans (heq_of_eq (by
    simp only [Path.Homotopic.Quotient.mk_trans, Path.Homotopic.Quotient.mk_symm,
      Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.trans_symm,
      Path.Homotopic.Quotient.trans_refl]))

private theorem action_fixed_iff (s : L) (w : Walk v) (z : State v s)
    (h : w.perm z.1 = z.1) :
    action s w z = z ↔ (w.loop z.1 h).Homotopic (Path.refl _) := by
  obtain ⟨j, p⟩ := z
  rw [action_apply]
  have hc : p.trans (Path.Homotopic.Quotient.mk (w.path j)) ≍
      p.trans (Path.Homotopic.Quotient.mk (w.loop j h)) := by
    induction p using Path.Homotopic.Quotient.ind with | mk p =>
    change Path.Homotopic.Quotient.mk (p.trans (w.path j)) ≍
      Path.Homotopic.Quotient.mk (p.trans (w.loop j h))
    apply Path.Homotopic.hpath_hext
    intro t
    rw [Path.trans_apply, Path.trans_apply]
    split <;> rfl
  constructor
  · intro he
    have he' := eq_of_heq (hc.symm.trans (Sigma.ext_iff.mp he).2)
    have hh := congrArg (Path.Homotopic.Quotient.trans p.symm) he'
    apply Path.Homotopic.Quotient.eq.mp
    simpa only [← Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
      Path.Homotopic.Quotient.refl_trans, Path.Homotopic.Quotient.mk_refl] using hh
  · intro hl
    apply Sigma.ext h
    exact hc.trans (heq_of_eq (by
      rw [Path.Homotopic.Quotient.eq.mpr hl, Path.Homotopic.Quotient.mk_refl,
        Path.Homotopic.Quotient.trans_refl]))

/-- The last second-relation loop is null-homotopic when the first-relation loops
and every other second-relation loop are null-homotopic, and its label is moved
by the walk `b⁻¹ a`. -/
theorem last_relation (a b : Walk v) (i : L) (hmove : (b.rev.seq a).perm i ≠ i)
    (h1 : ∀ j, (a.first b).perm j = j) (h2 : ∀ j, (a.second b).perm j = j)
    (hf : ∀ j, ((a.first b).loop j (h1 j)).Homotopic (Path.refl _))
    (hs : ∀ j, j ≠ i → ((a.second b).loop j (h2 j)).Homotopic (Path.refl _)) :
    ((a.second b).loop i (h2 i)).Homotopic (Path.refl _) := by
  let A := action i a
  let B := action i b
  let C := action i (b.rev.seq a)
  let D := action i (a.second b)
  have hc : C = A * B⁻¹ := by simp only [C, A, B, action_seq, action_rev]
  have hfirst : action i (a.first b) = (B ^ 3)⁻¹ * A ^ 2 := by
    simp only [first, A, B, action_seq, action_rev, pow_succ, pow_zero, one_mul, mul_assoc]
  have hd : D = (C ^ 5)⁻¹ * A ^ 2 := by
    simp only [D, second, A, C, action_seq, action_rev, pow_succ, pow_zero, one_mul, mul_assoc]
  have hfix : action i (a.first b) = 1 :=
    Equiv.ext fun z ↦ (action_fixed_iff i _ z (h1 z.1)).mpr (hf z.1)
  have hab : A ^ 2 = B ^ 3 := by
    calc
      A ^ 2 = B ^ 3 * ((B ^ 3)⁻¹ * A ^ 2) := by rw [← mul_assoc, mul_inv_cancel, one_mul]
      _ = B ^ 3 := by rw [← hfirst, hfix, mul_one]
  have hca : Commute (A ^ 2) A := (Commute.refl A).pow_left _
  have hcb : Commute (A ^ 2) B := by rw [hab]; exact (Commute.refl B).pow_left _
  have hcc : Commute (A ^ 2) C := by rw [hc]; exact hca.mul_right hcb.inv_right
  have hdc : Commute D C := by
    rw [hd]
    exact ((Commute.refl C).pow_left 5).inv_left.mul_left hcc
  let z : State v i := ⟨i, Path.Homotopic.Quotient.refl _⟩
  have hz : (C z).1 ≠ i := hmove
  have hcz : D (C z) = C z :=
    (action_fixed_iff i _ (C z) (h2 (C z).1)).mpr (hs (C z).1 hz)
  have hcomm : C (D z) = D (C z) :=
    congrArg (fun e : Equiv.Perm (State v i) ↦ e z) hdc.eq.symm
  exact (action_fixed_iff i _ z (h2 i)).mp (C.injective (hcomm.trans hcz))

end TopologyByExample.Presentation.Walk

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.Presentation.Graph
section _Consolidated_010

/-!
# Numbering lifts of paths in the figure eight

Use the permutations (01)(23) and (124) on five labels. An edge lifts
to five paths whose endpoints agree with its permutation. A second real
coordinate keeps their interiors apart, even when the endpoints cross.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation

open Bouquet Function

namespace Five

/-- The common basepoint of the two circles. -/
abbrev o : Bouquet Bool := center

/-- Monodromy of the labelled petal. -/
def stepPerm : Bool → Equiv.Perm (Fin 5)
  | false => Equiv.swap 0 1 * Equiv.swap 2 3
  | true => Equiv.swap 1 2 * Equiv.swap 2 4

/-- The five positions at the common vertex. -/
def pos (i : Fin 5) : ℝ × ℝ := (i.val, 0)

private theorem pos_inj : Injective pos := by
  intro i j h
  exact Fin.ext (Nat.cast_injective (R := ℝ) (congrArg Prod.fst h))

/-- Continuously labelled positions along a petal. -/
def edge (j : Bool) (t : I) (i : Fin 5) : ℝ × ℝ :=
  ((1 - t.val) * i.val + t.val * (stepPerm j i).val, t.val * (1 - t.val) * i.val)

@[simp] theorem edge_zero (j : Bool) (i : Fin 5) : edge j 0 i = pos i := by
  simp [edge, pos]

@[simp] theorem edge_one (j : Bool) (i : Fin 5) : edge j 1 i = pos (stepPerm j i) := by
  simp [edge, pos]

theorem edge_continuous (j : Bool) (i : Fin 5) : Continuous fun t ↦ edge j t i := by
  unfold edge
  fun_prop

theorem edge_injective (j : Bool) (t : I) : Injective (edge j t) := by
  intro i k h
  by_cases ht : t = 0
  · subst t
    simp only [edge_zero] at h
    exact pos_inj h
  by_cases ht' : t = 1
  · subst t
    simp only [edge_one] at h
    exact (stepPerm j).injective (pos_inj h)
  have hn : t.val * (1 - t.val) ≠ 0 :=
    mul_ne_zero (fun e ↦ ht (Subtype.ext e))
      (sub_ne_zero.mpr fun e ↦ ht' (Subtype.ext e.symm))
  exact Fin.ext (Nat.cast_injective (R := ℝ) (mul_left_cancel₀ hn (congrArg Prod.snd h)))

/-- The unordered configuration of the graph covering. -/
def points : Bouquet Bool → Set (ℝ × ℝ)
  | Bouquet.center => range pos
  | pt j r => range (edge j ⟨r.val, r.property.1.le, r.property.2.le⟩)

theorem edge_range (j : Bool) (t : I) : range (edge j t) = points (petal j t) := by
  by_cases ht : t = 0
  · subst t
    rw [petal_zero, show edge j 0 = pos from funext (edge_zero j)]
    rfl
  by_cases ht' : t = 1
  · subst t
    rw [petal_one, show edge j 1 = pos ∘ stepPerm j from funext (edge_one j),
      (stepPerm j).surjective.range_comp]
    rfl
  rw [petal_of_mem_Ioo j (lt_of_le_of_ne t.property.1 fun h ↦ ht (Subtype.ext h.symm))
    (lt_of_le_of_ne t.property.2 fun h ↦ ht' (Subtype.ext h))]
  rfl

/-- Lift of the vertex. -/
def tip (i : Fin 5) : Sheets points := ⟨(o, pos i), mem_range_self i⟩

/-- The lifted petal paths. -/
def generator (j : Bool) : Walk tip where
  perm := stepPerm j
  path i := {
    toFun := fun t ↦ ⟨(petal j t, edge j t i), (edge_range j t) ▸ mem_range_self i⟩
    continuous_toFun := ((continuous_petal j).prodMk (edge_continuous j i)).subtype_mk _
    source' := Subtype.ext (Prod.ext (petal_zero j) (edge_zero j i))
    target' := Subtype.ext (Prod.ext (petal_one j) (edge_one j i)) }

/-- At each time the paths enumerate the full configuration over the given loop. -/
structure Lifts (p : Walk tip) (γ : Path o o) : Prop where
  /-- The path lies over the given loop. -/
  over : ∀ i t, (p.path i t).val.1 = γ t
  /-- No two lifts meet. -/
  inj : ∀ t, Injective fun i ↦ (p.path i t).val.2
  /-- The lifts exhaust the sheets. -/
  full : ∀ t, range (fun i ↦ (p.path i t).val.2) = points (γ t)

theorem lifts_generator (j : Bool) : Lifts (generator j) (petalLoop j) :=
  ⟨fun _ _ ↦ rfl, edge_injective j, edge_range j⟩

variable {a b : Walk tip} {p q : Path o o}

/-- Reversal permutes the enumeration by the inverse permutation. -/
theorem Lifts.rev (h : Lifts a p) : Lifts a.rev p.symm := by
  refine ⟨fun i t ↦ h.over (a.perm.symm i) (unitInterval.symm t),
    fun t ↦ (h.inj (unitInterval.symm t)).comp a.perm.symm.injective, fun t ↦ ?_⟩
  exact (a.perm.symm.surjective.range_comp
    (fun i ↦ (a.path i (unitInterval.symm t)).val.2)).trans (h.full _)

private theorem seq_apply (i : Fin 5) (t : I) :
    (a.seq b).path i t = ((a.path i).trans (b.path (a.perm i))) t := rfl

/-- Concatenation preserves the enumeration. -/
theorem Lifts.seq (h : Lifts a p) (k : Lifts b q) : Lifts (a.seq b) (p.trans q) := by
  constructor
  · intro i t
    simp only [seq_apply, Path.trans_apply]
    split
    · apply h.over
    · apply k.over
  · intro t
    simp only [seq_apply, Path.trans_apply]
    split
    · apply h.inj
    · exact (k.inj _).comp a.perm.injective
  · intro t
    simp only [seq_apply, Path.trans_apply]
    split
    · apply h.full
    · exact (a.perm.surjective.range_comp _).trans (k.full _)

end Five

end TopologyByExample.Presentation

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.Presentation.Relations
section _Consolidated_011

/-!
# An acyclic two-relator complex

Write a and b for the two petals and put c = b⁻¹a. We impose a² = b³ = c⁵.
The two relators have exponent vectors (2, −3) and (−3, 5), of determinant
one. Hence the map from the bouquet of relations to the bouquet of generators
is an integral homology equivalence and its mapping cone is acyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation

namespace Five

/-- Read the two words in the bouquet. -/
def word : Bool → Path o o
  | false =>
    let a := petalLoop false
    let b := petalLoop true
    (a.trans a).trans ((b.trans b).trans b).symm
  | true =>
    let a := petalLoop false
    let c := (petalLoop true).symm.trans a
    (a.trans a).trans ((((c.trans c).trans c).trans c).trans c).symm

/-- The attaching map with the two prescribed relators. -/
def attaching : C(Bouquet Bool, Bouquet Bool) := relatorMap word

/-- The compact presentation complex. -/
abbrev Space := MapCone attaching

private theorem ab_trans (a b : Path o o) :
    loopAb (a.trans b) = loopAb b * loopAb a := by
  unfold loopAb
  rw [Path.Homotopic.Quotient.mk_trans, ← map_mul]
  rfl

private theorem ab_inv (a : Path o o) : loopAb a.symm = (loopAb a)⁻¹ := by
  unfold loopAb
  rw [Path.Homotopic.Quotient.mk_symm, ← map_inv]
  rfl

/-- The attaching map induces an isomorphism in every positive degree. -/
theorem attaching_bijective (n : ℕ) (hn : 1 ≤ n) :
    Function.Bijective (singularHomologyMap ℤ attaching n) := by
  refine relatorMap_bijective_pair word ?_ ?_ n hn
  · simp only [word, ab_trans, ab_inv]
    apply Additive.ofMul.injective
    simp
    abel
  · simp only [word, ab_trans, ab_inv]
    apply Additive.ofMul.injective
    simp
    abel

/-- This presentation complex is acyclic over the integers. -/
theorem acyclic : AcyclicSpace Space := MapCone.acyclic attaching attaching_bijective

/-- Compactness of the presentation complex. -/
theorem compact : CompactSpace Space := mapCone_compactSpace attaching

/-- The presentation gives a CW structure. -/
theorem cw : CWComplexSpace Space := mapCone_cwComplexSpace attaching (relatorMap_center word)

/-- Read the two relators simultaneously starting at all five vertices. -/
def lifted : Bool → Walk tip
  | false => (generator false).first (generator true)
  | true => (generator false).second (generator true)

/-- Each lifted relation projects to the corresponding word and exhausts the five labels. -/
theorem lifts (j : Bool) : Lifts (lifted j) (word j) := by
  have a := lifts_generator false
  have b := lifts_generator true
  have c := b.rev.seq a
  cases j
  · exact (a.seq a).seq ((b.seq b).seq b).rev
  · exact (a.seq a).seq ((((c.seq c).seq c).seq c).seq c).rev

/-- Both relators act trivially on the five labels. -/
theorem closes (j : Bool) (i : Fin 5) : (lifted j).perm i = i := by
  cases j <;> fin_cases i <;> rfl

/-- The third word moves the initial label. -/
theorem moves : ((generator true).rev.seq (generator false)).perm 0 ≠ 0 := by
  change (1 : Fin 5) ≠ 0
  decide

end Five

end TopologyByExample.Presentation

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.Presentation.Extension
section _Consolidated_012

/-!
# Extending the five-sheeted covering across the relations

A third coordinate separates the five lifted faces over each point away
from the graph. We may prescribe an additional continuous coordinate on
each lifted square as long as all its boundary values are the same fixed
point. This will allow us to detect one lifted face in isolation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation

open Function Bouquet MapCone

namespace Five

variable {Y : Type} [TopologicalSpace Y]

/-- A continuous coordinate on each lifted face with a common boundary value. -/
structure Marking (Y : Type) [TopologicalSpace Y] where
  /-- Boundary value. -/
  base : Y
  /-- Coordinate on the indicated square. -/
  cell : Bool → Fin 5 → C(I × I, Y)
  /-- The bottom edge is in the graph. -/
  bottom : ∀ j i t, cell j i (t, 0) = base
  /-- The top edge is the apex. -/
  top : ∀ j i t, cell j i (t, 1) = base
  /-- The two vertical edges follow the common radial segment. -/
  side : ∀ j i u, cell j i (0, u) = base ∧ cell j i (1, u) = base

namespace Marking

variable (m : Marking Y)

/-- The coordinate space containing the five points over each basepoint. -/
abbrev Coord (Y : Type) := (ℝ × ℝ) × ℝ × Y

/-- The graph sits at height zero and has constant marking. -/
def start (z : ℝ × ℝ) : Coord Y := (z, 0, m.base)

theorem continuous_start : Continuous m.start :=
  continuous_id.prodMk (continuous_const.prodMk continuous_const)

/-- Extend a numbering radially. The extra real coordinate records the label
as soon as the height is positive. -/
def face (j : Bool) (t u : I) (i : Fin 5) : Coord Y :=
  ((1 - u.val) • ((lifted j).path i t).val.2, u.val * i.val, m.cell j i (t, u))

theorem face_continuous (j : Bool) (i : Fin 5) :
    Continuous fun x : I × I ↦ m.face j x.1 x.2 i := by
  unfold face
  fun_prop

private theorem face_bottom (j : Bool) (t : I) (i : Fin 5) :
    m.face j t 0 i = m.start ((lifted j).path i t).val.2 := by
  simp [face, start, m.bottom]

private theorem face_top (j : Bool) (t : I) (i : Fin 5) :
    m.face j t 1 i = m.face false 0 1 i := by
  simp [face, m.top]

private theorem face_side (j : Bool) (u : I) (i : Fin 5) :
    m.face j 0 u i = m.face false 0 u i ∧ m.face j 1 u i = m.face false 0 u i := by
  simp only [face, Path.source, Path.target, closes, (m.side _ _ _).1, (m.side _ _ _).2]
  exact ⟨trivial, trivial⟩

private theorem face_injective (j : Bool) (t u : I) : Injective (m.face j t u) := by
  intro i k h
  by_cases hu : u = 0
  · subst u
    rw [m.face_bottom, m.face_bottom] at h
    exact (lifts j).inj t (congrArg Prod.fst h)
  have hu' : u.val ≠ 0 := fun e ↦ hu (Subtype.ext e)
  exact Fin.ext (Nat.cast_injective (R := ℝ) (mul_left_cancel₀ hu'
    (congrArg (fun v : Coord Y ↦ v.2.1) h)))

/-- A covering equipped with a lift of the graph, and the indicated markings. -/
structure Extension where
  /-- The unordered configuration over the cone. -/
  labels : Space → Set (Coord Y)
  /-- Projection is a covering map. -/
  covering : IsCoveringMap (forget (s := labels))
  /-- Values on the base graph. -/
  graph : ∀ x, labels (incl attaching x) = m.start '' points x
  /-- All five parametrizations of each square land over that square. -/
  mem : ∀ j t u i, m.face j t u i ∈ labels (cyl attaching (petal j t, u))

/-- Existence of the marked five-sheeted covering. -/
theorem exists_extension [T2Space Y] : Nonempty m.Extension := by
  obtain ⟨S, hp, hg, he⟩ := cover_cone word (fun b ↦ m.start '' points b)
    (fun j t ↦ m.start ∘ edge j t) m.face
    (fun j i ↦ m.continuous_start.comp (edge_continuous j i))
    (fun j t i k h ↦ edge_injective j t (congrArg Prod.fst h))
    (fun j t ↦ by rw [range_comp, edge_range]) m.face_continuous m.face_injective
    (fun j t ↦ by
      rw [show m.face j t 0 = m.start ∘ (fun i ↦ ((lifted j).path i t).val.2) from
        funext (m.face_bottom j t), range_comp, (lifts j).full])
    m.face_side m.face_top
  exact ⟨⟨S, hp, hg, he⟩⟩

namespace Extension

variable {m} (E : m.Extension)

/-- Project to the marking coordinate. -/
def mark : C(Sheets E.labels, Y) :=
  ⟨fun z ↦ z.val.2.2.2, continuous_subtypeVal.snd.snd.snd⟩

/-- Include the lifted graph in the fibre of the boundary value. -/
def graphMap : C(Sheets points, {z // E.mark z = m.base}) := by
  have hm : ∀ z : Sheets points, m.start z.val.2 ∈ E.labels (incl attaching z.val.1) := by
    intro z
    rw [E.graph]
    exact mem_image_of_mem _ z.property
  refine ⟨fun z ↦ ⟨⟨(incl attaching z.val.1, m.start z.val.2), hm z⟩, rfl⟩, ?_⟩
  exact (((continuous_incl _).comp continuous_subtypeVal.fst).prodMk
    (m.continuous_start.comp continuous_subtypeVal.snd)).subtype_mk _ |>.subtype_mk _

/-- Parametrization of one lifted face. -/
def disk (j : Bool) (i : Fin 5) : C(I × I, Sheets E.labels) where
  toFun x := ⟨(cyl attaching (petal j x.1, x.2), m.face j x.1 x.2 i), E.mem j x.1 x.2 i⟩
  continuous_toFun := (((continuous_cyl _).comp (((continuous_petal j).comp continuous_fst).prodMk
    continuous_snd)).prodMk (m.face_continuous j i)).subtype_mk _

theorem disk_side (j : Bool) (i : Fin 5) (u : I) :
    E.disk j i (0, u) = E.disk j i (1, u) := by
  refine Subtype.ext (Prod.ext ?_ ((m.face_side j u i).1.trans (m.face_side j u i).2.symm))
  change cyl attaching (petal j 0, u) = cyl attaching (petal j 1, u)
  rw [petal_zero, petal_one]

theorem disk_top (j : Bool) (i : Fin 5) (t : I) :
    E.disk j i (t, 1) = E.disk j i (0, 1) := by
  refine Subtype.ext (Prod.ext ?_ ((m.face_top j t i).trans (m.face_top j 0 i).symm))
  change cyl attaching (petal j t, 1) = cyl attaching (petal j 0, 1)
  simp

theorem disk_bottom (j : Bool) (i : Fin 5) (t : I) :
    (E.graphMap ((lifted j).path i t)).val = E.disk j i (t, 0) := by
  refine Subtype.ext (Prod.ext ?_ (m.face_bottom j t i).symm)
  change incl attaching ((lifted j).path i t).val.1 = cyl attaching (petal j t, 0)
  rw [cyl_zero, (lifts j).over, attaching, relatorMap_petal]

end Extension
end Marking
end Five

end TopologyByExample.Presentation

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.Presentation.Transport
section _Consolidated_013

/-!
# Transport of lifted relations along a continuous map

The last relation still follows from the other nine when we map the
lifted graph into another space. In particular the target may be the
subspace on which a marking has its boundary value.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation

namespace Walk

variable {L X Z : Type} [TopologicalSpace X] [TopologicalSpace Z] {v : L → X}

/-- Apply a continuous map to all paths in a walk. -/
def map (w : Walk v) (f : C(X, Z)) : Walk (f ∘ v) :=
  ⟨w.perm, fun i ↦ (w.path i).map f.continuous⟩

theorem map_seq (a b : Walk v) (f : C(X, Z)) :
    (a.seq b).map f = (a.map f).seq (b.map f) := by
  unfold map seq
  congr 1
  funext i
  exact Path.map_trans _ _ _

theorem map_rev (a : Walk v) (f : C(X, Z)) : a.rev.map f = (a.map f).rev := by
  rfl

theorem map_first (a b : Walk v) (f : C(X, Z)) :
    (a.first b).map f = (a.map f).first (b.map f) := by
  simp only [first, map_seq, map_rev]

theorem map_second (a b : Walk v) (f : C(X, Z)) :
    (a.second b).map f = (a.map f).second (b.map f) := by
  simp only [second, map_seq, map_rev]

/-- Whenever the walk closes at this label, the loop is null-homotopic. -/
def Null (w : Walk v) (i : L) : Prop :=
  ∀ h : w.perm i = i, (w.loop i h).Homotopic (Path.refl _)

end Walk

namespace Five

/-- With one face left out, its boundary is already null-homotopic. -/
theorem last_lifted {Z : Type} [TopologicalSpace Z] (f : C(Sheets points, Z))
    (h : ∀ j i, ¬(j = true ∧ i = 0) → ((lifted j).map f).Null i) :
    ((lifted true).map f).Null 0 := by
  have h₁ : ∀ i, (((generator false).map f).first ((generator true).map f)).Null i := by
    rw [← Walk.map_first]
    exact fun i ↦ h false i (by simp)
  have h₂ : ∀ i, i ≠ 0 →
      (((generator false).map f).second ((generator true).map f)).Null i := by
    rw [← Walk.map_second]
    exact fun i hi ↦ h true i (by simp [hi])
  rw [lifted, Walk.map_second]
  intro _
  exact Walk.last_relation ((generator false).map f) ((generator true).map f) 0 moves
    (closes false) (closes true) (fun i ↦ h₁ i _) (fun i hi ↦ h₂ i hi _)

end Five

end TopologyByExample.Presentation

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.Presentation.Results
section _Consolidated_014

/-!
# An acyclic compact connected CW complex that is not aspherical

For the two relations a² = b³ = (b⁻¹a)⁵, the exponent matrix gives
acyclicity. In the five-sheeted cover, one lifted face has its boundary
filled by the other faces. Mark that face by an essential double loop and
all others by its basepoint. Gluing the two fillings gives a sphere whose
image under the marking is essential. This settles TBE-OP-4973 and
TBE-OP-4988 with the same space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation

namespace Five

open Detection

/-- Mark the lift of the second face starting at vertex zero. -/
def marking : Marking Y where
  base := y₀
  cell j i := if j = true ∧ i = 0 then test else .const _ y₀
  bottom j i t := by split <;> simp
  top j i t := by split <;> simp
  side j i u := by split <;> simp

open MapCone

/-- The images of the two generator loops in the fundamental group of the cone. -/
def gen (j : Bool) : FundamentalGroup Space (incl attaching o) :=
  FundamentalGroup.fromPath (.mk ((petalLoop j).map (continuous_incl attaching)))

namespace Marking.Extension

variable {Z : Type} [TopologicalSpace Z] {m : Marking Z} (E : m.Extension)

/-- The chosen lift of the basepoint for a given label. -/
def vertex (i : Fin 5) : (forget (s := E.labels)) ⁻¹' {incl attaching o} :=
  ⟨(E.graphMap (tip i)).val, rfl⟩

/-- The two generators act on the basepoint fibre by the prescribed permutations. -/
theorem monodromy_gen (j : Bool) (i : Fin 5) :
    E.covering.monodromy (gen j).asHom (E.vertex i) = E.vertex (stepPerm j i) := by
  let p := ((generator j).path i).map (continuous_subtypeVal.comp E.graphMap.continuous)
  exact E.covering.monodromy_map (.mk p)

end Marking.Extension

/-- The two generator loops do not commute, as seen on the lift labelled zero. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space := by
  obtain ⟨E⟩ := marking.exists_extension
  intro h
  let := E.covering.fundamentalGroupMulAction (incl attaching o)
  have he := congrArg (fun g : FundamentalGroup Space (incl attaching o) ↦ g • E.vertex 0)
    (h.out _ (gen true) (gen false))
  rw [mul_smul, mul_smul] at he
  change E.covering.monodromy (gen true).asHom
      (E.covering.monodromy (gen false).asHom (E.vertex 0)) =
    E.covering.monodromy (gen false).asHom
      (E.covering.monodromy (gen true).asHom (E.vertex 0)) at he
  simp only [E.monodromy_gen] at he
  have hpos := congrArg (fun z ↦ z.val.val.2.1.1) he
  change ((2 : Fin 5).val : ℝ) = ((1 : Fin 5).val : ℝ) at hpos
  norm_num at hpos

/-- The acyclic complex has nontrivial fundamental group. -/
theorem not_simplyConnected : ¬SimplyConnectedSpace Space :=
  fun _ ↦ not_abelian CWComplexes.simplyConnected_abelianFundamentalGroup

private theorem unmarked_null (E : marking.Extension) (j : Bool) (i : Fin 5)
    (h : ¬(j = true ∧ i = 0)) : ((lifted j).map E.graphMap).Null i := by
  intro hc
  have he (x) : E.mark (E.disk j i x) = marking.base := by
    change marking.cell j i x = marking.base
    simp [marking, h]
  let H : C(I × I, {z // E.mark z = marking.base}) :=
    ⟨fun x ↦ ⟨E.disk j i x, he x⟩, (E.disk j i).continuous.subtype_mk _⟩
  exact null_of_square H (fun s ↦ Subtype.ext (E.disk_top j i s))
    (fun t ↦ Subtype.ext (E.disk_side j i t)) (((lifted j).map E.graphMap).loop i hc)
    (fun s ↦ Subtype.ext (E.disk_bottom j i s))

/-- The marked face and a second filling of its boundary detect a sphere. -/
theorem cover_not_aspherical (E : marking.Extension) : ¬AsphericalSpace (Sheets E.labels) := by
  have h := last_lifted E.graphMap (unmarked_null E) (closes true 0)
  exact not_aspherical_of_test E.mark (E.disk true 0) (fun _ _ ↦ rfl)
    (E.disk_top true 0) (E.disk_side true 0)
    (((lifted true).map E.graphMap).loop 0 (closes true 0)) (E.disk_bottom true 0) h

/-- Asphericity would pass to the five-sheeted covering. -/
theorem not_aspherical : ¬AsphericalSpace Space := by
  obtain ⟨E⟩ := marking.exists_extension
  intro h
  exact cover_not_aspherical E (CWManifolds.aspherical_of_isCoveringMap_aspherical E.covering)

/-- A contraction would force the fundamental group to be trivial. -/
theorem not_contractible : ¬ContractibleSpace Space :=
  fun _ ↦ not_simplyConnected CWComplexes.contractible_simplyConnected

end Five

end TopologyByExample.Presentation

end

end _Consolidated_014
