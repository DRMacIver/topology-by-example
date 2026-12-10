/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.ConeFixedFree
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# A winding ray with a circular remainder

The spiral is parametrized by height and phase. Translation along its ray clips at the finite
endpoint and extends by rotation on the limiting circle. The induced cone map has no fixed
point.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.OpenProblems
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.Winding
noncomputable section
/-- The additive circle of angles measured in radians. -/
abbrev Phase := AddCircle (2 * Real.pi)
/-- The winding ray together with its limiting circle at height zero. -/
def support : Set (unitInterval × Phase) :=
  {p | (p.1 : ℝ) = 0 ∨ p.2 = ((((p.1 : ℝ)⁻¹ - 1 : ℝ)) : Phase)}
/-- The subspace of the cylinder formed by the winding ray and its limiting circle. -/
abbrev S := ↥support
/-- The height coordinate of a point of the compactified winding ray. -/
def H (x : S) : ℝ := x.val.1
/-- The angular coordinate of a point of the compactified winding ray, measured in radians. -/
def θ (x : S) : Phase := x.val.2
theorem Hc : Continuous H := continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
theorem θc : Continuous θ := continuous_snd.comp continuous_subtypeVal
/-- The height of the winding ray at time `t`, given by the reciprocal of one plus the time. -/
def atHeight (t : ℝ) := (1 + t)⁻¹
/-- The point on the winding ray at nonnegative time `t`, with angular coordinate `t` radians.
-/
def ray (t : ℝ) (ht : 0 ≤ t) : S :=
  ⟨(⟨atHeight t, by
      constructor
      · exact inv_nonneg.mpr (by linarith)
      · exact inv_le_one_of_one_le₀ (by linarith)⟩, (t : Phase)),
    Or.inr (by change (t : Phase) = (( (1 + t)⁻¹⁻¹ - 1 : ℝ) : Phase); simp)⟩
/-- The point with angle `a` on the limiting circle at height zero. -/
def edge (a : Phase) : S := ⟨(0, a), Or.inl rfl⟩
/-- The finite endpoint of the winding ray, at time zero and height one. -/
def pole : S := ray 0 le_rfl
theorem casesS (x : S) : (∃ a, x = edge a) ∨ ∃ (t : ℝ) (ht : 0 ≤ t), x = ray t ht := by
  rcases x.property with h|h
  · exact Or.inl ⟨x.val.2, Subtype.ext (Prod.ext (Subtype.ext h) rfl)⟩
  · by_cases h0 : H x = 0
    · exact Or.inl ⟨x.val.2, Subtype.ext (Prod.ext (Subtype.ext h0) rfl)⟩
    have hp : 0 < H x := lt_of_le_of_ne x.val.1.property.1 (Ne.symm h0)
    have h1 : H x ≤ 1 := x.val.1.property.2
    let t := (H x)⁻¹ - 1
    have ht : 0 ≤ t := sub_nonneg.mpr ((one_le_inv₀ hp).mpr h1)
    exact Or.inr ⟨t, ht, Subtype.ext (Prod.ext (Subtype.ext (by
      change H x = (1 + ((H x)⁻¹ - 1))⁻¹
      rw [show 1 + ((H x)⁻¹ - 1) = (H x)⁻¹ by ring, inv_inv])) h)⟩

/-- The ray time truncated at one, extended by the value one on the limiting circle. -/
def cap (x : S) := (max (H x) (1 / 2))⁻¹ - 1
theorem cap_cont : Continuous cap :=
  ((Hc.max continuous_const).inv₀
      (fun _ => ne_of_gt (lt_of_lt_of_le (by norm_num) (le_max_right ..)))).sub continuous_const
theorem cap_ray (t : ℝ) (ht : 0 ≤ t) : cap (ray t ht) = min t 1 := by
  change (max (1 + t)⁻¹ (1 / 2))⁻¹ -1 = min t 1
  have hp : 0 < 1 + t := by linarith
  by_cases h : t ≤ 1
  · rw [min_eq_left h,
      max_eq_left (by rw [one_div, inv_le_inv₀ (by norm_num) hp]; linarith), inv_inv]
    ring
  · rw [min_eq_right (le_of_not_ge h),
      max_eq_right (by rw [one_div, inv_le_inv₀ hp (by norm_num)]; linarith)]
    norm_num
theorem cap_edge (a : Phase) : cap (edge a) = 1 := by norm_num [cap, H, edge]
theorem cap_nn (x : S) : 0 ≤ cap x := by
  rcases casesS x with ⟨a, rfl⟩|⟨t, ht, rfl⟩
  · rw [cap_edge]; norm_num
  · rw [cap_ray]; exact le_min ht zero_le_one

/-- A weight that decreases linearly from one at the endpoint to zero at ray time one quarter
and vanishes thereafter. -/
def skirt (x : S) : unitInterval :=
  ⟨max 0 (1 - 4 * cap x), le_max_left .., max_le zero_le_one (by linarith [cap_nn x])⟩
