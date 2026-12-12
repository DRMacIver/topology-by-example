/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent.Action

/-!
# Invisible elements act trivially to first order

Suppose conjugation moves some arbitrarily small elements a distance comparable to their
length. Take an ultrafilter of such elements. Choose a test function detecting each
displacement and take the ultralimit of the rescaled functions on paths. The quadratic
error disappears in the limit, yielding a functional on which conjugation acts
nontrivially. This gives a continuous representation distinguishing the given element.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Filter Set Topology

variable {G : Type} [Group G] [TopologicalSpace G] {L : EscapeLength G}

namespace Tangent

omit [Group G] [TopologicalSpace G] in
private theorem bounded_limit (u : Ultrafilter G) (f : G → ℂ) (r : ℝ)
    (hf : ∀ᶠ i in (u : Filter G), ‖f i‖ ≤ r) :
    ∃ a : ℂ, Tendsto f (u : Filter G) (𝓝 a) ∧ ‖a‖ ≤ r := by
  obtain ⟨a, ha, h⟩ := (isCompact_closedBall (0 : ℂ) r).ultrafilter_le_nhds' (u.map f)
    (show ∀ᶠ z in ((u.map f : Ultrafilter ℂ) : Filter ℂ), z ∈ Metric.closedBall 0 r by
      simpa only [Ultrafilter.coe_map, eventually_map, Metric.mem_closedBall, dist_zero_right]
        using hf)
  rw [Ultrafilter.coe_map] at h
  exact ⟨a, h, by simpa using ha⟩

private theorem separation (u : Ultrafilter G) (hu : (u : Filter G) ≤ 𝓝 (1 : G))
    (hp : ∀ᶠ i in (u : Filter G), 0 < L i)
    (ht : HasTests L) (p q : Path L (u : Filter G)) (ε : ℝ) (hε : 0 < ε)
    (h : ∀ᶠ i in (u : Filter G), ε * L i < L (p.val i * (q.val i)⁻¹)) :
    ∃ F : dual L (u : Filter G), value F p ≠ value F q := by
  obtain ⟨C, c, hC, hc, tests⟩ := ht
  let d : Path L (u : Filter G) :=
    { val := fun i => p.val i * (q.val i)⁻¹
      radius := p.radius + q.radius
      pos := add_pos p.pos q.pos
      bound := by
        filter_upwards [p.bound, q.bound] with i a b
        rw [add_mul]
        exact (L.mul _ _).trans (add_le_add a (by rwa [L.inv])) }
  choose f hf hb he using fun i => tests (d.val i)
  let B (r : Path L (u : Filter G)) (i : G) := f i (r.val i) / (L i : ℂ)
  have bd (r : Path L (u : Filter G)) :
      ∀ᶠ i in (u : Filter G), ‖B r i‖ ≤ r.radius * C := by
    filter_upwards [hp, r.bound] with i hi hri
    unfold B
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hi, div_le_iff₀ hi, mul_comm r.radius, mul_assoc]
    exact (hb _ _).trans (mul_le_mul_of_nonneg_left hri hC.le)
  choose b lim bound using fun r => bounded_limit u (B r) (r.radius * C) (bd r)
  have ha (x y w : Path L (u : Filter G))
      (hw : ∀ᶠ i in (u : Filter G), w.val i = x.val i * y.val i) :
      b w = b x + b y := by
    have zero : Tendsto (fun i => ‖B w i - B x i - B y i‖) (u : Filter G) (𝓝 0) := by
      have hz : Tendsto (fun i => C * x.radius * L (y.val i)) (u : Filter G) (𝓝 0) :=
        by simpa using (path_small hu y).const_mul (C * x.radius)
      refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hz
      filter_upwards [hw, hp, x.bound] with i hwi hi hxi
      simp only [B, ← sub_div, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hi,
        div_le_iff₀ hi, hwi]
      refine (he i _ _).trans ?_
      calc
        _ ≤ C * (x.radius * L i) * L (y.val i) :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hxi hC.le) (L.nonneg _)
        _ = _ := by ring
    have ht' := tendsto_nhds_unique (((lim w).sub (lim x)).sub (lim y)).norm zero
    exact sub_eq_iff_eq_add'.mp (sub_eq_zero.mp (norm_eq_zero.mp ht'))
  obtain ⟨F, hF⟩ := exists_value b C bound ha
  have hb' : c * ε ≤ ‖b d‖ := by
    apply ge_of_tendsto (lim d).norm
    filter_upwards [h, hp] with i hi hip
    simp only [B, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hip,
      le_div_iff₀ hip, mul_assoc]
    exact (mul_le_mul_of_nonneg_left hi.le hc.le).trans (hf i)
  refine ⟨F, fun eq => ?_⟩
  have e := value_mul F d q p (Eventually.of_forall fun i => by simp [d])
  rw [eq, hF d] at e
  have eb : b d = 0 := by simpa using e.symm
  rw [eb, norm_zero] at hb'
  exact (mul_pos hc hε).not_ge hb'

end Tangent

open Tangent

/-- An element invisible in complex Banach algebras has first-order trivial conjugation. -/
theorem flat_of_invisible [IsTopologicalGroup G] (L : EscapeLength G) (h : CommBound L)
    (ht : HasTests L) (z : G) (hz : Invisible z) : FlatAt L z := by
  intro ε hε
  by_contra he
  have freq : ∃ᶠ x in 𝓝 (1 : G), ε * L x < L (z * x * z⁻¹ * x⁻¹) := by
    exact fun hne => he (hne.mono fun _ hx => le_of_not_gt hx)
  have := frequently_iff_neBot.mp freq
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le
    (𝓝 (1 : G) ⊓ 𝓟 {x | ε * L x < L (z * x * z⁻¹ * x⁻¹)})
  obtain ⟨h₁, h₂⟩ := le_inf_iff.mp hu
  have he' : ∀ᶠ x in (u : Filter G), ε * L x < L (z * x * z⁻¹ * x⁻¹) :=
    le_principal_iff.mp h₂
  have hp : ∀ᶠ x in (u : Filter G), 0 < L x := by
    filter_upwards [he'] with x hx
    exact L.pos x (fun e => by simp [e, L.one] at hx)
  let q : Tangent.Path L (u : Filter G) := ⟨id, 1, one_pos, Eventually.of_forall fun _ => by simp⟩
  obtain ⟨F, hF⟩ := separation u h₁ hp ht (twist z⁻¹ q) q ε hε
    (by simpa only [twist, inv_inv, q, id_eq] using he')
  have hid := hz (dual L (u : Filter G) →L[ℂ] dual L (u : Filter G))
    (representation L (u : Filter G)) (continuous_representation h₁ h)
  have hinv : representation L (u : Filter G) z⁻¹ = 1 := by
    rw [← one_mul (representation L (u : Filter G) z⁻¹), ← hid, ← map_mul,
      mul_inv_cancel, map_one, hid]
  apply hF
  rw [← value_representation, hinv]
  rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
