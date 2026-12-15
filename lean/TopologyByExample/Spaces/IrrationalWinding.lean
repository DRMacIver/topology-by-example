/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The irrational winding line

Give `ℝ` the topology induced by `t ↦ (t, √2 t)` into the torus `AddCircle 1 × AddCircle 1`.

* The map is an additive homomorphism, so translations are homeomorphisms and the space is
  homogeneous. The topology is coarser than the usual one, so straight segments are injective
  paths and the space is arc connected.
* Near `0` let `ℓ` lift a point of the circle to `[-1/2, 1/2)`, continuous away from `-1/2`. On
  the neighbourhood `U` of `0` where both coordinates lift into `(-1/4, 1/4)`, the continuous map
  `ℓ (√2 t) - √2 ℓ t` takes values in the countable set `√2 ℤ - ℤ`, so it vanishes on any
  connected neighbourhood `V ⊆ U` of `0`, which forces `V ⊆ (-1/4, 1/4)`. But irrational
  rotation is dense, so `V` contains a nonzero integer. Hence the space is not locally connected.

The declarations are in the namespace `TopologyByExample.IrrationalWinding`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.IrrationalWinding

local instance : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩

/-- The circle `ℝ / ℤ`. -/
abbrev Circ : Type := AddCircle (1 : ℝ)

/-- The winding map into the torus. -/
def F (t : ℝ) : Circ × Circ := ((t : Circ), ((√2 * t : ℝ) : Circ))