theorem skirt_cont : Continuous skirt := (continuous_const.max (continuous_const.sub
  (continuous_const.mul cap_cont))).subtype_mk _
theorem skirt_pole : skirt pole = 1 := by
  apply Subtype.ext
  change max 0 (1 - 4 * cap (ray 0 _)) = 1
  rw [cap_ray]; norm_num

/-- The displacement by the cone radius minus two thirds, clipped to prevent translation past
the finite endpoint. -/
def δ (p : S × unitInterval) : ℝ := max ((p.2 : ℝ) - 2 / 3) (-cap p.1)
theorem δc : Continuous δ :=
  ((continuous_subtypeVal.comp continuous_snd).sub continuous_const).max
      (cap_cont.comp continuous_fst).neg
theorem δ_ray (t : ℝ) (ht : 0 ≤ t) (h : unitInterval) :
    δ (ray t ht, h) = max ((h : ℝ) - 2 / 3) (-t) := by
  change max _ (-cap (ray t ht)) = _
  rw [cap_ray]
  change max ((h : ℝ) - 2 / 3) _ = _
  rcases le_total t 1 with he|he
  · rw [min_eq_left he]
  · rw [min_eq_right he,
      max_eq_left (by linarith [h.property.1]), max_eq_left (by linarith [h.property.1])]
theorem δ_edge (a : Phase) (h : unitInterval) : δ (edge a, h) = (h : ℝ) - 2 / 3 := by
  change max _ (-cap (edge a)) = _
  rw [cap_edge, max_eq_left (by linarith [h.property.1])]
/-- The geometric height after translating a point by the displacement `δ`. -/
def shiftH (p : S × unitInterval) := H p.1 / (1 + H p.1 * δ p)
theorem denom_pos (p : S × unitInterval) : 0 < 1 + H p.1 * δ p := by
  have hb : -(2 / 3 : ℝ) ≤ δ p :=
      le_trans (by linarith [p.2.property.1] : -(2 / 3 : ℝ) ≤ (p.2 : ℝ) - 2 / 3) (le_max_left ..)
  have h0 : 0 ≤ H p.1 := p.1.val.1.property.1
  have h1 : H p.1 ≤ 1 := p.1.val.1.property.2
  nlinarith [mul_nonneg h0 (sub_nonneg.mpr hb)]
