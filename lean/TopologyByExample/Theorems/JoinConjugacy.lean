/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JoinTests
public import TopologyByExample.Theorems.JoinInterpolation

/-!
# Changing tests by a group automorphism

An intertwiner lifts term by term to a topological group isomorphism.
This applies in particular to the shears between independent tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.FrechetJoin

open OpenProblems.Solutions.OkunevProduct

variable {L G I : Type} [AddCommGroup L] [AddCommGroup G] [TopologicalSpace G]

/-- Apply an automorphism to every entry of an eventually constant sequence. -/
def mapSeq (a : L ≃+ L) (e : Egrp L) : Egrp L :=
  ⟨(a e.val.1, fun n ↦ toDisc (a (ofDisc (terms e n)))), by
    obtain ⟨m, hm⟩ := e.property
    exact ⟨m, fun n hn ↦ congrArg a (hm n hn)⟩⟩

/-- Applying the inverse to the transformed sequence recovers the original. -/
theorem mapSeq_inverse (a : L ≃+ L) (e : Egrp L) :
    mapSeq a.symm (mapSeq a e) = e := by
  apply injective_snd
  funext n
  exact congrArg toDisc (a.symm_apply_apply (ofDisc (terms e n)))

/-- The change of letters is a group automorphism. -/
def liftEquiv (a : L ≃+ L) : Egrp L ≃+ Egrp L where
  toFun := mapSeq a
  invFun := mapSeq a.symm
  left_inv := mapSeq_inverse a
  right_inv := mapSeq_inverse a.symm
  map_add' e f := by
    apply injective_snd
    funext n
    exact congrArg toDisc (a.map_add (ofDisc (terms e n)) (ofDisc (terms f n)))

/-- An intertwiner gives a continuous change of alphabet. -/
theorem mapSeq_continuous {h k : L →+ G} (a : L ≃+ L) (ha : ∀ l, k (a l) = h l) :
    Continuous[tested h, tested k] (mapSeq a) := by
  let := tested h
  obtain ⟨hv, ht, _⟩ := tested_continuous h
  apply continuous_induced_rng.mpr
  change Continuous fun e ↦ (k (a e.val.1), terms (mapSeq a e))
  have hf : Continuous fun e : Egrp L ↦ k (a e.val.1) := by
    simp only [ha]
    exact hv
  refine hf.prodMk (continuous_pi fun n ↦ ?_)
  have hf' : Continuous (fun x : Disc L ↦ toDisc (a (ofDisc x))) :=
    continuous_of_discreteTopology
  exact hf'.comp ((continuous_apply n).comp ht)

/-- Two tested topologies are conjugate by a shear. -/
theorem conjugate (G : Type) [AddCommGroup G] [TopologicalSpace G] (A B : Set I) :
    ∃ e : Egrp (Letters I G) ≃+ Egrp (Letters I G),
      Continuous[tested (test A), tested (test B)] e ∧
      Continuous[tested (test B), tested (test A)] e.symm := by
  refine ⟨liftEquiv (shear A B), mapSeq_continuous _ (test_shear A B), ?_⟩
  apply mapSeq_continuous
  intro z
  rw [← test_shear A B, AddEquiv.apply_symm_apply]

end TopologyByExample.FrechetJoin
