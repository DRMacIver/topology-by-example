/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Forward

/-!
# Recovering a cone point from a subcontinuum

At positive radius, height and phase give a continuous inverse to the parametrization. At the
cone vertex, compactness makes this inverse continuous after identification of the entire
bottom of the cylinder.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.OpenProblems
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.Winding
noncomputable section

/-- The largest common backward shift possible before hitting the ray endpoint.
The variable z is the observed geometric height, r is the cone radius. -/
def backShift (z r : ℝ) := (max z r)⁻¹ - 1
/-- The geometric height recovered by undoing the forward displacement, computed from the observed
height and cone radius. -/
def backH (z r : ℝ) := z / (1 - z * backShift z r)

theorem backShift_nn {z r : ℝ} (hz : z ≤ 1) (hr : r ≤ 1) (hp : 0 < r) : 0 ≤ backShift z r :=
  sub_nonneg.mpr ((one_le_inv₀ (hp.trans_le (le_max_right ..))).mpr (max_le hz hr))
theorem back_den {z r : ℝ} (hz : 0 ≤ z) (hp : 0 < r) :
    0 < 1 - z * backShift z r ∧ z ≤ 1 - z * backShift z r := by
  have hm : 0 < max z r := hp.trans_le (le_max_right ..)
  have hh : z * (max z r)⁻¹ ≤ 1 := by
    rw [← div_eq_mul_inv, div_le_one hm]
    exact le_max_left ..
  unfold backShift
  by_cases h : z = 0
  · simp [h]
  · constructor <;> nlinarith [lt_of_le_of_ne hz (Ne.symm h)]
theorem backH_mem {z r : ℝ} (hz : 0 ≤ z) (hp : 0 < r) : backH z r ∈ unitInterval :=
  ⟨div_nonneg hz (back_den hz hp).1.le, (div_le_one (back_den hz hp).1).mpr (back_den hz hp).2⟩

/-- Recover a spiral point from a nonzero cone radius, a height, and the
oriented start of its projected circle arc. -/
def backPoint (r : unitInterval) (hr : r ≠ 0) (z : ℝ) (hz : z ∈ unitInterval)
    (a : Phase) (ha : 0 < z → a = ((z⁻¹ - 1 : ℝ) : Phase)) : S := by
  have hp : 0 < (r : ℝ) := lt_of_le_of_ne r.property.1 (fun h => hr (Subtype.ext h.symm))
  refine ⟨(⟨_, backH_mem hz.1 hp⟩, a - ((backShift z r : ℝ) : Phase)), ?_⟩
  by_cases h0 : z = 0
  · exact Or.inl (by simp [backH, h0])
  · right
    rw [ha (lt_of_le_of_ne hz.1 (Ne.symm h0)), ← AddCircle.coe_sub]
    apply congrArg ((↑) : ℝ → Phase)
    change z⁻¹ - 1 - backShift z r = (z / (1 - z * backShift z r))⁻¹ - 1
    rw [inv_div]; field_simp [h0]; ring

