/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Spaces.ArcFibres.Shake
import TopologyByExample.OpenProblems.Resolved.OrderArcs
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.RayChains
import all TopologyByExample.OpenProblems.Resolved.PseudoCircleImage
import Mathlib.Tactic
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A folded cylinder for F43

Seaquist asks for a continuous decomposition of the closed disk into pseudo-arcs.
This is a special case of J. R. Prajs, *Continuous decompositions of Peano plane
continua into pseudo-arcs*, Fund. Math. 158 (1998), 23–40. We give a direct construction.

Consider the cylinder with the involution sending `(z, t)` to `(z⁻¹, 1 - t)`. Its orbit
space is the disk. We first construct a continuous family of disjoint continua on the
cylinder, permuted by this involution, then identify their images in the disk.

* Start with the vertical intervals and allow homeomorphisms commuting with the
  involution. A small horizontal shear followed by a rapidly oscillating change of
  vertical coordinate makes all vertical intervals crooked at a prescribed scale.
  On short subintervals this follows from the crookedness of a symmetric lattice
  walk. On longer ones, two whole oscillations near the middle height of the
  cylinder, or as close to it as the subinterval allows, suffice.
* Take the closure of these families in the uniform Hausdorff metric. By Baire's
  theorem one family near the initial one admits arbitrarily fine crooked
  approximations with control of the inverse coordinates. This control separates
  the members of the limiting family.
* On a member fixed by the involution, the larger of a height and its reflected
  height gives a coordinate on the image. On the other members use the ordinary
  height. Both coordinates exhibit chainability and force intersecting subcontinua
  to be nested. Bing's characterization identifies each image as a pseudo-arc.

The symmetric walk argument adapts the proof of `ArcFibres.exists_crooked`, written
by Codex under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace Metric Filter
open scoped unitInterval
open TopologyByExample.ArcFibres TopologyByExample.PseudoArcChains

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0714

noncomputable section

/-! ### Symmetric crooked surjections of the interval -/

private def SymmWalk {n : ℕ} (w : CrookedWalk n) : Prop :=
  ∀ i ≤ w.length, w.value i + w.value (w.length - i) = n

