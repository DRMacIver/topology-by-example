/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Plans
public import TopologyByExample.Theorems.AlphaProductsRecursion
public import TopologyByExample.Theorems.FrechetProductConverse
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Realizing additional α₁.₅ requirements on a matrix

If one can take infinite subunions outside the bounding ultrafilter
on a class of arrays, the matrix can satisfy cofinite selection on
that class, while retaining a strongly Fréchet countable power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics

/-- Common features of the separating examples. -/
structure Witness (X : Type) [TopologicalSpace X] : Prop where
  /-- Countably many points suffice. -/
  countable : Countable X
  /-- All distinct points can be separated. -/
  hausdorff : T2Space X
  /-- There is precisely one nonisolated point. -/
  almostDiscrete : AlmostDiscreteSpace X
  /-- Even the full countable power admits strong Fréchet selection. -/
  strong : StronglyFrechetUrysohn (ℕ → X)
  /-- Disjoint arrays admit cofinite capture on infinitely many rows. -/
  half : Space .half X
  /-- Full cofinite capture fails. -/
  not_one : ¬Space .one X

variable {u : Ultrafilter D} {m : Data}

private theorem hausdorff (m : Data) : T2Space (PowerMatrices.Point m) := by
  have := PowerMatrices.t1 m
  constructor
  intro x y h
  by_cases hx : x = ((0, 0) : D)
  · have hy : IsOpen {y} := fun he ↦ (h (hx.trans he)).elim
    exact ⟨{y}ᶜ, {y}, isClosed_singleton.isOpen_compl, hy, h, rfl, disjoint_compl_left⟩
  have ho : IsOpen {x} := fun he ↦ (hx (Eq.symm he)).elim
  exact ⟨{x}, {x}ᶜ, ho, isClosed_singleton.isOpen_compl, rfl, h.symm, disjoint_compl_right⟩

/-- Any realization of an ultrafilter plan has the required separation
and countable power properties. -/
theorem witness (hu : Bound u) (hm : m.plan = hu.plan) : Witness (PowerMatrices.Point m) :=
  ⟨inferInstance, hausdorff m, PowerMatrices.almostDiscrete m,
    StronglyFrechetUrysohn.countable_power (frechet_power m),
    positive_of_plan m hm, negative_of_plan m hm⟩

/-- An array made from finite groups of standard rows witnesses
failure at the corner when every proposed selection belongs to the
bounding ultrafilter. -/
theorem obstruction (hu : Bound u) (hm : m.plan = hu.plan) {P : (ℕ → Set D) → Prop}
    {s : ℕ → Set D} (hp : P s) (hi : ∀ n, (s n).Infinite)
    (hc : ∀ n, s n ⊆ ⋃ i ∈ Iic n, row i) (hd : ∀ A, Captures s A .half → A ∈ u) :
    ¬ HalfFor (X := PowerMatrices.Point m) (0, 0) P := by
  intro ht
  have hr : Rows (X := PowerMatrices.Point m) (0, 0) row := fun i ↦
    ⟨to_countable _, row_infinite _, (converges_iff _ _).mpr (m.rows i)⟩
  obtain ⟨A, ha, hn⟩ := ht s (fun n ↦ ⟨to_countable _, hi n,
    (hr.finite_union (finite_Iic n)).subset (hc n)⟩) hp
  have hm' := m.bound _ ((converges_iff _ _).mp ha)
  rw [hm] at hm'
  exact hm' (hd A hn)

