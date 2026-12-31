/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.TinyBundle027
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Separating points of small normal developable spaces

Use a binary code for the members of each discrete closed family
in a network. Each bit gives two closed sets by taking subunions.
To separate a point outside one of these sets, use the union of all
cells at a second level disjoint from the set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open Cardinal

variable {X : Type*} [TopologicalSpace X]

/-- A network made of discrete closed layers, indexed at each layer
by points of the space. -/
theorem layers [Develop.Developable X] :
    ∃ F : (ℕ × ℕ) → X → Set X, (∀ n i, IsClosed (F n i)) ∧
      (∀ n, IsDiscreteFamily (F n)) ∧
      ∀ (x : X) U, IsOpen U → x ∈ U → ∃ n i, x ∈ F n i ∧ F n i ⊆ U := by
  obtain ⟨V, ho, hb⟩ := Develop.Developable.out (X := X)
  let D : Development X :=
    { cover n := range (V n)
      isOpen := fun n ↦ forall_mem_range.mpr fun x ↦ (ho n x).1
      sUnion_eq := fun n ↦ eq_univ_of_forall fun x ↦
        mem_sUnion.mpr ⟨_, mem_range_self x, (ho n x).2⟩
      refines := fun x U hu hx ↦ by
        obtain ⟨n, hn⟩ := hb x U (hu.mem_nhds hx)
        exact ⟨n, forall_mem_range.mpr hn⟩ }
  choose F hf hd hs he using fun n ↦ D.exists_discrete_closed_refinement (V n)
    (fun x ↦ (ho n x).1) (fun x ↦ ⟨x, (ho n x).2⟩)
  refine ⟨fun n ↦ F n.1 n.2, fun n ↦ hf _ _, fun n ↦ hd _ _, fun x U hu hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb x U (hu.mem_nhds hx)
  obtain ⟨m, i, hi⟩ := mem_iUnion₂.mp (he n ▸ mem_univ x : x ∈ ⋃ m, ⋃ i, F n m i)
  exact ⟨(n, m), i, hi, (hs n m i).trans (hn i (hs n m i hi))⟩

variable [Develop.Developable X] [T1Space X]

omit [TopologicalSpace X] [Develop.Developable X] [T1Space X] in
private theorem binary (hc : #X ≤ 𝔠) :
    ∃ e : X → ℕ → Bool, Injective e := by
  classical
  obtain ⟨f⟩ : Nonempty (X ↪ Set ℕ) := Cardinal.lift_mk_le'.mp (by
    simpa only [mk_set_nat, lift_continuum, lift_id'] using hc)
  refine ⟨fun x k ↦ decide (k ∈ f x), fun x y he ↦ f.injective ?_⟩
  ext k
  simpa using congrFun he k

/-- Countably many closed sets distinguish every ordered pair of
distinct points. -/
theorem separating_closed (hc : #X ≤ 𝔠) :
    ∃ B : ((ℕ × ℕ) × ℕ × Bool) → Set X, (∀ i, IsClosed (B i)) ∧
      ∀ x y : X, x ≠ y → ∃ i, x ∈ B i ∧ y ∉ B i := by
  obtain ⟨F, hf, hd, hn⟩ := layers (X := X)
  obtain ⟨e, he⟩ := binary hc
  refine ⟨fun j ↦ ⋃ i ∈ {i | e i j.2.1 = j.2.2}, F j.1 i,
    fun j ↦ (hd _).isClosed_biUnion (hf _) _, fun x y hxy ↦ ?_⟩
  obtain ⟨n, i, hx, hs⟩ := hn x {y}ᶜ isClosed_singleton.isOpen_compl hxy
  have hu : ∃ k, ∀ j, y ∈ F n j → e j k ≠ e i k := by
    by_cases h : ∃ j, y ∈ F n j
    · obtain ⟨j, hj⟩ := h
      have hne : e j ≠ e i := fun h ↦ hs (he h ▸ hj) rfl
      obtain ⟨k, hk⟩ := not_forall.mp (mt funext hne)
      refine ⟨k, fun l hl ↦ ?_⟩
      obtain rfl : j = l := by
        by_contra h
        exact disjoint_left.mp ((hd n).pairwiseDisjoint h) hj hl
      exact hk
    exact ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  obtain ⟨k, hk⟩ := hu
  refine ⟨(n, k, e i k), mem_iUnion₂.mpr ⟨i, rfl, hx⟩, fun h ↦ ?_⟩
  obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp h
  exact hk j hy hj

/-- Every normal T₁ developable space of cardinality at most the
continuum admits a continuous injection into a countable power of
the line. -/
theorem separating_functions [NormalSpace X] (hc : #X ≤ 𝔠) :
    ∃ f : X → ℕ → ℝ, Continuous f ∧ Injective f := by
  obtain ⟨F, hf, hd, hn⟩ := layers (X := X)
  obtain ⟨B, hb, hs⟩ := separating_closed hc
  let G i n := ⋃ j ∈ {j | Disjoint (B i) (F n j)}, F n j
  have hg i n : IsClosed (G i n) := (hd n).isClosed_biUnion (hf n) _
  have hd' i n : Disjoint (B i) (G i n) := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hy
    exact disjoint_left.mp hj hx h
  choose f hf₀ hf₁ _ using fun i n ↦
    exists_continuous_zero_one_of_isClosed (hb i) (hg i n) (hd' i n)
  obtain ⟨e, he⟩ := exists_surjective_nat (((ℕ × ℕ) × ℕ × Bool) × ℕ × ℕ)
  refine ⟨fun x k ↦ f (e k).1 (e k).2 x, continuous_pi fun k ↦ (f _ _).continuous,
    fun x y h ↦ ?_⟩
  by_contra hxy
  obtain ⟨i, hx, hy⟩ := hs x y hxy
  obtain ⟨n, j, hj, ht⟩ := hn y (B i)ᶜ (hb i).isOpen_compl hy
  have hy' : y ∈ G i n :=
    mem_iUnion₂.mpr ⟨j, disjoint_left.mpr fun _ ha hb ↦ ht hb ha, hj⟩
  obtain ⟨k, hk⟩ := he (i, n)
  have h' : f i n x = f i n y := by simpa only [hk] using congrFun h k
  exact zero_ne_one ((hf₀ i n hx).symm.trans (h'.trans (hf₁ i n hy')) : (0 : ℝ) = 1)

end TopologyByExample.ChartDiagonal
