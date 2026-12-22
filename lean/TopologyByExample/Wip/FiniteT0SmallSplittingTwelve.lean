/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0SmallSplittingBeat
public import TopologyByExample.Wip.FiniteT0SmallSplittingCones
public import TopologyByExample.Wip.FiniteT0SmallSplittingCount
public import TopologyByExample.Wip.FiniteT0SmallSplittingRectangles
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free fundamental groups through twelve points

This proves the fundamental group assertion of Cianci and Ottina,
*Poset splitting and minimality of finite models*, Theorem 5.7
(arXiv:1512.06088), for connected finite orders. After beat reduction,
an upper and a lower cone either suffice for a two-colour splitting or
the pairs of extrema missed by the middle points form a rectangle cover.
The cardinality bound forces an exact tiling. Pairing the middle points
then gives two cones on each side, with at most one point of intersection
on each side.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open EdgePath Set

variable {X : Type} [PartialOrder X] [Finite X]

private theorem cone_inter (degree : ∀ x : X, ¬ IsMax x → ¬ IsMin x →
    2 ≤ {a : X | IsMax a ∧ x ≤ a}.ncard) {u v : X} (hu : ¬ IsMin u)
    (h : ({a : X | IsMax a ∧ u ≤ a} ∩ {a : X | IsMax a ∧ v ≤ a}).Subsingleton) :
    (Ici u ∩ Ici v).Subsingleton := by
  have mx (y : X) (hy : y ∈ Ici u ∩ Ici v) : IsMax y := by
    by_contra hn
    have d := degree y hn (fun hm ↦ hu (hm.mono hy.1))
    have s : {a : X | IsMax a ∧ y ≤ a}.Subsingleton := fun _ ha _ hb ↦
      h ⟨⟨ha.1, le_trans hy.1 ha.2⟩, ⟨ha.1, le_trans hy.2 ha.2⟩⟩
        ⟨⟨hb.1, le_trans hy.1 hb.2⟩, ⟨hb.1, le_trans hy.2 hb.2⟩⟩
    have := ncard_le_one_iff_subsingleton.mpr s
    omega
  exact fun y hy z hz ↦ h ⟨⟨mx y hy, hy.1⟩, ⟨mx y hy, hy.2⟩⟩
    ⟨⟨mx z hz, hz.1⟩, ⟨mx z hz, hz.2⟩⟩

private theorem split_core {G : Type} [Group G] {L : Edge X → G}
    (hc : Nat.card X ≤ 12)
    (degree : ∀ x : X, ¬ IsMax x → ¬ IsMin x →
      2 ≤ {a : X | IsMax a ∧ x ≤ a}.ncard ∧ 2 ≤ {b : X | IsMin b ∧ b ≤ x}.ncard)
    (hL : IsCocycle L) : Splits L := by
  let A := {x : X | IsMax x}
  let B := {x : X | IsMin x ∧ ¬ IsMax x}
  let C := {x : X | ¬ IsMax x ∧ ¬ IsMin x}
  let U (x : X) := {a : X | IsMax a ∧ x ≤ a}
  let D (x : X) := {b : X | IsMin b ∧ b ≤ x}
  by_cases mid : C.Nonempty
  · have ab : Disjoint A B := disjoint_left.mpr fun _ ha hb ↦ hb.2 ha
    have abc : Disjoint (A ∪ B) C := disjoint_left.mpr fun _ h hx ↦
      h.elim hx.1 (fun hb ↦ hx.2 hb.1)
    have size : A.ncard + B.ncard + C.ncard ≤ 12 := by
      rw [← ncard_union_eq ab, ← ncard_union_eq abc]
      exact (ncard_le_ncard (subset_univ _)).trans ((ncard_univ X).le.trans hc)
    have hu (x : X) (hx : x ∈ C) : U x ⊆ A ∧ 2 ≤ (U x).ncard :=
      ⟨fun _ ha ↦ ha.1, (degree x hx.1 hx.2).1⟩
    have hd (x : X) (hx : x ∈ C) : D x ⊆ B ∧ 2 ≤ (D x).ncard :=
      ⟨fun _ hb ↦ ⟨hb.1, fun hm ↦ hx.1 (hm.mono hb.2)⟩, (degree x hx.1 hx.2).2⟩
    by_contra bad
    have cov : ∀ a ∈ A, ∀ b ∈ B, ∃ x ∈ C, a ∉ U x ∧ b ∉ D x := by
      intro a ha b hb
      by_contra miss
      apply bad
      apply split_of_cones hL a b
      intro x nx ny
      by_contra! h
      exact miss ⟨x, ⟨nx, ny⟩, fun e ↦ h.2 e.2, fun e ↦ h.1 e.2⟩
    obtain ⟨ma, mb, mc, hu', hd', cov'⟩ := tight_rectangles A B C U D size mid hu hd cov
    obtain ⟨u, v, w, z, eq, up, down⟩ := rectangles A B C U D ma mb mc hu' hd' cov'
    have um : u ∈ C := by rw [eq]; simp
    have wm : w ∈ C := by rw [eq]; simp
    exact bad (split_of_pairs u v w z (fun x nx ny ↦ eq ▸ (show x ∈ C from ⟨nx, ny⟩))
      (cone_inter (fun x nx ny ↦ (degree x nx ny).1) um.2 up)
      (cone_inter (X := Xᵒᵈ) (fun x nx ny ↦ (degree x ny nx).2) wm.1 down) L)
  · exact split_of_stars ∅ ∅ (fun x nx ny ↦ (mid ⟨x, nx, ny⟩).elim)
      ⟨fun _ ↦ 1, fun _ h ↦ h.elim⟩ ⟨fun _ ↦ 1, fun _ h ↦ h.elim⟩

/-- Every cocycle on an order of at most twelve points has a two-colour splitting. -/
theorem splits_le_twelve {G : Type} [Group G] {L : Edge X → G}
    (hc : Nat.card X ≤ 12) (hL : IsCocycle L) : Splits L :=
  splits_of_reduction (fun h d hl ↦ split_core h d hl) hc hL

/-- The fundamental group of a connected finite order of at most twelve points is free. -/
theorem free_le_twelve [TopologicalSpace X] [Topology.IsUpperSet X] [PreconnectedSpace X]
    (hc : Nat.card X ≤ 12) (x : X) : IsFreeGroup (FundamentalGroup X x) :=
  free_of_splits x (fun hL ↦ splits_le_twelve hc hL)

assert_standard_axioms free_le_twelve

end TopologyByExample.FinitePoset.SmallSplitting
