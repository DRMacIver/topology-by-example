/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.ChenTopology
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.TinyBundle020`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CWWildCylinder
section _Consolidated_001

/-!
# A mapping cylinder over the interval

A concrete model using the height and the product of the height with the
parameter on the mapping interval. Away from height zero one recovers
the parameter by division. Vertical contraction retracts onto the base,
including over any open subset of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

/-- The mapping cylinder in a cube. -/
def cylinder (f : C(I, I)) : Set (I × I × I) :=
  range (fun x : I ↦ (x, 0, 0)) ∪ range (fun p : I × I ↦ (f p.1, p.2, p.2 * p.1))

/-- The mapping cylinder of a continuous self-map of the interval. -/
abbrev Cylinder (f : C(I, I)) := ↥(cylinder f)

variable {f : C(I, I)}

instance (f : C(I, I)) : CompactSpace (Cylinder f) := by
  apply isCompact_iff_compactSpace.mp
  exact (isCompact_range (by fun_prop)).union (isCompact_range (by fun_prop))

/-- Projection to the base. -/
def proj (p : Cylinder f) : I := p.val.1

/-- Height above the base. -/
def ht (p : Cylinder f) : I := p.val.2.1

/-- The scaled parameter. -/
def coord (p : Cylinder f) : I := p.val.2.2

/-- The copy of the target interval in the cylinder. -/
def base (f : C(I, I)) (x : I) : Cylinder f := ⟨(x, 0, 0), Or.inl ⟨x, rfl⟩⟩

/-- The image of a point of the square. -/
def sheet (f : C(I, I)) (t h : I) : Cylinder f :=
  ⟨(f t, h, h * t), Or.inr ⟨(t, h), rfl⟩⟩

@[fun_prop]
theorem continuous_proj : Continuous (proj (f := f)) := continuous_subtypeVal.fst

@[fun_prop]
theorem continuous_ht : Continuous (ht (f := f)) := continuous_subtypeVal.snd.fst

@[fun_prop]
theorem continuous_coord : Continuous (coord (f := f)) := continuous_subtypeVal.snd.snd

@[fun_prop]
theorem continuous_base : Continuous (base f) := by unfold base; fun_prop

@[fun_prop]
theorem continuous_sheet : Continuous (fun p : I × I ↦ sheet f p.1 p.2) := by
  unfold sheet
  fun_prop

@[simp]
theorem sheet_zero (t : I) : sheet f t 0 = base f (f t) := by
  apply Subtype.ext
  simp [sheet, base]

/-- Points above height zero have a unique sheet coordinate. -/
theorem sheet_rep {p : Cylinder f} (hp : ht p ≠ 0) :
    ∃ t, p = sheet f t (ht p) := by
  obtain ⟨p, (⟨x, rfl⟩ | ⟨⟨x, y⟩, rfl⟩)⟩ := p
  · exact (hp rfl).elim
  · exact ⟨x, rfl⟩

/-- Points at height zero lie on the base. -/
theorem eq_base {p : Cylinder f} (hp : ht p = 0) : p = base f (proj p) := by
  obtain ⟨p, (⟨x, rfl⟩ | ⟨⟨x, y⟩, rfl⟩)⟩ := p
  · rfl
  · change y = 0 at hp
    subst y
    exact sheet_zero x

/-- Recover the parameter as a real number, with arbitrary value zero on the base. -/
def ratio (p : Cylinder f) : ℝ := (coord p).val / (ht p).val

theorem ratio_sheet {h : I} (hh : h ≠ 0) (t : I) :
    ratio (sheet f t h) = t.val := by
  change h.val * t.val / h.val = t.val
  exact mul_div_cancel_left₀ _ (fun k ↦ hh (Subtype.ext k))

theorem continuousOn_ratio : ContinuousOn (ratio (f := f)) {p | ht p ≠ 0} :=
  (continuous_subtypeVal.comp continuous_coord).continuousOn.div
    (continuous_subtypeVal.comp continuous_ht).continuousOn
    (fun _ hp h ↦ hp (Subtype.ext h))

/-- Scaling down the cylinder. -/
def scale (s : I) (p : Cylinder f) : Cylinder f :=
  ⟨(proj p, s * ht p, s * coord p), by
    by_cases hp : ht p = 0
    · rw [eq_base hp]
      exact Or.inl ⟨proj p, by simp [proj, ht, coord, base]⟩
    obtain ⟨t, ht'⟩ := sheet_rep hp
    rw [ht']
    exact Or.inr ⟨(t, s * ht p), by simp [sheet, proj, ht, coord, mul_assoc]⟩⟩

@[fun_prop]
theorem continuous_scale : Continuous (fun q : I × Cylinder f ↦ scale q.1 q.2) := by
  unfold scale
  fun_prop

@[simp]
theorem scale_zero (p : Cylinder f) : scale 0 p = base f (proj p) := by
  apply Subtype.ext
  simp [base, scale]

@[simp]
theorem scale_one (p : Cylinder f) : scale 1 p = p := by
  apply Subtype.ext
  simp [scale, proj, ht, coord]

/-- Contract the mapping cylinder down onto the base. -/
def equivBase (f : C(I, I)) : ContinuousMap.HomotopyEquiv (Cylinder f) I where
  toFun := ⟨proj, continuous_proj⟩
  invFun := ⟨base f, continuous_base⟩
  left_inv := ⟨{
    toFun := fun p ↦ scale p.1 p.2
    continuous_toFun := continuous_scale
    map_zero_left := fun p ↦ scale_zero p
    map_one_left := fun p ↦ scale_one p }⟩
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

/-- Every such cylinder is contractible. -/
theorem contractible (f : C(I, I)) : ContractibleSpace (Cylinder f) :=
  (equivBase f).contractibleSpace_iff.mpr PolishSpaces.unitInterval_contractible

end TopologyByExample.Wild
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWThetaProductsPointed
section _Consolidated_002

/-!
# H-spaces and retractions with path-connected fibers

The homotopy extension property allows a section to be deformed to pass through the unit.
This yields a pointed homotopy retraction, enough to transport the H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pointed homotopy domination transports H-space structures. -/
theorem hSpace_of_pointed_domination (m : HSpace Y) (r : C(Y, X)) (j : C(X, Y)) (e : X)
    (hr : r m.e = e) (hj : j e = m.e)
    (L : (ContinuousMap.id X).HomotopyRel (r.comp j) {e}) : AdmitsHSpaceStructure X := by
  let transport {f : C(Y, Y)} (K : f.HomotopyRel (ContinuousMap.id Y) {m.e}) :
      ((r.comp f).comp j).HomotopyRel (ContinuousMap.id X) {e} :=
    ContinuousMap.HomotopyRel.trans (f₀ := (r.comp f).comp j) (f₁ := r.comp j)
      { toFun := fun q ↦ r (K (q.1, j q.2))
        continuous_toFun := by fun_prop
        map_zero_left := fun x ↦ congrArg r (K.map_zero_left (j x))
        map_one_left := fun x ↦ congrArg r (K.map_one_left (j x))
        prop' := fun t x hx ↦ congrArg r (K.prop' t (j x) (by rw [show x = e from hx, hj]; rfl)) }
      L.symm
  exact ⟨⟨{
    hmul := ⟨fun q ↦ r (m.hmul (j q.1, j q.2)), by fun_prop⟩
    e := e
    hmul_e_e := by
      change r (m.hmul (j e, j e)) = e
      rw [hj, m.hmul_e_e, hr]
    eHmul := (transport m.eHmul).cast (ContinuousMap.ext fun x ↦ by
      change r (m.hmul (m.e, j x)) = r (m.hmul (j e, j x))
      rw [hj]) rfl
    hmulE := (transport m.hmulE).cast (ContinuousMap.ext fun x ↦ by
      change r (m.hmul (j x, m.e)) = r (m.hmul (j x, j e))
      rw [hj]) rfl }⟩⟩

variable [hX : CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]

/-- An H-space retract with a path to the section in each fiber inherits multiplication
when the retract is a compact homogeneous CW-complex. -/
theorem hSpace_of_fiber_paths (r₀ : C(Y, X)) (i : C(X, Y)) (hi : ∀ x, r₀ (i x) = x)
    (hpaths : ∀ y, ∃ γ : C(I, Y), γ 0 = i (r₀ y) ∧ γ 1 = y ∧ ∀ t, r₀ (γ t) = r₀ y)
    (h : AdmitsHSpaceStructure Y) : AdmitsHSpaceStructure X := by
  classical
  obtain ⟨m⟩ := h.out
  have : Nonempty X := ⟨r₀ m.e⟩
  have : T2Space X := hX.t2
  obtain ⟨e, R, himg, hzero, he⟩ := cw_compact_zeroCell_hepRetraction (X := X)
  obtain ⟨φ, hφ⟩ := HomogeneousSpace.out e (r₀ m.e)
  obtain ⟨γ, hγ₀, hγ₁, hγr⟩ := hpaths m.e
  let r : C(Y, X) := ⟨fun y ↦ φ.symm (r₀ y), by fun_prop⟩
  have hr : r m.e = e := φ.symm_apply_eq.mpr hφ.symm
  let p : C(X, X) := ⟨fun x ↦ (R (x, 1)).1, by fun_prop⟩
  let s : C(X, I) := ⟨fun x ↦ (R (x, 1)).2, by fun_prop⟩
  have hs : s e = 1 := by simp [s, he]
  have hps (x : X) : s x = 0 ∨ p x = e := himg (x, 1)
  let j : C(X, Y) := ⟨fun x ↦ if s x = 0 then i (φ (p x)) else γ (s x), by
    have hcover : {x | s x = 0} ∪ {x | p x = e} = univ := eq_univ_of_forall hps
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (isClosed_eq s.continuous continuous_const)
      (isClosed_eq p.continuous continuous_const)
    · exact (i.continuous.comp (φ.continuous.comp p.continuous)).continuousOn.congr
        fun _ hx ↦ ite_eq_left hx
    · refine (γ.continuous.comp s.continuous).continuousOn.congr ?_
      intro x hx
      change p x = e at hx
      change (if s x = 0 then i (φ (p x)) else γ (s x)) = γ (s x)
      split_ifs with h
      · rw [hx, hφ, h, hγ₀]
      · rfl⟩
  have hj : j e = m.e := by simp [j, hs, hγ₁]
  have hrj : r.comp j = p := by
    ext x
    change φ.symm (r₀ (if s x = 0 then i (φ (p x)) else γ (s x))) = p x
    split_ifs with k
    · rw [hi, φ.symm_apply_apply]
    · rw [hγr, (hps x).resolve_left k]
      exact hr
  refine hSpace_of_pointed_domination m r j e hr hj ?_
  rw [hrj]
  exact
    { toFun := fun z ↦ (R (z.2, z.1)).1
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by simp [hzero]
      map_one_left := fun _ ↦ rfl
      prop' := by
        intro t x hx
        have hx' : x = e := hx
        subst x
        simp [he] }

/-- A stick attachment to a compact homogeneous CW-complex reflects being an H-space. -/
theorem cwStick_hSpace_imp {x₀ : X} (h : AdmitsHSpaceStructure (CWStick X x₀)) :
    AdmitsHSpaceStructure X := by
  have : T2Space X := hX.t2
  refine hSpace_of_fiber_paths ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩
    ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩ WedgeAt.retractLeft_inl ?_ h
  intro y
  let H := cwStickRetractHomotopy (X := X) (x₀ := x₀)
  refine ⟨⟨fun t ↦ H (t, y), by fun_prop⟩, H.map_zero_left y, H.map_one_left y, ?_⟩
  intro t
  change WedgeAt.retractLeft (WedgeAt.paste WedgeAt.inl (fun s : I ↦ WedgeAt.inr (t * s)) y) =
    WedgeAt.retractLeft y
  cases y <;> simp [WedgeAt.paste] <;> rfl

end TopologyByExample.CWComplexes
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CWThetaProductsStabilizer
section _Consolidated_003

/-!
# Point stabilizers on graphs and products

Subdivide all edges at the same parameter as the marked point. Interval
homeomorphisms fixing the subdivision points act transitively on each open
subinterval. Point stabilizers with finitely many orbits are preserved by products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes

/-- The homeomorphisms fixing the given point have finitely many orbits. -/
def FiniteStabilizerOrbits {X : Type*} [TopologicalSpace X] (p : X) : Prop :=
  ∃ S : Set X, S.Finite ∧ ∀ x : X, ∃ a ∈ S, ∃ f : X ≃ₜ X, f p = p ∧ f a = x

/-- The stabilizer of a pair contains the product of the two point stabilizers. -/
theorem FiniteStabilizerOrbits.prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {p : X} {q : Y} (hp : FiniteStabilizerOrbits p) (hq : FiniteStabilizerOrbits q) :
    FiniteStabilizerOrbits (p, q) := by
  obtain ⟨S, hs, hf⟩ := hp
  obtain ⟨T, ht, hg⟩ := hq
  refine ⟨S ×ˢ T, hs.prod ht, fun ⟨x, y⟩ ↦ ?_⟩
  obtain ⟨a, ha, f, hfp, hfa⟩ := hf x
  obtain ⟨b, hb, g, hgq, hgb⟩ := hg y
  exact ⟨(a, b), ⟨ha, hb⟩, f.prodCongr g, Prod.ext hfp hgq, Prod.ext hfa hgb⟩

/-- Attach a stick at a point whose stabilizer has finitely many orbits. -/
theorem FiniteStabilizerOrbits.stick {X : Type*} [TopologicalSpace X] {p : X}
    (hp : FiniteStabilizerOrbits p) : FinitelyManyOrbitsSpace (CWStick X p) := by
  obtain ⟨_, hs, hf⟩ := hp
  exact cwStick_finitelyManyOrbits_of_stabilizer hs fun x _ ↦ hf x

/-- A stabilizer with finitely many orbits gives finitely many orbits. -/
theorem FiniteStabilizerOrbits.finitelyManyOrbits
    {X : Type*} [TopologicalSpace X] {p : X} (h : FiniteStabilizerOrbits p) :
    FinitelyManyOrbitsSpace X := by
  obtain ⟨S, hS, hx⟩ := h
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨S, hS, fun x ↦ ?_⟩
  obtain ⟨a, ha, f, -, hf⟩ := hx x
  exact ⟨a, ha, f, hf⟩

/-- Stabilizers with finitely many orbits are carried along by homeomorphisms. -/
theorem FiniteStabilizerOrbits.map
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {p : X} (e : X ≃ₜ Y)
    (h : FiniteStabilizerOrbits p) : FiniteStabilizerOrbits (e p) := by
  obtain ⟨S, hS, hx⟩ := h
  refine ⟨e '' S, hS.image _, fun y ↦ ?_⟩
  obtain ⟨a, ha, f, hf₁, hfa⟩ := hx (e.symm y)
  exact ⟨e a, mem_image_of_mem _ ha, (e.symm.trans f).trans e, by simp [hf₁], by simp [hfa]⟩

private def rescale (a b : ℝ) (t : I) : I :=
  projIcc 0 1 zero_le_one ((t.val - a) / (b - a))

private def shift (a b : ℝ) (f : I ≃ₜ I) (t : I) : ℝ :=
  t.val + (b - a) * ((f (rescale a b t)).val - (rescale a b t).val)

private lemma shift_outside {a b : ℝ} (hab : a < b) {f : I ≃ₜ I} (h0 : f 0 = 0)
    (h1 : f 1 = 1) (t : I) (ht : t.val ≤ a ∨ b ≤ t.val) : shift a b f t = t.val := by
  rcases ht with h | h
  · have hzero : rescale a b t = 0 := by
      apply Subtype.ext
      have hs := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (sub_nonneg.mpr hab.le)
      simp [rescale, projIcc, hs]
    simp [shift, hzero, h0]
  · have hone : rescale a b t = 1 := by
      apply Subtype.ext
      have hs : 1 ≤ (t.val - a) / (b - a) := (one_le_div (sub_pos.mpr hab)).mpr (by linarith)
      simp [rescale, projIcc, hs]
    simp [shift, hone, h1]

private lemma rescale_inside {a b : ℝ} (hab : a < b) (t : I) (ht : t.val ∈ Icc a b) :
    (rescale a b t).val = (t.val - a) / (b - a) := by
  have hs : (t.val - a) / (b - a) ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (sub_nonneg.mpr ht.1) (sub_nonneg.mpr hab.le),
      (div_le_one (sub_pos.mpr hab)).mpr (sub_le_sub_right ht.2 _)⟩
  simp only [rescale, projIcc_of_mem _ hs]

private lemma shift_inside {a b : ℝ} (hab : a < b) (f : I ≃ₜ I)
    (t : I) (ht : t.val ∈ Icc a b) :
    shift a b f t = a + (b - a) * (f (rescale a b t)).val ∧ shift a b f t ∈ Icc a b := by
  have he : shift a b f t = a + (b - a) * (f (rescale a b t)).val := by
    unfold shift
    rw [rescale_inside hab t ht]
    field_simp [(sub_pos.mpr hab).ne']
    ring
  refine ⟨he, ?_⟩
  rw [he]
  constructor
  · exact le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr hab.le) (f (rescale a b t)).property.1)
  · nlinarith [(f (rescale a b t)).property.2]

private def stretch {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b)
    (f : I ≃ₜ I) (h0 : f 0 = 0) (h1 : f 1 = 1) (t : I) : I :=
  ⟨shift a b f t, by
    by_cases ht : t.val ∈ Icc a b
    · exact Icc_subset_Icc ha hb (shift_inside hab f t ht).2
    · rw [shift_outside hab h0 h1 t (by simp only [mem_Icc] at ht; grind)]
      exact t.property⟩

private theorem stretch_inverse {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b)
    (f : I ≃ₜ I) (h0 : f 0 = 0) (h1 : f 1 = 1) (g0 : f.symm 0 = 0) (g1 : f.symm 1 = 1) :
    LeftInverse (stretch ha hb hab f.symm g0 g1) (stretch ha hb hab f h0 h1) := by
  intro t
  let u := stretch ha hb hab f h0 h1 t
  change stretch ha hb hab f.symm g0 g1 u = t
  by_cases ht : t.val ∈ Icc a b
  · obtain ⟨he, hu⟩ := shift_inside hab f t ht
    change u.val = _ at he
    have hr : rescale a b u = f (rescale a b t) := by
      apply Subtype.ext
      rw [rescale_inside hab u hu, he]
      field_simp [(sub_pos.mpr hab).ne']
      ring
    apply Subtype.ext
    change shift a b f.symm u = t.val
    rw [(shift_inside hab f.symm u hu).1, hr, f.symm_apply_apply, rescale_inside hab t ht,
      mul_div_cancel₀ _ (sub_pos.mpr hab).ne']
    ring
  · have h : t.val ≤ a ∨ b ≤ t.val := by simp only [mem_Icc] at ht; grind
    have hu : u = t := Subtype.ext (shift_outside hab h0 h1 t h)
    rw [hu]
    exact Subtype.ext (shift_outside hab g0 g1 t h)

private theorem stretch_continuous {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b)
    (f : I ≃ₜ I) (h0 : f 0 = 0) (h1 : f 1 = 1) :
    Continuous (stretch ha hb hab f h0 h1) := by
  have hr : Continuous (rescale a b) :=
    continuous_projIcc.comp ((continuous_subtypeVal.sub continuous_const).div_const _)
  exact (continuous_subtypeVal.add (continuous_const.mul
    ((continuous_subtypeVal.comp (f.continuous.comp hr)).sub
      (continuous_subtypeVal.comp hr)))).subtype_mk _

private theorem move_middle {a b r : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1)
    (hr : r ∈ Ioo a b) :
    ∃ g : I ≃ₜ I, (∀ t : I, t.val ≤ a ∨ b ≤ t.val → g t = t) ∧
      ∀ t : I, t.val = (a + b) / 2 → (g t).val = r := by
  have hab := hr.1.trans hr.2
  let u : Ioo (0 : ℝ) 1 := ⟨(r - a) / (b - a), div_pos (sub_pos.mpr hr.1) (sub_pos.mpr hab),
    (div_lt_one (sub_pos.mpr hab)).mpr (sub_lt_sub_right hr.2 _)⟩
  let f := intervalMidHomeo u
  have h0 : f 0 = 0 := intervalMidHomeo_zero u
  have h1 : f 1 = 1 := intervalMidHomeo_one u
  have g0 : f.symm 0 = 0 := f.symm_apply_eq.mpr h0.symm
  have g1 : f.symm 1 = 1 := f.symm_apply_eq.mpr h1.symm
  let g : I ≃ₜ I :=
    { toFun := stretch ha hb hab f h0 h1
      invFun := stretch ha hb hab f.symm g0 g1
      left_inv := stretch_inverse ha hb hab f h0 h1 g0 g1
      right_inv := stretch_inverse ha hb hab f.symm g0 g1 h0 h1
      continuous_toFun := stretch_continuous ha hb hab f h0 h1
      continuous_invFun := stretch_continuous ha hb hab f.symm g0 g1 }
  refine ⟨g, fun t ht ↦ Subtype.ext (shift_outside hab h0 h1 t ht), fun t ht ↦ ?_⟩
  have hmem : t.val ∈ Icc a b := ⟨by linarith, by linarith⟩
  have hm : rescale a b t = ⟨1 / 2, by norm_num, by norm_num⟩ := by
    apply Subtype.ext
    rw [rescale_inside hab t hmem, ht]
    change _ = 1 / 2
    field_simp [(sub_pos.mpr hab).ne']
    ring
  change shift a b (intervalMidHomeo u) t = r
  rw [(shift_inside hab _ t hmem).1, hm, intervalMidHomeo_half]
  change a + (b - a) * ((r - a) / (b - a)) = r
  rw [mul_div_cancel₀ _ (sub_pos.mpr hab).ne']
  ring

private theorem interval_representatives (c : I) :
    ∃ S : Set (Ioo (0 : ℝ) 1), S.Finite ∧ ∀ r : Ioo (0 : ℝ) 1,
      ∃ s ∈ S, ∃ f : I ≃ₜ I, f 0 = 0 ∧ f 1 = 1 ∧ f c = c ∧
        (f ⟨s.val, s.property.1.le, s.property.2.le⟩).val = r.val := by
  let T : Set ℝ := {c.val, (0 + c.val) / 2, (c.val + 1) / 2}
  have ht : T.Finite := ((finite_singleton _).insert _).insert _
  refine ⟨Subtype.val ⁻¹' T, ht.preimage Subtype.val_injective.injOn, fun r ↦ ?_⟩
  rcases lt_trichotomy r.val c.val with h | h | h
  · obtain ⟨f, hf, hmid⟩ := move_middle le_rfl c.property.2
      (show r.val ∈ Ioo 0 c.val from ⟨r.property.1, h⟩)
    have hc := r.property.1.trans h
    let s : Ioo (0 : ℝ) 1 := ⟨(0 + c.val) / 2, by linarith, by linarith [c.property.2]⟩
    exact ⟨s, Or.inr (Or.inl rfl), f, hf 0 (.inl le_rfl), hf 1 (.inr c.property.2),
      hf c (.inr le_rfl), hmid _ rfl⟩
  · exact ⟨r, Or.inl h, Homeomorph.refl _, rfl, rfl, rfl, rfl⟩
  · obtain ⟨f, hf, hmid⟩ := move_middle c.property.1 le_rfl
      (show r.val ∈ Ioo c.val 1 from ⟨h, r.property.2⟩)
    have hc := h.trans r.property.2
    let s : Ioo (0 : ℝ) 1 := ⟨(c.val + 1) / 2, by linarith [c.property.1], by linarith⟩
    exact ⟨s, Or.inr (Or.inr rfl), f, hf 0 (.inl c.property.1), hf 1 (.inr le_rfl),
      hf c (.inl le_rfl), hmid _ rfl⟩

namespace FinGraph

private def parameter {G : FinGraph} : G.Space → I
  | .vtx _ => 0
  | .edgePt _ r => ⟨r.val, r.property.1.le, r.property.2.le⟩

private lemma edgeHomeo_fixes {G : FinGraph} (e : G.E) (p : G.Space)
    (f : I ≃ₜ I) (hf0 : f 0 = 0) (hf1 : f 1 = 1) (hc : f (parameter p) = parameter p) :
    G.edgeHomeo e f hf0 hf1 p = p := by
  cases p with
  | vtx _ => rfl
  | edgePt k r =>
    change (if k = e then Space.edgePt k _ else Space.edgePt k r) = _
    split
    · apply congrArg (Space.edgePt k)
      exact Subtype.ext (congrArg (Subtype.val : I → ℝ) hc)
    · rfl

/-- The stabilizer of any point of a finite graph has finitely many orbits. -/
theorem finiteStabilizerOrbits {G : FinGraph} (p : G.Space) : FiniteStabilizerOrbits p := by
  obtain ⟨S, hs, hrep⟩ := interval_representatives (parameter p)
  let U : Set G.Space := range Space.vtx ∪ ⋃ e : G.E, Space.edgePt e '' S
  refine ⟨U, (finite_range _).union (finite_iUnion fun e ↦ hs.image _), fun x ↦ ?_⟩
  cases x with
  | vtx v => exact ⟨.vtx v, Or.inl ⟨v, rfl⟩, Homeomorph.refl _, rfl, rfl⟩
  | edgePt e r =>
    obtain ⟨s, hs', f, h0, h1, hc, hr⟩ := hrep r
    refine ⟨.edgePt e s, Or.inr (mem_iUnion.mpr ⟨e, s, hs', rfl⟩),
      G.edgeHomeo e f h0 h1, edgeHomeo_fixes e p f h0 h1 hc, ?_⟩
    change (if e = e then Space.edgePt e _ else _) = _
    rw [ite_eq_left rfl]
    exact congrArg (Space.edgePt e) (Subtype.ext hr)

end FinGraph

/-- Any compact CW-complex of covering dimension at most one has finite stabilizer orbits. -/
theorem finiteStabilizerOrbits_of_dimAtMostOne {X : Type*} [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [DimAtMostOneSpace X] (p : X) :
    FiniteStabilizerOrbits p := by
  obtain ⟨G, ⟨e⟩⟩ := cw_compact_dimAtMostOne_exists_finGraph_homeomorph (X := X)
  obtain ⟨S, hs, hrep⟩ := FinGraph.finiteStabilizerOrbits (e p)
  refine ⟨e.symm '' S, hs.image _, fun x ↦ ?_⟩
  obtain ⟨a, ha, f, hp, hx⟩ := hrep (e x)
  exact ⟨e.symm a, ⟨a, ha, rfl⟩, (e.trans f).trans e.symm, by simp [hp], by simp [hx]⟩

end TopologyByExample.CWComplexes
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ChenCore
section _Consolidated_004

/-!
# Core compactness by finite-coordinate limits

The selected points form a core-compact Scott space as in Yuxu Chen's
*A non-sober core-compact meet-continuous dcpo*. Instead of using an ambient
compact lattice we take an ultrafilter limit separately in each finite alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.ChenDcpo

open Chen

/-- With any positive height margin, an arbitrary compatible mask can be
enlarged to the mask of a selected point without changing its prefix. -/
theorem realize (n : ℕ) {t : ℚ} {u : ℝ} (ht : 0 < (t : ℝ)) (htu : (t : ℝ) < u) (hu : u ≤ 1)
    {A : Mask} (hA : Fits u A) :
    ∃ x : ChenDcpo, x.val.h = t ∧ (∀ j, A j ⊆ x.val.A j) ∧
      ∀ j < n, x.val.A j = A j := by
  obtain ⟨s, hts, hsu⟩ := exists_between htu
  obtain ⟨b, hb, he⟩ := reference hsu hu hA
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((he.and (double hts (hsu.le.trans hu))).and (eventually_ge_atTop n))
  have hleg : Legal t (initWord A k) b := by
    refine ⟨ht, htu.trans_le hu, fun i ↦ (hA i.val).trans_le (cap_anti htu.le _), ?_⟩
    intro j hj
    have hd := (hk j hj).1.2
    have hfit := hb j
    omega
  obtain ⟨a, ha, hm, htail⟩ := selection.choose_spec.seed t _ b hleg
  have hm' (j : ℕ) (hj : j < k) : (pt a 0).val.A j = A j := hm ⟨j,hj⟩
  refine ⟨pt a 0, ha, fun j ↦ ?_, fun j hj ↦ hm' j (hj.trans_le (hk k le_rfl).2)⟩
  by_cases hj : j < k
  · exact (hm' _ hj).ge
  · have := (hk j (le_of_not_gt hj)).1.1
    exact this.trans (htail _ (le_of_not_gt hj))


private theorem way_of_limit {V U : Set ChenDcpo} (hsub : V ⊆ U)
    (hlim : ∀ f : Ultrafilter ChenDcpo, V ∈ f → ∃ x ∈ U, (f : Filter ChenDcpo) ≤ 𝓝 x) :
    WayBelowOpen V U := by
  refine ⟨hsub, fun B ho hcov ↦ ?_⟩
  by_contra! hn
  have miss (F : Finset B) : ∃ x ∈ V, ∀ W ∈ F, x ∉ W.val := by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (hn (Subtype.val '' (F : Set B))
      (image_subset_iff.mpr fun W _ ↦ W.property) (F.finite_toSet.image _))
    exact ⟨x, hx, fun W hw hm ↦ hx' ⟨_, mem_image_of_mem _ hw, hm⟩⟩
  choose x hx hx' using miss
  let f := Ultrafilter.map x (Ultrafilter.of atTop)
  obtain ⟨z, hz, hle⟩ := hlim f (by
    change V ∈ (f : Filter ChenDcpo)
    unfold f
    rw [Ultrafilter.coe_map, mem_map]
    exact mem_of_superset univ_mem fun i _ ↦ hx i)
  obtain ⟨W, hw, hzw⟩ := hcov hz
  have he : ∀ᶠ i in (Ultrafilter.of (atTop : Filter (Finset B)) : Filter (Finset B)), x i ∈ W := by
    have hm := hle ((ho _ hw).mem_nhds hzw)
    unfold f at hm
    rwa [Ultrafilter.coe_map, mem_map] at hm
  let w : B := ⟨W,hw⟩
  obtain ⟨i, hi, hi'⟩ := (he.and ((eventually_ge_atTop ({w} : Finset B)).filter_mono
    (Ultrafilter.of_le _))).exists
  exact hx' i w (hi' (Finset.mem_singleton_self w)) hi

private theorem cyl_limit (f : Ultrafilter ChenDcpo) {t u : ℝ} (htu : t < u) (hu : u < 1)
    {B : Mask} {n : ℕ} (hf : cyl u B n ∈ f) :
    ∃ p ∈ cyl t B n, (f : Filter ChenDcpo) ≤ 𝓝 p := by
  have he (j : ℕ) : ∃ S, ∀ᶠ x in (f : Filter ChenDcpo), x.val.A j = S :=
    Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_,rfl⟩)
  choose A ha using he
  have hmem : ∀ᶠ x in (f : Filter ChenDcpo), x ∈ cyl u B n := hf
  have hsub (j) (hj : j < n) : A j ⊆ B j := by
    obtain ⟨x, hx, hx'⟩ := (hmem.and (ha j)).exists
    exact hx' ▸ hx.2 j hj
  have hex : ∃ p : ChenDcpo, p ∈ cyl t B n ∧ p.val.h ≤ max u 0 ∧
      ∀ j, A j ⊆ p.val.A j := by
    by_cases ht : t < 0
    · exact ⟨ground A, ⟨ht,hsub⟩, le_max_right _ _, fun _ ↦ Finset.Subset.refl _⟩
    have hpos := le_of_not_gt ht
    have hfit : Fits u A := by
      intro j
      obtain ⟨x, hx, hx'⟩ := (hmem.and (ha j)).exists
      rw [← hx']
      exact (x.val.fits (hpos.trans_lt (htu.trans hx.1)) j).trans_le (cap_anti hx.1.le j)
    obtain ⟨q, hq, hqu⟩ := exists_rat_btwn htu
    obtain ⟨p, hp, hs, hm⟩ := realize n (hpos.trans_lt hq) hqu hu.le hfit
    exact ⟨p, ⟨hq.trans_eq hp.symm, fun j hj ↦ (hm j hj).le.trans (hsub j hj)⟩,
      hp.le.trans (hqu.le.trans (le_max_left _ _)), hs⟩
  obtain ⟨p, hp, hh, hA⟩ := hex
  refine ⟨p, hp, fun U hU ↦ ?_⟩
  obtain ⟨W, hw, ho, hpw⟩ := mem_nhds_iff.mp hU
  obtain ⟨r, hr, k, hk⟩ := ho _ hpw
  have hm : ∀ᶠ x in (f : Filter ChenDcpo), ∀ j ∈ Finset.range k, x.val.A j = A j :=
    (eventually_all_finset _).mpr fun j _ ↦ ha j
  apply mem_of_superset (hmem.and hm)
  rintro x ⟨hx, hx'⟩
  exact hw (hk ⟨hr.trans_le (hh.trans (max_le hx.1.le x.val.low)), fun j hj ↦
    (hx' j (Finset.mem_range.mpr hj)).le.trans (hA j)⟩)

instance : CoreCompactSpace ChenDcpo where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    obtain ⟨u, htu, hu⟩ := exists_between ht
    refine ⟨cyl u x.val.A n, open_cyl _ _ _, ⟨hu, fun _ _ ↦ Finset.Subset.refl _⟩,
      way_of_limit (fun _ hy ↦ hn ⟨htu.trans hy.1, hy.2⟩) ?_⟩
    intro f hf
    obtain ⟨p, hp, hl⟩ := cyl_limit f htu (hu.trans x.val.high) hf
    exact ⟨p, hn hp, hl⟩

end TopologyByExample.ChenDcpo
end

end _Consolidated_004
