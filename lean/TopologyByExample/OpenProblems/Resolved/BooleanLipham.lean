/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Admissions
public import TopologyByExample.Spaces.BooleanLipham.Main
public import TopologyByExample.Axioms.Independence.CH

/-!
# Two existence questions on biconnected groups under CH

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.LiphamGroup

open Cardinal CardinalCharacteristics FrontierMined

/-- The biconnected group under CH, with sharp homogeneity and no
dispersion point. -/
theorem group_of_ch (h : continuum.{0} = ℵ₁) :
    ∃ (G : Type) (_ : TopologicalSpace G) (_ : AddCommGroup G), IsTopologicalAddGroup G ∧
      T2Space G ∧ Nontrivial G ∧ BiconnectedSpace G ∧ (∀ x : G, x + x = 0) ∧
      ¬HasDispersionPoint G ∧ UniquelyHomogeneousSpace G := by
  obtain ⟨G,t,a,tg,t2,nt,b,e,nd,u,_⟩ := BooleanLipham.exists_group
    ((ch_implies_meagreCoveringNumber_eq_aleph_one h).trans h.symm)
  exact ⟨G,t,a,tg,t2,nt,b,e,nd,u⟩

/-- TBE-OP-11259 has a positive answer under CH. -/
theorem lipham_unique (h : continuum.{0} = ℵ₁) : LiphamUniquelyHomogeneous := by
  obtain ⟨G,t,_,_,_,nt,b,_,nd,u⟩ := group_of_ch h
  exact ⟨G,t,inferInstance,nt,b,nd,u⟩

/-- TBE-OP-11260 has a positive answer under CH. -/
theorem lipham_boolean (h : continuum.{0} = ℵ₁) : BiconnectedBooleanGroup := by
  obtain ⟨G,t,a,tg,t2,nt,b,e,_⟩ := group_of_ch h
  exact ⟨G,t,a,tg,t2,nt,b,e⟩

/-- Reuse the existing consistency certificate for CH. -/
def chConsistent : Forcing.ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  Forcing.chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.LiphamGroup
