/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWDihedralBase

/-!
# The twisted two-sphere bundle over a circle

The simultaneous antipode on a circle and a two-sphere acts freely. Its orbit
space fibres over the circle by squaring the first coordinate. Going around
the circle once interchanges sheets and acts antipodally on the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTwisted

open Topology CWManifolds
open CWDihedral (S G casesG antipode antipode_ne antipode_antipode continuous_antipode
  flip_mul_flip flip_ne)

/-- The total space of the two-sheeted cover. -/
abbrev E := Circle × S

/-- The simultaneous antipode. -/
def twist (e : E) : E := (-e.1, antipode e.2)

/-- The simultaneous antipode is continuous. -/
theorem continuous_twist : Continuous twist :=
  continuous_fst.neg.prodMk (continuous_antipode.comp continuous_snd)

/-- The simultaneous antipode is involutive. -/
theorem twist_twist (e : E) : twist (twist e) = e :=
  Prod.ext (neg_neg e.1) (antipode_antipode e.2)

/-- The group of order two acts by the simultaneous antipode. -/
scoped instance action : MulAction G E where
  smul g e := if g = 1 then e else twist e
  one_smul e := ite_eq_left rfl
  mul_smul g h e := by
    change (if g * h = 1 then e else twist e) =
      if g = 1 then (if h = 1 then e else twist e)
      else twist (if h = 1 then e else twist e)
    rcases casesG g with rfl | rfl <;> rcases casesG h with rfl | rfl <;>
      simp [flip_mul_flip, flip_ne, twist_twist]

/-- The nonidentity element acts by the twist. -/
theorem flip_smul (e : E) : CWDihedral.flip • e = twist e := ite_eq_right flip_ne

scoped instance continuousAction : ContinuousConstSMul G E where
  continuous_const_smul g := by
    rcases casesG g with rfl | rfl
    · simp only [one_smul]
      exact continuous_id
    · simp only [flip_smul]
      exact continuous_twist

/-- The twisted sphere bundle. -/
abbrev B := Quotient (MulAction.orbitRel G E)

/-- The quotient identifying simultaneous antipodes. -/
def q : E → B := Quotient.mk _

/-- No element of the double cover is fixed by the nonidentity element. -/
theorem cover : IsQuotientCoveringMap q G := by
  have : ProperlyDiscontinuousSMul G E := ⟨fun _ _ ↦ Set.toFinite _⟩
  have : IsCancelSMul G E := by
    apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
    intro g e h
    rcases casesG g with rfl | rfl
    · rfl
    · rw [flip_smul] at h
      exact (antipode_ne e.2 (congrArg Prod.snd h)).elim
  exact isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

/-- The only identifications come from the simultaneous antipode. -/
theorem q_eq (e e' : E) : q e = q e' ↔ e = e' ∨ e = (-e'.1, antipode e'.2) := by
  rw [cover.apply_eq_iff_mem_orbit]
  constructor
  · rintro ⟨g, h⟩
    rcases casesG g with rfl | rfl
    · exact Or.inl (h.symm.trans (one_smul G e'))
    · exact Or.inr (h.symm.trans (flip_smul e'))
  · rintro (rfl | rfl)
    · exact ⟨1, one_smul G _⟩
    · exact ⟨CWDihedral.flip, flip_smul _⟩

/-- The orbit projection is continuous. -/
theorem continuous_q : Continuous q := cover.isCoveringMap.continuous

/-- The defining equivalence relation is closed. -/
theorem t2 : T2Space B := by
  rw [t2Space_iff_of_isOpenQuotientMap cover.isOpenQuotientMap]
  simp_rw [q_eq]
  exact (isClosed_eq continuous_fst continuous_snd).union
    (isClosed_eq continuous_fst (continuous_twist.comp continuous_snd))

/-- A continuous image of the compact product. -/
theorem compact : CompactSpace B := cover.surjective.compactSpace continuous_q

/-- Paths in the product join representatives of arbitrary orbits. -/
theorem pathConnected : PathConnectedSpace B := by
  have := sphere_simplyConnected
  have : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
  have : PathConnectedSpace Circle :=
    pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv
  exact cover.surjective.pathConnectedSpace continuous_q

/-- The bundle is connected. -/
theorem connected : PreconnectedSpace B := by
  have := pathConnected
  infer_instance

end TopologyByExample.CWTwisted
