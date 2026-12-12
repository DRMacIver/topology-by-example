/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.TwoComponents

/-!
# A square with a winding ray

The core lies at height zero and the ray has height decreasing to zero. The sine-curve
obstruction separates their path components, and the square has the fixed-point property by
Brouwer’s theorem.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
noncomputable section

/-! ### The ambient cube and the spiral -/

/-- The closed unit square, with its two coordinates indexed by `Fin 2`. -/
abbrev Sq := Fin 2 → unitInterval

/-- The ambient cube, presented as a height and a point of the square. -/
abbrev Box := unitInterval × Sq

/-- The inscribed circle traced counterclockwise at angular speed one, with each coordinate
rescaled to the unit interval. -/
def circ (t : ℝ) : Sq := fun i =>
  if i = 0 then ⟨(Real.cos t + 1) / 2, by
    constructor <;> linarith [Real.neg_one_le_cos t, Real.cos_le_one t]⟩
  else ⟨(Real.sin t + 1) / 2, by
    constructor <;> linarith [Real.neg_one_le_sin t, Real.sin_le_one t]⟩

lemma continuous_circ : Continuous circ := by
  apply continuous_pi; intro i
  by_cases hi : i = 0 <;> simp only [circ, hi, ite_true, ite_false] <;>
    apply Continuous.subtype_mk <;> fun_prop

/-- The height-zero square together with the graph of the winding circle at each positive height
`h`, where its angle is `1/h` radians. -/
def region : Set Box := {p | (p.1 : ℝ) = 0 ∨ p.2 = circ ((p.1 : ℝ)⁻¹)}

/-- The square with a spiral, with the subspace topology from the ambient cube. -/
abbrev X := ↥region

lemma closed_region : IsClosed region := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro p hp
  change ¬ (_ ∨ _) at hp
  obtain ⟨hp0, hpne⟩ := not_or.mp hp
  have hc : Continuous (fun p : Box => (p.1 : ℝ)) := continuous_subtypeVal.comp continuous_fst
  have hne0 := hc.continuousAt.eventually_ne hp0
  have hne := (continuous_snd.continuousAt.ne_iff_eventually_ne
    (continuous_circ.continuousAt.comp (hc.continuousAt.inv₀ hp0))).1 hpne
  filter_upwards [hne0, hne] with q hq hq'
  exact not_or.mpr ⟨hq, hq'⟩

instance : CompactSpace X := isCompact_iff_compactSpace.mp closed_region.isCompact

/-! ### The height-zero square -/

/-- The inclusion of the square at height zero. -/
def base (s : Sq) : X := ⟨(0, s), Or.inl rfl⟩

/-- The height-zero square as a closed subset of the continuum. -/
def disk : Set X := {x | (x.val.1 : ℝ) = 0}

lemma continuous_base : Continuous base :=
  (continuous_const.prodMk continuous_id).subtype_mk _

lemma closed_disk : IsClosed disk :=
  isClosed_singleton.preimage
    (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal) :
    Continuous (fun x : X => (x.val.1 : ℝ)))

/-- The height-zero subset is homeomorphic to the closed unit square. -/
def baseHomeo : Sq ≃ₜ disk where
  toFun s := ⟨base s, rfl⟩
  invFun s := s.val.val.2
  left_inv _ := rfl
  right_inv := by
    rintro ⟨⟨⟨h, s⟩, hh⟩, h0⟩
    obtain rfl : h = 0 := Subtype.ext h0
    rfl
  continuous_toFun := continuous_base.subtype_mk _
  continuous_invFun := continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)