theorem continuous_F : Continuous F :=
  (AddCircle.continuous_mk' 1).prodMk
    ((AddCircle.continuous_mk' 1).comp (continuous_const.mul continuous_id))

theorem F_add (s t : ℝ) : F (s + t) = F s + F t := by
  simp [F, mul_add]

/-- The real line with the topology induced by the winding map. -/
def Wind : Type := ℝ

/-- The identity from `ℝ`. -/
def ofR : ℝ → Wind := id

/-- The identity to `ℝ`. -/
def toR : Wind → ℝ := id

instance : TopologicalSpace Wind := TopologicalSpace.induced (F ∘ toR) inferInstance

theorem continuous_F_toR : Continuous (F ∘ toR) := continuous_induced_dom

theorem continuous_ofR : Continuous ofR := continuous_induced_rng.2 continuous_F

/-- Translation by `s`. -/
def translate (s : ℝ) : Wind ≃ₜ Wind where
  toFun t := ofR (toR t + s)
  invFun t := ofR (toR t - s)
  left_inv t := add_sub_cancel_right (toR t) s
  right_inv t := sub_add_cancel (toR t) s
  continuous_toFun := continuous_induced_rng.2 <| by
    have : ((F ∘ toR) ∘ fun t ↦ ofR (toR t + s)) = fun t ↦ (F ∘ toR) t + F s :=
      funext fun t ↦ F_add _ _
    rw [this]
    exact continuous_F_toR.add continuous_const
  continuous_invFun := continuous_induced_rng.2 <| by
    have : ((F ∘ toR) ∘ fun t ↦ ofR (toR t - s)) = fun t ↦ (F ∘ toR) t + F (-s) :=
      funext fun t ↦ F_add _ _
    rw [this]
    exact continuous_F_toR.add continuous_const

instance : HomogeneousSpace Wind :=
  ⟨fun x y ↦ ⟨translate (toR y - toR x), by
    change toR x + (toR y - toR x) = toR y
    ring⟩⟩

instance : InjectivelyPathConnectedSpace Wind := by
  refine ⟨fun x y hxy ↦ ?_⟩
  refine ⟨⟨⟨fun t ↦ ofR (toR x + (t : ℝ) * (toR y - toR x)),
    continuous_ofR.comp (by fun_prop)⟩, ?_, ?_⟩, ?_⟩
  · change toR x + ((0 : unitInterval) : ℝ) * (toR y - toR x) = toR x
    rw [Set.Icc.coe_zero, zero_mul, add_zero]
  · change toR x + ((1 : unitInterval) : ℝ) * (toR y - toR x) = toR y
    rw [Set.Icc.coe_one, one_mul, add_sub_cancel]
  intro s t hst
  have hd : toR y - toR x ≠ 0 := sub_ne_zero.2 fun h ↦ hxy h.symm
  have h1 : toR x + (s : ℝ) * (toR y - toR x) = toR x + t * (toR y - toR x) := hst
  exact Subtype.ext (mul_right_cancel₀ hd (add_left_cancel h1))

/-- The lift of the circle to `[-1/2, 1/2)`. -/
def ℓ (a : Circ) : ℝ := (AddCircle.equivIco 1 (-(1 / 2)) a : ℝ)

theorem continuousOn_ℓ : ContinuousOn ℓ {((-(1 / 2) : ℝ) : Circ)}ᶜ := fun _ hx ↦
  (continuous_subtypeVal.continuousAt.comp
    (AddCircle.continuousAt_equivIco 1 (-(1 / 2)) hx)).continuousWithinAt

theorem coe_ℓ (a : Circ) : ((ℓ a : ℝ) : Circ) = a := AddCircle.coe_equivIco

theorem ℓ_coe {x : ℝ} (hx : x ∈ Ico (-(1 / 2)) (1 / 2)) : ℓ x = x := by
  have hx' : x ∈ Ico (-(1 / 2)) (-(1 / 2) + 1) := by
    constructor <;> linarith [hx.1, hx.2]
  simp [ℓ, AddCircle.equivIco_coe_eq hx']

theorem ℓ_zero : ℓ 0 = 0 := by
  have := ℓ_coe (x := 0) ⟨by norm_num, by norm_num⟩
  simpa using this

theorem exists_int_of_coe_eq {x y : ℝ} (h : (x : Circ) = y) : ∃ n : ℤ, x - y = n := by
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ)) (x := x - y)).1
    (by rw [AddCircle.coe_sub, h, sub_self])
  exact ⟨n, by rw [← hn]; simp⟩

theorem ℓ_coe_sub (x : ℝ) : ∃ n : ℤ, ℓ x = x - n := by
  obtain ⟨n, hn⟩ := exists_int_of_coe_eq (coe_ℓ (x : Circ)).symm
  exact ⟨n, by linarith⟩

/-- The open set of the circle where the lift lies in `(-1/4, 1/4)`. -/
def O : Set Circ := {((-(1 / 2) : ℝ) : Circ)}ᶜ ∩ ℓ ⁻¹' Ioo (-(1 / 4)) (1 / 4)

theorem isOpen_O : IsOpen O :=
  continuousOn_ℓ.isOpen_inter_preimage isOpen_compl_singleton isOpen_Ioo

/-- The neighbourhood of `0` in the winding line. -/
def U : Set Wind := (F ∘ toR) ⁻¹' (O ×ˢ O)

theorem zero_mem_O : (0 : Circ) ∈ O := by
  refine ⟨fun h ↦ ?_, by simp [ℓ_zero]⟩
  have := congrArg ℓ h
  rw [ℓ_zero, ℓ_coe ⟨le_rfl, by norm_num⟩] at this
  norm_num at this

/-- A preconnected countable set of reals containing `a` is `{a}`. -/
theorem eq_of_isPreconnected_countable {s : Set ℝ} (hs : IsPreconnected s) (hc : s.Countable)
    {a b : ℝ} (ha : a ∈ s) (hb : b ∈ s) : b = a := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have := (hc.mono (hs.Icc_subset hb ha))
    have h' := Cardinal.mk_Icc_real h
    rw [← Cardinal.le_aleph0_iff_set_countable] at this
    exact absurd (h' ▸ this) (not_le.2 Cardinal.aleph0_lt_continuum)
  · have := (hc.mono (hs.Icc_subset ha hb))
    have h' := Cardinal.mk_Icc_real h
    rw [← Cardinal.le_aleph0_iff_set_countable] at this
    exact absurd (h' ▸ this) (not_le.2 Cardinal.aleph0_lt_continuum)

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Wind := by
  intro hlc
  have hU : IsOpen U := (isOpen_O.prod isOpen_O).preimage continuous_F_toR
  have h0 : ofR 0 ∈ U := by
    change ((0 : ℝ) : Circ) ∈ O ∧ ((√2 * 0 : ℝ) : Circ) ∈ O
    simpa using zero_mem_O
  obtain ⟨V, ⟨hVo, h0V, hVc⟩, hVU⟩ :=
    (LocallyConnectedSpace.open_connected_basis (ofR 0)).mem_iff.1 (hU.mem_nhds h0)
  let g : Wind → ℝ := fun t ↦ ℓ ((√2 * toR t : ℝ) : Circ) - √2 * ℓ (toR t : Circ)
  have hg : ContinuousOn g U := by
    have h1 : ContinuousOn (fun t : Wind ↦ ℓ (toR t : Circ)) U :=
      continuousOn_ℓ.comp (continuous_fst.comp continuous_F_toR).continuousOn
        fun t ht ↦ ht.1.1
    have h2 : ContinuousOn (fun t : Wind ↦ ℓ ((√2 * toR t : ℝ) : Circ)) U :=
      continuousOn_ℓ.comp (continuous_snd.comp continuous_F_toR).continuousOn
        fun t ht ↦ ht.2.1
    exact h2.sub (continuousOn_const.mul h1)
  have hrange : g '' V ⊆ range fun p : ℤ × ℤ ↦ √2 * p.1 - p.2 := by
    rintro _ ⟨t, -, rfl⟩
    obtain ⟨k, hk⟩ := ℓ_coe_sub (toR t)
    obtain ⟨m, hm⟩ := ℓ_coe_sub (√2 * toR t)
    exact ⟨(k, m), by simp only [g, hk, hm]; ring⟩
  have hzero : ∀ t ∈ V, g t = 0 := fun t ht ↦ by
    have := eq_of_isPreconnected_countable (hVc.isPreconnected.image g (hg.mono hVU))
      ((countable_range _).mono hrange) (mem_image_of_mem g h0V) (mem_image_of_mem g ht)
    simpa [g, ofR, toR, ℓ_zero] using this
  -- points of `V` lie in `(-1/4, 1/4)`
  have hsmall : ∀ t ∈ V, ℓ (toR t : Circ) = toR t := fun t ht ↦ by
    obtain ⟨k, hk⟩ := ℓ_coe_sub (toR t)
    obtain ⟨m, hm⟩ := ℓ_coe_sub (√2 * toR t)
    have h := hzero t ht
    simp only [g, hk, hm] at h
    have hk0 : k = 0 := by
      by_contra hk0
      refine irrational_sqrt_two.ne_rational m k ?_
      field_simp
      linarith
    simp [hk, hk0]
  -- density of irrational rotation
  obtain ⟨W, hW, hVW⟩ := isOpen_induced_iff.1 hVo
  let N : Set Circ := (fun a ↦ ((0 : Circ), a)) ⁻¹' W
  have hN : IsOpen N := hW.preimage (continuous_const.prodMk continuous_id)
  have h0N : (0 : Circ) ∈ N := by
    have : ofR 0 ∈ (F ∘ toR) ⁻¹' W := hVW ▸ h0V
    have hF0 : F 0 = ((0 : Circ), (0 : Circ)) := by simp [F]
    change F 0 ∈ W at this
    rwa [hF0] at this
  obtain ⟨x, hx, hx0⟩ : ∃ x : ℝ, (x : Circ) ∈ N ∧ (x : Circ) ≠ 0 := by
    have hpre : IsOpen (((↑) : ℝ → Circ) ⁻¹' N) := hN.preimage (AddCircle.continuous_mk' 1)
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hpre 0 (by simpa using h0N)
    refine ⟨min (δ / 2) (1 / 4), hball ?_, fun h ↦ ?_⟩
    · rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
      exact (min_le_left _ _).trans_lt (half_lt_self hδ)
    · have := congrArg ℓ h
      rw [ℓ_zero, ℓ_coe ⟨by linarith [(by positivity : 0 < min (δ / 2) (1 / 4))],
        (min_le_right _ _).trans_lt (by norm_num)⟩] at this
      exact (by positivity : (0 : ℝ) < min (δ / 2) (1 / 4)).ne' this
  have hd : DenseRange (· • ((√2 : ℝ) : Circ) : ℤ → Circ) :=
    AddCircle.denseRange_zsmul_coe_iff.2 (by simpa using irrational_sqrt_two)
  obtain ⟨k, hk⟩ := hd.exists_mem_open (hN.inter isOpen_compl_singleton) ⟨x, hx, hx0⟩
  have hkV : ofR (k : ℝ) ∈ V := by
    rw [← hVW]
    change F k ∈ W
    have h1 : ((k : ℝ) : Circ) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨k, by simp⟩
    have h2 : ((√2 * k : ℝ) : Circ) = k • ((√2 : ℝ) : Circ) := by
      rw [← AddCircle.coe_zsmul, zsmul_eq_mul, mul_comm]
    have hF : F k = ((0 : Circ), k • ((√2 : ℝ) : Circ)) := by
      simp only [F, h1, h2]
    rw [hF]
    exact hk.1
  have := hsmall _ hkV
  have hk0 : (k : ℝ) = 0 := by
    have h1 : ((k : ℝ) : Circ) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨k, by simp⟩
    change ℓ ((k : ℝ) : Circ) = k at this
    rw [h1, ℓ_zero] at this
    exact this.symm
  refine hk.2 ?_
  have : k = 0 := by exact_mod_cast hk0
  simp [this]

theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace Wind
    := fun _ ↦
  not_locallyConnectedSpace inferInstance

end TopologyByExample.IrrationalWinding
