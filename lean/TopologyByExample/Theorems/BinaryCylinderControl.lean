/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart01
import Mathlib.Tactic.TypeStar
import Mathlib.Tactic.Linarith

/-!
# Countably many tests in a binary cube

For an arbitrary function from a binary cube into a pseudometric space,
choose a countable set of coordinates for each error tolerance.
At points of small oscillation, any cylinder consistent on these
coordinates contains a point with nearby image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BinaryCylinder

variable {A : Type*}

/-- A finite test on a binary vector. -/
abbrev Test (A : Type*) := Finset A × Set A

/-- All binary vectors with prescribed answers to the test. -/
def cell (p : Test A) : Set (Set A) := {x | ∀ i ∈ p.1, i ∈ x ↔ i ∈ p.2}

/-- A disjoint family of cylinders is countable. -/
theorem countable {S : Set (Test A)} (hs : S.PairwiseDisjoint cell) : S.Countable := by
  classical
  have hf (n : ℕ) : {p ∈ S | p.1.card = n}.Finite := by
    by_contra! hn
    obtain ⟨x, hx⟩ := BingExampleG.compatible_of_bounded Prod.snd n hn Prod.fst
      fun _ h ↦ le_of_eq h.2
    apply hx
    apply Set.Subsingleton.finite
    exact fun _ hp _ hq ↦ not_ne_iff.mp fun h ↦ disjoint_left.mp
      (hs hp.1.1 hq.1.1 h) hp.2 hq.2
  have hc : (⋃ n : ℕ, {p ∈ S | p.1.card = n}).Countable :=
    countable_iUnion fun n ↦ (hf n).countable
  apply hc.mono
  intro p hp
  simp [hp]

private theorem meet {p q : Test A} (h : ∀ i ∈ p.1, i ∈ q.1 → (i ∈ p.2 ↔ i ∈ q.2)) :
    (cell p ∩ cell q).Nonempty := by
  classical
  refine ⟨{i | if i ∈ p.1 then i ∈ p.2 else i ∈ q.2}, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · simp [hi]
  · by_cases hp : i ∈ p.1
    · simpa [hp] using h i hp hi
    simp [hp]

variable {Y : Type*} [PseudoMetricSpace Y]

/-- A countable set of coordinates controls the oscillation test for every cylinder.
No continuity of the function away from the tested points is needed. -/
theorem control (f : Set A → Y) (e : ℝ) :
    ∃ C : Set A, C.Countable ∧ ∀ (x : Set A) (F : Finset A) (p : Test A),
      (∀ z ∈ cell (F, x), dist (f z) (f x) ≤ e) →
      (∀ i ∈ p.1, i ∈ C → (i ∈ x ↔ i ∈ p.2)) →
      ∃ y ∈ cell p, dist (f y) (f x) ≤ 3 * e := by
  classical
  let good (p : Test A) := ∀ y ∈ cell p, ∀ z ∈ cell p, dist (f y) (f z) ≤ 2 * e
  let P := {S : Set (Test A) | (∀ p ∈ S, good p) ∧ S.PairwiseDisjoint cell}
  obtain ⟨S, hS⟩ := zorn_subset P fun D hd hc ↦
    ⟨⋃₀ D, ⟨fun p ⟨T, ht, hp⟩ ↦ (hd ht).1 _ hp,
      (pairwise_sUnion hc.directedOn).mpr fun T ht ↦ (hd ht).2⟩, fun T ht ↦ subset_sUnion_of_mem ht⟩
  let C : Set A := ⋃ p ∈ S, (p.1 : Set A)
  refine ⟨C, (countable hS.prop.2).biUnion fun p _ ↦ p.1.countable_toSet,
    fun x F p he hp ↦ ?_⟩
  let r : Test A := (F ∪ p.1.filter (· ∈ C), x)
  have hr (z) (hz : z ∈ cell r) : dist (f z) (f x) ≤ e :=
    he z fun i hi ↦ hz i (Finset.mem_union_left _ hi)
  have hg : good r := by
    intro y hy z hz
    linarith [hr y hy, hr z hz, dist_triangle_right (f y) (f z) (f x)]
  obtain ⟨q, hq, z, hz, hz'⟩ : ∃ q ∈ S, (cell r ∩ cell q).Nonempty := by
    by_contra! hn
    have hd (q : Test A) (hq : q ∈ S) : Disjoint (cell r) (cell q) :=
      disjoint_iff_inter_eq_empty.mpr (hn q hq)
    have hm : r ∈ S := by
      apply hS.le_of_ge (y := insert r S) _ (subset_insert _ _) (mem_insert _ _)
      constructor
      · rintro q (rfl | h)
        exacts [hg, hS.prop.1 _ h]
      · exact hS.prop.2.insert fun q h _ ↦ hd q h
    have hx : x ∈ cell r := fun _ _ ↦ Iff.rfl
    exact disjoint_left.mp (hd r hm) hx hx
  obtain ⟨y, hyp, hyq⟩ := meet (p := p) (q := q) (by
    intro i hip hiq
    have hi : i ∈ C := mem_iUnion₂.mpr ⟨q, hq, hiq⟩
    have hir : i ∈ r.1 := Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hip, hi⟩)
    exact (hp i hip hi).symm.trans ((hz i hir).symm.trans (hz' i hiq)))
  exact ⟨y, hyp, (dist_triangle _ (f z) _).trans (by
    linarith [hS.prop.1 q hq y hyq z hz', hr z hz])⟩

end TopologyByExample.BinaryCylinder
