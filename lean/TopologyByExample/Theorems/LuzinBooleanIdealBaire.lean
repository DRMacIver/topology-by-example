/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinBooleanIdeal
public import TopologyByExample.Theorems.PointGames

/-!
# A stationary strong Choquet strategy for ideal agreement topologies

A decreasing sequence of cylinders has a common point. Each bit that
is ever prescribed has just one possible value. A reply can therefore
depend on the current pointed neighbourhood alone, without any countable
completeness hypothesis on the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean.Ideal

variable {ι : Type*} {I : Order.Ideal (Set ι)} [TopologicalSpace (Set ι)]

private theorem isOpen_window (h : Agreement I) {A : Set ι} (hA : A ∈ I) (s : Set ι) :
    IsOpen (window s A) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ (h x).mem_iff.mpr ⟨A, hA, ?_⟩
  exact fun _ hy i hi ↦ (hy i hi).trans (hx i hi)

omit [TopologicalSpace (Set ι)] in
private theorem meet_windows (x A : ℕ → Set ι) (h : Antitone fun n ↦ window (x n) (A n)) :
    ∃ y, ∀ n, y ∈ window (x n) (A n) := by
  refine ⟨⋃ n, x n ∩ A n, fun n i hi ↦ ?_⟩
  refine ⟨fun h' ↦ ?_, fun hm ↦ mem_iUnion.mpr ⟨n, hm, hi⟩⟩
  obtain ⟨m, hx, hm⟩ := mem_iUnion.mp h'
  have ha (n) : x n ∈ window (x n) (A n) := fun _ _ ↦ Iff.rfl
  rcases le_total n m with he | he
  · exact (h he (ha m) i hi).mp hx
  exact (h he (ha n) i hm).mpr hx

/-- An open reply determined by the marked neighbourhood, with no dependence
on past choices or the inning. -/
theorem stationary (h : Agreement I) :
    ∃ R : Set ι × Set (Set ι) → Set (Set ι),
      (∀ p, p.2 ∈ 𝓝 p.1 → IsOpen (R p) ∧ p.1 ∈ R p ∧ R p ⊆ p.2) ∧
      ∀ p : ℕ → Set ι × Set (Set ι), (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
        (∀ n, (p (n + 1)).2 ⊆ R (p n)) → ∃ x, ∀ n, x ∈ (p n).2 := by
  classical
  let P := Set ι × Set (Set ι)
  have shrink (p : P) : ∃ A : Set ι, p.2 ∈ 𝓝 p.1 → A ∈ I ∧ window p.1 A ⊆ p.2 := by
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨A, ha, hs⟩ := (h p.1).mem_iff.mp hp
      exact ⟨A, fun _ => ⟨ha, hs⟩⟩
    exact ⟨∅, fun he => (hp he).elim⟩
  choose A ha using shrink
  refine ⟨fun p => window p.1 (A p), fun p hp =>
    ⟨isOpen_window h (ha p hp).1 p.1, fun _ _ => Iff.rfl, (ha p hp).2⟩, ?_⟩
  intro p hp hn
  obtain ⟨y, hy⟩ := meet_windows (fun n => (p n).1) (fun n => A (p n))
    (antitone_nat_of_succ_le fun n => (ha _ (hp (n + 1))).2.trans (hn n))
  exact ⟨y, fun n => (ha _ (hp n)).2 (hy n)⟩

/-- Strong Choquet without any tallness assumption. -/
theorem stronglyChoquet (h : Agreement I) : StronglyChoquetSpace (Set ι) := by
  obtain ⟨R, hr, hw⟩ := stationary h
  exact ⟨fun _ _ p => R p, fun _ _ p hp =>
    ⟨(hr p hp).1.mem_nhds (hr p hp).2.1, (hr p hp).2.2⟩, hw⟩

/-- The topology of agreement on any ideal is Baire. -/
theorem baire (h : Agreement I) : BaireSpace (Set ι) :=
  have := stronglyChoquet h
  StronglyChoquetSpace.baire

end TopologyByExample.LuzinBoolean.Ideal
