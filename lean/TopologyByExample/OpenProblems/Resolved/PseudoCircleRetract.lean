/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.CircleCharts
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.CircleDegrees
import TopologyByExample.OpenProblems.Resolved.PlaneRoots
import Mathlib.Tactic

/-!
# The pseudo-circle is a retract of the hereditarily indecomposable continua which contain it

Let `C` be a pseudo-circle, that is, a plane hereditarily indecomposable circle-like continuum
which is not chainable, and let `X` be a hereditarily indecomposable continuum which contains `C`.
Then `C` is a retract of `X`. This answers a question of Bellamy (Problem 137 in the list of
W. Lewis).

As `C` is not chainable, its maps onto the circle with small fibres have no logarithms. As `C` lies
in the plane, it has an essential map to the circle which is not homotopic to a proper power, and so
the maps with small fibres are all homotopic to each other, up to a reflection. One of them extends
to `X`, and the extension is lifted step by step to finer charts.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.PseudoCircleRetract

open CircleLogs CircleCharts PearlTopologyProceedings2

variable {C : Type} [MetricSpace C]

/-- The maps onto the circle with small fibres are essential. -/
theorem exists_essential (hM : IsMetricContinuum C) (hC : ¬ IsChainableContinuum C) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ f : C → Circle, Continuous f → Surjective f →
      (∀ x y, f x = f y → dist x y < ε) → ¬ Inessential f := by
  by_contra! hcon
  refine hC ⟨hM, fun ε hε ↦ ?_⟩
  obtain ⟨⟨-, hcomp, hconn, -⟩, -⟩ := hM
  obtain ⟨f, hf, hfs, hfε, t, ht, hft⟩ := hcon ε hε
  obtain ⟨a, -, ha⟩ := isCompact_univ.exists_isMinOn univ_nonempty ht.continuousOn
  obtain ⟨b, -, hb⟩ := isCompact_univ.exists_isMaxOn univ_nonempty ht.continuousOn
  have ha' : ∀ x, t a ≤ t x := fun x ↦ ha (mem_univ x)
  have hb' : ∀ x, t x ≤ t b := fun x ↦ hb (mem_univ x)
  have hab : 0 < t b - t a := by
    by_contra! h
    have h1 : ∀ x, f x = f a := fun x ↦ by
      rw [hft, hft, le_antisymm (by linarith [hb' x]) (ha' x)]
    obtain ⟨x, hx⟩ := hfs 1
    obtain ⟨y, hy⟩ := hfs (Circle.exp Real.pi)
    have h2 : Circle.exp Real.pi = Circle.exp 0 := by
      rw [Circle.exp_zero, ← hy, ← hx, h1 x, h1 y]
    obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h2
    have h3 : (2 * m : ℝ) = 1 :=
      mul_left_cancel₀ Real.pi_pos.ne' (by linarith : Real.pi * (2 * m) = Real.pi * 1)
    have h4 : 2 * m = 1 := by exact_mod_cast h3
    omega
  have hmem : ∀ x, (t x - t a) / (t b - t a) ∈ Icc (0 : ℝ) 1 := fun x ↦
    ⟨div_nonneg (by linarith [ha' x]) hab.le, (div_le_one hab).2 (by linarith [hb' x])⟩
  refine ⟨fun x ↦ ⟨_, hmem x⟩, ((ht.sub continuous_const).div_const _).subtype_mk _, ?_, ?_⟩
  · rintro ⟨s, hs0, hs1⟩
    obtain ⟨x, hx⟩ := mem_range_of_exists_le_of_exists_ge ht
      (c := t a + s * (t b - t a)) ⟨a, by nlinarith⟩ ⟨b, by nlinarith⟩
    refine ⟨x, Subtype.ext ?_⟩
    change (t x - t a) / (t b - t a) = s
    rw [hx, add_sub_cancel_left, mul_div_cancel_right₀ _ hab.ne']
  · intro y x₁ x₂ h1 h2
    have h3 : (t x₁ - t a) / (t b - t a) = (t x₂ - t a) / (t b - t a) :=
      congrArg Subtype.val (h1.trans h2.symm)
    refine hfε _ _ ?_
    rw [hft, hft, sub_left_injective ((div_left_inj₀ hab.ne').1 h3)]

/-- A pseudo-circle has charts which are homotopic to each other. -/
public theorem exists_charts (hC : IsPseudoCircle C) : ∃ u : C → Circle, Continuous u ∧
    ¬ Inessential u ∧ ∀ ε : ℝ, 0 < ε → ∃ ψ, IsChart u ε ψ := by
  obtain ⟨⟨e, he⟩, -, ⟨hM, hcl⟩, hnc⟩ := hC
  obtain ⟨ε₀, hε₀, hess⟩ := exists_essential hM hnc
  obtain ⟨⟨-, hcomp, hconn, -⟩, -⟩ := hM
  obtain ⟨φ, hφ, hφs, hφf⟩ := hcl ε₀ hε₀
  obtain ⟨u, hu, hu1, hu2⟩ := exists_primitive
    (Complex.equivRealProdCLM.symm.continuous.comp he.continuous)
    (Complex.equivRealProdCLM.symm.injective.comp he.injective) hφ
    (hess φ hφ hφs fun x y h ↦ hφf (φ y) x y h rfl)
  refine ⟨u, hu, hu1, fun ε hε ↦ ?_⟩
  obtain ⟨ε₁, hε₁, h1⟩ := exists_factor hu (by norm_num : (0 : ℝ) < 1 / 2)
  obtain ⟨ψ, hψ, hψs, hψf⟩ := hcl (min ε ε₁) (lt_min hε hε₁)
  have hψf' : ∀ x y, ψ x = ψ y → dist x y < min ε ε₁ := fun x y h ↦ hψf (ψ y) x y h rfl
  obtain ⟨g, hg, h2⟩ := h1 ψ hψ hψs fun x y h ↦ (hψf' x y h).trans_le (min_le_right _ _)
  obtain ⟨d, p, hp, h3⟩ := exists_form hg
  obtain ⟨s, hs, h4, -⟩ := exists_log hu (hg.comp hψ) fun x ↦ (h2 x).trans_lt (by norm_num)
  have h5 : ∀ x, u x = ψ x ^ d * Circle.exp (p (ψ x) + s x) := fun x ↦ by
    rw [h4, comp_apply, h3, Circle.exp_add, mul_assoc]
  rcases hu2 ψ hψ d _ (by fun_prop) h5 with rfl | rfl
  · refine ⟨ψ, hψ, hψs, fun x y h ↦ (hψf' x y h).trans_le (min_le_left _ _),
      fun x ↦ -(p (ψ x) + s x), by fun_prop, fun x ↦ ?_⟩
    rw [h5, zpow_one, Circle.exp_neg, mul_inv_cancel_right]
  · refine ⟨fun x ↦ (ψ x)⁻¹, hψ.inv, fun z ↦ ?_, fun x y h ↦
      (hψf' x y (inv_injective h)).trans_le (min_le_left _ _),
      fun x ↦ -(p (ψ x) + s x), by fun_prop, fun x ↦ ?_⟩
    · obtain ⟨x, hx⟩ := hψs z⁻¹
      exact ⟨x, by rw [hx, inv_inv]⟩
    · rw [h5, zpow_neg_one, Circle.exp_neg, mul_inv_cancel_right]

/-- TBE-OP-3641: the pseudo-circle is a retract of every hereditarily indecomposable metric
continuum in which it is embedded. -/
public theorem op3641 : Lewis137BellamyPseudoCircleRetractOfContainingHiCurve := by
  intro C X _ _ e hC hX hHI _ _ he
  obtain ⟨u, -, hu, hcharts⟩ := exists_charts hC
  obtain ⟨-, -, ⟨⟨⟨-, hcomp, hconn, -⟩, -⟩, -⟩, -⟩ := hC
  have : CompactSpace X := hX.1.2.1
  have : T2Space X := hX.1.2.2.2
  have hN := Bellamy.nested_of_hi hHI
  have he' : IsClosedEmbedding e := ⟨he, (isCompact_range he.continuous).isClosed⟩
  obtain ⟨φ, hφ⟩ := hcharts 1 one_pos
  obtain ⟨f, hf, hfe⟩ := exists_extend he' (fun K hK hKc ↦ by
    rcases (K ∩ range e).eq_empty_or_nonempty with h | h
    · rw [h]
      exact isPreconnected_empty
    rcases hN K (range e) hK hKc (isCompact_range he.continuous)
      (isPreconnected_range he.continuous) h with h | h
    · rwa [inter_eq_left.2 h]
    · rw [inter_eq_right.2 h]
      exact isPreconnected_range he.continuous) hφ.cont
  obtain ⟨r, hr, hre, -⟩ := exists_map hN hu hcharts he' (j := id) continuous_id (.inr hu) hφ hf hfe
    one_pos
  exact ⟨r, hr, hre⟩

end TopologyByExample.OpenProblems.Resolved.PseudoCircleRetract