private def policy (hu : Bound u) (P : (ℕ → Set D) → Prop)
    (hd : ∀ s, Pairwise (Disjoint on s) → P s)
    (ht : ∀ s, P s → ∃ J : Set ℕ, J.Infinite ∧ (⋃ n ∈ J, s n) ∉ u) : Policy hu.plan where
  accepts s := (∀ n, (s n).Infinite) ∧ P s
  eligible s hs := ⟨hs.1, hd s (hs.2 rfl)⟩
  extra _ _ := True
  permit := by
    intro I hi F s hs hF
    obtain ⟨U, hU, hc, hf⟩ := WideDiscrete.thin (s := s) (fun _ ↦ to_countable _)
      (fun i ↦ (F i)ᶜ) (fun i n ↦ by simpa only [Set.sdiff_compl] using hF n i)
      (hi.trans_le pseudoIntersectionNumber_le_boundingNumber)
    obtain ⟨J, hj, hn⟩ := ht s hs.2
    let A := U ∩ ⋃ n ∈ J, s n
    have hm (n) (h : n ∈ J) : (s n \ A).Finite :=
      (hc n).subset fun x hx ↦ ⟨hx.1, fun he ↦ hx.2 ⟨he, mem_iUnion₂.mpr ⟨n, h, hx.1⟩⟩⟩
    obtain ⟨n, h⟩ := hj.nonempty
    refine ⟨A, inter_subset_left.trans hU, fun he ↦ hs.1 n (.of_sdiff (hm n h) he),
      fun ha ↦ hn (mem_of_superset ha inter_subset_right), hj.mono hm, trivial, fun i ↦ ?_⟩
    have hh : (U ∩ F i).Finite := by simpa only [Set.sdiff_compl] using hf i
    exact hh.subset (inter_subset_inter inter_subset_left Subset.rfl)

/-- Realization for any family of arrays containing the pairwise
disjoint ones and admitting infinite small subunions. -/
theorem realize (h : pseudoIntersectionNumber = 𝔠) (hu : Bound u)
    (P : (ℕ → Set D) → Prop) (hd : ∀ s, Pairwise (Disjoint on s) → P s)
    (ht : ∀ s, P s → ∃ J : Set ℕ, J.Infinite ∧ (⋃ n ∈ J, s n) ∉ u) :
    ∃ m : Data, m.plan = hu.plan ∧ ∀ x : PowerMatrices.Point m, HalfFor x P := by
  obtain ⟨m, hm, hs⟩ := exists_data_for hu.plan (policy hu P hd ht) h
  refine ⟨m, hm, ?_⟩
  intro x s hr hp
  by_cases hx : x = ((0, 0) : D)
  · subst x
    obtain ⟨A, -, -, ha, hc, -⟩ := hs s ⟨fun n ↦ (hr n).2.1, hp⟩
      fun n ↦ (converges_iff _ _).mp (hr n).2.2
    exact ⟨A, (converges_iff _ _).mpr ha, hc⟩
  have ho : IsOpen {x} := fun he ↦ (hx (Eq.symm he)).elim
  have hf := (hr 0).2.2 _ (ho.mem_nhds (mem_singleton x))
  exact ((hr 0).2.1 (hf.of_sdiff (finite_singleton _))).elim

/-- Topological form of the realization. The standard rows converge
to the corner, each set converging there lies outside the ultrafilter,
and every permitted array has cofinite capture on infinitely many rows. -/
theorem matrix_topology (h : pseudoIntersectionNumber = 𝔠) (hu : Bound u)
    (P : (ℕ → Set D) → Prop) (hd : ∀ s, Pairwise (Disjoint on s) → P s)
    (ht : ∀ s, P s → ∃ J : Set ℕ, J.Infinite ∧ (⋃ n ∈ J, s n) ∉ u) :
    ∃ _ : TopologicalSpace D, Witness D ∧
      (∀ n, Converges ((0, 0) : D) (row n)) ∧
      (∀ A, Converges ((0, 0) : D) A → A ∉ u) ∧ ∀ x : D, HalfFor x P := by
  obtain ⟨m, hm, hs⟩ := realize h hu P hd ht
  refine ⟨inferInstanceAs (TopologicalSpace (PowerMatrices.Point m)), witness hu hm,
    fun i ↦ (converges_iff _ _).mpr (m.rows i), ?_, hs⟩
  intro A ha
  have hb := m.bound A ((converges_iff _ _).mp ha)
  rw [hm] at hb
  exact hb

end TopologyByExample.Alpha.Overlap
