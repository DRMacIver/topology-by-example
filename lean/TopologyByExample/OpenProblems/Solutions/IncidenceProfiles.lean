/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Spaces.NoncompactIncidence
import TopologyByExample.Theorems.CdhOrbits

/-!
# Three noncompact uniquely homogeneous spaces

The refinement preserves the translation action and has no other homeomorphisms.
We use the existing models for three countable torsion groups. Countable dense
homogeneity would force the space to be discrete, contradicting non-Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.IncidenceProfiles

open Spaces.Incidence HomeomorphismProfiles

variable (M : Model)

private theorem onto : Function.Surjective M.leftY := by
  intro f
  obtain ⟨a, ha⟩ := M.shiftY f
  exact ⟨a, Homeomorph.ext fun x ↦ (ha x).symm⟩

private theorem countHomeo : CountableHomeomorphismGroup M.Y :=
  ⟨(onto M).countable⟩

private theorem notCdh : ¬ CountableDenseHomogeneousSpace M.Y := by
  intro h
  have := M.sharpY
  have : DiscreteTopology M.Y := HomeoGroups.separable_cdh_uniquelyHomogeneous_discrete
  exact M.notT2Y inferInstance

private theorem periodicY (h : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup M.Y := by
  constructor
  intro f
  obtain ⟨a, rfl⟩ := onto M f
  exact (torsion M.sharp h).out (left M.S a)

private theorem commY (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup M.Y := by
  constructor
  intro f g
  obtain ⟨a, rfl⟩ := onto M f
  obtain ⟨b, rfl⟩ := onto M g
  exact Homeomorph.ext fun x ↦ DFunLike.congr_fun ((M.comm h).out (left M.S a) (left M.S b)) x

/-- TBE-OP-6252. Use the product of the symmetric group on three letters with
the countable elementary abelian 2-group. -/
public theorem op6252 : HomeomorphismProfile00101110011100001001000 := by
  refine ⟨periodic.Y, inferInstance, periodic.sharpY, periodic.noncompactY, periodic.notT2Y,
    inferInstance, countHomeo _, ?_, periodicY _ periodic_order, periodic.cogY, notCdh _⟩
  intro h
  obtain ⟨a, b, hn⟩ := periodic_noncomm
  have he := DFunLike.congr_fun (h.out (periodic.leftY b) (periodic.leftY a)) (periodic.pt 1)
  have he' : a * (b * 1) = b * (a * 1) := congrArg (fun x ↦ (periodic.old x).val) he
  exact hn (by simpa using he')

/-- TBE-OP-6263. The elementary abelian 3-group is not Boolean. -/
public theorem op6263 : HomeomorphismProfile00111110011100001001000 := by
  refine ⟨ternary.Y, inferInstance, ternary.sharpY, ternary.noncompactY, ternary.notT2Y,
    inferInstance, countHomeo _, commY _ ternary_comm, periodicY _ ternary_torsion,
    ?_, ternary.cogY, notCdh _⟩
  intro h
  apply ternary.nonbool ternary_nonbool
  constructor
  intro x y
  obtain ⟨f, hf, hg⟩ := h.out x y
  obtain ⟨a, rfl⟩ := onto ternary f
  exact ⟨left ternary.S a, hf, hg⟩

/-- TBE-OP-6265. In the Boolean group the translation from x to y also takes y to x. -/
public theorem op6265 : HomeomorphismProfile00111111011100001001000 := by
  have hc : AbelianHomeomorphismGroup boolean.Y := commY _ (mul_comm (G := V 2))
  have hb : BihomogeneousSpace boolean.Y := by
    constructor
    intro x y
    let b := (boolean.old y).val * (boolean.old x).val⁻¹
    refine ⟨boolean.leftY b, Point.ext ?_, Point.ext ?_⟩
    · exact show b * (boolean.old x).val = (boolean.old y).val by simp [b]
    change b * (boolean.old y).val = (boolean.old x).val
    rw [← boolean_inv b]
    simp [b, mul_assoc]
  exact ⟨boolean.Y, inferInstance, boolean.sharpY, boolean.noncompactY, boolean.notT2Y,
    inferInstance, countHomeo _, hc, HomeoGroups.bihomogeneous_abelian_torsion,
    hb, boolean.cogY, notCdh _⟩

end TopologyByExample.OpenProblems.Solutions.IncidenceProfiles
