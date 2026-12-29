/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Dichotomy

/-!
# Analytic topologies give a neighborhood dichotomy

Fix a point and restrict the space of codes to the closed set of parameters
whose open sets contain it. Membership of each point is a closed condition
on the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

open QagtPartQ3

/-- Use the usual Baire space topology on the parameter, independently of the
topology of the underlying space. -/
theorem parametric {X : Type} [TopologicalSpace X]
    (φ : (ℕ → ℕ) → X → Bool) (hc : Continuous φ)
    (he : range φ = {f | IsOpen {i | f i = true}}) (x : X) :
    Dichotomy x := by
  classical
  have closed (i : X) : IsClosed {p | φ p i = true} :=
    (isClosed_singleton (x := true)).preimage ((continuous_apply i).comp hc)
  let Y := {p | φ p x = true}
  have : PolishSpace Y := (closed x).polishSpace
  refine Codes.dichotomy (Y := Y) (U := fun p ↦ {i | φ p.val i = true})
    (fun p ↦ ?_) (fun z ↦ (closed z).preimage continuous_subtypeVal) (fun V hv ↦ ?_)
  · have h : φ p.val ∈ range φ := mem_range_self _
    rw [he] at h
    exact IsOpen.mem_nhds h p.property
  obtain ⟨W, hsub, ho, hx⟩ := mem_nhds_iff.mp hv
  let f (i : X) : Bool := decide (i ∈ W)
  have hf : {i | f i = true} = W := by ext; simp [f]
  have hm : f ∈ range φ := by
    rw [he]
    change IsOpen {i | f i = true}
    rwa [hf]
  obtain ⟨p, hp⟩ := hm
  rw [← hp] at hf
  exact ⟨⟨p, show x ∈ {i | φ p i = true} from hf.symm ▸ hx⟩, hf.subset.trans hsub⟩

private abbrev ordinary : TopologicalSpace (ℕ → ℕ) := inferInstance

/-- In the catalogue predicate the given topology on the natural numbers
also enters the parameter product. A continuous parametrization for that
product is continuous for ordinary Baire space. -/
private theorem forget (t : TopologicalSpace ℕ) :
    Continuous[ordinary, Pi.topologicalSpace] (id : (ℕ → ℕ) → ℕ → ℕ) := by
  refine (@continuous_pi_iff _ _ _ ordinary (fun _ ↦ t) _).mpr fun i ↦ ?_
  rw [continuous_def]
  intro V _
  have hi := @continuous_apply ℕ (fun _ ↦ ℕ) (fun _ ↦ instTopologicalSpaceNat) i
  rw [continuous_def] at hi
  exact hi V (@isOpen_discrete ℕ instTopologicalSpaceNat _ V)

/-- Each point of an analytic topology satisfies the dichotomy. -/
theorem analytic_dichotomy (t : TopologicalSpace ℕ) (ha : IsAnalyticTopNat t) (x : ℕ) :
    @Dichotomy ℕ t x := by
  rcases ha with he | ⟨φ, hc, he⟩
  · have h : (fun _ : ℕ ↦ true) ∈ {f : ℕ → Bool | @IsOpen ℕ t {i | f i = true}} := by
      change IsOpen {i : ℕ | true = true}
      simp
    rw [he] at h
    contradiction
  refine parametric φ ?_ he x
  rw [continuous_def]
  intro V hv
  have hi := forget t
  rw [continuous_def] at hi
  exact hi _ (hc.isOpen_preimage _ hv)

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
