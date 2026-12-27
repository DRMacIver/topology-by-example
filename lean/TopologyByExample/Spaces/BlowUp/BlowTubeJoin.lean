/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeGhostSection
public import TopologyByExample.Spaces.BlowUp.BlowJoin
public import TopologyByExample.Spaces.BlowUp.BlowHandled
import TopologyByExample.Theorems.TinyBundle013
import all TopologyByExample.Theorems.BinaryHomology

/-!
# A face-complex retract of a connected sum

Join a space with a marked exterior to the manifold of disjoint face
pairs. A section of the first-face projection missing the top simplex
lifts over the joining cylinder, so the original face complex still
occurs as a retract.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.BlowUp.Around.Sum

open CWComplexes CWTube McCord LocalModels CWConnectedSum

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)] (r : ℕ)

attribute [local instance] compact_original t2_original path_original homogeneous_original

/-- The joining direction. Both exterior decompositions put a vertex there. -/
def mark : Boundary (2 * (m P r + 1)) :=
  ⟨fun _ ↦ 1, by
    have : NeZero (2 * (m P r + 1)) := ⟨by omega⟩
    simp⟩

/-- The face-pair simplices outside the open top simplex. -/
def rest : Outside (ball P r) :=
  simplexOutside (chamber P r) (chain_bound (core P r) (vertices P r))

variable {X : Type} [TopologicalSpace X] [T2Space X] {b : Ball X (m P r + 1)}
  (u : Outside b)

/-- The connected sum with the manifold of disjoint face pairs. -/
abbrev Space := u.Join (rest P r) (mark P r)

/-- Projection to the face complex through the pair manifold. -/
def project : C(Space P r u, Realization (Faces (core P r))) :=
  (Realization.map (CWTube.fst (core P r))).comp
    (CWConnectedSum.snd (u.attach (mark P r)) ((rest P r).attach (mark P r)))

/-- The realised section lies on the second end of the connected sum. -/
def sectionMap : C(Realization (Faces (core P r)), Space P r u) :=
  let s := Realization.map (ghostSection (core P r) (unused P r))
  let f : C(Realization (Faces (core P r)), exterior (ball P r)) :=
    ⟨fun x ↦ ⟨s x, ghostSection_exterior _ (unused P r) (vertices P r) (chamber P r)
      (chain_bound _ (vertices P r)) x⟩, s.continuous.subtype_mk _⟩
  (rightEnd (u.attach (mark P r)) ((rest P r).attach (mark P r))).comp f

theorem left_inverse : LeftInverse (project P r u) (sectionMap P r u) :=
  leftInverse_ghostSection (core P r) (unused P r)

/-- Asphericity of the connected sum forces asphericity of the starting
order complex. -/
theorem aspherical [AsphericalSpace (Space P r u)] : AsphericalSpace (Realization P) :=
  (asphericalSpace_iff_of_homotopyEquiv (flagsEquiv P _ (enough P r))).mp
    (asphericalSpace_of_retract (sectionMap P r u) (project P r u) (left_inverse P r u))

/-- Homology torsion of the starting complex survives in the sum. -/
theorem torsion [TorsionFreeHomologySpace (Space P r u)] :
    TorsionFreeHomologySpace (Realization P) :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv (flagsEquiv P _ (enough P r))).mp
    (retract_tf (sectionMap P r u) (project P r u) (left_inverse P r u) inferInstance)

theorem cw : CWComplexSpace (Space P r u) := u.cw_join _ _

theorem compact [CompactSpace X] : CompactSpace (Space P r u) :=
  CWConnectedSum.compact _ _

variable [CompactSpace X] [HomogeneousSpace X]

theorem chart (x : Space P r u) : At x (Fin (2 * (m P r + 1)) → ℝ) :=
  (u.chart_join _ _).out x

theorem manifold : Manifold false (Space P r u) := u.manifold_join _ _

variable [PreconnectedSpace X]

theorem path : PathConnectedSpace (Space P r u) := u.path_join _ _

theorem homogeneous : HomogeneousSpace (Space P r u) := u.homogeneous_join _ _

end TopologyByExample.BlowUp.Around.Sum
