/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.EventualFiniteCovers
public import TopologyByExample.Spaces.IntegerLevelInterval
import all TopologyByExample.Spaces.IntegerLevelInterval

/-!
# Eventual covering strategies on Fortissimo spaces and integer levels

A point with cocountable neighbourhoods gives an eventual strategy with a single
choice. The band argument for the integer levels over the interval gives one with
finitely many choices, even though the space fails Rothberger selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

/-- Choose a neighbourhood of `p` that also contains the first `n` entries of
enumerations of the complements of all previous choices. -/
theorem EventualCovers.of_cocountable {X : Type*} [TopologicalSpace X] (p : X)
    (hp : ∀ u : Set X, IsOpen u → p ∈ u → uᶜ.Countable) : EventualCovers X true := by
  classical
  have : Nonempty X := ⟨p⟩
  choose! e he using fun u : Set X ↦ fun h : uᶜ.Countable ↦
    countable_iff_exists_subset_range.mp h
  let need (n : ℕ) (s : Finset (Set X)) : Set X :=
    insert p ((fun a : Set X × ℕ ↦ e a.1 a.2) '' ((s : Set (Set X)) ×ˢ Iio n))
  have hfin (n s) : (need n s).Finite :=
    ((s.finite_toSet.prod (finite_Iio n)).image _).insert _
  choose! pick hm hs using fun (U : Set (Set X))
    (hU : ∀ F : Set X, F.Finite → ∃ u ∈ U, F ⊆ u) (n : ℕ) (s : Finset (Set X)) ↦
      hU _ (hfin n s)
  let past (U : ℕ → Set (Set X)) (n : ℕ) : Finset (Set X) :=
    Nat.rec ∅ (fun i s ↦ insert (pick (U i) i s) s) n
  let play (U : ℕ → Set (Set X)) (n : ℕ) := pick (U n) n (past U n)
  have hpast (U n) : past U (n + 1) = insert (play U n) (past U n) := rfl
  have hread (U V : ℕ → Set (Set X)) (n : ℕ) (h : ∀ i < n, U i = V i) :
      past U n = past V n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [hpast, hpast]
      simp only [play, h n n.lt_succ_self, ih fun i hi ↦ h i (hi.trans n.lt_succ_self)]
  refine ⟨fun U n ↦ {play U n}, fun U V n h ↦ ?_, fun U hU ↦ ?_⟩
  · simp only [play, h n le_rfl, hread U V n fun i hi ↦ h i hi.le]
  have hmem (n) : play U n ∈ U n := hm _ (hU n).2 n _
  have hneed (n) : need n (past U n) ⊆ play U n := hs _ (hU n).2 n _
  have hmono : Monotone (past U) := monotone_nat_of_le_succ fun n ↦ by
    rw [hpast]
    exact Finset.subset_insert _ _
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hmem n), finite_singleton _,
    fun _ ↦ subsingleton_singleton⟩, fun F hF ↦ ?_⟩
  have hit (x : X) : ∀ᶠ n in atTop, x ∈ play U n := by
    by_cases h : ∀ i, x ∈ play U i
    · exact Eventually.of_forall h
    obtain ⟨i, hi⟩ := not_forall.mp h
    have hc := hp _ ((hU i).1 _ (hmem i)) (hneed i (mem_insert _ _))
    obtain ⟨k, hk⟩ := he _ hc hi
    filter_upwards [eventually_gt_atTop i, eventually_gt_atTop k] with n hin hkn
    refine hneed n (Or.inr ⟨(play U i, k), ⟨hmono hin ?_, hkn⟩, hk⟩)
    rw [hpast]
    exact Finset.mem_insert_self _ _
  exact (eventually_subset_of_finite hF fun x _ ↦ hit x).mono fun n hn ↦ ⟨play U n, rfl, hn⟩

/-- The added point has cocountable neighbourhoods for every index set. -/
theorem Fortissimo.eventualCovers (X : Type*) : EventualCovers (Fortissimo X) true := by
  refine EventualCovers.of_cocountable Fortissimo.point fun U hU hp ↦ ?_
  rw [← Fortissimo.image_some_preimage_some (s := Uᶜ) (not_not.mpr hp)]
  exact (Fortissimo.isOpen_iff.mp hU hp).image _

namespace IntegerLevelInterval

/-- Play on the interval with countable deletions, enlarging the band at every turn.
Each finite set in the integer levels eventually lies in a selected member. -/
theorem eventualCovers : EventualCovers IntegerLevelInterval false := by
  classical
  have : Nonempty Base := ⟨CountableDeletion.mk 0⟩
  obtain ⟨σ, hread, hσ⟩ := errors.exists_strategy
  let fam (U : ℕ → Set (Set IntegerLevelInterval)) (n : ℕ) : Set (Set Base) :=
    {V | IsOpen V ∧ ∃ u ∈ U n, hull n V ⊆ u}
  choose! pick hp hh using fun (U : Set (Set IntegerLevelInterval)) (n : ℕ) (V : Set Base)
    (h : ∃ u ∈ U, hull n V ⊆ u) ↦ h
  refine ⟨fun U n ↦ pick (U n) n '' σ (fam U) n, fun U V n h ↦ ?_, fun U hU ↦ ?_⟩
  · dsimp only
    rw [h n le_rfl, hread (fam U) (fam V) n fun i hi ↦ by simp only [fam, h i hi]]
  obtain ⟨hs, hc⟩ := hσ (fam U) fun n ↦ ⟨fun _ hv ↦ hv.1, fun F hF ↦ by
    obtain ⟨u, hu, hf⟩ := (hU n).2 _ (finite_hull (n + 1) hF)
    obtain ⟨V, hv, hfv, hsub⟩ := expand ((hU n).1 _ hu) hf
    exact ⟨V, ⟨hv, u, hu, hsub⟩, hfv⟩⟩
  refine ⟨fun n ↦ ⟨image_subset_iff.mpr fun v hv ↦ hp _ _ v ((hs n).1 hv).2,
    (hs n).2.image _, nofun⟩, fun F hF ↦ ?_⟩
  obtain ⟨m, hm⟩ := (hF.image fun x ↦ x.level.natAbs).bddAbove
  filter_upwards [hc _ (hF.image (CountableDeletion.mk ∘ coord)), eventually_ge_atTop m]
    with n hn hmn
  obtain ⟨V, hV, hFV⟩ := hn
  exact ⟨_, mem_image_of_mem _ hV, fun x hx ↦ hh _ _ V ((hs n).1 hV).2
    ⟨hFV (mem_image_of_mem _ hx), (hm (mem_image_of_mem _ hx)).trans hmn⟩⟩

end IntegerLevelInterval

end TopologyByExample
