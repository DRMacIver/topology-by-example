/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp1750.Upper
public import TopologyByExample.OpenProblems.Solutions.TbeOp1750.CodeMass

/-!
# The four Bernoulli measures in Mauldin's cubic equivalence class

Problem TBE-OP-1750 (R. D. Mauldin, *Problems in topology arising from analysis*, Open
Problems in Topology, Ch. 32, Problem 1.7) asks, for the root `r ∈ (0, 1)` of
`r³ + r² - 1 = 0`, whether the parameters `s ∈ [0, 1]` for which some homeomorphism of
`{0, 1}^ℕ` carries the Bernoulli measure `μ(s)` to `μ(r)` are exactly `r, 1 - r, r², 1 - r²`.
They are. That these four occur is due to F. J. Navarro-Bermúdez and J. C. Oxtoby; here the
homeomorphism between `μ(r)` and `μ(r²)` substitutes the complete prefix codes
`{11, 0, 10}` and `{1, 01, 00}`, whose words have the same masses `r², r⁵, r⁶` because
`1 - r = r⁵` and `1 - r² = r³`. A homeomorphism makes each measure a continuous image of the
other, so the upper bound follows from the classification of mutual continuous images in
`TbeOp2156` (problem TBE-OP-2156).

The four known homeomorphic measures are due to Navarro-Bermúdez and Oxtoby,
*Four topologically equivalent measures in the Cantor space*, Proc. Amer. Math. Soc.
104 (1988), 859–860. See TBE-OP-2156 for the link to the exceptional-unit classification.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

private def flip (x : Stream) : Stream := fun i ↦ !(x i)

private def reflectTest : Test → Test
  | .leaf b => .leaf b
  | .fork l u => .fork (reflectTest u) (reflectTest l)

private theorem reflect_run (t : Test) (x : Stream) : (reflectTest t).run x = t.run (flip x) := by
  induction t generalizing x with
  | leaf => rfl
  | fork l u hl hu =>
    cases h : x 0 <;> simp [reflectTest, Test.run, flip, h, hu, hl] <;> rfl

private theorem reflect_mass (r : ℝ) (t : Test) : (reflectTest t).mass (1 - r) = t.mass r := by
  induction t with
  | leaf => rfl
  | fork l u hl hu =>
    simp only [reflectTest, Test.mass, hl, hu]
    ring

private theorem complement (r : ℝ) : BernoulliHomeomorphic r (1 - r) := by
  have hc : Continuous flip := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply i)
  have hi (x : Stream) : flip (flip x) = x := funext fun i ↦ Bool.not_not _
  let h : Stream ≃ₜ Stream :=
    { toFun := flip
      invFun := flip
      left_inv := hi
      right_inv := hi
      continuous_toFun := hc
      continuous_invFun := hc }
  exact ⟨h, pushforward_iff.mpr ⟨hc, fun t ↦ ⟨reflectTest t, reflect_run t, reflect_mass r t⟩⟩⟩

private theorem compose {r s p : ℝ} (h₁ : BernoulliHomeomorphic r s)
    (h₂ : BernoulliHomeomorphic s p) : BernoulliHomeomorphic r p := by
  obtain ⟨f, hf⟩ := h₁
  obtain ⟨g, hg⟩ := h₂
  refine ⟨g.trans f, pushforward_iff.mpr ⟨(g.trans f).continuous, fun t ↦ ?_⟩⟩
  obtain ⟨u, hu, hum⟩ := (pushforward_iff.mp hf).2 t
  obtain ⟨v, hv, hvm⟩ := (pushforward_iff.mp hg).2 u
  exact ⟨v, fun x ↦ (hv x).trans (hu (g x)), hvm.trans hum⟩

/-- The root of the cubic has exactly the four specified topologically equivalent parameters. -/
theorem proved : MauldinCantorMeasureEqClassPlasticRoot := by
  intro r hr0 hr1 hr
  have hs0 : 0 ≤ r ^ 2 := sq_nonneg _
  have hs1 : r ^ 2 ≤ 1 := by nlinarith [mul_nonneg hr0.le (sub_nonneg.mpr hr1.le)]
  have hrfl : BernoulliHomeomorphic r r :=
    ⟨Homeomorph.refl _, pushforward_iff.mpr ⟨continuous_id, fun t ↦ ⟨t, fun _ ↦ rfl, rfl⟩⟩⟩
  have hsq := Tile.square_homeomorphic hr
  ext s
  simp only [mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hs, hs', he⟩
    exact upper_bound hr0 hr1 hr hs hs' he
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨hr0.le, hr1.le, hrfl⟩
    · exact ⟨by linarith, by linarith, complement r⟩
    · exact ⟨hs0, hs1, hsq⟩
    · exact ⟨by linarith, by linarith, compose hsq (complement _)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1750
