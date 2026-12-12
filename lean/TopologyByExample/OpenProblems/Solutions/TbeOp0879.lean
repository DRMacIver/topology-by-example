/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Action
public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Continuous
public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Generate
public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Lift

/-!
# Pestov's question on discrete unitary groups and metric compacta (TBE-OP-0879)

The affirmative answer is stated explicitly in T. Tsankov, *Automatic continuity for
the unitary group*, Proc. Amer. Math. Soc. 141 (2013), 3673–3680, p. 3674, before
Corollary 2. It combines automatic continuity with extreme amenability.

Here we prove automatic continuity for the actions in the question using small
subgroups on infinite blocks, finite frame stabilizers and finite-dimensional
unitary dilations. The fixed-point argument uses independent Haar rotations of
orthogonal blocks to obtain concentration for finite sets of test vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [CompleteSpace H] [TopologicalSpace.SeparableSpace H]

/-- Any displacement admitting countable covers by sets of arbitrarily small diameter
is small near the identity in the strong operator topology. -/
theorem displacement_near_one (hi : ¬FiniteDimensional ℂ H)
    (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ g : UnitarySOT H in 𝓝 1, L.len g < ε := by
  obtain ⟨p⟩ := countable_basis hi
  have hδ : 0 < ε / 73 := by positivity
  obtain ⟨A, hA, ha, hb, h⟩ := small_block p L hδ
  obtain ⟨D, E, hD, hd, he, hf, h₁, h₂, hs⟩ := overlap L hδ A hA ha hb h
  have hE (g : UnitarySOT H) (hg : ∀ x ∈ E, g x = x) : L.len g ≤ 9 * (ε / 73) := by
    obtain ⟨a, b, c, d, e, ha', hb', hc', hd', he', rfl⟩ :=
      generate_stabilizer A D E hA hD hd he hf h₁ h₂ g hg
    linarith [h a ha', h b hb', h c hc', hs d hd', hs e he', L.mul a d, L.mul (a * d) b,
      L.mul (a * d * b) e, L.mul (a * d * b * e) c]
  filter_upwards [small_neighborhood hi L (by positivity) E hE] with g hg
  linarith

/-- For the full unitary group of a separable infinite-dimensional complex Hilbert space,
an abstract action by homeomorphisms on a compact metric space is jointly continuous. -/
theorem continuous_action {X : Type} [MetricSpace X] [CompactSpace X] [Nonempty X]
    (hi : ¬FiniteDimensional ℂ H) (act : UnitarySOT H → X → X)
    (hc : ∀ u, Continuous (act u)) (ho : ∀ x, act 1 x = x)
    (hm : ∀ u v x, act (u * v) x = act u (act v x)) :
    Continuous (Function.uncurry act) := by
  obtain ⟨L, hL⟩ := displacement_for_action act hc ho hm
  refine continuous_iff_continuousAt.mpr fun ⟨g, x⟩ => Metric.tendsto_nhds.mpr fun ε hε => ?_
  have hq : Tendsto (fun p : UnitarySOT H × X => p.1 * g⁻¹) (𝓝 (g, x)) (𝓝 1) := by
    have h : Continuous (fun p : UnitarySOT H × X => p.1 * g⁻¹) := by fun_prop
    simpa only [mul_inv_cancel] using h.tendsto (g, x)
  have ha : Tendsto (fun p : UnitarySOT H × X => act g p.2) (𝓝 (g, x)) (𝓝 (act g x)) :=
    ((hc g).comp continuous_snd).tendsto _
  filter_upwards [hq.eventually (displacement_near_one hi L (half_pos hε)),
    Metric.tendsto_nhds.mp ha _ (half_pos hε)] with p hp hx
  have h := (hL (p.1 * g⁻¹) (act g p.2)).trans_lt hp
  rw [← hm, inv_mul_cancel_right] at h
  exact (dist_triangle _ (act g p.2) _).trans_lt
    ((add_lt_add h hx).trans_eq (add_halves ε))

/-- Every abstract action of the full unitary group of a separable infinite-dimensional
complex Hilbert space on a nonempty compact metrizable space by homeomorphisms has a
common fixed point. -/
theorem proved : PestovDiscreteUnitaryHilbertFixedPointMetricCompacta := by
  intro H _ _ _ _ hseq U _ e h₁ h₂ X _ act _ _ _ hc ho hm
  obtain ⟨b, hnorm, horth⟩ := hseq
  have hb : Orthonormal ℂ b := ⟨hnorm, fun i j h => horth i j h⟩
  have hi : ¬FiniteDimensional ℂ H := by
    intro h
    have := hb.linearIndependent.finite
    exact not_finite ℕ
  let := TopologicalSpace.metrizableSpaceMetric X
  let q : UnitarySOT H ≃ U := (unitarySOTHomeomorph H).toEquiv.trans e.symm
  have hq (g) : (e (q g)).val = ⇑g := by simp [q]
  have hq₁ : q 1 = 1 := by
    apply e.injective
    exact Subtype.ext (by rw [hq]; exact (funext h₁).symm)
  have hq₂ (g h) : q (g * h) = q g * q h := by
    apply e.injective
    apply Subtype.ext
    funext x
    rw [h₂, hq, hq, hq, UnitarySOT.mul_apply]
  let a : UnitarySOT H → X → X := fun g => act (q g)
  have ha₁ (x) : a 1 x = x := by simp [a, hq₁, ho]
  have ha₂ (g h x) : a (g * h) x = a g (a h x) := by simp [a, hq₂, hm]
  obtain ⟨x, hx⟩ := fixed_of_continuous hb a ha₁ ha₂
    (continuous_action hi a (fun g => hc (q g)) ha₁ ha₂)
  exact ⟨x, fun g => by simpa [a] using hx (q.symm g)⟩

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