variable {B : Type} [TopologicalSpace B]
/-- The underlying point of the compactified winding ray reconstructed from the radius, maximal
height, and initial angle where the radius is nonzero. -/
def recovered (R : B → unitInterval) (Z : B → ℝ) (hZ : ∀ b, Z b ∈ unitInterval)
    (A : {b : B // R b ≠ 0} → Phase)
    (hA : ∀ b, 0 < Z b.val → A b = (((Z b.val)⁻¹ - 1 : ℝ) : Phase)) (b : {b : B // R b ≠ 0}) : S :=
  backPoint (R b.val) b.property (Z b.val) (hZ b.val) (A b) (hA b)

theorem recovered_cont (R : B → unitInterval) (cR : Continuous R) (Z : B → ℝ)
    (cZ : Continuous Z) (hZ : ∀ b, Z b ∈ unitInterval) (A : {b : B // R b ≠ 0} → Phase)
    (cA : Continuous A) (hA : ∀ b, 0 < Z b.val → A b = (((Z b.val)⁻¹ - 1 : ℝ) : Phase)) :
    Continuous (recovered R Z hZ A hA) := by
  let D := {b : B // R b ≠ 0}
  have cr : Continuous (fun b : D => (R b.val : ℝ)) :=
      continuous_subtypeVal.comp (cR.comp continuous_subtypeVal)
  have cz : Continuous (fun b : D => Z b.val) := cZ.comp continuous_subtypeVal
  have hp (b : D) : 0 < (R b.val : ℝ) :=
    lt_of_le_of_ne (R b.val).property.1 (fun h => b.property (Subtype.ext h.symm))
  have cshift : Continuous (fun b : D => backShift (Z b.val) (R b.val)) :=
    ((cz.max cr).inv₀ (fun b => (lt_of_lt_of_le (hp b) (le_max_right ..)).ne')).sub continuous_const
  apply Continuous.subtype_mk
  apply Continuous.prodMk
  · apply Continuous.subtype_mk
    exact cz.div (continuous_const.sub (cz.mul cshift))
        (fun b => (back_den (hZ b.val).1 (hp b)).1.ne')
  · exact cA.sub ((AddCircle.continuous_mk' _).comp cshift)

theorem backPoint_after (x : S) {r : unitInterval} (hr : r ≠ 0) (z : ℝ)
    (hz : z ∈ unitInterval) (a : Phase) (ha : 0 < z → a = ((z⁻¹ - 1 : ℝ) : Phase))
    (hheight : z = H x / (1 + ((r : ℝ)⁻¹ - 1) * H x))
    (hang : a = θ x + ((((r : ℝ)⁻¹ - 1) : ℝ) : Phase)) : backPoint r hr z hz a ha = x := by
  have hp : 0 < (r : ℝ) := lt_of_le_of_ne r.property.1 (fun hh => hr (Subtype.ext hh.symm))
  have h0 : 0 ≤ H x := x.val.1.property.1
  have h1 : H x ≤ 1 := x.val.1.property.2
  have hk : 0 ≤ (r : ℝ)⁻¹ - 1 := sub_nonneg.mpr ((one_le_inv₀ hp).mpr r.property.2)
  let k := (r : ℝ)⁻¹ - 1
  have hpos : 0 < 1 + k * H x := by dsimp [k]; positivity
  have heq : (r : ℝ) * ((r : ℝ)⁻¹ * H x) = H x := by field_simp
  have hzr : z ≤ r := by
    rw [hheight]; apply (div_le_iff₀ hpos).mpr
    nlinarith [mul_nonneg hp.le (sub_nonneg.mpr h1)]
  have shift : backShift z r = k := by rw [backShift, max_eq_right hzr]
  apply coords_inj
  apply Prod.ext
  · change z / (1 - z * backShift z r) = H x
    have hh := (div_eq_iff hpos.ne').mp hheight.symm
    apply (div_eq_iff (back_den hz.1 hp).1.ne').mpr
    rw [shift]
    nlinarith
  · change a - ((backShift z r : ℝ) : Phase) = θ x
    rw [shift, hang]
    exact add_sub_cancel_right ..

/-- Any continuous map from the cylinder constant on its bottom descends to a
continuous map on arbitrary data (R, Z, A), since S is compact. -/
def reverse {Y : Type} (π : S × unitInterval → Y)
    (R : B → unitInterval) (Z : B → ℝ) (hZ : ∀ b, Z b ∈ unitInterval)
    (A : {b : B // R b ≠ 0} → Phase)
    (hA : ∀ b, 0 < Z b.val → A b = (((Z b.val)⁻¹ - 1 : ℝ) : Phase)) (b : B) : Y :=
  if h : R b = 0 then π (pole, 0) else π (recovered R Z hZ A hA ⟨b, h⟩, R b)

theorem reverse_cont {Y : Type} [TopologicalSpace Y] (π : S × unitInterval → Y)
    (cπ : Continuous π) (apex : ∀ x, π (x, 0) = π (pole, 0))
    (R : B → unitInterval) (cR : Continuous R) (Z : B → ℝ) (cZ : Continuous Z)
    (hZ : ∀ b, Z b ∈ unitInterval) (A : {b : B // R b ≠ 0} → Phase)
    (cA : Continuous A) (hA : ∀ b, 0 < Z b.val → A b = (((Z b.val)⁻¹ - 1 : ℝ) : Phase)) :
    Continuous (reverse π R Z hZ A hA) := by
  rw [continuous_iff_continuousAt]
  intro b
  by_cases hb : R b = 0
  · rw [ContinuousAt, tendsto_nhds]
    intro U ho hu
    change reverse π R Z hZ A hA b ∈ U at hu
    rw [reverse, dite_eq_left hb] at hu
    let E := Prod.snd '' (π ⁻¹' Uᶜ)
    have he : IsOpen Eᶜ :=
        (isClosedMap_snd_of_compactSpace _ (ho.isClosed_compl.preimage cπ)).isOpen_compl
    have hgood : (0 : unitInterval) ∈ Eᶜ := by
      rintro ⟨⟨x, s⟩, hx, hs⟩
      change s = 0 at hs
      subst s
      exact hx (apex x ▸ hu)
    have hn := cR.continuousAt.preimage_mem_nhds (he.mem_nhds (hb ▸ hgood))
    filter_upwards [hn] with w hw
    change reverse π R Z hZ A hA w ∈ U
    by_cases hh : R w = 0
    · simpa only [reverse, dite_eq_left hh] using hu
    · rw [reverse, dite_eq_right hh]
      by_contra hh'
      exact hw ⟨(_, R w), hh', rfl⟩
  · let D := {b | R b ≠ 0}
    have hy : ContinuousOn (reverse π R Z hZ A hA) D := by
      apply continuousOn_iff_continuous_domRestrict.mpr
      exact (cπ.comp ((recovered_cont R cR Z cZ hZ A cA hA).prodMk
          (cR.comp continuous_subtypeVal))).congr
        (fun p => by
            change _ = reverse π R Z hZ A hA p.val; rw [reverse, dite_eq_right p.property]; rfl)
    exact hy.continuousAt ((isClosed_singleton.isOpen_compl.preimage cR).mem_nhds hb)

/-- Three coordinates on a larger space suffice to retract it onto a copy of
the cone and transfer the explicitly fixed-point-free map. -/
theorem not_fpp_from_coordinates [T2Space B] (j : S × unitInterval → B) (cj : Continuous j)
    (ker : ∀ p q, j p = j q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0))
    (R : B → unitInterval) (cR : Continuous R) (Z : B → ℝ) (cZ : Continuous Z)
    (hZ : ∀ b, Z b ∈ unitInterval) (A : {b : B // R b ≠ 0} → Phase)
    (cA : Continuous A) (hA : ∀ b, 0 < Z b.val → A b = (((Z b.val)⁻¹ - 1 : ℝ) : Phase))
    (radial : ∀ p, R (j p) = p.2)
    (height : ∀ p : S × unitInterval, p.2 ≠ 0 →
      Z (j p) = H p.1 / (1 + ((p.2 : ℝ)⁻¹ - 1) * H p.1))
    (angle : ∀ (p : S × unitInterval) (h : R (j p) ≠ 0),
      A ⟨j p, h⟩ = θ p.1 + ((((p.2 : ℝ)⁻¹ - 1) : ℝ) : Phase)) : ¬ HasFixedPointProperty B := by
  let π : S × unitInterval → range j := Set.rangeFactorization j
  have cπ : Continuous π := cj.subtype_mk _
  have kπ (p q) : π p = π q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) :=
    Subtype.ext_iff.trans (ker p q)
  have apex (x) : π (x, 0) = π (pole, 0) := (kπ ..).mpr (Or.inr ⟨rfl, rfl⟩)
  let f := reverse π R Z hZ A hA
  have cf : Continuous f := reverse_cont π cπ apex R cR Z cZ hZ A cA hA
  have hf (p : S × unitInterval) : f (j p) = π p := by
    by_cases hr : R (j p) = 0
    · change reverse _ _ _ _ _ _ _ = _
      rw [reverse, dite_eq_left hr]
      exact (kπ ..).mpr (Or.inr ⟨rfl, (radial p).symm.trans hr⟩)
    · have hp : p.2 ≠ 0 := fun he => hr ((radial p).trans he)
      have hrec : recovered R Z hZ A hA ⟨j p, hr⟩ = p.1 := by
        apply backPoint_after p.1
        · rw [radial]; exact height p hp
        · rw [radial]; exact angle p hr
      change reverse _ _ _ _ _ _ _ = _
      rw [reverse, dite_eq_right hr, hrec, radial]
  have hr (y : range j) : f y.val = y := by
    obtain ⟨y, ⟨p, rfl⟩⟩ := y
    exact hf p
  intro HB
  apply concrete_cone_not_fpp π (.of_surjective_continuous Set.rangeFactorization_surjective cπ) kπ
  intro g cg
  obtain ⟨x, hx⟩ := HB (Subtype.val ∘ g ∘ f) (continuous_subtypeVal.comp (cg.comp cf))
  refine ⟨f x, (hr (g (f x))).symm.trans (congrArg f hx)⟩
end
end TopologyByExample.OpenProblems.Solutions.Knaster54.Winding