theorem shiftHc : Continuous shiftH :=
  (Hc.comp continuous_fst).div (continuous_const.add ((Hc.comp continuous_fst).mul δc))
    (fun _ => (denom_pos _).ne')

/-- The height and phase coordinates after applying the clipped translation. -/
def shifted (p : S × unitInterval) : ℝ × Phase :=
  (shiftH p, θ p.1 + (δ p : Phase))
theorem shiftedc : Continuous shifted := shiftHc.prodMk
  ((θc.comp continuous_fst).add ((AddCircle.continuous_mk' _).comp δc))
/-- The height and phase of a point, viewed as a pair in the ambient cylinder coordinates. -/
def coords (x : S) : ℝ × Phase := (H x, θ x)
theorem coords_inj : Function.Injective coords := by
  intro x y h
  exact Subtype.ext (Prod.ext (Subtype.ext (congrArg Prod.fst h))
      (congrArg (Prod.snd : ℝ × Phase → _) h))
theorem shifted_edge (a : Phase) (h : unitInterval) :
    shifted (edge a, h) = coords (edge (a + (((h : ℝ) - 2 / 3 : ℝ) : Phase))) := by
  change (0 / (1 + 0 * δ _), a + (δ _ : Phase)) = _
  rw [δ_edge]; simp [coords, H, θ, edge]
theorem shifted_ray (t : ℝ) (ht : 0 ≤ t) (h : unitInterval) :
    ∃ (u : ℝ) (hu : 0 ≤ u), u = max 0 (t + (h : ℝ) - 2 / 3) ∧
        shifted (ray t ht, h) = coords (ray u hu) := by
  let v := δ (ray t ht, h)
  have hv : v = max ((h : ℝ) - 2 / 3) (-t) := δ_ray t ht h
  have hu : 0 ≤ t + v := by rw [hv]; linarith [le_max_right ((h : ℝ) - 2 / 3) (-t)]
  refine ⟨t + v, hu, ?_, Prod.ext ?_ ?_⟩
  · rw [hv, add_max, max_comm]; congr 1 <;> ring
  · change (1 + t)⁻¹ / (1 + (1 + t)⁻¹ * v) = (1 + (t + v))⁻¹
    have h1 : 1 + t ≠ 0 := by linarith
    have h2 : 1 + (t + v) ≠ 0 := by linarith
    have h3 : 1 + (1 + t)⁻¹ * v ≠ 0 := (denom_pos (ray t ht, h)).ne'
    rw [← add_assoc] at h2 ⊢
    field_simp [h1, h2]
  · rfl

theorem shifted_exists (p : S × unitInterval) : ∃ x : S, shifted p = coords x := by
  obtain ⟨x, h⟩ := p
  rcases casesS x with ⟨a, rfl⟩|⟨t, ht, rfl⟩
  · exact ⟨_, shifted_edge a h⟩
  · obtain ⟨u, hu, _, hh⟩ := shifted_ray t ht h
    exact ⟨_, hh⟩
/-- The point of the compactified winding ray determined by the translated height and phase. -/
def transl (p : S × unitInterval) := (shifted_exists p).choose
theorem coords_transl (p : S × unitInterval) : coords (transl p) = shifted p :=
    (shifted_exists p).choose_spec.symm
theorem transl_cont : Continuous transl := by
  apply Continuous.subtype_mk
  apply Continuous.prodMk
  · apply Continuous.subtype_mk
    exact shiftedc.fst.congr (fun p => (congrArg Prod.fst (coords_transl p)).symm)
  · exact shiftedc.snd.congr (fun p => (congrArg Prod.snd (coords_transl p)).symm)


theorem seam (p : S × unitInterval) (h : (p.2 : ℝ) = 1 / 3) (hw : 0 < (skirt p.1 : ℝ)) :
    transl p = pole := by
  obtain ⟨x, s⟩ := p
  rcases casesS x with ⟨a, rfl⟩|⟨t, ht, rfl⟩
  · change 0 < max 0 (1 - 4 * cap (edge a)) at hw
    rw [cap_edge] at hw
    norm_num at hw
  · change 0 < max 0 (1 - 4 * cap (ray t ht)) at hw
    rw [cap_ray, lt_max_iff] at hw
    have hm : min t 1 < 1 / 4 := by linarith [hw.resolve_left (lt_irrefl _)]
    have ht' : t < 1 / 4 := (min_lt_iff.mp hm).resolve_right (by norm_num)
    obtain ⟨v, hv, he, he'⟩ := shifted_ray t ht s
    change (s : ℝ) = 1 / 3 at h
    have hv0 : v = 0 := he.trans (max_eq_left (by linarith))
    clear he
    subst v
    exact coords_inj ((coords_transl _).trans he')

theorem ray_inj {t v : ℝ} (ht : 0 ≤ t) (hv : 0 ≤ v) (he : ray t ht = ray v hv) : t = v := by
  have h := congrArg H he
  change (1 + t)⁻¹ = (1 + v)⁻¹ at h
  exact add_left_cancel (inv_inj.mp h)

theorem shift_fix (p : S × unitInterval) (h : 1 / 3 < (p.2 : ℝ)) (hne : (p.2 : ℝ) ≠ 2 / 3)
    (hf : transl p = p.1) : p.1 = pole ∧ (p.2 : ℝ) < 2 / 3 := by
  obtain ⟨x, s⟩ := p
  change (s : ℝ) ≠ 2 / 3 at hne
  change 1 / 3 < (s : ℝ) at h
  rcases casesS x with ⟨a, rfl⟩|⟨t, ht, rfl⟩
  · have e := (coords_transl (edge a, s)).trans (shifted_edge a s)
    rw [hf] at e
    have ee := congrArg Prod.snd e
    change a = a + ((((s : ℝ) - 2 / 3) : ℝ) : Phase) at ee
    have hz : ((((s : ℝ) - 2 / 3) : ℝ) : Phase) = ((0 : ℝ) : Phase) :=
      add_left_cancel (ee.symm.trans (add_zero a).symm)
    let _ : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
    have hp : 3 < Real.pi := Real.pi_gt_three
    have b1 : (s : ℝ) - 2 / 3 ∈ Ico (-1 : ℝ) (-1 + 2 * Real.pi) := by
        constructor <;> linarith [s.property.2]
    have b0 : (0 : ℝ) ∈ Ico (-1 : ℝ) (-1 + 2 * Real.pi) := by constructor <;> linarith
    exact False.elim (hne (by linarith [(AddCircle.coe_eq_coe_iff_of_mem_Ico b1 b0).mp hz]))
  · obtain ⟨v, hv, he, he'⟩ := shifted_ray t ht s
    have heq := coords_inj ((coords_transl _).trans he')
    rw [hf] at heq
    have htv := ray_inj ht hv heq
    change ray t ht = pole ∧ (s : ℝ) < 2 / 3
    rcases le_total (t + (s : ℝ) - 2 / 3) 0 with hh|hh
    · rw [max_eq_left hh] at he
      have ht0 := htv.trans he
      clear htv he
      subst t
      exact ⟨rfl, lt_of_le_of_ne (by linarith) hne⟩
    · rw [max_eq_right hh] at he
      exact False.elim (hne (by linarith))

/-- Every realization of the cone over this circle with a winding ray has a
continuous fixed-point-free self-map. -/
theorem concrete_cone_not_fpp {Y : Type} [TopologicalSpace Y] (π : S × unitInterval → Y)
    (hq : IsQuotientMap π) (hker : ∀ p q, π p = π q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0)) :
    ¬ HasFixedPointProperty Y :=
  not_fpp_cone π hq hker pole skirt skirt_cont skirt_pole transl transl_cont seam shift_fix
end
end TopologyByExample.OpenProblems.Solutions.Knaster54.Winding
