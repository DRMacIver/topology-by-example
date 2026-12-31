/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LaverIntersections.Groupable
public import TopologyByExample.Theorems.HurewiczPowerCriterion
import all TopologyByExample.Theorems.CoverGames

/-!
# Hurewicz finite powers in the Laver model

Apply the selection principle to the disjoint sets of indices for
successive ω-covers. Together with the result for the tails of one
cover this yields the Hurewicz property of all finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section


namespace TopologyByExample.LaverMasks

open Set Filter CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- Finite selections eventually covering each finite set in a single
member of the selected subfamily. -/
theorem Intersections.select (hp : Intersections) (hh : Hurewicz X)
    (hl : CountableSubcover .omega X) (U : ℕ → Set (Set X))
    (hu : ∀ n, Legal .omega (U n)) :
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
      ∀ s : Set X, s.Finite → ∀ᶠ n in atTop, ∃ v ∈ V n, s ⊆ v := by
  classical
  choose W hw hc he using fun n ↦ hl.out _ (hu n)
  have hn (n) : (W n).Nonempty := by
    obtain ⟨v, hv, -⟩ := he n ∅ finite_empty
    exact ⟨v, hv⟩
  choose w h using fun n ↦ (hc n).exists_eq_range (hn n)
  let v (i : ℕ) := w i.unpair.1 i.unpair.2
  let D (n : ℕ) := {i : ℕ | i.unpair.1 = n}
  let a (x : X) := {i | x ∈ v i}
  have hv (i) : v i ∈ U i.unpair.1 :=
    hw _ (by rw [h]; exact mem_range_self _)
  have hb := bounded_of_hurewicz hh v fun i ↦ (hu _).2.1 _ (hv i)
  have hg : Meets (range a) D := by
    intro E hE hf n
    have : Nonempty X := by
      obtain ⟨x, -⟩ := nonempty_compl.mpr (show v 0 ≠ univ from fun e ↦
        (hu _).2.2.1 (by intro h; cases h) (e ▸ hv 0))
      exact ⟨x⟩
    choose! p hp using fun y (hy : y ∈ E) ↦ hE hy
    obtain ⟨u, hu, hs⟩ := he n (p '' E) (hf.image p)
    rw [h n] at hu
    obtain ⟨j, rfl⟩ := hu
    refine ⟨Nat.pair n j, by simp [D], fun y hy ↦ ?_⟩
    rw [← hp y hy]
    simpa only [a, mem_ofPred_eq, v, Nat.unpair_pair] using hs (mem_image_of_mem p hy)
  obtain ⟨d, hd⟩ := hp _ D hg hb
  refine ⟨fun n ↦ v '' (D n ∩ Iio (d n)), fun n ↦ ⟨?_,
    ((finite_Iio _).subset inter_subset_right).image v⟩, fun s hs ↦ ?_⟩
  · rintro _ ⟨i, hi, rfl⟩
    exact (show i.unpair.1 = n from hi.1) ▸ hv i
  filter_upwards [hd _ (image_subset_range a s) (hs.image a)] with n hn
  obtain ⟨j, hj, hjd, hv⟩ := hn
  exact ⟨_, mem_image_of_mem v (show j ∈ D n ∩ Iio (d n) from ⟨hj, hjd⟩),
    fun x hx ↦ hv _ (mem_image_of_mem a hx)⟩

/-- In the joint model, ω-Lindelöf Hurewicz spaces are Hurewicz in
all finite powers. -/
theorem Principles.omegaHurewicz (hp : Principles) (hh : Hurewicz X)
    (hl : CountableSubcover .omega X) : OmegaHurewicz X := by
  classical
  apply (hp.groupable_of_hurewicz hh hl).omegaHurewicz
  choose! V hv he using hp.2.select hh hl
  refine ⟨V, fun U W n h ↦ congrArg (fun Z ↦ V Z n) (funext fun i ↦ h i trivial),
    fun U hu ↦ ⟨hv U hu, fun s hs ↦ ?_⟩⟩
  obtain ⟨n, u, hm, hsub⟩ := (he U hu s hs).exists
  exact ⟨u, mem_iUnion.mpr ⟨n, hm⟩, hsub⟩

end TopologyByExample.LaverMasks