lemma disk_pathConnected : IsPathConnected disk := by
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (𝕜 := ℝ) (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  let : PathConnectedSpace disk := baseHomeo.surjective.pathConnectedSpace baseHomeo.continuous
  exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance

/-- The square component has the fixed point property by the Brouwer fixed point theorem. -/
lemma disk_FPP : TopologyByExample.OpenProblems.HasFixedPointProperty disk := by
  intro f hf
  obtain ⟨x, hx⟩ := (TopologyByExample.PolishSpaces.fixedPointProperty_fin_unitInterval 2).out
    (baseHomeo.symm ∘ f ∘ baseHomeo) (baseHomeo.symm.continuous.comp (hf.comp baseHomeo.continuous))
  exact ⟨baseHomeo x, by simpa using congrArg baseHomeo hx⟩

/-! ### Parametrizing the complementary ray -/

/-- The decreasing height `1 / (1 + t)` of the ray at nonnegative time `t`. -/
def rayHeight (t : ℝ≥0) : unitInterval := ⟨((t : ℝ) + 1)⁻¹, by
  constructor
  · positivity
  · exact inv_le_one_of_one_le₀ (by linarith [t.coe_nonneg])⟩

lemma continuous_rayHeight : Continuous rayHeight := by
  apply Continuous.subtype_mk
  exact (continuous_subtypeVal.add continuous_const).inv₀ (fun (x : ℝ≥0) => by
    change (x : ℝ) + 1 ≠ 0
    positivity)

/-- The spiral parametrized by time `t ≥ 0`, at angle `t + 1` and height `1 / (t + 1)`. -/
def ray (t : ℝ≥0) : X :=
  ⟨(rayHeight t, circ ((t : ℝ) + 1)), Or.inr (by
    change circ _ = circ ((_⁻¹)⁻¹)
    rw [inv_inv])⟩

lemma continuous_ray : Continuous ray :=
  (continuous_rayHeight.prodMk
    (continuous_circ.comp (continuous_subtypeVal.add continuous_const))).subtype_mk _

lemma range_ray : range ray = diskᶜ := by
  ext x
  constructor
  · rintro ⟨t, rfl⟩
    change ((t : ℝ) + 1)⁻¹ ≠ 0
    positivity
  · intro hx
    have hh : 0 < (x.val.1 : ℝ) := lt_of_le_of_ne x.val.1.property.1 (Ne.symm hx)
    have hb : 1 ≤ (x.val.1 : ℝ)⁻¹ := (one_le_inv₀ hh).mpr x.val.1.property.2
    refine ⟨⟨(x.val.1 : ℝ)⁻¹ - 1, by linarith⟩, Subtype.ext (Prod.ext ?_ ?_)⟩
    · apply Subtype.ext
      change (((x.val.1 : ℝ)⁻¹ - 1) + 1)⁻¹ = _
      rw [sub_add_cancel, inv_inv]
    · change circ (((x.val.1 : ℝ)⁻¹ - 1) + 1) = _
      rw [sub_add_cancel]
      exact (x.property.resolve_left hx).symm

/-- The spiral parametrization is a homeomorphism from the nonnegative reals onto the complement
of the square. -/
def rayEquiv : ℝ≥0 ≃ₜ ↥(diskᶜ) where
  toFun t := ⟨ray t, range_ray ▸ mem_range_self t⟩
  invFun x := Real.toNNReal ((x.val.val.1 : ℝ)⁻¹ - 1)
  left_inv t := by ext; simp [ray, rayHeight]
  right_inv := by
    intro x
    obtain ⟨t, ht⟩ : x.val ∈ range ray := range_ray.symm ▸ (show x.val ∈ diskᶜ from x.property)
    apply Subtype.ext
    change ray (Real.toNNReal ((x.val.val.1 : ℝ)⁻¹ - 1)) = x.val
    rw [← ht]
    congr 1
    ext; simp [ray, rayHeight]
  continuous_toFun := continuous_ray.subtype_mk _
  continuous_invFun := by
    apply continuous_real_toNNReal.comp
    apply Continuous.sub _ continuous_const
    exact (continuous_subtypeVal.comp
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))).inv₀
      (fun x => x.property)

lemma ray_embedding : IsEmbedding ray := IsEmbedding.subtypeVal.comp rayEquiv.isEmbedding

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
