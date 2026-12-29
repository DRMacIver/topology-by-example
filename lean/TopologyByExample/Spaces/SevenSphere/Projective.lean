/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SevenSphere.ProjectiveSymmetry
import TopologyByExample.Spaces.SevenSphere.Rotation
import TopologyByExample.Theorems.CompactGroup.Lift
import TopologyByExample.Spaces.SevenSphere.Sphere

/-!
# Real projective seven-space is an H-space without a topological group structure

Octonion multiplication descends because it changes sign when either factor
changes sign. A compatible group structure would lift to the seven-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Function Topology

namespace TopologyByExample.SevenProjective

open SevenSphere

local notation "S" => EuclSphere 7

private theorem multiplication :
    ∃ m : C(Space × Space, Space), ∀ x y : S, m (q x, q y) = q (sphereMul (x, y)) := by
  let π : C(S × S, Space × Space) := ⟨Prod.map q q, cover.continuous.prodMap cover.continuous⟩
  have hp : IsQuotientMap π :=
    (cover.isOpenQuotientMap.prodMap cover.isOpenQuotientMap).isQuotientMap
  let r : C(S × S, Space) := ⟨q ∘ sphereMul, cover.continuous.comp continuous_sphereMul⟩
  have hr : FactorsThrough r π := by
    rintro ⟨x, y⟩ ⟨z, w⟩ h
    have hx : q x = q z := congrArg Prod.fst h
    have hy : q y = q w := congrArg Prod.snd h
    change q (sphereMul (x, y)) = q (sphereMul (z, w))
    rcases (q_eq x z).mp hx with hx | hx <;> rcases (q_eq y w).mp hy with hy | hy <;>
      rw [hx, hy] <;> simp only [sphereMul_neg_left, sphereMul_neg_right, q_neg]
  exact ⟨hp.lift r hr, fun x y ↦ DFunLike.congr_fun (hp.lift_comp r hr) (x, y)⟩

/-- Projective seven-space has a continuous multiplication with a strict two-sided unit. -/
public theorem admitsHSpaceStructure : AdmitsHSpaceStructure Space := by
  obtain ⟨m, hm⟩ := multiplication
  have h₁ : (m.comp <| (ContinuousMap.const Space (q unit)).prodMk <|
      ContinuousMap.id Space) = ContinuousMap.id Space := by
    refine ContinuousMap.ext fun x ↦ ?_
    obtain ⟨y, rfl⟩ := cover.surjective x
    exact (hm unit y).trans (congrArg q (unit_sphereMul y))
  have h₂ : (m.comp <| (ContinuousMap.id Space).prodMk <|
      ContinuousMap.const Space (q unit)) = ContinuousMap.id Space := by
    refine ContinuousMap.ext fun x ↦ ?_
    obtain ⟨y, rfl⟩ := cover.surjective x
    exact (hm y unit).trans (congrArg q (sphereMul_unit y))
  refine ⟨⟨{ hmul := m, e := q unit, hmul_e_e := ?_, eHmul := ?_, hmulE := ?_ }⟩⟩
  · exact (hm unit unit).trans (congrArg q (sphereMul_unit unit))
  · rw [h₁]
    exact ContinuousMap.HomotopyRel.refl _ _
  · rw [h₂]
    exact ContinuousMap.HomotopyRel.refl _ _

/-- A topological group structure would lift to the seven-sphere. -/
public theorem not_group : ¬AdmitsTopologicalGroupStructure Space := by
  have := SevenSphere.simplyConnectedSpace
  have := SevenSphere.cwComplexSpace
  have : LocallyPathConnectedSpace S := CWComplexes.cw_locallyPathConnected
  exact fun h ↦ sphere_not_group (admitsTopologicalGroupStructure_of_covering
    cover.isCoveringMap cover.surjective h)

end TopologyByExample.SevenProjective
