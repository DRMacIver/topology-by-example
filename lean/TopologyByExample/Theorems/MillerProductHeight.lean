/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerProductPrinciples
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Nat.Pairing

/-!
# Open sublevels and the Menger property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SelectionPrinciples.Miller

open CoverGames Set TopologicalSpace

variable {X : Type u} [TopologicalSpace X]

/-- The sublevel sets of a natural-valued function are open. -/
@[expose] def OpenSublevels (u : X → ℕ) : Prop := ∀ m : ℕ, IsOpen {x | u x ≤ m}

/-- The coordinate, as well as the input function, may depend on the point. -/
theorem OpenSublevels.eval {u : X → ℕ} {v : X → ℕ → ℕ} (hu : OpenSublevels u)
    (hv : ∀ i, OpenSublevels fun x ↦ v x i) (hm : ∀ x, Monotone (v x)) :
    OpenSublevels fun x ↦ v x (u x) := by
  intro m
  have he : {x | v x (u x) ≤ m} = ⋃ i, {x | u x ≤ i} ∩ {x | v x i ≤ m} := by
    ext x
    exact ⟨fun hx ↦ mem_iUnion.mpr ⟨u x, Nat.le_refl (u x), hx⟩, fun hx ↦ by
      obtain ⟨i, hi, h⟩ := mem_iUnion.mp hx
      exact ((hm x) (show u x ≤ i from hi)).trans h⟩
  rw [he]
  exact isOpen_iUnion fun i ↦ (hu i).inter (hv i m)

/-- A sequence of heights on a Menger space can be strictly exceeded
infinitely often at each point by a single function. -/
theorem exists_larger_often (hw : Wins .point .fin .sequence X)
    (h : X → ℕ → ℕ) (ho : ∀ n, OpenSublevels fun x ↦ h x n) :
    ∃ s : ℕ → ℕ, ∀ x, ∀ k, ∃ n ≥ k, h x n < s n := by
  classical
  let V (n m : ℕ) := {x | h x n ≤ m}
  have hl (n : ℕ) : Legal .point (range (V n)) := by
    refine ⟨range_nonempty _, ?_, fun hh ↦ (hh rfl).elim, ?_⟩
    · rintro _ ⟨m, rfl⟩
      exact ho n m
    rintro _ ⟨x, rfl⟩
    exact ⟨_, mem_range_self (h x n), singleton_subset_iff.mpr (Nat.le_refl (h x n))⟩
  obtain ⟨F, -, hf⟩ := hw.out
  let A (k i : ℕ) := range (V (Nat.pair k i))
  have hs (k) := hf (A k) fun _ ↦ hl _
  choose! m hm using fun k i v (hv : v ∈ F (A k) i) ↦ ((hs k).1 i).1 hv
  choose b hb using fun k i ↦
    (Set.Finite.image (m k i) (show (F (A k) i).Finite from ((hs k).1 i).2)).bddAbove
  refine ⟨fun n ↦ b n.unpair.1 n.unpair.2 + 1, fun x k ↦ ?_⟩
  obtain ⟨v, hv, hx⟩ := (hs k).2 {x} ⟨x, rfl⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hv
  have hxv := hx (mem_singleton x)
  rw [← hm k i v hi] at hxv
  refine ⟨Nat.pair k i, Nat.left_le_pair _ _, ?_⟩
  simp only [Nat.unpair_pair]
  change h x (Nat.pair k i) ≤ m k i v at hxv
  exact Nat.lt_succ_of_le (le_trans hxv (hb k i (mem_image_of_mem _ hi)))

private theorem sequence_cover [LindelofSpace X] {U : Set (Set X)} (hU : Legal .point U) :
    ∃ u : ℕ → Set X, (∀ i, u i ∈ U) ∧ ∀ x, ∃ i, x ∈ u i := by
  obtain ⟨r, hr, hc⟩ := isLindelof_univ.elim_countable_subcover
    (fun u : U ↦ (u : Set X)) (fun u ↦ hU.2.1 _ u.property) fun x _ ↦ by
      obtain ⟨u, hu, hx⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, hx (mem_singleton x)⟩
  obtain ⟨u₀, hu₀⟩ := hU.1
  obtain ⟨a, ha⟩ := (hr.insert ⟨u₀, hu₀⟩).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun i ↦ a i, fun i ↦ (a i).property, fun x ↦ ?_⟩
  obtain ⟨u, hu, hx⟩ := mem_iUnion₂.mp (hc (mem_univ x))
  obtain ⟨i, rfl⟩ : u ∈ range a := ha ▸ mem_insert_of_mem _ hu
  exact ⟨i, hx⟩

/-- On a Lindelöf space, it suffices to select one member from each
increasing open cover. -/
theorem menger_of_increasing [LindelofSpace X]
    (h : ∀ U : ℕ → ℕ → Set X, (∀ n m, IsOpen (U n m)) → (∀ n, Monotone (U n)) →
        (∀ n x, ∃ m, x ∈ U n m) → ∃ d : ℕ → ℕ, ∀ x, ∃ n, x ∈ U n (d n)) :
    Wins .point .fin .sequence X := by
  classical
  have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
      ∃ F : ℕ → Set (Set X), (∀ n, F n ⊆ U n ∧ (F n).Finite) ∧ Covers .point (⋃ n, F n) := by
    choose u hs hc using fun n ↦ sequence_cover (hu n)
    let V (n m : ℕ) := ⋃ i ∈ Iic m, u n i
    obtain ⟨d, hd⟩ := h V
      (fun n _ ↦ isOpen_biUnion fun i _ ↦ (hu n).2.1 _ (hs n i))
      (fun n _ _ hij ↦ iUnion₂_subset fun i hi ↦
        subset_iUnion₂ (s := fun j _ ↦ u n j) i (Iic_subset_Iic.mpr hij hi))
      (fun n x ↦ by
        obtain ⟨i, hi⟩ := hc n x
        exact ⟨i, mem_iUnion₂.mpr ⟨i, mem_Iic.mpr le_rfl, hi⟩⟩)
    refine ⟨fun n ↦ u n '' Iic (d n),
      fun n ↦ ⟨image_subset_iff.mpr (fun i _ ↦ hs n i), (finite_Iic _).image _⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := hd x
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hn
    exact ⟨u n i, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hi⟩, singleton_subset_iff.mpr hx⟩
  choose! F hs hc using aux
  refine ⟨F, ?_, fun U hu ↦ ⟨hs U hu, hc U hu⟩⟩
  intro U V n he
  rw [show U = V from funext fun i ↦ he i trivial]

end TopologyByExample.SelectionPrinciples.Miller