private theorem symm_next (n : ℕ) {u : CrookedWalk (n + 2)} {v : CrookedWalk (n + 1)}
    (hu : SymmWalk u) (hv : SymmWalk v) : SymmWalk (CrookedWalk.next n u v) := by
  let w := CrookedWalk.next n u v
  have len : w.length = u.length + v.length + u.length := rfl
  have a (i) (h : i ≤ u.length) : w.value i = u.value i := by
    simp [w, CrookedWalk.next, LatticeWalk.append, LatticeWalk.reflect, h,
      show i ≤ u.length + v.length by omega]
  have b (i) (h : u.length ≤ i) (h' : i ≤ u.length + v.length) :
      w.value i = (n + 2 : ℤ) - v.value (i - u.length) := by
    rcases h.eq_or_lt with rfl | h
    · rw [a _ le_rfl, tsub_self, v.start, u.finish]
      simp
    simp [w, CrookedWalk.next, LatticeWalk.append, LatticeWalk.reflect, h', h.not_ge]
  have c (i) (h : u.length + v.length ≤ i) :
      w.value i = 1 + u.value (i - (u.length + v.length)) := by
    rcases h.eq_or_lt with rfl | h
    · rw [b _ (by omega) le_rfl, tsub_self, u.start, add_tsub_cancel_left, v.finish]
      omega
    simp [w, CrookedWalk.next, LatticeWalk.append, LatticeWalk.reflect,
      LatticeWalk.translate, h.not_ge]
  have left (i) (h : i ≤ u.length) : w.value i + w.value (w.length - i) = (n + 3 : ℤ) := by
    rw [a i h, c _ (by omega),
      show w.length - i - (u.length + v.length) = u.length - i by omega]
    have := hu i h
    omega
  intro i hi
  change i ≤ w.length at hi
  change w.value i + w.value (w.length - i) = _
  push_cast
  by_cases h : i ≤ u.length
  · exact left i h
  by_cases k : u.length + v.length ≤ i
  · have he := left (w.length - i) (by omega)
    rwa [Nat.sub_sub_self hi, add_comm] at he
  rw [b i (by omega) (by omega), b _ (by omega) (by omega),
    show w.length - i - u.length = v.length - (i - u.length) by omega]
  have := hv (i - u.length) (by omega)
  omega

private theorem symm_walk : ∀ n, SymmWalk (crookedWalk n)
  | 0 => by simp [SymmWalk, crookedWalk, CrookedWalk.small]
  | 1 => by simp only [SymmWalk, crookedWalk, CrookedWalk.small]; intros; omega
  | 2 => by simp only [SymmWalk, crookedWalk, CrookedWalk.small]; intros; omega
  | n + 3 => by
    rw [crookedWalk]
    exact symm_next _ (symm_walk _) (symm_walk _)

private theorem exists_symm {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(I, I), f 0 = 0 ∧ f 1 = 1 ∧ (∀ t, f (σ t) = σ (f t)) ∧ Crooked ε f := by
  obtain ⟨n, he⟩ := exists_nat_gt (4 / ε)
  have hn : 0 < n := Nat.cast_pos.mp ((by positivity : (0 : ℝ) < 4 / ε).trans he)
  have hn' : (0 : ℝ) < n := by positivity
  have he' : 4 / (n : ℝ) < ε := (div_lt_iff₀ hn').mpr (by
    rw [mul_comm]
    exact (div_lt_iff₀ hε).mp he)
  let w := crookedWalk n
  let f (x : I) := w.normalized x.val
  let g : C(I, I) := ⟨fun x ↦ ⟨(f x + 1 - f (σ x)) / 2, by
    have a := w.normalized_mem hn x.val
    have b := w.normalized_mem hn (σ x).val
    unfold f
    constructor <;> linarith [a.1, a.2, b.1, b.2]⟩, by
    have hf : Continuous f := w.continuous_normalized.comp continuous_subtypeVal
    exact (((hf.add continuous_const).sub
      (hf.comp unitInterval.continuous_symm)).div_const _).subtype_mk _⟩
  have bound (x : I) (i : ℕ) (hi : i ≤ w.length)
      (hx : |(w.length : ℝ) * x.val - i| ≤ 1) :
      |(g x).val - (w.value i : ℝ) / n| ≤ 1 / (n : ℝ) := by
    have h1 := (w.normalized_vertex_bound hn i hi x.val).trans
      (div_le_div_of_nonneg_right hx hn'.le)
    have hk : |(w.length : ℝ) * (σ x).val - (w.length - i : ℕ)| ≤ 1 := by
      rw [unitInterval.coe_symm_eq, Nat.cast_sub hi, abs_le]
      rw [abs_le] at hx
      constructor <;> linarith
    have h2 := (w.normalized_vertex_bound hn _ (Nat.sub_le w.length i) (σ x).val).trans
      (div_le_div_of_nonneg_right hk hn'.le)
    have hw : (w.value i : ℝ) / n + (w.value (w.length - i) : ℝ) / n = 1 := by
      rw [← add_div, div_eq_iff hn'.ne', one_mul]
      exact_mod_cast symm_walk n i hi
    rw [abs_le] at h1 h2 ⊢
    dsimp only [g, f, ContinuousMap.coe_mk]
    constructor <;> linarith
  have near (x t : I) (i) (hi : i ≤ w.length) (hx : |(w.length : ℝ) * x.val - i| ≤ 1)
      (hv : |w.value i - w.value (index w t)| ≤ 2) : dist (g x) (g t) < ε := by
    have h' : |(w.value i : ℝ) - w.value (index w t)| ≤ 2 := by exact_mod_cast hv
    have h'' : |(w.value i : ℝ) / n - w.value (index w t) / n| ≤ 2 / (n : ℝ) := by
      rw [← sub_div, abs_div, abs_of_pos hn']
      exact div_le_div_of_nonneg_right h' hn'.le
    have a := bound x i hi hx
    obtain ⟨hb, hc, hd⟩ := vertex_bounds w t
    have b := bound t _ hd (abs_le.mpr ⟨by linarith, by linarith⟩)
    rw [abs_le] at a b h''
    rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
    have e : (4 : ℝ) / n = 1 / (n : ℝ) + 2 / n + 1 / n := by ring
    constructor <;> linarith
  refine ⟨g, ?_, ?_, ?_, ?_⟩
  · apply Subtype.ext
    simp [g, f, w.normalized_zero, w.normalized_one hn]
  · apply Subtype.ext
    simp [g, f, w.normalized_zero, w.normalized_one hn]
  · intro t
    apply Subtype.ext
    simp only [g, ContinuousMap.coe_mk, unitInterval.symm_symm, unitInterval.coe_symm_eq]
    ring
  intro a b hab
  have h : index w a ≤ index w b :=
    Nat.floor_mono (mul_le_mul_of_nonneg_left (show a.val ≤ b.val from hab) (by positivity))
  obtain ⟨k, l, hak, hkl, hlb, hk, hl⟩ := w.return_levels h (vertex_bounds w b).2.2
  obtain ⟨x, hx, hax, -, -⟩ := return_point w hn a b hab k hak (hkl.trans hlb)
  obtain ⟨y, hy, -, hyb, -⟩ := return_point w hn a b hab l (hak.trans hkl) hlb
  have aux (i : ℕ) (hi : index w a ≤ i) :
      |(w.length : ℝ) * max a.val (i / (w.length : ℝ)) - i| ≤ 1 := by
    have hw : (0 : ℝ) < w.length := by exact_mod_cast w.length_pos hn
    rw [mul_max_of_nonneg _ _ hw.le, mul_div_cancel₀ _ hw.ne', abs_le]
    have he : (index w a : ℝ) ≤ i := by exact_mod_cast hi
    exact ⟨by linarith [le_max_right ((w.length : ℝ) * a.val) (i : ℝ)],
      sub_le_iff_le_add.mpr (max_le (by linarith [(vertex_bounds w a).2.1]) (by linarith))⟩
  refine ⟨x, y, hax, ?_, hyb, near x b k (hkl.trans (hlb.trans (vertex_bounds w b).2.2))
    (by rw [hx]; exact aux k hak) hk, near y a l (hlb.trans (vertex_bounds w b).2.2)
    (by rw [hy]; exact aux l (hak.trans hkl)) hl⟩
  change x.val ≤ y.val
  rw [hx, hy]
  exact max_le_max le_rfl (div_le_div_of_nonneg_right (by exact_mod_cast hkl) (by positivity))

/-! ### Equivariant homeomorphisms of the cylinder -/

private abbrev A := Circle × I

private def flip (x : A) : A := (x.1⁻¹, σ x.2)

private def shift (d : ℝ) (x : A) : Circle :=
  x.1 * Circle.exp (d * (x.2.val - 1 / 2))

private theorem shift_cont (d : ℝ) : Continuous (shift d) := by unfold shift; fun_prop

private theorem shift_flip (d : ℝ) (x : A) : shift d (flip x) = (shift d x)⁻¹ := by
  simp only [shift, flip, unitInterval.coe_symm_eq]
  rw [show d * (1 - x.2.val - 1 / 2) = -(d * (x.2.val - 1 / 2)) by ring,
    Circle.exp_neg, mul_inv]

private def sinVal (z : Circle) : I := ⟨((z : ℂ).im + 1) / 2, by
  have hi := Complex.abs_im_le_norm (z : ℂ)
  rw [Circle.norm_coe, abs_le] at hi
  constructor <;> linarith⟩

open Real in
private theorem oscillate {d r : ℝ} (hd : 0 < d) (hr : 0 < r) :
    ∃ v : C(Circle, I), (∀ z, v z⁻¹ = σ (v z)) ∧
      ∀ z, Crooked r (fun t ↦ v (shift d (z, t))) ∧
        ∀ a b : I, a.val + r ≤ b.val → ∀ y, ∃ t ∈ Icc a b, v (shift d (z, t)) = y := by
  obtain ⟨f, hf0, hf1, hfs, hf⟩ := exists_symm hr
  obtain ⟨n, hn⟩ := exists_nat_gt (2 * π / (r * d))
  have hn' : (0 : ℝ) < n := (by positivity : 0 < 2 * π / (r * d)).trans hn
  have hc : Continuous sinVal := by unfold sinVal; fun_prop
  let v : C(Circle, I) := ⟨fun z ↦ f (sinVal (z ^ n)),
    f.continuous.comp (hc.comp (continuous_id.pow n))⟩
  refine ⟨v, fun z ↦ ?_, fun z ↦ ⟨hf.comp (hc.comp
    (((shift_cont d).comp (continuous_const.prodMk continuous_id)).pow n)), ?_⟩⟩
  · change f (sinVal (z⁻¹ ^ n)) = σ (f (sinVal (z ^ n)))
    rw [inv_pow, ← hfs]
    congr 1
    apply Subtype.ext
    simp only [sinVal, Circle.coe_inv_eq_conj, Complex.conj_im, unitInterval.coe_symm_eq]
    ring
  intro a b hab y
  obtain ⟨u, -, hu⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 from zero_le_one)
    f.continuous.continuousOn (show y ∈ Icc _ _ by
      rw [hf0, hf1]
      exact ⟨unitInterval.nonneg y, unitInterval.le_one y⟩)
  obtain ⟨p, hp⟩ := Circle.exp_surjective z
  let L (t : I) := (n : ℝ) * (p + d * (t.val - 1 / 2))
  have hab' : L a + 2 * π ≤ L b := by
    dsimp [L]
    nlinarith [(div_lt_iff₀ (by positivity : 0 < r * d)).mp hn,
      mul_le_mul_of_nonneg_left hab (show 0 ≤ (n : ℝ) * d by positivity)]
  obtain ⟨w, hw, hw'⟩ := sin_periodic.exists_mem_Ico (by positivity)
    (arcsin (2 * u.val - 1)) (L a)
  obtain ⟨t, ht, ht'⟩ := intermediate_value_Icc (show a ≤ b from
    (show a.val ≤ b.val by linarith)) (show Continuous L by unfold L; fun_prop).continuousOn
    (show w ∈ Icc (L a) (L b) from ⟨hw.1, hw.2.le.trans hab'⟩)
  refine ⟨t, ht, ?_⟩
  change f (sinVal (shift d (z, t) ^ n)) = y
  rw [← hu]
  congr 1
  have e : shift d (z, t) ^ n = Circle.exp w := by
    rw [← ht']
    dsimp [L, shift]
    rw [Circle.exp_natCast_mul, Circle.exp_add, hp]
  apply Subtype.ext
  simp only [sinVal, e, Circle.coe_exp, Complex.exp_ofReal_mul_I_im]
  have h := sin_arcsin (show -1 ≤ 2 * u.val - 1 by linarith [u.property.1])
    (show 2 * u.val - 1 ≤ 1 by linarith [u.property.2])
  linarith

-- The clamp fixes the top and bottom boundaries. Mixing in a small multiple of
-- the original height makes each change of vertical coordinate strictly increasing.
private def squeeze (t y : I) : I := clamp (2 * t.val - 1 + y.val)

private theorem squeeze_cont : Continuous fun p : I × I ↦ squeeze p.1 p.2 := by
  unfold squeeze clamp
  exact continuous_projIcc.comp (by fun_prop)

private def blend (r : ℝ) (t y : I) : I := clamp
  ((1 - r) * (squeeze t y).val + r * t.val)

private theorem blend_val {r : ℝ} (hr : 0 < r) (hr' : r ≤ 1) (t y : I) :
    (blend r t y).val = (1 - r) * (squeeze t y).val + r * t.val := by
  have ha : 0 ≤ 1 - r := by linarith
  have hm : (1 - r) * (squeeze t y).val + r * t.val ∈ Icc (0 : ℝ) 1 :=
    ⟨add_nonneg (mul_nonneg ha (squeeze t y).property.1) (mul_nonneg hr.le t.property.1),
      by linarith [mul_le_mul_of_nonneg_left (squeeze t y).property.2 ha,
        mul_le_mul_of_nonneg_left t.property.2 hr.le]⟩
  exact congrArg Subtype.val (clamp_self ⟨_, hm⟩)

private theorem blend_cont (r) : Continuous fun p : I × I ↦ blend r p.1 p.2 := by
  unfold blend clamp
  exact continuous_projIcc.comp ((continuous_const.mul
    (continuous_subtypeVal.comp squeeze_cont)).add
    (continuous_const.mul (continuous_subtypeVal.comp continuous_fst)))

private theorem blend_flip (r : ℝ) (hr : 0 < r) (hr' : r ≤ 1) (t y : I) :
    blend r (σ t) (σ y) = σ (blend r t y) := by
  apply Subtype.ext
  rw [unitInterval.coe_symm_eq, blend_val hr hr', blend_val hr hr', unitInterval.coe_symm_eq]
  have e : (squeeze (σ t) (σ y)).val = 1 - (squeeze t y).val := by
    change max 0 (min 1 (2 * (σ t).val - 1 + (σ y).val)) =
      1 - max 0 (min 1 (2 * t.val - 1 + y.val))
    rw [unitInterval.coe_symm_eq, unitInterval.coe_symm_eq]
    grind
  rw [e]
  ring

variable {r : ℝ}

private theorem squeeze_le {t u y : I} (h : t ≤ u) : squeeze t y ≤ squeeze u y := by
  change max 0 (min 1 (2 * t.val - 1 + y.val)) ≤ max 0 (min 1 (2 * u.val - 1 + y.val))
  exact max_le_max le_rfl (min_le_min le_rfl (by linarith [show t.val ≤ u.val from h]))

private theorem ends (hr : 0 < r) (hr' : r ≤ 1) (y : I) :
    blend r 0 y = 0 ∧ blend r 1 y = 1 := by
  have h0 : (squeeze 0 y).val = 0 := by
    change max 0 (min 1 (2 * (0 : ℝ) - 1 + y.val)) = 0
    exact max_eq_left (min_le_of_right_le (by linarith [y.property.2]))
  have h1 : (squeeze 1 y).val = 1 := by
    change max 0 (min 1 (2 * (1 : ℝ) - 1 + y.val)) = 1
    rw [min_eq_left (by linarith [y.property.1]), max_eq_right zero_le_one]
  constructor <;> apply Subtype.ext <;> rw [blend_val hr hr'] <;> simp [h0, h1]

private theorem blend_close (hr : 0 < r) (hr' : r ≤ 1) (t y : I) :
    dist (blend r t y) (squeeze t y) ≤ r := by
  rw [Subtype.dist_eq, Real.dist_eq, blend_val hr hr', abs_le]
  constructor <;> nlinarith [mul_nonneg hr.le t.property.1,
    mul_le_mul_of_nonneg_left t.property.2 hr.le,
    mul_nonneg hr.le (squeeze t y).property.1,
    mul_le_mul_of_nonneg_left (squeeze t y).property.2 hr.le]

-- For a long interval choose two successive windows near its point closest to
-- height 1/2. At this point the range of the clamp includes both endpoint values.
private theorem vcrook (hr : 0 < r) (hr' : r ≤ 1) {w : I → I} (hw : Crooked r w)
    (sur : ∀ a b : I, a.val + r ≤ b.val → ∀ y, ∃ t ∈ Icc a b, w t = y) :
    Crooked (8 * r) (fun t ↦ blend r t (w t)) := by
  have aux (x s u : I) (hx : |x.val - s.val| ≤ 2 * r) (hy : dist (w x) u < r)
      (t : I) (he : squeeze s u = squeeze t (w t)) :
      dist (blend r x (w x)) (blend r t (w t)) < 8 * r := by
    have hh : dist (squeeze x (w x)) (squeeze t (w t)) < 5 * r := by
      rw [← he]
      refine (dist_clamp _ _).trans_lt ?_
      rw [abs_le] at hx
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt] at hy
      rw [abs_lt]
      constructor <;> linarith
    linarith [blend_close hr hr' x (w x), blend_close hr hr' t (w t),
      dist_triangle_right (blend r x (w x)) (blend r t (w t)) (squeeze t (w t)),
      dist_triangle (blend r x (w x)) (squeeze x (w x)) (squeeze t (w t))]
  intro a b h
  have hab : a.val ≤ b.val := h
  by_cases hs : b.val ≤ a.val + 2 * r
  · obtain ⟨x, y, hx, hxy, hy, hx', hy'⟩ := hw a b h
    change a.val ≤ x.val at hx
    change x.val ≤ y.val at hxy
    change y.val ≤ b.val at hy
    exact ⟨x, y, hx, hxy, hy, aux x b _ (abs_le.mpr ⟨by linarith, by linarith⟩) hx' b rfl,
      aux y a _ (abs_le.mpr ⟨by linarith, by linarith⟩) hy' a rfl⟩
  let m : I := ⟨max a.val (min b.val (1 / 2)),
    a.property.1.trans (le_max_left _ _), max_le a.property.2 (min_le_of_left_le b.property.2)⟩
  have ham : a.val ≤ m.val := le_max_left _ _
  have hmb : m.val ≤ b.val := max_le hab (min_le_left _ _)
  have reach (t : I) (ht : a ≤ t) (ht' : t ≤ b) : ∃ u, squeeze m u = squeeze t (w t) := by
    have cl : Continuous (fun y ↦ squeeze m y) :=
      squeeze_cont.comp (continuous_const.prodMk continuous_id)
    obtain ⟨u, -, hu⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 from zero_le_one)
      cl.continuousOn (show squeeze t (w t) ∈ Icc (squeeze m 0) (squeeze m 1) from by
        have ha : a.val ≤ t.val := ht
        have hb : t.val ≤ b.val := ht'
        change max 0 (min 1 (2 * m.val - 1 + 0)) ≤ max 0 (min 1 (2 * t.val - 1 + (w t).val)) ∧
          max 0 (min 1 (2 * t.val - 1 + (w t).val)) ≤ max 0 (min 1 (2 * m.val - 1 + 1))
        constructor
        · by_cases h : m.val ≤ t.val
          · exact max_le_max le_rfl (min_le_min le_rfl (by linarith [(w t).property.1]))
          have hm : m.val ≤ 1 / 2 := by
            by_contra! h1
            have ha1 : 1 / 2 < a.val := lt_of_not_ge fun he ↦ h1.not_ge
              (max_le he (min_le_right _ _))
            exact h (max_le ha ((min_le_right _ _).trans (ha1.le.trans ha)))
          exact max_le (le_max_left _ _) (min_le_of_right_le
            ((show 2 * m.val - 1 + 0 ≤ 0 by linarith).trans (le_max_left _ _)))
        · by_cases h : t.val ≤ m.val
          · exact max_le_max le_rfl (min_le_min le_rfl (by linarith [(w t).property.2]))
          have hm : 1 / 2 ≤ m.val := by
            by_contra! h1
            have hb1 : b.val ≤ 1 / 2 := le_of_not_gt fun h2 ↦ h1.not_ge
              (le_max_of_le_right (le_min h2.le le_rfl))
            exact h (hb.trans (le_max_of_le_right (le_min le_rfl hb1)))
          exact max_le_max le_rfl ((min_le_left _ _).trans (le_min le_rfl (by linarith))))
    exact ⟨u, hu⟩
  let l := min (b.val - 2 * r) m.val
  have ha : a.val ≤ l := le_min (by linarith) ham
  have hl : l + 2 * r ≤ b.val := by linarith [show l ≤ b.val - 2 * r from min_le_left _ _]
  have hl' : l ≤ m.val := min_le_right _ _
  have hm : m.val - 2 * r ≤ l := le_min (by linarith) (by linarith)
  let u : I := ⟨l, a.property.1.trans ha, hl'.trans m.property.2⟩
  let v : I := ⟨l + r, by linarith [a.property.1], by linarith [b.property.2]⟩
  obtain ⟨c, hc⟩ := reach b h le_rfl
  obtain ⟨e, he⟩ := reach a le_rfl h
  obtain ⟨x, ⟨hx, hx'⟩, ex⟩ := sur u v le_rfl c
  let u' : I := ⟨l + 2 * r, by linarith [a.property.1], hl.trans b.property.2⟩
  obtain ⟨y, ⟨hy, hy'⟩, ey⟩ := sur v u' (by change l + r + r ≤ l + 2 * r; linarith) e
  refine ⟨x, y, (show a ≤ u from ha).trans hx, hx'.trans hy, hy'.trans (show u' ≤ b from hl),
    aux x m c ?_ (by rwa [ex, dist_self]) b hc, aux y m e ?_ (by rwa [ey, dist_self]) a he⟩
  · change l ≤ x.val at hx
    change x.val ≤ l + r at hx'
    rw [abs_le]
    constructor <;> linarith
  · change l + r ≤ y.val at hy
    change y.val ≤ l + 2 * r at hy'
    rw [abs_le]
    constructor <;> linarith

private def Equivariant (H : A ≃ₜ A) : Prop := ∀ x, H (flip x) = flip (H x)

private def Twists (H : A ≃ₜ A) (ε : ℝ) : Prop :=
  ∀ z, ∀ a b : I, a ≤ b → ∃ x y, a ≤ x ∧ x ≤ y ∧ y ≤ b ∧
    dist (H (z, x)) (H (z, b)) < ε ∧ dist (H (z, y)) (H (z, a)) < ε

attribute [local irreducible] blend

private theorem move_bij (d : ℝ) (v : C(Circle, I)) (hr : 0 < r) (hr' : r ≤ 1) :
    Bijective (fun x : A ↦ (shift d x, blend r x.2 (v (shift d x)))) := by
  let F (x : A) : A := (shift d x, blend r x.2 (v (shift d x)))
  have mono (y) : StrictMono fun t ↦ blend r t y := by
    intro s t hst
    change (blend r s y).val < (blend r t y).val
    rw [blend_val hr hr', blend_val hr hr']
    exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left (show
      (squeeze s y).val ≤ (squeeze t y).val from squeeze_le hst.le) (by linarith))
      (mul_lt_mul_of_pos_left (show s.val < t.val from hst) hr)
  have inj : Injective F := by
    intro x y e
    dsimp only [F] at e
    obtain ⟨h1, h2⟩ := Prod.mk.inj e
    rw [h1] at h2
    have h3 := (mono _).injective h2
    unfold shift at h1
    rw [h3] at h1
    exact Prod.ext (mul_right_cancel h1) h3
  have sur : Surjective F := by
    rintro ⟨z, u⟩
    have cc : Continuous (fun t ↦ blend r t (v z)) :=
      (blend_cont r).comp (show Continuous (fun t : I ↦ (t, v z)) by fun_prop)
    obtain ⟨t, -, ht⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 from zero_le_one)
      cc.continuousOn (show u ∈ Icc (blend r 0 (v z)) (blend r 1 (v z)) by
        rw [(ends hr hr' (v z)).1, (ends hr hr' (v z)).2]
        exact ⟨unitInterval.nonneg u, unitInterval.le_one u⟩)
    let p : A := (z / Circle.exp (d * (t.val - 1 / 2)), t)
    have e : shift d p = z := div_mul_cancel _ _
    exact ⟨p, Prod.ext e (show blend r t (v (shift d p)) = u by rwa [e])⟩
  exact ⟨inj, sur⟩

private theorem wiggle {ε : ℝ} (he : 0 < ε) : ∃ H : A ≃ₜ A, Equivariant H ∧
    Twists H ε ∧ (∀ x : A, dist (H x).1 x.1 < ε) ∧
    (∀ z y, ∃ t, (H (z, t)).2 = y) := by
  obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.mp
    (Circle.exp.continuous.continuousAt (x := 0)) (ε / 2) (by positivity)
  let d := δ / 2
  have hd : 0 < d := half_pos hδ
  have small (p : A) : dist (shift d p) p.1 < ε / 2 := by
    have h1 : |p.2.val - 1 / 2| ≤ 1 := by
      rw [abs_le]
      constructor <;> linarith [p.2.property.1, p.2.property.2]
    have h2 := h (x := d * (p.2.val - 1 / 2)) (by
      rw [Real.dist_eq, sub_zero, abs_mul, abs_of_pos hd]
      exact (mul_le_of_le_one_right hd.le h1).trans_lt (half_lt_self hδ))
    rw [Circle.exp_zero] at h2
    change dist ((shift d p : Circle) : ℂ) (p.1 : ℂ) < _
    change dist (Circle.exp (d * (p.2.val - 1 / 2)) : ℂ) (1 : Circle) < _ at h2
    unfold shift
    rw [dist_eq_norm, Circle.coe_mul, ← mul_sub_one, norm_mul,
      Circle.norm_coe, one_mul]
    rw [dist_eq_norm, Circle.coe_one] at h2
    exact h2
  let r := min (ε / 10) 1
  have hr : 0 < r := lt_min (by positivity) one_pos
  have hr' : r ≤ 1 := min_le_right _ _
  obtain ⟨v, hv, hw⟩ := oscillate hd hr
  let F (x : A) : A := (shift d x, blend r x.2 (v (shift d x)))
  have fc : Continuous F := (shift_cont d).prodMk
    ((blend_cont r).comp (show Continuous (fun x : A ↦ (x.2, v (shift d x))) from
      continuous_snd.prodMk (v.continuous.comp (shift_cont d))))
  have bij : Bijective F := move_bij d v hr hr'
  let H := fc.homeoOfEquivCompactToT2 (f := Equiv.ofBijective F bij)
  refine ⟨H, ?_, ?_, fun x ↦ (small x).trans (half_lt_self he), ?_⟩
  · intro x
    change F (flip x) = flip (F x)
    dsimp only [F]
    rw [shift_flip, hv]
    exact Prod.ext rfl (blend_flip r hr hr' _ _)
  · intro z a b hab
    have close (u t : I) : dist (shift d (z, u)) (shift d (z, t)) < ε :=
      (dist_triangle_right _ _ z).trans_lt (by
        linarith [show dist (shift d (z, u)) z < ε / 2 from small (z, u),
          show dist (shift d (z, t)) z < ε / 2 from small (z, t)])
    obtain ⟨x, y, hx, hxy, hy, h1, h2⟩ := vcrook hr hr' (hw z).1 (hw z).2 a b hab
    have h3 : 8 * r < ε := by linarith [show r ≤ ε / 10 from min_le_left _ _]
    refine ⟨x, y, hx, hxy, hy, ?_, ?_⟩
    · change dist (F (z, x)) (F (z, b)) < ε
      rw [Prod.dist_eq]
      exact max_lt (close x b) (h1.trans h3)
    · change dist (F (z, y)) (F (z, a)) < ε
      rw [Prod.dist_eq]
      exact max_lt (close y a) (h2.trans h3)
  · intro z y
    have cc : Continuous fun t ↦ (F (z, t)).2 :=
      continuous_snd.comp (fc.comp ((continuous_const (y := z)).prodMk continuous_id))
    obtain ⟨t, -, ht⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 from zero_le_one)
      cc.continuousOn (show y ∈ Icc (F (z, 0)).2 (F (z, 1)).2 by
        dsimp only [F]
        rw [(ends hr hr' _).1, (ends hr hr' _).2]
        exact ⟨unitInterval.nonneg y, unitInterval.le_one y⟩)
    exact ⟨t, ht⟩

/-! ### Approximation of continuous families in the Hausdorff metric -/

private abbrev Family := C(Circle, NonemptyCompacts A)

private def leaves (H : A ≃ₜ A) : Family :=
  let K : NonemptyCompacts I := ⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩
  ⟨_, Continuous.nonemptyCompacts_map' (f := fun _ : Circle ↦ K)
    (g := fun z t ↦ H (z, t)) continuous_const H.continuous⟩

private theorem mem_leaves (H : A ≃ₜ A) (z : Circle) (t : I) :
    H (z, t) ∈ leaves H z := ⟨t, mem_univ t, rfl⟩

private def D : Set Family := closure {F | ∃ H, Equivariant H ∧ F = leaves H}

private def Good (ε : ℝ) : Set D := {F | ∃ H : A ≃ₜ A, Equivariant H ∧ Twists H ε ∧
  ∀ z, ∀ x ∈ F.val z, dist (H.symm x).1 z < ε ∧ dist (H (z, (H.symm x).2)) x < ε}

private theorem interior_good (H : A ≃ₜ A) (E : Equivariant H) (hr : 0 < r)
    (T : Twists H r) :
    (⟨leaves H, subset_closure ⟨H, E, rfl⟩⟩ : D) ∈ interior (Good r) := by
  obtain ⟨δ, hd, h⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous H.continuous) r hr
  obtain ⟨η, he, k⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous H.symm.continuous) _ (lt_min hd hr)
  rw [mem_interior_iff_mem_nhds]
  refine Metric.mem_nhds_iff.mpr ⟨η, he, fun F hf ↦ ⟨H, E, T, fun z x hx ↦ ?_⟩⟩
  have hne : dist (F.val z) (leaves H z) < η :=
    (ContinuousMap.dist_apply_le_dist z).trans_lt hf
  obtain ⟨_, ⟨t, -, rfl⟩, ht⟩ :=
    ((SemiKelley.dist_le_iff dist_nonneg).mp (le_refl (dist (F.val z) (leaves H z)))).1 x hx
  have h' := k (ht.trans_lt hne)
  rw [H.symm_apply_apply] at h'
  have h1 : dist (H.symm x).1 z < min δ r := (le_max_left _ _).trans_lt h'
  refine ⟨h1.trans_le (min_le_right _ _), ?_⟩
  have hk : dist (z, (H.symm x).2) (H.symm x) < δ :=
    max_lt ((dist_comm _ _).trans_lt (h1.trans_le (min_le_left _ _))) (by simpa using hd)
  simpa only [H.apply_symm_apply] using h hk

private theorem dense_good (hr : 0 < r) : Dense (interior (Good r)) := by
  rw [Metric.dense_iff]
  intro F ε he
  obtain ⟨_, ⟨H, E, rfl⟩, hd⟩ := Metric.mem_closure_iff.mp F.property _ (half_pos he)
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous H.continuous) _ (lt_min (half_pos he) hr)
  obtain ⟨L, EL, T, hL, sur⟩ := wiggle hδ
  let M := L.trans H
  have EM : Equivariant M := fun x ↦ by
    change H (L (flip x)) = flip (H (L x))
    rw [EL x, E]
  have TM : Twists M r := by
    intro z a b hab
    obtain ⟨x, y, hx, hxy, hy, h1, h2⟩ := T z a b hab
    exact ⟨x, y, hx, hxy, hy, (h h1).trans_le (min_le_right _ _),
      (h h2).trans_le (min_le_right _ _)⟩
  refine ⟨_, ?_, interior_good M EM hr TM⟩
  have hF : dist (leaves M) (leaves H) ≤ ε / 2 := by
    apply (ContinuousMap.dist_le (half_pos he).le).mpr
    intro z
    have key (t : I) : dist (M (z, t)) (H (z, (L (z, t)).2)) ≤ ε / 2 := by
      have he' : dist (L (z, t)) (z, (L (z, t)).2) < δ :=
        max_lt (hL _) (by simpa using hδ)
      exact (h he').le.trans (min_le_left _ _)
    apply (SemiKelley.dist_le_iff (half_pos he).le).mpr
    constructor
    · rintro _ ⟨t, -, rfl⟩
      exact ⟨_, mem_leaves H z _, key t⟩
    · rintro _ ⟨t, -, rfl⟩
      obtain ⟨u, rfl⟩ := sur z t
      exact ⟨_, mem_leaves M z u, (dist_comm _ _).trans_le (key u)⟩
  exact (dist_triangle_right (leaves M) F.val (leaves H)).trans_lt (by linarith)

private theorem generic : ∃ F : D, dist (leaves (.refl _)) F.val < 1 / 8 ∧
    ∀ ε > 0, ∃ r, r < ε ∧ F ∈ Good r := by
  have : IsClosed D := isClosed_closure
  have : CompleteSpace D := this.completeSpace_coe
  let F₀ : D := ⟨leaves (.refl _), subset_closure ⟨.refl _, fun _ ↦ rfl, rfl⟩⟩
  have : IsCompletelyPseudoMetrizableSpace D :=
    ⟨⟨inferInstance, rfl, this⟩⟩
  have : BaireSpace D := BaireSpace.of_completelyPseudoMetrizable
  have h := dense_iInter_of_isOpen
    (f := fun n : ℕ ↦ interior (Good (1 / (n + 1 : ℝ)))) (fun _ ↦ isOpen_interior)
    (fun n ↦ dense_good (by positivity))
  obtain ⟨F, hF, hf⟩ := Metric.mem_closure_iff.mp (h F₀) (1 / 8) (by norm_num)
  refine ⟨F, hf, fun ε he ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
  exact ⟨_, hn, interior_subset (mem_iInter.mp hF n)⟩

private theorem cover (F : D) (x : A) : ∃ z, x ∈ F.val z := by
  let S : Set (Family × Circle) := {p | x ∈ p.1 p.2}
  have hc : IsClosed S := NonemptyCompacts.isClosed_setOfPred_mem.preimage
    (continuous_const.prodMk (continuous_fst.eval continuous_snd))
  have h : F.val ∈ Prod.fst '' S := by
    apply closure_minimal _ (isClosedMap_fst_of_compactSpace _ hc) F.property
    rintro _ ⟨H, -, rfl⟩
    refine ⟨(leaves H, (H.symm x).1), ?_, rfl⟩
    simpa [S] using mem_leaves H (H.symm x).1 (H.symm x).2
  obtain ⟨⟨G, z⟩, hG, e⟩ := h
  change G = F.val at e
  subst G
  exact ⟨z, hG⟩

private theorem preconnected (F : D) (z : Circle) : IsPreconnected (F.val z : Set A) := by
  have hc : IsClosed {G : Family | G z ∈ SemiKelley.Continua A} :=
    SemiKelley.isClosed_continua.preimage (continuous_id.eval continuous_const)
  apply closure_minimal _ hc F.property
  rintro _ ⟨H, -, rfl⟩
  exact isPreconnected_univ.image (fun t ↦ H (z, t))
    (H.continuous.comp (continuous_const.prodMk continuous_id)).continuousOn

private theorem flip_cont : Continuous flip :=
  continuous_fst.inv.prodMk (unitInterval.continuous_symm.comp continuous_snd)

private theorem equivariant (F : D) (z : Circle) :
    flip '' (F.val z : Set A) = (F.val z⁻¹ : Set A) := by
  have hc : IsClosed {G : Family | (G z).map flip flip_cont = G z⁻¹} :=
    isClosed_eq (flip_cont.nonemptyCompacts_map.comp (continuous_id.eval continuous_const))
      (continuous_id.eval continuous_const)
  suffices h : (F.val z).map flip flip_cont = F.val z⁻¹ by
    exact congrArg (fun K : NonemptyCompacts A ↦ (K : Set A)) h
  apply closure_minimal _ hc F.property
  rintro _ ⟨H, E, rfl⟩
  change (leaves H z).map flip flip_cont = leaves H z⁻¹
  ext x
  constructor
  · rintro ⟨_, ⟨t, -, rfl⟩, rfl⟩
    rw [← E]
    exact mem_leaves H _ _
  · rintro ⟨t, -, rfl⟩
    exact ⟨_, mem_leaves H z (σ t), by rw [← E]; simp [flip]⟩

/-! ### Identifying the members of the projected family -/

private def Bent {X : Type} [MetricSpace X] (ε : ℝ) (g : X → I) : Prop :=
  ∀ a b, g a ≤ g b → ∃ u v, g a ≤ u ∧ u ≤ v ∧ v ≤ g b ∧
    (∀ w, g w = u → dist w b < ε) ∧ (∀ w, g w = v → dist w a < ε)

private theorem identify {Y : Type} [MetricSpace Y] {K : Set Y} (hk : IsCompact K)
    (hc : IsConnected K) (hn : K.Nontrivial)
    (hb : ∀ ε > 0, ∃ g : K → I, Continuous g ∧ Bent ε g) :
    Nonempty (K ≃ₜ PseudoArcConstruction.Space) := by
  have hch := RayChains.isChainableContinuum_of_maps hk hc hn (fun ε he ↦ by
    obtain ⟨g, hg, h⟩ := hb ε he
    let f : C(K, ℝ) := ⟨fun x ↦ (g x).val, continuous_subtypeVal.comp hg⟩
    obtain ⟨φ, hφ⟩ := f.exists_restrict_eq hk.isClosed
    refine ⟨φ, φ.continuous, fun x hx y hy e ↦ ?_⟩
    have eq (z : K) : φ z.val = (g z).val := DFunLike.congr_fun hφ z
    have e' : g ⟨x, hx⟩ = g ⟨y, hy⟩ :=
      Subtype.ext ((eq ⟨x, hx⟩).symm.trans (e.trans (eq ⟨y, hy⟩)))
    obtain ⟨u, v, h1, h2, h3, h4, -⟩ := h _ _ e'.le
    exact h4 _ (h1.antisymm ((h2.trans h3).trans e'.ge)))
  apply TierS.Op0088.bing _ hch
  refine PseudoCircleImage.hereditarilyIndecomposable_of_nested ?_ hch.1.1
  intro S T hS hSc hT hTc
  rintro ⟨c, hcS, hcT⟩
  by_contra! hcon
  obtain ⟨⟨a, ha, ha'⟩, ⟨b, hb', hb''⟩⟩ := hcon.imp not_subset.mp not_subset.mp
  obtain ⟨r, hr, h1⟩ := Metric.isOpen_iff.mp hT.isClosed.isOpen_compl a ha'
  obtain ⟨s, hs, h2⟩ := Metric.isOpen_iff.mp hS.isClosed.isOpen_compl b hb''
  obtain ⟨g, hg, h⟩ := hb _ (lt_min hr hs)
  have key {B C : Set K} {x y : K} (hx : x ∈ B) (hy : y ∈ C) (hB : IsPreconnected B)
      (hC : IsPreconnected C) (hcB : c ∈ B) (hcC : c ∈ C) (hxy : g x ≤ g y)
      (he : ball x (min r s) ⊆ Cᶜ) (hf : ball y (min r s) ⊆ Bᶜ) : False := by
    obtain ⟨u, v, hu, huv, hv, hd, hd'⟩ := h x y hxy
    rcases le_total u (g c) with huc | hcu
    · obtain ⟨w, hw, ew⟩ := hB.intermediate_value hx hcB hg.continuousOn
        (show u ∈ Icc _ _ from ⟨hu, huc⟩)
      exact hf (hd w ew) hw
    · obtain ⟨w, hw, ew⟩ := hC.intermediate_value hcC hy hg.continuousOn
        (show v ∈ Icc _ _ from ⟨hcu.trans huv, hv⟩)
      exact he (hd' w ew) hw
  have e := (ball_subset_ball (x := a) (min_le_left r s)).trans h1
  have f := (ball_subset_ball (x := b) (min_le_right r s)).trans h2
  exact (le_total (g a) (g b)).elim (fun h ↦ key ha hb' hSc hTc hcS hcT h e f)
    (fun h ↦ key hb' ha hTc hSc hcT hcS h f e)

private abbrev disk := {p : ℝ × ℝ // p.1 ^ 2 + p.2 ^ 2 ≤ 1}

private structure Folded (P : A → disk) : Prop where
  cont : Continuous P
  onto : Surjective P
  swap : ∀ x, P (flip x) = P x
  unique : ∀ x y, P x = P y → x = y ∨ flip x = y

private def Regular (F : D) := ∀ ε > 0, ∃ r, r < ε ∧ F ∈ Good r

variable {F : D} {P : A → disk}

private theorem unique (h : Regular F) {x : A} {z w : Circle}
    (hz : x ∈ F.val z) (hw : x ∈ F.val w) : z = w := by
  by_contra hn
  obtain ⟨r, hr, H, -, -, hH⟩ := h (dist z w / 2) (half_pos (dist_pos.mpr hn))
  linarith [(hH z x hz).1, (hH w x hw).1, dist_triangle_left z w (H.symm x).1]

private theorem flipped {x : A} {z : Circle} (hx : x ∈ F.val z) : flip x ∈ F.val z⁻¹ := by
  change flip x ∈ (F.val z⁻¹ : Set A)
  rw [← equivariant]
  exact mem_image_of_mem _ hx

private theorem descend {X Y Z : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] [TopologicalSpace Z] {p : X → Y}
    (hp : Continuous p) (hs : Surjective p) {f : X → Z} (hf : Continuous f)
    (he : ∀ x y, p x = p y → f x = f y) :
    ∃ g : Y → Z, Continuous g ∧ ∀ x, g (p x) = f x := by
  obtain ⟨s, hs'⟩ := hs.hasRightInverse
  let g := f ∘ s
  have e (x) : g (p x) = f x := he _ x (hs' (p x))
  refine ⟨g, (hp.isClosedMap.isQuotientMap hp hs).continuous_iff.mpr ?_, e⟩
  rwa [show g ∘ p = f from funext e]

open Classical in
private def height (z : Circle) (H : A ≃ₜ A) (x : A) : I :=
  if z = z⁻¹ then max (H.symm x).2 (σ (H.symm x).2) else (H.symm x).2

private theorem parameter (hf : Folded P) (h : Regular F) (z : Circle)
    (H : A ≃ₜ A) (hH : Equivariant H) :
    ∃ g : (P '' (F.val z : Set A)) → I, Continuous g ∧
      ∀ x : (F.val z : Set A), g ⟨P x, mem_image_of_mem _ x.property⟩ = height z H x := by
  let B := (F.val z : Set A)
  have : CompactSpace B := isCompact_iff_compactSpace.mp (F.val z).isCompact
  let p (x : B) : P '' B := ⟨P x, mem_image_of_mem _ x.property⟩
  have hp : Continuous p := (hf.cont.comp continuous_subtypeVal).subtype_mk _
  have hs : Surjective p := by
    rintro ⟨_, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩
  have hc : Continuous (height z H) := by
    unfold height
    by_cases e : z = z⁻¹
    · simp only [ite_eq_left e]
      exact (continuous_snd.comp H.symm.continuous).max
        (unitInterval.continuous_symm.comp (continuous_snd.comp H.symm.continuous))
    simp only [ite_eq_right e]
    exact continuous_snd.comp H.symm.continuous
  refine descend hp hs (hc.comp continuous_subtypeVal) ?_
  intro x y he
  rcases hf.unique x y (congrArg Subtype.val he) with hxy | hxy
  · exact congrArg (height z H) hxy
  have hz : z = z⁻¹ := unique h y.property (hxy ▸ flipped x.property)
  have ee : H.symm y = flip (H.symm x) := H.injective (by rw [hH, H.apply_symm_apply,
    H.apply_symm_apply, hxy])
  change height z H x = height z H y
  simp only [height, ite_eq_left hz, ee, flip, unitInterval.symm_symm]
  exact max_comm _ _

private theorem approx_height (hf : Folded P) (z : Circle) (H : A ≃ₜ A)
    (hH : Equivariant H) (x : A) :
    P (H (z, height z H x)) = P (H (z, (H.symm x).2)) := by
  unfold height
  split
  · next e =>
      rcases le_total (σ (H.symm x).2) (H.symm x).2 with h | h
      · rw [max_eq_left h]
      rw [max_eq_right h]
      have he : (z, σ (H.symm x).2) = flip (z, (H.symm x).2) := Prod.ext e rfl
      rw [he, hH, hf.swap]
  · rfl

private theorem bent (hf : Folded P) (h : Regular F) (z : Circle)
    (ε : ℝ) (he : 0 < ε) :
    ∃ g : (P '' (F.val z : Set A)) → I, Continuous g ∧ Bent ε g := by
  obtain ⟨δ, hd, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hf.cont) (ε / 3) (by positivity)
  obtain ⟨r, hr, H, E, T, hH⟩ := h δ hd
  obtain ⟨g, hg, hgp⟩ := parameter hf h z H E
  let γ (t) := P (H (z, t))
  have close (a : P '' (F.val z : Set A)) : dist (γ (g a)) a.val < ε / 3 := by
    obtain ⟨_, x, hx, rfl⟩ := a
    unfold γ
    rw [hgp ⟨x, hx⟩, approx_height hf z H E]
    exact hu ((hH z x hx).2.trans hr)
  have near (a b : P '' (F.val z : Set A)) (hh : dist (H (z, g a)) (H (z, g b)) < r) :
      dist a b < ε := by
    have hc : dist (γ (g a)) (γ (g b)) < ε / 3 := hu (hh.trans hr)
    rw [Subtype.dist_eq]
    linarith [close a, close b, dist_triangle_left a.val b.val (γ (g a)),
      dist_triangle (γ (g a)) (γ (g b)) b.val]
  refine ⟨g, hg, fun a b hab ↦ ?_⟩
  obtain ⟨x, y, hx, hxy, hy, h1, h2⟩ := T z _ _ hab
  exact ⟨x, y, hx, hxy, hy, fun w hw ↦ near w b (by rwa [hw]), fun w hw ↦ near w a (by rwa [hw])⟩

private theorem large (hf : Folded P) (h : dist (leaves (.refl _)) F.val < 1 / 8)
    (z : Circle) : (P '' (F.val z : Set A)).Nontrivial := by
  have key (t : I) : ∃ x ∈ F.val z, |t.val - x.2.val| < 1 / 8 := by
    have hn : dist (leaves (.refl _) z) (F.val z) < 1 / 8 :=
      (ContinuousMap.dist_apply_le_dist z).trans_lt h
    obtain ⟨x, hx, hd⟩ :=
      ((SemiKelley.dist_le_iff dist_nonneg).mp
        (le_refl (dist (leaves (.refl _) z) (F.val z)))).1 _ (mem_leaves _ z t)
    exact ⟨x, hx, (le_max_right _ _).trans_lt (hd.trans_lt hn)⟩
  obtain ⟨a, ha, ha'⟩ := key 0
  obtain ⟨b, hb, hb'⟩ := key ⟨1 / 2, by norm_num, by norm_num⟩
  change |0 - a.2.val| < 1 / 8 at ha'
  change |1 / 2 - b.2.val| < 1 / 8 at hb'
  rw [abs_lt] at ha' hb'
  refine ⟨_, mem_image_of_mem _ ha, _, mem_image_of_mem _ hb, fun e ↦ ?_⟩
  rcases hf.unique a b e with rfl | rfl
  · linarith
  · simp only [flip, unitInterval.coe_symm_eq] at hb'
    linarith

/-! ### The quotient map to the family of projected continua -/

private theorem conclude (hf : Folded P) :
    PearlTopologyProceedings1.PearlF43ContinuousDecompositionDiskPseudoArcs := by
  have : CompactSpace disk := hf.onto.compactSpace hf.cont
  obtain ⟨F, hF, h⟩ := generic
  let K (z : Circle) := (F.val z).map P hf.cont
  have hc : Continuous K := hf.cont.nonemptyCompacts_map.comp F.val.continuous
  have inv (z : Circle) : K z⁻¹ = K z := by
    apply NonemptyCompacts.ext
    change P '' (F.val z⁻¹ : Set A) = P '' (F.val z : Set A)
    rw [← equivariant, image_image]
    simp only [hf.swap]
  have one (a : disk) (b c : range K) (hb : a ∈ b.val) (hc : a ∈ c.val) : b = c := by
    apply Subtype.ext
    obtain ⟨z, hz⟩ := b.property
    obtain ⟨w, hw⟩ := c.property
    rw [← hz] at hb ⊢
    rw [← hw] at hc ⊢
    obtain ⟨x, hx, rfl⟩ := hb
    obtain ⟨y, hy, e⟩ := hc
    rcases hf.unique _ _ e.symm with rfl | rfl
    · rw [unique h hx hy]
    · rw [unique h hy (flipped hx), inv]
  have : CompactSpace (range K) := isCompact_iff_compactSpace.mp (isCompact_range hc)
  let S : Set (disk × range K) := {p | p.1 ∈ p.2.val}
  have cl : IsClosed S := NonemptyCompacts.isClosed_setOfPred_mem.preimage
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
  have : CompactSpace S := isCompact_iff_compactSpace.mp cl.isCompact
  let p (x : S) := x.val.1
  have sp : Surjective p := by
    intro a
    obtain ⟨x, rfl⟩ := hf.onto a
    obtain ⟨z, hz⟩ := cover F x
    exact ⟨⟨(P x, ⟨K z, mem_range_self _⟩), ⟨x, hz, rfl⟩⟩, rfl⟩
  have cp : Continuous p := continuous_fst.comp continuous_subtypeVal
  obtain ⟨q, hq, hq'⟩ := descend cp sp
    (show Continuous (fun x : S ↦ x.val.2) from continuous_snd.comp continuous_subtypeVal)
    (fun x y e ↦ one (p x) _ _ x.property (e.symm ▸ (show p y ∈ y.val.2.val from y.property)))
  have fib (b : range K) : q ⁻¹' {b} = (b.val : Set disk) := by
    ext a
    change q a = b ↔ a ∈ b.val
    constructor
    · obtain ⟨x, rfl⟩ := sp a
      rw [hq']
      exact fun e ↦ e ▸ (show p x ∈ x.val.2.val from x.property)
    · intro ha
      exact hq' ⟨(a, b), ha⟩
  refine ⟨range K, inferInstance, q, inferInstance, hq, ?_, hq.isClosedMap, ?_, ?_⟩
  · intro U hu
    have e : q '' U = Subtype.val ⁻¹' {B : NonemptyCompacts disk |
        ((B : Set disk) ∩ U).Nonempty} := by
      ext b
      change (∃ a ∈ U, q a = b) ↔ ((b.val : Set disk) ∩ U).Nonempty
      rw [← fib]
      exact ⟨fun ⟨a, ha, e⟩ ↦ ⟨a, e, ha⟩, fun ⟨a, e, ha⟩ ↦ ⟨a, ha, e⟩⟩
    rw [e]
    exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hu).preimage continuous_subtypeVal
  · intro b
    obtain ⟨a, ha⟩ := b.val.nonempty
    exact ⟨a, hq' ⟨(a, b), ha⟩⟩
  · intro b
    obtain ⟨z, hz⟩ := b.property
    rw [fib, ← hz]
    exact identify (K z).isCompact ⟨(K z).nonempty,
      (preconnected F z).image _ hf.cont.continuousOn⟩ (large hf hF z) (bent hf h z)

/-! ### Parametrisation of the disk

The orbits of the half-turn are the fibres of a parametrisation by ellipses.
The middle circle collapses onto a line segment. -/

private def level (t : I) : ℝ := 2 * t.val - 1

private theorem level_sigma (t : I) : level (σ t) = -level t := by
  simp only [level, unitInterval.coe_symm_eq]
  ring

private theorem level_inj : Injective level := by
  intro t u h
  apply Subtype.ext
  unfold level at h
  linarith

private theorem circle_sq (z : Circle) : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
  rw [sq, sq, ← Complex.normSq_apply, Circle.normSq_coe]

private def ellipse (p : A) : disk :=
  ⟨(((1 + |level p.2|) / 2) * (p.1 : ℂ).re, level p.2 * (p.1 : ℂ).im), by
    have ht : |level p.2| ≤ 1 := by
      rw [abs_le]
      unfold level
      constructor <;> linarith [p.2.property.1, p.2.property.2]
    have h1 : ((1 + |level p.2|) / 2) ^ 2 ≤ 1 := by nlinarith [abs_nonneg (level p.2)]
    have h2 : level p.2 ^ 2 ≤ 1 := by nlinarith [sq_abs (level p.2), abs_nonneg (level p.2)]
    dsimp only
    rw [mul_pow, mul_pow]
    refine le_trans ?_ (circle_sq p.1).le
    exact add_le_add (mul_le_of_le_one_left (sq_nonneg _) h1)
      (mul_le_of_le_one_left (sq_nonneg _) h2)⟩

private theorem ellipse_flip (x : A) : ellipse (flip x) = ellipse x := by
  apply Subtype.ext
  simp [ellipse, flip, level_sigma]

private theorem lower_impossible (x y : A) (h : ellipse x = ellipse y)
    (hl : |level x.2| < |level y.2|) : False := by
  have hx := congrArg (fun t : disk ↦ |t.val.1|) h
  have hy := congrArg (fun t : disk ↦ |t.val.2|) h
  simp only [ellipse, abs_mul, abs_of_nonneg (show 0 ≤ (1 + |level x.2|) / 2 by positivity),
    abs_of_nonneg (show 0 ≤ (1 + |level y.2|) / 2 by positivity)] at hx
  simp only [ellipse, abs_mul] at hy
  have aux (a b u v : ℝ) (ha : 0 ≤ a) (hb : a < b) (he : a * |u| = b * |v|) :
      v ^ 2 ≤ u ^ 2 ∧ (v ≠ 0 → v ^ 2 < u ^ 2) := by
    by_cases hv : v = 0
    · simp [hv, sq_nonneg]
    have hlt : |v| < |u| := by
      by_contra! hle
      exact (mul_lt_mul_of_pos_right hb (abs_pos.mpr hv)).not_ge
        (he ▸ mul_le_mul_of_nonneg_left hle ha)
    have hs : v ^ 2 < u ^ 2 := by
      simpa only [sq_abs] using pow_lt_pow_left₀ hlt (abs_nonneg _) (by decide : 2 ≠ 0)
    exact ⟨hs.le, fun _ ↦ hs⟩
  have h1 := aux _ _ _ _ (by positivity) (by linarith) hx
  have h2 := aux _ _ _ _ (abs_nonneg _) hl hy
  by_cases h3 : (y.1 : ℂ).re = 0
  · have h4 : (y.1 : ℂ).im ≠ 0 := by
      intro e
      have h5 := circle_sq y.1
      rw [h3, e] at h5
      norm_num at h5
    linarith [h1.1, h2.2 h4, circle_sq x.1, circle_sq y.1]
  linarith [h1.2 h3, h2.1, circle_sq x.1, circle_sq y.1]

private theorem same_level (x y : A) (h : ellipse x = ellipse y)
    (t : level x.2 = level y.2) : x = y ∨ flip x = y := by
  have hx := congrArg (fun t : disk ↦ t.val.1) h
  have hy := congrArg (fun t : disk ↦ t.val.2) h
  simp only [ellipse, t] at hx hy
  have re : (x.1 : ℂ).re = (y.1 : ℂ).re := mul_left_cancel₀ (by positivity) hx
  have im : (x.1 : ℂ).im ^ 2 = (y.1 : ℂ).im ^ 2 := by
    have h1 := circle_sq x.1
    rw [re] at h1
    linarith [circle_sq y.1]
  by_cases e : (x.1 : ℂ).im = (y.1 : ℂ).im
  · exact .inl (Prod.ext (Circle.ext (Complex.ext re e)) (level_inj t))
  have hz : level y.2 = 0 := by
    by_contra hn
    exact e (mul_left_cancel₀ hn hy)
  have hi := (sq_eq_sq_iff_eq_or_eq_neg.mp im).resolve_left e
  right
  apply Prod.ext
  · apply Circle.ext
    simp only [flip, Circle.coe_inv_eq_conj]
    exact Complex.ext re (by rw [Complex.conj_im, hi, neg_neg])
  · apply level_inj
    simp only [flip, level_sigma, t, hz, neg_zero]

private theorem ellipse_unique (x y : A) (h : ellipse x = ellipse y) :
    x = y ∨ flip x = y := by
  have he : |level x.2| = |level y.2| :=
    le_antisymm (not_lt.mp (lower_impossible y x h.symm)) (not_lt.mp (lower_impossible x y h))
  rcases abs_eq_abs.mp he with t | t
  · exact same_level x y h t
  have hh : level (flip x).2 = level y.2 := by simp [flip, level_sigma, t]
  rcases same_level (flip x) y ((ellipse_flip x).trans h) hh with h1 | h1
  · exact .inr h1
  · left
    simpa [flip] using h1

private theorem ellipse_surj : Surjective ellipse := by
  rintro ⟨⟨x, y⟩, hp⟩
  change x ^ 2 + y ^ 2 ≤ 1 at hp
  let a := max 0 (2 * |x| - 1)
  have ha : 0 ≤ a := le_max_left _ _
  have ha' : a ≤ 1 := by
    have hx : |x| ≤ 1 := by nlinarith [sq_abs x, sq_nonneg y]
    exact max_le zero_le_one (by linarith)
  let f (s : ℝ) := 2 * x / (1 + s)
  let g (s : ℝ) := s * Real.sqrt (1 - f s ^ 2)
  have eg : g a = 0 := by
    by_cases h : 2 * |x| - 1 ≤ 0
    · simp [g, a, max_eq_left h]
    have e : f a ^ 2 = 1 := by
      have hn : 1 + a ≠ 0 := by linarith
      rw [show f a = 2 * x / (1 + a) by rfl, div_pow, div_eq_iff (pow_ne_zero _ hn)]
      unfold a
      rw [max_eq_right (by linarith : 0 ≤ 2 * |x| - 1)]
      nlinarith [sq_abs x]
    simp [g, e]
  have hg : |y| ≤ g 1 := by
    have e : f 1 = x := by unfold f; ring
    simp only [g, e, one_mul]
    exact Real.le_sqrt_of_sq_le (by nlinarith [sq_abs y])
  have cg : ContinuousOn g (Icc a 1) := by
    have cf : ContinuousOn f (Icc a 1) :=
      continuousOn_const.div (continuousOn_const.add continuousOn_id)
        (fun s hs ↦ by change 1 + s ≠ 0; linarith [hs.1])
    exact continuousOn_id.mul (continuousOn_const.sub (cf.pow 2)).sqrt
  obtain ⟨s, hs, h⟩ := intermediate_value_Icc ha' cg
    (show |y| ∈ Icc (g a) (g 1) from ⟨eg.trans_le (abs_nonneg _), hg⟩)
  have hs0 := ha.trans hs.1
  have hs1 : 0 < 1 + s := by linarith
  have hfx : |f s| ≤ 1 := by
    unfold f
    rw [abs_div, abs_of_pos hs1, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    exact (div_le_one hs1).mpr (by linarith [(le_max_right 0 (2 * |x| - 1)).trans hs.1])
  have hfs : 0 ≤ 1 - f s ^ 2 := by nlinarith [sq_abs (f s), abs_nonneg (f s)]
  let z : Circle := ⟨⟨f s, Real.sqrt (1 - f s ^ 2)⟩, by
    change (⟨f s, Real.sqrt (1 - f s ^ 2)⟩ : ℂ) ∈ Metric.sphere 0 1
    rw [mem_sphere_zero_iff_norm, Complex.norm_def, Complex.normSq_mk, ← sq, ← sq,
      Real.sq_sqrt hfs, add_sub_cancel, Real.sqrt_one]⟩
  let t : I := ⟨(s + 1) / 2, by linarith, by linarith [hs.2]⟩
  have ht : level t = s := by dsimp [t, level]; ring
  have h1 : (1 + s) / 2 * f s = x := by unfold f; field_simp
  change s * Real.sqrt (1 - f s ^ 2) = |y| at h
  rcases le_total 0 y with hy | hy
  · refine ⟨(z, t), Subtype.ext (Prod.ext ?_ ?_)⟩
    · change (1 + |level t|) / 2 * f s = x
      rwa [ht, abs_of_nonneg hs0]
    · change level t * Real.sqrt (1 - f s ^ 2) = y
      rw [ht, h, abs_of_nonneg hy]
  · refine ⟨(z, σ t), Subtype.ext (Prod.ext ?_ ?_)⟩
    · change (1 + |level (σ t)|) / 2 * f s = x
      rwa [level_sigma, ht, abs_neg, abs_of_nonneg hs0]
    · change level (σ t) * Real.sqrt (1 - f s ^ 2) = y
      rw [level_sigma, ht, neg_mul, h, abs_of_nonpos hy, neg_neg]

/-- The closed planar disk admits a continuous decomposition into pseudo-arcs. -/
public theorem proved :
    PearlTopologyProceedings1.PearlF43ContinuousDecompositionDiskPseudoArcs := by
  refine conclude (P := ellipse) ⟨?_, ellipse_surj, ellipse_flip, ellipse_unique⟩
  unfold ellipse level
  fun_prop

end

end TopologyByExample.OpenProblems.Resolved.TbeOp0714
