/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphRecognition
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import all TopologyByExample.Theorems.CurveRankEuler
import all TopologyByExample.Theorems.DendriteDetection
import all TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Theorems.PeanoRecognitionExtraCircle
import Mathlib.Data.Finset.Sort

/-!
# Graph recognition using a single first homology group

Under either compact test, a connected locally path connected space with
more than one point and no cut point is a finite graph or has a sequence
of circle maps independent in first homology over every coefficient ring.
A rank bound of one over any nonzero commutative ring forces the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample

open PolishSpaces CWComplexes

namespace CurveRank

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The image of the circle generator in degree one. -/
noncomputable def circleClass (R : Type) [CommRing R] (e : C(Circle, X)) :
    SingularHomology R X 1 := cycleClass R e

/-- A family with a marked point on each circle missed by all later circles
gives independent homology classes. No finiteness of the index order is required. -/
theorem independent_circles (ht : Test X) {ι : Type*} [LinearOrder ι]
    (R : Type) [CommRing R] (e : ι → C(Circle, X)) (z : ι → Circle)
    (he : ∀ i, Injective (e i)) (hd : ∀ i j, i < j → e i (z i) ∉ range (e j)) :
    LinearIndependent R (fun i ↦ circleClass R (e i)) := by
  rw [linearIndependent_iff_linearIndepOn_finset]
  intro s
  let b := s.orderIsoOfFin rfl
  apply (linearIndependent_equiv b.toEquiv).mp
  exact independent ht R (fun i ↦ e (b i)) (fun i ↦ z (b i))
    (fun i ↦ he _) fun i j hij ↦ hd _ _ (b.strictMono hij)

/-- With first homology of rank at most one, every injective circle map
takes values in the image of every other one. -/
theorem subset_of_rank_le_one (ht : Test X) (R : Type) [CommRing R] [Nontrivial R]
    (hr : Module.rank R (SingularHomology R X 1) ≤ 1) (e f : C(Circle, X))
    (he : Injective e) (hf : Injective f) : range e ⊆ range f := by
  rintro _ ⟨z, rfl⟩
  by_contra hn
  let c : Bool → C(Circle, X) := fun i ↦ if i then f else e
  have hi (i : Bool) : Injective (c i) := by cases i <;> assumption
  have hs (i j : Bool) (hij : i < j) : c i z ∉ range (c j) := by
    cases i <;> cases j <;> first | exact hn | contradiction
  have hl := (independent_circles ht R c (fun _ ↦ z) hi hs).cardinal_lift_le_rank
  have hl' := hl.trans (lift_le.mpr hr)
  simp at hl'

end CurveRank

namespace GraphRecognition

open CurveRank

variable {X : Type*} [TopologicalSpace X] [Nontrivial X] [PreconnectedSpace X]
  [LocallyPathConnectedSpace X]

/-- Outside the finite graph case we can mark a point on each of a sequence
of injective circle maps avoiding all the previous images. -/
theorem marked_sequence (ht : Test X) (hc : ¬HasCutPoint X)
    (hn : ¬∃ G : FinGraph, Nonempty (X ≃ₜ G.Space)) :
    ∃ (e : ℕ → C(Circle, X)) (z : ℕ → Circle), (∀ i, Injective (e i)) ∧
      ∀ i j, i < j → e j (z j) ∉ range (e i) := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace
  let P := {S : Set X // Patch S ∧ IsPathConnected S ∧ S.Nontrivial}
  have step (S : P) : ∃ U : P, S.val ⊆ U.val ∧ ∃ e : C(Circle, X),
      Injective e ∧ range e ⊆ U.val ∧ ∃ z, e z ∉ S.val := by
    have hproper : S.val ≠ Set.univ := by
      intro h
      have hu : Patch (Set.univ : Set X) := h ▸ S.property.1
      have := hu.hausdorff ht
      exact hn hu.realisation
    obtain ⟨U, hu, hp, hsu, he⟩ :=
      extend ht hc S.property.1 S.property.2.1 S.property.2.2 hproper
    exact ⟨⟨U, hu, hp, S.property.2.2.mono hsu⟩, hsu, he⟩
  choose nextP hnext e he hsub z hz using step
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  obtain ⟨p⟩ := PathConnectedSpace.joined x y
  obtain ⟨q, hq, -⟩ := erase ht p hne
  let A : P := ⟨range q, patch_range q hq, isPathConnected_range q.continuous,
    x, q.source_mem_range, y, q.target_mem_range, hne⟩
  let S : ℕ → P := Nat.rec A (fun _ ↦ nextP)
  have hm : Monotone (fun n ↦ (S n).val) :=
    monotone_nat_of_le_succ fun n ↦ hnext (S n)
  exact ⟨e ∘ S, z ∘ S, fun i ↦ he _, fun i j hij h ↦
    hz (S j) (hm (show i + 1 ≤ j from hij) (hsub (S i) h))⟩

/-- Unless the space is a finite graph the same sequence works over every ring. -/
theorem independent_sequence (ht : Test X) (hc : ¬HasCutPoint X)
    (hn : ¬∃ G : FinGraph, Nonempty (X ≃ₜ G.Space)) :
    ∃ e : ℕ → C(Circle, X), (∀ i, Injective (e i)) ∧ ∀ (R : Type) [CommRing R],
      LinearIndependent R (fun i ↦ circleClass R (e i)) := by
  obtain ⟨e, z, he, hd⟩ := marked_sequence ht hc hn
  refine ⟨e, he, fun R _ ↦ ?_⟩
  exact independent_circles ht (ι := ℕᵒᵈ) R e z he fun i j hij ↦ hd j i hij

/-- A finite cardinal rank of first homology for one ring suffices. -/
theorem graph_of_rank_lt_aleph0 (ht : Test X) (hc : ¬HasCutPoint X)
    (R : Type) [CommRing R] [Nontrivial R] (hr : Module.rank R (SingularHomology R X 1) < ℵ₀) :
    ∃ G : FinGraph, Nonempty (X ≃ₜ G.Space) := by
  by_contra hn
  obtain ⟨_, _, h⟩ := independent_sequence ht hc hn
  exact hr.not_ge (by simpa using (h R).cardinal_lift_le_rank)

/-- In particular, finite generation in degree one suffices. -/
theorem graph_of_fg_first (ht : Test X) (hc : ¬HasCutPoint X)
    (R : Type) [CommRing R] [Nontrivial R] [Module.Finite R (SingularHomology R X 1)] :
    ∃ G : FinGraph, Nonempty (X ≃ₜ G.Space) :=
  finiteGraph ht hc (bound ht R)

/-- Rank at most one over a single nonzero commutative ring already forces a circle. -/
theorem circle_of_rank_le_one (ht : Test X) (hc : ¬HasCutPoint X)
    (R : Type) [CommRing R] [Nontrivial R] (hr : Module.rank R (SingularHomology R X 1) ≤ 1) :
    Nonempty (X ≃ₜ Circle) := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨G, ⟨g⟩⟩ := graph_of_rank_lt_aleph0 ht hc R (hr.trans_lt one_lt_aleph0)
  have : T2Space X := g.isEmbedding.t2Space
  obtain ⟨e, he⟩ := contains_circle_of_no_cutPoint hc
  have hs : Surjective e := by
    by_contra hn
    obtain ⟨f, hf, hne, -⟩ := extra_circle hc e he hn
    exact hne (subset_of_rank_le_one ht R hr f e hf he)
  let b := Equiv.ofBijective e ⟨he, hs⟩
  exact ⟨(e.continuous.homeoOfEquivCompactToT2 (f := b)).symm⟩

end GraphRecognition

end TopologyByExample
