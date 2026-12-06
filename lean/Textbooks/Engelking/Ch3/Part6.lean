/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch3
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch1.Part3
import Engelking.Ch2.Part2
import Engelking.Ch2.Part3
import Engelking.Ch3.Part1
import Engelking.Ch3.Part2
import Engelking.Ch3.Part4
import Engelking.Ch3.Part5

/-!
# `Engelking.Ch3.Part6` (part 6 of 7)

This module consolidates 36 items of the library, each in its own section, in dependency order:

* `Engelking.Ch3.S3_1.I3_1_22`
* `Engelking.Ch3.S3_1.I3_1_26_e`
* `Engelking.Ch3.S3_1.I3_1_28`
* `Engelking.Ch3.S3_1.I3_1_D_compactness_not_omittable`
* `Engelking.Ch3.S3_1.I3_1_D_nw_stronger_inequality`
* `Engelking.Ch3.S3_2.I3_2_4`
* `Engelking.Ch3.S3_2.I3_2_10`
* `Engelking.Ch3.S3_2.I3_2_11`
* `Engelking.Ch3.S3_2.I3_2_12`
* `Engelking.Ch3.S3_2.I3_2_13`
* `Engelking.Ch3.S3_2.I3_2_14`
* `Engelking.Ch3.S3_2.I3_2_15`
* `Engelking.Ch3.S3_2.I3_2_17`
* `Engelking.Ch3.S3_2.I3_2_5`
* `Engelking.Ch3.S3_2.I3_2_6`
* `Engelking.Ch3.S3_2.I3_2_7`
* `Engelking.Ch3.S3_2.I3_2_D_quasi_compact`
* `Engelking.Ch3.S3_3.I3_3_11`
* `Engelking.Ch3.S3_3.I3_3_13`
* `Engelking.Ch3.S3_3.I3_3_14`
* `Engelking.Ch3.S3_3.I3_3_16`
* `Engelking.Ch3.S3_3.I3_3_24`
* `Engelking.Ch3.S3_3.I3_3_29`
* `Engelking.Ch3.S3_3.I3_3_D_inverse_limit_remark`
* `Engelking.Ch3.S3_3.I3_3_D_simon_remark`
* `Engelking.Ch3.S3_4.I3_4_11`
* `Engelking.Ch3.S3_4.I3_4_21`
* `Engelking.Ch3.S3_4.I3_4_D_T_i_separation`
* `Engelking.Ch3.S3_4.I3_4_D_not_normal`
* `Engelking.Ch3.S3_5.I3_5_1`
* `Engelking.Ch3.S3_5.I3_5_11`
* `Engelking.Ch3.S3_5.I3_5_D_subspace_cube`
* `Engelking.Ch3.S3_5.I3_5_12`
* `Engelking.Ch3.S3_5.I3_5_2`
* `Engelking.Ch3.S3_5.I3_5_D_embeddable`
* `Engelking.Ch3.S3_10.I3_10_29`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I3_1_22

open Set Topology

namespace Engelking

universe u

/-- A continuous injection cannot increase the weight: pulling back a base of the target along an
embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding_aux_I3_1_22 {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- If `B` is a base of `X` and `f : X → Y` is a continuous surjection, then every neighbourhood
`K` of `y = f x` contains the image of a member of `B` that contains `x`; the image contains `y`. -/
private theorem exists_base_image_subset {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {B : Set (Set X)} (hB : IsBase B) {f : X → Y} (hf : Continuous f)
    (hsurj : Function.Surjective f) {y : Y} {K : Set Y} (hK : IsNbhd y K) :
    ∃ M ∈ B, y ∈ f '' M ∧ f '' M ⊆ K := by
  obtain ⟨x, rfl⟩ := hsurj y
  have hx : IsNbhd x (f ⁻¹' K) := ⟨hK.1.preimage hf, hK.2⟩
  obtain ⟨M, hM, hxM, hMK⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x _ hx
  exact ⟨M, hM, ⟨x, hxM, rfl⟩, Set.image_subset_iff.2 hMK⟩

/-- In a compact Hausdorff space that is a continuous image of a space with base `B`, two distinct
points lie in images `f '' M`, `f '' N` (with `M, N ∈ B`) whose closures are disjoint. -/
private theorem exists_pair_of_ne {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] [RegularSpace Y] {B : Set (Set X)} (hB : IsBase B) {f : X → Y}
    (hf : Continuous f) (hsurj : Function.Surjective f) {y z : Y} (hyz : y ≠ z) :
    ∃ M ∈ B, ∃ N ∈ B, y ∈ f '' M ∧ z ∈ f '' N ∧
      Disjoint (closure (f '' M)) (closure (f '' N)) := by
  obtain ⟨U, V, hU, hV, hyU, hzV, hUV⟩ := t2_separation hyz
  obtain ⟨K₁, hK₁, hK₁c, hK₁U⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hyU)
  obtain ⟨K₂, hK₂, hK₂c, hK₂V⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hzV)
  obtain ⟨M, hM, hyM, hMK⟩ := exists_base_image_subset hB hf hsurj
    (⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hK₁⟩ : IsNbhd y (interior K₁))
  obtain ⟨N, hN, hzN, hNK⟩ := exists_base_image_subset hB hf hsurj
    (⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hK₂⟩ : IsNbhd z (interior K₂))
  have hcM : closure (f '' M) ⊆ K₁ := closure_minimal (hMK.trans interior_subset) hK₁c
  have hcN : closure (f '' N) ⊆ K₂ := closure_minimal (hNK.trans interior_subset) hK₂c
  exact ⟨M, hM, N, hN, hyM, hzN, Disjoint.mono hcM hcN (Disjoint.mono hK₁U hK₂V hUV)⟩

/-- Finite base case: if `X` has a finite base, then so does the compact Hausdorff image `Y`
(of no larger weight). `Y` is finite and discrete, and each point of `Y` pulls back to a
nonempty open set of `X` containing a base member, giving an injection `Y → B`. -/
private theorem weight_le_mk_of_finite {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] {B : Set (Set X)} (hB : IsBase B) {f : X → Y} (hf : Continuous f)
    (hsurj : Function.Surjective f) [Finite B] :
    weight Y ≤ Cardinal.mk B := by
  have hinj : Function.Injective (fun y : Y => ({M : B | y ∈ f '' (M : Set X)} : Set B)) := by
    intro y z hyz
    by_contra hne
    obtain ⟨M, hM, hyM, hMK⟩ := exists_base_image_subset hB hf hsurj
      (⟨isOpen_compl_singleton, Set.mem_compl_singleton_iff.2 hne⟩ : IsNbhd y {z}ᶜ)
    have hzM : z ∉ f '' M := fun h => Set.mem_compl_singleton_iff.1 (hMK h) rfl
    have h2 : ({M' : B | y ∈ f '' (M' : Set X)} : Set B) =
        {M' : B | z ∈ f '' (M' : Set X)} := hyz
    have h3 : y ∈ f '' M ↔ z ∈ f '' M := Set.ext_iff.1 h2 ⟨M, hM⟩
    exact hzM (h3.1 hyM)
  have : Finite Y := Finite.of_injective _ hinj
  have : DiscreteTopology Y := Finite.instDiscreteTopology
  have hloc : ∀ y : Y, ∃ M ∈ B, y ∈ f '' M ∧ f '' M ⊆ {y} := fun y =>
    exists_base_image_subset hB hf hsurj (⟨isOpen_discrete _, rfl⟩ : IsNbhd y {y})
  choose M hMB hyM hMsub using hloc
  have hinjM : Function.Injective (fun y : Y => (⟨M y, hMB y⟩ : B)) := by
    intro y z h
    have hMeq : M y = M z := congrArg Subtype.val h
    have hz : z ∈ f '' M y := by
      rw [hMeq]
      exact hyM z
    exact (Set.mem_singleton_iff.1 (hMsub y hz)).symm
  have hrange : {s : Set Y | ∃ x, s = {x}} = Set.range (singleton : Y → Set Y) :=
    Set.ext fun s => ⟨fun ⟨x, hx⟩ => ⟨x, hx.symm⟩, fun ⟨x, hx⟩ => ⟨x, hx.symm⟩⟩
  calc weight Y ≤ Cardinal.mk {s : Set Y | ∃ x, s = {x}} :=
        weight_le_mk (isBase_iff_isTopologicalBasis.2 (isTopologicalBasis_singletons Y))
    _ = Cardinal.mk (Set.range (singleton : Y → Set Y)) := by rw [hrange]
    _ ≤ Cardinal.mk Y := Cardinal.mk_range_le
    _ ≤ Cardinal.mk B := Cardinal.mk_le_of_injective hinjM

/-- Infinite base case: the compact Hausdorff image `Y` embeds into a product of at most
`m = |B|` copies of `ℝ`, where `m` is the (infinite) cardinality of the base `B` of `X`. The
coordinates are Urysohn functions attached to pairs of base members with disjoint closed images. -/
private theorem weight_le_mk_of_infinite {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {B : Set (Set X)} (hB : IsBase B)
    {f : X → Y} (hf : Continuous f) (hsurj : Function.Surjective f)
    (hinf : Cardinal.aleph0 ≤ Cardinal.mk B) :
    weight Y ≤ Cardinal.mk B := by
  -- the index set: pairs of members of `B` whose images have disjoint closures
  let S : Set (Set X × Set X) :=
    {p | p.1 ∈ B ∧ p.2 ∈ B ∧ Disjoint (closure (f '' p.1)) (closure (f '' p.2))}
  have hS : Cardinal.mk S ≤ Cardinal.mk B := by
    have h1 : Cardinal.mk S ≤ Cardinal.mk ↥(B ×ˢ B) :=
      Cardinal.mk_le_mk_of_subset (fun p hp => ⟨hp.1, hp.2.1⟩)
    have h2 : Cardinal.mk ↥(B ×ˢ B) = Cardinal.mk B * Cardinal.mk B := by
      rw [Cardinal.mk_congr (Equiv.Set.prod B B), Cardinal.mk_prod]
      simp only [Cardinal.lift_id]
    calc Cardinal.mk S ≤ Cardinal.mk ↥(B ×ˢ B) := h1
      _ = Cardinal.mk B * Cardinal.mk B := h2
      _ = Cardinal.mk B := Cardinal.mul_eq_self hinf
  have hdisj : ∀ p : S, Disjoint (closure (f '' p.1.1)) (closure (f '' p.1.2)) :=
    fun p => p.2.2.2
  -- Urysohn functions: `0` on the closure of the first image, `1` on the closure of the second
  choose g hg0 hg1 _ using fun p : S => exists_continuous_zero_one_of_isClosed
    (s := closure (f '' p.1.1)) (t := closure (f '' p.1.2)) isClosed_closure isClosed_closure
    (hdisj p)
  let G : Y → (↥S → ULift.{u} ℝ) := fun y p => ULift.up (g p y)
  have hGc : Continuous G := continuous_pi fun p => continuous_uliftUp.comp (g p).continuous
  have hGi : Function.Injective G := by
    intro y z h
    by_contra hne
    obtain ⟨M, hM, N, hN, hyM, hzN, hMN⟩ := exists_pair_of_ne hB hf hsurj hne
    let p : S := ⟨(M, N), hM, hN, hMN⟩
    have h2 : g p y = g p z := congrArg ULift.down (congrFun h p)
    have hy0 : g p y = 0 := hg0 p (subset_closure hyM)
    have hz1 : g p z = 1 := hg1 p (subset_closure hzN)
    rw [hy0, hz1] at h2
    exact zero_ne_one h2
  have hemb : Topology.IsEmbedding G := (hGc.isClosedEmbedding hGi).isEmbedding
  have hwU : weight (ULift.{u} ℝ) ≤ Cardinal.aleph0 := secondCountable_iff.2 inferInstance
  calc weight Y ≤ weight (↥S → ULift.{u} ℝ) := weight_le_of_isEmbedding_aux_I3_1_22 hemb
    _ ≤ Cardinal.mk B :=
      weight_pi_le_of_forall_weight_le (S := ↥S) (X := fun _ : ↥S => ULift.{u} ℝ) hinf
        (fun _ => hwU.trans hinf) hS

/-- Engelking 3.1.22. If a compact space `Y` is a continuous image of a space `X`, then the
weight of `Y` is at most the weight of `X`. Both spaces live in `Type u`, since `weight` takes
values in `Cardinal.{u}`. -/
theorem weight_le_weight_of_isCompactSpace_of_continuous_image {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (hY : IsCompactSpace Y)
    (himage : ∃ f : X → Y, Continuous f ∧ Function.Surjective f) :
    weight Y ≤ weight X := by
  obtain ⟨f, hf, hsurj⟩ := himage
  obtain ⟨hT2, hcs⟩ := hY
  obtain ⟨B, hB, hBcard⟩ := exists_isBase_mk_eq_weight (X := X)
  rw [← hBcard]
  rcases lt_or_ge (Cardinal.mk B) Cardinal.aleph0 with hfin | hinf
  · have : Finite B := Cardinal.lt_aleph0_iff_finite.1 hfin
    exact weight_le_mk_of_finite hB hf hsurj
  · exact weight_le_mk_of_infinite hB hf hsurj hinf

end Engelking

end I3_1_22

section I3_1_26_e

open Set Topology Filter
namespace Engelking

/-! Our own plan. Send the outer circle `C₂` bijectively onto the isolated points of `A(𝔠)` (this
is possible because `C₂` has cardinality `𝔠`), and send all of `C₁` to the accumulation point.
Continuity is clear at `C₂`, since its points are isolated. At a point `z ∈ C₁`, any open set
containing the accumulation point has finite complement. Its preimage in `C₂` is therefore finite,
and a short arc around `z` avoids all of those finitely many points. -/

/-- A point of the plane on both circles would give `1 = 2`. -/
private lemma de_not_C1_of_C2 {p : ℝ × ℝ} (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have a : p.1 ^ 2 + p.2 ^ 2 = 1 := h1
  have b : p.1 ^ 2 + p.2 ^ 2 = 2 := h2
  linarith

private lemma de_pnat_one_le (j : ℕ+) : (1 : ℝ) ≤ (j : ℝ) := by
  exact_mod_cast j.pos

private lemma de_delta_le_pi (j : ℕ+) : 1 / (2 * (j : ℝ)) ≤ Real.pi := by
  have hj := de_pnat_one_le j
  have h1 : 1 / (2 * (j : ℝ)) ≤ 1 := by
    rw [div_le_one (by linarith)]
    linarith
  linarith [Real.pi_gt_three]

private lemma de_rot_mem_C1 {y : ℝ × ℝ} (hy : y ∈ circleC1) (t : ℝ) :
    rotPlane t y ∈ circleC1 := by
  have h1 : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  show (rotPlane t y).1 ^ 2 + (rotPlane t y).2 ^ 2 = 1
  simp only [rotPlane]
  linear_combination (y.1 ^ 2 + y.2 ^ 2) * Real.sin_sq_add_cos_sq t + h1

private lemma de_arc_mem_C1 {z w : ℝ × ℝ} (hz : z ∈ circleC1) {j : ℕ+}
    (hw : w ∈ arcOfC1 z j) : w ∈ circleC1 := by
  obtain ⟨t, _, rfl⟩ := hw
  exact de_rot_mem_C1 hz t

private lemma de_dot_rot {z : ℝ × ℝ} (hz : z ∈ circleC1) (t : ℝ) :
    (rotPlane t z).1 * z.1 + (rotPlane t z).2 * z.2 = Real.cos t := by
  have h1 : z.1 ^ 2 + z.2 ^ 2 = 1 := hz
  simp only [rotPlane]
  linear_combination (Real.cos t) * h1

/-- Points of a small arc around `z` have large dot product with `z`. -/
private lemma de_arc_forward {z w : ℝ × ℝ} (hz : z ∈ circleC1) {j : ℕ+}
    (hw : w ∈ arcOfC1 z j) :
    Real.cos (1 / (2 * (j : ℝ))) < w.1 * z.1 + w.2 * z.2 := by
  obtain ⟨t, ht, rfl⟩ := hw
  rw [de_dot_rot hz, ← Real.cos_abs t]
  exact Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg t) (de_delta_le_pi j) ht

/-- Two distinct points of the unit circle have dot product `< 1`. -/
private lemma de_dot_lt_one {w z : ℝ × ℝ} (hw : w ∈ circleC1) (hz : z ∈ circleC1)
    (hne : w ≠ z) : w.1 * z.1 + w.2 * z.2 < 1 := by
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  have hz' : z.1 ^ 2 + z.2 ^ 2 = 1 := hz
  by_contra hge
  have hge' : 1 ≤ w.1 * z.1 + w.2 * z.2 := not_lt.1 hge
  have hsum : (w.1 - z.1) ^ 2 + (w.2 - z.2) ^ 2 = 2 - 2 * (w.1 * z.1 + w.2 * z.2) := by
    linear_combination hw' + hz'
  have a1 : (w.1 - z.1) ^ 2 = 0 := by
    linarith [sq_nonneg (w.1 - z.1), sq_nonneg (w.2 - z.2)]
  have a2 : (w.2 - z.2) ^ 2 = 0 := by
    linarith [sq_nonneg (w.1 - z.1), sq_nonneg (w.2 - z.2)]
  have b1 : w.1 - z.1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 a1
  have b2 : w.2 - z.2 = 0 := pow_eq_zero_iff two_ne_zero |>.1 a2
  exact hne (Prod.ext (by linarith) (by linarith))

private lemma de_tendsto_delta :
    Tendsto (fun j : ℕ+ => 1 / (2 * (j : ℝ))) atTop (𝓝 0) := by
  have h1 : Tendsto (fun j : ℕ+ => 2 * (j : ℝ)) atTop atTop :=
    (tendsto_natCast_atTop_atTop.comp tendsto_PNat_val_atTop_atTop).const_mul_atTop two_pos
  exact tendsto_const_nhds.div_atTop h1

/-- For a fixed point `w ≠ z` of `C₁`, the arcs of length `1/j` around `z` eventually miss `w`. -/
private lemma de_eventually_not_mem_arc {z w : ℝ × ℝ} (hz : z ∈ circleC1) (hw : w ∈ circleC1)
    (hne : w ≠ z) : ∀ᶠ j : ℕ+ in atTop, w ∉ arcOfC1 z j := by
  have hlt := de_dot_lt_one hw hz hne
  have hcos : Tendsto (fun j : ℕ+ => Real.cos (1 / (2 * (j : ℝ)))) atTop (𝓝 1) := by
    have := (Real.continuous_cos.tendsto 0).comp de_tendsto_delta
    rwa [Real.cos_zero] at this
  filter_upwards [hcos.eventually_const_lt hlt] with j hj
  intro hmem
  have := de_arc_forward hz hmem
  linarith

/-- A finite set of points of `C₁ \ {z}` is avoided by some arc around `z`. -/
private lemma de_exists_arc_avoid {z : ℝ × ℝ} (hz : z ∈ circleC1) {P : Set (ℝ × ℝ)}
    (hP : P.Finite) (hPC : ∀ w ∈ P, w ∈ circleC1 ∧ w ≠ z) :
    ∃ j : ℕ+, ∀ w ∈ P, w ∉ arcOfC1 z j := by
  have hev : ∀ᶠ j : ℕ+ in atTop, ∀ w ∈ P, w ∉ arcOfC1 z j :=
    (Filter.eventually_all_finite hP).2 fun w hw =>
      de_eventually_not_mem_arc hz (hPC w hw).1 (hPC w hw).2
  exact hev.exists

/-- The rescaling `C₂ → C₁`, `p ↦ p / √2`, inverse to `projC1ToC2`. -/
private noncomputable def de_scale (q : AlexandroffDoubleCircle) : ℝ × ℝ :=
  (Real.sqrt 2)⁻¹ • q.1

private lemma de_scale_mem_C1 {q : AlexandroffDoubleCircle} (h : q.1 ∈ circleC2) :
    de_scale q ∈ circleC1 := by
  have h2 : q.1.1 ^ 2 + q.1.2 ^ 2 = 2 := h
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  show (de_scale q).1 ^ 2 + (de_scale q).2 ^ 2 = 1
  have e1 : (de_scale q).1 = (Real.sqrt 2)⁻¹ * q.1.1 := rfl
  have e2 : (de_scale q).2 = (Real.sqrt 2)⁻¹ * q.1.2 := rfl
  rw [e1, e2]
  have key : ((Real.sqrt 2)⁻¹ * q.1.1) ^ 2 + ((Real.sqrt 2)⁻¹ * q.1.2) ^ 2
      = (q.1.1 ^ 2 + q.1.2 ^ 2) / Real.sqrt 2 ^ 2 := by ring
  rw [key, h2, hs]
  norm_num

private lemma de_scale_proj {q : AlexandroffDoubleCircle} {w : ℝ × ℝ}
    (hwq : projC1ToC2 w = q.1) : de_scale q = w := by
  have hs0 : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 (by norm_num)).ne'
  unfold de_scale
  rw [← hwq]
  unfold projC1ToC2
  rw [smul_smul, inv_mul_cancel₀ hs0, one_smul]

/-- The key avoidance step: for `z ∈ C₁` and a finite set `T` of points of `C₂`, some arc
neighbourhood `U_j(z)` misses `T`. -/
private lemma de_exists_avoid {z : AlexandroffDoubleCircle} (hz : z.1 ∈ circleC1)
    {T : Set AlexandroffDoubleCircle} (hT : T.Finite) (hTC : ∀ q ∈ T, q.1 ∈ circleC2) :
    ∃ j : ℕ+, ∀ q ∈ T, q ∉ doubleCircleU z j := by
  have hPfin : {w : ℝ × ℝ | w ≠ z.1 ∧ ∃ q ∈ T, de_scale q = w}.Finite :=
    (hT.image de_scale).subset fun w hw => by
      obtain ⟨_, q, hq, hqw⟩ := hw
      exact ⟨q, hq, hqw⟩
  have hPC : ∀ w ∈ {w : ℝ × ℝ | w ≠ z.1 ∧ ∃ q ∈ T, de_scale q = w},
      w ∈ circleC1 ∧ w ≠ z.1 := by
    rintro w ⟨hne, q, hq, rfl⟩
    exact ⟨de_scale_mem_C1 (hTC q hq), hne⟩
  obtain ⟨j, hj⟩ := de_exists_arc_avoid hz hPfin hPC
  refine ⟨j, ?_⟩
  intro q hq hmem
  have hmem' : q.1 ∈ arcOfC1 z.1 j ∪ projC1ToC2 '' (arcOfC1 z.1 j \ {z.1}) := hmem
  rcases hmem' with harc | ⟨w, ⟨hwarc, hwne⟩, hwq⟩
  · exact de_not_C1_of_C2 (de_arc_mem_C1 hz harc) (hTC q hq)
  · have hwne' : w ≠ z.1 := fun h => hwne (Set.mem_singleton_iff.2 h)
    exact hj w ⟨hwne', q, hq, de_scale_proj hwq⟩ hwarc

/-- The bijection between `C₂` and the discrete space `D(𝔠)`. -/
private noncomputable def de_e :
    {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ≃ DiscreteSpace Cardinal.continuum.{0} :=
  Classical.choice (Cardinal.eq.1 (by rw [mk_circleC2_subspace, mk_discreteSpace]))

open scoped Classical in
/-- The map onto `A(𝔠)`: `C₂` goes bijectively to the isolated points, `C₁` to `none`. -/
private noncomputable def de_map (q : AlexandroffDoubleCircle) : ASpace Cardinal.continuum.{0} :=
  if h : q.1 ∈ circleC2 then (some (de_e ⟨q, h⟩) : ASpace _) else (none : ASpace _)

private lemma de_map_of_mem {q : AlexandroffDoubleCircle} (h : q.1 ∈ circleC2) :
    de_map q = (some (de_e ⟨q, h⟩) : ASpace _) := by
  simp [de_map, h]
  rfl

private lemma de_map_of_not_mem {q : AlexandroffDoubleCircle} (h : q.1 ∉ circleC2) :
    de_map q = (none : ASpace _) := by
  simp [de_map, h]
  rfl

private lemma de_map_of_C1 {q : AlexandroffDoubleCircle} (h : q.1 ∈ circleC1) :
    de_map q = (none : ASpace _) :=
  de_map_of_not_mem fun h2 => de_not_C1_of_C2 h h2

private lemma de_inj {a b : AlexandroffDoubleCircle} (ha : a.1 ∈ circleC2)
    (hb : b.1 ∈ circleC2) (h : de_map a = de_map b) : a = b := by
  rw [de_map_of_mem ha, de_map_of_mem hb] at h
  have h' := de_e.injective (Option.some_injective _ h)
  exact congrArg Subtype.val h'

private lemma de_mem_C2_of_not_mem_open {O : Set (ASpace Cardinal.continuum.{0})}
    (hnone : (none : ASpace Cardinal.continuum.{0}) ∈ O) {q : AlexandroffDoubleCircle}
    (hq : de_map q ∉ O) : q.1 ∈ circleC2 := by
  by_contra h2
  exact hq (by rw [de_map_of_not_mem h2]; exact hnone)

/-- Engelking 3.1.26.e. There is a continuous surjection from the Alexandroff double circle onto
the space `A(𝔠)`, where `𝔠` is the continuum. -/
theorem alexandroffDoubleCircle_exists_continuous_surjection_aSpace_continuum :
    ∃ f : AlexandroffDoubleCircle → ASpace Cardinal.continuum.{0},
      Continuous f ∧ Function.Surjective f := by
  have hB : NbhdSystemAxioms doubleCircleNbhd :=
    ⟨alexandroffDoubleCircle_openNbhd_BP1.1, alexandroffDoubleCircle_openNbhd_BP1.2,
      alexandroffDoubleCircle_openNbhd_BP2, alexandroffDoubleCircle_openNbhd_BP3⟩
  have hN : IsNbhdSystem doubleCircleNbhd := hB.isNbhdSystem
  refine ⟨de_map, ?_, ?_⟩
  · rw [continuous_def]
    intro O hO
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    by_cases hzC2 : z.1 ∈ circleC2
    · refine ⟨{z}, Set.singleton_subset_iff.2 hz, ?_, rfl⟩
      have hmem : ({z} : Set AlexandroffDoubleCircle) ∈ doubleCircleNbhd z :=
        show (z.1 ∈ circleC1 ∧ ∃ j : ℕ+, ({z} : Set AlexandroffDoubleCircle) = doubleCircleU z j) ∨
          (z.1 ∈ circleC2 ∧ ({z} : Set AlexandroffDoubleCircle) = {z}) from
          Or.inr ⟨hzC2, rfl⟩
      exact ((hN z).1 _ hmem).1
    · have hzC1 : z.1 ∈ circleC1 := ((Set.mem_union _ _ _).1 z.2).resolve_right hzC2
      have hnone : (none : ASpace Cardinal.continuum.{0}) ∈ O := by
        rw [← de_map_of_C1 hzC1]
        exact hz
      have hcof : Oᶜ.Finite := by
        rcases (isOpen_aSpace_iff _ _).1 hO with h | h
        · exact absurd hnone h
        · exact h
      have hTfin : (de_map ⁻¹' Oᶜ).Finite := by
        refine Set.Finite.preimage ?_ hcof
        intro a ha b hb hab
        exact de_inj (de_mem_C2_of_not_mem_open hnone ha) (de_mem_C2_of_not_mem_open hnone hb) hab
      obtain ⟨j, hj⟩ := de_exists_avoid hzC1 hTfin
        (fun q hq => de_mem_C2_of_not_mem_open hnone hq)
      have hmemV : doubleCircleU z j ∈ doubleCircleNbhd z :=
        show (z.1 ∈ circleC1 ∧ ∃ j' : ℕ+, doubleCircleU z j = doubleCircleU z j') ∨
          (z.1 ∈ circleC2 ∧ doubleCircleU z j = {z}) from
          Or.inl ⟨hzC1, j, rfl⟩
      refine ⟨doubleCircleU z j, ?_, ((hN z).1 _ hmemV).1, ((hN z).1 _ hmemV).2⟩
      intro q hq
      by_contra hqO
      exact hj q hqO hq
  · intro y
    cases y with
    | none =>
      have hq0C1 : ((1 : ℝ), (0 : ℝ)) ∈ circleC1 := by
        show (1 : ℝ) ^ 2 + (0 : ℝ) ^ 2 = 1
        norm_num
      refine ⟨⟨((1 : ℝ), (0 : ℝ)), Set.mem_union_left _ hq0C1⟩, ?_⟩
      exact de_map_of_C1 hq0C1
    | some x =>
      refine ⟨(de_e.symm x).1, ?_⟩
      rw [de_map_of_mem (de_e.symm x).2]
      exact congrArg some (de_e.apply_symm_apply x)

end Engelking

end I3_1_26_e

section I3_1_28

open Set Topology
namespace Engelking

/-- The map sending a point `x` of the Cantor set to `∑ x_n (1/3)^n`. This is the book's tryadic
embedding up to the scaling by `2`: the book's digits `2x_i/3^i` are replaced by `x_i/3^i`,
which leaves the image homeomorphic. It is Mathlib's `cantorFunction` with `c = 1/3`. -/
private noncomputable def seqReal (x : CantorSet) : ℝ :=
  Cardinal.cantorFunction (1 / 3 : ℝ) (fun n => (x n : Bool))

/-- The two-point discrete space is finite, hence compact. -/
private lemma compactSpace_twoPoint : CompactSpace TwoPoint := by
  have : Finite TwoPoint := inferInstanceAs (Finite Bool)
  exact Finite.compactSpace

/-- The `n`-th term of the series defining `seqReal` is bounded by `(1/3)^n`. -/
private lemma norm_term_le (f : ℕ → Bool) (n : ℕ) :
    ‖Cardinal.cantorFunctionAux (1 / 3 : ℝ) f n‖ ≤ (1 / 3 : ℝ) ^ n := by
  have h0 : (0 : ℝ) ≤ (1 / 3 : ℝ) ^ n := by positivity
  unfold Cardinal.cantorFunctionAux
  cases hf : f n <;> simp

/-- The `n`-th term of the series depends continuously on the point of the Cantor set. -/
private lemma continuous_term (n : ℕ) :
    Continuous fun x : CantorSet => Cardinal.cantorFunctionAux (1 / 3 : ℝ) (fun k => (x k : Bool)) n := by
  have h : (fun x : CantorSet => Cardinal.cantorFunctionAux (1 / 3 : ℝ) (fun k => (x k : Bool)) n)
      = (fun b : TwoPoint => Cardinal.cantorFunctionAux (1 / 3 : ℝ) (fun _ => (b : Bool)) n)
          ∘ (fun x : CantorSet => x n) := by
    funext x
    simp [Function.comp, Cardinal.cantorFunctionAux]
  rw [h]
  exact (_root_.continuous_of_discreteTopology).comp (continuous_apply n)

/-- The map `seqReal` is continuous. -/
private lemma continuous_seqReal : Continuous seqReal := by
  have hsum : Summable (fun n : ℕ => (1 / 3 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  exact continuous_tsum (fun n => continuous_term n) hsum
    (fun n x => norm_term_le (fun k => (x k : Bool)) n)

/-- The map `seqReal` is injective, by injectivity of Mathlib's `cantorFunction` for `c = 1/3`. -/
private lemma injective_seqReal : Function.Injective seqReal := by
  intro x y h
  have h' := Cardinal.cantorFunction_injective (c := (1 / 3 : ℝ)) (by norm_num) (by norm_num) h
  exact funext fun n => congrFun h' n

/-- Engelking 3.1.28. The Cantor set `CantorSet` (`D^{ℵ₀}`) is homeomorphic to some subspace
of the real line `ℝ`. -/
theorem cantorSet_homeomorph_subspace_real :
    ∃ S : Set ℝ, Nonempty (CantorSet ≃ₜ S) := by
  have := compactSpace_twoPoint
  exact ⟨Set.range seqReal,
    ⟨(continuous_seqReal.isClosedEmbedding injective_seqReal).isEmbedding.toHomeomorph⟩⟩

/-- Engelking 3.1.28 (remark in the proof). The Cantor set `CantorSet` (`D^{ℵ₀}`) is a compact
space in the glossary's sense, that is, Hausdorff and quasi-compact. -/
theorem cantorSet_isCompactSpace : Engelking.IsCompactSpace CantorSet := by
  have := compactSpace_twoPoint
  exact Engelking.isCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩

end Engelking

end I3_1_28

section I3_1_D_compactness_not_omittable

open Set Topology

namespace Engelking

universe u

/-- The family of singletons is a network for any space. -/
private theorem singletons_isNetwork' {X : Type u} [TopologicalSpace X] :
    IsNetwork (Set.range fun x : X => ({x} : Set X)) := by
  intro x U hU
  exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.2 hU.2⟩

/-- A point has character at most the weight: the members of a base that contain `x` form a base
at `x`. -/
private theorem charAt_le_weight_aux_I3_1_D_compactness_not_omittable {Z : Type u} [TopologicalSpace Z] (x : Z) :
    charAt x ≤ weight Z := by
  obtain ⟨B, hB, hc⟩ := exists_isBase_mk_eq_weight (X := Z)
  rw [← hc]
  exact (charAt_le_mk (hB.isBaseAt x)).trans (Cardinal.mk_le_mk_of_subset fun U hU => hU.1)

/-- There is a countable space whose weight is above `ℵ₀` (a countable subspace of the Cantor
cube with all characters above `ℵ₀`, Example 2.3.37). -/
private theorem exists_countable_aleph0_lt_weight :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Countable Y ∧ Cardinal.aleph0 < weight Y := by
  obtain ⟨A, hAc, hAd, hchar⟩ := exists_countable_space_charAt_gt_aleph0.{u}
  refine ⟨A, inferInstance, hAc.to_subtype, ?_⟩
  by_contra hle
  rw [not_lt] at hle
  have : Nonempty (CantorCube.{u} Cardinal.continuum.{u}) :=
    ⟨fun _ => show TwoPoint from false⟩
  obtain ⟨a, ha⟩ : A.Nonempty := hAd.nonempty
  exact absurd ((charAt_le_weight_aux_I3_1_D_compactness_not_omittable (⟨a, ha⟩ : A)).trans hle) (not_le.2 (hchar _))

/-- Engelking 3.1.D.compactness-not-omittable. There is a countable space that has no countable
base, so the weight of that space is uncountable. -/
theorem exists_countable_not_secondCountable :
    ∃ (X : Type u) (_ : TopologicalSpace X), Countable X ∧ ¬ SecondCountable X := by
  obtain ⟨Y, hT, hY, hlt⟩ := exists_countable_aleph0_lt_weight.{u}
  exact ⟨Y, hT, hY, not_le.2 hlt⟩

/-- Engelking 3.1.D.compactness-not-omittable. The equality `nw(X) = w(X)` of Theorem 3.1.19 is not
true for all spaces: compactness cannot be dropped from its hypothesis. -/
theorem not_forall_networkWeight_eq_weight :
    ¬ ∀ (X : Type u) [TopologicalSpace X], networkWeight X = weight X := by
  intro h
  obtain ⟨Y, hT, hY, hlt⟩ := exists_countable_aleph0_lt_weight.{u}
  have hn : networkWeight Y ≤ Cardinal.aleph0 :=
    (networkWeight_le_mk (singletons_isNetwork' (X := Y))).trans
      (Cardinal.mk_range_le.trans Cardinal.mk_le_aleph0)
  have hw : weight Y ≤ Cardinal.aleph0 := by
    rw [← h Y]
    exact hn
  exact absurd hw (not_le.2 hlt)

/-- Engelking 3.1.D.compactness-not-omittable. The bound `w(X) ≤ |X|` of Theorem 3.1.21 is not
true for all spaces: compactness cannot be dropped from its hypothesis. -/
theorem not_forall_weight_le_mk :
    ¬ ∀ (X : Type u) [TopologicalSpace X], weight X ≤ Cardinal.mk X := by
  intro h
  obtain ⟨Y, hT, hY, hlt⟩ := exists_countable_aleph0_lt_weight.{u}
  exact absurd ((h Y).trans Cardinal.mk_le_aleph0) (not_le.2 hlt)

/-- Engelking 3.1.D.compactness-not-omittable. Every countable space without a countable base is
the image of the discrete space `ℕ` under a continuous surjection. -/
theorem exists_continuous_surjection_nat_of_countable_not_secondCountable
    (Y : Type u) [TopologicalSpace Y] (hY : Countable Y) (hnb : ¬ SecondCountable Y) :
    ∃ f : ℕ → Y, @Continuous ℕ Y ⊥ _ f ∧ Function.Surjective f := by
  have hne : Nonempty Y := by
    by_contra hem
    rw [not_nonempty_iff] at hem
    apply hnb
    refine weight_le_iff.2 ⟨∅, ⟨fun U hU => hU.elim, fun V _ hV => ?_⟩, by simp⟩
    obtain ⟨y, _⟩ := hV
    exact hem.false y |>.elim
  obtain ⟨f, hf⟩ := exists_surjective_nat Y
  exact ⟨f, ⟨fun _ _ => trivial⟩, hf⟩

/-- Engelking 3.1.D.compactness-not-omittable. The inequality `w(Y) ≤ w(X)` of Theorem 3.1.22 is
not true for all continuous surjections `X → Y`: compactness of `Y` cannot be dropped. -/
theorem not_forall_weight_le_weight_of_continuous_surjection :
    ¬ ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      Continuous f → Function.Surjective f → weight Y ≤ weight X := by
  intro h
  obtain ⟨Y, hT, hY, hlt⟩ := exists_countable_aleph0_lt_weight.{u}
  obtain ⟨f, hcf, hsf⟩ :=
    exists_continuous_surjection_nat_of_countable_not_secondCountable Y hY (not_le.2 hlt)
  let _ : TopologicalSpace (ULift.{u} ℕ) := ⊥
  let g : ULift.{u} ℕ → Y := fun z => f z.down
  have hg : Continuous g := ⟨fun _ _ => trivial⟩
  have hgs : Function.Surjective g := fun y => by
    obtain ⟨n, hn⟩ := hsf y
    exact ⟨⟨n⟩, hn⟩
  have hw := h (ULift.{u} ℕ) Y g hg hgs
  have hX : weight (ULift.{u} ℕ) ≤ Cardinal.aleph0 := by
    refine weight_le_iff.2 ⟨Set.range fun z : ULift.{u} ℕ => ({z} : Set (ULift.{u} ℕ)),
      ⟨?_, ?_⟩, Cardinal.mk_range_le.trans Cardinal.mk_le_aleph0⟩
    · rintro _ ⟨z, rfl⟩
      trivial
    · intro V _ hV
      exact ⟨(fun w => ({w} : Set (ULift.{u} ℕ))) '' V, Set.image_subset_range _ _, by
        ext w
        simp⟩
  exact absurd (hw.trans hX) (not_le.2 hlt)

/-- Engelking 3.1.D.compactness-not-omittable (cited from Theorem 3.3.5, not proved here).
Every locally compact space `X` has `nw(X) = w(X)`. This is a weaker hypothesis than
compactness in Theorem 3.1.19. -/
def Cited.networkWeight_eq_weight_of_isLocallyCompactSpace : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsLocallyCompactSpace X → networkWeight X = weight X

/-- Engelking 3.1.D.compactness-not-omittable (cited from Theorem 3.3.5, not proved here).
Every locally compact space `X` has `w(X) ≤ |X|`. This follows from `nw(X) = w(X)` for such spaces
together with the elementary bound `nw(X) ≤ |X|`. It is a weaker hypothesis than compactness in
Theorem 3.1.21. -/
def Cited.weight_le_mk_of_isLocallyCompactSpace : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsLocallyCompactSpace X → weight X ≤ Cardinal.mk X

/-- Engelking 3.1.D.compactness-not-omittable (cited from Exercise 3.9.E(d), not proved here).
Every space `X` embeddable in a compact perfectly normal space has `w(X) ≤ |X|`. This follows from
`nw(X) = w(X)` for such spaces together with the elementary bound `nw(X) ≤ |X|`. It is a weaker
hypothesis than compactness in Theorem 3.1.21. -/
def Cited.weight_le_mk_of_embeds_in_compact_perfectlyNormal : Prop :=
  ∀ (X : Type u) [TopologicalSpace X],
    (∃ (Y : Type u) (_ : TopologicalSpace Y), IsCompactSpace Y ∧ IsPerfectlyNormal Y ∧
      ∃ e : X → Y, IsEmbedding e) →
    weight X ≤ Cardinal.mk X

/-- Engelking 3.1.D.compactness-not-omittable (cited from Theorem 3.7.19, not proved here).
If a perfect mapping of `X` onto `Y` exists, then `w(Y) ≤ w(X)`. This is a weaker hypothesis than
compactness of `Y` in Theorem 3.1.22. -/
def Cited.weight_le_weight_of_isPerfectMapping : Prop :=
  ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsPerfectMapping f → Function.Surjective f → weight Y ≤ weight X

/-- Engelking 3.1.D.compactness-not-omittable (cited from Exercise 3.9.E(d), not proved here).
If a space embeds in a compact perfectly normal space, then `nw(X) = w(X)`. This is a weaker
hypothesis than compactness in Theorem 3.1.19. -/
def Cited.networkWeight_eq_weight_of_embeds_in_compact_perfectlyNormal : Prop :=
  ∀ (X : Type u) [TopologicalSpace X],
    (∃ (Y : Type u) (_ : TopologicalSpace Y), IsCompactSpace Y ∧ IsPerfectlyNormal Y ∧
      ∃ e : X → Y, IsEmbedding e) →
    networkWeight X = weight X

end Engelking

end I3_1_D_compactness_not_omittable

section I3_1_D_nw_stronger_inequality

open Set Topology

namespace Engelking

universe u

/-- If `𝒩` is a network for `X` and `f : X → Y` is a continuous surjection, then every neighbourhood
`K` of `y = f x` contains the image of a member of `𝒩` that contains `x`; the image contains `y`. -/
private theorem exists_net_image_subset {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {𝒩 : Set (Set X)} (hN : IsNetwork 𝒩) {f : X → Y} (hf : Continuous f)
    (hsurj : Function.Surjective f) {y : Y} {K : Set Y} (hK : IsNbhd y K) :
    ∃ M ∈ 𝒩, y ∈ f '' M ∧ f '' M ⊆ K := by
  obtain ⟨x, rfl⟩ := hsurj y
  have hx : IsNbhd x (f ⁻¹' K) := ⟨hK.1.preimage hf, hK.2⟩
  obtain ⟨M, hM, hxM, hMK⟩ := hN x _ hx
  exact ⟨M, hM, ⟨x, hxM, rfl⟩, Set.image_subset_iff.2 hMK⟩

/-- In a compact Hausdorff space that is a continuous image of a space with network `𝒩`, two
distinct points lie in images `f '' M`, `f '' N` (with `M, N ∈ 𝒩`) whose closures are disjoint. -/
private theorem exists_net_pair_of_ne {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] [RegularSpace Y] {𝒩 : Set (Set X)} (hN : IsNetwork 𝒩) {f : X → Y}
    (hf : Continuous f) (hsurj : Function.Surjective f) {y z : Y} (hyz : y ≠ z) :
    ∃ M ∈ 𝒩, ∃ N ∈ 𝒩, y ∈ f '' M ∧ z ∈ f '' N ∧
      Disjoint (closure (f '' M)) (closure (f '' N)) := by
  obtain ⟨U, V, hU, hV, hyU, hzV, hUV⟩ := t2_separation hyz
  obtain ⟨K₁, hK₁, hK₁c, hK₁U⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hyU)
  obtain ⟨K₂, hK₂, hK₂c, hK₂V⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hzV)
  obtain ⟨M, hM, hyM, hMK⟩ := exists_net_image_subset hN hf hsurj
    (⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hK₁⟩ : IsNbhd y (interior K₁))
  obtain ⟨N, hN', hzN, hNK⟩ := exists_net_image_subset hN hf hsurj
    (⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hK₂⟩ : IsNbhd z (interior K₂))
  have hcM : closure (f '' M) ⊆ K₁ := closure_minimal (hMK.trans interior_subset) hK₁c
  have hcN : closure (f '' N) ⊆ K₂ := closure_minimal (hNK.trans interior_subset) hK₂c
  exact ⟨M, hM, N, hN', hyM, hzN, Disjoint.mono hcM hcN (Disjoint.mono hK₁U hK₂V hUV)⟩

/-- A continuous injection cannot increase the weight: pulling back a base of the target along an
embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding_net_aux {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- Finite case: if the network `𝒩` is finite, then the compact Hausdorff image `Y` is finite and
discrete, and `weight Y ≤ |𝒩|`. The map `y ↦ {M ∈ 𝒩 : y ∈ f '' M}` is injective, and each point
of `Y` is isolated by the image of a network member. -/
private theorem weight_le_mk_of_finite_net {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] {𝒩 : Set (Set X)} (hN : IsNetwork 𝒩) {f : X → Y}
    (hf : Continuous f) (hsurj : Function.Surjective f) [Finite 𝒩] :
    weight Y ≤ Cardinal.mk 𝒩 := by
  have hinj : Function.Injective (fun y : Y => ({M : 𝒩 | y ∈ f '' (M : Set X)} : Set 𝒩)) := by
    intro y z hyz
    by_contra hne
    obtain ⟨M, hM, hyM, hMK⟩ := exists_net_image_subset hN hf hsurj
      (⟨isOpen_compl_singleton, Set.mem_compl_singleton_iff.2 hne⟩ : IsNbhd y {z}ᶜ)
    have hzM : z ∉ f '' M := fun h => Set.mem_compl_singleton_iff.1 (hMK h) rfl
    have h2 : ({M' : 𝒩 | y ∈ f '' (M' : Set X)} : Set 𝒩) =
        {M' : 𝒩 | z ∈ f '' (M' : Set X)} := hyz
    have h3 : y ∈ f '' M ↔ z ∈ f '' M := Set.ext_iff.1 h2 ⟨M, hM⟩
    exact hzM (h3.1 hyM)
  have : Finite Y := Finite.of_injective _ hinj
  have : DiscreteTopology Y := Finite.instDiscreteTopology
  have hloc : ∀ y : Y, ∃ M ∈ 𝒩, y ∈ f '' M ∧ f '' M ⊆ {y} := fun y =>
    exists_net_image_subset hN hf hsurj (⟨isOpen_discrete _, rfl⟩ : IsNbhd y {y})
  choose M hMB hyM hMsub using hloc
  have hinjM : Function.Injective (fun y : Y => (⟨M y, hMB y⟩ : 𝒩)) := by
    intro y z h
    have hMeq : M y = M z := congrArg Subtype.val h
    have hz : z ∈ f '' M y := by
      rw [hMeq]
      exact hyM z
    exact (Set.mem_singleton_iff.1 (hMsub y hz)).symm
  have hrange : {s : Set Y | ∃ x, s = {x}} = Set.range (singleton : Y → Set Y) :=
    Set.ext fun s => ⟨fun ⟨x, hx⟩ => ⟨x, hx.symm⟩, fun ⟨x, hx⟩ => ⟨x, hx.symm⟩⟩
  calc weight Y ≤ Cardinal.mk {s : Set Y | ∃ x, s = {x}} :=
        weight_le_mk (isBase_iff_isTopologicalBasis.2 (isTopologicalBasis_singletons Y))
    _ = Cardinal.mk (Set.range (singleton : Y → Set Y)) := by rw [hrange]
    _ ≤ Cardinal.mk Y := Cardinal.mk_range_le
    _ ≤ Cardinal.mk 𝒩 := Cardinal.mk_le_of_injective hinjM

/-- Infinite case: the compact Hausdorff image `Y` embeds into a product of at most `m = |𝒩|`
copies of `ℝ`, where `m` is the (infinite) cardinality of the network `𝒩` of `X`. The coordinates
are Urysohn functions attached to pairs of network members with disjoint closed images. -/
private theorem weight_le_mk_of_infinite_net {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {𝒩 : Set (Set X)} (hN : IsNetwork 𝒩)
    {f : X → Y} (hf : Continuous f) (hsurj : Function.Surjective f)
    (hinf : Cardinal.aleph0 ≤ Cardinal.mk 𝒩) :
    weight Y ≤ Cardinal.mk 𝒩 := by
  -- the index set: pairs of members of `𝒩` whose images have disjoint closures
  let S : Set (Set X × Set X) :=
    {p | p.1 ∈ 𝒩 ∧ p.2 ∈ 𝒩 ∧ Disjoint (closure (f '' p.1)) (closure (f '' p.2))}
  have hS : Cardinal.mk S ≤ Cardinal.mk 𝒩 := by
    have h1 : Cardinal.mk S ≤ Cardinal.mk ↥(𝒩 ×ˢ 𝒩) :=
      Cardinal.mk_le_mk_of_subset (fun p hp => ⟨hp.1, hp.2.1⟩)
    have h2 : Cardinal.mk ↥(𝒩 ×ˢ 𝒩) = Cardinal.mk 𝒩 * Cardinal.mk 𝒩 := by
      rw [Cardinal.mk_congr (Equiv.Set.prod 𝒩 𝒩), Cardinal.mk_prod]
      simp only [Cardinal.lift_id]
    calc Cardinal.mk S ≤ Cardinal.mk ↥(𝒩 ×ˢ 𝒩) := h1
      _ = Cardinal.mk 𝒩 * Cardinal.mk 𝒩 := h2
      _ = Cardinal.mk 𝒩 := Cardinal.mul_eq_self hinf
  have hdisj : ∀ p : S, Disjoint (closure (f '' p.1.1)) (closure (f '' p.1.2)) :=
    fun p => p.2.2.2
  -- Urysohn functions: `0` on the closure of the first image, `1` on the closure of the second
  choose g hg0 hg1 _ using fun p : S => exists_continuous_zero_one_of_isClosed
    (s := closure (f '' p.1.1)) (t := closure (f '' p.1.2)) isClosed_closure isClosed_closure
    (hdisj p)
  let G : Y → (↥S → ULift.{u} ℝ) := fun y p => ULift.up (g p y)
  have hGc : Continuous G := continuous_pi fun p => continuous_uliftUp.comp (g p).continuous
  have hGi : Function.Injective G := by
    intro y z h
    by_contra hne
    obtain ⟨M, hM, N, hN', hyM, hzN, hMN⟩ := exists_net_pair_of_ne hN hf hsurj hne
    let p : S := ⟨(M, N), hM, hN', hMN⟩
    have h2 : g p y = g p z := congrArg ULift.down (congrFun h p)
    have hy0 : g p y = 0 := hg0 p (subset_closure hyM)
    have hz1 : g p z = 1 := hg1 p (subset_closure hzN)
    rw [hy0, hz1] at h2
    exact zero_ne_one h2
  have hemb : Topology.IsEmbedding G := (hGc.isClosedEmbedding hGi).isEmbedding
  have hwU : weight (ULift.{u} ℝ) ≤ Cardinal.aleph0 := secondCountable_iff.2 inferInstance
  calc weight Y ≤ weight (↥S → ULift.{u} ℝ) := weight_le_of_isEmbedding_net_aux hemb
    _ ≤ Cardinal.mk 𝒩 :=
      weight_pi_le_of_forall_weight_le (S := ↥S) (X := fun _ : ↥S => ULift.{u} ℝ) hinf
        (fun _ => hwU.trans hinf) hS

/-- Engelking 3.1.D.nw-stronger-inequality. Under the hypotheses of the preceding theorem (3.1.22):
if a compact space `Y` is a continuous image of a space `X`, then the weight of `Y` is at most the
network weight of `X`. This strengthens the bound `w(Y) ≤ w(X)`, since `nw(X) ≤ w(X)`. -/
theorem weight_le_networkWeight_of_continuous_image {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f)
    (hY : IsCompactSpace Y) :
    weight Y ≤ networkWeight X := by
  obtain ⟨hT2, hcs⟩ := hY
  obtain ⟨𝒩, hN, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  rw [← hcard]
  rcases lt_or_ge (Cardinal.mk 𝒩) Cardinal.aleph0 with hfin | hinf
  · have : Finite 𝒩 := Cardinal.lt_aleph0_iff_finite.1 hfin
    exact weight_le_mk_of_finite_net hN hf hsurj
  · exact weight_le_mk_of_infinite_net hN hf hsurj hinf

end Engelking

end I3_1_D_nw_stronger_inequality

section I3_2_4

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.2.4 (Tychonoff theorem, one direction and the converse): a Cartesian product of
non-empty spaces is compact (in Engelking's sense: Hausdorff, and every open cover has a finite
subcover) if and only if every factor is compact. -/
theorem isCompactSpace_pi_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsCompactSpace (∀ s, X s) ↔ ∀ s, IsCompactSpace (X s) := by
  classical
  constructor
  · -- Each factor is Hausdorff (2.3.11) and is a continuous surjective image of the product.
    intro h s
    obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp h
    have hP : Nonempty (∀ t, X t) := ⟨fun t => (hne t).some⟩
    have : ∀ t, Nonempty (X t) := hne
    refine isCompactSpace_iff.mpr ⟨t2Space_of_pi_t2Space hP hT2 s, ?_⟩
    exact Function.Surjective.compactSpace (continuous_apply s) (Function.surjective_eval s)
  · -- The product of compact Hausdorff factors is Hausdorff (2.3.11) and compact (Tychonoff).
    intro h
    have hT2 : T2Space (∀ s, X s) := t2Space_pi (fun s => (isCompactSpace_iff.mp (h s)).1)
    have hC : ∀ s, CompactSpace (X s) := fun s => (isCompactSpace_iff.mp (h s)).2
    have : ∀ s, CompactSpace (X s) := hC
    exact isCompactSpace_iff.mpr ⟨hT2, inferInstance⟩

end Engelking

end I3_2_4

section I3_2_10

open Set Topology
open scoped Classical
namespace Engelking

universe u v

/-! Helper results for the Wallace theorem.

The finite case is proved by induction on a finset `F` of coordinates. The coordinates outside `F`
are assumed to be singletons. Splitting off one coordinate `a` uses the two-factor tube lemma
for `X a × (product)`, with the rest of the product replaced by a compact set in which the
coordinate `a` is pinned to a point. -/

private theorem wallace_aux_I3_2_10 {ι : Type u} {X : ι → Type v} [∀ s, TopologicalSpace (X s)]
    [Fintype ι] (F : Finset ι) :
    ∀ A : ∀ s, Set (X s), (∀ s, IsCompact (A s)) → (∀ s ∉ F, ∃ c, A s = {c}) →
      (pi univ A).Nonempty → ∀ W : Set (∀ s, X s), IsOpen W → pi univ A ⊆ W →
      ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧ pi univ A ⊆ pi univ U ∧ pi univ U ⊆ W := by
  classical
  refine Finset.induction_on F ?_ ?_
  · intro A _ hsing hne W hW hAW
    obtain ⟨x0, hx0⟩ := hne
    obtain ⟨u, hu, huW⟩ := (isOpen_pi_iff'.mp hW) x0 (hAW hx0)
    refine ⟨u, fun s => (hu s).1, ?_, huW⟩
    intro y hy
    rw [Set.mem_univ_pi] at hy hx0 ⊢
    intro s
    obtain ⟨c, hc⟩ := hsing s (Finset.notMem_empty s)
    have h1 : x0 s ∈ ({c} : Set (X s)) := hc ▸ hx0 s
    have h2 : y s ∈ ({c} : Set (X s)) := hc ▸ hy s
    rw [Set.mem_singleton_iff.mp h2, ← Set.mem_singleton_iff.mp h1]
    exact (hu s).2
  · intro a F ha ih A hA hsing hne W hW hAW
    obtain ⟨x0, hx0⟩ := hne
    have hx0A : ∀ s, x0 s ∈ A s := fun s => Set.mem_univ_pi.mp hx0 s
    obtain ⟨B, hBdef⟩ : ∃ B : ∀ s, Set (X s), B = Function.update A a {x0 a} := ⟨_, rfl⟩
    have hBa : B a = {x0 a} := by rw [hBdef, Function.update_self]
    have hBs : ∀ s, s ≠ a → B s = A s := fun s hs => by
      rw [hBdef, Function.update_of_ne hs]
    have hBc : ∀ s, IsCompact (B s) := by
      intro s
      by_cases hs : s = a
      · rw [hs, hBa]; exact isCompact_singleton
      · rw [hBs s hs]; exact hA s
    have hBsing : ∀ s ∉ F, ∃ c, B s = {c} := by
      intro s hs
      by_cases h : s = a
      · exact ⟨x0 s, by rw [h, hBa]⟩
      · obtain ⟨c, hc⟩ := hsing s (by simp [h, hs])
        exact ⟨c, by rw [hBs s h, hc]⟩
    have hx0B : x0 ∈ pi univ B := by
      rw [Set.mem_univ_pi]
      intro s
      by_cases h : s = a
      · rw [h, hBa]; exact Set.mem_singleton _
      · rw [hBs s h]; exact hx0A s
    have hψ : Continuous (fun p : X a × (∀ s, X s) => Function.update p.2 a p.1) :=
      continuous_snd.update a continuous_fst
    have hp : A a ×ˢ pi univ B ⊆
        (fun p : X a × (∀ s, X s) => Function.update p.2 a p.1) ⁻¹' W := by
      rintro ⟨z, y⟩ ⟨hz, hy⟩
      show Function.update y a z ∈ W
      apply hAW
      rw [Set.mem_univ_pi]
      intro s
      by_cases h : s = a
      · rw [h, Function.update_self]; exact hz
      · rw [Function.update_of_ne h]
        have := Set.mem_univ_pi.mp hy s
        rw [hBs s h] at this
        exact this
    obtain ⟨V1, V2, hV1, hV2, hAV1, hBV2, hV12⟩ :=
      generalized_tube_lemma (hA a) (isCompact_univ_pi hBc) (hW.preimage hψ) hp
    obtain ⟨U', hU'o, hBU', hU'V2⟩ := ih B hBc hBsing ⟨x0, hx0B⟩ V2 hV2 hBV2
    refine ⟨Function.update U' a V1, ?_, ?_, ?_⟩
    · intro s
      by_cases h : s = a
      · rw [h, Function.update_self]; exact hV1
      · rw [Function.update_of_ne h]; exact hU'o s
    · intro x hx
      rw [Set.mem_univ_pi] at hx ⊢
      intro s
      by_cases h : s = a
      · rw [h, Function.update_self]; exact hAV1 (hx a)
      · rw [Function.update_of_ne h]
        have hyB : Function.update x a (x0 a) ∈ pi univ B := by
          rw [Set.mem_univ_pi]
          intro t
          by_cases ht : t = a
          · rw [ht, Function.update_self, hBa]; exact Set.mem_singleton _
          · rw [Function.update_of_ne ht, hBs t ht]; exact hx t
        have := Set.mem_univ_pi.mp (hBU' hyB) s
        rwa [Function.update_of_ne h] at this
    · intro y hy
      rw [Set.mem_univ_pi] at hy
      have hyV1 : y a ∈ V1 := by
        have := hy a
        rwa [Function.update_self] at this
      have hy' : Function.update y a (x0 a) ∈ V2 := by
        apply hU'V2
        rw [Set.mem_univ_pi]
        intro t
        by_cases ht : t = a
        · rw [ht, Function.update_self]
          exact Set.mem_univ_pi.mp (hBU' hx0B) a
        · rw [Function.update_of_ne ht]
          have := hy t
          rwa [Function.update_of_ne ht] at this
      have hk : Function.update (Function.update y a (x0 a)) a (y a) ∈ W :=
        hV12 (Set.mk_mem_prod hyV1 hy')
      rwa [Function.update_idem, Function.update_eq_self] at hk

private theorem wallace_fin {ι : Type u} [Fintype ι] {X : ι → Type v}
    [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s)) (W : Set (∀ s, X s)) (hW : IsOpen W)
    (hAW : pi univ A ⊆ W) (hne : (pi univ A).Nonempty) :
    ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧ pi univ A ⊆ pi univ U ∧ pi univ U ⊆ W :=
  wallace_aux_I3_2_10 Finset.univ A hA (fun s hs => absurd (Finset.mem_univ s) hs) hne W hW hAW

/-- Extension of a point of the coordinates in `F` to a full point, using `x0` outside `F`. -/
private noncomputable def extF {S : Type u} {X : S → Type v} (F : Finset S) (x0 : ∀ s, X s)
    (z : ∀ t : F, X t.1) : ∀ s, X s :=
  fun s => if h : s ∈ F then z ⟨s, h⟩ else x0 s

private theorem continuous_extF {S : Type u} {X : S → Type v} [∀ s, TopologicalSpace (X s)]
    (F : Finset S) (x0 : ∀ s, X s) : Continuous (extF F x0) := by
  refine continuous_pi fun s => ?_
  by_cases h : s ∈ F
  · simp only [extF, h, ↓reduceDIte]
    exact continuous_apply _
  · simp only [extF, h, ↓reduceDIte]
    exact continuous_const

/-- Engelking 3.2.10 (Wallace's theorem). Let each `A s` be a compact subset of `X s`. If `W` is an
open subset of the product `∏ X s` containing `∏ A s`, then there are open sets `U s ⊆ X s` which
differ from the whole space for only finitely many indices, and which satisfy
`∏ A s ⊆ ∏ U s ⊆ W`. -/
theorem exists_open_pi_between_of_isCompact_of_isOpen_superset
    {S : Type u} {X : S → Type v} [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s))
    (W : Set (∀ s, X s)) (hW : IsOpen W) (hAW : Set.pi univ A ⊆ W) :
    ∃ U : ∀ s, Set (X s),
      (∀ s, IsOpen (U s)) ∧
      Set.Finite {s : S | U s ≠ univ} ∧
      Set.pi univ A ⊆ Set.pi univ U ∧
      Set.pi univ U ⊆ W := by
  by_cases hne : (pi univ A).Nonempty
  · obtain ⟨x0, hx0⟩ := hne
    have hx0A : ∀ s, x0 s ∈ A s := fun s => Set.mem_univ_pi.mp hx0 s
    -- Each point of `∏ A s` has a basic neighbourhood inside `W` depending on finitely many
    -- coordinates.
    have key : ∀ x : ↥(pi univ A), ∃ (I : Finset S) (u : ∀ s, Set (X s)),
        (∀ s ∈ I, IsOpen (u s) ∧ x.1 s ∈ u s) ∧
          ∀ y : (∀ s, X s), (∀ s ∈ I, y s ∈ u s) → y ∈ W := by
      rintro ⟨x, hx⟩
      obtain ⟨I, u, hIu, hsub⟩ := (isOpen_pi_iff.mp hW) x (hAW hx)
      exact ⟨I, u, hIu, fun y hy =>
        hsub (Set.mem_pi.mpr fun s hs => hy s (Finset.mem_coe.mp hs))⟩
    choose I u hIu hsub using key
    obtain ⟨O, hO⟩ : ∃ O : ↥(pi univ A) → Set (∀ s, X s),
        ∀ x y, y ∈ O x ↔ ∀ s ∈ I x, y s ∈ u x s :=
      ⟨fun x => {y | ∀ s ∈ I x, y s ∈ u x s}, fun x y => Iff.rfl⟩
    have hOo : ∀ x, IsOpen (O x) := by
      intro x
      have hEq : O x = ⋂ s ∈ I x, (fun y : (∀ s, X s) => y s) ⁻¹' u x s := by
        ext y
        simp only [Set.mem_iInter, Set.mem_preimage, hO]
      rw [hEq]
      exact isOpen_biInter_finset fun s hs => (hIu x s hs).1.preimage (continuous_apply s)
    have hcov : pi univ A ⊆ ⋃ x, O x := by
      intro y hy
      exact Set.mem_iUnion.mpr ⟨⟨y, hy⟩, (hO _ _).mpr fun s hs => (hIu ⟨y, hy⟩ s hs).2⟩
    obtain ⟨t, ht⟩ := (isCompact_univ_pi hA).elim_finite_subcover O hOo hcov
    obtain ⟨F, hF⟩ : ∃ F : Finset S, F = t.biUnion I := ⟨_, rfl⟩
    obtain ⟨G, hG⟩ : ∃ G : Set (∀ s, X s), G = ⋃ x ∈ t, O x := ⟨_, rfl⟩
    have hAG : pi univ A ⊆ G := by rw [hG]; exact ht
    have hGo : IsOpen G := by
      rw [hG]; exact isOpen_iUnion fun x => isOpen_iUnion fun _ => hOo x
    have hGW : G ⊆ W := by
      rw [hG]
      exact Set.iUnion₂_subset fun x _ y hy => hsub x y ((hO x y).mp hy)
    -- `G` only depends on coordinates in `F`.
    have hcyl : ∀ y y' : (∀ s, X s), (∀ s ∈ F, y s = y' s) → y ∈ G → y' ∈ G := by
      intro y y' hyy hy
      rw [hG] at hy ⊢
      obtain ⟨x, hx, hyx⟩ := Set.mem_iUnion₂.mp hy
      refine Set.mem_iUnion₂.mpr ⟨x, hx, (hO x y').mpr fun s hs => ?_⟩
      have hsF : s ∈ F := by
        rw [hF]; exact Finset.subset_biUnion_of_mem I hx hs
      rw [← hyy s hsF]
      exact (hO x y).mp hyx s hs
    have hWF : IsOpen (extF F x0 ⁻¹' G) := hGo.preimage (continuous_extF F x0)
    have hsubF : pi univ (fun s : ↥F => A s.1) ⊆ extF F x0 ⁻¹' G := by
      intro z hz
      show extF F x0 z ∈ G
      apply hAG
      rw [Set.mem_univ_pi]
      intro s
      dsimp only [extF]
      by_cases h : s ∈ F
      · rw [dite_eq_left h]; exact Set.mem_univ_pi.mp hz ⟨s, h⟩
      · rw [dite_eq_right h]; exact hx0A s
    -- Finite case on the coordinates in `F`.
    obtain ⟨UF, hUFo, hAUF, hUFW⟩ :=
      wallace_fin (ι := ↥F) (X := fun s : ↥F => X s.1) (fun s : ↥F => A s.1)
        (fun s => hA s.1) (extF F x0 ⁻¹' G) hWF hsubF
        ⟨fun s => x0 s.1, Set.mem_univ_pi.mpr fun s => hx0A s.1⟩
    refine ⟨fun s => if h : s ∈ F then UF ⟨s, h⟩ else Set.univ, ?_, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      by_cases h : s ∈ F
      · rw [dite_eq_left h]; exact hUFo _
      · rw [dite_eq_right h]; exact isOpen_univ
    · refine (Finset.finite_toSet F).subset ?_
      intro s hs
      rw [Finset.mem_coe]
      by_contra h
      dsimp only at hs
      exact hs (dite_eq_right h)
    · intro x hx
      rw [Set.mem_univ_pi] at hx ⊢
      intro s
      by_cases h : s ∈ F
      · rw [dite_eq_left h]
        have hz : (fun t : ↥F => x t.1) ∈ pi univ (fun t : ↥F => A t.1) :=
          Set.mem_univ_pi.mpr fun t => hx t.1
        exact Set.mem_univ_pi.mp (hAUF hz) ⟨s, h⟩
      · rw [dite_eq_right h]; exact Set.mem_univ _
    · intro y hy
      rw [Set.mem_univ_pi] at hy
      have hz : (fun t : ↥F => y t.1) ∈ pi univ UF := by
        rw [Set.mem_univ_pi]
        intro t
        have h1 := hy t.1
        rw [dite_eq_left t.2] at h1
        exact h1
      have hG' : extF F x0 (fun t : ↥F => y t.1) ∈ G := hUFW hz
      have hyG : y ∈ G := hcyl (extF F x0 (fun t : ↥F => y t.1)) y (fun s hs => by
          dsimp only [extF]
          rw [dite_eq_left hs]) hG'
      exact hGW hyG
  · -- The product of the `A s` is empty, so some `A s0` is empty and `U s0 = ∅` works.
    have hempty : pi univ A = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
    obtain ⟨s0, -⟩ := Set.pi_eq_empty_iff.mp hempty
    refine ⟨Function.update (fun s => (univ : Set (X s))) s0 ∅, ?_, ?_, ?_, ?_⟩
    · intro s
      rcases eq_or_ne s s0 with h | h
      · rw [h, Function.update_self]; exact isOpen_empty
      · rw [Function.update_of_ne h]; exact isOpen_univ
    · refine (Set.finite_singleton s0).subset ?_
      intro s hs
      rcases eq_or_ne s s0 with h | h
      · exact Set.mem_singleton_iff.mpr h
      · exact (hs (by rw [Function.update_of_ne h])).elim
    · rw [hempty]; exact Set.empty_subset _
    · intro y hy
      rw [Set.mem_univ_pi] at hy
      have := hy s0
      rw [Function.update_self] at this
      simp at this

end Engelking

end I3_2_10

section I3_2_11

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.11 (Alexandroff). If `E` is a closed equivalence relation on a compact space
`X`, then the quotient space `X/E` is Hausdorff. -/
theorem t2Space_quotient_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    T2Space (Quotient E) := by
  -- Engelking compact spaces are Hausdorff, and the quotient is closed-image of a normal space.
  have hXn : IsNormalSpace X := isNormalSpace_of_isCompactSpace hX
  have hYn : IsNormalSpace (Quotient E) :=
    isNormalSpace_of_isClosedMapping_surjective X (Quotient E) (Quotient.mk E) hE
      Quotient.mk_surjective hXn
  -- A normal T1 space is Hausdorff.
  have : T4Space (Quotient E) := (isNormalSpace_iff_t4Space).1 hYn
  exact inferInstance

/-- Engelking 3.2.11 (Alexandroff). If `E` is a closed equivalence relation on a compact space
`X`, then the quotient space `X/E` is compact (in Engelking's sense, so Hausdorff as well). -/
theorem isCompactSpace_quotient_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    IsCompactSpace (Quotient E) := by
  have := (t2Space_quotient_of_isClosedEquivalence hX hE)
  refine isCompactSpace_iff.mpr ⟨inferInstance, ?_⟩
  exact (isCompactSpace_of_continuous_surjective_image hX (Quotient.mk E)
    continuous_quotient_mk' Quotient.mk_surjective).2

/-- Engelking 3.2.11 (Alexandroff). For a closed equivalence relation `E` on a compact space `X`,
the natural mapping `q : X → X/E` is continuous. -/
theorem continuous_quotient_mk_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    Continuous (Quotient.mk E) := by
  -- Continuity is part of the definition of a closed relation; compactness is not needed.
  have _ := hX
  exact hE.1

/-- Engelking 3.2.11 (Alexandroff). For a closed equivalence relation `E` on a compact space `X`,
the natural mapping `q : X → X/E` maps `X` onto `X/E`. -/
theorem surjective_quotient_mk_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    Function.Surjective (Quotient.mk E) := by
  have _ := hX
  have _ := hE
  exact Quotient.mk_surjective

/-- Engelking 3.2.11 (Alexandroff). For a closed equivalence relation `E` on a compact space `X`,
the equivalence relation of the natural mapping `q : X → X/E` is `E` itself. -/
theorem setoid_ker_quotient_mk_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    Setoid.ker (Quotient.mk E) = E := by
  have _ := hX
  have _ := hE
  exact Setoid.ker_mk_eq E

/-- Engelking 3.2.11 (Alexandroff, uniqueness). Let `E` be a closed equivalence relation on a
compact space `X`, and let `f : X → Y` be a continuous map onto a Hausdorff space `Y` with
`E(f) = E`. Then there is a homeomorphism `h : X/E → Y` with `h ∘ q = f`, so the pair `(Y, f)`
is the quotient space with its natural mapping, up to homeomorphism. -/
theorem exists_homeomorph_comp_quotient_mk_eq_of_isClosedEquivalence
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X) {E : Setoid X}
    (hE : IsClosedEquivalence E) {Y : Type v} [TopologicalSpace Y] [T2Space Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f)
    (hker : Setoid.ker f = E) :
    ∃ h : Quotient E ≃ₜ Y, ∀ x : X, h (Quotient.mk E x) = f x := by
  -- Identify `E` with `E(f)`; then the induced bijection is a continuous bijection of a compact
  -- space onto a Hausdorff space, hence a homeomorphism.
  subst hker
  have : CompactSpace (Quotient (Setoid.ker f)) := (isCompactSpace_quotient_of_isClosedEquivalence hX hE).2
  have hc : Continuous (Setoid.kerLift f) := Continuous.quotient_lift hf (fun a b h => h)
  have hsurj' : Function.Surjective (Setoid.kerLift f) := by
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    exact ⟨Quotient.mk _ x, rfl⟩
  let e : Quotient (Setoid.ker f) ≃ Y :=
    Equiv.ofBijective (Setoid.kerLift f) ⟨Setoid.kerLift_injective f, hsurj'⟩
  have he : Continuous e := hc
  exact ⟨Continuous.homeoOfEquivCompactToT2 he, fun x => rfl⟩

/-- Engelking 3.2.11 (Alexandroff, converse). If `f : X → Y` is a continuous map of a compact
space `X` onto a Hausdorff space `Y`, then the equivalence relation `E(f)` is closed. -/
theorem isClosedEquivalence_setoid_ker_of_continuous_surjective
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    {Y : Type v} [TopologicalSpace Y] [T2Space Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    IsClosedEquivalence (Setoid.ker f) := by
  -- Surjectivity is not needed for this direction.
  have _ := hsurj
  -- A continuous closed-mapping argument: the saturation of a closed set is the preimage of
  -- its (closed) image.
  have hcl : IsClosedMapping f := isClosedMapping_of_isCompactSpace_of_t2Space hX inferInstance f hf
  refine isClosedEquivalence_iff_union.2 ?_
  intro A hA
  have hset : {x | ∃ a ∈ A, Setoid.ker f a x} = f ⁻¹' (f '' A) := by
    ext x
    simp only [mem_ofPred_eq, mem_preimage, mem_image, Setoid.ker_def]
  rw [hset]
  exact (hcl.2 A hA).preimage hf

end Engelking

end I3_2_11

section I3_2_12

open Set Topology
namespace Engelking

/-- The equivalence relation of an injective map is the equality relation. -/
private theorem setoid_ker_eq_bot_of_injective_aux {X Y : Type*} {f : X → Y}
    (hf : Function.Injective f) : Setoid.ker f = ⊥ :=
  Setoid.ker_eq_bot_iff.2 hf

/-- The equality relation on any space is a closed equivalence relation: the saturation of a
closed set under equality is the set itself. -/
private theorem isClosedEquivalence_bot_aux (X : Type*) [TopologicalSpace X] :
    IsClosedEquivalence (⊥ : Setoid X) := by
  refine isClosedEquivalence_iff_union.2 fun A hA => ?_
  have h : {x | ∃ a ∈ A, (⊥ : Setoid X) a x} = A := by
    ext x
    simp
  rw [h]
  exact hA

/-- The cardinal of the closed unit interval is the continuum. -/
private theorem unitInterval_infinite_aux : Infinite unitInterval :=
  Cardinal.infinite_iff.2 (by rw [Cardinal.mk_unitInterval]; exact Cardinal.aleph0_le_continuum)

/-- Engelking 3.2.12. Let `X = D(𝔠)` be the discrete space of cardinality the continuum. Any two
injective maps `f₁ : X → I` and `f₂ : X → I ⊕ {2}` determine the same equivalence relation. -/
theorem setoid_ker_eq_of_injective_discreteSpace_continuum
    (f₁ : DiscreteSpace Cardinal.continuum.{0} → unitInterval)
    (f₂ : DiscreteSpace Cardinal.continuum.{0} → unitInterval ⊕ Unit)
    (hinj₁ : Function.Injective f₁) (hinj₂ : Function.Injective f₂) :
    Setoid.ker f₁ = Setoid.ker f₂ := by
  rw [setoid_ker_eq_bot_of_injective_aux hinj₁, setoid_ker_eq_bot_of_injective_aux hinj₂]

/-- Engelking 3.2.12. For an injective map `f₁ : D(𝔠) → I`, the equivalence relation `E(f₁)`
is the equality relation on `D(𝔠)`. -/
theorem setoid_ker_eq_bot_of_injective_discreteSpace_continuum
    (f₁ : DiscreteSpace Cardinal.continuum.{0} → unitInterval)
    (hinj₁ : Function.Injective f₁) :
    Setoid.ker f₁ = ⊥ :=
  setoid_ker_eq_bot_of_injective_aux hinj₁

/-- Engelking 3.2.12. For an injective map `f₂ : D(𝔠) → I ⊕ {2}`, the equivalence relation `E(f₂)`
is the equality relation on `D(𝔠)`. -/
theorem setoid_ker_eq_bot_of_injective_discreteSpace_continuum_sum_unit
    (f₂ : DiscreteSpace Cardinal.continuum.{0} → unitInterval ⊕ Unit)
    (hinj₂ : Function.Injective f₂) :
    Setoid.ker f₂ = ⊥ :=
  setoid_ker_eq_bot_of_injective_aux hinj₂

/-- Engelking 3.2.12. There are one-to-one maps of `D(𝔠)` onto `I` and onto `I ⊕ {2}`, so the
closed equivalence relation above is determined by mappings onto the two distinct compact spaces. -/
theorem exists_bijective_discreteSpace_continuum :
    (∃ f₁ : DiscreteSpace Cardinal.continuum.{0} → unitInterval, Function.Bijective f₁) ∧
      ∃ f₂ : DiscreteSpace Cardinal.continuum.{0} → unitInterval ⊕ Unit, Function.Bijective f₂ := by
  have hI : Cardinal.mk (DiscreteSpace Cardinal.continuum.{0}) = Cardinal.mk unitInterval := by
    rw [mk_discreteSpace, Cardinal.mk_unitInterval]
  have hS : Cardinal.mk (DiscreteSpace Cardinal.continuum.{0}) = Cardinal.mk (unitInterval ⊕ Unit) := by
    rw [mk_discreteSpace, Cardinal.mk_sum, Cardinal.mk_unitInterval]
    simp only [Cardinal.lift_id, Cardinal.mk_unit]
    exact (Cardinal.add_one_eq Cardinal.aleph0_le_continuum).symm
  obtain ⟨e₁⟩ := Cardinal.eq.1 hI
  obtain ⟨e₂⟩ := Cardinal.eq.1 hS
  exact ⟨⟨e₁, e₁.bijective⟩, ⟨e₂, e₂.bijective⟩⟩

/-- Engelking 3.2.12. The equality relation on the discrete space `D(𝔠)` is a closed equivalence
relation. -/
theorem isClosedEquivalence_bot_discreteSpace_continuum :
    IsClosedEquivalence (⊥ : Setoid (DiscreteSpace Cardinal.continuum.{0})) :=
  isClosedEquivalence_bot_aux _

/-- Engelking 3.2.12. The closed unit interval `I` is a compact space in Engelking's sense. -/
theorem isCompactSpace_unitInterval_example3212 : IsCompactSpace unitInterval :=
  ⟨inferInstance, inferInstance⟩

/-- Engelking 3.2.12. The sum `I ⊕ {2}` of the closed unit interval and a one-point space is a compact
space in Engelking's sense. The sum is written as the two-summand disjoint sum `I ⊕ Unit`. -/
theorem isCompactSpace_unitInterval_sum_unit :
    IsCompactSpace (unitInterval ⊕ Unit) :=
  ⟨inferInstance, inferInstance⟩

/-- Engelking 3.2.12. The compact spaces `I` and `I ⊕ {2}` are not homeomorphic, so the two mappings
of the example are onto distinct compact spaces. The sum is written as `I ⊕ Unit`. -/
theorem not_nonempty_homeomorph_unitInterval_sum_unit :
    ¬ Nonempty (unitInterval ≃ₜ (unitInterval ⊕ Unit)) := by
  rintro ⟨h⟩
  have hcl : IsClopen (h ⁻¹' range (Sum.inr : Unit → unitInterval ⊕ Unit)) :=
    isClopen_range_inr.preimage h.continuous
  have hsub := isPreconnected_univ.subset_isClopen hcl
    ⟨h.symm (Sum.inr ()), mem_univ _, ⟨(), by simp⟩⟩
  have hx := hsub (mem_univ (h.symm (Sum.inl 0)))
  obtain ⟨u, hu⟩ := hx
  simp at hu

/-- Engelking 3.2.12. Let `Y` be the closed interval `I` with the topology of Example 1.2.6. The
identity-valued map `f : I → Y`, `f(x) = x`, is continuous. -/
theorem continuous_unitInterval_to_example126Space :
    Continuous (toExample126Space unitInterval) := by
  have := unitInterval_infinite_aux
  refine continuous_iff_isClosed.2 fun F hF => ?_
  have hFc : F ∈ finiteClosedFamily unitInterval :=
    ((finiteClosedFamily_closedFamilyAxioms (X := unitInterval)).isClosed_topologyOfClosedSets_iff).mp hF
  show IsClosed ((id : unitInterval → unitInterval) ⁻¹' F)
  rcases hFc with hfin | huniv
  · exact hfin.isClosed
  · have hF' : F = univ := huniv
    subst hF'
    exact isClosed_univ

/-- Engelking 3.2.12. The continuous map `f : I → Y`, `f(x) = x`, and the identity of `I` determine the
same equivalence relation on `I`, namely the equality relation. -/
theorem setoid_ker_example126Space_eq_setoid_ker_id :
    Setoid.ker (toExample126Space unitInterval) =
      Setoid.ker (id : unitInterval → unitInterval) := by
  rw [setoid_ker_eq_bot_of_injective_aux (f := toExample126Space unitInterval) (fun _ _ h => h),
    setoid_ker_eq_bot_of_injective_aux (f := (id : unitInterval → unitInterval))
      Function.injective_id]

/-- Engelking 3.2.12. The equality relation on the closed interval `I` is a closed equivalence
relation, as determined by the identity of `I`. -/
theorem isClosedEquivalence_setoid_ker_id_unitInterval :
    IsClosedEquivalence (Setoid.ker (id : unitInterval → unitInterval)) := by
  rw [setoid_ker_eq_bot_of_injective_aux (f := (id : unitInterval → unitInterval))
    Function.injective_id]
  exact isClosedEquivalence_bot_aux _

/-- Engelking 3.2.12. The equality relation on the closed interval `I`, as determined by the continuous map
`f : I → Y` with `f(x) = x` into the space `Y` of Example 1.2.6, is a closed equivalence relation. -/
theorem isClosedEquivalence_setoid_ker_example126Space :
    IsClosedEquivalence (Setoid.ker (toExample126Space unitInterval)) := by
  rw [setoid_ker_eq_bot_of_injective_aux (f := toExample126Space unitInterval) (fun _ _ h => h)]
  exact isClosedEquivalence_bot_aux _

/-- Engelking 3.2.12. The space `Y` of Example 1.2.6 on the closed interval `I` is not a Hausdorff
space, so the Hausdorff assumption in the preceding theorem cannot be dropped. -/
theorem not_t2Space_example126Space_unitInterval :
    ¬ T2Space (Example126Space unitInterval) := by
  intro hT2
  have := unitInterval_infinite_aux
  let x₀ : Example126Space unitInterval := toExample126Space unitInterval 0
  let x₁ : Example126Space unitInterval := toExample126Space unitInterval 1
  have hne : x₀ ≠ x₁ := fun h => zero_ne_one (show (0 : unitInterval) = 1 from h)
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
  obtain ⟨z, hz1, hz2⟩ := nonempty_inter_of_isOpen_topologyOfFiniteClosedFamily (X := unitInterval) hU hV
    ⟨x₀, hxU⟩ ⟨x₁, hyV⟩
  exact Set.disjoint_left.1 hUV hz1 hz2

/-- Engelking 3.2.12. The closed interval `I` and the space `Y` of Example 1.2.6 on `I` are not homeomorphic,
although the same closed equivalence relation (the equality relation) is determined by a continuous map
`I → Y` and by the identity of `I`. -/
theorem not_nonempty_homeomorph_unitInterval_example126Space :
    ¬ Nonempty (unitInterval ≃ₜ Example126Space unitInterval) := by
  rintro ⟨h⟩
  exact not_t2Space_example126Space_unitInterval h.t2Space

end Engelking

end I3_2_12

section I3_2_13

open Set Topology
namespace Engelking

universe u v

/-- A coordinate-wise closedness fact: for `ρ ≤ σ` the set of points `x` of the product with
`π^σ_ρ(x_σ) = x_ρ` is closed (Engelking 1.5.4 applied to two continuous maps into a Hausdorff
space). -/
private theorem isClosed_pieceCond {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] [∀ σ, T2Space (X σ)] (S : InverseSystem Idx X) (σ ρ : Idx) :
    IsClosed {x : ∀ s, X s | ρ ≤ σ → S.bond σ ρ (x σ) = x ρ} := by
  by_cases h : ρ ≤ σ
  · have hc := isClosed_eq (X := X ρ) (f := fun x : ∀ s, X s => S.bond σ ρ (x σ))
      (g := fun x : ∀ s, X s => x ρ) ((S.continuous_bond σ ρ h).comp (continuous_apply σ))
      (continuous_apply ρ)
    simp only [h, true_implies]
    exact hc
  · simp [h]

/-- The set `Z_ρ` of points of the product whose coordinates are compatible with the coordinate
`ρ`: `π^ρ_τ(x_ρ) = x_τ` for all `τ ≤ ρ`. -/
private def zSet_I3_2_13 {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (ρ : Idx) : Set (∀ s, X s) :=
  ⋂ τ, {x : ∀ s, X s | τ ≤ ρ → S.bond ρ τ (x ρ) = x τ}

/-- Engelking 3.2.13. The limit of an inverse system whose spaces are all compact is a compact
space. -/
theorem isCompactSpace_limit_of_inverseSystem
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hcompact : ∀ σ, Engelking.IsCompactSpace (X σ))
    (hnonempty : ∀ σ, Nonempty (X σ)) :
    Engelking.IsCompactSpace S.Limit := by
  classical
  -- Non-emptiness of the factors is not needed for compactness of the limit.
  have _unusedNonempty := hnonempty
  have hT2 : ∀ σ, T2Space (X σ) := fun σ => (Engelking.isCompactSpace_iff.mp (hcompact σ)).1
  have hcpt : ∀ σ, CompactSpace (X σ) := fun σ => (Engelking.isCompactSpace_iff.mp (hcompact σ)).2
  -- The set of threads is an intersection of closed sets, hence closed in the product.
  have hclosed : IsClosed {x : ∀ σ, X σ | S.IsThread x} := by
    have hEq : {x : ∀ σ, X σ | S.IsThread x} =
        ⋂ σ, ⋂ ρ, {x : ∀ s, X s | ρ ≤ σ → S.bond σ ρ (x σ) = x ρ} := by
      ext x
      simp [InverseSystem.IsThread]
    rw [hEq]
    exact isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_pieceCond S σ ρ
  refine Engelking.isCompactSpace_iff.mpr ⟨inferInstance, ?_⟩
  exact isCompact_iff_compactSpace.mp hclosed.isCompact

/-- Engelking 3.2.13. The limit of an inverse system whose spaces are all non-empty is non-empty. -/
theorem nonempty_limit_of_inverseSystem
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hcompact : ∀ σ, Engelking.IsCompactSpace (X σ))
    (hnonempty : ∀ σ, Nonempty (X σ)) :
    Nonempty S.Limit := by
  classical
  rcases isEmpty_or_nonempty Idx with hI | hI
  · -- With no indices every family is a thread.
    exact ⟨⟨fun σ => isEmptyElim σ, fun σ => isEmptyElim σ⟩⟩
  have hT2 : ∀ σ, T2Space (X σ) := fun σ => (Engelking.isCompactSpace_iff.mp (hcompact σ)).1
  have hcpt : ∀ σ, CompactSpace (X σ) := fun σ => (Engelking.isCompactSpace_iff.mp (hcompact σ)).2
  -- The sets `Z_ρ` are closed (hence compact) and non-empty.
  have hZc : ∀ ρ, IsClosed (zSet_I3_2_13 S ρ) := fun ρ => isClosed_iInter fun τ => isClosed_pieceCond S ρ τ
  have hZk : ∀ ρ, IsCompact (zSet_I3_2_13 S ρ) := fun ρ => (hZc ρ).isCompact
  have hne : ∀ ρ, (zSet_I3_2_13 S ρ).Nonempty := by
    intro ρ
    obtain ⟨z⟩ := hnonempty ρ
    -- Extend `z` downwards along the bonding maps and choose arbitrary values elsewhere.
    refine ⟨fun σ => if h : σ ≤ ρ then S.bond ρ σ z else (hnonempty σ).some, ?_⟩
    simp only [zSet_I3_2_13, Set.mem_iInter, Set.mem_ofPred_eq]
    intro τ hτ
    simp [hτ, S.bond_self]
  -- Monotonicity: `Z_σ ⊆ Z_ρ` whenever `ρ ≤ σ`.
  have hmono : ∀ {ρ σ : Idx}, ρ ≤ σ → zSet_I3_2_13 S σ ⊆ zSet_I3_2_13 S ρ := by
    intro ρ σ hρσ x hx
    simp only [zSet_I3_2_13, Set.mem_iInter, Set.mem_ofPred_eq] at hx ⊢
    intro τ hτ
    have hxρ : S.bond σ ρ (x σ) = x ρ := hx ρ hρσ
    rw [← hxρ]
    have hcomp := S.bond_comp σ ρ τ hτ hρσ
    have : (S.bond ρ τ ∘ S.bond σ ρ) (x σ) = x τ := by
      rw [hcomp]
      exact hx τ (hτ.trans hρσ)
    exact this
  have hdir : Directed (· ⊇ ·) (zSet_I3_2_13 S) := by
    intro ρ1 ρ2
    obtain ⟨σ, h1, h2⟩ := S.directed ρ1 ρ2
    exact ⟨σ, hmono h1, hmono h2⟩
  have : Nonempty Idx := hI
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (zSet_I3_2_13 S) hdir hne hZk hZc
  refine ⟨⟨x, fun σ ρ hρσ => ?_⟩⟩
  have hxσ : x ∈ zSet_I3_2_13 S σ := Set.mem_iInter.mp hx σ
  simp only [zSet_I3_2_13, Set.mem_iInter, Set.mem_ofPred_eq] at hxσ
  exact hxσ ρ hρσ

end Engelking

end I3_2_13

section I3_2_14

open Set Topology
namespace Engelking

universe u v w t

/-- If `y` is a thread of `T` and `u` lies over `y σ` (that is, `f σ u = y σ`), then its image
under the bonding map `π^{φσ}_{φρ}` lies over `y ρ` whenever `ρ ≤ σ`. -/
private theorem fiber_bond_mem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w}
    [∀ σ', TopologicalSpace (Y σ')] {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) {y : ∀ σ', Y σ'} (hy : T.IsThread y) {σ ρ : Idx'}
    (h : ρ ≤ σ) {u : X (F.phi σ)} (hu : F.f σ u = y σ) :
    F.f ρ (S.bond (F.phi σ) (F.phi ρ) u) = y ρ := by
  have h1 := congrFun (F.comm σ ρ h) u
  change T.bond σ ρ (F.f σ u) = F.f ρ (S.bond (F.phi σ) (F.phi ρ) u) at h1
  rw [← h1, hu]
  exact hy σ ρ h

open Classical in
/-- The bonding maps of the auxiliary system of fibres: for `ρ ≤ σ` a fibre point is pushed
down along `π^{φσ}_{φρ}`; otherwise a fixed point of the fibre over `ρ` is used (never relevant). -/
private noncomputable def fiberBond {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w}
    [∀ σ', TopologicalSpace (Y σ')] {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) {y : ∀ σ', Y σ'} (hy : T.IsThread y)
    (hfib : ∀ σ', ∃ u : X (F.phi σ'), F.f σ' u = y σ') (σ ρ : Idx')
    (u : ↥{u : X (F.phi σ) | F.f σ u = y σ}) : ↥{u : X (F.phi ρ) | F.f ρ u = y ρ} :=
  if h : ρ ≤ σ then ⟨S.bond (F.phi σ) (F.phi ρ) u.1, fiber_bond_mem F hy h u.2⟩
  else ⟨Classical.choose (hfib ρ), Classical.choose_spec (hfib ρ)⟩

private theorem fiberBond_val {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w}
    [∀ σ', TopologicalSpace (Y σ')] {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) {y : ∀ σ', Y σ'} (hy : T.IsThread y)
    (hfib : ∀ σ', ∃ u : X (F.phi σ'), F.f σ' u = y σ') {σ ρ : Idx'} (h : ρ ≤ σ)
    (u : ↥{u : X (F.phi σ) | F.f σ u = y σ}) :
    (fiberBond F hy hfib σ ρ u).1 = S.bond (F.phi σ) (F.phi ρ) u.1 := by
  simp [fiberBond, h]

/-- The auxiliary inverse system `S''' = {Z_σ', π̄, Idx'}` of fibres of `f σ'` over the thread `y`. -/
private noncomputable def fiberSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w}
    [∀ σ', TopologicalSpace (Y σ')] {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) {y : ∀ σ', Y σ'} (hy : T.IsThread y)
    (hfib : ∀ σ', ∃ u : X (F.phi σ'), F.f σ' u = y σ') :
    InverseSystem Idx' (fun σ' => ↥{u : X (F.phi σ') | F.f σ' u = y σ'}) where
  bond := fiberBond F hy hfib
  continuous_bond σ ρ h := by
    have key : (Subtype.val ∘ fiberBond F hy hfib σ ρ) =
        fun u => S.bond (F.phi σ) (F.phi ρ) u.1 :=
      funext fun u => fiberBond_val F hy hfib h u
    refine continuous_induced_rng.2 ?_
    rw [key]
    exact (S.continuous_bond _ _ (F.phi_mono h)).comp continuous_subtypeVal
  bond_comp σ ρ τ hτ hρ := by
    funext u
    apply Subtype.ext
    show (fiberBond F hy hfib ρ τ (fiberBond F hy hfib σ ρ u)).1 =
      (fiberBond F hy hfib σ τ u).1
    rw [fiberBond_val F hy hfib hτ, fiberBond_val F hy hfib hρ,
      fiberBond_val F hy hfib (hτ.trans hρ)]
    exact congrFun (S.bond_comp (F.phi σ) (F.phi ρ) (F.phi τ) (F.phi_mono hτ) (F.phi_mono hρ)) u.1
  bond_self σ := by
    funext u
    apply Subtype.ext
    show (fiberBond F hy hfib σ σ u).1 = u.1
    rw [fiberBond_val F hy hfib (le_refl σ)]
    exact congrFun (S.bond_self (F.phi σ)) u.1
  directed := T.directed

/-- Elements of a thread of `S` that agree at one index: the value at `σ` can be read off from any
index `σ0` above it, as long as the thread is compatible. -/
private theorem lift_const {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] (S : InverseSystem Idx X)
    (phi : Idx' → Idx) (hmono : Monotone phi) (x'' : ∀ σ', X (phi σ'))
    (hthr : ∀ σ' ρ' : Idx', ρ' ≤ σ' → S.bond (phi σ') (phi ρ') (x'' σ') = x'' ρ')
    (σ : Idx) {σ0 τ : Idx'} (hst : σ0 ≤ τ) (hσ : σ ≤ phi σ0) :
    S.bond (phi σ0) σ (x'' σ0) = S.bond (phi τ) σ (x'' τ) := by
  have h1 := congrFun (S.bond_comp (phi τ) (phi σ0) σ hσ (hmono hst)) (x'' τ)
  have h2 := hthr τ σ0 hst
  rw [Function.comp_apply, h2] at h1
  exact h1

/-- Engelking 3.2.14. Limits preserve surjectivity for mappings of inverse systems. Let `S` be an
inverse system of compact spaces and `T` an inverse system of `T₁`-spaces, and let `F` be a mapping
of `S` to `T`. If every component map `f σ'` is onto, then the limit mapping `lim F` is onto. -/
theorem surjective_limitMap_of_surjective_components
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y)
    (F : InverseSystem.Mapping S T)
    (hX : ∀ σ, Engelking.IsCompactSpace (X σ))
    (_hY : ∀ σ', T1Space (Y σ'))
    (hF : ∀ σ', Function.Surjective (F.f σ')) :
    Function.Surjective F.limitMap := by
  classical
  intro y
  -- Step 1: the fibres of `f σ'` over `y σ'` are nonempty compact sets.
  have hfib : ∀ σ', ∃ u : X (F.phi σ'), F.f σ' u = y.1 σ' := fun σ' => hF σ' (y.1 σ')
  have hcpt : ∀ σ', Engelking.IsCompactSpace ↥{u : X (F.phi σ') | F.f σ' u = y.1 σ'} := by
    intro σ'
    have hXc := Engelking.isCompactSpace_iff.mp (hX (F.phi σ'))
    have := hXc.1
    have := hXc.2
    have hcl : IsClosed {u : X (F.phi σ') | F.f σ' u = y.1 σ'} := by
      have := _hY σ'
      exact (isClosed_singleton (x := y.1 σ')).preimage (F.f_cont σ')
    exact Engelking.isCompactSpace_iff.mpr ⟨inferInstance, isCompact_iff_compactSpace.mp hcl.isCompact⟩
  have hnon : ∀ σ', Nonempty ↥{u : X (F.phi σ') | F.f σ' u = y.1 σ'} := fun σ' => by
    obtain ⟨u, hu⟩ := hfib σ'
    exact ⟨⟨u, hu⟩⟩
  -- Step 2: a thread `x'` of the fibre system, which exists by 3.2.13.
  obtain ⟨x'⟩ := nonempty_limit_of_inverseSystem (fiberSystem F y.2 hfib) hcpt hnon
  obtain ⟨g, hg⟩ : ∃ g : ∀ σ', X (F.phi σ'), ∀ σ', g σ' = (x'.1 σ').1 :=
    ⟨fun σ' => (x'.1 σ').1, fun _ => rfl⟩
  have hgthr : ∀ σ' ρ' : Idx', ρ' ≤ σ' → S.bond (F.phi σ') (F.phi ρ') (g σ') = g ρ' := by
    intro σ' ρ' h
    have h1 : (fiberBond F y.2 hfib σ' ρ' (x'.1 σ')).1 = (x'.1 ρ').1 :=
      congrArg Subtype.val (x'.2 σ' ρ' h)
    rw [fiberBond_val F y.2 hfib h, hg, hg] at *
    exact h1
  -- Step 3: lift the thread `g` to a thread `x` of `S` (choose a cofinal preimage index).
  choose c hc using F.phi_cofinal
  obtain ⟨x, hx⟩ : ∃ x : ∀ σ, X σ, ∀ σ, x σ = S.bond (F.phi (c σ)) σ (g (c σ)) :=
    ⟨fun σ => S.bond (F.phi (c σ)) σ (g (c σ)), fun _ => rfl⟩
  have hx_eq : ∀ (σ : Idx) (σ'' : Idx'), σ ≤ F.phi σ'' → x σ = S.bond (F.phi σ'') σ (g σ'') := by
    intro σ σ'' hσ
    obtain ⟨τ, h1, h2⟩ := T.directed (c σ) σ''
    rw [hx σ, lift_const S F.phi F.phi_mono g hgthr σ h1 (hc σ),
      lift_const S F.phi F.phi_mono g hgthr σ h2 hσ]
  have hxthr : S.IsThread x := by
    intro σ ρ h
    rw [hx σ, hx_eq ρ (c σ) (h.trans (hc σ))]
    exact congrFun (S.bond_comp (F.phi (c σ)) σ ρ h (hc σ)) (g (c σ))
  -- Step 4: the lifted thread maps onto `y`.
  refine ⟨⟨x, hxthr⟩, Subtype.ext (funext fun σ' => ?_)⟩
  have hxg : x (F.phi σ') = g σ' := by
    rw [hx_eq (F.phi σ') σ' le_rfl]
    exact congrFun (S.bond_self (F.phi σ')) (g σ')
  show F.f σ' (x (F.phi σ')) = y.1 σ'
  rw [hxg, hg σ']
  exact (x'.1 σ').2

end Engelking

end I3_2_14

section I3_2_15

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.15. For an inverse system of compact spaces whose bonding mappings are all onto, every
limit projection `lim S → X_σ` is a continuous mapping onto `X_σ`. -/
theorem limProj_isMappingOnto_of_bond_surjective
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hcompact : ∀ σ : Idx, IsCompactSpace (X σ))
    (hbond : ∀ σ ρ : Idx, ρ ≤ σ → Function.Surjective (S.bond σ ρ)) :
    ∀ σ : Idx, Continuous (S.limProj σ) ∧ Function.Surjective (S.limProj σ) := by
  intro σ
  -- The indices lying above `σ`, which are directed as well (any two have a common bound above `σ`).
  have hdir : ∀ a b : {τ : Idx // σ ≤ τ}, ∃ c : {τ : Idx // σ ≤ τ}, a ≤ c ∧ b ≤ c := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩
    obtain ⟨c, h1, h2⟩ := S.directed a b
    exact ⟨⟨c, ha.trans h1⟩, h1, h2⟩
  -- The constant target system over these indices, with values `X σ`.
  let T : InverseSystem {τ : Idx // σ ≤ τ} (fun _ => X σ) :=
    InverseSystem.constSystem (X σ) {τ : Idx // σ ≤ τ} hdir
  -- The mapping of systems: `φ` is the inclusion, and `f τ = π^τ_σ`.
  let F : InverseSystem.Mapping S T :=
    { phi := fun τ => τ.1
      phi_mono := fun _ _ h => h
      phi_cofinal := fun τ => by
        obtain ⟨ν, h1, h2⟩ := S.directed σ τ
        exact ⟨⟨ν, h1⟩, h2⟩
      f := fun τ x => S.bond τ.1 σ x
      f_cont := fun τ => S.continuous_bond τ.1 σ τ.2
      comm := fun a b h => funext fun x => (congrFun (S.bond_comp a.1 b.1 σ b.2 h) x).symm }
  have hF : ∀ τ : {τ : Idx // σ ≤ τ}, Function.Surjective (F.f τ) := fun τ => hbond τ.1 σ τ.2
  have hsurj := surjective_limitMap_of_surjective_components S T F hcompact
    (fun τ => haveI := (hcompact σ).1; inferInstance) hF
  refine ⟨S.continuous_limProj σ, fun y => ?_⟩
  -- The constant thread at `y` in the target system.
  let z : T.Limit := ⟨fun _ => y, fun _ _ _ => rfl⟩
  obtain ⟨w, hw⟩ := hsurj z
  have h2 : (F.limitMap w).1 ⟨σ, le_rfl⟩ = w.1 σ := congrFun (S.bond_self σ) (w.1 σ)
  have h3 : (F.limitMap w).1 ⟨σ, le_rfl⟩ = y := congrArg (fun p => p.1 ⟨σ, le_rfl⟩) hw
  exact ⟨w, h2.symm.trans h3⟩

end Engelking

end I3_2_15

section I3_2_17

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.17. Let `S` be an inverse system of compact spaces over a nonempty index set, and let
`f σ` map each space of `S` onto a `T₁`-space `Z`, compatibly with the bonding mappings. Then the limit
mapping `lim f_σ` induced by the family is a mapping onto `Z`, that is, it is continuous and surjective. -/
theorem limitMapInto_isMappingOnto
    {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hcompact : ∀ σ : Idx, IsCompactSpace (X σ))
    {Z : Type u} [TopologicalSpace Z] [T1Space Z]
    (f : ∀ σ : Idx, X σ → Z)
    (hcont : ∀ σ : Idx, Continuous (f σ))
    (honto : ∀ σ : Idx, Function.Surjective (f σ))
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → f ρ ∘ S.bond σ ρ = f σ) :
    Continuous (S.limitMapInto f hf) ∧ Function.Surjective (S.limitMapInto f hf) := by
  refine ⟨S.continuous_limitMapInto f hf hcont, ?_⟩
  -- Idea: the family `f σ` is a mapping of `S` onto the constant system on `Z`. By 3.2.14 its limit
  -- map is onto, and `limitMapInto` is that map followed by the homeomorphism `lim S(Z, Idx) ≃ Z`.
  have hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ := S.directed
  have hlim : Function.Surjective
      (InverseSystem.constMappingInto S hdir f hf hcont).limitMap :=
    surjective_limitMap_of_surjective_components S (InverseSystem.constSystem Z Idx hdir)
      (InverseSystem.constMappingInto S hdir f hf hcont)
      hcompact (fun _ => ‹T1Space Z›) honto
  rw [InverseSystem.limitMapInto_eq_comp S hdir f hf hcont]
  exact (Homeomorph.surjective _).comp hlim

end Engelking

end I3_2_17

section I3_2_5

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.2.5. The Tychonoff cube of weight `m`, for an infinite cardinal `m`, is a compact
space of weight `m` into which every compact space of weight `m` embeds (it is universal for that
class). -/
theorem tychonoffCube_isUniversalFor_compact_weight (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (fun (Y : Type u) [TopologicalSpace Y] => IsCompactSpace Y ∧ weight Y = m)
      (TychonoffCube m) := by
  unfold IsUniversalFor
  refine And.intro (And.intro ?_ (weight_tychonoffCube m hm)) ?_
  · -- The cube is a product of compact Hausdorff intervals: it is Hausdorff and compact.
    exact isCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  · -- A compact Hausdorff space is normal, hence Tychonoff; with weight `m` it embeds in `I^m`.
    intro Y _ hY
    obtain ⟨hC, hw⟩ := hY
    obtain ⟨hT2, hcs⟩ := isCompactSpace_iff.mp hC
    have := hT2
    have := hcs
    have hTych : IsTychonoff Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    exact isEmbeddableIn_tychonoffCube m hm Y ⟨hTych, hw⟩

end Engelking

end I3_2_5

section I3_2_6

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.6. A space is Tychonoff exactly when it can be embedded in some compact space
(compact in the book's sense, so Hausdorff as well). Compact spaces are taken in the same
universe as `X`, following the single-universe convention for quantification over spaces (D6). -/
theorem isTychonoff_iff_exists_compact_embedding {X : Type u} [TopologicalSpace X] :
    Engelking.IsTychonoff X ↔
      ∃ (K : Type u) (_ : TopologicalSpace K),
        Engelking.IsCompactSpace K ∧ Engelking.IsEmbeddableIn X K := by
  constructor
  · -- A Tychonoff space embeds in its Stone-Čech compactification, which is compact.
    intro h
    have : T35Space X := isTychonoff_iff_t35Space.mp h
    refine ⟨StoneCech X, inferInstance, isCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, ?_⟩
    exact ⟨stoneCechUnit, isEmbedding_stoneCechUnit⟩
  · -- A subspace of a compact Hausdorff space is completely regular and T₁.
    rintro ⟨K, _, hK, hE⟩
    obtain ⟨f, hf⟩ := hE
    obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp hK
    have : T2Space K := hT2
    have : CompactSpace K := hC
    have : T35Space K := inferInstance
    have : T35Space X := hf.t35Space
    exact isTychonoff_iff_t35Space.mpr inferInstance

end Engelking

end I3_2_6

section I3_2_7

open Set Topology

namespace Engelking

/-! ## The spaces `A(𝔪)` are compact Hausdorff

The point `none` is the accumulation point. An open set not containing it is arbitrary, and an
open set containing it has finite complement. Hence every open cover has a finite subcover:
finitely many members cover the complement of the member containing `none`. -/

/-- Auxiliary: a singleton not containing the accumulation point of `A(𝔪)` is open. -/
private theorem isOpen_singleton_aSpace_of_ne {m : Cardinal.{0}} {x : ASpace m} (hx : x ≠ none) :
    IsOpen ({x} : Set (ASpace m)) :=
  (isOpen_aSpace_iff m _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)

/-- Auxiliary: `A(𝔪)` is Hausdorff. -/
private theorem aSpace_t2_I3_2_7 (m : Cardinal.{0}) : T2Space (ASpace m) := by
  constructor
  intro x y hxy
  by_cases hx : x = none
  · subst hx
    have hy : y ≠ none := fun h => hxy h.symm
    refine ⟨{y}ᶜ, {y}, (isOpen_aSpace_iff m _).2 (Or.inr ?_), isOpen_singleton_aSpace_of_ne hy,
      fun h => hxy (mem_singleton_iff.1 h), mem_singleton y, disjoint_compl_left⟩
    rw [compl_compl]
    exact finite_singleton y
  · by_cases hy : y = none
    · subst hy
      refine ⟨{x}, {x}ᶜ, isOpen_singleton_aSpace_of_ne hx,
        (isOpen_aSpace_iff m _).2 (Or.inr ?_), mem_singleton x,
        fun h => hx (mem_singleton_iff.1 h).symm, disjoint_compl_right⟩
      rw [compl_compl]
      exact finite_singleton x
    · exact ⟨{x}, {y}, isOpen_singleton_aSpace_of_ne hx, isOpen_singleton_aSpace_of_ne hy,
        mem_singleton x, mem_singleton y, disjoint_singleton.2 hxy⟩

/-- Auxiliary: `A(𝔪)` is compact (every open cover has a finite subcover). -/
private theorem aSpace_compact_I3_2_7 (m : Cardinal.{0}) : CompactSpace (ASpace m) := by
  classical
  refine ⟨isCompact_iff_finite_subcover.2 ?_⟩
  intro ι U hU hcov
  obtain ⟨i0, hi0⟩ : ∃ i, (none : ASpace m) ∈ U i := mem_iUnion.1 (hcov (mem_univ _))
  have hF : (U i0)ᶜ.Finite := by
    rcases (isOpen_aSpace_iff m (U i0)).1 (hU i0) with h | h
    · exact absurd hi0 h
    · exact h
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover U hU (fun _ _ => hcov (mem_univ _))
  refine ⟨insert i0 t, fun x _ => ?_⟩
  by_cases hx : x ∈ U i0
  · exact mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self i0 t, hx⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Engelking 3.2.7. The product `A(ℵ₀) × A(𝔠)` of the two spaces of Example 2.3.36 is a normal space. -/
theorem isNormalSpace_aSpace_aleph0_prod_aSpace_continuum :
    IsNormalSpace (ASpace Cardinal.aleph0.{0} × ASpace Cardinal.continuum.{0}) := by
  have := aSpace_t2_I3_2_7 Cardinal.aleph0.{0}
  have := aSpace_compact_I3_2_7 Cardinal.aleph0.{0}
  have := aSpace_t2_I3_2_7 Cardinal.continuum.{0}
  have := aSpace_compact_I3_2_7 Cardinal.continuum.{0}
  exact isNormalSpace_of_isCompactSpace (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)

/-- Engelking 3.2.7. The Tychonoff cube `I^𝔠` is a normal space. -/
theorem isNormalSpace_tychonoffCube_continuum :
    IsNormalSpace (TychonoffCube Cardinal.continuum.{0}) :=
  isNormalSpace_of_isCompactSpace (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)

/-! ## The Niemytzki plane

Auxiliary facts about the Niemytzki topology: the basic neighbourhoods of a point of the upper
open half-plane are Euclidean discs, and those of a point of the line `b = 0` are tangent discs
together with the point itself. -/

/-- Auxiliary: a set is open once each of its points has a basic neighbourhood inside it. -/
private theorem priv_isOpen_of_nbhd {U : Set NiemytzkiPlane}
    (h : ∀ z ∈ U, ∃ V ∈ niemytzkiNbhd z, V ⊆ U) : IsOpen U := by
  refine niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff.2
    ⟨{V | V ∈ ⋃ x, niemytzkiNbhd x ∧ V ⊆ U}, fun V hV => hV.1, ?_⟩
  apply Set.Subset.antisymm
  · intro z hz
    obtain ⟨V, hVB, hVU⟩ := h z hz
    exact mem_sUnion.2 ⟨V, ⟨mem_iUnion.2 ⟨z, hVB⟩, hVU⟩,
      niemytzkiNbhd_nbhdSystemAxioms.mem z V hVB⟩
  · intro z hz
    obtain ⟨V, hV, hzV⟩ := hz
    exact hV.2 hzV

/-- Auxiliary: every point of an open set has a basic neighbourhood inside the set. -/
private theorem priv_nbhd_of_isOpen {U : Set NiemytzkiPlane} (hU : IsOpen U) {z : NiemytzkiPlane}
    (hz : z ∈ U) : ∃ V ∈ niemytzkiNbhd z, V ⊆ U := by
  obtain ⟨A, hA, hUA⟩ := niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff.1 hU
  have hz' : z ∈ ⋃₀ A := by rw [← hUA]; exact hz
  obtain ⟨V, hVA, hzV⟩ := mem_sUnion.1 hz'
  obtain ⟨x, hxV⟩ := mem_iUnion.1 (hA hVA)
  have hVU : V ⊆ U := by
    rw [hUA]
    exact subset_sUnion_of_mem hVA
  obtain ⟨W, hWx, hWV⟩ := niemytzkiNbhd_nbhdSystemAxioms.trans z x V hzV hxV
  exact ⟨W, hWx, hWV.trans hVU⟩

/-- Auxiliary: elementary estimate, a point of a disc of radius `s` has both coordinates
of absolute value `< s`. -/
private theorem priv_abs_lt {a b s : ℝ} (hs : 0 ≤ s) (h : a ^ 2 + b ^ 2 < s ^ 2) :
    |a| < s ∧ |b| < s :=
  ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg b]) hs,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg a]) hs⟩

/-- Auxiliary: if an open subset `O` of `ℝ²` contains the first coordinate of a point `w` of the
upper half-plane, then a small Euclidean disc around `w` in the Niemytzki plane has all its
first coordinates in `O`. -/
private theorem priv_exists_centred_sub {O : Set (ℝ × ℝ)} (hO : IsOpen O) {w : NiemytzkiPlane}
    (hw : 0 < w.1.2) (hwO : w.1 ∈ O) :
    ∃ V ∈ niemytzkiNbhd w, ∀ v ∈ V, v.1 ∈ O := by
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hO w.1 hwO
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  have hn' : 1 / ((n + 1 : ℕ) : ℝ) < δ := by push_cast; exact hn
  refine ⟨centredDisc w (1 / ((n + 1 : ℕ) : ℝ)), Or.inr ⟨hw, n + 1, Nat.succ_pos n, rfl⟩,
    fun v hv => hball ?_⟩
  have hv' : (v.1.1 - w.1.1) ^ 2 + (v.1.2 - w.1.2) ^ 2 < (1 / ((n + 1 : ℕ) : ℝ)) ^ 2 := hv
  obtain ⟨h1, h2⟩ := priv_abs_lt (by positivity) hv'
  rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  exact max_lt (lt_trans h1 hn') (lt_trans h2 hn')

/-- Auxiliary: the first coordinate is continuous on the Niemytzki plane. -/
private theorem priv_continuous_coord1 : Continuous fun z : NiemytzkiPlane => z.1.1 :=
  tych_continuous_val_comp continuous_fst

/-- Auxiliary: the second coordinate is continuous on the Niemytzki plane. -/
private theorem priv_continuous_coord2 : Continuous fun z : NiemytzkiPlane => z.1.2 :=
  tych_continuous_val_comp continuous_snd

/-- Auxiliary: a Euclidean disc centred at a point of the Niemytzki plane is open. -/
private theorem priv_isOpen_centredDisc (x : NiemytzkiPlane) (r : ℝ) :
    IsOpen (centredDisc x r) := by
  unfold centredDisc
  exact isOpen_lt (((priv_continuous_coord1.sub continuous_const).pow 2).add
    ((priv_continuous_coord2.sub continuous_const).pow 2)) continuous_const

/-- Auxiliary: for a point `a` of the line `b = 0`, the set `tangentDisc a r ∪ {a}` is open. -/
private theorem priv_isOpen_tangent_union {a : NiemytzkiPlane} (ha : a.1.2 = 0) {i : ℕ}
    (hi : 0 < i) : IsOpen (tangentDisc a.1.1 (1 / (i : ℝ)) ∪ {a}) := by
  refine priv_isOpen_of_nbhd fun z hz => ?_
  rcases hz with hz | hz
  · have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
    have h' : (z.1.1 - a.1.1) ^ 2 + (z.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    have hzpos : 0 < z.1.2 := by
      nlinarith [sq_nonneg (z.1.1 - a.1.1), sq_nonneg z.1.2]
    have hO : IsOpen {p : ℝ × ℝ |
        (p.1 - a.1.1) ^ 2 + (p.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2} :=
      isOpen_lt (by fun_prop) (by fun_prop)
    obtain ⟨V, hV, hVO⟩ := priv_exists_centred_sub hO hzpos h'
    exact ⟨V, hV, fun w hw => Or.inl (hVO w hw)⟩
  · rw [mem_singleton_iff] at hz
    subst hz
    exact ⟨_, Or.inl ⟨ha, i, hi, rfl⟩, subset_rfl⟩

/-- Auxiliary: the union of all basic neighbourhoods is a base of the Niemytzki plane. -/
private theorem priv_isBase_nbhds : IsBase (⋃ z : NiemytzkiPlane, niemytzkiNbhd z) := by
  refine ⟨fun U hU => ?_, fun V hV _ => ?_⟩
  · obtain ⟨z, hz⟩ := mem_iUnion.1 hU
    rcases hz with ⟨hz0, i, hi, rfl⟩ | ⟨_, i, hi, rfl⟩
    · exact priv_isOpen_tangent_union hz0 hi
    · exact priv_isOpen_centredDisc _ _
  · refine ⟨{W | W ∈ ⋃ z : NiemytzkiPlane, niemytzkiNbhd z ∧ W ⊆ V}, ?_, ?_⟩
    · intro W hW
      exact hW.1
    · apply Subset.antisymm
      · intro v hv
        obtain ⟨W, hWv, hWV⟩ := priv_nbhd_of_isOpen hV hv
        exact mem_sUnion.2 ⟨W, ⟨mem_iUnion.2 ⟨v, hWv⟩, hWV⟩,
          niemytzkiNbhd_nbhdSystemAxioms.mem v W hWv⟩
      · exact sUnion_subset fun W hW => hW.2

/-- Auxiliary: the cardinality of the Niemytzki plane is at most the continuum. -/
private theorem priv_card_niemytzki_le :
    Cardinal.mk NiemytzkiPlane ≤ Cardinal.continuum := by
  refine (Cardinal.mk_subtype_le _).trans ?_
  rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id, Cardinal.continuum_mul_self]

/-- Auxiliary: the weight of the Niemytzki plane is at most the continuum. -/
private theorem priv_weight_le_continuum : weight NiemytzkiPlane ≤ Cardinal.continuum := by
  let g1 : NiemytzkiPlane × ℕ → Set NiemytzkiPlane :=
    fun p => tangentDisc p.1.1.1 (1 / (p.2 : ℝ)) ∪ {p.1}
  let g2 : NiemytzkiPlane × ℕ → Set NiemytzkiPlane :=
    fun p => centredDisc p.1 (1 / (p.2 : ℝ))
  have hsub : (⋃ z : NiemytzkiPlane, niemytzkiNbhd z) ⊆ range g1 ∪ range g2 := by
    intro W hW
    obtain ⟨z, hz⟩ := mem_iUnion.1 hW
    rcases hz with ⟨_, i, _, rfl⟩ | ⟨_, i, _, rfl⟩
    · exact Or.inl ⟨(z, i), rfl⟩
    · exact Or.inr ⟨(z, i), rfl⟩
  have hN : Cardinal.mk (NiemytzkiPlane × ℕ) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
    calc Cardinal.mk NiemytzkiPlane * Cardinal.aleph0
        ≤ Cardinal.continuum * Cardinal.continuum :=
          mul_le_mul' priv_card_niemytzki_le Cardinal.aleph0_le_continuum
      _ = Cardinal.continuum := Cardinal.continuum_mul_self
  calc weight NiemytzkiPlane ≤ Cardinal.mk ↥(⋃ z : NiemytzkiPlane, niemytzkiNbhd z) :=
        weight_le_mk priv_isBase_nbhds
    _ ≤ Cardinal.mk ↥(range g1 ∪ range g2) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ Cardinal.mk ↥(range g1) + Cardinal.mk ↥(range g2) := Cardinal.mk_union_le _ _
    _ ≤ Cardinal.mk (NiemytzkiPlane × ℕ) + Cardinal.mk (NiemytzkiPlane × ℕ) :=
        add_le_add Cardinal.mk_range_le Cardinal.mk_range_le
    _ ≤ Cardinal.continuum + Cardinal.continuum := add_le_add hN hN
    _ = Cardinal.continuum := Cardinal.continuum_add_self

/-- Auxiliary: the weight of the Niemytzki plane is at least the continuum: the points of the
line `b = 0` are isolated in the line, so each one needs its own member of a base. -/
private theorem priv_continuum_le_weight_niemytzki :
    Cardinal.continuum ≤ weight NiemytzkiPlane := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := NiemytzkiPlane)
  let pt : ℝ → NiemytzkiPlane := fun r => ⟨(r, 0), le_refl 0⟩
  have hpt : ∀ r, IsOpen (tangentDisc (pt r).1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {pt r}) := fun r =>
    priv_isOpen_tangent_union (i := 1) rfl Nat.one_pos
  have hmem : ∀ r, pt r ∈ tangentDisc (pt r).1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {pt r} :=
    fun r => Or.inr (mem_singleton _)
  have hex : ∀ r, ∃ W ∈ B, pt r ∈ W ∧
      W ⊆ tangentDisc (pt r).1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {pt r} := by
    intro r
    obtain ⟨A, hAB, hA⟩ := hB.2 _ (hpt r) ⟨pt r, hmem r⟩
    have hp : pt r ∈ ⋃₀ A := by rw [← hA]; exact hmem r
    obtain ⟨W, hWA, hpW⟩ := mem_sUnion.1 hp
    exact ⟨W, hAB hWA, hpW, by rw [hA]; exact subset_sUnion_of_mem hWA⟩
  choose W hWB hpW hWU using hex
  have hinj : Function.Injective (fun r : ℝ => (⟨W r, hWB r⟩ : ↥B)) := by
    intro r s h
    have hWrs : W r = W s := congrArg Subtype.val h
    have hmemS : pt r ∈ tangentDisc (pt s).1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {pt s} := by
      have := hWU s
      rw [← hWrs] at this
      exact this (hpW r)
    rcases hmemS with h1 | h1
    · have h2 : ((pt r).1.1 - (pt s).1.1) ^ 2 + ((pt r).1.2 - 1 / ((1 : ℕ) : ℝ)) ^ 2
          < (1 / ((1 : ℕ) : ℝ)) ^ 2 := h1
      have hpr : (pt r).1.2 = 0 := rfl
      have hpr1 : (pt r).1.1 = r := rfl
      have hps : (pt s).1.1 = s := rfl
      rw [hpr, hpr1, hps] at h2
      norm_num at h2
      nlinarith [sq_nonneg (r - s)]
    · rw [mem_singleton_iff] at h1
      exact congrArg (fun p : NiemytzkiPlane => p.1.1) h1
  have hle : Cardinal.mk ℝ ≤ Cardinal.mk ↥B := Cardinal.mk_le_of_injective hinj
  rw [← hcard, ← Cardinal.mk_real]
  exact hle

/-- Auxiliary: the weight of the Niemytzki plane is exactly the continuum. -/
private theorem priv_weight_niemytzki : weight NiemytzkiPlane = Cardinal.continuum :=
  le_antisymm priv_weight_le_continuum priv_continuum_le_weight_niemytzki

/-- Auxiliary (Engelking 2.1.10 specialised to the Niemytzki plane): the Niemytzki plane has no
closed discrete subspace of cardinality the continuum. Its separability and normality are
used: every real function on such a subspace extends continuously (Tietze), and a countable
dense set determines the extensions, which gives too few possibilities. -/
private theorem priv_no_closed_discrete_niemytzki (hN : IsNormalSpace NiemytzkiPlane) :
    ¬ ∃ A : Set NiemytzkiPlane, IsClosed A ∧ DiscreteTopology A ∧
      Cardinal.mk A = Cardinal.continuum := by
  classical
  rintro ⟨A, hAc, hAd, hcard⟩
  have : NormalSpace NiemytzkiPlane := (isNormalSpace_iff.1 hN).2
  have : TopologicalSpace.SeparableSpace NiemytzkiPlane :=
    separable_iff.1 separable_niemytzkiPlane
  obtain ⟨C, hCc, hCd⟩ := TopologicalSpace.exists_countable_dense NiemytzkiPlane
  have hCle : Cardinal.mk C ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hCc.to_subtype
  -- Every real function on the closed discrete set `A` extends to a continuous function.
  have hext : ∀ f : A → ℝ, ∃ F : NiemytzkiPlane → ℝ, Continuous F ∧ ∀ a : A, F a = f a := by
    intro f
    obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hAc
      (⟨f, _root_.continuous_of_discreteTopology⟩ : C(A, ℝ))
    refine ⟨g, g.continuous, fun a => ?_⟩
    have := congrArg (fun h : C(A, ℝ) => h a) hg
    simpa using this
  choose E hEc hEA using hext
  -- Two continuous extensions agreeing on the dense set `C` coincide.
  have hinj : Function.Injective (fun f : A → ℝ => Set.domRestrict C (E f)) := by
    intro f g hfg
    have hEq : E f = E g :=
      Continuous.ext_on hCd (hEc f) (hEc g) fun x hx => congrFun hfg ⟨x, hx⟩
    funext a
    have h1 : E f a = f a := hEA f a
    have h2 : E g a = g a := hEA g a
    rw [← h1, ← h2, hEq]
  have hle : Cardinal.mk (A → ℝ) ≤ Cardinal.mk (C → ℝ) := Cardinal.mk_le_of_injective hinj
  have hC : Cardinal.mk (C → ℝ) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_arrow C ℝ, Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_uzero]
    calc Cardinal.continuum ^ Cardinal.mk C
        ≤ Cardinal.continuum ^ Cardinal.aleph0 :=
          Cardinal.power_le_power_left Cardinal.continuum_ne_zero hCle
      _ = Cardinal.continuum := Cardinal.continuum_power_aleph0
  have hlow : (2 : Cardinal) ^ Cardinal.continuum ≤ Cardinal.mk (A → ℝ) := by
    rw [Cardinal.mk_arrow A ℝ, Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_uzero,
      hcard]
    exact Cardinal.power_le_power_right (by exact_mod_cast (Cardinal.nat_lt_continuum 2).le)
  exact lt_irrefl _ (lt_of_lt_of_le (Cardinal.cantor Cardinal.continuum)
    (hlow.trans (hle.trans hC)))

-- `Engelking.not_isNormalSpace_niemytzkiPlane` is also declared, with the same statement, in `Engelking.Ch1.S1_5.I1_5_10`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

/-! ## Embedding the Niemytzki plane into the Tychonoff cube -/

/-- Engelking 3.2.7. The Tychonoff cube `I^𝔠` contains a subspace homeomorphic to the Niemytzki plane. -/
theorem exists_subset_tychonoffCube_homeomorphic_niemytzkiPlane :
    ∃ S : Set (TychonoffCube Cardinal.continuum.{0}), Nonempty (↥S ≃ₜ NiemytzkiPlane) := by
  have hw : IsTychonoffOfWeight Cardinal.continuum NiemytzkiPlane :=
    ⟨niemytzkiPlane_isTychonoff, priv_weight_niemytzki⟩
  obtain ⟨f, hf⟩ := isEmbeddableIn_tychonoffCube Cardinal.continuum
    Cardinal.aleph0_le_continuum NiemytzkiPlane hw
  exact ⟨Set.range f, ⟨hf.toHomeomorph.symm⟩⟩

/-- Engelking 3.2.7. Consequently, the Tychonoff cube `I^𝔠` is a normal space with a subspace
that is not normal. -/
theorem exists_not_isNormalSpace_subset_of_tychonoffCube :
    IsNormalSpace (TychonoffCube Cardinal.continuum.{0}) ∧
      ∃ S : Set (TychonoffCube Cardinal.continuum.{0}), ¬ IsNormalSpace ↥S := by
  refine ⟨isNormalSpace_tychonoffCube_continuum, ?_⟩
  obtain ⟨S, ⟨e⟩⟩ := exists_subset_tychonoffCube_homeomorphic_niemytzkiPlane
  refine ⟨S, fun hS => not_isNormalSpace_niemytzkiPlane ?_⟩
  have := isNormalSpace_iff_t4Space.1 hS
  exact isNormalSpace_iff_t4Space.2 e.t4Space

end Engelking

end I3_2_7

section I3_2_D_quasi_compact

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.D.quasi-compact. The quasi-compact counterpart of the sum theorem: a topological
sum of a family of nonempty spaces is quasi-compact if and only if every summand is quasi-compact
and the index set is finite. No separation axiom is assumed. -/
theorem compactSpace_sigma_iff_of_nonempty {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)] (_hne : ∀ s, Nonempty (X s)) :
    CompactSpace (Σ s, X s) ↔ (∀ s, CompactSpace (X s)) ∧ Finite S := by
  constructor
  · intro h
    have hcomp : ∀ s, CompactSpace (X s) := fun s =>
      (Topology.IsClosedEmbedding.sigmaMk (i := s)).compactSpace
    refine ⟨hcomp, ?_⟩
    -- Cover the sum by the open summands; a finite subcover meets every summand.
    obtain ⟨t, ht⟩ := (isCompact_univ (X := Σ s, X s)).elim_finite_subcover
      (fun s : S => Set.range (Sigma.mk s)) (fun s => isOpen_range_sigmaMk)
      (fun x _ => Set.mem_iUnion.2 ⟨x.1, ⟨x.2, rfl⟩⟩)
    have hsub : (Set.univ : Set S) ⊆ (t : Set S) := by
      intro s _
      obtain ⟨s', hs', hx⟩ := Set.mem_iUnion₂.1 (ht (Set.mem_univ ⟨s, (_hne s).some⟩))
      obtain ⟨x, hx⟩ := hx
      have hss : s' = s := congrArg Sigma.fst hx
      rw [← hss]
      exact hs'
    exact Set.finite_univ_iff.1 ((Finset.finite_toSet t).subset hsub)
  · rintro ⟨hc, hf⟩
    infer_instance

/-- Engelking 3.2.D.quasi-compact. The quasi-compact counterpart of the Cartesian product theorem:
a Cartesian product of a family of nonempty spaces is quasi-compact if and only if every factor is
quasi-compact. No separation axiom is assumed. -/
theorem compactSpace_pi_iff_of_nonempty {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)] (_hne : ∀ s, Nonempty (X s)) :
    CompactSpace (∀ s, X s) ↔ ∀ s, CompactSpace (X s) := by
  have : ∀ s, Nonempty (X s) := _hne
  constructor
  · intro h s
    have hsurj : Function.Surjective (fun f : ∀ s, X s => f s) := Function.surjective_eval s
    have h1 := isCompact_range (f := fun f : ∀ s, X s => f s) (continuous_apply s)
    exact isCompact_univ_iff.1 (hsurj.range_eq ▸ h1)
  · intro h
    infer_instance

/-- Auxiliary induction over a finite set `F` of coordinates: families of compact sets which are
singletons outside `F` can be enlarged to open sets inside any open `V` containing their product.
The induction peels off one coordinate at a time with the generalized tube lemma. -/
private theorem wallace_aux_I3_2_D_quasi_compact {S : Type u} {X : S → Type v} [∀ s, TopologicalSpace (X s)]
    (p : ∀ s, X s) (F : Finset S) :
    ∀ (B : ∀ s, Set (X s)), (∀ s, IsCompact (B s)) → (∀ s, s ∉ F → B s = {p s}) →
      ∀ V : Set (∀ s, X s), IsOpen V → Set.pi univ B ⊆ V →
      ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧ {s | U s ≠ univ}.Finite ∧
        (∀ s, B s ⊆ U s) ∧ Set.pi univ U ⊆ V := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    intro B _ hsing V hV hBV
    have hsing' : ∀ s, B s = {p s} := fun s => hsing s (by simp)
    have hp : p ∈ V := hBV (fun s _ => by rw [hsing' s]; exact Set.mem_singleton _)
    obtain ⟨I, u, hIu, hIV⟩ := (isOpen_pi_iff.1 hV) p hp
    refine ⟨fun s => if s ∈ I then u s else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      by_cases hs : s ∈ I
      · simp only [hs, ↓reduceIte]; exact (hIu s hs).1
      · simp only [hs, ↓reduceIte]; exact isOpen_univ
    · refine I.finite_toSet.subset ?_
      intro s hs
      by_contra hsI
      apply hs
      have hsI' : s ∉ I := by simpa using hsI
      simp only [hsI', ↓reduceIte]
    · intro s
      dsimp only
      rw [hsing' s]
      by_cases hs : s ∈ I
      · simp only [hs, ↓reduceIte]; exact Set.singleton_subset_iff.2 (hIu s hs).2
      · simp only [hs, ↓reduceIte]; exact Set.subset_univ _
    · intro f hf
      apply hIV
      intro s hs
      have h1 := hf s (Set.mem_univ s)
      dsimp only at h1
      simp only [(Finset.mem_coe.1 hs), ↓reduceIte] at h1; exact h1
  | insert a F ha ih =>
    intro B hB hsing V hV hBV
    obtain ⟨Br, hBrdef⟩ : ∃ Br : ∀ s, Set (X s), Br = Function.update B a ({p a} : Set (X a)) :=
      ⟨_, rfl⟩
    have hBra : Br a = {p a} := by rw [hBrdef]; simp
    have hBrne : ∀ s, s ≠ a → Br s = B s := by
      intro s h; rw [hBrdef]; simp [h]
    have hBrc : ∀ s, IsCompact (Br s) := by
      intro s
      by_cases h : s = a
      · rw [h, hBra]; exact isCompact_singleton
      · rw [hBrne s h]; exact hB s
    have hsingBr : ∀ s, s ∉ F → Br s = {p s} := by
      intro s hs
      by_cases h : s = a
      · rw [h, hBra]
      · rw [hBrne s h]
        apply hsing s
        simp [h, hs]
    have hcont : Continuous (fun q : X a × (∀ s, X s) => Function.update q.2 a q.1) :=
      (continuous_update a).comp continuous_swap
    have hn : IsOpen ((fun q : X a × (∀ s, X s) => Function.update q.2 a q.1) ⁻¹' V) :=
      hV.preimage hcont
    have hsub1 : (B a) ×ˢ (Set.pi univ Br) ⊆
        (fun q : X a × (∀ s, X s) => Function.update q.2 a q.1) ⁻¹' V := by
      rintro ⟨x, f⟩ ⟨hx, hf⟩
      apply hBV
      intro s _
      dsimp only
      by_cases h : s = a
      · subst h
        simpa using hx
      · rw [Function.update_of_ne h]
        have h2 := hf s (Set.mem_univ s)
        rwa [hBrne s h] at h2
    obtain ⟨u, v, hu, hv, hBau, hLv, huv⟩ :=
      generalized_tube_lemma (hB a) (isCompact_univ_pi hBrc) hn hsub1
    obtain ⟨U'', hU''o, hU''fin, hU''B, hU''v⟩ := ih Br hBrc hsingBr v hv hLv
    have hUne : ∀ s, s ≠ a → Function.update U'' a u s = U'' s := by
      intro s h; simp [h]
    have hpa : p a ∈ U'' a := hU''B a (by rw [hBra]; exact Set.mem_singleton _)
    refine ⟨Function.update U'' a u, ?_, ?_, ?_, ?_⟩
    · intro s
      by_cases h : s = a
      · rw [h]; simpa using hu
      · rw [hUne s h]; exact hU''o s
    · refine (hU''fin.insert a).subset ?_
      intro s hs
      by_cases h : s = a
      · rw [h]; exact Set.mem_insert _ _
      · have hs' : Function.update U'' a u s ≠ univ := hs
        rw [hUne s h] at hs'
        exact Or.inr hs'
    · intro s
      by_cases h : s = a
      · rw [h]; simpa using hBau
      · have h2 := hU''B s
        rw [hBrne s h] at h2
        rw [hUne s h]
        exact h2
    · intro f hf
      have hg : Function.update f a (p a) ∈ Set.pi univ U'' := by
        intro s _
        by_cases h : s = a
        · rw [h]; simpa using hpa
        · rw [Function.update_of_ne h]
          have h2 := hf s (Set.mem_univ s)
          rw [hUne s h] at h2
          exact h2
      have hgv : Function.update f a (p a) ∈ v := hU''v hg
      have hfa : f a ∈ u := by
        have h3 := hf a (Set.mem_univ a)
        simpa using h3
      have key : Function.update (Function.update f a (p a)) a (f a) ∈ V :=
        huv (show (f a, Function.update f a (p a)) ∈ u ×ˢ v from ⟨hfa, hgv⟩)
      have hfeq : Function.update (Function.update f a (p a)) a (f a) = f := by
        rw [Function.update_idem, Function.update_eq_self]
      rw [hfeq] at key
      exact key

/-- Engelking 3.2.D.quasi-compact. The quasi-compact counterpart of Wallace's theorem: if each `A s`
is a quasi-compact subset of `X s` and `W` is an open subset of the product containing `∏ A s`,
then there are open sets `U s ⊆ X s`, differing from the whole space for only finitely many
indices, with `∏ A s ⊆ ∏ U s ⊆ W`. No separation axiom is assumed. -/
theorem exists_open_pi_between_of_isCompact_subsets {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s))
    (W : Set (∀ s, X s)) (hW : IsOpen W) (hAW : Set.pi univ A ⊆ W) :
    ∃ U : ∀ s, Set (X s),
      (∀ s, IsOpen (U s)) ∧
      Set.Finite {s : S | U s ≠ univ} ∧
      Set.pi univ A ⊆ Set.pi univ U ∧
      Set.pi univ U ⊆ W := by
  classical
  by_cases hne : ∀ s, (A s).Nonempty
  · choose p hp using hne
    -- Cover the compact set `∏ A s` by basic open cylinders contained in `W`.
    have hcov : ∀ y : ↥(Set.pi univ A), ∃ (I : Finset S) (u : ∀ s, Set (X s)),
        (∀ s, s ∈ I → IsOpen (u s) ∧ (y : ∀ s, X s) s ∈ u s) ∧ (I : Set S).pi u ⊆ W := by
      rintro ⟨y, hy⟩
      exact isOpen_pi_iff.1 hW y (hAW hy)
    choose I u hIu hIW using hcov
    have hUo : ∀ y : ↥(Set.pi univ A), IsOpen ((I y : Set S).pi (u y)) := fun y =>
      isOpen_set_pi (I y).finite_toSet (fun s hs => (hIu y s hs).1)
    have hcover : Set.pi univ A ⊆ ⋃ y : ↥(Set.pi univ A), (I y : Set S).pi (u y) := by
      intro x hx
      rw [Set.mem_iUnion]
      exact ⟨⟨x, hx⟩, fun s hs => (hIu ⟨x, hx⟩ s hs).2⟩
    obtain ⟨t, ht⟩ := (isCompact_univ_pi hA).elim_finite_subcover _ hUo hcover
    obtain ⟨F, hF⟩ : ∃ F : Finset S, F = t.biUnion I := ⟨_, rfl⟩
    obtain ⟨M, hM⟩ : ∃ M : Set (∀ s, X s), M = ⋃ y ∈ t, (I y : Set S).pi (u y) := ⟨_, rfl⟩
    have hMo : IsOpen M := by
      rw [hM]
      exact isOpen_biUnion (s := (t : Set ↥(Set.pi univ A))) (fun y _ => hUo y)
    have hMW : M ⊆ W := by
      rw [hM]
      exact Set.iUnion₂_subset fun y _ => hIW y
    have hAM : Set.pi univ A ⊆ M := by
      intro x hx
      obtain ⟨y, hy, hxy⟩ := Set.mem_iUnion₂.1 (ht hx)
      rw [hM]
      exact Set.mem_iUnion₂.2 ⟨y, hy, hxy⟩
    -- Membership in `M` depends only on the coordinates in `F`.
    have hcyl : ∀ f g : (∀ s, X s), (∀ s ∈ F, f s = g s) → f ∈ M → g ∈ M := by
      intro f g hfg hf
      rw [hM] at hf ⊢
      obtain ⟨y, hy, hfy⟩ := Set.mem_iUnion₂.1 hf
      refine Set.mem_iUnion₂.2 ⟨y, hy, fun s hs => ?_⟩
      have hsF : s ∈ F := by
        rw [hF]
        exact Finset.mem_biUnion.2 ⟨y, hy, Finset.mem_coe.1 hs⟩
      rw [← hfg s hsF]
      exact hfy s hs
    obtain ⟨A', hA'⟩ : ∃ A' : ∀ s, Set (X s), A' = fun s => if s ∈ F then A s else {p s} :=
      ⟨_, rfl⟩
    have hA'c : ∀ s, IsCompact (A' s) := by
      intro s
      rw [hA']
      dsimp only
      split_ifs
      · exact hA s
      · exact isCompact_singleton
    have hA'sing : ∀ s, s ∉ F → A' s = {p s} := by
      intro s hs
      rw [hA']
      dsimp only
      simp only [hs, ↓reduceIte]
    have hA'eq : ∀ s, s ∈ F → A' s = A s := by
      intro s hs
      rw [hA']
      dsimp only
      simp only [hs, ↓reduceIte]
    have hpiA'M : Set.pi univ A' ⊆ M := by
      intro f hf
      have hy : (fun s => if s ∈ F then f s else p s) ∈ Set.pi univ A := by
        intro s _
        by_cases hs : s ∈ F
        · simp only [hs, ↓reduceIte]
          have h1 := hf s (Set.mem_univ s)
          rw [hA'eq s hs] at h1
          exact h1
        · simp only [hs, ↓reduceIte]
          exact hp s
      exact hcyl _ f (fun s hs => by simp [hs]) (hAM hy)
    obtain ⟨U, hUo', hUfin, hUA', hUM⟩ := wallace_aux_I3_2_D_quasi_compact p F A' hA'c hA'sing M hMo hpiA'M
    refine ⟨fun s => if s ∈ F then U s else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      split_ifs
      · exact hUo' s
      · exact isOpen_univ
    · refine hUfin.subset ?_
      intro s hs
      have hs' : (if s ∈ F then U s else univ) ≠ univ := hs
      by_cases hsF : s ∈ F
      · simpa [hsF] using hs'
      · exact absurd (by simp [hsF]) hs'
    · intro f hf s _
      have h1 := hf s (Set.mem_univ s)
      by_cases hsF : s ∈ F
      · simp only [hsF, ↓reduceIte]
        have h2 := hUA' s
        rw [hA'eq s hsF] at h2
        exact h2 h1
      · simp only [hsF, ↓reduceIte]; exact Set.mem_univ _
    · intro f hf
      apply hMW
      have hgU : (fun s => if s ∈ F then f s else p s) ∈ Set.pi univ U := by
        intro s _
        dsimp only
        by_cases hsF : s ∈ F
        · have h1 := hf s (Set.mem_univ s)
          dsimp only at h1
          simp only [hsF, ↓reduceIte] at h1
          simp only [hsF, ↓reduceIte]
          exact h1
        · simp only [hsF, ↓reduceIte]
          exact hUA' s (by rw [hA'sing s hsF]; exact Set.mem_singleton _)
      exact hcyl _ f (fun s hs => by simp [hs]) (hUM hgU)
  · obtain ⟨s0, hs0⟩ := not_forall.1 hne
    have hA0 : A s0 = ∅ := Set.not_nonempty_iff_eq_empty.1 hs0
    refine ⟨fun s => if s = s0 then ∅ else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      split_ifs
      · exact isOpen_empty
      · exact isOpen_univ
    · refine (Set.finite_singleton s0).subset ?_
      intro s hs
      have hs' : (if s = s0 then (∅ : Set (X s)) else univ) ≠ univ := hs
      rw [Set.mem_singleton_iff]
      by_contra h
      exact hs' (by simp [h])
    · intro f hf
      have h1 := hf s0 (Set.mem_univ s0)
      simp [hA0] at h1
    · intro f hf
      have h1 := hf s0 (Set.mem_univ s0)
      simp at h1

/-- Engelking 3.2.D.quasi-compact (cited, not proved here; Unnamed, introduced in the book by
"One proves, however"). The limit of an inverse system of nonempty quasi-compact `T₀`-spaces is
quasi-compact and nonempty, provided that all bonding mappings are closed. -/
def Cited.compactSpace_limit_of_closed_bonding : Prop :=
  ∀ (Idx : Type v) [Preorder Idx] (X : Idx → Type u) [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X),
    (∀ σ, Nonempty (X σ)) → (∀ σ, CompactSpace (X σ)) → (∀ σ, T0Space (X σ)) →
    (∀ σ ρ, ρ ≤ σ → IsClosedMap (S.bond σ ρ)) →
    Nonempty S.Limit ∧ CompactSpace S.Limit

end Engelking

end I3_2_D_quasi_compact

section I3_3_11

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.11. A space is locally compact exactly when it is homeomorphic to an open
subspace of some compact space. The compact space is taken in the universe of `X` (D6). -/
theorem isLocallyCompactSpace_iff_homeomorph_open_subspace_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] :
    IsLocallyCompactSpace X ↔
      ∃ (K : Type u) (_ : TopologicalSpace K), IsCompactSpace K ∧
        ∃ U : Set K, IsOpen U ∧ Nonempty (X ≃ₜ ↥U) := by
  constructor
  · intro h
    -- A locally compact space is Tychonoff by 3.3.1, so in particular Hausdorff.
    have hT : IsTychonoff X := isTychonoff_of_isLocallyCompactSpace h
    have : T35Space X := isTychonoff_iff_t35Space.mp hT
    have : T2Space X := inferInstance
    have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.mp h
    -- The one-point compactification is compact Hausdorff, and `X` is open in it.
    refine ⟨OnePoint X, inferInstance, isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩,
      range ((↑) : X → OnePoint X), OnePoint.isOpen_range_coe, ?_⟩
    exact ⟨OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph⟩
  · rintro ⟨K, _, hK, U, hU, ⟨e⟩⟩
    obtain ⟨hT2K, hcK⟩ := isCompactSpace_iff.1 hK
    have : T2Space K := hT2K
    have : CompactSpace K := hcK
    -- `U` is open in the compact space `K`, hence locally compact; `X` is homeomorphic to it.
    have : LocallyCompactSpace ↥U := hU.locallyCompactSpace
    have : LocallyCompactSpace X := e.isOpenEmbedding.locallyCompactSpace
    have : T2Space X := e.isEmbedding.t2Space
    exact isLocallyCompactSpace_iff_locallyCompactSpace.mpr inferInstance

end Engelking

end I3_3_11

section I3_3_13

open Set Topology
namespace Engelking

universe u

/-- A subspace `univ` is compact (in Engelking's sense) iff the whole space is. -/
private theorem isCompactSpace_univ_iff' {Y : Type u} [TopologicalSpace Y] :
    IsCompactSpace ↥(univ : Set Y) ↔ IsCompactSpace Y := by
  constructor
  · intro h
    obtain ⟨hT, hC⟩ := isCompactSpace_iff.1 h
    exact isCompactSpace_iff.2 ⟨(Homeomorph.Set.univ Y).symm.isEmbedding.t2Space,
      (Homeomorph.Set.univ Y).compactSpace⟩
  · intro h
    obtain ⟨hT, hC⟩ := isCompactSpace_iff.1 h
    exact isCompactSpace_iff.2 ⟨(Homeomorph.Set.univ Y).isEmbedding.t2Space,
      (Homeomorph.Set.univ Y).symm.compactSpace⟩

/-- A factor of a product is Hausdorff as soon as the product restricted to a set of
pointwise nonempty factors is Hausdorff: each factor embeds as a coordinate slice. -/
private theorem t2Space_of_pi_t2 {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, (A s).Nonempty) (hT : T2Space ↥(Set.pi univ A)) (s : S) :
    T2Space ↥(A s) := by
  classical
  let p : ∀ t, X t := fun t => (hA t).some
  have hp : ∀ t, p t ∈ A t := fun t => (hA t).some_mem
  let φ : ↥(A s) → ↥(Set.pi univ A) := fun y =>
    ⟨Function.update p s y.1, fun t _ => by
      by_cases h : t = s
      · rw [h]
        simp only [Function.update_self]; exact y.2
      · rw [Function.update_of_ne h]
        exact hp t⟩
  let ψ : ↥(Set.pi univ A) → ↥(A s) := fun z => ⟨z.1 s, z.2 s (mem_univ s)⟩
  have hφ : Continuous φ :=
    Continuous.subtype_mk (continuous_const.update s continuous_subtypeVal) _
  have hψ : Continuous ψ :=
    Continuous.subtype_mk ((continuous_apply s).comp continuous_subtypeVal) _
  have hLI : Function.LeftInverse ψ φ := fun y => Subtype.ext (by simp [φ, ψ])
  exact (Function.LeftInverse.isEmbedding hLI hψ hφ).t2Space

/-- A product of compact spaces, each given as a subset with a Hausdorff compact subspace
structure, is a compact space. -/
private theorem isCompactSpace_pi_univ {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (C : ∀ s, Set (X s)) (hC : ∀ s, IsCompactSpace ↥(C s)) :
    IsCompactSpace ↥(Set.pi univ C) := by
  refine isCompactSpace_iff.2 ⟨?_, ?_⟩
  · have hT : ∀ s, T2Space ↥(C s) := fun s => (isCompactSpace_iff.1 (hC s)).1
    let f : ↥(Set.pi univ C) → (∀ s, ↥(C s)) := fun z s => ⟨z.1 s, z.2 s (mem_univ s)⟩
    let g : (∀ s, ↥(C s)) → ↥(Set.pi univ C) := fun w => ⟨fun s => (w s).1, fun s _ => (w s).2⟩
    have hf : Continuous f :=
      continuous_pi fun s => Continuous.subtype_mk ((continuous_apply s).comp continuous_subtypeVal) _
    have hg : Continuous g :=
      Continuous.subtype_mk (continuous_pi fun s => continuous_subtypeVal.comp (continuous_apply s)) _
    have hLI : Function.LeftInverse g f := fun z => Subtype.ext rfl
    have : ∀ s, T2Space ↥(C s) := hT
    exact (Function.LeftInverse.isEmbedding hLI hg hf).t2Space
  · exact isCompact_iff_compactSpace.1 (isCompact_univ_pi fun s =>
      isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 (hC s)).2)

/-- Core step of the necessity direction. If `U` is a neighbourhood of `q` in a product whose
closure is compact, then there is a finite set of coordinates `I` and open neighbourhoods `W s`
of the coordinates `q s` such that `W s = X s` off `I`, and every `closure (W s)` is compact. -/
private theorem exists_finite_box_compact {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (q : ∀ s, X s) (U : Set (∀ s, X s)) (hU : IsNbhd q U)
    (hc : IsCompactSpace ↥(closure U)) :
    ∃ I : Finset S, ∃ W : ∀ s, Set (X s), (∀ s, IsNbhd (q s) (W s)) ∧
      (∀ s, s ∉ I → W s = univ) ∧ ∀ s, IsCompactSpace ↥(closure (W s)) := by
  classical
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU.1 q hU.2
  let W : ∀ s, Set (X s) := fun s => if s ∈ I then u s else univ
  have hWo : ∀ s, IsOpen (W s) := by
    intro s
    by_cases hs : s ∈ I
    · simp only [W, hs, ↓reduceIte]; exact (hu s hs).1
    · simp only [W, hs, ↓reduceIte]; exact isOpen_univ
  have hqW : ∀ s, q s ∈ W s := by
    intro s
    by_cases hs : s ∈ I
    · simp only [W, hs, ↓reduceIte]; exact (hu s hs).2
    · simp only [W, hs, ↓reduceIte]; exact mem_univ _
  have hWU : Set.pi univ W ⊆ U := by
    intro z hz
    apply hsub
    rw [Set.mem_pi]
    intro a ha
    rw [Set.mem_pi] at hz
    have h := hz a (mem_univ a)
    have ha' : a ∈ I := Finset.mem_coe.1 ha
    simp only [W, ha', ↓reduceIte] at h
    exact h
  have hsubcl : closure (Set.pi univ W) ⊆ closure U :=
    closure_minimal (hWU.trans subset_closure) isClosed_closure
  have hcl : IsCompact (closure (Set.pi univ W)) :=
    IsCompact.of_isClosed_subset (isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2)
      isClosed_closure hsubcl
  have hT : T2Space ↥(closure (Set.pi univ W)) := by
    have := (isCompactSpace_iff.1 hc).1
    exact (Topology.IsEmbedding.inclusion hsubcl).t2Space
  have hne' : (Set.pi univ fun s => closure (W s)).Nonempty :=
    ⟨q, fun t _ => subset_closure (hqW t)⟩
  rw [closure_pi_eq_pi_closure W] at hcl hT
  have hC : ∀ s, IsCompact (closure (W s)) := by
    intro s
    have h1 := hcl.image (continuous_apply s)
    rwa [Set.eval_image_univ_pi hne'] at h1
  refine ⟨I, W, fun s => ⟨hWo s, hqW s⟩, fun s hs => by simp only [W, hs, ↓reduceIte], fun s => ?_⟩
  exact isCompactSpace_iff.2
    ⟨t2Space_of_pi_t2 (fun t => closure (W t)) (fun t => ⟨q t, subset_closure (hqW t)⟩) hT s,
      isCompact_iff_compactSpace.1 (hC s)⟩

/-- Engelking 3.3.13. A product of a family of non-empty spaces is locally compact if and only if
every factor is locally compact and all but finitely many factors are compact. The index set and the
factors live in the single universe `Type u` (D6). -/
theorem isLocallyCompactSpace_pi_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsLocallyCompactSpace (∀ s, X s) ↔
      (∀ s, IsLocallyCompactSpace (X s)) ∧
        ∃ S₀ : Set S, S₀.Finite ∧ ∀ s, s ∉ S₀ → IsCompactSpace (X s) := by
  constructor
  · intro hL
    classical
    let p : ∀ s, X s := fun s => (hne s).some
    have hloc : ∀ s, IsLocallyCompactSpace (X s) := by
      intro s x
      obtain ⟨U, hU, hc⟩ := hL (Function.update p s x)
      obtain ⟨_, W, hW, _, hWc⟩ := exists_finite_box_compact _ U hU hc
      refine ⟨W s, ?_, hWc s⟩
      have h := hW s
      rwa [Function.update_self] at h
    refine ⟨hloc, ?_⟩
    obtain ⟨U, hU, hc⟩ := hL p
    obtain ⟨I, W, _, hWu, hWc⟩ := exists_finite_box_compact p U hU hc
    refine ⟨(I : Set S), I.finite_toSet, fun s hs => ?_⟩
    have hsI : s ∉ I := fun h => hs (Finset.mem_coe.2 h)
    have h1 := hWc s
    rw [hWu s hsI, closure_univ] at h1
    exact isCompactSpace_univ_iff'.1 h1
  · rintro ⟨hloc, S₀, hS₀, hcpt⟩ x
    have hV : ∀ s, ∃ V : Set (X s), IsNbhd (x s) V ∧ IsCompactSpace ↥(closure V) ∧
        (s ∉ S₀ → V = univ) := by
      intro s
      by_cases hs : s ∈ S₀
      · obtain ⟨V, hVn, hVc⟩ := hloc s (x s)
        exact ⟨V, hVn, hVc, fun h => absurd hs h⟩
      · refine ⟨univ, ⟨isOpen_univ, mem_univ _⟩, ?_, fun _ => rfl⟩
        rw [closure_univ]
        exact isCompactSpace_univ_iff'.2 (hcpt s hs)
    choose V hVn hVc hVu using hV
    have hUeq : Set.pi univ V = Set.pi (S₀ : Set S) V := by
      ext z
      simp only [mem_pi, mem_univ, true_implies]
      constructor
      · intro h s hs
        exact h s
      · intro h s
        by_cases hs : s ∈ S₀
        · exact h s hs
        · rw [hVu s hs]
          exact mem_univ _
    refine ⟨Set.pi univ V, ⟨?_, fun s _ => (hVn s).2⟩, ?_⟩
    · rw [hUeq]
      exact isOpen_set_pi hS₀ fun s _ => (hVn s).1
    · rw [closure_pi_eq_pi_closure V]
      exact isCompactSpace_pi_univ (fun s => closure (V s)) fun s => hVc s

end Engelking

end I3_3_13

section I3_3_14

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the space A(ℵ₀) of Example 1.4.20 (built as in 1.1.8 on a set of cardinality ℵ₀).
-- A type synonym for `ℕ`, so that its topology is not confused with the usual one on `ℕ`.
/-- Engelking 3.3.14. Local construction: the set `ℕ`, regarded as the space `A(ℵ₀)`. -/
def AlexA0 : Type := ℕ

/-- Engelking 3.3.14. Local construction: the accumulation point `x₀ = 0` of `AlexA0`. -/
def AlexA0.x0 : AlexA0 := (0 : ℕ)

/-- Engelking 3.3.14. Local construction: `AlexA0` carries the cofinite-at-a-point topology of
1.1.8, with the point `x₀`. -/
instance : TopologicalSpace AlexA0 := cofiniteAtPoint (0 : ℕ)

-- LOCAL DEF: the space A(𝔠) of Example 1.4.20 (built as in 1.1.8 on a set of cardinality 𝔠).
-- A type synonym for `ℝ`, so that its topology is not confused with the usual one on `ℝ`.
/-- Engelking 3.3.14. Local construction: the set `ℝ`, regarded as the space `A(𝔠)`. -/
def AlexAc : Type := ℝ

/-- Engelking 3.3.14. Local construction: the accumulation point `y₀ = 0` of `AlexAc`. -/
def AlexAc.y0 : AlexAc := (0 : ℝ)

/-- Engelking 3.3.14. Local construction: `AlexAc` carries the cofinite-at-a-point topology of
1.1.8, with the point `y₀`. -/
instance : TopologicalSpace AlexAc := cofiniteAtPoint (0 : ℝ)

-- LOCAL DEF: the space Z of Example 2.3.36, the product `A(ℵ₀) × A(𝔠)` with the point `(x₀, y₀)` removed.
/-- Engelking 3.3.14. Local construction: the set `Z = X × Y ∖ {(x₀, y₀)}` of Example 2.3.36, as a
subset of the product of `AlexA0` and `AlexAc`. -/
def exampleZ' : Set (AlexA0 × AlexAc) := {(AlexA0.x0, AlexAc.y0)}ᶜ

/-- Auxiliary: a cofinite-at-a-point topology is Hausdorff. -/
private theorem cof_t2 {X : Type} (x₀ : X) : @T2Space X (cofiniteAtPoint x₀) := by
  let : TopologicalSpace X := cofiniteAtPoint x₀
  refine ⟨?_⟩
  intro x y hxy
  by_cases hx : x = x₀
  · refine ⟨{y}ᶜ, {y}, ?_, ?_, mem_compl_singleton_iff.2 hxy, mem_singleton y, disjoint_compl_left⟩
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton y))
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => hxy (hx.trans (mem_singleton_iff.1 h)))
  · refine ⟨{x}, {x}ᶜ, ?_, ?_, mem_singleton x, mem_compl_singleton_iff.2 (Ne.symm hxy), disjoint_compl_right⟩
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))

/-- Auxiliary: a cofinite-at-a-point topology is compact. -/
private theorem cof_compact {X : Type} (x₀ : X) : @CompactSpace X (cofiniteAtPoint x₀) := by
  let : TopologicalSpace X := cofiniteAtPoint x₀
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (mem_univ x₀))
  have hfin : (U i0)ᶜ.Finite := by
    rcases (isOpen_cofiniteAtPoint_iff x₀ (U i0)).1 (hU i0) with h | h
    · exact absurd hi0 h
    · exact h
  choose g hg using fun x : X => mem_iUnion.1 (hcov (mem_univ x))
  classical
  refine ⟨insert i0 (hfin.toFinset.image g), ?_⟩
  intro y _
  by_cases hy : y ∈ U i0
  · exact mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self _ _, hy⟩
  · exact mem_iUnion₂.2 ⟨g y, Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (hfin.mem_toFinset.2 hy)), hg y⟩

private theorem alexA0_t2 : T2Space AlexA0 := cof_t2 (0 : ℕ)
private theorem alexA0_compact : CompactSpace AlexA0 := cof_compact (0 : ℕ)
private theorem alexAc_t2 : T2Space AlexAc := cof_t2 (0 : ℝ)
private theorem alexAc_compact : CompactSpace AlexAc := cof_compact (0 : ℝ)

/-- Auxiliary: an open subset of a compact Hausdorff space is locally compact (Engelking's sense). -/
private theorem isLocallyCompact_of_isOpen_compact {P : Type*} [TopologicalSpace P]
    [CompactSpace P] [T2Space P] {Z : Set P} (hZ : IsOpen Z) : IsLocallyCompactSpace ↥Z := by
  have : WeaklyLocallyCompactSpace P := inferInstance
  have : LocallyCompactSpace P := WeaklyLocallyCompactSpace.locallyCompactSpace
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2 hZ.locallyCompactSpace

/-- Engelking 3.3.14. Every discrete space is locally compact. -/
theorem isLocallyCompactSpace_of_discreteTopology {X : Type u} [TopologicalSpace X]
    [DiscreteTopology X] : IsLocallyCompactSpace X := by
  intro x
  refine ⟨{x}, ⟨isOpen_discrete _, mem_singleton x⟩, ?_⟩
  rw [(isClosed_discrete _).closure_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩

/-- Engelking 3.3.14. The real line is locally compact. -/
theorem isLocallyCompactSpace_real : IsLocallyCompactSpace ℝ :=
  isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance

/-- Engelking 3.3.14. The real line is homeomorphic to the open interval `(-1, 1)`. -/
theorem homeomorphic_real_Ioo_neg_one_one : Homeomorphic ℝ ↥(Ioo (-1 : ℝ) 1) :=
  homeomorphic_iff_nonempty.2 ⟨(orderIsoIooNegOneOne ℝ).toHomeomorph⟩

/-- Engelking 3.3.14. The open interval `(-1, 1)` is an open subspace of `[-1, 1]`. -/
theorem isOpen_Ioo_neg_one_one_in_Icc :
    IsOpen (Subtype.val ⁻¹' Ioo (-1 : ℝ) 1 : Set ↥(Icc (-1 : ℝ) 1)) :=
  isOpen_Ioo.preimage continuous_subtypeVal

/-- Engelking 3.3.14. The closed interval `[-1, 1]` is a compact space. -/
theorem isCompactSpace_Icc_neg_one_one : IsCompactSpace ↥(Icc (-1 : ℝ) 1) :=
  isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_Icc⟩

/-- Engelking 3.3.14. Euclidean `n`-space `ℝⁿ` is locally compact, for every `n`. -/
theorem isLocallyCompactSpace_fin_pi_real (n : ℕ) : IsLocallyCompactSpace (Fin n → ℝ) :=
  isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance

/-- Auxiliary: the point `ω₁` of the ordinal space `W`. -/
private noncomputable def ordW1 : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- Auxiliary: `W₀` is open in `W`, being the complement of the point `ω₁`. -/
private theorem isOpen_ordinalW0_aux : IsOpen ordinalW0 := by
  have := ordinalW_t2Space
  have h : ordinalW0 = {ordW1}ᶜ := by
    ext x
    constructor
    · intro h hx
      exact h (congrArg Subtype.val (mem_singleton_iff.1 hx))
    · intro h hx
      exact h (mem_singleton_iff.2 (Subtype.ext hx))
  rw [h]
  exact isOpen_compl_singleton

/-- Engelking 3.3.14. The space `W₀` of all countable ordinal numbers is locally compact. -/
theorem isLocallyCompactSpace_ordinalW0 : IsLocallyCompactSpace ↥ordinalW0 := by
  have := ordinalW_t2Space
  have hc := isCompactSpace_iff.1 ordinalW_isCompactSpace
  have := hc.2
  exact isLocallyCompact_of_isOpen_compact isOpen_ordinalW0_aux

/-- Engelking 3.3.14. The product `A(ℵ₀) × A(𝔠)` is a compact space. -/
theorem isCompactSpace_alexA0_prod_alexAc : IsCompactSpace (AlexA0 × AlexAc) := by
  have := alexA0_t2
  have := alexAc_t2
  have := alexA0_compact
  have := alexAc_compact
  exact isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 3.3.14. The space `Z` of Example 2.3.36 is an open subset of `A(ℵ₀) × A(𝔠)`. -/
theorem isOpen_exampleZ : IsOpen exampleZ' := by
  have := alexA0_t2
  have := alexAc_t2
  unfold exampleZ'
  exact isOpen_compl_singleton

/-- Engelking 3.3.14. The space `Z` of Example 2.3.36 is locally compact. -/
theorem isLocallyCompactSpace_exampleZ : IsLocallyCompactSpace ↥exampleZ' := by
  have := alexA0_t2
  have := alexAc_t2
  have := alexA0_compact
  have := alexAc_compact
  exact isLocallyCompact_of_isOpen_compact isOpen_exampleZ

/-- Engelking 3.3.14. The space `Z` of Example 2.3.36 is not normal. This makes `Z` an example of a
non-normal locally compact space. -/
theorem not_isNormalSpace_exampleZ' : ¬ IsNormalSpace ↥exampleZ' := by
  have := alexA0_t2
  have := alexAc_t2
  have : Infinite AlexA0 := inferInstanceAs (Infinite ℕ)
  rintro ⟨-, hN⟩
  have memZ : ∀ (a : AlexA0) (b : AlexAc), (a, b) ∈ exampleZ' ↔
      ¬ (a = AlexA0.x0 ∧ b = AlexAc.y0) := by
    intro a b
    unfold exampleZ'
    simp [Prod.ext_iff]
  -- the two disjoint closed sets: the points over `y₀`, and the points over `x₀`
  have hAc : IsClosed {z : ↥exampleZ' | z.1.2 = AlexAc.y0} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have hBc : IsClosed {z : ↥exampleZ' | z.1.1 = AlexA0.x0} :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hdisj : {z : ↥exampleZ' | z.1.2 = AlexAc.y0} ∩
      {z : ↥exampleZ' | z.1.1 = AlexA0.x0} = ∅ := by
    ext z
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false,
      not_and]
    intro h1 h2
    exact z.2 (Prod.ext h2 h1)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN _ _ hAc hBc hdisj
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  obtain ⟨O', hO', hOV⟩ := isOpen_induced_iff.1 hV
  have memU : ∀ z : ↥exampleZ', z ∈ U ↔ z.1 ∈ O := fun z => by rw [← hOU]; rfl
  have memV : ∀ z : ↥exampleZ', z ∈ V ↔ z.1 ∈ O' := fun z => by rw [← hOV]; rfl
  -- Every point `(x, y₀)` with `x ≠ x₀` lies in `U`.
  have hA_mem : ∀ x : AlexA0, x ≠ AlexA0.x0 → (x, AlexAc.y0) ∈ O := by
    intro x hx
    have hzZ : (x, AlexAc.y0) ∈ exampleZ' := (memZ x _).2 fun h => hx h.1
    have hmem := hAU (show (⟨(x, AlexAc.y0), hzZ⟩ : ↥exampleZ') ∈
      {z : ↥exampleZ' | z.1.2 = AlexAc.y0} from rfl)
    exact (memU _).1 hmem
  -- Boxes around these points; the `v`-sides have finite complement.
  have hbox : ∀ x : AlexA0, ∃ (u : Set AlexA0) (v : Set AlexAc), vᶜ.Finite ∧
      (x ≠ AlexA0.x0 → IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ AlexAc.y0 ∈ v ∧ u ×ˢ v ⊆ O) := by
    intro x
    by_cases hx : x = AlexA0.x0
    · exact ⟨univ, univ, by simp, fun h => absurd hx h⟩
    · obtain ⟨u, v, hu, hv, hxu, hyv, hsub⟩ := isOpen_prod_iff.1 hO _ _ (hA_mem x hx)
      refine ⟨u, v, ?_, fun _ => ⟨hu, hv, hxu, hyv, hsub⟩⟩
      rcases (isOpen_cofiniteAtPoint_iff (0 : ℝ) v).1 hv with h | h
      · exact absurd hyv h
      · exact h
  choose u v hvfin huv using hbox
  -- The bad values of `y` form a countable set; choose `y ≠ y₀` outside it.
  have : Countable AlexA0 := inferInstanceAs (Countable ℕ)
  have hcount : (⋃ x : AlexA0, ((v x)ᶜ ∪ {AlexAc.y0})).Countable :=
    Set.countable_iUnion fun x => ((hvfin x).union (Set.finite_singleton _)).countable
  obtain ⟨y, hy⟩ : ∃ y : AlexAc, y ∉ ⋃ x : AlexA0, ((v x)ᶜ ∪ {AlexAc.y0}) := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    exact Cardinal.not_countable_real (Set.Countable.mono (fun t _ => hcon t) hcount)
  have hy0 : y ≠ AlexAc.y0 := fun h =>
    hy (mem_iUnion.2 ⟨AlexA0.x0, Or.inr (mem_singleton_iff.2 h)⟩)
  have hyv : ∀ x : AlexA0, y ∈ v x := fun x => by
    by_contra h
    exact hy (mem_iUnion.2 ⟨x, Or.inl h⟩)
  -- Hence the points `(x, y)` with `x ≠ x₀` all lie in `O`.
  have hrow : ∀ x : AlexA0, x ≠ AlexA0.x0 → (x, y) ∈ O := fun x hx =>
    (huv x hx).2.2.2.2 (Set.mk_mem_prod (huv x hx).2.2.1 (hyv x))
  -- The point `(x₀, y)` lies in `V`; its box meets the row over `y`.
  have hzB : (AlexA0.x0, y) ∈ exampleZ' := (memZ _ _).2 fun h => hy0 h.2
  have hBy := hBV (show (⟨(AlexA0.x0, y), hzB⟩ : ↥exampleZ') ∈
    {z : ↥exampleZ' | z.1.1 = AlexA0.x0} from rfl)
  obtain ⟨u', v', hu', hv', hinf, hyy, hsub'⟩ := isOpen_prod_iff.1 hO' _ _ ((memV _).1 hBy)
  have hfin' : u'ᶜ.Finite := by
    rcases (isOpen_cofiniteAtPoint_iff (0 : ℕ) u').1 hu' with h | h
    · exact absurd hinf h
    · exact h
  obtain ⟨x, hxu', hx0⟩ : ∃ x ∈ u', x ≠ AlexA0.x0 := by
    by_contra hcon
    push Not at hcon
    have hsub : ({AlexA0.x0}ᶜ : Set AlexA0) ⊆ u'ᶜ := fun x hx hxu => hx (hcon x hxu)
    exact (Set.Infinite.mono hsub (Set.finite_singleton AlexA0.x0).infinite_compl) hfin'
  have hzZ : ((x, y) : AlexA0 × AlexAc) ∈ exampleZ' := (memZ _ _).2 fun h => hy0 h.2
  have hxO : (x, y) ∈ O := hrow x hx0
  have hxO' : (x, y) ∈ O' := hsub' (Set.mk_mem_prod hxu' hyy)
  have hboth : (⟨(x, y), hzZ⟩ : ↥exampleZ') ∈ U ∩ V :=
    ⟨(memU _).2 hxO, (memV _).2 hxO'⟩
  rw [hUV] at hboth
  exact hboth

end Engelking

end I3_3_14

section I3_3_16

open Set Topology

namespace Engelking

universe u

/-! ### Helpers on the spaces `A(𝔪)` (as in 3.1.25.c) -/

private theorem aSpace_compact_I3_3_16 (m : Cardinal.{u}) : CompactSpace (ASpace m) := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (mem_univ (none : ASpace m)))
  have hfin : (U i0)ᶜ.Finite := by
    rcases (isOpen_aSpace_iff m (U i0)).1 (hU i0) with h | h
    · exact absurd hi0 h
    · exact h
  choose g hg using fun x : ASpace m => mem_iUnion.1 (hcov (mem_univ x))
  refine ⟨insert i0 (hfin.toFinset.image g), fun x _ => ?_⟩
  by_cases hx : x ∈ U i0
  · exact mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self _ _, hx⟩
  · have hxF : x ∈ hfin.toFinset := (Set.Finite.mem_toFinset hfin).2 hx
    exact mem_iUnion₂.2 ⟨g x, Finset.mem_insert_of_mem (Finset.mem_image_of_mem g hxF), hg x⟩

private theorem aSpace_t2_I3_3_16 (m : Cardinal.{u}) : T2Space (ASpace m) := by
  refine ⟨fun x y hxy => ?_⟩
  by_cases hx : x = none
  · subst hx
    have hy : y ≠ none := fun h => hxy h.symm
    have hOu : IsOpen ({y}ᶜ : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton y))
    have hOv : IsOpen ({y} : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inl fun h => hy (mem_singleton_iff.1 h).symm)
    exact ⟨{y}ᶜ, {y}, hOu, hOv, mem_compl_singleton_iff.2 (fun h => hy (mem_singleton_iff.1 h).symm),
      mem_singleton y, disjoint_compl_left⟩
  · have hOu : IsOpen ({x} : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)
    have hOv : IsOpen ({x}ᶜ : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))
    exact ⟨{x}, {x}ᶜ, hOu, hOv, mem_singleton x, mem_compl_singleton_iff.2 hxy.symm,
      disjoint_compl_right⟩

private instance instT2ASpace (m : Cardinal.{u}) : T2Space (ASpace m) := aSpace_t2_I3_3_16 m

private instance instCompactASpace (m : Cardinal.{u}) : CompactSpace (ASpace m) :=
  aSpace_compact_I3_3_16 m

private theorem aSpace_isOpen_singleton_of_ne_I3_3_16 {m : Cardinal.{u}} {z : ASpace m} (hz : z ≠ none) :
    IsOpen ({z} : Set (ASpace m)) :=
  (isOpen_aSpace_iff m _).2 (Or.inl fun h => hz (Set.mem_singleton_iff.1 h).symm)

private theorem aSpace_isOpen_compl_singleton_I3_3_16 {m : Cardinal.{u}} (z : ASpace m) :
    IsOpen ({z}ᶜ : Set (ASpace m)) := by
  by_cases hz : z = none
  · subst hz
    exact (isOpen_aSpace_iff m _).2 (Or.inl fun h => h (Set.mem_singleton _))
  · exact (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact Set.finite_singleton z))

/-- Auxiliary: a locally compact space in the sense of the Hausdorff-closure definition, from the
Mathlib notion for a Hausdorff space. -/
private theorem isLocallyCompactSpace_of_locallyCompactSpace {X : Type u} [TopologicalSpace X]
    [T2Space X] [LocallyCompactSpace X] : IsLocallyCompactSpace X := by
  intro x
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds x
  have hsub : closure (interior K) ⊆ K := closure_minimal interior_subset hK.isClosed
  refine ⟨interior K, ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hKn⟩, ?_⟩
  exact ⟨inferInstance, isCompact_iff_compactSpace.1 (hK.of_isClosed_subset isClosed_closure hsub)⟩

/-- Auxiliary: a locally compact space (Engelking's sense) is weakly locally compact in Mathlib's
sense. -/
private theorem weaklyLocallyCompact_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : WeaklyLocallyCompactSpace X := by
  refine ⟨fun x => ?_⟩
  obtain ⟨U, hU, hc⟩ := h x
  obtain ⟨hUo, hUx⟩ : IsOpen U ∧ x ∈ U := hU
  exact ⟨closure U, isCompact_iff_compactSpace.2 (show T2Space _ ∧ CompactSpace _ from hc).2,
    Filter.mem_of_superset (hUo.mem_nhds hUx) subset_closure⟩

/-! ### The quotient ℝ/N of Example 1.4.17 -/

/-- Engelking 3.3.16. The map `f : ℝ → Y` of Example 1.4.17 is onto `Y`. -/
theorem example1417Map_surjective : Function.Surjective example1417Map := by
  intro b
  rcases b with _ | ⟨x, hx⟩
  · exact ⟨1, example1417Map_of_mem (show (1 : ℝ) ∈ posIntegers from ⟨1, Nat.one_pos, by norm_num⟩)⟩
  · exact ⟨x, example1417Map_of_not_mem hx⟩

-- `Engelking.isClosedMapping_example1417Map` is also declared, with the same statement, in `Engelking.Ch2.S2_4.I2_4_20`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

/-- Engelking 3.3.16. In Example 1.4.17 the map `f` identifies exactly the points of the set `N`
of positive integers to one point, and it keeps every other point apart. -/
theorem example1417Map_eq_iff (x y : ℝ) :
    example1417Map x = example1417Map y ↔ x = y ∨ (x ∈ posIntegers ∧ y ∈ posIntegers) := by
  constructor
  · intro h
    by_cases hx : x ∈ posIntegers <;> by_cases hy : y ∈ posIntegers
    · exact Or.inr ⟨hx, hy⟩
    · rw [example1417Map_of_mem hx, example1417Map_of_not_mem hy] at h
      simp at h
    · rw [example1417Map_of_not_mem hx, example1417Map_of_mem hy] at h
      simp at h
    · rw [example1417Map_of_not_mem hx, example1417Map_of_not_mem hy] at h
      exact Or.inl (congrArg Subtype.val (Option.some_injective _ h))
  · rintro (rfl | ⟨hx, hy⟩)
    · rfl
    · rw [example1417Map_of_mem hx, example1417Map_of_mem hy]

/-- Engelking 3.3.16. In Example 1.4.17 the map `f` is a quotient mapping, so `Y` is the quotient
space `ℝ/N` obtained by identifying `N` to a point. -/
theorem isQuotientMapping_example1417Map : IsQuotientMapping example1417Map := by
  obtain ⟨hc, hcl⟩ := isClosedMapping_iff.1 isClosedMapping_example1417Map
  exact isQuotientMapping_iff.2 ⟨hc, hcl.isQuotientMap hc example1417Map_surjective⟩

/-- Engelking 3.3.16. The space `Y` of Example 1.4.17 has no countable base at the point `y₀`. -/
theorem not_exists_countable_isBaseAt_example1417 :
    ¬ ∃ B : Set (Set Example1417Space),
      IsBaseAt (show Example1417Space from none) B ∧ B.Countable := by
  rintro ⟨B, hB, hc⟩
  exact not_isBaseAt_y0_example1417_of_countable _ rfl B hc hB

/-- Engelking 3.3.16. The space `Y` of Example 1.4.17 is not locally compact. This follows from
Corollary 3.3.7 and the failure of a countable base at `y₀`. -/
theorem not_isLocallyCompactSpace_example1417 : ¬ IsLocallyCompactSpace Example1417Space := by
  intro h
  have hcont : Continuous example1417Map := continuous_coinduced_rng
  have hw := weight_le_weight_of_isLocallyCompactSpace_of_isContinuousImage (X := ℝ)
    (Y := Example1417Space) h ⟨example1417Map, hcont, example1417Map_surjective⟩
  rw [weight_real_eq_aleph0] at hw
  exact absurd hw (not_le.2 aleph0_lt_weight_example1417)

/-! ### Identifying a closed subset of the space Z of Example 2.3.36 to a point -/

/-- Engelking 3.3.16 (local construction). The subspace `Z = A(ℵ₀) × A(𝔠) \ {(x₀, y₀)}` of
Example 2.3.36, where `x₀` and `y₀` are the accumulation points (`none`). -/
-- LOCAL DEF
def exampleZSet : Set (ASpace Cardinal.aleph0 × ASpace Cardinal.continuum) :=
  {p | ¬ (p.1 = none ∧ p.2 = none)}

/-- Engelking 3.3.16 (local construction). The closed subset `A = (X \ {x₀}) × {y₀}` of `Z`
from the proof in Example 2.3.36. -/
-- LOCAL DEF
def exampleZA : Set ↥exampleZSet := {z | z.1.2 = none}

/-- Auxiliary: `Z` is an open subset of the product, its complement being the single point
`(x₀, y₀)`. -/
private theorem isOpen_exampleZSet : IsOpen exampleZSet := by
  have h : exampleZSet =
      (fun p : ASpace Cardinal.aleph0 × ASpace Cardinal.continuum => p.1) ⁻¹'
          ({none} : Set (ASpace Cardinal.aleph0))ᶜ ∪
        (fun p : ASpace Cardinal.aleph0 × ASpace Cardinal.continuum => p.2) ⁻¹'
          ({none} : Set (ASpace Cardinal.continuum))ᶜ := by
    ext ⟨a, b⟩
    simp only [exampleZSet, Set.mem_ofPred_eq, Set.mem_union, Set.mem_preimage, Set.mem_compl_iff]
    tauto
  rw [h]
  exact ((aSpace_isOpen_compl_singleton_I3_3_16 _).preimage continuous_fst).union
    ((aSpace_isOpen_compl_singleton_I3_3_16 _).preimage continuous_snd)

/-- Auxiliary: `A` is closed in `Z`. -/
private theorem closed_exampleZA_aux : IsClosed exampleZA := by
  have hsing : IsClosed ({none} : Set (ASpace Cardinal.continuum)) := isClosed_singleton
  exact hsing.preimage (continuous_snd.comp continuous_subtypeVal)

/-- Auxiliary: any point of `Z` outside `A` is separated from `A` by open sets of `Z`. -/
private theorem sep_of_not_mem_A {z : ↥exampleZSet} (hz : z ∉ exampleZA) :
    ∃ U V : Set ↥exampleZSet, IsOpen U ∧ IsOpen V ∧ exampleZA ⊆ U ∧ z ∈ V ∧ Disjoint U V := by
  have hb : z.1.2 ≠ none := fun h => hz h
  have hcont : Continuous (fun w : ↥exampleZSet => w.1.2) := continuous_snd.comp continuous_subtypeVal
  refine ⟨{w | w.1.2 ≠ z.1.2}, {w | w.1.2 = z.1.2},
    (aSpace_isOpen_compl_singleton_I3_3_16 z.1.2).preimage hcont,
    (aSpace_isOpen_singleton_of_ne_I3_3_16 hb).preimage hcont, ?_, rfl, ?_⟩
  · intro w hw
    have hw' : w.1.2 = none := hw
    show w.1.2 ≠ z.1.2
    intro h
    exact hb (h.symm.trans hw')
  · exact Set.disjoint_left.2 fun w h1 h2 => h1 h2

/-- Auxiliary: the set `A` is saturated when it lies in the set.-/
private theorem sat_of_subset {U : Set ↥exampleZSet} (hU : exampleZA ⊆ U) :
    ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U := by
  intro z w h hz
  rcases collapseSetoid_rel.1 h with rfl | ⟨-, hw⟩
  · exact hz
  · exact hU hw

/-- Auxiliary: a set disjoint from `A` is saturated. -/
private theorem sat_of_disjoint {U : Set ↥exampleZSet} (hU : ∀ z ∈ U, z ∉ exampleZA) :
    ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U := by
  intro z w h hz
  rcases collapseSetoid_rel.1 h with rfl | ⟨hzA, -⟩
  · exact hz
  · exact absurd hzA (hU z hz)

/-- Auxiliary: the quotient map `Z → Z/A`. -/
private noncomputable abbrev qZ : ↥exampleZSet → collapseSpace exampleZA :=
  Quotient.mk (collapseSetoid exampleZA)

/-- Auxiliary: a saturated set is the full preimage of its image. -/
private theorem preimage_image_of_sat {U : Set ↥exampleZSet}
    (hsat : ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U) :
    qZ ⁻¹' (qZ '' U) = U := by
  ext w
  constructor
  · rintro ⟨z, hz, hzw⟩
    exact hsat z w (Quotient.exact hzw) hz
  · intro hw
    exact ⟨w, hw, rfl⟩

/-- Auxiliary: the image of a saturated open set is open. -/
private theorem isOpen_image_qZ {U : Set ↥exampleZSet} (hU : IsOpen U)
    (hsat : ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U) :
    IsOpen (qZ '' U) := by
  have hc : IsCoinducing qZ := ((isQuotientMap_iff qZ).1 isQuotientMap_quotient_mk').1
  exact hc.isOpen_preimage.1 (by rw [preimage_image_of_sat hsat]; exact hU)

/-- Auxiliary: the images of disjoint sets, one of which is saturated, are disjoint. -/
private theorem disjoint_image_qZ {U V : Set ↥exampleZSet} (hUV : Disjoint U V)
    (hsat : ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U) :
    Disjoint (qZ '' U) (qZ '' V) := by
  rw [Set.disjoint_left]
  rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, hzw⟩
  exact Set.disjoint_left.1 hUV (hsat z w (Quotient.exact hzw).symm hz) hw

/-- Auxiliary: the non-separation of `A` and `B` in `Z`, the core of the example (as in 2.3.36,
for the spaces `A(ℵ₀)` and `A(𝔠)`). -/
private theorem not_separate_AB :
    ¬ ∃ U V : Set ↥exampleZSet, IsOpen U ∧ IsOpen V ∧ exampleZA ⊆ U ∧
      {z : ↥exampleZSet | z.1.1 = none} ⊆ V ∧ Disjoint U V := by
  rintro ⟨U, V, hU, hV, hAU, hBV, hUV⟩
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hV
  have hA : ∀ s : DiscreteSpace Cardinal.aleph0,
      ∃ (u : Set (ASpace Cardinal.aleph0)) (v : Set (ASpace Cardinal.continuum)),
        IsOpen u ∧ IsOpen v ∧ (some s : ASpace Cardinal.aleph0) ∈ u ∧
          (none : ASpace Cardinal.continuum) ∈ v ∧ u ×ˢ v ⊆ O := by
    intro s
    have hz : ((some s : ASpace Cardinal.aleph0), (none : ASpace Cardinal.continuum)) ∈ exampleZSet :=
      fun h => Option.some_ne_none _ h.1
    exact isOpen_prod_iff.1 hO _ _ (hAU (show (⟨_, hz⟩ : ↥exampleZSet) ∈ exampleZA from rfl))
  choose u v hu hv hsu hnv hsub using hA
  have hcof : ∀ s, (v s)ᶜ.Finite := fun s =>
    ((isOpen_aSpace_iff _ (v s)).1 (hv s)).resolve_left (fun h => h (hnv s))
  have : Countable (DiscreteSpace Cardinal.aleph0) :=
    Cardinal.mk_le_aleph0_iff.1 (mk_discreteSpace _).le
  have hbad : ∀ s, {t : DiscreteSpace Cardinal.continuum |
      (some t : ASpace Cardinal.continuum) ∉ v s}.Finite :=
    fun s => (hcof s).preimage (Option.some_injective _).injOn
  have hcount : (⋃ s, {t : DiscreteSpace Cardinal.continuum |
      (some t : ASpace Cardinal.continuum) ∉ v s}).Countable :=
    Set.countable_iUnion fun s => (hbad s).countable
  obtain ⟨y, hy⟩ : ∃ y : DiscreteSpace Cardinal.continuum, y ∉ ⋃ s, {t : DiscreteSpace Cardinal.continuum |
      (some t : ASpace Cardinal.continuum) ∉ v s} := by
    by_contra hcon
    push Not at hcon
    have huniv : (Set.univ : Set (DiscreteSpace Cardinal.continuum)).Countable :=
      Set.Countable.mono (fun t _ => hcon t) hcount
    rw [Set.countable_univ_iff] at huniv
    have hle := Cardinal.mk_le_aleph0_iff.2 huniv
    rw [mk_discreteSpace] at hle
    exact absurd hle (not_le.2 Cardinal.aleph0_lt_continuum)
  have hvy : ∀ s, (some y : ASpace Cardinal.continuum) ∈ v s := fun s => by
    by_contra h
    exact hy (Set.mem_iUnion.2 ⟨s, h⟩)
  have hO1 : ∀ s, ((some s : ASpace Cardinal.aleph0), (some y : ASpace Cardinal.continuum)) ∈ O :=
    fun s => hsub s (Set.mk_mem_prod (hsu s) (hvy s))
  have hzB : ((none : ASpace Cardinal.aleph0), (some y : ASpace Cardinal.continuum)) ∈ exampleZSet :=
    fun h => Option.some_ne_none _ h.2
  obtain ⟨u', v', hu', hv', hinf, hyy, hsub'⟩ :=
    isOpen_prod_iff.1 hO' _ _ (hBV (show (⟨_, hzB⟩ : ↥exampleZSet) ∈
      {z : ↥exampleZSet | z.1.1 = none} from rfl))
  have hfin : (u')ᶜ.Finite := ((isOpen_aSpace_iff _ u').1 hu').resolve_left (fun h => h hinf)
  obtain ⟨s, hs⟩ : ∃ s : DiscreteSpace Cardinal.aleph0, (some s : ASpace Cardinal.aleph0) ∈ u' := by
    by_contra hcon
    push Not at hcon
    have : Infinite (DiscreteSpace Cardinal.aleph0) :=
      Cardinal.infinite_iff.2 (mk_discreteSpace _).ge
    have hfin' : (Set.univ : Set (DiscreteSpace Cardinal.aleph0)).Finite :=
      (hfin.preimage (Option.some_injective _).injOn).subset fun s _ => hcon s
    exact Set.infinite_univ hfin'
  have hO2 : ((some s : ASpace Cardinal.aleph0), (some y : ASpace Cardinal.continuum)) ∈ O' :=
    hsub' (Set.mk_mem_prod hs hyy)
  have hzZ : ((some s : ASpace Cardinal.aleph0), (some y : ASpace Cardinal.continuum)) ∈ exampleZSet :=
    fun h => Option.some_ne_none _ h.1
  exact Set.disjoint_left.1 hUV (show (⟨_, hzZ⟩ : ↥exampleZSet) ∈ Subtype.val ⁻¹' O from hO1 s)
    (show (⟨_, hzZ⟩ : ↥exampleZSet) ∈ Subtype.val ⁻¹' O' from hO2)

/-- Auxiliary: the quotient `Z/A` is Hausdorff. -/
private theorem t2_collapse_exampleZA : T2Space (collapseSpace exampleZA) := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep x
  obtain ⟨p', rfl⟩ := Quotient.exists_rep y
  by_cases hpA : p ∈ exampleZA <;> by_cases hpA' : p' ∈ exampleZA
  · exact absurd (Quotient.sound (collapseSetoid_rel.2 (Or.inr ⟨hpA, hpA'⟩))) hxy
  · obtain ⟨U, V, hU, hV, hAU, hpV, hUV⟩ := sep_of_not_mem_A hpA'
    exact ⟨_, _, isOpen_image_qZ hU (sat_of_subset hAU),
      isOpen_image_qZ hV (sat_of_disjoint (fun z hz hzA => Set.disjoint_left.1 hUV (hAU hzA) hz)),
      ⟨p, hAU hpA, rfl⟩, ⟨p', hpV, rfl⟩, disjoint_image_qZ hUV (sat_of_subset hAU)⟩
  · obtain ⟨U, V, hU, hV, hAU, hpV, hUV⟩ := sep_of_not_mem_A hpA
    exact ⟨_, _, isOpen_image_qZ hV (sat_of_disjoint (fun z hz hzA => Set.disjoint_left.1 hUV (hAU hzA) hz)),
      isOpen_image_qZ hU (sat_of_subset hAU),
      ⟨p, hpV, rfl⟩, ⟨p', hAU hpA', rfl⟩, disjoint_image_qZ hUV.symm
        (sat_of_disjoint (fun z hz hzA => Set.disjoint_left.1 hUV (hAU hzA) hz))⟩
  · have hne : p ≠ p' := fun h => hxy (congrArg _ h)
    obtain ⟨U0, V0, hU0, hV0, hp, hp', hUV0⟩ := t2_separation hne
    have hAc : IsOpen (exampleZAᶜ) := closed_exampleZA_aux.isOpen_compl
    exact ⟨_, _, isOpen_image_qZ (hU0.inter hAc) (sat_of_disjoint (fun z hz => hz.2)),
      isOpen_image_qZ (hV0.inter hAc) (sat_of_disjoint (fun z hz => hz.2)),
      ⟨p, ⟨hp, hpA⟩, rfl⟩, ⟨p', ⟨hp', hpA'⟩, rfl⟩,
      disjoint_image_qZ (Disjoint.mono inter_subset_left inter_subset_left hUV0)
        (sat_of_disjoint (fun z hz => hz.2))⟩

/-- Engelking 3.3.16. The space `Z` of Example 2.3.36 is locally compact. -/
theorem isLocallyCompactSpace_exampleZ' : IsLocallyCompactSpace ↥exampleZSet := by
  have : LocallyCompactSpace (ASpace Cardinal.aleph0 × ASpace Cardinal.continuum) := inferInstance
  have : LocallyCompactSpace ↥exampleZSet := isOpen_exampleZSet.locallyCompactSpace
  exact isLocallyCompactSpace_of_locallyCompactSpace

/-- Engelking 3.3.16. The set `A` of Example 2.3.36 is a closed subset of `Z`. -/
theorem isClosed_exampleZA : IsClosed exampleZA := closed_exampleZA_aux

/-- Engelking 3.3.16. The quotient `Z/A`, obtained by identifying the closed set `A` to a point,
is not regular. -/
theorem not_isRegularSpace_collapseSpace_exampleZA :
    ¬ IsRegularSpace (collapseSpace exampleZA) := by
  rintro ⟨-, hR⟩
  have hne : Nonempty (DiscreteSpace Cardinal.aleph0) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_discreteSpace]
    exact Cardinal.aleph0_ne_zero
  obtain ⟨s0⟩ := hne
  let p : ↥exampleZSet := ⟨((some s0 : ASpace Cardinal.aleph0), (none : ASpace Cardinal.continuum)),
    fun h => Option.some_ne_none _ h.1⟩
  have hpA : p ∈ exampleZA := rfl
  have hsing : IsClosed ({none} : Set (ASpace Cardinal.aleph0)) := isClosed_singleton
  have hB : IsClosed {z : ↥exampleZSet | z.1.1 = none} :=
    hsing.preimage (continuous_fst.comp continuous_subtypeVal)
  have hBsat : ∀ z ∈ {z : ↥exampleZSet | z.1.1 = none}, z ∉ exampleZA :=
    fun z hz hzA => z.2 ⟨hz, hzA⟩
  have hpre : qZ ⁻¹' (qZ '' {z : ↥exampleZSet | z.1.1 = none}) = {z : ↥exampleZSet | z.1.1 = none} :=
    preimage_image_of_sat (sat_of_disjoint hBsat)
  have hc : IsCoinducing qZ := ((isQuotientMap_iff qZ).1 isQuotientMap_quotient_mk').1
  have hFc : IsClosed (qZ '' {z : ↥exampleZSet | z.1.1 = none}) :=
    hc.isClosed_preimage.1 (by rw [hpre]; exact hB)
  have ha : qZ p ∉ qZ '' {z : ↥exampleZSet | z.1.1 = none} := by
    rintro ⟨b, hb, hbp⟩
    rcases collapseSetoid_rel.1 (Quotient.exact hbp) with h | ⟨hbA, -⟩
    · rw [h] at hb
      exact Option.some_ne_none _ hb
    · exact b.2 ⟨hb, hbA⟩
  obtain ⟨U1, U2, hU1, hU2, hpU1, hFU2, hdisj⟩ := hR (qZ p) _ hFc ha
  refine not_separate_AB ⟨qZ ⁻¹' U1, qZ ⁻¹' U2, hU1.preimage continuous_quotient_mk',
    hU2.preimage continuous_quotient_mk', ?_, ?_, ?_⟩
  · intro z hz
    show qZ z ∈ U1
    have hzp : qZ z = qZ p := Quotient.sound (collapseSetoid_rel.2 (Or.inr ⟨hz, hpA⟩))
    rw [hzp]
    exact hpU1
  · intro z hz
    exact hFU2 ⟨z, hz, rfl⟩
  · exact (Set.disjoint_iff_inter_eq_empty.2 hdisj).preimage qZ

/-- Engelking 3.3.16. The quotient `Z/A`, obtained by identifying the closed set `A` to a point,
is not locally compact. -/
theorem not_isLocallyCompactSpace_collapseSpace_exampleZA :
    ¬ IsLocallyCompactSpace (collapseSpace exampleZA) := by
  intro hLC
  have := t2_collapse_exampleZA
  have := weaklyLocallyCompact_of_isLocallyCompactSpace hLC
  exact not_isRegularSpace_collapseSpace_exampleZA (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩)

end Engelking

end I3_3_16

section I3_3_24

open Set Topology
namespace Engelking

-- LOCAL DEF: the modified space `Y = X \ {1, 1/2, 1/3, …}` of Example 1.6.20, a subspace of the
-- space `X` of Example 1.6.19 (the subtype topology is the subspace topology of the book).
/-- Engelking 3.3.24 (local construction): the space `Y` of Example 1.6.20, the points `1/i`
(`i ≥ 1`) of Example 1.6.19 removed, with the subspace topology. -/
abbrev Example1620Y : Type := {x : Example1619Space // ∀ i : ℕ, 0 < i → x.1 ≠ 1 / (i : ℝ)}

-- LOCAL DEF: the discrete space `D(ℵ₀)` of countable cardinality, as a type synonym for `ℕ`
-- so that its topology is not confused with any other topology on `ℕ`.
/-- Engelking 3.3.24 (local construction): the discrete space `D(ℵ₀)`. -/
def DAleph0 : Type := ℕ

instance : TopologicalSpace DAleph0 := ⊥

private instance instDiscreteDAleph0 : DiscreteTopology DAleph0 := ⟨rfl⟩

private instance instT2Ex1619 : T2Space Example1619Space := t2Space_example1619

/-! ## Auxiliary facts about `Y` (private helpers) -/

/-- Engelking's compact subspaces are Mathlib's compact sets. -/
private lemma cs_isCompact {Z : Set Example1620Y} (hZ : IsCompactSpace ↥Z) : IsCompact Z :=
  isCompact_iff_compactSpace.2 (Engelking.isCompactSpace_iff.1 hZ).2

private lemma Y_iso_of_ne_zero {y : Example1620Y} (h0 : y.1.1 ≠ 0) : y.1.1 ∈ example1619Iso :=
  e19_iso_of_set y.1.2 h0 (fun m hm => y.2 m hm)

private lemma Y_isOpen_singleton {y : Example1620Y} (h0 : y.1.1 ≠ 0) :
    IsOpen ({y} : Set Example1620Y) := by
  have hU : IsOpen ({y.1} : Set Example1619Space) :=
    isOpen_singleton_of_mem_example1619Iso y.1 (Y_iso_of_ne_zero h0)
  have hpre : (Subtype.val ⁻¹' ({y.1} : Set Example1619Space) : Set Example1620Y) = {y} := by
    ext w
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    exact ⟨fun h => Subtype.ext h, fun h => by rw [h]⟩
  rw [← hpre]
  exact hU.preimage continuous_subtypeVal

private lemma Y_eq_of_zero {y y' : Example1620Y} (h : y.1.1 = 0) (h' : y'.1.1 = 0) : y = y' :=
  Subtype.ext (Subtype.ext (h.trans h'.symm))

private lemma Y_nonneg (y : Example1620Y) : 0 ≤ y.1.1 := by
  rcases e19_set_classify y.1.2 with h | ⟨i, hi, hcol⟩
  · simp [h]
  · have h1 := ex1620_le_of_mem_col hcol
    have h2 := e19_recip_pos hi
    linarith

/-! ## The blocks `(1/n, 1/n + 1/n²]` -/

private lemma Y_block_col {n : ℕ} (hn : 0 < n) {y : Example1620Y}
    (hy : y.1.1 ∈ Set.Ioc (1 / (n:ℝ)) (1 / (n:ℝ) + 1 / (n:ℝ)^2)) :
    y.1.1 ∈ example1619Col n := by
  have hpos : (0:ℝ) < 1 / (n:ℝ) := e19_recip_pos hn
  have hne : y.1.1 ≠ 0 := (lt_trans hpos hy.1).ne'
  obtain ⟨m, j, hm, hj, heq⟩ := e19_iso_iff.1 (Y_iso_of_ne_zero hne)
  have hjpos : (0:ℝ) < 1 / (j:ℝ) := by
    have hj0 : 0 < j := lt_of_lt_of_le (pow_pos hm 2) hj
    have hj0' : (0:ℝ) < j := by exact_mod_cast hj0
    positivity
  have hsq : (1:ℝ) / (j:ℝ) ≤ 1 / ((m:ℝ))^2 :=
    one_div_le_one_div_of_le (pow_pos (by exact_mod_cast hm) 2) (by exact_mod_cast hj)
  rcases lt_trichotomy m n with hmn | rfl | hnm
  · exfalso
    have h1 := e19_ineq hm hmn
    have h2 : 1 / (m:ℝ) < y.1.1 := by rw [heq]; linarith
    linarith [hy.2]
  · exact e19_col_iff.2 (Or.inr ⟨j, hj, heq⟩)
  · exfalso
    have h1 := e19_ineq hn hnm
    have h2 : y.1.1 ≤ 1 / (m:ℝ) + 1 / ((m:ℝ))^2 := by rw [heq]; linarith
    linarith [hy.1]

/-- The set of points of `Y` whose coordinate lies in `(1/n, 1/n + 1/n²]`. -/
private abbrev blk (n : ℕ) : Set Example1620Y :=
  {y | y.1.1 ∈ Set.Ioc (1 / (n:ℝ)) (1 / (n:ℝ) + 1 / (n:ℝ)^2)}

private lemma mem_blk {n : ℕ} {y : Example1620Y} :
    y ∈ blk n ↔ y.1.1 ∈ Set.Ioc (1 / (n:ℝ)) (1 / (n:ℝ) + 1 / (n:ℝ)^2) := Iff.rfl

private lemma blk_ne_zero {n : ℕ} (hn : 0 < n) {y : Example1620Y} (hy : y ∈ blk n) :
    y.1.1 ≠ 0 := by
  have h := (mem_blk.1 hy).1
  exact (lt_trans (e19_recip_pos hn) h).ne'

private lemma blk_closed {n : ℕ} (hn : 0 < n) : IsClosed (blk n) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  have hy' : y.1.1 ∉ Set.Ioc (1 / (n:ℝ)) (1 / (n:ℝ) + 1 / (n:ℝ)^2) := hy
  by_cases h0 : y.1.1 = 0
  · have hI : ∀ i ∈ ({n} : Set ℕ), 0 < i := fun i hi => by
      rw [Set.mem_singleton_iff.1 hi]; exact hn
    have hP : ∀ i, ((fun _ : ℕ => (∅ : Set ℝ)) i).Finite ∧
        (fun _ : ℕ => (∅ : Set ℝ)) i ⊆ example1619Iso ∩ example1619Col i :=
      fun i => ⟨Set.finite_empty, Set.empty_subset _⟩
    have hmem : V19 {n} (fun _ => (∅ : Set ℝ)) ∈ example1619Nbhd y.1 :=
      nbhd_mem_V19 h0 {n} (Set.finite_singleton n) hI (fun _ => ∅) hP
    have hyV : y.1 ∈ V19 {n} (fun _ => (∅ : Set ℝ)) :=
      V19_zero_mem h0 hI hP
    refine ⟨Subtype.val ⁻¹' V19 {n} (fun _ => (∅ : Set ℝ)),
      fun w hw hwB => ?_, (isOpen_of_mem hmem).preimage continuous_subtypeVal, hyV⟩
    have hw' : w.1 ∈ V19 {n} (fun _ => (∅ : Set ℝ)) := hw
    exact V19_not_col hw' (Set.mem_singleton n) (Y_block_col hn (mem_blk.1 hwB))
  · exact ⟨{y}, Set.singleton_subset_iff.2 hy, Y_isOpen_singleton h0, rfl⟩

/-- A compact set in which every point has an open neighbourhood meeting it only in that point
is finite. -/
private lemma finite_of_compact_nhds {X : Type} [TopologicalSpace X] {K : Set X}
    (hK : IsCompact K)
    (h : ∀ x ∈ K, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ w ∈ K, w ∈ U → w = x) : K.Finite := by
  classical
  choose! U hUo hxU hUK using h
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : K => U x.1) (fun x => hUo x.1 x.2)
    (fun x hx => Set.mem_iUnion.2 ⟨⟨x, hx⟩, hxU x hx⟩)
  refine (t.image (fun x : K => x.1)).finite_toSet.subset fun w hw => ?_
  obtain ⟨i, hi, hwi⟩ := Set.mem_iUnion₂.1 (ht hw)
  exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨i, hi, (hUK i.1 i.2 w hw hwi).symm⟩)

private lemma blk_compact_finite {Z : Set Example1620Y} (hZ : IsCompactSpace ↥Z) {n : ℕ}
    (hn : 0 < n) : (Z ∩ blk n).Finite := by
  have hZc : IsCompact Z := cs_isCompact hZ
  exact finite_of_compact_nhds (hZc.inter_right (blk_closed hn)) fun x hx =>
    ⟨{x}, Y_isOpen_singleton (blk_ne_zero hn hx.2), rfl, fun w _ hw => hw⟩

/-- For `δ > 0`, only finitely many points of a compact `Z ⊆ Y` have coordinate `≥ δ`. -/
private lemma tail_finite {Z : Set Example1620Y} (hZ : IsCompactSpace ↥Z) {δ : ℝ} (hδ : 0 < δ) :
    (Z ∩ {y : Example1620Y | δ ≤ y.1.1}).Finite := by
  refine (Set.Finite.biUnion (Finset.Icc 1 ⌈2 / δ⌉₊ : Finset ℕ).finite_toSet
    (fun n hn => blk_compact_finite hZ (Nat.lt_of_lt_of_le Nat.zero_lt_one
      (Finset.mem_Icc.1 (Finset.mem_coe.1 hn)).1))).subset ?_
  rintro y ⟨hyZ, hδy⟩
  have hδy' : δ ≤ y.1.1 := hδy
  have hne : y.1.1 ≠ 0 := (lt_of_lt_of_le hδ hδy').ne'
  obtain ⟨m, j, hm, hj, heq⟩ := e19_iso_iff.1 (Y_iso_of_ne_zero hne)
  have hmr : (1:ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0:ℝ) < m := by linarith
  have hjpos : (0:ℝ) < 1 / (j:ℝ) := by
    have hj0 : 0 < j := lt_of_lt_of_le (pow_pos hm 2) hj
    have hj0' : (0:ℝ) < j := by exact_mod_cast hj0
    positivity
  have hsq : (1:ℝ) / (j:ℝ) ≤ 1 / ((m:ℝ))^2 :=
    one_div_le_one_div_of_le (pow_pos hmpos 2) (by exact_mod_cast hj)
  have hsq2 : (1:ℝ) / ((m:ℝ))^2 ≤ 1 / (m:ℝ) :=
    one_div_le_one_div_of_le hmpos (by nlinarith)
  have hmem : y ∈ blk m := by
    rw [mem_blk]
    refine ⟨?_, ?_⟩
    · have : 1 / (m:ℝ) < y.1.1 := by rw [heq]; linarith
      exact this
    · rw [heq]; linarith
  have hbound : δ ≤ 2 / (m:ℝ) := by
    have h1 : y.1.1 ≤ 1 / (m:ℝ) + 1 / ((m:ℝ))^2 := by rw [heq]; linarith
    have h2 : 1 / (m:ℝ) + 1 / ((m:ℝ))^2 ≤ 2 / (m:ℝ) := by
      have : 2 / (m:ℝ) = 1 / (m:ℝ) + 1 / (m:ℝ) := by ring
      linarith
    linarith
  have hmδ : (m:ℝ) * δ ≤ 2 := by
    have := (le_div_iff₀ hmpos).1 hbound
    linarith
  have hmle : (m:ℝ) ≤ 2 / δ := (le_div_iff₀ hδ).2 (by linarith)
  have hmceil : (m:ℝ) ≤ ((⌈2 / δ⌉₊ : ℕ) : ℝ) := le_trans hmle (Nat.le_ceil _)
  have hmM : m ≤ ⌈2 / δ⌉₊ := by exact_mod_cast hmceil
  exact Set.mem_iUnion₂.2 ⟨m, Finset.mem_coe.2 (Finset.mem_Icc.2 ⟨hm, hmM⟩), ⟨hyZ, hmem⟩⟩

/-! ## Injective sequences tending to `0` -/

private lemma seq_of_infinite {Z : Set Example1620Y} (hZ : IsCompactSpace ↥Z) (hinf : Z.Infinite) :
    ∃ x : ℕ → Example1620Y, Function.Injective x ∧ (∀ n, x n ∈ Z) ∧
      Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0) := by
  have : Infinite ↥Z := hinf.to_subtype
  let e : ℕ ↪ ↥Z := Infinite.natEmbedding ↥Z
  have hfreq : ∀ δ : ℝ, 0 < δ → ∃ᶠ k in Filter.atTop, (e k : Example1620Y).1.1 < δ := by
    intro δ hδ
    by_contra hnot
    rw [Filter.not_frequently] at hnot
    have hS : {k | δ ≤ (e k : Example1620Y).1.1}.Infinite := by
      apply Nat.frequently_atTop_iff_infinite.1
      exact (hnot.mono fun k hk => not_lt.1 hk).frequently
    have himg : (fun k => ((e k : ↥Z) : Example1620Y)) '' {k | δ ≤ (e k : Example1620Y).1.1} ⊆
        Z ∩ {y : Example1620Y | δ ≤ y.1.1} := by
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨(e k).2, hk⟩
    have hinj : Set.InjOn (fun k => ((e k : ↥Z) : Example1620Y))
        {k | δ ≤ (e k : Example1620Y).1.1} :=
      (Subtype.val_injective.comp e.injective).injOn
    exact hS (Set.Finite.of_finite_image ((tail_finite hZ hδ).subset himg) hinj)
  obtain ⟨φ, hφmono, hφ⟩ := Filter.extraction_forall_of_frequently
    (P := fun (n k : ℕ) => (e k : Example1620Y).1.1 < 1 / ((n:ℝ) + 1))
    (fun n => hfreq _ (by positivity))
  refine ⟨fun n => (e (φ n) : Example1620Y), ?_, fun n => (e (φ n)).2, ?_⟩
  · intro a b hab
    exact hφmono.injective (e.injective (Subtype.ext hab))
  · exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (fun n => Y_nonneg _) (fun n => (hφ n).le)

/-! ## Sequences in `Y` converging to `0` -/

private lemma zero_nbhd (x : ℕ → Example1620Y)
    (hx : Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0)) :
    ∃ O : Set Example1620Y, IsOpen O ∧ (∀ y : Example1620Y, y.1.1 = 0 → y ∈ O) ∧
      ∀ n, (x n).1.1 ≠ 0 → x n ∉ O := by
  let P : ℕ → Set ℝ := fun i =>
    (fun n => (x n).1.1) '' {n | 0 < i ∧ (x n).1.1 ∈ example1619Iso ∩ example1619Col i}
  have hfin : ∀ i : ℕ, {n | 0 < i ∧ (x n).1.1 ∈ example1619Iso ∩ example1619Col i}.Finite := by
    intro i
    by_cases hi : 0 < i
    · have hpos : (0:ℝ) < 1 / (i:ℝ) := e19_recip_pos hi
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hx.eventually (gt_mem_nhds hpos))
      refine (Set.finite_Iio N).subset fun n hn => ?_
      have hn' : 0 < i ∧ (x n).1.1 ∈ example1619Iso ∩ example1619Col i := hn
      show n < N
      by_contra hnN
      have hle : N ≤ n := not_lt.1 hnN
      have hlt : (x n).1.1 < 1 / (i:ℝ) := hN n hle
      have h1 := ex1620_le_of_mem_col hn'.2.2
      linarith
    · exact Set.Finite.subset Set.finite_empty fun n hn => absurd (show 0 < i from hn.1) hi
  have hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i := by
    intro i
    refine ⟨(hfin i).image _, ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    exact (show 0 < i ∧ (x n).1.1 ∈ example1619Iso ∩ example1619Col i from hn).2
  refine ⟨Subtype.val ⁻¹' V19 ∅ P, ?_, ?_, ?_⟩
  · have hmem : V19 ∅ P ∈ example1619Nbhd ex1620Z0 :=
      nbhd_mem_V19 rfl ∅ Set.finite_empty (fun i hi => by simp at hi) P hP
    exact (isOpen_of_mem hmem).preimage continuous_subtypeVal
  · intro y hy
    show y.1 ∈ V19 ∅ P
    exact V19_zero_mem hy (fun i hi => by simp at hi) hP
  · intro n hn hmem
    have hmem' : (x n).1 ∈ V19 ∅ P := hmem
    have hnot : ∀ i, (x n).1.1 ∉ P i := (V19_mem_iff.1 hmem').2
    obtain ⟨i, hi, hcol⟩ := ex1620_exists_col (x := (x n).1) hn
    exact hnot i ⟨n, ⟨hi, Y_iso_of_ne_zero hn, hcol⟩, rfl⟩

private lemma range_isClosed {x : ℕ → Example1620Y}
    (hx : Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0)) :
    IsClosed (Set.range x) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  by_cases h0 : y.1.1 = 0
  · obtain ⟨O, hO, hz, hnot⟩ := zero_nbhd x hx
    refine ⟨O, ?_, hO, hz y h0⟩
    intro w hwO
    rw [Set.mem_compl_iff]
    rintro ⟨n, rfl⟩
    by_cases hc : (x n).1.1 = 0
    · exact hy ⟨n, Y_eq_of_zero hc h0⟩
    · exact hnot n hc hwO
  · exact ⟨{y}, Set.singleton_subset_iff.2 hy, Y_isOpen_singleton h0, rfl⟩

private lemma range_finite {x : ℕ → Example1620Y}
    (hx : Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0))
    (hK : IsCompact (Set.range x)) : (Set.range x).Finite := by
  refine finite_of_compact_nhds hK fun r hr => ?_
  by_cases h0 : r.1.1 = 0
  · obtain ⟨O, hO, hz, hnot⟩ := zero_nbhd x hx
    refine ⟨O, hO, hz r h0, ?_⟩
    rintro w ⟨n, rfl⟩ hwO
    by_cases hc : (x n).1.1 = 0
    · exact Y_eq_of_zero hc h0
    · exact absurd hwO (hnot n hc)
  · exact ⟨{r}, Y_isOpen_singleton h0, rfl, fun w _ hw => hw⟩

/-! ## Compact subsets of `Y` are finite -/

private lemma Y_compact_finite : ∀ Z : Set Example1620Y, IsCompactSpace ↥Z → Z.Finite := by
  intro Z hZ
  by_contra hinf
  obtain ⟨x, hinj, hmem, hx⟩ := seq_of_infinite hZ hinf
  have hRc : IsClosed (Set.range x) := range_isClosed hx
  have hZc : IsCompact Z := cs_isCompact hZ
  have hsub : Set.range x ⊆ Z := by
    rintro _ ⟨n, rfl⟩
    exact hmem n
  have hRcompact : IsCompact (Set.range x) := by
    have h := hZc.inter_right hRc
    rwa [Set.inter_eq_right.2 hsub] at h
  exact Set.infinite_range_of_injective hinj (range_finite hx hRcompact)

/-! ## Closedness criterion for k-spaces -/

private lemma closed_of_locally_compact {W : Type} [TopologicalSpace W]
    (hW : IsLocallyCompactSpace W) (B : Set W)
    (hB : ∀ K : Set W, IsCompactSpace ↥K → IsClosed (Subtype.val ⁻¹' B : Set ↥K)) :
    IsClosed B := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨U, ⟨hUo, hxU⟩, hcl⟩ := hW x
  have hKB : IsClosed (closure U ∩ B) := by
    have h := (isClosed_closure.isClosedEmbedding_subtypeVal).isClosedMap _ (hB (closure U) hcl)
    rwa [Subtype.image_preimage_coe] at h
  have hxBU : x ∈ closure (B ∩ U) := by
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨y, ⟨hyo, hyU⟩, hyB⟩ := mem_closure_iff.1 hx (o ∩ U) (ho.inter hUo) ⟨hxo, hxU⟩
    exact ⟨y, hyo, hyB, hyU⟩
  have h2 : closure (B ∩ U) ⊆ closure (closure U ∩ B) :=
    closure_mono fun y hy => ⟨subset_closure hy.2, hy.1⟩
  rw [hKB.closure_eq] at h2
  exact (h2 hxBU).2

private lemma isClosed_of_isKSpace {X : Type} [TopologicalSpace X] (hX : IsKSpace X) (A : Set X)
    (hA : ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)) :
    IsClosed A := by
  obtain ⟨hT2, W, _, f, hLC, hq⟩ := hX
  have : T2Space X := hT2
  obtain ⟨hf, hqm⟩ := isQuotientMapping_iff.1 hq
  rw [← hqm.isClosed_preimage]
  refine closed_of_locally_compact hLC (f ⁻¹' A) fun K hK => ?_
  have hKc : IsCompact K := by
    have := (Engelking.isCompactSpace_iff.1 hK).2
    exact isCompact_iff_compactSpace.2 this
  have hfK : IsCompact (f '' K) := hKc.image hf
  have hfKs : IsCompactSpace ↥(f '' K) :=
    Engelking.isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hfK⟩
  have hAf := hA (f '' K) hfKs
  have hg : Continuous (fun k : K => (⟨f k.1, Set.mem_image_of_mem f k.2⟩ : ↥(f '' K))) :=
    Continuous.subtype_mk (hf.comp continuous_subtypeVal) _
  exact hAf.preimage hg

/-! ## The closed set `Y \ {0}` -/

/-- The homeomorphism between `Y` (as defined locally) and the space of Example 1.6.20. -/
private noncomputable def Y_homeo : Example1620Y ≃ₜ Example1620Space :=
  Homeomorph.setCongr (s := {x : Example1619Space | ∀ i : ℕ, 0 < i → x.1 ≠ 1 / (i : ℝ)})
    (t := example1620Removed ᶜ) (by
      ext x
      simp only [Set.mem_ofPred_eq, Set.mem_compl_iff, example1620Removed]
      constructor
      · rintro h ⟨i, hi, he⟩
        exact h i hi he
      · intro h i hi he
        exact h ⟨i, hi, he⟩)

private lemma Y_not_closed : ¬ IsClosed {y : Example1620Y | y.1.1 ≠ 0} := by
  intro h
  apply ex1620_not_closed_nonzero
  have h' : IsClosed (Y_homeo ⁻¹' {y : Example1620Space | y.1.1 ≠ 0}) := h
  exact Y_homeo.isClosed_preimage.1 h'

private lemma Y_not_isKSpace : ¬ IsKSpace Example1620Y := by
  intro hK
  refine Y_not_closed (isClosed_of_isKSpace hK _ fun Z hZ => ?_)
  have : Finite ↥Z := (Y_compact_finite Z hZ).to_subtype
  exact (Set.toFinite _).isClosed

private lemma Y_isPerfectlyNormal : Engelking.IsPerfectlyNormal Example1620Y := by
  have : Countable Example1619Space := countable_example1619
  have : NormalSpace Example1620Space := (isNormalSpace_iff.1 ex1620_normal).2
  refine ⟨isNormalSpace_iff.2 ⟨inferInstance, Y_homeo.symm.normalSpace⟩, fun F _ => ?_⟩
  have := (Set.to_countable Fᶜ).isGδ_compl
  simpa using this

/-! ## The first-countable Hausdorff space of Example 1.5.6 -/

/-- The neighbourhood system of Example 1.5.6 is countable at each point, so that space is first
countable. -/
private lemma example156Nbhd_countable (x : ℝ) : (example156Nbhd x).Countable := by
  refine (Set.countable_range (fun i : ℕ => if x = 0 then
      Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) \ {z | ∃ n : ℤ, n ≠ 0 ∧ z = 1 / (n : ℝ)}
      else Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)))).mono ?_
  rintro U ⟨i, _, rfl⟩
  exact ⟨i, rfl⟩

private lemma example156_firstCountable : FirstCountable Example156Space := by
  unfold FirstCountable
  rw [character_le_iff]
  intro x
  rw [charAt_le_iff]
  refine ⟨example156Nbhd x, example156Nbhd_nbhdSystemAxioms.isNbhdSystem x, ?_⟩
  exact Cardinal.mk_le_aleph0_iff.2 (example156Nbhd_countable (x : ℝ)).to_subtype

/-! ## Theorems of Engelking 3.3.24 -/

/-- Engelking 3.3.24. There exist k-spaces which are not regular. -/
theorem exists_isKSpace_not_isRegularSpace :
    ∃ (X : Type) (_ : TopologicalSpace X), IsKSpace X ∧ ¬ IsRegularSpace X := by
  refine ⟨Example156Space, inferInstance, ?_, example156Space_not_isRegularSpace⟩
  have : T2Space Example156Space := example156Space_t2Space
  exact isKSpace_of_firstCountable example156_firstCountable

/-- Engelking 3.3.24. The space `Y` of Example 1.6.20 is perfectly normal. -/
theorem isPerfectlyNormal_example1620Y : Engelking.IsPerfectlyNormal Example1620Y :=
  Y_isPerfectlyNormal

/-- Engelking 3.3.24. There exist perfectly normal spaces which are not k-spaces. -/
theorem exists_perfectlyNormal_not_isKSpace :
    ∃ (X : Type) (_ : TopologicalSpace X), Engelking.IsPerfectlyNormal X ∧ ¬ IsKSpace X :=
  ⟨Example1620Y, inferInstance, Y_isPerfectlyNormal, Y_not_isKSpace⟩

/-- Engelking 3.3.24. The space `Y` of Example 1.6.20 is not a k-space. -/
theorem not_isKSpace_example1620Y : ¬ IsKSpace Example1620Y :=
  Y_not_isKSpace

/-- Engelking 3.3.24. In `Y` the set `Y \ {0}` is not closed. -/
theorem not_isClosed_example1620Y_nonzero : ¬ IsClosed {y : Example1620Y | y.1.1 ≠ 0} :=
  Y_not_closed

/-- Engelking 3.3.24. In `Y` the intersection of `Y \ {0}` with any finite set is closed. -/
theorem isClosed_example1620Y_nonzero_inter_finite :
    ∀ A : Set Example1620Y, A.Finite → IsClosed ({y : Example1620Y | y.1.1 ≠ 0} ∩ A) := by
  intro A hA
  exact (hA.subset Set.inter_subset_right).isClosed

/-- Engelking 3.3.24. If every compact subspace of `Y` is finite, then `Y` is not a k-space. -/
theorem not_isKSpace_example1620Y_of_compact_finite :
    (∀ Z : Set Example1620Y, IsCompactSpace ↥Z → Z.Finite) → ¬ IsKSpace Example1620Y :=
  fun _ => Y_not_isKSpace

/-- Engelking 3.3.24. Every compact subspace of `Y` is finite. -/
theorem compact_example1620Y_finite :
    ∀ Z : Set Example1620Y, IsCompactSpace ↥Z → Z.Finite :=
  Y_compact_finite

/-- Engelking 3.3.24. For a compact subspace `Z` of `Y` and `n ≥ 1`, the intersection of `Z` with
the set of points whose real coordinate lies in `(1/n, 1/n + 1/n²]` is finite. -/
theorem finite_compact_inter_block_example1620Y :
    ∀ Z : Set Example1620Y, IsCompactSpace ↥Z → ∀ n : ℕ, 0 < n →
      (Z ∩ {y : Example1620Y | y.1.1 ∈ Set.Ioc (1 / (n : ℝ)) (1 / (n : ℝ) + 1 / (n : ℝ) ^ 2)}).Finite :=
  fun _ hZ _ hn => blk_compact_finite hZ hn

/-- Engelking 3.3.24. An infinite compact subspace `Z` of `Y` contains an injective sequence of
points which converges to `0` in the real line. -/
theorem exists_injective_seq_tendsto_zero_of_infinite_compact :
    ∀ Z : Set Example1620Y, IsCompactSpace ↥Z → Z.Infinite →
      ∃ x : ℕ → Example1620Y, Function.Injective x ∧ (∀ n, x n ∈ Z) ∧
        Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0) :=
  fun _ hZ hinf => seq_of_infinite hZ hinf

/-- Engelking 3.3.24. An injective sequence in `Y` whose real coordinates tend to `0` has a
closed range in `Y`, and that range, as a subspace, is homeomorphic to `D(ℵ₀)`. -/
theorem isClosed_and_homeomorph_range_of_injective_tendsto_zero :
    ∀ x : ℕ → Example1620Y, Function.Injective x →
      Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0) →
        IsClosed (Set.range x) ∧ Nonempty (↥(Set.range x) ≃ₜ DAleph0) := by
  intro x hxinj hx
  have hsing : ∀ r : ↥(Set.range x), IsOpen ({r} : Set ↥(Set.range x)) := by
    intro r
    obtain ⟨O, hO, hz, hnot⟩ := zero_nbhd x hx
    by_cases h0 : r.1.1.1 = 0
    · have hpre : (Subtype.val ⁻¹' O : Set (Set.range x)) = {r} := by
        ext s
        constructor
        · intro hs
          obtain ⟨n, hn⟩ := s.2
          by_cases hc : (x n).1.1 = 0
          · exact Subtype.ext (hn.symm.trans (Y_eq_of_zero hc h0))
          · have hxO : x n ∈ O := by rw [hn]; exact hs
            exact absurd hxO (hnot n hc)
        · intro hs
          rw [Set.mem_singleton_iff.1 hs]
          exact hz r.1 h0
      rw [← hpre]
      exact hO.preimage continuous_subtypeVal
    · have hpre : (Subtype.val ⁻¹' ({r.1} : Set Example1620Y) : Set (Set.range x)) = {r} := by
        ext s
        simp only [Set.mem_preimage, Set.mem_singleton_iff]
        exact ⟨fun h => Subtype.ext h, fun h => by rw [h]⟩
      rw [← hpre]
      exact (Y_isOpen_singleton h0).preimage continuous_subtypeVal
  have hdisc : DiscreteTopology ↥(Set.range x) := discreteTopology_iff_isOpen_singleton.2 hsing
  let f : DAleph0 → ↥(Set.range x) := fun n => ⟨x n, n, rfl⟩
  have hbij : Function.Bijective f := by
    refine ⟨fun a b h => hxinj (congrArg Subtype.val h), fun s => ?_⟩
    obtain ⟨n, hn⟩ := s.2
    exact ⟨n, Subtype.ext hn⟩
  exact ⟨range_isClosed hx, ⟨Homeomorph.mk (Equiv.ofBijective f hbij).symm
    _root_.continuous_of_discreteTopology _root_.continuous_of_discreteTopology⟩⟩

/-- Engelking 3.3.24. The discrete space `D(ℵ₀)` is a k-space. -/
theorem isKSpace_dAleph0 : IsKSpace DAleph0 := by
  refine isKSpace_of_isLocallyCompactSpace fun x => ?_
  refine ⟨{x}, show IsOpen ({x} : Set DAleph0) ∧ x ∈ ({x} : Set DAleph0) from
    ⟨isOpen_discrete _, rfl⟩, ?_⟩
  rw [(isClosed_discrete ({x} : Set DAleph0)).closure_eq]
  exact Engelking.isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 3.3.24. The space `Y` is a continuous image of `D(ℵ₀)`. -/
theorem exists_continuous_surjection_dAleph0_example1620Y :
    ∃ f : DAleph0 → Example1620Y, Continuous f ∧ Function.Surjective f := by
  have hne : Nonempty Example1620Y :=
    ⟨⟨ex1620Z0, fun i hi h => (ex1620_one_div_pos hi).ne h⟩⟩
  have hc : Countable Example1620Y := by
    have : Countable Example1619Space := countable_example1619
    infer_instance
  obtain ⟨f, hf⟩ := exists_surjective_nat Example1620Y
  exact ⟨f, _root_.continuous_of_discreteTopology, hf⟩

/-- Engelking 3.3.24. A continuous image of a k-space need not be a k-space, even when the image
is perfectly normal: there are a k-space `X`, a perfectly normal space `Z` which is not a k-space,
and a continuous surjection `X → Z`. -/
theorem exists_continuous_image_kSpace_perfectlyNormal_not_kSpace :
    ∃ (X : Type) (_ : TopologicalSpace X) (Z : Type) (_ : TopologicalSpace Z),
      IsKSpace X ∧ Engelking.IsPerfectlyNormal Z ∧ ¬ IsKSpace Z ∧
        ∃ f : X → Z, Continuous f ∧ Function.Surjective f := by
  obtain ⟨f, hf1, hf2⟩ := exists_continuous_surjection_dAleph0_example1620Y
  exact ⟨DAleph0, inferInstance, Example1620Y, inferInstance, isKSpace_dAleph0,
    Y_isPerfectlyNormal, Y_not_isKSpace, f, hf1, hf2⟩

/-- Engelking 3.3.24. The concrete instance: the space `Y` of Example 1.6.20 is a perfectly normal
space which is not a k-space, and it is a continuous image of the k-space `D(ℵ₀)`. -/
theorem concrete_dAleph0_image_example1620Y :
    IsKSpace DAleph0 ∧ Engelking.IsPerfectlyNormal Example1620Y ∧ ¬ IsKSpace Example1620Y ∧
      ∃ f : DAleph0 → Example1620Y, Continuous f ∧ Function.Surjective f := by
  exact ⟨isKSpace_dAleph0, Y_isPerfectlyNormal, Y_not_isKSpace,
    exists_continuous_surjection_dAleph0_example1620Y⟩

/-- Engelking 3.3.24. The space `X` of Example 1.6.19 is sequential. -/
theorem isSequentialSpace_example1619Space : IsSequentialSpace Example1619Space :=
  isSequentialSpace_example1619

/-- Engelking 3.3.24. The space `Y` of Example 1.6.20 is a subspace of the space `X` of
Example 1.6.19, via the inclusion of the underlying sets. -/
theorem isEmbedding_example1620Y_val :
    IsEmbedding (fun y : Example1620Y => y.1) :=
  IsEmbedding.subtypeVal

/-- Engelking 3.3.24. The property of being a k-space is not hereditary: some subspace of a
k-space is not a k-space. -/
theorem not_forall_subspace_isKSpace :
    ¬ ∀ (X : Type) (_ : TopologicalSpace X), IsKSpace X → ∀ A : Set X, IsKSpace ↥A := by
  intro h
  have hk : IsKSpace Example1619Space :=
    isKSpace_of_isSequentialSpace isSequentialSpace_example1619
  exact not_isKSpace_example1620Y (h Example1619Space inferInstance hk {x | ∀ i : ℕ, 0 < i → x.1 ≠ 1 / (i : ℝ)})

end Engelking

end I3_3_24

section I3_3_29

open Set Topology

namespace Engelking

-- LOCAL DEF: the set `ℝ ∖ {1/2, 1/3, …}` of Example 2.4.20, used for `X₁ = Y₁` in 3.3.29.
-- It is defined only inside this example, so it is not in the glossary.
/-- Engelking 3.3.29 (local): the real numbers different from each `1/n` with `n ≥ 2`. -/
def ex3329Set : Set ℝ := {x : ℝ | ∀ n : ℕ, 2 ≤ n → x ≠ 1 / (n : ℝ)}

-- LOCAL DEF: the space `Y₁ = ℝ ∖ {1/2, 1/3, …}` with the subspace topology from `ℝ`.
/-- Engelking 3.3.29 (local): the subspace `ℝ ∖ {1/2, 1/3, …}` of the real line. -/
abbrev Ex3329Y1 : Type := ↥ex3329Set

/-! Helpers. The k-space property of `Y₁` comes from first countability: a set whose trace on
every compact set is closed is closed, because limits of sequences give compact sets. Then the
fold map from the disjoint sum of all non-empty compact subspaces is a locally compact cover.
The space `Y₂` is a quotient of `ℝ` (locally compact) and is Hausdorff. -/

/-- Helper: in a first countable space, a set whose trace on every compact set is closed is closed. -/
private lemma ex3329_isClosed_of_compact_traces {Y : Type} [TopologicalSpace Y]
    [FirstCountableTopology Y] (B : Set Y)
    (h : ∀ K : Set Y, IsCompact K → IsClosed (Subtype.val ⁻¹' B : Set ↥K)) : IsClosed B := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨b, hbB, hb⟩ := mem_closure_iff_seq_limit.1 hx
  have hK : IsCompact (insert x (Set.range b)) := hb.isCompact_insert_range
  have hcl := h _ hK
  have hlim : Filter.Tendsto (fun n => (⟨b n, Or.inr ⟨n, rfl⟩⟩ : ↥(insert x (Set.range b))))
      Filter.atTop (nhds ⟨x, Or.inl rfl⟩) := by
    rw [tendsto_subtype_rng]
    exact hb
  exact hcl.mem_of_tendsto hlim (Filter.Eventually.of_forall fun n => hbB n)

/-- Helper: the inclusion of the summand indexed by `Z` into the sum `X̃`. -/
private def ex3329_incl (Y : Type) [TopologicalSpace Y] (Z : ↥(nonemptyCompactFamily Y)) :
    ↥Z.1 → Xtilde Y :=
  fun z => ⟨Z, z⟩

private lemma ex3329_incl_continuous (Y : Type) [TopologicalSpace Y]
    (Z : ↥(nonemptyCompactFamily Y)) : Continuous (ex3329_incl Y Z) :=
  @continuous_sigmaMk _ (fun Z : ↥(nonemptyCompactFamily Y) => ↥Z.1) _ Z

/-- Helper: the fold map `X̃ → Y` from the sum of the non-empty compact subspaces is locally
compact on its domain, since each summand is a compact open piece. -/
private lemma ex3329_isLocallyCompact_xtilde (Y : Type) [TopologicalSpace Y] [T2Space Y] :
    IsLocallyCompactSpace (Xtilde Y) := by
  rintro ⟨Z, z⟩
  have hZc : CompactSpace ↥Z.1 := (isCompactSpace_iff.1 Z.2.2).2
  have hU : IsOpen (Set.range (ex3329_incl Y Z)) := isOpen_range_sigmaMk
  have hUc : IsClosed (Set.range (ex3329_incl Y Z)) := isClosed_range_sigmaMk
  have hcpt : IsCompact (Set.range (ex3329_incl Y Z)) :=
    isCompact_range (ex3329_incl_continuous Y Z)
  refine ⟨Set.range (ex3329_incl Y Z), ⟨hU, z, rfl⟩, ?_⟩
  rw [hUc.closure_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcpt⟩

/-- Helper: a first countable Hausdorff space is a k-space. The witness is the fold map
`X̃ → X`; it is a quotient because a set is closed as soon as its traces on compact sets are. -/
private lemma ex3329_isKSpace_of_firstCountable {Y : Type} [TopologicalSpace Y] [T2Space Y]
    [FirstCountableTopology Y] : IsKSpace Y := by
  refine ⟨inferInstance, Xtilde Y, inferInstance, Xtilde.fold Y, ex3329_isLocallyCompact_xtilde Y,
    ?_⟩
  refine isQuotientMapping_iff.2 ⟨Xtilde.continuous_fold Y, ⟨?_, ?_⟩⟩
  · refine Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed fun F =>
      ⟨fun hF => ?_, fun hF => hF.preimage (Xtilde.continuous_fold Y)⟩
    refine ex3329_isClosed_of_compact_traces F fun K hK => ?_
    rcases K.eq_empty_or_nonempty with rfl | hne
    · have : IsEmpty ↥(∅ : Set Y) := Set.isEmpty_coe_sort.2 rfl
      rw [Set.eq_empty_of_isEmpty (Subtype.val ⁻¹' F : Set ↥(∅ : Set Y))]
      exact isClosed_empty
    · have hmem : K ∈ nonemptyCompactFamily Y :=
        ⟨hne, isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩⟩
      exact hF.preimage (ex3329_incl_continuous Y ⟨K, hmem⟩)
  · intro y
    refine ⟨⟨⟨{y}, Set.singleton_nonempty y,
      isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩⟩,
      ⟨y, rfl⟩⟩, rfl⟩

/-- Helper: the set `N` of positive integers is closed in `ℝ` (a closed image of a discrete set). -/
private lemma ex3329_isClosed_posIntegers : IsClosed posIntegers := by
  have h : posIntegers = (Nat.cast : ℕ → ℝ) '' {n : ℕ | 0 < n} := by
    ext x
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
  rw [h]
  exact Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete _)

private lemma ex3329_f_of_mem {x : ℝ} (h : x ∈ posIntegers) : example1417Map x = none := by
  simp [example1417Map, h]
  rfl

private lemma ex3329_f_not_mem {x : ℝ} (h : x ∉ posIntegers) :
    example1417Map x = some ⟨x, h⟩ := by
  simp [example1417Map, h]
  rfl

/-- Helper: if `f x = f y` then `x = y`, or both `x` and `y` are positive integers. -/
private lemma ex3329_f_eq_imp {x y : ℝ} (h : example1417Map x = example1417Map y) :
    x = y ∨ (x ∈ posIntegers ∧ y ∈ posIntegers) := by
  by_cases hx : x ∈ posIntegers <;> by_cases hy : y ∈ posIntegers
  · exact Or.inr ⟨hx, hy⟩
  · rw [ex3329_f_of_mem hx, ex3329_f_not_mem hy] at h
    exact absurd h (by simp)
  · rw [ex3329_f_not_mem hx, ex3329_f_of_mem hy] at h
    exact absurd h (by simp)
  · rw [ex3329_f_not_mem hx, ex3329_f_not_mem hy] at h
    exact Or.inl (congrArg Subtype.val (Option.some_injective _ h))

/-- Helper: a set containing `N` is saturated for `f`. -/
private lemma ex3329_sat_of_contains {O : Set ℝ} (hO : posIntegers ⊆ O) (s t : ℝ)
    (h : example1417Map s = example1417Map t) : s ∈ O ↔ t ∈ O := by
  rcases ex3329_f_eq_imp h with rfl | ⟨hs, ht⟩
  · exact Iff.rfl
  · exact ⟨fun _ => hO ht, fun _ => hO hs⟩

/-- Helper: a set disjoint from `N` is saturated for `f`. -/
private lemma ex3329_sat_of_not_mem {W : Set ℝ} (hW : ∀ t ∈ W, t ∉ posIntegers) (s t : ℝ)
    (h : example1417Map s = example1417Map t) : s ∈ W ↔ t ∈ W := by
  have key : ∀ a b : ℝ, example1417Map a = example1417Map b → a ∈ W → b ∈ W := by
    intro a b hab haW
    rcases ex3329_f_eq_imp hab with rfl | ⟨ha, _⟩
    · exact haW
    · exact absurd ha (hW a haW)
  exact ⟨key s t h, key t s h.symm⟩

/-- Helper: the image of an open saturated set is open in `Y₂`. -/
private lemma ex3329_isOpen_image_of_sat {A : Set ℝ} (hA : IsOpen A)
    (hsat : ∀ s t : ℝ, example1417Map s = example1417Map t → (s ∈ A ↔ t ∈ A)) :
    IsOpen (example1417Map '' A) := by
  refine isOpen_coinduced.2 ?_
  have hpre : example1417Map ⁻¹' (example1417Map '' A) = A := by
    ext t
    constructor
    · rintro ⟨s, hs, hst⟩
      exact (hsat s t hst).1 hs
    · intro ht
      exact ⟨t, ht, rfl⟩
  rw [hpre]
  exact hA

/-- Helper: images of disjoint saturated sets are disjoint. -/
private lemma ex3329_disjoint_image_of_sat {A B : Set ℝ}
    (hB : ∀ s t : ℝ, example1417Map s = example1417Map t → (s ∈ B ↔ t ∈ B))
    (hAB : Disjoint A B) : Disjoint (example1417Map '' A) (example1417Map '' B) := by
  rw [Set.disjoint_left]
  rintro y ⟨s, hs, rfl⟩ ⟨t, ht, hst⟩
  exact Set.disjoint_left.1 hAB hs ((hB s t hst.symm).2 ht)

/-- Helper: a point outside `N` has an open neighbourhood `V` and an open set `O ⊇ N` with
`O ∩ V = ∅` and `V ∩ N = ∅`. -/
private lemma ex3329_exists_sep_point {x : ℝ} (hx : x ∉ posIntegers) :
    ∃ V O : Set ℝ, IsOpen V ∧ IsOpen O ∧ x ∈ V ∧ posIntegers ⊆ O ∧ Disjoint O V ∧
      ∀ t ∈ V, t ∉ posIntegers := by
  obtain ⟨ε, hε, hball⟩ :=
    Metric.isOpen_iff.1 (ex3329_isClosed_posIntegers.isOpen_compl) x (show x ∈ posIntegers ᶜ from hx)
  refine ⟨Metric.ball x (ε / 2), (Metric.closedBall x (ε / 2))ᶜ, Metric.isOpen_ball,
    Metric.isClosed_closedBall.isOpen_compl, Metric.mem_ball_self (by linarith), ?_, ?_, ?_⟩
  · intro n hn hc
    exact hball (Metric.closedBall_subset_ball (by linarith) hc) hn
  · rw [Set.disjoint_left]
    intro t ht1 ht2
    exact ht1 (Metric.ball_subset_closedBall ht2)
  · intro t ht
    exact hball (Metric.ball_subset_ball (by linarith) ht)

/-- Helper: `none` (the point `y₀`) and a point `y` of `ℝ ∖ N` are separated in `Y₂`. -/
private lemma ex3329_t2_none_some (y : {x : ℝ // x ∉ posIntegers}) :
    ∃ U V : Set Example1417Space, IsOpen U ∧ IsOpen V ∧ (none : Example1417Space) ∈ U ∧
      some y ∈ V ∧ Disjoint U V := by
  obtain ⟨V, O, hV, hO, hyV, hON, hdisj, hVN⟩ := ex3329_exists_sep_point y.2
  have h1 : (1 : ℝ) ∈ posIntegers := ⟨1, Nat.one_pos, by norm_num⟩
  refine ⟨example1417Map '' O, example1417Map '' V, ?_, ?_, ?_, ?_, ?_⟩
  · exact ex3329_isOpen_image_of_sat hO (ex3329_sat_of_contains hON)
  · exact ex3329_isOpen_image_of_sat hV (ex3329_sat_of_not_mem hVN)
  · exact ⟨1, hON h1, ex3329_f_of_mem h1⟩
  · exact ⟨y.1, hyV, ex3329_f_not_mem y.2⟩
  · exact ex3329_disjoint_image_of_sat (ex3329_sat_of_not_mem hVN) hdisj

/-- Helper: `Y₂` is a Hausdorff space. -/
private lemma ex3329_t2_example1417Space : T2Space Example1417Space := by
  refine ⟨fun a b hab => ?_⟩
  rcases a with _ | ⟨x, hx⟩ <;> rcases b with _ | ⟨y, hy⟩
  · exact absurd rfl hab
  · obtain ⟨U, V, hU, hV, hbU, hbV, hd⟩ := ex3329_t2_none_some ⟨y, hy⟩
    exact ⟨U, V, hU, hV, hbU, hbV, hd⟩
  · obtain ⟨U, V, hU, hV, haU, hbV, hd⟩ := ex3329_t2_none_some ⟨x, hx⟩
    exact ⟨V, U, hV, hU, hbV, haU, hd.symm⟩
  · have hxy : x ≠ y := fun h => hab (by subst h; rfl)
    obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hxy
    have hNc : IsOpen (posIntegers ᶜ) := ex3329_isClosed_posIntegers.isOpen_compl
    refine ⟨example1417Map '' (u ∩ posIntegers ᶜ), example1417Map '' (v ∩ posIntegers ᶜ),
      ex3329_isOpen_image_of_sat (hu.inter hNc) (ex3329_sat_of_not_mem fun t ht => ht.2),
      ex3329_isOpen_image_of_sat (hv.inter hNc) (ex3329_sat_of_not_mem fun t ht => ht.2),
      ?_, ?_, ?_⟩
    · exact ⟨x, ⟨hxu, hx⟩, ex3329_f_not_mem hx⟩
    · exact ⟨y, ⟨hyv, hy⟩, ex3329_f_not_mem hy⟩
    · exact ex3329_disjoint_image_of_sat (ex3329_sat_of_not_mem fun t ht => ht.2)
        (huv.mono Set.inter_subset_left Set.inter_subset_left)

/-- Helper: the map of Example 1.4.17 is a quotient mapping (its topology is coinduced). -/
private lemma ex3329_isQuotientMapping_example1417Map : IsQuotientMapping example1417Map := by
  refine isQuotientMapping_iff.2 ⟨continuous_coinduced_rng, ⟨⟨rfl⟩, ?_⟩⟩
  intro b
  rcases b with _ | ⟨x, hx⟩
  · exact ⟨1, ex3329_f_of_mem ⟨1, Nat.one_pos, by norm_num⟩⟩
  · exact ⟨x, ex3329_f_not_mem hx⟩

/-- Engelking 3.3.29: the space `Y₁ = ℝ ∖ {1/2, 1/3, …}` is a k-space. -/
theorem isKSpace_ex3329Y1 : IsKSpace Ex3329Y1 :=
  ex3329_isKSpace_of_firstCountable

/-- Engelking 3.3.29: the quotient space `Y₂` (the real line with the positive integers identified
to a point, Example 1.4.17) is a k-space. -/
theorem isKSpace_example1417Space : IsKSpace Example1417Space := by
  refine ⟨ex3329_t2_example1417Space, ℝ, inferInstance, example1417Map, ?_,
    ex3329_isQuotientMapping_example1417Map⟩
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance

/-- Engelking 3.3.29 (recalling 2.4.20): the product `f = id × f₂ : Y₁ × ℝ → Y₁ × Y₂` of the identity
of `Y₁` and the natural map of `ℝ` onto `Y₂` is not a quotient mapping. -/
theorem not_isQuotientMapping_ex3329Y1_prod_map :
    ¬ IsQuotientMapping
      (Prod.map (id : Ex3329Y1 → Ex3329Y1) example1417Map :
        Ex3329Y1 × ℝ → Ex3329Y1 × Example1417Space) :=
  not_isQuotientMapping_ex2420Map

/-- Engelking 3.3.29: the Cartesian product `Y₁ × Y₂` is not a k-space, although both factors are. -/
theorem not_isKSpace_ex3329Y1_prod_example1417Space :
    ¬ IsKSpace (Ex3329Y1 × Example1417Space) := by
  intro hk
  have hf₁ : IsQuotientMapping (id : Ex3329Y1 → Ex3329Y1) :=
    isQuotientMapping_iff.2 ⟨continuous_id, IsQuotientMap.id⟩
  have hf₂ : IsQuotientMapping example1417Map := ex3329_isQuotientMapping_example1417Map
  exact not_isQuotientMapping_ex3329Y1_prod_map
    (isQuotientMapping_prodMap_of_isKSpace hf₁ hf₂ isKSpace_ex3329Y1 hk)

end Engelking

end I3_3_29

section I3_3_D_inverse_limit_remark

open Set Topology
namespace Engelking

universe u

/-- The index of the last coordinate of `Fin i`, for a positive integer `i`. -/
private def lastIdx (i : ℕ+) : Fin (i : ℕ) := ⟨(i : ℕ) - 1, by have := i.pos; omega⟩

/-- Restriction of a point of `Fin σ → ULift ℕ` to the first `ρ` coordinates (for `ρ ≤ σ`). -/
private def restrictFin_I3_3_D_inverse_limit_remark (σ ρ : ℕ+) (x : Fin (σ : ℕ) → ULift.{u} ℕ) : Fin (ρ : ℕ) → ULift.{u} ℕ :=
  if h : ρ ≤ σ then fun k => x ⟨k.1, lt_of_lt_of_le k.2 ((PNat.coe_le_coe ρ σ).2 h)⟩
  else fun _ => ULift.up 0

private theorem restrictFin_apply {σ ρ : ℕ+} (h : ρ ≤ σ) (x : Fin (σ : ℕ) → ULift.{u} ℕ)
    (k : Fin (ρ : ℕ)) :
    restrictFin_I3_3_D_inverse_limit_remark σ ρ x k = x ⟨k.1, lt_of_lt_of_le k.2 ((PNat.coe_le_coe ρ σ).2 h)⟩ := by
  unfold restrictFin_I3_3_D_inverse_limit_remark
  simp only [h, dite_true]

/-- The inverse sequence `i ↦ ∏_{j ≤ i} ℕ` (as `Fin i → ℕ`) with restriction maps. -/
private def invSys : InverseSequence (fun i : ℕ+ => Fin (i : ℕ) → ULift.{u} ℕ) where
  bond := restrictFin_I3_3_D_inverse_limit_remark
  continuous_bond := fun σ ρ h => by
    have : restrictFin_I3_3_D_inverse_limit_remark σ ρ = fun x k => x ⟨k.1, lt_of_lt_of_le k.2 ((PNat.coe_le_coe ρ σ).2 h)⟩ := by
      funext x k
      exact restrictFin_apply h x k
    rw [this]
    exact continuous_pi fun k => continuous_apply _
  bond_comp := fun σ ρ τ hτρ hρσ => by
    funext x
    funext k
    simp only [Function.comp_apply, restrictFin_apply (hτρ.trans hρσ), restrictFin_apply hτρ,
      restrictFin_apply hρσ]
  bond_self := fun σ => by
    funext x
    funext k
    simp only [restrictFin_apply le_rfl x k]
    rfl
  directed := pnat_directed

/-- The homeomorphism between the limit of `invSys` and the product `∏_{s} ℕ`, sending a thread to
its last coordinates. -/
private def limitHomeo_I3_3_D_inverse_limit_remark :
    (invSys.{u}).Limit ≃ₜ (∀ _s : ULift.{u} ℕ+, ULift.{u} ℕ) where
  toFun x := fun s => x.1 s.down (lastIdx s.down)
  invFun y := ⟨fun i k => y (ULift.up (⟨k.1 + 1, Nat.succ_pos _⟩ : ℕ+)), fun σ ρ h => by
    funext k
    simp only [invSys]
    rw [restrictFin_apply h]⟩
  left_inv x := by
    apply Subtype.ext
    funext i k
    have h1 : (⟨k.1 + 1, Nat.succ_pos _⟩ : ℕ+) ≤ i := Nat.succ_le_of_lt k.2
    have h2 : restrictFin_I3_3_D_inverse_limit_remark i ⟨k.1 + 1, Nat.succ_pos _⟩ (x.1 i) ⟨k.1, Nat.lt_succ_self _⟩ =
        x.1 ⟨k.1 + 1, Nat.succ_pos _⟩ ⟨k.1, Nat.lt_succ_self _⟩ :=
      congrFun (x.2 i _ h1) _
    rw [restrictFin_apply h1] at h2
    have h3 : lastIdx ⟨k.1 + 1, Nat.succ_pos _⟩ = ⟨k.1, Nat.lt_succ_self _⟩ :=
      Fin.ext (by simp [lastIdx])
    show x.1 _ (lastIdx _) = x.1 i k
    rw [h3]
    exact h2.symm
  right_inv y := by
    funext s
    have h : ULift.up ((⟨((lastIdx s.down : Fin _) : ℕ) + 1, Nat.succ_pos _⟩ : ℕ+)) = s := by
      apply ULift.ext
      apply PNat.eq
      show ((s.down : ℕ) - 1) + 1 = (s.down : ℕ)
      have := s.down.pos
      omega
    exact congrArg y h
  continuous_toFun :=
    continuous_pi fun s =>
      (continuous_apply (lastIdx s.down)).comp ((continuous_apply s.down).comp continuous_subtypeVal)
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun i => continuous_pi fun k => continuous_apply _) _

/-- `ULift ℕ` is non-compact, being homeomorphic to `ℕ`. -/
private local instance : NoncompactSpace (ULift.{u} ℕ) :=
  Homeomorph.ulift.symm.isClosedEmbedding.noncompactSpace

/-- The product `∏_{s} ℕ` over an index set of universe `u` is not locally compact: it is a
product of infinitely many non-compact spaces (Engelking 3.3.13). -/
private theorem not_isLocallyCompactSpace_pi :
    ¬ IsLocallyCompactSpace (∀ _s : ULift.{u} ℕ+, ULift.{u} ℕ) := by
  intro h
  obtain ⟨_, S₀, hfin, hc⟩ :=
    (isLocallyCompactSpace_pi_iff (fun _ => ⟨ULift.up 0⟩)).1 h
  obtain ⟨s, hs⟩ := (hfin.infinite_compl).nonempty
  have hcs : CompactSpace (ULift.{u} ℕ) := (isCompactSpace_iff.1 (hc s hs)).2
  exact (not_compactSpace_iff.2 inferInstance) hcs

/-- The limit of `invSys` is not locally compact. -/
private theorem not_isLocallyCompactSpace_limit : ¬ IsLocallyCompactSpace (invSys.{u}).Limit := by
  intro h
  have h1 : LocallyCompactSpace (invSys.{u}).Limit := isLocallyCompactSpace_iff_locallyCompactSpace.1 h
  have h2 : LocallyCompactSpace (∀ s : ULift.{u} ℕ+, ULift.{u} ℕ) :=
    (Homeomorph.locallyCompactSpace_iff limitHomeo_I3_3_D_inverse_limit_remark).1 h1
  exact not_isLocallyCompactSpace_pi (isLocallyCompactSpace_iff_locallyCompactSpace.2 h2)

/-- Engelking 3.3.D.inverse-limit-remark. The limit of an inverse sequence of locally compact spaces
need not be locally compact: there is an inverse sequence `S` (indexed by `ℕ+`) of locally compact
spaces whose limit `lim S` is not locally compact. Stated with the glossary's `InverseSequence`,
`InverseSystem.Limit` and `IsLocallyCompactSpace`. -/
theorem exists_inverseSequence_locallyCompact_limit_not_locallyCompact :
    ∃ (X : ℕ+ → Type u) (_ : ∀ i, TopologicalSpace (X i)) (S : Engelking.InverseSequence X),
      (∀ i, Engelking.IsLocallyCompactSpace (X i)) ∧
        ¬ Engelking.IsLocallyCompactSpace S.Limit :=
  ⟨fun i => Fin (i : ℕ) → ULift.{u} ℕ, fun _ => inferInstance, invSys,
    fun _ => isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance,
    not_isLocallyCompactSpace_limit⟩

end Engelking

end I3_3_D_inverse_limit_remark

section I3_3_D_simon_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.D.simon-remark (cited from Simon [1980], not proved here). There are compact
Fréchet spaces `X` and `Y` whose Cartesian product `X × Y` is not a Fréchet space. -/
def Cited.exists_compact_frechet_factors_with_non_frechet_product : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y),
    IsCompactSpace X ∧ IsFrechetSpace X ∧ IsCompactSpace Y ∧ IsFrechetSpace Y ∧
      ¬ IsFrechetSpace (X × Y)

end Engelking

end I3_3_D_simon_remark

section I3_4_11

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 3.4.11. Local construction: the inverse limit `lim S(X)` of the system
`S(X) = {Y^C, π^{C₁}_{C₂}, 𝒵(X)}`, where `𝒵(X)` is `nonemptyCompactFamily X` ordered by inclusion,
each `Y^C` carries the compact-open topology, and `π^{C₁}_{C₂}` is `piMap`. It is realised as the
subspace of the product `∏_{C ∈ 𝒵(X)} Y^C` of the threads, i.e. the families compatible with the
bonding maps. It is a local definition because the glossary's `InverseSystem` structure needs total
bonding maps, which cannot be written when `Y` is empty. -/
abbrev CompactOpenInvLimit (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] : Type u :=
  {x : ∀ Z : ↥(nonemptyCompactFamily X), C(↥(Z.1), Y) //
    ∀ (Z₁ Z₂ : ↥(nonemptyCompactFamily X)) (h : Z₂.1 ⊆ Z₁.1), piMap h (x Z₁) = x Z₂}

/-- The one-point member `{p}` of `𝒵(X)`. -/
private def i3411Sing {X : Type u} [TopologicalSpace X] (p : X) : ↥(nonemptyCompactFamily X) :=
  ⟨{p}, Set.singleton_nonempty p,
    isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩⟩

/-- Threads agree at a point of a member: the value at `p` of `x Z` equals the value of the
thread indexed by `{p}`. -/
private theorem i3411_compat_apply {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (x : CompactOpenInvLimit X Y) (Z : ↥(nonemptyCompactFamily X)) {p : X} (hp : p ∈ (Z : Set X)) :
    x.1 Z ⟨p, hp⟩ = x.1 (i3411Sing p) ⟨p, Set.mem_singleton p⟩ :=
  congrArg (fun g : C(↥(i3411Sing p).1, Y) => g ⟨p, Set.mem_singleton p⟩)
    (x.2 Z (i3411Sing p) (Set.singleton_subset_iff.2 hp))

/-- The value of a compatible family at a point `p` of `X`. -/
private def i3411Point {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (x : CompactOpenInvLimit X Y) (p : X) : Y :=
  x.1 (i3411Sing p) ⟨p, Set.mem_singleton p⟩

private theorem i3411Point_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (x : CompactOpenInvLimit X Y) (Z : ↥(nonemptyCompactFamily X)) {p : X} (hp : p ∈ (Z : Set X)) :
    i3411Point x p = x.1 Z ⟨p, hp⟩ :=
  (i3411_compat_apply x Z hp).symm

/-- The glued map is continuous: by the k-space criterion (3.3.21) it suffices to check the
restrictions to compact sets, and each such restriction is a member of the thread family. -/
private theorem i3411_continuous_point {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (x : CompactOpenInvLimit X Y) : Continuous (i3411Point x) := by
  rw [continuous_iff_forall_compact_restrict_continuous hX]
  intro Z hZ
  by_cases hne : Z.Nonempty
  · let Zs : ↥(nonemptyCompactFamily X) := ⟨Z, hne, hZ⟩
    exact (x.1 Zs).continuous.congr fun z => (i3411Point_eq x Zs z.2).symm
  · have : IsEmpty ↥Z := ⟨fun z => hne ⟨z.1, z.2⟩⟩
    exact _root_.continuous_of_discreteTopology

/-- The inverse direction: glue a compatible family into a continuous map `X → Y`. -/
private def i3411Glue {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (hX : IsKSpace X)
    (x : CompactOpenInvLimit X Y) : C(X, Y) :=
  ⟨i3411Point x, i3411_continuous_point hX x⟩

private theorem i3411Glue_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (x : CompactOpenInvLimit X Y) (Z : ↥(nonemptyCompactFamily X))
    {p : X} (hp : p ∈ (Z : Set X)) : i3411Glue hX x p = x.1 Z ⟨p, hp⟩ :=
  i3411Point_eq x Z hp

/-- The forward direction: restrict a continuous map to each member of `𝒵(X)`. -/
private def i3411Restrict {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) : CompactOpenInvLimit X Y :=
  ⟨fun Z => f.restrict (Z : Set X), fun _ _ _ => ContinuousMap.ext fun _ => rfl⟩

private theorem i3411_glue_restrict {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (f : C(X, Y)) : i3411Glue hX (i3411Restrict f) = f :=
  ContinuousMap.ext fun _ => rfl

private theorem i3411_restrict_glue {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (x : CompactOpenInvLimit X Y) : i3411Restrict (i3411Glue hX x) = x :=
  Subtype.ext (funext fun Z => ContinuousMap.ext fun z => i3411Glue_eq hX x Z z.2)

private theorem i3411_continuous_restrict {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    Continuous (i3411Restrict : C(X, Y) → CompactOpenInvLimit X Y) :=
  continuous_induced_rng.2 (continuous_pi fun Z => ContinuousMap.continuous_restrict (Z : Set X))

/-- Preimage of a basic set `M(C, U)` for a nonempty compact `C`, under the glued map. -/
private theorem i3411_isOpen_preimage_nonempty {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsKSpace X) (Zc : ↥(nonemptyCompactFamily X)) {U : Set Y}
    (hU : IsOpen U) : IsOpen (i3411Glue hX ⁻¹' Mset (Zc : Set X) U) := by
  have : CompactSpace ↥(Zc : Set X) := Zc.2.2.2
  have hcont : Continuous (fun y : (∀ Z : ↥(nonemptyCompactFamily X), C(↥(Z : Set X), Y)) =>
      y Zc) := continuous_apply Zc
  have hV := hcont.isOpen_preimage _ (isOpen_Mset_of_compact isCompact_univ hU)
  have hpre : i3411Glue hX ⁻¹' Mset (Zc : Set X) U =
      Subtype.val ⁻¹' ((fun y => y Zc) ⁻¹' Mset (univ : Set ↥(Zc : Set X)) U) := by
    ext x
    change i3411Glue hX x ∈ Mset (Zc : Set X) U ↔ x.1 Zc ∈ Mset univ U
    rw [mem_Mset_iff, mem_Mset_iff]
    constructor
    · intro h q _
      have := h q.1 q.2
      rw [i3411Glue_eq hX x Zc q.2] at this
      exact this
    · intro h p hp
      rw [i3411Glue_eq hX x Zc hp]
      exact h ⟨p, hp⟩ (Set.mem_univ _)
  rw [hpre]
  exact continuous_subtypeVal.isOpen_preimage _ hV

private theorem i3411_isOpen_preimage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) {C : Set X} {U : Set Y} (hC : IsCompact C) (hU : IsOpen U) :
    IsOpen (i3411Glue hX ⁻¹' Mset C U) := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · have : i3411Glue hX ⁻¹' Mset (∅ : Set X) U = univ :=
      Set.eq_univ_of_forall fun x => show i3411Glue hX x ∈ Mset (∅ : Set X) U from
        mem_Mset_iff.2 fun p hp => by simp at hp
    rw [this]
    exact isOpen_univ
  · have : T2Space X := hX.1
    exact i3411_isOpen_preimage_nonempty hX
      ⟨C, hne, isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hC⟩⟩ hU

private theorem i3411_continuous_glue {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) : Continuous (i3411Glue hX : CompactOpenInvLimit X Y → C(X, Y)) := by
  rw [compactOpen_eq_generateFrom_Mset]
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨C, U, hC, hU, rfl⟩
  exact i3411_isOpen_preimage hX hC hU

/-- Engelking 3.4.11. If `X` is a k-space, then for every topological space `Y` the space `Y^X`
of continuous maps with the compact-open topology is homeomorphic to the inverse limit of the
system whose spaces are the `Y^C`, `C ∈ 𝒵(X)`, each with the compact-open topology, and whose
bonding maps are the restriction maps. -/
theorem nonempty_homeomorph_compactOpen_invLimit_of_isKSpace
    {X : Type u} [TopologicalSpace X] (hX : IsKSpace X) (Y : Type u) [TopologicalSpace Y] :
    Nonempty (C(X, Y) ≃ₜ CompactOpenInvLimit X Y) :=
  ⟨{ toFun := i3411Restrict
     invFun := i3411Glue hX
     left_inv := fun f => i3411_glue_restrict hX f
     right_inv := fun x => i3411_restrict_glue hX x
     continuous_toFun := i3411_continuous_restrict
     continuous_invFun := i3411_continuous_glue hX }⟩

end Engelking

end I3_4_11

section I3_4_21

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.21. Let `X` be a k-space and `Y` a regular space. A closed subset `F` of `Y^X = C(X, Y)`
(with the compact-open topology) is compact if and only if two conditions hold: the restriction of `F`
to each compact `Z ⊆ X` is an evenly continuous family, and for each `x ∈ X` the set of values `{f x : f ∈ F}`
has compact closure in `Y`. -/
theorem isCompact_iff_evenlyContinuous_restrictions_and_compact_closure_of_kSpace
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (hY : IsRegularSpace Y) (F : Set C(X, Y)) (hF : IsClosed F) :
    IsCompact F ↔
      ((∀ Z : Set X, IsCompact Z →
          IsEvenlyContinuous (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z)) ∧
        ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F))) := by
  constructor
  · -- Forward direction: by 3.4.20 the whole family is evenly continuous; restrictions inherit this.
    intro hc
    obtain ⟨hEC, hK⟩ :=
      (isCompact_iff_evenlyContinuous_and_compact_closure_image X Y hX hY F hF).1 hc
    refine ⟨fun Z _ => ?_, hK⟩
    intro x y V hV
    obtain ⟨U, W, hU, hW, h⟩ := hEC x.1 y V hV
    refine ⟨Subtype.val ⁻¹' U, W, ⟨hU.1.preimage continuous_subtypeVal, hU.2⟩, hW, ?_⟩
    rintro _ ⟨f, hf, rfl⟩ hfW u hu
    exact h f hf hfW u hu
  · -- Backward direction.
    rintro ⟨hA, hK⟩
    have : T2Space X := hX.1
    -- Restrictions of the values of `closure` to compact sets.
    have hres : ∀ (Z : Set X) (h : X → Y), h ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
        (fun z : Z => h z) ∈ closure (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) := by
      intro Z h hh
      have hc : Continuous (fun k : X → Y => fun z : Z => k z) :=
        continuous_pi fun z => continuous_apply (z : X)
      exact image_closure_subset_closure_image hc ⟨h, hh, rfl⟩
    have hFcZ : ∀ Z : Set X, ∀ g ∈ restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z,
        Continuous g := by
      rintro Z g ⟨h, ⟨f, hf, rfl⟩, rfl⟩
      exact f.continuous.comp continuous_subtypeVal
    -- The closure `Cl` of the family in `Y^X` (product topology) is compact.
    have hcl : IsCompact (closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) := by
      have hpi : IsCompact (Set.pi univ fun x : X => closure ((fun f : C(X, Y) => f x) '' F)) :=
        isCompact_univ_pi fun x => hK x
      refine hpi.of_isClosed_subset isClosed_closure ?_
      intro g hg x _
      have h1 := image_closure_subset_closure_image (continuous_apply x)
        (mem_image_of_mem (fun k : X → Y => k x) hg)
      have h2 : (fun k : X → Y => k x) '' ((fun f : C(X, Y) => (f : X → Y)) '' F) =
          (fun f : C(X, Y) => f x) '' F := by
        rw [Set.image_image]
      rw [h2] at h1
      exact h1
    -- Every element of the closure is continuous: a k-space argument using 3.4.17.
    have hcont : ∀ g ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F), Continuous g := by
      intro g hg
      refine (continuous_iff_forall_compact_restrict_continuous hX g).2 ?_
      intro Z hZ
      have hZc : IsCompact Z := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2
      exact (closure_subset_continuous_of_regular ↥Z Y hY _ (hFcZ Z) (hA Z hZc)) (hres Z g hg)
    -- Local lemma: on a compact `Z`, the evenly continuous family controls the values on `Z`
    -- uniformly for elements of the closure.
    have hL : ∀ (Z : Set X), IsCompact Z → ∀ (V : Set Y), IsOpen V →
        ∀ g : X → Y, g ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) → MapsTo g Z V →
        ∃ N : Set (X → Y), IsOpen N ∧ g ∈ N ∧
          ∀ h : X → Y, h ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) → h ∈ N →
            MapsTo h Z V := by
      intro Z hZ V hV g hg hgV
      have hG := isEvenlyContinuous_closure_of_regular ↥Z Y hY
        (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) (hFcZ Z) (hA Z hZ)
      have hZc : CompactSpace ↥Z := isCompact_iff_compactSpace.1 hZ
      choose U W hU hW hcond using fun x : ↥Z => hG x (g x.1) V ⟨hV, hgV x.2⟩
      obtain ⟨t, ht⟩ := (isCompact_univ (X := ↥Z)).elim_finite_subcover U (fun x => (hU x).1)
        (fun u _ => mem_iUnion.2 ⟨u, (hU u).2⟩)
      refine ⟨⋂ x ∈ t, (fun k : X → Y => k x.1) ⁻¹' W x, ?_, ?_, ?_⟩
      · exact isOpen_biInter_finset fun x _ => (hW x).1.preimage (continuous_apply _)
      · exact mem_iInter₂.2 fun x _ => (hW x).2
      · intro h hh hN u hu
        have hu' : (⟨u, hu⟩ : ↥Z) ∈ ⋃ x ∈ t, U x := ht (mem_univ _)
        obtain ⟨x, hxt, hxU⟩ := mem_iUnion₂.1 hu'
        have hN' : h x.1 ∈ W x := mem_iInter₂.1 hN x hxt
        exact hcond x _ (hres Z h hh) hN' ⟨u, hu⟩ hxU
    -- Local pieces of the compact-open topology.
    have hloc : ∀ O : Set C(X, Y), IsOpen O → ∀ f ∈ O,
        (f : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
        ∃ N : Set (X → Y), IsOpen N ∧ (f : X → Y) ∈ N ∧
          ∀ h : C(X, Y), (h : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
            (h : X → Y) ∈ N → h ∈ O := by
      intro O hO
      induction hO with
      | basic s hs =>
        obtain ⟨K, hK', V, hV, rfl⟩ := hs
        intro f hf hfc
        obtain ⟨N, hN, hfN, hNc⟩ := hL K hK' V hV f hfc hf
        exact ⟨N, hN, hfN, fun h hh hhN => hNc h hh hhN⟩
      | univ =>
        intro f _ _
        exact ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ => mem_univ _⟩
      | inter s t _ _ ih1 ih2 =>
        intro f hf hfc
        obtain ⟨N1, hN1, hf1, k1⟩ := ih1 f hf.1 hfc
        obtain ⟨N2, hN2, hf2, k2⟩ := ih2 f hf.2 hfc
        exact ⟨N1 ∩ N2, hN1.inter hN2, ⟨hf1, hf2⟩,
          fun h hh hhN => ⟨k1 h hh hhN.1, k2 h hh hhN.2⟩⟩
      | sUnion S _ ih =>
        intro f hf hfc
        obtain ⟨s, hs, hfs⟩ := hf
        obtain ⟨N, hN, hfN, k⟩ := ih s hs f hfs hfc
        exact ⟨N, hN, hfN, fun h hh hhN => ⟨s, hs, k h hh hhN⟩⟩
    -- `F` is closed in the compact-open topology, and the closure is the family itself.
    have hFeq : {f : C(X, Y) | (f : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F)} = F := by
      ext f
      constructor
      · intro hf
        by_contra hfF
        obtain ⟨N, hN, hfN, k⟩ := hloc Fᶜ hF.isOpen_compl f hfF hf
        obtain ⟨y, hyN, hyS⟩ := (mem_closure_iff.1 hf) N hN hfN
        obtain ⟨g, hgF, rfl⟩ := hyS
        exact k g (subset_closure ⟨g, hgF, rfl⟩) hyN hgF
      · intro hfF
        exact subset_closure ⟨f, hfF, rfl⟩
    -- The map from the compact closure to `C(X, Y)`, and its continuity.
    have : CompactSpace ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) :=
      isCompact_iff_compactSpace.1 hcl
    have hhc : Continuous (fun a : ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) =>
        (⟨a.1, hcont a.1 a.2⟩ : C(X, Y))) := by
      apply continuous_generateFrom_iff.2
      intro s hs
      obtain ⟨K, hK', V, hV, rfl⟩ := Set.mem_image2.1 hs
      refine isOpen_iff_forall_mem_open.2 fun a ha => ?_
      obtain ⟨N, hN, haN, hNc⟩ := hL K hK' V hV a.1 a.2 ha
      exact ⟨Subtype.val ⁻¹' N, fun b hb => hNc b.1 b.2 hb, hN.preimage continuous_subtypeVal, haN⟩
    have hrange : Set.range (fun a : ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) =>
        (⟨a.1, hcont a.1 a.2⟩ : C(X, Y))) = F := by
      ext f
      constructor
      · rintro ⟨a, rfl⟩
        exact (Set.ext_iff.1 hFeq _).1 a.2
      · intro hf
        exact ⟨⟨(f : X → Y), (Set.ext_iff.1 hFeq f).2 hf⟩, ContinuousMap.ext fun _ => rfl⟩
    have hfin := isCompact_range hhc
    rwa [hrange] at hfin

end Engelking

end I3_4_21

section I3_4_D_T_i_separation

open Set Topology
namespace Engelking

universe u v

/-- The evaluation-at-all-points map `f ↦ (f : X → Y)`. It is injective, and continuous from the
compact-open topology to the product topology, because each evaluation `f ↦ f x` is continuous for
the compact-open topology (the singleton `{x}` is compact). -/
private theorem coe_injective_compactOpen_continuous (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] :
    Function.Injective (fun f : C(X, Y) => (f : X → Y)) ∧
      Continuous (fun f : C(X, Y) => (f : X → Y)) :=
  ⟨fun _ _ h => ContinuousMap.ext (fun x => congrFun h x),
    continuous_pi fun x => continuous_eval_const x⟩

/-- Engelking 3.4.D.T-i-separation, case `i = 0`. If `Y` is `T₀`, then `Y^X` with the
compact-open topology is `T₀`. -/
theorem t0Space_compactOpen (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y]
    [T0Space Y] :
    @T0Space C(X, Y) ContinuousMap.compactOpen := by
  obtain ⟨hi, hc⟩ := coe_injective_compactOpen_continuous X Y
  exact t0Space_of_injective_of_continuous hi hc

/-- Engelking 3.4.D.T-i-separation, case `i = 1`. If `Y` is `T₁`, then `Y^X` with the
compact-open topology is `T₁`. -/
theorem t1Space_compactOpen (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space Y] :
    @T1Space C(X, Y) ContinuousMap.compactOpen := by
  obtain ⟨hi, hc⟩ := coe_injective_compactOpen_continuous X Y
  exact t1Space_of_injective_of_continuous hi hc

/-- Engelking 3.4.D.T-i-separation, case `i = 2`. If `Y` is Hausdorff (`T₂`), then `Y^X` with the
compact-open topology is Hausdorff. -/
theorem t2Space_compactOpen (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] :
    @T2Space C(X, Y) ContinuousMap.compactOpen := by
  obtain ⟨hi, hc⟩ := coe_injective_compactOpen_continuous X Y
  exact T2Space.of_injective_continuous hi hc

end Engelking

end I3_4_D_T_i_separation

section I3_4_D_not_normal

open Set Topology
namespace Engelking

universe u

/-- The evaluation identification of `C(TwoPoint, Y)` with `Y × Y`, through the functions
`TwoPoint → Y`: a function is determined by its values at the two points. -/
private def twoPointArrowHomeo (Y : Type*) [TopologicalSpace Y] : (TwoPoint → Y) ≃ₜ Y × Y where
  toFun f := (f false, f true)
  invFun p := fun b => Bool.rec p.1 p.2 (b : Bool)
  left_inv f := by
    funext b
    cases b <;> rfl
  right_inv p := rfl
  continuous_toFun := Continuous.prodMk (continuous_apply _) (continuous_apply _)
  continuous_invFun := continuous_pi fun b => by
    cases b
    · exact continuous_fst
    · exact continuous_snd

/-- Normality is preserved by homeomorphisms. -/
private theorem isNormalSpace_of_homeomorph_I3_4_D_not_normal {X : Type*} {Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Z] (h : X ≃ₜ Z) (hX : IsNormalSpace X) : IsNormalSpace Z := by
  rw [isNormalSpace_iff_t4Space] at hX ⊢
  exact h.t4Space

/-- Engelking 3.4.D.not-normal. The compact-open space `Y^X` need not be normal, even when `Y` is
perfectly normal and `X` is the two-point discrete space: there is a perfectly normal `Y` for which
`C(TwoPoint, Y)`, with the compact-open topology, is not normal. -/
theorem exists_perfectlyNormal_compactOpen_not_normal :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), IsPerfectlyNormal Y ∧
      ¬ IsNormalSpace C(TwoPoint, Y) := by
  refine ⟨ULift.{u, 0} SorgenfreyLine, inferInstance, ?_, ?_⟩
  · have h6 : T6Space SorgenfreyLine := by
      rw [← isPerfectlyNormal_iff_t6Space]
      exact sorgenfreyLine_isPerfectlyNormal
    rw [isPerfectlyNormal_iff_t6Space]
    exact Homeomorph.ulift.isEmbedding.t6Space
  · intro hN
    let e : C(TwoPoint, ULift.{u, 0} SorgenfreyLine) ≃ₜ (SorgenfreyLine × SorgenfreyLine) :=
      ContinuousMap.homeoFnOfDiscrete.trans
        ((twoPointArrowHomeo (ULift.{u, 0} SorgenfreyLine)).trans
          (Homeomorph.prodCongr Homeomorph.ulift Homeomorph.ulift))
    exact sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace
      (isNormalSpace_of_homeomorph_I3_4_D_not_normal e hN)

end Engelking

end I3_4_D_not_normal

section I3_5_1

open Set Topology
namespace Engelking

universe u

/-- If `g : X → Y` is any map, the corestriction of `g` to the closure of its range is dense in that closure. -/
private theorem denseRange_codRestrict_closure {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (g : X → Y) :
    DenseRange (Set.codRestrict g (closure (Set.range g))
      (fun x => subset_closure (Set.mem_range_self x))) := by
  rw [denseRange_iff_closure_range, Set.eq_univ_iff_forall]
  intro y
  have himg : Subtype.val '' Set.range (Set.codRestrict g (closure (Set.range g))
      (fun x => subset_closure (Set.mem_range_self x))) = Set.range g := by
    rw [← Set.range_comp]
    rfl
  rw [closure_subtype, himg]
  exact y.2

/-- Engelking 3.5.1. A topological space admits a compactification (a compact Hausdorff space in which it is
densely and homeomorphically embedded, in the glossary's sense `Compactification`) if and only if it is a
Tychonoff space. -/
theorem nonempty_compactification_iff_isTychonoff (X : Type u) [TopologicalSpace X] :
    Nonempty (Compactification X) ↔ IsTychonoff X := by
  constructor
  · -- A compactification embeds X in a compact space, so X is Tychonoff by 3.2.6.
    rintro ⟨K⟩
    exact isTychonoff_iff_exists_compact_embedding.mpr
      ⟨K.Y, inferInstance, K.isCompactSpace_Y, K.c, K.isEmbedding⟩
  · intro h
    -- Embed X in a compact Hausdorff K (3.2.6), then take the closure of the image.
    obtain ⟨K, instK, hK, g, hg⟩ := isTychonoff_iff_exists_compact_embedding.mp h
    obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp hK
    have : T2Space K := hT2
    have : CompactSpace K := hC
    -- The closure of the image is closed in a compact space, hence compact; it is Hausdorff as a subspace.
    have : CompactSpace (closure (Set.range g)) :=
      isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    exact ⟨{
      Y := closure (Set.range g)
      c := Set.codRestrict g (closure (Set.range g)) (fun x => subset_closure (Set.mem_range_self x))
      isEmbedding := hg.codRestrict _ _
      dense := denseRange_codRestrict_closure g }⟩

end Engelking

end I3_5_1

section I3_5_11

open Set Topology
namespace Engelking

universe u

/-- A locally compact Hausdorff space is Tychonoff: Urysohn's lemma for locally compact regular spaces
separates a point from a closed set. -/
private theorem isTychonoff_of_t2_locallyCompact (Z : Type u) [TopologicalSpace Z] [T2Space Z]
    [LocallyCompactSpace Z] : IsTychonoff Z := by
  unfold IsTychonoff
  refine ⟨inferInstance, fun x F hF hx => ?_⟩
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isCompact
    (isCompact_singleton (x := x)) hF (Set.disjoint_singleton_left.2 hx)
  refine ⟨fun y => ⟨f y, hfI y⟩, Continuous.subtype_mk f.continuous _, ?_, ?_⟩
  · exact Subtype.ext (by simpa using hf0 (Set.mem_singleton x))
  · intro y hy
    exact Subtype.ext (by simpa using hf1 hy)

/-- A noncompact space is infinite (finite spaces are compact). -/
private theorem infinite_of_noncompact (X : Type u) [TopologicalSpace X] [NoncompactSpace X] :
    Infinite X := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  exact noncompact_univ X (Set.toFinite _).isCompact

/-- An infinite `T₁` space has weight at least `ℵ₀`: a finite base would force every singleton to be
open, hence the space to be finite. -/
private theorem aleph0_le_weight_of_infinite_t1 (Z : Type u) [TopologicalSpace Z] [T1Space Z]
    [Infinite Z] : Cardinal.aleph0 ≤ weight Z := by
  by_contra hlt
  replace hlt := not_le.1 hlt
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Z)
  rw [← hcard] at hlt
  have hfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 hlt
  have : Finite B := hfin.to_subtype
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  have hsing : ∀ z : Z, ({z} : Set Z) ∈ B := by
    intro z
    have hSfin : {V ∈ B | z ∈ V}.Finite := hfin.subset (fun V hV => hV.1)
    have heq : (⋂₀ {V ∈ B | z ∈ V}) = {z} := by
      apply Subset.antisymm
      · intro y hy
        by_contra hyz
        have hzy : z ∈ ({y}ᶜ : Set Z) :=
          fun h => hyz (Set.mem_singleton_iff.2 (Set.mem_singleton_iff.1 h).symm)
        obtain ⟨W, hW, hzW, hWsub⟩ :=
          hTB.exists_subset_of_mem_open hzy isClosed_singleton.isOpen_compl
        exact hWsub (Set.mem_sInter.1 hy W ⟨hW, hzW⟩) (Set.mem_singleton y)
      · intro y hy
        rw [Set.mem_singleton_iff] at hy
        subst hy
        exact Set.mem_sInter.2 (fun V hV => hV.2)
    have hopenS : IsOpen ({z} : Set Z) := by
      rw [← heq]
      exact hSfin.isOpen_sInter (fun V hV => hB.1 V hV.1)
    obtain ⟨W, hW, hzW, hWsub⟩ := hTB.exists_subset_of_mem_open (Set.mem_singleton z) hopenS
    have : W = {z} := Subset.antisymm hWsub (Set.singleton_subset_iff.2 hzW)
    exact this ▸ hW
  have hinj : Function.Injective (fun z : Z => (⟨{z}, hsing z⟩ : B)) := by
    intro a b h
    exact Set.singleton_eq_singleton_iff.1 (congrArg Subtype.val h)
  have : Finite Z := Finite.of_injective _ hinj
  exact not_finite Z

/-- Weight does not increase along embeddings (the same argument as for the open subspace inclusion
in 3.1.22: preimages of a base form a base of the domain). -/
private theorem weight_le_of_isEmbedding_priv {Z Y : Type u} [TopologicalSpace Z] [TopologicalSpace Y]
    {f : Z → Y} (hf : Topology.IsEmbedding f) : weight Z ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight Z ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- Embeddings into Tychonoff cubes of smaller index compose with a coordinate inclusion of cubes:
`I^κ` embeds in `I^m` for `κ ≤ m`, by extending coordinates by `0`, with a continuous left inverse. -/
private theorem isEmbeddable_tychonoffCube_mono {Z : Type u} [TopologicalSpace Z]
    {κ m : Cardinal.{u}} (hκm : κ ≤ m) (g : Z → TychonoffCube κ)
    (hg : Topology.IsEmbedding g) : ∃ f : Z → TychonoffCube m, Topology.IsEmbedding f := by
  have hle : Cardinal.mk κ.out ≤ Cardinal.mk m.out := by
    rw [Cardinal.mk_out, Cardinal.mk_out]
    exact hκm
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  let ι : (κ.out → unitInterval) → (m.out → unitInterval) :=
    fun z => Function.extend e z (fun _ => 0)
  let π : (m.out → unitInterval) → (κ.out → unitInterval) := fun w s => w (e s)
  have hιe : ∀ z s, ι z (e s) = z s := fun z s => e.injective.extend_apply z (fun _ => 0) s
  have hιc : Continuous ι := by
    apply continuous_pi
    intro t
    by_cases ht : ∃ s, e s = t
    · obtain ⟨s, rfl⟩ := ht
      exact (continuous_apply s).congr (fun z => (hιe z s).symm)
    · exact continuous_const.congr
        (fun z => (Function.extend_apply' _ _ t (fun ⟨s, hs⟩ => ht ⟨s, hs⟩)).symm)
  have hπc : Continuous π := continuous_pi fun s => continuous_apply (e s)
  have hleft : Function.LeftInverse π ι := fun z => funext fun s => hιe z s
  have hemb : Topology.IsEmbedding ι := hleft.isEmbedding hπc hιc
  exact ⟨fun z => ι (g z), hemb.comp hg⟩

/-- The weight of the one-point compactification is at most the weight of `X`, for a noncompact
locally compact Hausdorff space `X`: the basic open sets of `X`, together with the sets
`{OnePoint.infty} ∪ (X \ cl(F))` for finite unions `F` of basic sets with compact closures, form a base. -/
private theorem weight_onePoint_le (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] : weight (OnePoint X) ≤ weight X := by
  have : Infinite X := infinite_of_noncompact X
  have hκ : Cardinal.aleph0 ≤ weight X := aleph0_le_weight_of_infinite_t1 X
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  -- every point has a basic neighbourhood with compact closure
  have hloc : ∀ x : X, ∃ V ∈ B, x ∈ V ∧ IsCompact (closure V) := by
    intro x
    obtain ⟨V0, hV0o, hKV0, -, hV0c⟩ :=
      exists_open_between_and_isCompact_closure (K := ({x} : Set X)) (U := univ)
        isCompact_singleton isOpen_univ (Set.singleton_subset_iff.2 (mem_univ x))
    obtain ⟨V, hVB, hxV, hVV0⟩ :=
      hTB.exists_subset_of_mem_open (hKV0 (Set.mem_singleton x)) hV0o
    exact ⟨V, hVB, hxV, hV0c.of_isClosed_subset isClosed_closure (closure_mono hVV0)⟩
  choose Vf hVfB hxVf hVfc using hloc
  -- index type: basic sets with compact closure
  let ι := {V : Set X // V ∈ B ∧ IsCompact (closure V)}
  let W : Finset ι → Set (OnePoint X) := fun S =>
    insert OnePoint.infty (((↑) : X → OnePoint X) '' (closure (⋃ i ∈ S, i.1))ᶜ)
  let F : {V : Set X // V ∈ B} ⊕ Finset ι → Set (OnePoint X) :=
    Sum.elim (fun V => ((↑) : X → OnePoint X) '' V.1) W
  have hWopen : ∀ S : Finset ι, IsOpen (W S) := by
    intro S
    have hpre : ((↑) : X → OnePoint X) ⁻¹' (W S) = (closure (⋃ i ∈ S, i.1))ᶜ := by
      ext x
      simp [W]
    have hcpt : IsCompact (closure (⋃ i ∈ S, i.1)) := by
      have h1 : IsCompact (⋃ i ∈ S, closure i.1) :=
        Finset.isCompact_biUnion S (fun i _ => i.2.2)
      have h2 : closure (⋃ i ∈ S, i.1) = ⋃ i ∈ S, closure i.1 :=
        Finset.closure_biUnion S (fun i : ι => i.1)
      rw [h2]
      exact h1
    refine (OnePoint.isOpen_iff_of_mem' (mem_insert _ _)).2 ⟨?_, ?_⟩
    · rw [hpre, compl_compl]
      exact hcpt
    · rw [hpre]
      exact isClosed_closure.isOpen_compl
  have hFopen : ∀ j, IsOpen (F j) := by
    rintro (V | S)
    · exact (OnePoint.isOpen_image_coe).2 (hB.1 V.1 V.2)
    · exact hWopen S
  have hBase : IsBase (Set.range F) := by
    apply isBase_iff_isTopologicalBasis.2
    apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨j, rfl⟩
      exact hFopen j
    · intro p U hpU hU
      by_cases hp : p = OnePoint.infty
      · subst hp
        obtain ⟨hcomp, -⟩ := (OnePoint.isOpen_iff_of_mem' hpU).1 hU
        have hcov : (((↑) : X → OnePoint X) ⁻¹' U)ᶜ ⊆ ⋃ i : ι, i.1 := fun x hx =>
          Set.mem_iUnion.2 ⟨⟨Vf x, hVfB x, hVfc x⟩, hxVf x⟩
        obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun i : ι => i.1)
          (fun i => hB.1 i.1 i.2.1) hcov
        refine ⟨F (Sum.inr t), ⟨Sum.inr t, rfl⟩, Set.mem_insert _ _, ?_⟩
        intro q hq
        rcases hq with rfl | ⟨y, hy, rfl⟩
        · exact hpU
        · by_contra hyU
          exact hy (subset_closure (ht hyU))
      · obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hp
        have hopen' : IsOpen (((↑) : X → OnePoint X) ⁻¹' U) :=
          hU.preimage OnePoint.continuous_coe
        obtain ⟨V, hVB, hxV, hVsub⟩ := hTB.exists_subset_of_mem_open hpU hopen'
        refine ⟨F (Sum.inl ⟨V, hVB⟩), ⟨Sum.inl ⟨V, hVB⟩, rfl⟩, ⟨x, hxV, rfl⟩, ?_⟩
        exact Set.image_subset_iff.2 hVsub
  -- cardinal bound
  have hιle : Cardinal.mk ι ≤ weight X := by
    calc Cardinal.mk ι
        ≤ Cardinal.mk {V : Set X // V ∈ B} :=
          Cardinal.mk_le_of_injective (f := fun i : ι => (⟨i.1, i.2.1⟩ : {V : Set X // V ∈ B}))
            (fun a b h => by
              have := congrArg Subtype.val h
              exact Subtype.ext this)
      _ = weight X := hcard
  have hfinset : Cardinal.mk (Finset ι) ≤ weight X := by
    rcases finite_or_infinite ι with hfin | hinf
    · calc Cardinal.mk (Finset ι) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
        _ ≤ weight X := hκ
    · have := hinf
      rw [Cardinal.mk_finset_of_infinite ι]
      exact hιle
  have hcardF : Cardinal.mk (Set.range F) ≤ weight X := by
    calc Cardinal.mk (Set.range F)
        ≤ Cardinal.mk ({V : Set X // V ∈ B} ⊕ Finset ι) := Cardinal.mk_range_le
      _ ≤ weight X := by
        rw [Cardinal.mk_sum]
        simp only [Cardinal.lift_id]
        exact Cardinal.add_le_of_le hκ (le_of_eq hcard) hfinset
  calc weight (OnePoint X) ≤ Cardinal.mk (Set.range F) := weight_le_mk hBase
    _ ≤ weight X := hcardF

/-- The Alexandroff compactification of a noncompact locally compact Hausdorff space is a subspace of
the Tychonoff cube of weight `2 ^ d(X)`: it is compact Tychonoff of weight at most `2 ^ d(X)`. -/
private theorem alexandroff_inTychonoffCube (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] : InTychonoffCube (alexandroff X) := by
  have : Infinite X := infinite_of_noncompact X
  have hcard : weight (OnePoint X) ≤ (2 : Cardinal.{u}) ^ density X :=
    compactification_weight_le_exp_density X (alexandroff X)
  have hT : IsTychonoff (OnePoint X) := isTychonoff_of_t2_locallyCompact _
  have hκ : Cardinal.aleph0 ≤ weight (OnePoint X) := aleph0_le_weight_of_infinite_t1 _
  have hY : IsTychonoffOfWeight (weight (OnePoint X)) (OnePoint X) := by
    unfold IsTychonoffOfWeight
    exact ⟨hT, rfl⟩
  obtain ⟨g, hg⟩ := isEmbeddableIn_tychonoffCube (weight (OnePoint X)) hκ (OnePoint X) hY
  obtain ⟨f, hf⟩ := isEmbeddable_tychonoffCube_mono hcard g hg
  exact ⟨f, hf⟩

/-- For every compactification `K` of a noncompact locally compact Hausdorff space `X`, the map
`f : K → ωX` with `f ∘ c = ω` (sending `c(X)` back to `X` and the rest of `K` to `OnePoint.infty`) is continuous:
it is the inverse of the embedding on the open set `c(X)`, and preimages of neighbourhoods of `OnePoint.infty`
are complements of images of compact sets. -/
private theorem alexandroff_le_of_compactification (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] (K : Compactification X) :
    CompactificationLE (alexandroff X) K := by
  have hX : IsTychonoff X := isTychonoff_of_t2_locallyCompact X
  have hloc : IsLocallyCompactSpace X :=
    isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
  have hclosed : IsClosed K.remainder := isClosed_remainder_of_isLocallyCompactSpace hX hloc K
  have hopen : IsOpen (Set.range K.c) := isClosed_compl_iff.1 hclosed
  let f : K.Y → OnePoint X :=
    Function.extend K.c (fun x : X => (x : OnePoint X)) (fun _ => OnePoint.infty)
  have hf : ∀ x, f (K.c x) = (x : OnePoint X) := fun x =>
    K.isEmbedding.injective.extend_apply _ _ x
  have hf' : ∀ y, y ∉ Set.range K.c → f y = OnePoint.infty := fun y hy =>
    Function.extend_apply' _ _ y (fun ⟨x, hx⟩ => hy ⟨x, hx⟩)
  have hcont : Continuous f := by
    refine continuous_def.2 fun U hU => ?_
    by_cases hm : OnePoint.infty ∈ U
    · obtain ⟨hcomp, -⟩ := (OnePoint.isOpen_iff_of_mem' hm).1 hU
      have hpre : f ⁻¹' U = (K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)ᶜ))ᶜ := by
        ext y
        by_cases hy : y ∈ Set.range K.c
        · obtain ⟨x, rfl⟩ := hy
          show f (K.c x) ∈ U ↔ K.c x ∉ K.c '' _
          rw [hf x, K.isEmbedding.injective.mem_set_image]
          exact not_not.symm
        · have hnot : y ∉ K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)ᶜ) := fun h => by
            obtain ⟨x, -, rfl⟩ := h
            exact hy ⟨x, rfl⟩
          have hfy : f y ∈ U := by
            rw [hf' y hy]
            exact hm
          exact ⟨fun _ => hnot, fun _ => hfy⟩
      rw [hpre]
      exact (hcomp.image K.isEmbedding.continuous).isClosed.isOpen_compl
    · rw [OnePoint.isOpen_iff_of_notMem hm] at hU
      obtain ⟨W, hW, hWS⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hU
      have hpre : f ⁻¹' U = K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)) := by
        ext y
        by_cases hy : y ∈ Set.range K.c
        · obtain ⟨x, rfl⟩ := hy
          show f (K.c x) ∈ U ↔ K.c x ∈ K.c '' _
          rw [hf x, K.isEmbedding.injective.mem_set_image]
          exact Iff.rfl
        · have hnot : y ∉ K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)) := fun h => by
            obtain ⟨x, -, rfl⟩ := h
            exact hy ⟨x, rfl⟩
          have hfy : f y ∉ U := by
            rw [hf' y hy]
            exact hm
          exact ⟨fun h => absurd h hfy, fun h => absurd h hnot⟩
      rw [hpre, ← hWS, Set.image_preimage_eq_inter_range]
      exact hW.inter hopen
  exact ⟨f, hcont, fun x => hf x⟩

/-- Engelking 3.5.11. The Alexandroff compactification `ωX` of a non-compact locally compact (Hausdorff) space
has a remainder consisting of a single point. The Hausdorff hypothesis is the one built into the glossary
construction `Engelking.alexandroff`. -/
theorem alexandroff_remainder_exists_singleton (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] :
    ∃ p : (alexandroff X).Y, (alexandroff X).remainder = {p} :=
  ⟨OnePoint.infty, remainder_alexandroff X⟩

/-- Engelking 3.5.11. The Alexandroff compactification `ωX` belongs to the family `C(X)` (its space embeds in the
Tychonoff cube), and its class is the smallest element of `C(X)` for the order `≤`: every compactification `cX`
of `X` in `C(X)` satisfies `ωX ≤ cX`. Membership is part of the claim, so it is stated as an existential
rather than assumed as a hypothesis. -/
theorem alexandroff_isBot_classOf (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] :
    ∃ h : InTychonoffCube (alexandroff X), IsBot (classOf (alexandroff X) h) := by
  have hK : InTychonoffCube (alexandroff X) := alexandroff_inTychonoffCube X
  refine ⟨hK, ?_⟩
  unfold IsBot
  intro b
  refine Quotient.inductionOn (motive := fun b => classOf (alexandroff X) hK ≤ b) b (fun K' => ?_)
  obtain ⟨K, hKc⟩ := K'
  exact (classOf_le_classOf_iff hK hKc).2 (alexandroff_le_of_compactification X K)

/-- Engelking 3.5.11. The weight of the Alexandroff compactification `ωX` equals the weight of `X`. -/
theorem weight_alexandroff_eq (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] :
    weight (alexandroff X).Y = weight X := by
  refine le_antisymm (weight_onePoint_le X) ?_
  exact weight_le_of_isEmbedding_priv OnePoint.isOpenEmbedding_coe.isEmbedding

end Engelking

end I3_5_11

section I3_5_D_subspace_cube

open Set Topology
namespace Engelking

universe u

/-- A finite compact Hausdorff space embeds in every nonzero Tychonoff cube: it is discrete, and a
point is sent to a constant family of values chosen by an injection into the unit interval. -/
private theorem embeds_cube_of_finite_subspace (Y : Type u) [TopologicalSpace Y] [T2Space Y] [Finite Y]
    (κ : Cardinal.{u}) (hκ : κ ≠ 0) : ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  have : DiscreteTopology Y := Finite.instDiscreteTopology
  have : Infinite unitInterval := Set.Icc.infinite (zero_lt_one : (0:ℝ) < 1)
  have hne : Nonempty κ.out := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]; exact hκ
  obtain ⟨φ⟩ : Nonempty (Y ↪ unitInterval) :=
    ⟨(Finite.equivFin Y).toEmbedding.trans (Fin.valEmbedding.trans (Infinite.natEmbedding unitInterval))⟩
  let F : Y → TychonoffCube κ := fun y _ => φ y
  have hF : Continuous F := continuous_pi fun _ => _root_.continuous_of_discreteTopology
  have hinj : Function.Injective F := by
    intro y y' hyy
    have := congrFun hyy hne.some
    exact φ.injective this
  exact ⟨F, (Continuous.isClosedEmbedding hF hinj).isEmbedding⟩

/-- An infinite `T₁` space has weight at least `ℵ₀`: a finite base would force every singleton to be
open, hence the space to be finite. -/
private theorem aleph0_le_weight_of_infinite_t1_subspace (Z : Type u) [TopologicalSpace Z] [T1Space Z]
    [Infinite Z] : Cardinal.aleph0 ≤ weight Z := by
  by_contra hlt
  replace hlt := not_le.1 hlt
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Z)
  rw [← hcard] at hlt
  have hfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 hlt
  have : Finite B := hfin.to_subtype
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  have hsing : ∀ z : Z, ({z} : Set Z) ∈ B := by
    intro z
    have hSfin : {V ∈ B | z ∈ V}.Finite := hfin.subset (fun V hV => hV.1)
    have heq : (⋂₀ {V ∈ B | z ∈ V}) = {z} := by
      apply Subset.antisymm
      · intro y hy
        by_contra hyz
        have hzy : z ∈ ({y}ᶜ : Set Z) :=
          fun h => hyz (Set.mem_singleton_iff.2 (Set.mem_singleton_iff.1 h).symm)
        obtain ⟨W, hW, hzW, hWsub⟩ :=
          hTB.exists_subset_of_mem_open hzy isClosed_singleton.isOpen_compl
        exact hWsub (Set.mem_sInter.1 hy W ⟨hW, hzW⟩) (Set.mem_singleton y)
      · intro y hy
        rw [Set.mem_singleton_iff] at hy
        subst hy
        exact Set.mem_sInter.2 (fun V hV => hV.2)
    have hopenS : IsOpen ({z} : Set Z) := by
      rw [← heq]
      exact hSfin.isOpen_sInter (fun V hV => hB.1 V hV.1)
    obtain ⟨W, hW, hzW, hWsub⟩ := hTB.exists_subset_of_mem_open (Set.mem_singleton z) hopenS
    have : W = {z} := Subset.antisymm hWsub (Set.singleton_subset_iff.2 hzW)
    exact this ▸ hW
  have hinj : Function.Injective (fun z : Z => (⟨{z}, hsing z⟩ : B)) := by
    intro a b h
    exact Set.singleton_eq_singleton_iff.1 (congrArg Subtype.val h)
  have : Finite Z := Finite.of_injective _ hinj
  exact not_finite Z

/-- Embeddings into a Tychonoff cube of smaller index compose with a coordinate inclusion of cubes:
`I^κ` embeds in `I^m` for `κ ≤ m`, by extending coordinates by `0`, with a continuous left inverse. -/
private theorem isEmbeddable_tychonoffCube_mono_subspace {Z : Type u} [TopologicalSpace Z]
    {κ m : Cardinal.{u}} (hκm : κ ≤ m) (g : Z → TychonoffCube κ)
    (hg : Topology.IsEmbedding g) : ∃ f : Z → TychonoffCube m, Topology.IsEmbedding f := by
  have hle : Cardinal.mk κ.out ≤ Cardinal.mk m.out := by
    rw [Cardinal.mk_out, Cardinal.mk_out]
    exact hκm
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  let ι : (κ.out → unitInterval) → (m.out → unitInterval) :=
    fun z => Function.extend e z (fun _ => 0)
  let π : (m.out → unitInterval) → (κ.out → unitInterval) := fun w s => w (e s)
  have hιe : ∀ z s, ι z (e s) = z s := fun z s => e.injective.extend_apply z (fun _ => 0) s
  have hιc : Continuous ι := by
    apply continuous_pi
    intro t
    by_cases ht : ∃ s, e s = t
    · obtain ⟨s, rfl⟩ := ht
      exact (continuous_apply s).congr (fun z => (hιe z s).symm)
    · exact continuous_const.congr
        (fun z => (Function.extend_apply' _ _ t (fun ⟨s, hs⟩ => ht ⟨s, hs⟩)).symm)
  have hπc : Continuous π := continuous_pi fun s => continuous_apply (e s)
  have hleft : Function.LeftInverse π ι := fun z => funext fun s => hιe z s
  have hemb : Topology.IsEmbedding ι := hleft.isEmbedding hπc hιc
  exact ⟨fun z => ι (g z), hemb.comp hg⟩

/-- Every compactification `K` of `X` lies in the Tychonoff cube `I^{2^{d(X)}}` itself. A finite
`cX` embeds directly. Otherwise `cX` is a Tychonoff space of weight `w ≥ ℵ₀`, with `w ≤ 2^{d(X)}` by
Engelking 3.5.3; it embeds in `I^w` (Engelking 2.3.23), and `I^w` embeds in `I^{2^{d(X)}}`. -/
private theorem inTychonoffCube_of_compactification_subspace (X : Type u) [TopologicalSpace X]
    (K : Compactification X) : InTychonoffCube K := by
  classical
  unfold InTychonoffCube
  have hpos : (2 : Cardinal.{u}) ^ density X ≠ 0 :=
    (Cardinal.power_pos _ (by norm_num : (0 : Cardinal.{u}) < 2)).ne'
  by_cases hfin : Finite K.Y
  · exact embeds_cube_of_finite_subspace K.Y _ hpos
  · have hinf : Infinite K.Y := not_finite_iff_infinite.1 hfin
    have hT : IsTychonoff K.Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    have hκ : Cardinal.aleph0 ≤ weight K.Y := aleph0_le_weight_of_infinite_t1_subspace K.Y
    have hY : IsTychonoffOfWeight (weight K.Y) K.Y := by
      unfold IsTychonoffOfWeight
      exact ⟨hT, rfl⟩
    obtain ⟨g, hg⟩ := isEmbeddableIn_tychonoffCube (weight K.Y) hκ K.Y hY
    exact isEmbeddable_tychonoffCube_mono_subspace (compactification_weight_le_exp_density X K) g hg

/-- Engelking 3.5.D.subspace-cube. Up to equivalence, every compactification of a space `X` is a
subspace of the Tychonoff cube `I^{exp d(X)}`: for every compactification `K` of `X` there is an
equivalent compactification `K'` whose compact space embeds in `TychonoffCube (2 ^ density X)`.
The book cites this from its Theorems 3.5.3 and 3.2.5 without proof. -/
theorem exists_equiv_inTychonoffCube (X : Type u) [TopologicalSpace X]
    (K : Compactification X) :
    ∃ K' : Compactification X, CompactificationEquiv K K' ∧ InTychonoffCube K' :=
  ⟨K, CompactificationEquiv.refl K, inTychonoffCube_of_compactification_subspace X K⟩

end Engelking

end I3_5_D_subspace_cube

section I3_5_12

open Set Topology
namespace Engelking

universe u

/-- The complement of two points in a Hausdorff space is open. -/
private theorem isOpen_compl_pair {Z : Type u} [TopologicalSpace Z] [T2Space Z] (a b : Z) :
    IsOpen ({a, b} : Set Z)ᶜ :=
  ((Set.finite_singleton b).insert a).isClosed.isOpen_compl

/-- A dense subset `T` of `S` makes `S` noncompact unless `S` is the whole space: a compact open
subset of a Hausdorff space is closed, hence equal to its closure, which contains the dense `T`. -/
private theorem noncompactSpace_of_dense_subset {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    {S T : Set Z} (hTS : T ⊆ S) (hT : Dense T) (hSne : S ≠ univ) : NoncompactSpace S := by
  refine ⟨fun hc => hSne ?_⟩
  have hcS : IsCompact S := by
    have h := hc.image continuous_subtypeVal
    simpa using h
  have hcl : IsClosed S := hcS.isClosed
  have hd : Dense S := hT.mono hTS
  have h := hd.closure_eq
  rwa [hcl.closure_eq] at h

/-- If `S` is open, contains the image of a dense family `g`, then the corestriction of `g` to `S`
has dense range. -/
private theorem denseRange_restrict_of_dense {Z X : Type u} [TopologicalSpace Z] {S : Set Z}
    (hS : IsOpen S) (g : X → Z) (hg : Dense (Set.range g)) (hgS : ∀ x, g x ∈ S) :
    DenseRange (fun x : X => (⟨g x, hgS x⟩ : S)) := by
  intro p
  rw [closure_subtype]
  have h1 : (p : Z) ∈ closure (S ∩ Set.range g) := hg.open_subset_closure_inter hS p.2
  have h2 : S ∩ Set.range g ⊆ Subtype.val '' Set.range (fun x : X => (⟨g x, hgS x⟩ : S)) := by
    rintro y ⟨_, x, rfl⟩
    exact ⟨⟨g x, hgS x⟩, ⟨x, rfl⟩, rfl⟩
  exact closure_mono h2 h1

/-- Given a compactification `K` and an open set `S` of `K.Y` containing `c(X)`, with `c(X)` dense in
`S`, the one-point compactification of `S` is a compactification of `X`. -/
private def pairCompactification {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (S : Set K.Y) [LocallyCompactSpace S] [NoncompactSpace S] (hS : ∀ x, K.c x ∈ S)
    (hemb : IsEmbedding (fun x : X => (⟨K.c x, hS x⟩ : S)))
    (hdense : DenseRange (fun x : X => (⟨K.c x, hS x⟩ : S))) : Compactification X where
  Y := OnePoint S
  c := fun x => ((⟨K.c x, hS x⟩ : S) : OnePoint S)
  isEmbedding := OnePoint.isOpenEmbedding_coe.isEmbedding.comp hemb
  dense := OnePoint.denseRange_coe.comp hdense OnePoint.continuous_coe

/-- The core of 3.5.12: a minimal compactification cannot have two remainder points. If `x₁ ≠ x₂` lie
in the remainder, then `S = K.Y \ {x₁, x₂}` is open and contains `c(X)`. The one-point compactification
`A` of `S` is a compactification of `X`, so minimality gives a continuous `f : A → K.Y` with `f ∘ A.c = K.c`.
Such `f` is the identity on `S`, and by compactness it is onto `K.Y`; the points `x₁` and `x₂` can only be
hit by the point at infinity, which forces `x₁ = x₂`. -/
private theorem exists_two_points_contra {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (hK : InTychonoffCube K) (hbot : IsBot (classOf K hK)) (x1 x2 : K.Y)
    (h1 : x1 ∈ K.remainder) (h2 : x2 ∈ K.remainder) (hne : x1 ≠ x2) : False := by
  have h1' : x1 ∉ Set.range K.c := h1
  have h2' : x2 ∉ Set.range K.c := h2
  obtain ⟨S, hSdef⟩ : ∃ S : Set K.Y, S = ({x1, x2} : Set K.Y)ᶜ := ⟨_, rfl⟩
  have hSopen : IsOpen S := hSdef ▸ isOpen_compl_pair x1 x2
  have hS : ∀ x : X, K.c x ∈ S := by
    intro x
    rw [hSdef, Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff]
    rintro (hx | hx)
    · exact h1' ⟨x, hx⟩
    · exact h2' ⟨x, hx⟩
  have hSne : S ≠ univ := by
    intro h
    have hx1 : x1 ∈ S := by rw [h]; exact Set.mem_univ _
    rw [hSdef] at hx1
    exact hx1 (Set.mem_insert _ _)
  have : LocallyCompactSpace S := hSopen.locallyCompactSpace
  have : NoncompactSpace S := noncompactSpace_of_dense_subset (Set.range_subset_iff.2 hS) K.dense hSne
  have hemb : IsEmbedding (fun x : X => (⟨K.c x, hS x⟩ : S)) :=
    (IsEmbedding.subtypeVal.of_comp_iff (f := fun x : X => (⟨K.c x, hS x⟩ : S))).1 K.isEmbedding
  have hdense := denseRange_restrict_of_dense hSopen K.c K.dense hS
  let A : Compactification X := pairCompactification K S hS hemb hdense
  obtain ⟨K', hAK', hK'⟩ := exists_equiv_inTychonoffCube X A
  have hKK' : CompactificationLE K K' := (classOf_le_classOf_iff hK hK').1 (hbot (classOf K' hK'))
  have hKA : CompactificationLE K A := (compactificationLE_congr_right hAK').2 hKK'
  obtain ⟨f, hfc, hfK⟩ := hKA
  -- `f` is the identity on the open set `S`
  have hid : (fun q : S => f (q : OnePoint S)) = fun q : S => q.1 :=
    Continuous.ext_on hdense (hfc.comp OnePoint.continuous_coe) continuous_subtypeVal
      (by rintro _ ⟨x, rfl⟩; exact hfK x)
  have hf_id : ∀ q : S, f (q : OnePoint S) = q.1 := fun q => congrFun hid q
  -- `f` is onto, since its image is closed and contains the dense set `c(X)`
  have hcl : IsClosed (f '' univ) := (isCompact_univ.image hfc).isClosed
  have hsurj : ∀ y : K.Y, y ∈ f '' univ := by
    intro y
    have hy : y ∈ closure (Set.range K.c) := by
      rw [K.dense.closure_range]
      exact Set.mem_univ y
    have hsub : Set.range K.c ⊆ f '' univ := by
      rintro _ ⟨x, rfl⟩
      exact ⟨A.c x, Set.mem_univ _, hfK x⟩
    exact closure_minimal hsub hcl hy
  -- a preimage of a point of `{x₁, x₂}` must be the point at infinity
  have hpt : ∀ y ∈ ({x1, x2} : Set K.Y), ∀ a, f a = y → a = OnePoint.infty := by
    intro y hy a ha
    by_contra hne'
    obtain ⟨q, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hne'
    rw [hf_id q] at ha
    have hqS : (q : K.Y) ∈ ({x1, x2} : Set K.Y)ᶜ := by
      rw [← hSdef]
      exact q.2
    exact hqS (by rw [ha]; exact hy)
  obtain ⟨a, -, ha⟩ := hsurj x1
  obtain ⟨b, -, hb⟩ := hsurj x2
  have ha' := hpt x1 (Set.mem_insert _ _) a ha
  have hb' := hpt x2 (Set.mem_insert_of_mem _ (Set.mem_singleton _)) b hb
  rw [ha'] at ha
  rw [hb'] at hb
  exact hne (ha.symm.trans hb)

/-- Engelking 3.5.12. Let `X` be a non-compact Tychonoff space and suppose that the family `C(X)` of
compactifications has a smallest element, represented by a compactification `K` lying in the Tychonoff cube.
Then `X` is locally compact. -/
theorem isLocallyCompactSpace_of_isBot_compactificationClass
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) [NoncompactSpace X]
    (K : Compactification X) (hK : InTychonoffCube K) (hbot : IsBot (classOf K hK)) :
    IsLocallyCompactSpace X := by
  -- the remainder of `K` has at most one point
  have hsub : K.remainder.Subsingleton := by
    intro x1 hx1 x2 hx2
    by_contra hne
    exact exists_two_points_contra K hK hbot x1 x2 hx1 hx2 hne
  -- hence `c(X)` is open in `K.Y`, and `X` is an open subspace of a compact space
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  have hcl : IsClosed K.remainder := hsub.finite.isClosed
  have hopen : IsOpen (Set.range K.c) := by
    simpa [Compactification.remainder] using hcl.isOpen_compl
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2
    (Topology.IsOpenEmbedding.locallyCompactSpace ⟨K.isEmbedding, hopen⟩)

/-- Engelking 3.5.12. In the situation above, the smallest compactification `K` is equivalent to the
Alexandroff compactification of `X`. The local compactness it needs is the conclusion of the previous
theorem, so the statement is quantified over that instance; the Hausdorff instance is derived from
the Tychonoff hypothesis. -/
theorem compactificationEquiv_alexandroff_of_isBot_compactificationClass
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) [NoncompactSpace X]
    (K : Compactification X) (hK : InTychonoffCube K) (hbot : IsBot (classOf K hK)) :
    ∀ [LocallyCompactSpace X],
      have : T2Space X := by
        have := isTychonoff_iff_t35Space.1 hX
        infer_instance
      CompactificationEquiv K (alexandroff X) := by
  intro _
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  obtain ⟨hA, hAbot⟩ := alexandroff_isBot_classOf X
  have h1 : CompactificationLE K (alexandroff X) := (classOf_le_classOf_iff hK hA).1 (hbot _)
  have h2 : CompactificationLE (alexandroff X) K := (classOf_le_classOf_iff hA hK).1 (hAbot _)
  exact (compactificationEquiv_iff_le_and_ge K (alexandroff X)).2 ⟨h1, h2⟩

end Engelking

end I3_5_12

section I3_5_2

open Set Topology
namespace Engelking

universe u

/-- An embedding does not increase weight: pulling back a base of the target along an embedding
gives a base of the source. (A local copy of the helper used in 2.3.23.) -/
private theorem weight_le_of_isEmbedding_local {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- A T1 space of finite weight is finite: the map `x ↦ {U ∈ B | x ∈ U}` into the subsets of a
finite base `B` is injective. -/
private theorem finite_of_weight_lt_aleph0 (X : Type u) [TopologicalSpace X] [T1Space X]
    (h : weight X < Cardinal.aleph0) : Finite X := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBfin : Finite B := Cardinal.lt_aleph0_iff_finite.1 (hcard ▸ h)
  let φ : X → Set B := fun x => {U : B | x ∈ (U : Set X)}
  have hinj : Function.Injective φ := by
    intro x y hxy
    by_contra hne
    have hxc : x ∈ ({y}ᶜ : Set X) := fun hx => hne (Set.mem_singleton_iff.1 hx)
    obtain ⟨U, hUB, hxU, hUsub⟩ :=
      (isBase_iff_forall_isNbhd.1 hB).2 x {y}ᶜ ⟨isOpen_compl_singleton, hxc⟩
    have h2 : (⟨U, hUB⟩ : B) ∈ φ y := by
      rw [← hxy]
      exact hxU
    exact hUsub h2 (Set.mem_singleton y)
  exact Finite.of_injective φ hinj

/-- Engelking 3.5.2. Every Tychonoff space `X` has a compactification `(Y, c)` whose
weight equals the weight of `X`. -/
theorem exists_compactification_weight_eq (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    ∃ K : Compactification X, weight K.Y = weight X := by
  have hT1 : T1Space X := (isTychonoff_iff.1 hX).1
  by_cases hfin : weight X < Cardinal.aleph0
  · -- Finite weight: `X` is finite, hence discrete and compact; take `X` itself.
    have : Finite X := finite_of_weight_lt_aleph0 X hfin
    have : DiscreteTopology X := inferInstance
    exact ⟨{ Y := X, c := id, isEmbedding := Topology.IsEmbedding.id, dense := denseRange_id },
      rfl⟩
  · -- Infinite weight: close up `X` inside the Tychonoff cube of weight `w(X)`.
    have hm : Cardinal.aleph0 ≤ weight X := not_lt.1 hfin
    obtain ⟨f, hf⟩ := isEmbeddableIn_tychonoffCube (weight X) hm X ⟨hX, rfl⟩
    have : CompactSpace (closure (Set.range f)) :=
      isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    have hcod : Topology.IsEmbedding
        (fun x : X => (⟨f x, subset_closure ⟨x, rfl⟩⟩ : closure (Set.range f))) :=
      (Topology.IsEmbedding.of_comp_iff (f := fun x : X =>
        (⟨f x, subset_closure ⟨x, rfl⟩⟩ : closure (Set.range f)))
        Topology.IsEmbedding.subtypeVal).1 hf
    refine ⟨{ Y := closure (Set.range f),
              c := fun x : X => ⟨f x, subset_closure ⟨x, rfl⟩⟩,
              isEmbedding := hcod,
              dense := ?_ }, ?_⟩
    · intro y
      have himg : Subtype.val '' Set.range
          (fun x : X => (⟨f x, subset_closure ⟨x, rfl⟩⟩ : closure (Set.range f)))
          = Set.range f := (Set.range_comp Subtype.val _).symm
      rw [closure_subtype, himg]
      exact y.2
    · show weight (closure (Set.range f)) = weight X
      apply le_antisymm
      · calc weight (closure (Set.range f))
            ≤ weight (TychonoffCube (weight X)) :=
              weight_le_of_isEmbedding_local Topology.IsEmbedding.subtypeVal
          _ = weight X := weight_tychonoffCube (weight X) hm
      · exact weight_le_of_isEmbedding_local hcod

end Engelking

end I3_5_2

section I3_5_D_embeddable

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.5.D.embeddable. If `Y` is a compact space and `f : X → Y` is an embedding, then the
closure of the image `f(X)` in `Y` is compact, and the map `x ↦ f x`, viewed as a map into that closure,
is a dense embedding. Thus the pair (closure of `f(X)`, the induced embedding) is a compactification of `X`.
Here `Y` is an arbitrary compact space, in its own universe `v`. -/
theorem isCompactSpace_closure_range_and_embedding_dense {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (hY : IsCompactSpace Y) (f : X → Y) (hf : IsEmbedding f) :
    IsCompactSpace (closure (range f)) ∧
      IsEmbedding (fun x => (⟨f x, subset_closure (mem_range_self x)⟩ : closure (range f))) ∧
      DenseRange (fun x => (⟨f x, subset_closure (mem_range_self x)⟩ : closure (range f))) := by
  -- Y is compact and Hausdorff; its closed subset `closure (range f)` is compact and Hausdorff.
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp hY
  have := hT2
  have := hC
  have hcl : IsCompact (closure (range f)) := isClosed_closure.isCompact
  refine ⟨isCompactSpace_iff.mpr ⟨inferInstance, isCompact_iff_compactSpace.mp hcl⟩,
    hf.codRestrict (closure (range f)) (fun x => subset_closure (mem_range_self x)), ?_⟩
  -- Density: the image of the map in `closure (range f)` is dense because its image in `Y` is `range f`.
  intro y
  rw [closure_subtype]
  have h : Subtype.val '' range (fun x => (⟨f x, subset_closure (mem_range_self x)⟩ : closure (range f)))
      = range f := by
    ext z
    constructor
    · rintro ⟨a, ⟨x, rfl⟩, rfl⟩
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨_, ⟨x, rfl⟩, rfl⟩
  rw [h]
  exact y.2

/-- Engelking 3.5.D.embeddable. Every space that embeds in a compact space has a compactification.
The compact space `Y` is arbitrary, in its own universe `v`. The conclusion is the existence of a
compactification in `X`'s universe, as in this file (see the S3_5 glossary). -/
theorem nonempty_compactification_of_embedding {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (hY : IsCompactSpace Y) (f : X → Y) (hf : IsEmbedding f) :
    Nonempty (Compactification X) := by
  -- The closure of `f(X)` lives in the universe `v` of `Y`, so it cannot be a compactification of `X`
  -- in universe `u` directly. Instead we use that `X` is Tychonoff: it embeds in the compact space `Y`,
  -- so it is T3.5 (its complete regularity is inherited from `Y`), and then its Stone-Čech compactification
  -- (in universe `u`) is a compactification of `X` in the required sense.
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp hY
  have := hT2
  have := hC
  have : T35Space Y := inferInstance
  have : T35Space X := hf.t35Space
  exact ⟨⟨StoneCech X, stoneCechUnit, isEmbedding_stoneCechUnit, denseRange_stoneCechUnit⟩⟩

end Engelking

end I3_5_D_embeddable

section I3_10_29

open Set Topology Filter
namespace Engelking

-- LOCAL DEF
/-- Engelking 3.10.29 (local definition, LOCAL DEF). The image of the natural numbers inside `βℝ`: the points
`c n` of the Čech–Stone compactification of `ℝ` for `n : ℕ`, where `c` is the embedding of `ℝ` and `n` is cast to `ℝ`. -/
noncomputable def natImageInBetaReal_local_3_10_29 (hR : IsTychonoff ℝ) :
    Set (betaCompactification ℝ hR).Y :=
  range (fun n : ℕ => (betaCompactification ℝ hR).c (n : ℝ))

-- LOCAL DEF
/-- Engelking 3.10.29 (local definition, LOCAL DEF). The remainder `βℕ ∖ ℕ`, viewed inside `βℝ` as the closure of
the image of `ℕ` minus that image. -/
noncomputable def natRemainderInBetaReal_local_3_10_29 (hR : IsTychonoff ℝ) :
    Set (betaCompactification ℝ hR).Y :=
  closure (natImageInBetaReal_local_3_10_29 hR) \ natImageInBetaReal_local_3_10_29 hR

-- LOCAL DEF
/-- Engelking 3.10.29 (local definition, LOCAL DEF). The space `X = βℝ ∖ (βℕ ∖ ℕ)`, with the subspace topology
from `βℝ`. -/
abbrev Example3_10_29Space (hR : IsTychonoff ℝ) : Type :=
  ↥(natRemainderInBetaReal_local_3_10_29 hR)ᶜ

/-! ## Private helpers

Here `βℝ` is Mathlib's `StoneCech ℝ` with unit map `stoneCechUnit`, and `βℕ` is `StoneCech ℕ`. The book's
results 3.6.4 and 3.6.8 are not needed: the disjointness of closures of disjoint closed sets of `ℝ` in `βℝ`
is proved directly by Urysohn's lemma and the universal property of `βℝ`. -/

/-- The set of natural numbers, as a subset of `ℝ`. -/
private def natSet : Set ℝ := range (fun n : ℕ => (n : ℝ))

private theorem natCast_mem_natSet (n : ℕ) : (n : ℝ) ∈ natSet := Set.mem_range_self n

private theorem natSet_closed : IsClosed natSet := by
  unfold natSet
  exact Nat.isClosedEmbedding_coe_real.isClosed_range

private theorem natSet_countable : natSet.Countable := by
  unfold natSet
  exact Set.countable_range _

/-- Urysohn's lemma in the form with values in the unit interval. -/
private theorem urysohn_unitInterval {Z : Type*} [TopologicalSpace Z] [NormalSpace Z]
    {s t : Set Z} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ φ : Z → unitInterval, Continuous φ ∧ (∀ z ∈ s, φ z = 0) ∧ (∀ z ∈ t, φ z = 1) := by
  obtain ⟨f, h0, h1, hI⟩ := exists_continuous_zero_one_of_isClosed hs ht hd
  exact ⟨fun z => ⟨f z, hI z⟩, f.continuous.subtype_mk _, fun z hz => Subtype.ext (h0 hz),
    fun z hz => Subtype.ext (h1 hz)⟩

/-- Disjoint closed sets of `ℝ` have disjoint closures in `βℝ`. -/
private theorem disjoint_closure_stoneCech {s t : Set ℝ} (hs : IsClosed s) (ht : IsClosed t)
    (hd : Disjoint s t) :
    Disjoint (closure (stoneCechUnit '' s)) (closure (stoneCechUnit '' t)) := by
  obtain ⟨φ, hφc, hφ0, hφ1⟩ := urysohn_unitInterval hs ht hd
  have hΦc : Continuous (stoneCechExtend hφc) := continuous_stoneCechExtend hφc
  have hΦu : ∀ r : ℝ, stoneCechExtend hφc (stoneCechUnit r) = φ r :=
    fun r => stoneCechExtend_stoneCechUnit hφc r
  have hcl0 : closure (stoneCechUnit '' s) ⊆ stoneCechExtend hφc ⁻¹' {0} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage hΦc)
    rintro _ ⟨r, hr, rfl⟩
    show stoneCechExtend hφc (stoneCechUnit r) ∈ ({0} : Set unitInterval)
    rw [hΦu r, Set.mem_singleton_iff]
    exact hφ0 r hr
  have hcl1 : closure (stoneCechUnit '' t) ⊆ stoneCechExtend hφc ⁻¹' {1} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage hΦc)
    rintro _ ⟨r, hr, rfl⟩
    show stoneCechExtend hφc (stoneCechUnit r) ∈ ({1} : Set unitInterval)
    rw [hΦu r, Set.mem_singleton_iff]
    exact hφ1 r hr
  refine Set.disjoint_left.2 fun p hp hq => ?_
  have h0 : stoneCechExtend hφc p = 0 := hcl0 hp
  have h1 : stoneCechExtend hφc p = 1 := hcl1 hq
  exact zero_ne_one (h0.symm.trans h1)

/-- The Čech–Stone unit map of `ℝ` is injective (Mathlib). -/
private theorem cR_injective : Function.Injective (stoneCechUnit : ℝ → StoneCech ℝ) :=
  injective_stoneCechUnit_of_t35Space

/-- The image of `ℕ` in `βℝ` is `c '' natSet`. -/
private theorem range_eq_image :
    range (fun n : ℕ => (stoneCechUnit (n : ℝ) : StoneCech ℝ)) = stoneCechUnit '' natSet := by
  unfold natSet
  exact Set.range_comp stoneCechUnit (fun n : ℕ => (n : ℝ))

private theorem natImage_eq (hR : IsTychonoff ℝ) :
    natImageInBetaReal_local_3_10_29 hR = stoneCechUnit '' natSet :=
  range_eq_image

private theorem remainder_eq (hR : IsTychonoff ℝ) :
    natRemainderInBetaReal_local_3_10_29 hR =
      closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet) := by
  unfold natRemainderInBetaReal_local_3_10_29
  rw [natImage_eq]
  rfl

/-- The points `c t` for `t : ℝ` lie outside the remainder `R`. -/
private theorem cR_mem_compl (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet)) (t : ℝ) :
    stoneCechUnit t ∈ Rᶜ := by
  intro hmem
  rw [hR] at hmem
  obtain ⟨hcl, hnot⟩ := hmem
  by_cases ht : t ∈ natSet
  · exact hnot ⟨t, ht, rfl⟩
  · have hd := disjoint_closure_stoneCech (s := {t}) isClosed_singleton natSet_closed
      (Set.disjoint_singleton_left.2 ht)
    exact Set.disjoint_left.1 hd (subset_closure (Set.mem_image_of_mem _ (Set.mem_singleton t))) hcl

/-- The copy of `ℕ` is closed in `βℝ ∖ R`. -/
private theorem closed_M (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet)) :
    IsClosed {x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} := by
  subst hR
  have hset : {x : ↥(closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet))ᶜ |
      (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} =
      Subtype.val ⁻¹' closure (stoneCechUnit '' natSet) := by
    ext x
    constructor
    · intro hx
      exact subset_closure hx
    · intro hx
      by_contra hn
      exact x.2 ⟨hx, hn⟩
  rw [hset]
  exact isClosed_closure.preimage continuous_subtypeVal

private theorem nat_eq_of_mem_ball (m n : ℕ) (h : (m : ℝ) ∈ Metric.ball (n : ℝ) (1 / 2)) : m = n := by
  rw [Metric.mem_ball, Real.dist_eq] at h
  rcases lt_trichotomy m n with hlt | heq | hgt
  · have hle : (m : ℝ) + 1 ≤ n := by exact_mod_cast hlt
    have := (abs_sub_lt_iff.1 h).2
    linarith
  · exact heq
  · have hle : (n : ℝ) + 1 ≤ m := by exact_mod_cast hgt
    have := (abs_sub_lt_iff.1 h).1
    linarith

/-- The copy of `ℕ` is discrete as a subspace of `βℝ ∖ R`. -/
private theorem discrete_M (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet)) :
    DiscreteTopology ↥{x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} := by
  subst hR
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨x, hx⟩
  obtain ⟨s0, hs0, hcs0⟩ := hx
  obtain ⟨n0, rfl⟩ := hs0
  have hopen : IsOpen (Metric.ball ((n0 : ℕ) : ℝ) (1 / 2)) := Metric.isOpen_ball
  obtain ⟨W, hWo, hWV⟩ :=
    (isInducing_stoneCechUnit : Topology.IsInducing (stoneCechUnit : ℝ → StoneCech ℝ)).isOpen_iff.1 hopen
  have hcW : stoneCechUnit ((n0 : ℕ) : ℝ) ∈ W := by
    have : ((n0 : ℕ) : ℝ) ∈ stoneCechUnit ⁻¹' W := by
      rw [hWV]
      exact Metric.mem_ball_self (by norm_num)
    exact this
  rw [isOpen_induced_iff]
  refine ⟨Subtype.val ⁻¹' W, hWo.preimage continuous_subtypeVal, ?_⟩
  ext ⟨y, hy⟩
  constructor
  · intro hyW
    obtain ⟨s, hs, hsy⟩ := hy
    obtain ⟨m, rfl⟩ := hs
    have hmW : ((m : ℕ) : ℝ) ∈ stoneCechUnit ⁻¹' W := by
      show stoneCechUnit ((m : ℕ) : ℝ) ∈ W
      rw [hsy]
      exact hyW
    rw [hWV] at hmW
    have hmn : m = n0 := nat_eq_of_mem_ball m n0 hmW
    rw [hmn] at hsy
    exact Subtype.ext (Subtype.ext (hsy.symm.trans hcs0))
  · intro h
    have hyx : y = x := congrArg Subtype.val h
    show (y : StoneCech ℝ) ∈ W
    rw [hyx, ← hcs0]
    exact hcW

/-- The copy of `ℕ` has cardinality `ℵ₀`. -/
private theorem card_M (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet)) :
    Cardinal.mk ↥{x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} = Cardinal.aleph0 := by
  have hmem : ∀ n : ℕ, stoneCechUnit (n : ℝ) ∈ Rᶜ := fun n => cR_mem_compl R hR (n : ℝ)
  let F : ℕ → ↥{x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} :=
    fun n => ⟨⟨stoneCechUnit (n : ℝ), hmem n⟩, Set.mem_image_of_mem _ (natCast_mem_natSet n)⟩
  have hinj : Function.Injective F := by
    intro n m h
    have h' : stoneCechUnit (n : ℝ) = stoneCechUnit (m : ℝ) :=
      congrArg (fun z => (z.1.1 : StoneCech ℝ)) h
    exact Nat.cast_injective (cR_injective h')
  have hsurj : Function.Surjective F := by
    rintro ⟨⟨z, hzR⟩, hz⟩
    obtain ⟨s, hs, hsz⟩ := hz
    obtain ⟨n, rfl⟩ := hs
    exact ⟨n, Subtype.ext (Subtype.ext hsz)⟩
  calc Cardinal.mk ↥{x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet}
      = Cardinal.mk ℕ := (Cardinal.mk_congr (Equiv.ofBijective F ⟨hinj, hsurj⟩)).symm
    _ = Cardinal.aleph0 := Cardinal.mk_nat

/-- Pseudocompactness of `βℝ ∖ R`, where `R = βℕ ∖ ℕ`: the argument of the book, with the sequence chosen by
hand and the accumulation point supplied by compactness of `βℝ`. -/
private theorem pseudo_core (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet))
    (f : ↥Rᶜ → ℝ) (hf : Continuous f) : IsBoundedFunction f := by
  by_contra hunb
  have hXmem : ∀ t : ℝ, stoneCechUnit t ∈ Rᶜ := fun t => cR_mem_compl R hR t
  -- For each `i`, some point of `ℝ ∖ ℕ` has `|f| > i`.
  have hstep : ∀ i : ℕ, ∃ s : ℝ, s ∉ natSet ∧ (i : ℝ) < |f ⟨stoneCechUnit s, hXmem s⟩| := by
    intro i
    have hex : ∃ y : ↥Rᶜ, (i : ℝ) < |f y| := by
      by_contra h
      apply hunb
      refine ⟨-(i : ℝ), i, ?_⟩
      rintro _ ⟨y, rfl⟩
      have hy : |f y| ≤ i := not_lt.1 (fun hlt => h ⟨y, hlt⟩)
      exact ⟨(abs_le.1 hy).1, (abs_le.1 hy).2⟩
    obtain ⟨y, hy⟩ := hex
    have hUo : IsOpen {z : ↥Rᶜ | (i : ℝ) < |f z|} :=
      isOpen_lt continuous_const (continuous_abs.comp hf)
    obtain ⟨W, hWo, hW⟩ := isOpen_induced_iff.1 hUo
    have hyW : (y : StoneCech ℝ) ∈ W := by
      have : y ∈ Subtype.val ⁻¹' W := by
        rw [hW]
        exact hy
      exact this
    obtain ⟨s0, hs0⟩ := denseRange_stoneCechUnit.exists_mem_open hWo ⟨_, hyW⟩
    obtain ⟨s, hsV, hsN⟩ := (natSet_countable.dense_compl ℝ).inter_open_nonempty
      (stoneCechUnit ⁻¹' W) (hWo.preimage continuous_stoneCechUnit) ⟨s0, hs0⟩
    refine ⟨s, hsN, ?_⟩
    have hz : (⟨stoneCechUnit s, hXmem s⟩ : ↥Rᶜ) ∈ Subtype.val ⁻¹' W := hsV
    rw [hW] at hz
    exact hz
  choose τ hτN hτf using hstep
  -- Points of `A = {c (τ i)}` have no accumulation point in `X`.
  have hL1 : ∀ z : ↥Rᶜ, ¬ AccPt (z : StoneCech ℝ) (𝓟 (stoneCechUnit '' range τ)) := by
    intro z hacc
    obtain ⟨W, hWo, hzW, hWb⟩ : ∃ W : Set (StoneCech ℝ), IsOpen W ∧ (z : StoneCech ℝ) ∈ W ∧
        ∀ w : ↥Rᶜ, (w : StoneCech ℝ) ∈ W → |f w| < |f z| + 1 := by
      have hball : Metric.ball (f z) 1 ∈ 𝓝 (f z) := Metric.ball_mem_nhds _ one_pos
      have hpre : f ⁻¹' Metric.ball (f z) 1 ∈ 𝓝 z :=
        (hf.continuousAt : ContinuousAt f z).preimage_mem_nhds hball
      obtain ⟨V, hVsub, hVo, hzV⟩ := mem_nhds_iff.1 hpre
      obtain ⟨W, hWo, hW⟩ := isOpen_induced_iff.1 hVo
      refine ⟨W, hWo, ?_, ?_⟩
      · have : z ∈ Subtype.val ⁻¹' W := by
          rw [hW]
          exact hzV
        exact this
      · intro w hw
        have hwV : w ∈ V := by
          have : w ∈ Subtype.val ⁻¹' W := hw
          rw [hW] at this
          exact this
        have hdist := hVsub hwV
        rw [Set.mem_preimage, Metric.mem_ball, Real.dist_eq] at hdist
        have htri := abs_sub_abs_le_abs_sub (f w) (f z)
        linarith
    set N0 : ℕ := ⌈|f z| + 1⌉₊ with hN0
    set G : Set (StoneCech ℝ) :=
      ((fun i : ℕ => stoneCechUnit (τ i)) '' Set.Iio N0) \ {(z : StoneCech ℝ)} with hG
    have hGfin : G.Finite := ((Set.finite_Iio N0).image _).subset Set.sdiff_subset
    have hWG : IsOpen (W ∩ Gᶜ) := hWo.inter hGfin.isClosed.isOpen_compl
    have hzWG : (z : StoneCech ℝ) ∈ W ∩ Gᶜ := ⟨hzW, fun hz => hz.2 (Set.mem_singleton _)⟩
    obtain ⟨y, ⟨hyU, hyA⟩, hyne⟩ := (accPt_iff_nhds.1 hacc) (W ∩ Gᶜ) (hWG.mem_nhds hzWG)
    obtain ⟨t, ⟨i, rfl⟩, rfl⟩ := hyA
    have hiN : (i : ℝ) < |f z| + 1 := by
      have h1 := hτf i
      have h2 := hWb ⟨stoneCechUnit (τ i), hXmem (τ i)⟩ hyU.1
      linarith
    have hiN' : i < N0 := Nat.lt_ceil.2 hiN
    have himg : stoneCechUnit (τ i) ∈ (fun i : ℕ => stoneCechUnit (τ i)) '' Set.Iio N0 :=
      Set.mem_image_of_mem _ (Set.mem_Iio.2 hiN')
    exact hyU.2 ⟨himg, fun h => hyne (Set.mem_singleton_iff.1 h)⟩
  -- The set `T = range τ` is closed in `ℝ`.
  have hTclosed : IsClosed (range τ) := by
    apply isClosed_of_closure_subset
    intro t ht
    have hcl : stoneCechUnit t ∈ closure (stoneCechUnit '' range τ) :=
      map_mem_closure continuous_stoneCechUnit ht (Set.mapsTo_image _ _)
    have hmemA : stoneCechUnit t ∈ stoneCechUnit '' range τ := by
      by_contra hnot
      have hder : stoneCechUnit t ∈ derivedSet (stoneCechUnit '' range τ) := by
        rw [closure_eq_self_union_derivedSet] at hcl
        rcases hcl with h | h
        · exact absurd h hnot
        · exact h
      exact hL1 ⟨stoneCechUnit t, hXmem t⟩ (mem_derivedSet.1 hder)
    obtain ⟨s, hs, hst⟩ := hmemA
    have hst' : s = t := cR_injective hst
    rw [← hst']
    exact hs
  have hTN : Disjoint (range τ) natSet := by
    refine Set.disjoint_left.2 ?_
    rintro _ ⟨i, rfl⟩ hn
    exact hτN i hn
  have hdis : Disjoint (closure (stoneCechUnit '' range τ)) (closure (stoneCechUnit '' natSet)) :=
    disjoint_closure_stoneCech hTclosed natSet_closed hTN
  have hRsub : R ⊆ closure (stoneCechUnit '' natSet) := by
    rw [hR]
    exact Set.sdiff_subset
  have hdisR : Disjoint (closure (stoneCechUnit '' range τ)) R :=
    Set.disjoint_left.2 fun p hpA hpR => Set.disjoint_left.1 hdis hpA (hRsub hpR)
  -- The set `A` is infinite.
  have hAinf : (stoneCechUnit '' range τ).Infinite := by
    intro hfin
    have hpre : (Subtype.val ⁻¹' (stoneCechUnit '' range τ) : Set ↥Rᶜ).Finite :=
      Set.Finite.preimage (Subtype.val_injective.injOn) hfin
    obtain ⟨M, hM⟩ := (hpre.image (fun z : ↥Rᶜ => |f z|)).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have hmem : (⟨stoneCechUnit (τ n), hXmem (τ n)⟩ : ↥Rᶜ) ∈
        Subtype.val ⁻¹' (stoneCechUnit '' range τ) :=
      Set.mem_image_of_mem _ (Set.mem_range_self n)
    have hle := hM (Set.mem_image_of_mem (fun z : ↥Rᶜ => |f z|) hmem)
    linarith [hτf n]
  -- Compactness of `βℝ` gives an accumulation point of `A`, which must lie in `R`: a contradiction.
  obtain ⟨p, -, hp⟩ :=
    Set.Infinite.exists_accPt_of_subset_isCompact hAinf isCompact_univ (Set.subset_univ _)
  have hpcl : p ∈ closure (stoneCechUnit '' range τ) := by
    rw [closure_eq_self_union_derivedSet]
    exact Or.inr (mem_derivedSet.2 hp)
  have hpR : p ∉ R := fun h => Set.disjoint_left.1 hdisR hpcl h
  exact hL1 ⟨p, hpR⟩ hp

/-- The embedding `βℕ → βℝ` extending `n ↦ c n`. -/
private noncomputable def natToBetaReal : StoneCech ℕ → StoneCech ℝ :=
  stoneCechExtend (show Continuous (fun n : ℕ => stoneCechUnit (n : ℝ)) from
    continuous_stoneCechUnit.comp _root_.continuous_of_discreteTopology)

private theorem natToBetaReal_stoneCechUnit (n : ℕ) :
    natToBetaReal (stoneCechUnit n) = stoneCechUnit (n : ℝ) :=
  stoneCechExtend_stoneCechUnit _ n

/-- The extension `natToBetaReal` is injective. -/
private theorem natToBetaReal_injective : Function.Injective natToBetaReal := by
  intro p q hpq
  by_contra hne
  obtain ⟨φ, hφc, hφp, hφq⟩ := urysohn_unitInterval (isClosed_singleton (x := p))
    (isClosed_singleton (x := q)) (Set.disjoint_singleton.2 hne)
  have hfc : Continuous (fun n : ℕ => ((φ (stoneCechUnit n) : unitInterval) : ℝ)) :=
    continuous_subtypeVal.comp (hφc.comp continuous_stoneCechUnit)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension Nat.isClosedEmbedding_coe_real ⟨_, hfc⟩
  have hgn : ∀ n : ℕ, g (n : ℝ) = ((φ (stoneCechUnit n) : unitInterval) : ℝ) :=
    fun n => DFunLike.congr_fun hg n
  let ψ : ℝ → unitInterval := fun r => Set.projIcc (0 : ℝ) 1 zero_le_one (g r)
  have hψc : Continuous ψ := continuous_projIcc.comp g.continuous
  have hψn : ∀ n : ℕ, ψ (n : ℝ) = φ (stoneCechUnit n) := by
    intro n
    have hmemn : g (n : ℝ) ∈ Set.Icc (0 : ℝ) 1 := by
      rw [hgn n]
      exact (φ (stoneCechUnit n)).2
    apply Subtype.ext
    show (Set.projIcc (0 : ℝ) 1 zero_le_one (g n) : ℝ) = _
    rw [Set.projIcc_of_mem zero_le_one hmemn]
    exact hgn n
  have hcomm : stoneCechExtend hψc ∘ natToBetaReal = φ := by
    refine stoneCech_hom_ext ((continuous_stoneCechExtend hψc).comp (continuous_stoneCechExtend _))
      hφc ?_
    funext n
    show stoneCechExtend hψc (natToBetaReal (stoneCechUnit n)) = φ (stoneCechUnit n)
    rw [natToBetaReal_stoneCechUnit, stoneCechExtend_stoneCechUnit, hψn]
  have e1 : stoneCechExtend hψc (natToBetaReal p) = φ p := congrFun hcomm p
  have e2 : stoneCechExtend hψc (natToBetaReal q) = φ q := congrFun hcomm q
  have h0 : φ p = 0 := hφp p (Set.mem_singleton p)
  have h1 : φ q = 1 := hφq q (Set.mem_singleton q)
  exact zero_ne_one (h0.symm.trans (e1.symm.trans
    ((congrArg (stoneCechExtend hψc) hpq).trans (e2.trans h1))))

/-- Engelking 3.10.29 (subspace claim, by Corollary 3.6.8). The Čech–Stone compactification `βℕ` is a subspace of
`βℝ`: there is an embedding of `βℕ` into `βℝ` which restricts to the inclusion of `ℕ` into `ℝ`. -/
theorem betaNat_embeds_in_betaReal_3_10_29 (hN : IsTychonoff ℕ) (hR : IsTychonoff ℝ) :
    ∃ e : (betaCompactification ℕ hN).Y → (betaCompactification ℝ hR).Y,
      IsEmbedding e ∧
      ∀ n : ℕ, e ((betaCompactification ℕ hN).c n) = (betaCompactification ℝ hR).c (n : ℝ) := by
  refine ⟨natToBetaReal, ?_, fun n => natToBetaReal_stoneCechUnit n⟩
  exact ((continuous_stoneCechExtend _).isClosedEmbedding natToBetaReal_injective).isEmbedding

/-- Engelking 3.10.29. In `X = βℝ ∖ (βℕ ∖ ℕ)`, the copy of `ℕ` (the points coming from `ℕ` inside `βℝ`) is a
closed subset. -/
theorem isClosed_natImage_in_example3_10_29 (hR : IsTychonoff ℝ) :
    IsClosed {x : Example3_10_29Space hR |
      (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} := by
  rw [natImage_eq hR]
  exact closed_M _ (remainder_eq hR)

/-- Engelking 3.10.29. In `X = βℝ ∖ (βℕ ∖ ℕ)`, the copy of `ℕ` is a discrete subspace. -/
theorem discreteTopology_natImage_in_example3_10_29 (hR : IsTychonoff ℝ) :
    DiscreteTopology ↥{x : Example3_10_29Space hR |
      (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} := by
  rw [natImage_eq hR]
  exact discrete_M _ (remainder_eq hR)

/-- Engelking 3.10.29. In `X = βℝ ∖ (βℕ ∖ ℕ)`, the copy of `ℕ` has cardinality `ℵ₀`, so the discrete
space it carries is the countably infinite discrete space `D(ℵ₀)`. -/
theorem card_natImage_in_example3_10_29 (hR : IsTychonoff ℝ) :
    Cardinal.mk ↥{x : Example3_10_29Space hR |
      (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} = Cardinal.aleph0 := by
  rw [natImage_eq hR]
  exact card_M _ (remainder_eq hR)

/-- Engelking 3.10.29. The space `X = βℝ ∖ (βℕ ∖ ℕ)` is pseudocompact. -/
theorem isPseudocompactSpace_example3_10_29 (hR : IsTychonoff ℝ) :
    IsPseudocompactSpace (Example3_10_29Space hR) := by
  refine ⟨?_, fun f hf => pseudo_core _ (remainder_eq hR) f hf⟩
  exact isTychonoff_iff_t35Space.2 inferInstance

end Engelking

end I3_10_29
