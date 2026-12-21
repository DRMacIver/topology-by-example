/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.RigidContinuumCube.Connected
import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.HomogeneousCutLine
import TopologyByExample.Operators.Product

/-!
# Rigid path components over the pseudo-arc

The path components of the product are copies of the rigid continuum cube.
Every homeomorphism therefore preserves the second coordinate. On the base,
the fixed-point property of the pseudo-arc gives an invariant fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RigidPathComponents

open Spaces.RigidContinuumCube HomeoGroups PolishSpaces

private noncomputable abbrev A := PseudoArcConstruction.Space

attribute [local instance] compactSpace t2Space preconnectedSpace
  PseudoArcConstruction.totallyPathDisconnectedSpace pseudoArc_homogeneous

private instance : PathPreconnectedSpace Space := by
  have : ContractibleSpace unitInterval := unitInterval_contractible
  have : ContractibleSpace ContinuumCube := pi_contractibleSpace
  exact RigidAttachment.pathPreconnectedSpace

private instance : SeparableSpace Space := by
  refine ⟨_, ?_, RigidAttachment.dense_treeBranchPts continuumCubeProdDenseSeq_dense⟩
  let J := {x : ℕ × ℕ // RigidAttachment.IsTreeBranch x.1 x.2}
  let f (j : J) := RigidAttachment.treeBranchPt continuumCubeProdDenseSeq
    j.val.1 j.val.2 j.property
  refine (countable_range f).mono ?_
  rintro _ ⟨n, k, hk, rfl⟩
  exact ⟨⟨(n, k), hk⟩, rfl⟩

private theorem fiber (e : A × Space ≃ₜ A × Space) (a : A) (p q : Space) :
    (e (a, p)).1 = (e (a, q)).1 :=
  TotallyPathDisconnectedSpace.eq_of_joined _ _ ((PathPreconnectedSpace.joined p q).map
    (e.continuous.fst.comp (continuous_const.prodMk continuous_id)))

private theorem inv (e : A × Space ≃ₜ A × Space) (a : A) (p : Space) :
    (e (a, p)).2 = p := by
  let b := (e (a, p)).1
  let g : Space ≃ₜ Space := {
    toFun x := (e (a, x)).2
    invFun y := (e.symm (b, y)).2
    left_inv := by
      intro x
      change (e.symm ((e (a, p)).1, (e (a, x)).2)).2 = x
      rw [fiber e a p x, Prod.mk.eta, e.symm_apply_apply]
    right_inv := by
      intro y
      have h : (e.symm (b, y)).1 = a :=
        (fiber e.symm b y (e (a, p)).2).trans (congrArg Prod.fst (e.symm_apply_apply (a, p)))
      change (e (a, (e.symm (b, y)).2)).2 = y
      rw [← h, Prod.mk.eta, e.apply_symm_apply]
    continuous_toFun := e.continuous.snd.comp (continuous_const.prodMk continuous_id)
    continuous_invFun := e.symm.continuous.snd.comp (continuous_const.prodMk continuous_id) }
  exact congrArg (fun k : Space ≃ₜ Space ↦ k p) (rigidSpace.out g)

private theorem many : ¬FinitelyManyOrbitsSpace (A × Space) := by
  intro h
  have := h.out
  let f : Quotient (homeoOrbitSetoid (A × Space)) → Space :=
    Quotient.lift Prod.snd (by
      rintro ⟨a, p⟩ _ ⟨e, rfl⟩
      exact (inv e a p).symm)
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  have hs : Function.Surjective f := fun p ↦ ⟨Quotient.mk _ (a, p), rfl⟩
  have : Uncountable Space := HomogeneousCut.uncountable
  have := Finite.of_surjective f hs
  exact _root_.not_finite Space

private theorem not_cdh : ¬CountableDenseHomogeneousSpace (A × Space) := by
  intro h
  have : Uncountable Space := HomogeneousCut.uncountable
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (A × Space)
  obtain ⟨p, _, hp⟩ := not_subset.mp fun he ↦ not_countable_univ ((hc.image Prod.snd).mono he)
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  obtain ⟨e, he⟩ := h.out D (insert (a, p) D) hc hd (hc.insert _) (hd.mono (subset_insert _ _))
  obtain ⟨⟨x, y⟩, hy, hxy⟩ : (a, p) ∈ e '' D := he.symm ▸ mem_insert _ _
  exact hp ⟨(x, y), hy, (inv e x y).symm.trans (congrArg Prod.snd hxy)⟩

/-- TBE-OP-11554 holds for the product of the pseudo-arc with the rigid continuum cube. -/
public theorem op11554 : FrontierMined.HomeomorphismObstructionRowMUA11554 := by
  refine ⟨A × Space, inferInstance, inferInstance, ?_, many, ⟨?_⟩, not_cdh, inferInstance,
    inferInstance, inferInstance, ?_⟩
  · intro h
    have : FiniteHomeomorphismGroup A := (prod_finiteHomeo_reflects (X := A) (Y := Space)).1
    have : Uncountable A := HomogeneousCut.uncountable
    have : Finite A := homogeneous_finiteHomeo_finite
    exact _root_.not_finite A
  · intro e
    obtain ⟨p⟩ := (inferInstance : Nonempty Space)
    obtain ⟨a, ha⟩ := pseudoArc_fixedPointProperty.out (fun a ↦ (e (a, p)).1)
      (e.continuous.fst.comp (continuous_id.prodMk continuous_const))
    exact ⟨(a, p), Prod.ext ha (inv e a p)⟩
  · intro h
    have : MetrizableSpace Space := (metrizableSpace_prod_iff.mp h).2
    exact not_seqCompactSpace inferInstance

end TopologyByExample.OpenProblems.Resolved.RigidPathComponents
