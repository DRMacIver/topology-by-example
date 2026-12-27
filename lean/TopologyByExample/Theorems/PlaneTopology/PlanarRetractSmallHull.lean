/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Analysis.Normed.Module.FilledHull
public import TauCetiPlane.Topology.ConnectedComponents

/-!
# Small filled hulls inside a set with finitely many holes

Choose one representative in each complementary component. Around a
point of the set a small closed ball misses every representative. Any
subset contained in that ball has its entire filled hull in the ball.
It cannot enclose a point of the complement without enclosing the
representative of that component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Metric Set TauCeti Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite set meeting all the components of a subspace. -/
theorem exists_finite_meeting_components (S : Set X) [Finite (ConnectedComponents S)] :
    ∃ R ⊆ S, R.Finite ∧ ∀ x ∈ S, (connectedComponentIn S x ∩ R).Nonempty := by
  choose p hp using fun i : ConnectedComponents S ↦ i.carrierIn_nonempty
  refine ⟨range p, ?_, finite_range p, fun x hx ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact i.carrierIn_subset (hp i)
  · let i := ConnectedComponents.mk (⟨x, hx⟩ : S)
    exact ⟨p i, (ConnectedComponents.carrierIn_mk ⟨x, hx⟩).le (hp i), mem_range_self i⟩

variable [Bornology X]

/-- Filling the bounded complementary components is idempotent. -/
theorem filledHull_idempotent (A : Set X) : filledHull (filledHull A) = filledHull A := by
  refine Subset.antisymm ?_ subset_filledHull
  intro x hx
  by_contra hn
  have hxa : x ∈ Aᶜ := fun h ↦ hn (subset_filledHull h)
  have hsub : connectedComponentIn Aᶜ x ⊆ (filledHull A)ᶜ :=
    fun _ hy hyf ↦ hn ((mem_filledHull_iff_of_mem_connectedComponentIn hy).mp hyf)
  exact hn (mem_filledHull_iff.mpr ((mem_filledHull_iff.mp hx).subset
    (isPreconnected_connectedComponentIn.subset_connectedComponentIn
      (mem_connectedComponentIn hxa) hsub)))

/-- If the filled hull of a subset misses a representative of each
complementary component of the larger set, it stays inside that set. -/
theorem filledHull_subset_of_meeting_components {A K R : Set X} (ha : A ⊆ K)
    (hr : ∀ x ∈ Kᶜ, (connectedComponentIn Kᶜ x ∩ R).Nonempty)
    (hd : filledHull A ⊆ Rᶜ) : filledHull A ⊆ K := by
  intro x hx
  by_contra hn
  obtain ⟨y, hy, hyr⟩ := hr x hn
  have hy' := connectedComponentIn_mono x (compl_subset_compl.mpr ha) hy
  exact hd ((mem_filledHull_iff_of_mem_connectedComponentIn hy').mpr hx) hyr

/-- A closed ball of nonnegative radius has no bounded complementary
components. -/
theorem filledHull_closedBall_of_nonneg {E : Type*} [SeminormedAddCommGroup E]
    [NormedSpace ℝ E] (x : E) {r : ℝ} (hr : 0 ≤ r) :
    filledHull (closedBall x r) = closedBall x r := by
  rw [← filledHull_sphere x hr, filledHull_idempotent]

/-- In a real normed space, subsets sufficiently close to a given
point do not leave the original set on filling, provided that set has
only finitely many complementary components. -/
theorem exists_nhds_filledHull_subset {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K : Set E} [Finite (ConnectedComponents ↥(Kᶜ))] {x : E} (hx : x ∈ K) :
    ∃ U ∈ 𝓝 x, ∀ A ⊆ K, A ⊆ U → filledHull A ⊆ K := by
  obtain ⟨R, hr, hf, hm⟩ := exists_finite_meeting_components Kᶜ
  have hxr : x ∈ Rᶜ := fun h ↦ hr h hx
  obtain ⟨r, hp, hsub⟩ :=
    nhds_basis_closedBall.mem_iff.mp (hf.isClosed.isOpen_compl.mem_nhds hxr)
  refine ⟨_, closedBall_mem_nhds _ hp, fun A ha hu ↦
    filledHull_subset_of_meeting_components ha hm ((filledHull_mono hu).trans ?_)⟩
  exact (filledHull_closedBall_of_nonneg x hp.le).le.trans hsub

end TopologyByExample
