/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Spaces.NoncompactIncidence
import TopologyByExample.Theorems.IncidenceRealisation

/-!
# Three noncompact uniquely homogeneous spaces

The refinement preserves the translation action and has no other homeomorphisms.
We use the existing models for three countable torsion groups. Countable dense
homogeneity would force the space to be discrete, contradicting non-Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.IncidenceProfiles

open Spaces.Incidence HomeomorphismProfiles

/-- TBE-OP-6252. Use the product of the symmetric group on three letters with
the countable elementary abelian 2-group. -/
public theorem op6252 : HomeomorphismProfile00101110011100001001000 := by
  refine ⟨periodic.Y, inferInstance, periodic.sharpY, periodic.noncompactY, periodic.notT2Y,
    inferInstance, periodic.countableHomeomorphismGroup_Y, ?_, periodic.torsion_Y periodic_order,
    periodic.cogY, periodic.not_cdh_Y⟩
  intro h
  obtain ⟨a, b, hn⟩ := periodic_noncomm
  have he := DFunLike.congr_fun (h.out (periodic.leftY b) (periodic.leftY a)) (periodic.pt 1)
  have he' : a * (b * 1) = b * (a * 1) := congrArg (fun x ↦ (periodic.old x).val) he
  exact hn (by simpa using he')

/-- TBE-OP-6263. The elementary abelian 3-group is not Boolean. -/
public theorem op6263 : HomeomorphismProfile00111110011100001001000 := by
  refine ⟨ternary.Y, inferInstance, ternary.sharpY, ternary.noncompactY, ternary.notT2Y,
    inferInstance, ternary.countableHomeomorphismGroup_Y, ternary.abelian_Y ternary_comm,
    ternary.torsion_Y ternary_torsion, ?_, ternary.cogY, ternary.not_cdh_Y⟩
  intro h
  apply ternary.nonbool ternary_nonbool
  constructor
  intro x y
  obtain ⟨f, hf, hg⟩ := h.out x y
  obtain ⟨a, rfl⟩ := ternary.leftY_surjective f
  exact ⟨left ternary.S a, hf, hg⟩

/-- TBE-OP-6265. In the Boolean group the translation from x to y also takes y to x. -/
public theorem op6265 : HomeomorphismProfile00111111011100001001000 := by
  have hc : AbelianHomeomorphismGroup boolean.Y := boolean.abelian_Y (mul_comm (G := V 2))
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
    inferInstance, boolean.countableHomeomorphismGroup_Y, hc,
    HomeoGroups.bihomogeneous_abelian_torsion, hb, boolean.cogY, boolean.not_cdh_Y⟩

end TopologyByExample.OpenProblems.Solutions.IncidenceProfiles
