/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.ZMod.Defs
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
public import TopologyByExample.Spaces.RealDirectSum

/-!
# TBE-OP-5106: admits a topological group structure, not compact-open, not strongly 2-homogeneous

We prove
`HomeomorphismGroupsRowMUA3x093NotCompactOpenHomeoGroupAndNotStrongly2HomoH86B25A`.
The witness is `RealDirectSum × ZMod 2` (with `ZMod 2` discrete). It is a topological group,
homeomorphic to `RealDirectSum ⊕ RealDirectSum`, so its homeomorphism group is not compact-open
topological and it is not strongly 2-homogeneous (connected nontrivial summands). A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5106

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

private local instance : TopologicalSpace (ZMod 2) := ⊥

private local instance : DiscreteTopology (ZMod 2) := ⟨rfl⟩

private local instance : IsTopologicalAddGroup (ZMod 2) where
  continuous_add := continuous_of_discreteTopology
  continuous_neg := continuous_of_discreteTopology

private abbrev Sp : Type := RealDirectSum × ZMod 2

private def equivSum : Sp ≃ₜ (RealDirectSum ⊕ RealDirectSum) where
  toFun p := if p.2 = 0 then Sum.inl p.1 else Sum.inr p.1
  invFun
    | Sum.inl x => (x, 0)
    | Sum.inr x => (x, 1)
  left_inv := by
    rintro ⟨x, i⟩
    fin_cases i <;> rfl
  right_inv := by
    rintro (x | x) <;> rfl
  continuous_toFun := by
    refine Continuous.if ?_ (continuous_inl.comp continuous_fst)
      (continuous_inr.comp continuous_fst)
    intro p hp
    have hcl : IsClopen {q : Sp | q.2 = (0 : ZMod 2)} :=
      (isClopen_discrete ({(0 : ZMod 2)} : Set (ZMod 2))).preimage continuous_snd
    rw [hcl.frontier_eq] at hp
    exact hp.elim
  continuous_invFun :=
    continuous_sum_dom.2 ⟨continuous_id.prodMk continuous_const,
      continuous_id.prodMk continuous_const⟩

private theorem admitsGroup : AdmitsTopologicalGroupStructure Sp := by
  let _ : Group Sp := inferInstanceAs (Group (Multiplicative Sp))
  refine ⟨inferInstance, ?_⟩
  exact
    { continuous_mul := continuous_add (M := Sp)
      continuous_inv := continuous_neg (G := Sp) }

private theorem not_compactOpen : ¬CompactOpenHomeoGroup Sp := by
  intro h
  have hsum : CompactOpenHomeoGroup (RealDirectSum ⊕ RealDirectSum) :=
    (TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff equivSum).1 h
  exact not_compactOpenHomeoGroup_sum_left RealDirectSum.not_compactOpenHomeoGroup hsum

private theorem not_s2h : ¬StronglyTwoHomogeneousSpace Sp := by
  intro h
  have hsum : StronglyTwoHomogeneousSpace (RealDirectSum ⊕ RealDirectSum) :=
    (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff equivSum).1 h
  have : PreconnectedSpace RealDirectSum := RealDirectSum.connectedSpace.toPreconnectedSpace
  have : Nontrivial RealDirectSum := RealDirectSum.nontrivial
  have : Nonempty RealDirectSum := RealDirectSum.nonempty
  exact not_s2h_sum_of_connected_nontrivial hsum

/-- TBE-OP-5106 holds, witnessed by `RealDirectSum × ZMod 2`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x093NotCompactOpenHomeoGroupAndNotStrongly2HomoH86B25A :=
  ⟨Sp, inferInstance, admitsGroup, not_compactOpen, not_s2h, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5106
