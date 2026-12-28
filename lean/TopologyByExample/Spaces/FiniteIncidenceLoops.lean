/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteIncidenceCovers
public import TopologyByExample.Theorems.PseudocircleRetractions

/-!
# Independent loops in a finite incidence space

A pair and a triple containing that pair give a retract isomorphic
to the pseudocircle. Choosing pairs with a fixed first vertex and
distinct second vertices rules out finite generation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FiniteIncidence

open Pseudocircle Point

variable {X : Type} (e : ℕ ↪ X)

open Classical in
private def pair (n : ℕ) : Face (fun _ : Finset X ↦ True) :=
  ⟨{e 0, e (n + 2)}, by simp, trivial⟩

open Classical in
private def triple (n : ℕ) : Face (fun _ : Finset X ↦ True) :=
  ⟨{e 0, e (n + 2), e 1}, by simp, trivial⟩

private def circle (n : ℕ) : Pseudocircle → Full X
  | a₀ => face (pair e n)
  | a₁ => face (triple e n)
  | b₀ => vertex (e (n + 2))
  | b₁ => vertex (e 0)

open Classical in
private def retract (n : ℕ) : Full X → Pseudocircle
  | face s => if s = pair e n then a₀ else a₁
  | vertex x => if x = e (n + 2) then b₀ else b₁

private theorem circle_mono (n : ℕ) : Monotone (circle e n) := by
  rintro x y (rfl | h)
  · exact le_rfl
  cases x <;> cases y <;> simp [IsLow] at h
  all_goals exact Or.inr (by simp [circle, incident, pair, triple])

private theorem retract_mono (n : ℕ) : Monotone (retract e n) := by
  rintro x y (rfl | h)
  · exact le_rfl
  cases x <;> cases y <;> try contradiction
  simp only [retract]
  split <;> split <;> decide

private theorem retract_circle (n : ℕ) : Function.LeftInverse (retract e n) (circle e n) := by
  have h : triple e n ≠ pair e n := by
    intro he
    have hm : e 1 ∈ (triple e n).val := by simp [triple]
    rw [he] at hm
    simp [pair] at hm
  intro x
  cases x <;> simp [retract, circle, h]

/-- Pairs of vertices admitting a common third vertex supply enough
retractions to preclude finitely generated fundamental groups. -/
theorem not_finitelyGenerated_of_infinite (X : Type) [Infinite X] :
    ¬ FinitelyGeneratedFundamentalGroupSpace (Full X) := by
  let e := Infinite.natEmbedding X
  let high (n : ℕ) : Full X := vertex (e (n + 2))
  refine PseudocircleRetractions.not_finitelyGenerated (vertex (e 0))
    (fun n ↦ ⟨retract e n, Topology.IsUpperSet.monotone_iff_continuous.mp (retract_mono e n)⟩)
    (fun n ↦ ⟨circle e n, Topology.IsUpperSet.monotone_iff_continuous.mp (circle_mono e n)⟩)
    (retract_circle e) (fun n ↦ ?_) high (fun n z h ↦ ?_) fun z ↦ ?_
  · have h : circle e n a₁ ≤ vertex (e 0) := Or.inr (by simp [circle, incident, triple])
    exact ((Topology.IsUpperSet.specializes_iff_le.mpr h).joinedIn (mem_univ _) (mem_univ _)).joined
  · change retract e n z = b₀ at h
    cases z <;> simp only [retract] at h <;> split at h <;> try contradiction
    exact congrArg vertex ‹_ = e (n + 2)›
  have hi : Function.Injective high := by
    intro i j h
    exact Nat.add_right_cancel (e.injective (vertex.inj h))
  exact ⟨Ici z, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici z),
    self_mem_Ici, (finite_above z).preimage hi.injOn⟩

/-- The incidence space on the reals has a fundamental group with
no finite generating set. -/
theorem not_finitelyGenerated : ¬ FinitelyGeneratedFundamentalGroupSpace RealSpace :=
  not_finitelyGenerated_of_infinite ℝ

end TopologyByExample.FiniteIncidence
