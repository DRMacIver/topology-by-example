/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CircleLogs
import TopologyByExample.OpenProblems.Resolved.CircleMaps
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic

/-!
# Maps of the circle to itself and maps with small fibres

Every map of the circle to itself has the form `z ↦ z ^ d * exp (i p z)` with a real function `p`.
If a power of a map of a connected space to the circle has a continuous logarithm, so has the map.
A map of a compact metric space to the circle is close to the composition of a map of the circle
and any map onto the circle whose fibres are small enough.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleLogs

/-- A map of the circle to itself is a power times an inessential map. -/
public theorem exists_form {g : Circle → Circle} (hg : Continuous g) :
    ∃ (d : ℤ) (p : Circle → ℝ), Continuous p ∧ ∀ z, g z = z ^ d * Circle.exp (p z) := by
  obtain ⟨e, he⟩ := Circle.exp_surjective (g 1)
  obtain ⟨G, ⟨-, hG⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    (⟨fun s ↦ g (Circle.exp s), by fun_prop⟩ : C(ℝ, Circle)) 0 e (by simp [he])
  have hG' : ∀ s, Circle.exp (G s) = g (Circle.exp s) := fun s ↦ congrFun hG s
  have hper : ∀ s, Circle.exp (s + 2 * Real.pi) = Circle.exp s := fun s ↦ by
    rw [Circle.exp_add, Circle.exp_two_pi, mul_one]
  obtain ⟨d, hd⟩ := Circle.exp_eq_exp.1 (show Circle.exp (G (0 + 2 * Real.pi)) = Circle.exp (G 0) by
    rw [hG', hG', hper])
  have hd' : ∀ s, G (s + 2 * Real.pi) = G s + d * (2 * Real.pi) := fun s ↦ by
    have := CircleMaps.sub_eq_sub (φ := fun s ↦ G (s + 2 * Real.pi)) (ψ := G) isPreconnected_univ
      (by fun_prop) (by fun_prop) (fun s _ ↦ by rw [hG', hG', hper]) (mem_univ s) (mem_univ 0)
    linarith
  let q : ℝ → ℝ := fun s ↦ G s - d * s
  have hq : Continuous q := by fun_prop
  have hqp : ∀ s t, Circle.exp s = Circle.exp t → q s = q t := fun s t h ↦ by
    obtain ⟨m, rfl⟩ := Circle.exp_eq_exp.1 h
    have h1 : Function.Periodic q (2 * Real.pi) := fun s ↦ by
      change G (s + 2 * Real.pi) - d * (s + 2 * Real.pi) = G s - d * s
      rw [hd']
      ring
    exact h1.int_mul m t
  have hQ : IsQuotientMap Circle.exp :=
    Circle.isCoveringMap_exp.isQuotientMap Circle.exp_surjective
  refine ⟨d, fun z ↦ q (surjInv Circle.exp_surjective z), ?_, fun z ↦ ?_⟩
  · refine hQ.continuous_iff.2 (hq.congr fun s ↦ hqp _ _ ?_)
    exact (surjInv_eq Circle.exp_surjective _).symm
  · obtain ⟨s, rfl⟩ := Circle.exp_surjective z
    beta_reduce
    rw [hqp _ s (surjInv_eq Circle.exp_surjective _), ← hG',
      ← Circle.exp_intCast_mul, ← Circle.exp_add]
    congr 1
    ring

/-- If a power has a logarithm, so has the map. -/
public theorem Inessential.of_zpow {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    {f : X → Circle} (hf : Continuous f) {d : ℤ} (hd : d ≠ 0)
    (h : Inessential fun x ↦ f x ^ d) : Inessential f := by
  obtain ⟨t, ht, h1⟩ := h
  beta_reduce at h1
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · exact ⟨fun _ ↦ 0, continuous_const, fun x ↦ hX.elim x⟩
  have hd' : (d : ℝ) ≠ 0 := by exact_mod_cast hd
  let g : X → Circle := fun x ↦ f x * Circle.exp (-(t x / d))
  have hg : ∀ x, g x ^ d = 1 := fun x ↦ by
    change (f x * _) ^ d = 1
    rw [mul_zpow, h1, ← Circle.exp_intCast_mul, ← Circle.exp_add,
      show t x + d * -(t x / d) = 0 by field_simp; ring, Circle.exp_zero]
  have hfin : {z : Circle | z ^ d = 1}.Finite := by
    have h2 : {z : Circle | z ^ d.natAbs = 1}.Finite := by
      refine Set.Finite.of_finite_image (f := fun z : Circle ↦ (z : ℂ)) ?_
        Circle.coe_injective.injOn
      refine (Polynomial.nthRoots d.natAbs (1 : ℂ)).toFinset.finite_toSet.subset ?_
      rintro _ ⟨z, hz, rfl⟩
      rw [Finset.mem_coe, Multiset.mem_toFinset,
        Polynomial.mem_nthRoots (Int.natAbs_pos.2 hd)]
      exact_mod_cast congrArg (fun z : Circle ↦ (z : ℂ)) hz
    refine h2.subset fun z (hz : z ^ d = 1) ↦ ?_
    change z ^ d.natAbs = 1
    rcases Int.natAbs_eq d with h3 | h3 <;> rw [h3] at hz
    · exact_mod_cast hz
    · rwa [zpow_neg, inv_eq_one, zpow_natCast] at hz
  have hconst : ∀ x, g x = g x₀ := fun x ↦
    isPreconnected_univ.constant_of_mapsTo hfin.isDiscrete
      (show Continuous g by fun_prop).continuousOn (fun x _ ↦ hg x) (mem_univ x) (mem_univ x₀)
  obtain ⟨c, hc⟩ := Circle.exp_surjective (g x₀)
  refine ⟨fun x ↦ c + t x / d, by fun_prop, fun x ↦ ?_⟩
  rw [Circle.exp_add, hc, ← hconst x]
  change f x = f x * _ * _
  rw [Circle.exp_neg, inv_mul_cancel_right]

public theorem not_inessential_id : ¬ Inessential fun z : Circle ↦ z := by
  rintro ⟨t, ht, h⟩
  have h1 := CircleMaps.sub_eq_sub (φ := fun s : ℝ ↦ t (Circle.exp s)) (ψ := fun s ↦ s)
    isPreconnected_univ (by fun_prop) (by fun_prop) (fun s _ ↦ (h _).symm) (mem_univ 0)
    (mem_univ (2 * Real.pi))
  simp only [Circle.exp_zero, Circle.exp_two_pi] at h1
  linarith [Real.pi_pos]

/-- Maps to a normed space are close to compositions with maps with small fibres. -/
public theorem exists_factor_vec {X E : Type*} [MetricSpace X] [CompactSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {φ : X → E} (hφ : Continuous φ) {r : ℝ}
    (hr : 0 < r) : ∃ ε : ℝ, 0 < ε ∧ ∀ {Z : Type*} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
      (ψ : X → Z), Continuous ψ → (∀ x y, ψ x = ψ y → dist x y < ε) →
      ∃ G : C(Z, E), ∀ x, ‖G (ψ x) - φ x‖ < r := by
  obtain ⟨ε, hε, h⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hφ) r hr
  refine ⟨ε, hε, fun {Z} _ _ _ ψ hψ hf ↦ ?_⟩
  let t : Z → Set E := fun z ↦ {c | ∀ x, ψ x = z → ‖c - φ x‖ < r}
  have ht : ∀ z, Convex ℝ (t z) := fun z ↦ by
    have h1 : t z = ⋂ (x : X) (_ : ψ x = z), Metric.ball (φ x) r := by
      ext c
      simp only [t, mem_iInter, mem_ball_iff_norm, mem_ofPred_eq]
    rw [h1]
    exact convex_iInter fun x ↦ convex_iInter fun _ ↦ convex_ball _ _
  have key : ∀ (c : E) (z : Z), (∀ x, ψ x = z → ‖c - φ x‖ < r) → ∀ᶠ y in 𝓝 z, c ∈ t y := by
    intro c z hc
    have h1 : IsClosed (ψ '' {x | r ≤ ‖c - φ x‖}) :=
      ((isClosed_le continuous_const (by fun_prop)).isCompact.image hψ).isClosed
    have h2 : z ∉ ψ '' {x | r ≤ ‖c - φ x‖} := by
      rintro ⟨x, hx, hxz⟩
      exact absurd hx (not_le.2 (hc x hxz))
    filter_upwards [h1.isOpen_compl.mem_nhds h2] with w hw x hx
    by_contra! h3
    exact hw ⟨x, h3, hx⟩
  obtain ⟨G, hG⟩ := exists_continuous_forall_mem_convex_of_local_const ht fun z ↦ by
    by_cases hz : ∃ x₀, ψ x₀ = z
    · obtain ⟨x₀, hx₀⟩ := hz
      refine ⟨φ x₀, key _ _ fun x hx ↦ ?_⟩
      rw [← dist_eq_norm]
      exact h (hf x₀ x (hx₀.trans hx.symm))
    · exact ⟨0, key _ _ fun x hx ↦ (hz ⟨x, hx⟩).elim⟩
  exact ⟨G, fun x ↦ hG (ψ x) x rfl⟩

/-- Maps to the circle are close to compositions with maps with small fibres. -/
public theorem exists_factor {X : Type*} [MetricSpace X] [CompactSpace X] {φ : X → Circle}
    (hφ : Continuous φ) {η : ℝ} (hη : 0 < η) : ∃ ε : ℝ, 0 < ε ∧ ∀ {Z : Type*} [TopologicalSpace Z]
      [CompactSpace Z] [T2Space Z] (ψ : X → Z), Continuous ψ →
      Surjective ψ → (∀ x y, ψ x = ψ y → dist x y < ε) →
      ∃ g : Z → Circle, Continuous g ∧ ∀ x, dist (φ x) (g (ψ x)) ≤ η := by
  obtain ⟨r, hr, hr1, hr2⟩ : ∃ r : ℝ, 0 < r ∧ r ≤ 1 / 2 ∧ 2 * r ≤ η :=
    ⟨min (1 / 2) (η / 2), by positivity, min_le_left _ _, by
      linarith [min_le_right (1 / 2) (η / 2)]⟩
  obtain ⟨ε, hε, h⟩ := exists_factor_vec (φ := fun x ↦ (φ x : ℂ)) (by fun_prop) hr
  refine ⟨ε, hε, fun {Z} _ _ _ ψ hψ hs hf ↦ ?_⟩
  obtain ⟨G, hG'⟩ := h ψ hψ hf
  have hn : ∀ x, |‖G (ψ x)‖ - 1| ≤ r := fun x ↦ by
    have h1 := abs_norm_sub_norm_le (G (ψ x)) (φ x)
    rw [Circle.norm_coe] at h1
    exact h1.trans (hG' x).le
  have h0 : ∀ z, G z ≠ 0 := fun z hz ↦ by
    obtain ⟨x, rfl⟩ := hs z
    have := hn x
    rw [hz, norm_zero, abs_le] at this
    linarith [this.1]
  have hc : Continuous fun z ↦ G z / (‖G z‖ : ℂ) :=
    G.continuous.div (by fun_prop) fun z ↦ by exact_mod_cast norm_ne_zero_iff.2 (h0 z)
  have hu : ∀ z, G z / (‖G z‖ : ℂ) ∈ Submonoid.unitSphere ℂ := fun z ↦ by
    refine mem_sphere_zero_iff_norm.2 ?_
    rw [norm_div, Complex.norm_real, norm_norm,
      div_self (norm_ne_zero_iff.2 (h0 z))]
  let g : Z → Circle := fun z ↦ ⟨G z / (‖G z‖ : ℂ), hu z⟩
  refine ⟨g, hc.subtype_mk _, fun x ↦ ?_⟩
  rw [dist_eq_norm_sub]
  have h1 : ‖G (ψ x) - G (ψ x) / (‖G (ψ x)‖ : ℂ)‖ ≤ r := by
    have h2 : (‖G (ψ x)‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 (h0 _)
    have h3 : G (ψ x) - G (ψ x) / (‖G (ψ x)‖ : ℂ) =
        G (ψ x) / (‖G (ψ x)‖ : ℂ) * ((‖G (ψ x)‖ - 1 : ℝ) : ℂ) := by
      push_cast
      field_simp
    rw [h3, norm_mul, mem_sphere_zero_iff_norm.1 (hu _), one_mul, Complex.norm_real]
    exact hn x
  change ‖(φ x : ℂ) - G (ψ x) / (‖G (ψ x)‖ : ℂ)‖ ≤ η
  calc ‖(φ x : ℂ) - G (ψ x) / (‖G (ψ x)‖ : ℂ)‖
      = ‖-(G (ψ x) - φ x) + (G (ψ x) - G (ψ x) / (‖G (ψ x)‖ : ℂ))‖ := by congr 1; ring
    _ ≤ ‖-(G (ψ x) - φ x)‖ + ‖G (ψ x) - G (ψ x) / (‖G (ψ x)‖ : ℂ)‖ := norm_add_le _ _
    _ ≤ r + r := by rw [norm_neg]; exact add_le_add (hG' x).le h1
    _ ≤ η := by linarith

end TopologyByExample.OpenProblems.Resolved.CircleLogs
