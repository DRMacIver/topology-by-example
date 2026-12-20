/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphEars
public import TopologyByExample.Theorems.GraphRealisation
public import TopologyByExample.Theorems.CurveRankEuler
/-!
# Finite graphs from bounds on independent circles

Work backwards through the circles created by successive arc additions.
Each circle has a marked point missed by all subsequent members of this
reversed list. Their homology classes are linearly independent. A bound on
the length of such lists forces the construction to exhaust the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphRecognition

open CurveRank PolishSpaces CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- Bound on lists of circles in which each has a point missed by the later circles. -/
@[expose] def BoundedCircles (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ b : ℕ, ∀ (n : ℕ) (e : Fin n → C(Circle, X)) (z : Fin n → Circle),
    (∀ j, Injective (e j)) → (∀ i j, i < j → e i (z i) ∉ range (e j)) → n ≤ b

/-- Finite generation in degree one suffices to bound the lists. -/
theorem bound (ht : Test X) (R : Type) [CommRing R] [Nontrivial R]
    [Module.Finite R (SingularHomology R X 1)] : BoundedCircles X := by
  refine ⟨Module.finrank R (SingularHomology R X 1), fun n e z he hd ↦ ?_⟩
  simpa only [Fintype.card_fin] using marked_bound ht R e z he hd

/-- A unique circle image also bounds the lists. -/
theorem bound_of_unique (h : ∀ e f : C(Circle, X), Injective e → Injective f →
    range e = range f) : BoundedCircles X := by
  refine ⟨1, fun n e z he hd ↦ ?_⟩
  by_contra! hn
  let i : Fin n := ⟨0, by omega⟩
  let j : Fin n := ⟨1, hn⟩
  exact hd i j (show i.val < j.val from Nat.zero_lt_one)
    ((h _ _ (he i) (he j)).subset (mem_range_self _))

variable [Nontrivial X] [PreconnectedSpace X] [LocallyPathConnectedSpace X]

private theorem patch_of_bound (ht : Test X) (hc : ¬HasCutPoint X)
    (hb : BoundedCircles X) : Patch (univ : Set X) := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace
  by_contra hn
  have build (n : ℕ) : ∃ S : Set X, Patch S ∧ IsPathConnected S ∧ S.Nontrivial ∧
      ∃ (e : Fin n → C(Circle, X)) (z : Fin n → Circle),
        (∀ i, Injective (e i)) ∧ (∀ i, range (e i) ⊆ S) ∧
        ∀ i j, i < j → e i (z i) ∉ range (e j) := by
    induction n with
    | zero =>
      obtain ⟨x, y, hne⟩ := exists_pair_ne X
      obtain ⟨p⟩ := PathConnectedSpace.joined x y
      obtain ⟨q, hq, -⟩ := erase ht p hne
      exact ⟨range q, patch_range q hq, isPathConnected_range q.continuous,
        ⟨x, q.source_mem_range, y, q.target_mem_range, hne⟩, Fin.elim0, Fin.elim0,
        fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩
    | succ n ih =>
      obtain ⟨S, hs, hp, hx, e, z, he, hsub, hd⟩ := ih
      obtain ⟨U, hu, hp', hsu, f, hf, hf', w, hw⟩ :=
        extend ht hc hs hp hx (fun h ↦ hn (h ▸ hs))
      refine ⟨U, hu, hp', hx.mono hsu, Fin.cons f e, Fin.cons w z, ?_, ?_, ?_⟩
      · exact Fin.cases hf (fun i ↦ he i)
      · exact Fin.cases hf' (fun i ↦ (hsub i).trans hsu)
      · intro i j hij
        cases j using Fin.cases with
        | zero => exact (Fin.not_lt_zero i hij).elim
        | succ j =>
          cases i using Fin.cases with
          | zero => simpa only [Fin.cons_zero, Fin.cons_succ] using
              (show f w ∉ range (e j) from fun h ↦ hw (hsub j h))
          | succ i => simpa only [Fin.cons_succ] using hd i j (Fin.succ_lt_succ_iff.mp hij)
  obtain ⟨b, hb⟩ := hb
  obtain ⟨_, _, _, _, e, z, he, _, hd⟩ := build (b + 1)
  exact Nat.not_succ_le_self b (hb _ e z he hd)

/-- With either compact test, a bound on independent circles forces a connected,
locally path connected nondegenerate space without cut points to be a finite graph. -/
theorem finiteGraph (ht : Test X) (hc : ¬HasCutPoint X) (hb : BoundedCircles X) :
    ∃ G : FinGraph, Nonempty (X ≃ₜ G.Space) := by
  have hs := patch_of_bound ht hc hb
  have := hs.hausdorff ht
  exact hs.realisation

end TopologyByExample.GraphRecognition
