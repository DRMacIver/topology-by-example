/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.ComplexPlane
import all TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# Replacing a ball by a neighbourhood of a complex projective hyperplane

Let a closed ball of complex dimension `n` be mapped to a space `M` so that the open ball is
embedded as an open set disjoint from the image of the sphere. We blow up the centre: outside
the centre nothing changes, and the centre is replaced by the space of complex lines. This is
realised as a subspace of the product of `M` and the complex projective space of dimension
`n`, so that it is compact and Hausdorff if `M` is. The first projection is a homeomorphism
off the centre, and near the centre the second projection is a homeomorphism onto the
complement of a point in projective space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Metric Projectivization
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

/-- Complex coordinate space with the maximum norm. -/
abbrev E (n : ℕ) : Type := Fin n → ℂ

/-- Complex projective space of dimension `n`. -/
abbrev CP (n : ℕ) : Type := ℙ ℂ (Fin (n + 1) → ℂ)

instance (n : ℕ) : T2Space (CP n) := ComplexPlane.proj_t2 (n + 1)

instance (n : ℕ) : CompactSpace (CP n) := ComplexPlane.proj_compact (n + 1)

/-- The vector with a given leading coordinate and given other coordinates. -/
def vec {n : ℕ} (a : ℂ) (v : E n) : Fin (n + 1) → ℂ := Fin.cons a v

@[simp] theorem vec_zero {n : ℕ} (a : ℂ) (v : E n) : vec a v 0 = a := rfl

@[simp] theorem vec_succ {n : ℕ} (a : ℂ) (v : E n) (i : Fin n) : vec a v i.succ = v i := rfl

theorem vec_ne {n : ℕ} {a : ℂ} {v : E n} (h : a ≠ 0 ∨ v ≠ 0) : vec a v ≠ 0 := by
  intro e
  rcases h with h | h
  · exact h (congrFun e 0)
  · exact h (funext fun i ↦ congrFun e i.succ)

theorem smul_vec {n : ℕ} (c a : ℂ) (v : E n) : c • vec a v = vec (c * a) (c • v) := by
  funext i
  cases i using Fin.cases <;> rfl

theorem vec_eta {n : ℕ} (w : Fin (n + 1) → ℂ) : vec (w 0) (Fin.tail w) = w :=
  Fin.cons_self_tail w

theorem continuous_vec {n : ℕ} : Continuous fun p : ℂ × E n ↦ vec p.1 p.2 := by
  refine continuous_pi fun i ↦ ?_
  cases i using Fin.cases with
  | zero => exact continuous_fst
  | succ i => exact (continuous_apply i).comp continuous_snd

