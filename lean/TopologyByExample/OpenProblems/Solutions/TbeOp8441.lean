/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Spaces.SorgenfreyPlane
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

/-!
# A realcompact space with a dispersion point that is not paracompact (TBE-OP-8441)

There is a realcompact space with a dispersion point that is not paracompact.

The witness is the Knaster–Kuratowski bouquet over the Sorgenfrey plane `D = ℝₗ × ℝₗ`: a copy of
the Knaster–Kuratowski fan is attached at each point of `D` and all the apexes are identified.

* `D` is totally disconnected, so the common apex is a dispersion point.
* `D` is not normal and embeds as a closed subspace, so the bouquet is not normal; being
  Hausdorff, it is not paracompact.
* Let `g : D → ℝ × ℝ` be the bounded continuous injection `(x, y) ↦ (arctan x, arctan y)`.
  Sending the point `z` of the fan over `d` to `(|z - apex| • g d, z)` is a continuous injection
  of the bouquet into a metric space of cardinality `𝔠`. So the bouquet is submetrizable and has
  at most `𝔠` points; being completely regular, it is realcompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8441

namespace SorgenfreyBouquet

open KnasterDowkerBouquet

/-- The Sorgenfrey plane. -/
abbrev D : Type := ℝₗ × ℝₗ

/-- The bouquet. -/
abbrev B : Type := KnasterDowkerBouquet D

/-- A bounded continuous injection of the Sorgenfrey plane into the plane. -/
def g (d : D) : ℝ × ℝ :=
  (Real.arctan (SorgenfreyLine.toReal d.1), Real.arctan (SorgenfreyLine.toReal d.2))

theorem continuous_g : Continuous g :=
  (Real.continuous_arctan.comp (SorgenfreyLine.continuous_toReal.comp continuous_fst)).prodMk
    (Real.continuous_arctan.comp (SorgenfreyLine.continuous_toReal.comp continuous_snd))

theorem g_injective : Function.Injective g := by
  intro a b h
  simp only [g, Prod.mk.injEq] at h
  exact Prod.ext (SorgenfreyLine.toReal.injective (Real.arctan_injective h.1))
    (SorgenfreyLine.toReal.injective (Real.arctan_injective h.2))

theorem norm_g_le (d : D) : ‖g d‖ ≤ 2 := by
  have h1 := Real.arctan_lt_pi_div_two (SorgenfreyLine.toReal d.1)
  have h2 := Real.neg_pi_div_two_lt_arctan (SorgenfreyLine.toReal d.1)
  have h3 := Real.arctan_lt_pi_div_two (SorgenfreyLine.toReal d.2)
  have h4 := Real.neg_pi_div_two_lt_arctan (SorgenfreyLine.toReal d.2)
  have hpi := Real.pi_le_four
  rw [Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs, abs_le, abs_le]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> simp only [g] <;> linarith

/-- The continuous injection of the bouquet into a metric space. -/
def F : B → (ℝ × ℝ) × K
  | apex => (0, kApex)
  | base d => (d0 • g d, kBase)
  | petal d z => (dist z.val kApex • g d, z.val)

