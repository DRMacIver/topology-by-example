/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactRigidity
public import TopologyByExample.Spaces.CayleyCompactTranslation
public import TopologyByExample.Spaces.RigidSlots.Compact

/-!
# Topology and orbit counts of compact Cayley graphs

Ordinary arrows form a dense connected subset. A full square contains at
most one point from each orbit, which suffices to exclude both finitely
many orbits and countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


open Cardinal

namespace Diagram

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E] (D : Diagram B E)
  [CompactSpace E] [T2Space E] [T2Space B]

omit [CompactSpace E] [T2Space E] [T2Space B] in
private theorem uncountable_edge (e : E) : ¬(range (D.put e)).Countable := by
  intro h
  have hu : Countable RigidSquare :=
    countable_univ_iff.mp (countable_of_injective_of_countable_image
      (D.put_injective e).injOn (by rwa [image_univ]))
  have hc : Countable I := puncture_injective.countable
  have he := mk_le_aleph0_iff.mpr hc
  rw [mk_Icc_real zero_lt_one] at he
  exact aleph0_lt_continuum.not_ge he

variable [TotallyDisconnectedSpace E] [TotallyDisconnectedSpace B] [CompactSpace B]

private theorem fixed_edge (e : E) (h : D.Point ≃ₜ D.Point) (x : D.Point)
    (hx : x ∈ range (D.put e)) (hy : h x ∈ range (D.put e)) : h x = x := by
  obtain ⟨f, ht, -, hf⟩ := D.preserves h e
  obtain ⟨z, rfl⟩ := hx
  obtain ⟨y, hy⟩ := hy
  rw [hf] at hy ⊢
  rcases (D.put_eq _ _ _ _).mp hy with ⟨rfl, rfl⟩ | ⟨i, rfl, rfl, -⟩
  · rfl
  rw [← hy]
  simp [pin, ht]

theorem orbits (e : E) : ¬FinitelyManyOrbitsSpace D.Point :=
  OrbitSlot.not_finitelyManyOrbitsSpace (D.fixed_edge e)
    (fun h ↦ D.uncountable_edge e h.countable)

theorem not_cdh [SecondCountableTopology E] (e : E) :
    ¬CountableDenseHomogeneousSpace D.Point :=
  OrbitSlot.not_countableDenseHomogeneousSpace (D.fixed_edge e) (D.uncountable_edge e)

end Diagram

namespace Orbit

variable {G B : Type} [Group G] [TopologicalSpace B] (A : Orbit G B)
  [CompactSpace B] [T2Space B]

theorem connected : PreconnectedSpace A.Space := by
  let := RigidSquare.preconnectedSpace
  let D := A.diagram
  let R (g k : G) (j : Bits) := range (D.put (A.arrow g k j))
  let S := {z | ∃ g k j, z ∈ R g k j}
  have hs : IsPreconnected S := by
    apply isPreconnected_of_forall (D.vertex false (A.incl 1))
    intro z hz
    obtain ⟨g, k, j, hj⟩ := hz
    have sub (a b : G) (l : Bits) : R a b l ⊆ S :=
      fun _ hx ↦ ⟨a, b, l, hx⟩
    have hc (a : G) : IsPreconnected (R a k j) :=
      isPreconnected_range (D.continuous_put _)
    have hm (a : G) : D.vertex true (A.incl k) ∈ R a k j :=
      ⟨_, D.put_pin true _⟩
    exact ⟨_, union_subset (sub 1 k j) (sub g k j), Or.inl ⟨_, D.put_pin false _⟩,
      Or.inr hj, (hc 1).union _ (hm 1) (hm g) (hc g)⟩
  constructor
  refine hs.subset_closure (subset_univ _) ?_
  intro z _
  obtain ⟨⟨e, x⟩, rfl⟩ := D.surj z
  have ht : Continuous (fun f ↦ D.put f x) :=
    D.quotient.continuous.comp (continuous_id.prodMk continuous_const)
  apply closure_mono (s := (fun f ↦ D.put f x) '' range
    (fun p : G × G × Bits ↦ A.arrow p.1 p.2.1 p.2.2))
  · rintro _ ⟨_, ⟨⟨a, b, l⟩, rfl⟩, rfl⟩
    exact ⟨a, b, l, mem_range_self x⟩
  exact image_closure_subset_closure_image ht (mem_image_of_mem _ (A.dense_arrows e))

theorem orbits [TotallyDisconnectedSpace B] : ¬FinitelyManyOrbitsSpace A.Space :=
  A.diagram.orbits (A.arrow 1 1 (fun _ ↦ false))

theorem not_cdh [TotallyDisconnectedSpace B] [SecondCountableTopology B] :
    ¬CountableDenseHomogeneousSpace A.Space :=
  A.diagram.not_cdh (A.arrow 1 1 (fun _ ↦ false))

theorem metrizable [SecondCountableTopology B] : MetrizableSpace A.Space :=
  A.diagram.metrizable

end Orbit

end TopologyByExample.Cayley.Compact
