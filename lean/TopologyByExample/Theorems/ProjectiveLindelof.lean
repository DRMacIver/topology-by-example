/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveProperties
import TopologyByExample.Theorems.CpFanIndexed
import all TopologyByExample.Theorems.CoverGames

/-!
# Recovering ordinary selection from projective selection

A single countable cube codes cozero refinements of a whole sequence of
covers of a completely regular Lindelöf space. Selections on the image
therefore lift to the original covers, including eventual coverage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter TopologicalSpace

namespace TopologyByExample

open CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X] [LindelofSpace X]

/-- Code simultaneous countable cozero refinements of all the covers. -/
private theorem code_covers [Nonempty X] (U : ℕ → Set (Set X))
    (ho : ∀ n, ∀ V ∈ U n, IsOpen V) (hc : ∀ n x, ∃ V ∈ U n, x ∈ V) :
    ∃ e : X → ℕ → ℕ → unitInterval, Continuous e ∧
      ∃ (A : ∀ n, ℕ → U n) (V : ℕ → ℕ → Set (range e)),
        (∀ n k, IsOpen (V n k)) ∧ (∀ n y, ∃ k, y ∈ V n k) ∧
        ∀ n k x, rangeFactorization e x ∈ V n k → x ∈ (A n k).val := by
  choose B hb hx using hc
  choose f hf hz he using fun n x ↦
    CompletelyRegularSpace.completely_regular_isOpen x (B n x) (ho n _ (hb n x)) (hx n x)
  let W (n : ℕ) (x : X) := {y | f n x y ≠ 1}
  have hw (n : ℕ) (x : X) : IsOpen (W n x) := isOpen_ne_fun (hf n x) continuous_const
  choose b hb' using fun n ↦
    isLindelof_univ.indexed_countable_subcover (W n) (hw n) fun x _ ↦
      mem_iUnion.mpr ⟨x, (hz n x).trans_ne zero_ne_one⟩
  let e (x : X) (n k : ℕ) := f n (b n k) x
  let V (n k : ℕ) := {y : range e | y.val n k ≠ 1}
  refine ⟨e, continuous_pi fun n ↦ continuous_pi fun k ↦ hf n (b n k),
    fun n k ↦ ⟨B n (b n k), hb n _⟩, V, ?_, ?_, ?_⟩
  · exact fun n k ↦ isOpen_ne_fun
      ((continuous_apply k).comp ((continuous_apply n).comp continuous_subtypeVal))
      continuous_const
  · rintro n ⟨_, x, rfl⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hb' n (mem_univ x))
    exact ⟨k, hk⟩
  intro n k x hm
  by_contra hn
  exact hm (he n _ (show x ∈ (B n (b n k))ᶜ from hn))

/-- Either single or finite ordinary selections lift from the metrizable test image. -/
theorem Projectively.point_selection {r : Size}
    (h : Projectively (fun Y _ ↦ Wins .point r .sequence Y) X) : Wins .point r .sequence X := by
  apply Wins.of_selections
  intro U hu
  rcases isEmpty_or_nonempty X with he | he
  · choose A ha using fun n ↦ (hu n).1
    refine ⟨fun n ↦ {A n}, fun n ↦
      ⟨singleton_subset_iff.mpr (ha n), Size.allows_singleton r _⟩, ?_⟩
    rintro _ ⟨x, _⟩
    exact isEmptyElim x
  obtain ⟨e, hc, A, V, ho, hv, ha⟩ := code_covers U (fun n ↦ (hu n).2.1) (fun n x ↦ by
    obtain ⟨s, hs, hx⟩ := (hu n).2.2.2 _ ⟨x, rfl⟩
    exact ⟨s, hs, hx rfl⟩)
  have hl (n : ℕ) : Legal .point (range (V n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (ho n), fun k ↦ (k rfl).elim, ?_⟩
    rintro _ ⟨y, rfl⟩
    obtain ⟨j, hj⟩ := hv n y
    exact ⟨_, mem_range_self j, singleton_subset_iff.mpr hj⟩
  obtain ⟨F, _, hF⟩ := (h.range_image hc).out
  obtain ⟨hb, hw⟩ := hF _ hl
  let B := F fun n ↦ range (V n)
  choose j hj using fun n (u : B n) ↦ (hb n).1 u.property
  let a (n : ℕ) (u : B n) := (A n (j n u)).val
  refine ⟨fun n ↦ range (a n), fun n ↦
    ⟨range_subset_iff.mpr fun u ↦ (A n (j n u)).property,
      Size.allows_range (hb n).2 (a n)⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨s, hs, hx⟩ := hw _ ⟨rangeFactorization e x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  refine ⟨_, mem_iUnion.mpr ⟨n, mem_range_self (f := a n) ⟨s, hn⟩⟩,
    singleton_subset_iff.mpr (ha n _ x ?_)⟩
  rw [hj]
  exact hx rfl

/-- The projective Menger criterion for completely regular Lindelöf spaces. -/
theorem ProjectivelyMenger.menger (h : ProjectivelyMenger X) : Wins .point .fin .sequence X :=
  Projectively.point_selection h

/-- The projective Rothberger criterion for completely regular Lindelöf spaces. -/
theorem ProjectivelyRothberger.rothberger (h : ProjectivelyRothberger X) :
    Wins .point .one .sequence X :=
  Projectively.point_selection h

/-- The projective Hurewicz criterion for completely regular Lindelöf spaces. -/
theorem ProjectivelyHurewicz.hurewicz (h : ProjectivelyHurewicz X) : Hurewicz X := by
  classical
  apply Hurewicz.of_select
  intro U hu
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun _ ↦ ∅, fun x ↦ isEmptyElim x⟩
  obtain ⟨e, hc, A, V, ho, hv, ha⟩ :=
    code_covers U (fun n ↦ (hu n).isOpen) (fun n ↦ (hu n).covers)
  obtain ⟨F, hF⟩ := (h.range_image hc).select V ho hv
  refine ⟨fun n ↦ (F n).image (A n), fun x ↦ ?_⟩
  filter_upwards [hF (rangeFactorization e x)] with n ⟨k, hk, hm⟩
  exact ⟨A n k, Finset.mem_image_of_mem _ hk, ha n k x hm⟩

end TopologyByExample