theorem F_injective : Function.Injective F := by
  intro x y h
  cases x with
  | apex =>
    cases y with
    | apex => rfl
    | base d => exact (kBase_ne_kApex (congrArg Prod.snd h).symm).elim
    | petal d z => exact (z.property.1 (congrArg Prod.snd h).symm).elim
  | base d =>
    cases y with
    | apex => exact (kBase_ne_kApex (congrArg Prod.snd h)).elim
    | base d' =>
      have h1 : d0 • g d = d0 • g d' := congrArg Prod.fst h
      rw [g_injective (smul_right_injective _ d0_pos.ne' h1)]
    | petal d' z => exact (z.property.2 (congrArg Prod.snd h).symm).elim
  | petal d z =>
    cases y with
    | apex => exact (z.property.1 (congrArg Prod.snd h)).elim
    | base d' => exact (z.property.2 (congrArg Prod.snd h)).elim
    | petal d' z' =>
      have hz : z = z' := Subtype.ext (congrArg Prod.snd h)
      subst hz
      have h1 : dist z.val kApex • g d = dist z.val kApex • g d' := congrArg Prod.fst h
      rw [g_injective (smul_right_injective _ (dist_kApex_pos z).ne' h1)]

theorem continuous_F : Continuous F := by
  refine ⟨fun W hW ↦ ⟨fun hapex ↦ ?_, fun d hd ↦ ?_, fun d ↦ ?_⟩⟩
  · obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.1 hW _ hapex
    refine ⟨ρ / 2, by positivity, fun d z hz ↦ hball ?_⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    refine ⟨?_, by change dist z.val kApex < ρ; linarith⟩
    change dist (dist z.val kApex • g d) 0 < ρ
    rw [dist_zero_right, norm_smul, Real.norm_of_nonneg dist_nonneg]
    nlinarith [norm_g_le d, dist_nonneg (x := z.val) (y := kApex)]
  · obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.1 hW _ hd
    refine ⟨{x | d0 * ‖g x - g d‖ < ρ / 2}, isOpen_lt
      (continuous_const.mul ((continuous_g.sub continuous_const).norm)) continuous_const, ?_,
      ρ / 4, by positivity, fun x hx ↦ hball ?_, fun x hx z hz ↦ hball ?_⟩
    · change d0 * ‖g d - g d‖ < ρ / 2
      rw [sub_self, norm_zero, mul_zero]
      positivity
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      refine ⟨?_, by change dist kBase kBase < ρ; rw [dist_self]; exact hρ⟩
      change dist (d0 • g x) (d0 • g d) < ρ
      rw [dist_eq_norm, ← smul_sub, norm_smul, Real.norm_of_nonneg d0_pos.le]
      have : d0 * ‖g x - g d‖ < ρ / 2 := hx
      linarith
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      refine ⟨?_, by change dist z.val kBase < ρ; linarith⟩
      change dist (dist z.val kApex • g x) (d0 • g d) < ρ
      have hx' : d0 * ‖g x - g d‖ < ρ / 2 := hx
      have hφ : |dist z.val kApex - d0| ≤ dist z.val kBase := by
        rw [d0]
        exact abs_dist_sub_le _ _ _
      have hsplit : dist z.val kApex • g x - d0 • g d =
          (dist z.val kApex - d0) • g x + d0 • (g x - g d) := by
        rw [sub_smul, smul_sub]
        abel
      rw [dist_eq_norm, hsplit]
      calc ‖(dist z.val kApex - d0) • g x + d0 • (g x - g d)‖
          ≤ ‖(dist z.val kApex - d0) • g x‖ + ‖d0 • (g x - g d)‖ := norm_add_le _ _
        _ = |dist z.val kApex - d0| * ‖g x‖ + d0 * ‖g x - g d‖ := by
          rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_of_nonneg d0_pos.le]
        _ < ρ := by nlinarith [norm_g_le x, abs_nonneg (dist z.val kApex - d0)]
  · have hc : Continuous fun z : KInner ↦ F (petal d z) :=
      ((continuous_subtypeVal.dist continuous_const).smul continuous_const).prodMk
        continuous_subtypeVal
    exact hW.preimage hc

theorem submetrizableSpace : SubmetrizableSpace B := by
  refine ⟨_, continuous_iff_le_induced.mp continuous_F, ?_⟩
  let : TopologicalSpace B := induced F inferInstance
  exact (IsEmbedding.induced F_injective).metrizableSpace

theorem mk_le : Cardinal.mk B ≤ 2 ^ Cardinal.continuum := by
  refine (Cardinal.mk_le_of_injective F_injective).trans ?_
  have hK : Cardinal.mk K ≤ Cardinal.continuum := by
    refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real, Cardinal.continuum_mul_self]
  have hR : Cardinal.mk (ℝ × ℝ) = Cardinal.continuum := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real, Cardinal.continuum_mul_self]
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hR]
  calc Cardinal.continuum * Cardinal.mk K ≤ Cardinal.continuum * Cardinal.continuum :=
        by gcongr
    _ = Cardinal.continuum := Cardinal.continuum_mul_self
    _ ≤ 2 ^ Cardinal.continuum := (Cardinal.cantor _).le

theorem realcompactSpace : RealcompactSpace B := by
  have := submetrizableSpace
  exact realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    mk_le

theorem not_paracompactSpace : ¬ ParacompactSpace B := fun _ ↦
  not_normalSpace_of_not SorgenfreyLine.not_normalSpace_prod inferInstance

end SorgenfreyBouquet

/-- TBE-OP-8441: the Knaster–Kuratowski bouquet over the Sorgenfrey plane has a dispersion point
and is realcompact but not paracompact. -/
theorem curated100Frontier8441 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8441 :=
  ⟨SorgenfreyBouquet.B, inferInstance, inferInstance, SorgenfreyBouquet.realcompactSpace,
    SorgenfreyBouquet.not_paracompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8441
