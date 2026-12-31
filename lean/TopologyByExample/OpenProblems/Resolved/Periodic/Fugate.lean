/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Periodic.Action
public import TopologyByExample.OpenProblems.Resolved.Periodic.Sequence
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A periodic fixed-point-free homeomorphism of a contractible continuum

Use the product on complex pairs to obtain an equivariant, null-homotopic
self-map of the boundary of the bidisc. The sequence construction then
gives a contractible compact metric space and a homeomorphism whose sixth
iterate is the identity, without a fixed point. This answers TBE-OP-1598.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Resolved.Periodic

open NormedSpace HoustonAndNadlerContinua

/-- Radial projection onto the boundary of the bidisc. -/
def radial (x : Pair) (h : x ≠ 0) : Shell :=
  ⟨NormedSpace.normalize x, by simpa using norm_normalize h⟩

private theorem cont_radial {X : Type} [TopologicalSpace X] {f : X → Pair}
    (hf : Continuous f) (hn : ∀ x, f x ≠ 0) :
    Continuous fun x ↦ radial (f x) (hn x) := by
  apply Continuous.subtype_mk
  exact (hf.norm.inv₀ (fun x ↦ norm_ne_zero_iff.mpr (hn x))).smul hf

/-- The normalized quaternion product on the boundary. -/
def selfMap (x : Shell) : Shell :=
  radial (triple x.val) ((triple_moves Subtype.val continuous_subtypeVal shell_ne).left_ne x)

theorem equivariant (x : Shell) : selfMap (generator x) = generator (selfMap x) := by
  apply Subtype.ext
  change NormedSpace.normalize (triple (rotate x.val)) =
    rotate (NormedSpace.normalize (triple x.val))
  rw [triple_rotate, normalize_rotate]

/-- The normalized product contracts to a single point of the sphere. -/
theorem null_homotopy :
    ∃ p : Shell, ∃ H : Shell × unitInterval → Shell, Continuous H ∧
      (∀ x, H (x, 0) = selfMap x) ∧ ∀ x, H (x, 1) = p := by
  have h₀ : ((1, 0) : Pair) ≠ 0 := by simp [Prod.ext_iff]
  obtain ⟨H, hc, hn, ha, hb⟩ := triple_moves Subtype.val continuous_subtypeVal shell_ne
  refine ⟨radial _ h₀, fun v ↦ radial (H v.swap) (hn v.2 v.1),
    cont_radial (hc.comp continuous_swap) (fun v ↦ hn v.2 v.1), ?_, ?_⟩
  · intro x
    exact Subtype.ext (congrArg NormedSpace.normalize (ha x))
  intro x
  apply Subtype.ext
  change NormedSpace.normalize (H (1, x)) = NormedSpace.normalize ((1, 0) : Pair)
  have h : H (1, x) = (weight x.val) ^ 3 • ((1, 0) : Pair) := by
    rw [hb]
    simp [Prod.smul_mk, Complex.real_smul]
  rw [h, normalize_smul_of_pos (pow_pos (weight_pos (shell_ne x)) _)]

/-- Fugate's question on periodic homeomorphisms of contractible metric continua. -/
theorem op1598 : ¬ FugateContractiblePeriodicHomeoFpp := by
  obtain ⟨p, H, hc, h₀, h₁⟩ := null_homotopy
  exact obstruction generator generator_continuous generator_six generator_free
    selfMap equivariant p H hc h₀ h₁

assert_standard_axioms op1598

end TopologyByExample.OpenProblems.Resolved.Periodic