theorem mk_vec_eq_iff {n : ℕ} {a b : ℂ} {v w : E n} (h : vec a v ≠ 0) (h' : vec b w ≠ 0) :
    mk ℂ (vec a v) h = mk ℂ (vec b w) h' ↔ ∃ c : ℂ, c * b = a ∧ c • w = v := by
  rw [Projectivization.mk_eq_mk_iff']
  refine exists_congr fun c ↦ ?_
  rw [smul_vec]
  constructor
  · intro e
    exact ⟨congrFun e 0, funext fun i ↦ congrFun e i.succ⟩
  · rintro ⟨rfl, rfl⟩
    rfl

/-- The point with vanishing affine coordinates. -/
def origin (n : ℕ) : CP n := mk ℂ (vec 1 0) (vec_ne (Or.inl one_ne_zero))

theorem line_ne {n : ℕ} {u : E n} (hu : ‖u‖ = 1) (r : ℝ) :
    vec (r : ℂ) (((1 - r : ℝ) : ℂ) • u) ≠ 0 := by
  refine vec_ne ?_
  by_cases h : r = 0
  · right
    have : u ≠ 0 := norm_ne_zero_iff.mp (by rw [hu]; exact one_ne_zero)
    simpa [h] using this
  · left
    exact Complex.ofReal_ne_zero.mpr h

/-- The point on the radius through `u` at height `r`; at height zero it is the line of `u`. -/
def line {n : ℕ} (u : sphere (0 : E n) 1) (r : ℝ) : CP n :=
  mk ℂ _ (line_ne (mem_sphere_zero_iff_norm.mp u.property) r)

theorem continuous_line {n : ℕ} :
    Continuous fun p : sphere (0 : E n) 1 × ℝ ↦ line p.1 p.2 := by
  have h1 : Continuous fun p : sphere (0 : E n) 1 × ℝ ↦ (p.2 : ℂ) :=
    Complex.continuous_ofReal.comp continuous_snd
  have h2 : Continuous fun p : sphere (0 : E n) 1 × ℝ ↦ ((1 - p.2 : ℝ) : ℂ) :=
    Complex.continuous_ofReal.comp (continuous_const.sub continuous_snd)
  have h3 : Continuous fun p : sphere (0 : E n) 1 × ℝ ↦ p.1.val :=
    continuous_subtypeVal.comp continuous_fst
  exact Projectivization.continuous_mk (continuous_vec.comp (h1.prodMk (h2.smul h3))) _

theorem line_one {n : ℕ} (u : sphere (0 : E n) 1) : line u 1 = origin n := by
  refine (mk_vec_eq_iff _ _).mpr ⟨1, by simp, by simp⟩

theorem line_eq_iff {n : ℕ} {u v : sphere (0 : E n) 1} {r s : ℝ} (hr : 0 ≤ r) (hr' : r ≤ 1)
    (hs : 0 ≤ s) (hs' : s ≤ 1) (h : line u r = line v s) :
    r = s ∧ (r ≠ 0 → r ≠ 1 → u = v) ∧ (r • u.val = s • v.val ∨ r = 1) := by
  obtain ⟨c, h1, h2⟩ := (mk_vec_eq_iff _ _).mp h
  have hu := mem_sphere_zero_iff_norm.mp u.property
  have hv := mem_sphere_zero_iff_norm.mp v.property
  have e1 : ‖c‖ * s = r := by
    have := congrArg norm h1
    rwa [norm_mul, Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg hr,
      Real.norm_of_nonneg hs] at this
  have e2 : ‖c‖ * (1 - s) = 1 - r := by
    have := congrArg norm h2
    rwa [norm_smul, norm_smul, norm_smul, hu, hv, Complex.norm_real, Complex.norm_real,
      Real.norm_of_nonneg (sub_nonneg.mpr hr'), Real.norm_of_nonneg (sub_nonneg.mpr hs'),
      mul_one, mul_one] at this
  have e3 : ‖c‖ = 1 := by linarith
  have e4 : r = s := by rw [← e1, e3, one_mul]
  subst e4
  have key (h0 : r ≠ 0) (h1' : r ≠ 1) : u = v := by
    have hc : c = 1 := by
      have : (c - 1) * (r : ℂ) = 0 := by rw [sub_mul, h1, one_mul, sub_self]
      exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right (Complex.ofReal_ne_zero.mpr h0))
    rw [hc, one_smul] at h2
    have h3 : ((1 - r : ℝ) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (sub_ne_zero.mpr (Ne.symm h1'))
    exact Subtype.ext (smul_right_injective _ h3 h2.symm)
  refine ⟨rfl, key, ?_⟩
  by_cases h0 : r = 0
  · left; rw [h0, zero_smul, zero_smul]
  · by_cases h1' : r = 1
    · exact Or.inr h1'
    · left; rw [key h0 h1']

/-- Every point other than the origin lies on a radius. -/
theorem exists_line {n : ℕ} (y : CP n) (hy : y ≠ origin n) :
    ∃ (u : sphere (0 : E n) 1) (r : ℝ), 0 ≤ r ∧ r < 1 ∧ y = line u r := by
  induction y using Projectivization.ind with
  | h w hw =>
    obtain ⟨a, v, rfl⟩ : ∃ a v, w = vec a v := ⟨w 0, Fin.tail w, (vec_eta w).symm⟩
    have hv : v ≠ 0 := by
      rintro rfl
      refine hy ((mk_vec_eq_iff _ _).mpr ⟨a, by simp, by simp⟩)
    have hv' : 0 < ‖v‖ := norm_pos_iff.mpr hv
    obtain ⟨c, hc, hc'⟩ : ∃ c : ℂ, ‖c‖ = 1 ∧ c * a = (‖a‖ : ℂ) := by
      by_cases ha : a = 0
      · exact ⟨1, by simp, by simp [ha]⟩
      · refine ⟨(starRingEnd ℂ) a / (‖a‖ : ℂ), ?_, ?_⟩
        · rw [norm_div, RCLike.norm_conj, Complex.norm_real, norm_norm,
            div_self (norm_ne_zero_iff.mpr ha)]
        · rw [div_mul_eq_mul_div, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq,
            div_eq_iff (Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr ha))]
          push_cast
          ring
    let t := ‖a‖ + ‖v‖
    have ht : 0 < t := by positivity
    have ht' : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ht.ne'
    have hvc : (‖v‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hv'.ne'
    let u : E n := (c / (‖v‖ : ℂ)) • v
    have hu : ‖u‖ = 1 := by
      rw [norm_smul, norm_div, hc, Complex.norm_real, norm_norm, one_div,
        inv_mul_cancel₀ hv'.ne']
    refine ⟨⟨u, mem_sphere_zero_iff_norm.mpr hu⟩, ‖a‖ / t, by positivity,
      (div_lt_one ht).mpr (by simpa [t] using hv'), ?_⟩
    symm
    refine (mk_vec_eq_iff _ _).mpr ⟨c / (t : ℂ), ?_, ?_⟩
    · rw [div_mul_eq_mul_div, hc', Complex.ofReal_div]
    · have h1 : ((1 - ‖a‖ / t : ℝ) : ℂ) = (‖v‖ : ℂ) / (t : ℂ) := by
        rw [← Complex.ofReal_div]
        congr 1
        rw [eq_div_iff ht.ne', sub_mul, div_mul_cancel₀ _ ht.ne']
        simp [t]
      rw [h1, smul_smul]
      congr 1
      field_simp

theorem line_ne_origin {n : ℕ} (u : sphere (0 : E n) 1) {r : ℝ} (hr : r ≠ 1) :
    line u r ≠ origin n := by
  intro h
  obtain ⟨c, -, h2⟩ := (mk_vec_eq_iff _ _).mp h
  rw [smul_zero] at h2
  have h3 : ((1 - r : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (sub_ne_zero.mpr hr.symm)
  have h4 := (smul_eq_zero.mp h2.symm).resolve_left h3
  have h5 := mem_sphere_zero_iff_norm.mp u.property
  rw [h4, norm_zero] at h5
  exact zero_ne_one h5

/-- A closed ball in a space, embedded in the interior as an open set. -/
structure Ball (M : Type) [TopologicalSpace M] (n : ℕ) where
  /-- The characteristic map. -/
  map : E n → M
  /-- Continuity on the closed ball. -/
  cont : ContinuousOn map (closedBall 0 1)
  /-- Injectivity on the open ball. -/
  inj : InjOn map (ball 0 1)
  /-- The image of the open ball is open. -/
  isOpen_image : IsOpen (map '' ball 0 1)
  /-- The boundary is mapped to the outside. -/
  sep : ∀ u ∈ sphere (0 : E n) 1, map u ∉ map '' ball 0 1

variable {M : Type} [TopologicalSpace M] {n : ℕ} (b : Ball M n)

/-- The points of the blow-up. -/
def carrier : Set (M × CP n) :=
  {q | (q.1 ∉ b.map '' ball 0 1 ∧ q.2 = origin n) ∨
    ∃ (u : sphere (0 : E n) 1) (r : ℝ), 0 ≤ r ∧ r < 1 ∧ q = (b.map (r • u.val), line u r)}

/-- The blow-up of the centre of a ball. -/
abbrev Space : Type := carrier b

theorem norm_smul_sphere (u : sphere (0 : E n) 1) {r : ℝ} (hr : 0 ≤ r) : ‖r • u.val‖ = r := by
  rw [norm_smul, mem_sphere_zero_iff_norm.mp u.property, mul_one, Real.norm_of_nonneg hr]

theorem smul_mem_ball (u : sphere (0 : E n) 1) {r : ℝ} (hr : 0 ≤ r) (hr' : r < 1) :
    r • u.val ∈ ball (0 : E n) 1 := by
  rw [mem_ball_zero_iff, norm_smul_sphere u hr]; exact hr'

/-- The points on the radii, including the boundary. -/
theorem radial_mem (u : sphere (0 : E n) 1) {r : ℝ} (hr : 0 ≤ r) (hr' : r ≤ 1) :
    (b.map (r • u.val), line u r) ∈ carrier b := by
  rcases hr'.lt_or_eq with h | rfl
  · exact Or.inr ⟨u, r, hr, h, rfl⟩
  · left
    rw [one_smul]
    exact ⟨b.sep u u.property, line_one u⟩

theorem continuous_radial : Continuous fun p : sphere (0 : E n) 1 × Icc (0 : ℝ) 1 ↦
    (b.map (p.2.val • p.1.val), line p.1 p.2.val) := by
  refine Continuous.prodMk ?_ (continuous_line.comp
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)))
  refine b.cont.comp_continuous ((continuous_subtypeVal.comp continuous_snd).smul
    (continuous_subtypeVal.comp continuous_fst)) fun p ↦ ?_
  rw [mem_closedBall_zero_iff, norm_smul_sphere _ p.2.property.1]
  exact p.2.property.2

theorem isCompact_carrier [CompactSpace M] : IsCompact (carrier b) := by
  have h : carrier b = ((b.map '' ball 0 1)ᶜ ×ˢ {origin n}) ∪
      range fun p : sphere (0 : E n) 1 × Icc (0 : ℝ) 1 ↦
        (b.map (p.2.val • p.1.val), line p.1 p.2.val) := by
    apply Subset.antisymm
    · rintro ⟨w, y⟩ (⟨h1, h2⟩ | ⟨u, r, h1, h2, h3⟩)
      · exact Or.inl ⟨h1, h2⟩
      · exact Or.inr ⟨(u, ⟨r, h1, h2.le⟩), h3.symm⟩
    · rintro ⟨w, y⟩ (⟨h1, h2⟩ | ⟨p, hp⟩)
      · exact Or.inl ⟨h1, h2⟩
      · rw [← hp]
        exact radial_mem b p.1 p.2.property.1 p.2.property.2
  rw [h]
  exact (b.isOpen_image.isClosed_compl.isCompact.prod isCompact_singleton).union
    (isCompact_range (continuous_radial b))

instance [CompactSpace M] : CompactSpace (Space b) :=
  isCompact_iff_compactSpace.mp (isCompact_carrier b)

/-- The centre of the ball. -/
def centre : M := b.map 0

/-- The map to the original space which contracts the lines to the centre. -/
def down : C(Space b, M) := ⟨fun q ↦ q.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The map to projective space which contracts the outside. -/
def side : C(Space b, CP n) := ⟨fun q ↦ q.val.2, continuous_snd.comp continuous_subtypeVal⟩

theorem down_centre {u : sphere (0 : E n) 1} {r : ℝ} (hr : 0 ≤ r) (hr' : r < 1) :
    b.map (r • u.val) = centre b ↔ r = 0 := by
  constructor
  · intro h
    have := b.inj (smul_mem_ball u hr hr') (mem_ball_self one_pos) h
    rw [← norm_smul_sphere u hr, this, norm_zero]
  · rintro rfl
    rw [zero_smul]
    rfl

/-- Off the centre the space is unchanged. -/
theorem down_bijective :
    Function.Bijective ((({centre b}ᶜ : Set M)).restrictPreimage (down b)) := by
  constructor
  · rintro ⟨⟨⟨w, y⟩, hq⟩, h⟩ ⟨⟨⟨w', y'⟩, hq'⟩, h'⟩ e
    have e1 : w = w' := congrArg Subtype.val e
    subst e1
    have hw : w ≠ centre b := h
    suffices y = y' by subst this; rfl
    rcases hq with ⟨h1, h2⟩ | ⟨u, r, h1, h2, h3⟩ <;>
      rcases hq' with ⟨h1', h2'⟩ | ⟨u', r', h1', h2', h3'⟩
    · exact h2.trans h2'.symm
    · exact absurd ⟨_, smul_mem_ball u' h1' h2', (congrArg Prod.fst h3').symm⟩ h1
    · exact absurd ⟨_, smul_mem_ball u h1 h2, (congrArg Prod.fst h3).symm⟩ h1'
    · have a : b.map (r • u.val) = w := (congrArg Prod.fst h3).symm
      have a' : b.map (r' • u'.val) = w := (congrArg Prod.fst h3').symm
      have c := b.inj (smul_mem_ball u h1 h2) (smul_mem_ball u' h1' h2') (a.trans a'.symm)
      have d : r = r' := by
        rw [← norm_smul_sphere u h1, c, norm_smul_sphere u' h1']
      subst d
      have h0 : r ≠ 0 := fun h0 ↦ hw (a.symm.trans ((down_centre b h1 h2).mpr h0))
      have hu : u = u' := Subtype.ext (smul_right_injective _ h0 c)
      subst hu
      exact (congrArg Prod.snd h3).trans (congrArg Prod.snd h3').symm
  · rintro ⟨w, hw⟩
    by_cases h : w ∈ b.map '' ball 0 1
    · obtain ⟨z, hz, rfl⟩ := h
      have h0 : z ≠ 0 := by rintro rfl; exact hw rfl
      have h1 : 0 < ‖z‖ := norm_pos_iff.mpr h0
      let u : sphere (0 : E n) 1 := ⟨‖z‖⁻¹ • z, mem_sphere_zero_iff_norm.mpr (by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ h1.ne'])⟩
      have hu : ‖z‖ • u.val = z := by
        change ‖z‖ • ‖z‖⁻¹ • z = z
        rw [smul_smul, mul_inv_cancel₀ h1.ne', one_smul]
      have hm := radial_mem b u h1.le (mem_ball_zero_iff.mp hz).le
      rw [hu] at hm
      exact ⟨⟨⟨_, hm⟩, hw⟩, rfl⟩
    · exact ⟨⟨⟨(w, origin n), Or.inl ⟨h, rfl⟩⟩, hw⟩, rfl⟩

/-- Near the centre the space is the complement of a point in projective space. -/
theorem side_bijective :
    Function.Bijective ((({origin n}ᶜ : Set (CP n))).restrictPreimage (side b)) := by
  constructor
  · rintro ⟨⟨⟨w, y⟩, hq⟩, h⟩ ⟨⟨⟨w', y'⟩, hq'⟩, h'⟩ e
    have e1 : y = y' := congrArg Subtype.val e
    subst e1
    have hy : y ≠ origin n := h
    suffices w = w' by subst this; rfl
    rcases hq with ⟨-, h2⟩ | ⟨u, r, h1, h2, h3⟩
    · exact absurd h2 hy
    rcases hq' with ⟨-, h2'⟩ | ⟨u', r', h1', h2', h3'⟩
    · exact absurd h2' hy
    have a : line u r = line u' r' :=
      (congrArg (fun q : M × CP n ↦ q.2) h3).symm.trans
        (congrArg (fun q : M × CP n ↦ q.2) h3')
    obtain ⟨-, -, c⟩ := line_eq_iff h1 h2.le h1' h2'.le a
    have c' := c.resolve_right h2.ne
    exact (congrArg Prod.fst h3).trans
      ((congrArg b.map c').trans (congrArg Prod.fst h3').symm)
  · rintro ⟨y, hy⟩
    obtain ⟨u, r, h1, h2, rfl⟩ := exists_line y hy
    exact ⟨⟨⟨_, radial_mem b u h1 h2.le⟩, hy⟩, rfl⟩

/-- Off the centre the space is unchanged, as a homeomorphism. -/
def downHomeo [CompactSpace M] [T2Space M] :
    (down b ⁻¹' {centre b}ᶜ) ≃ₜ ({centre b}ᶜ : Set M) :=
  (isHomeomorph_iff_continuous_isClosedMap_bijective.mpr
    ⟨(down b).continuous.restrictPreimage, (down b).continuous.isClosedMap.restrictPreimage _,
      down_bijective b⟩).homeomorph

/-- Near the centre the space is the complement of a point in projective space, as a
homeomorphism. -/
def sideHomeo [CompactSpace M] :
    (side b ⁻¹' {origin n}ᶜ) ≃ₜ ({origin n}ᶜ : Set (CP n)) :=
  (isHomeomorph_iff_continuous_isClosedMap_bijective.mpr
    ⟨(side b).continuous.restrictPreimage, (side b).continuous.isClosedMap.restrictPreimage _,
      side_bijective b⟩).homeomorph

/-- The second description of the neighbourhood of the centre. -/
theorem side_preimage : side b ⁻¹' {origin n}ᶜ = down b ⁻¹' (b.map '' ball 0 1) := by
  ext ⟨⟨w, y⟩, hq⟩
  change y ≠ origin n ↔ w ∈ b.map '' ball 0 1
  rcases hq with ⟨h1, h2⟩ | ⟨u, r, h1, h2, h3⟩
  · exact iff_of_false (fun h ↦ h h2) h1
  · refine iff_of_true ?_ ?_
    · rw [show y = line u r from congrArg Prod.snd h3]
      exact line_ne_origin u h2.ne
    · rw [show w = b.map (r • u.val) from congrArg Prod.fst h3]
      exact ⟨_, smul_mem_ball u h1 h2, rfl⟩

end TopologyByExample.OpenProblems.Resolved.BlowUp
