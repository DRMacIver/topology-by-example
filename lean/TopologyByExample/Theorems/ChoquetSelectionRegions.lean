/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerCategory
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.AdaptiveSelections
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Theorems.CoverGames

/-!
# Open regions in strongly Choquet spaces with selection properties

In a nonempty strongly Choquet space, the Menger property produces an open
region on which every open cover admits a finite dense selection. Under
the Rothberger property a single member suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatE

open CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem enumerate_responses {r : Size} (hw : Wins .point r .sequence X)
    (hne : Nonempty X) {U : Set (Set X)} (hu : Legal .point U) :
    ∃ D : ℕ → Set (Set X), (∀ n, D n ⊆ U ∧ r.allows (D n)) ∧
      (∀ x, ∃ n, x ∈ ⋃₀ D n) ∧ (r = .fin → Monotone D) := by
  have hm : Wins .point .fin .sequence X := by
    cases r
    · exact hw.finite
    · exact hw
  obtain ⟨V, hv, hc, h⟩ := hm.countable.out U hu
  obtain ⟨u, hmem, -⟩ := h {hne.some} ⟨_, rfl⟩
  obtain ⟨a, ha⟩ := hc.exists_eq_range ⟨u, hmem⟩
  rw [ha] at hv h
  have hall (x : X) : ∃ n, x ∈ a n := by
    obtain ⟨_, ⟨n, rfl⟩, hx⟩ := h {x} ⟨x, rfl⟩
    exact ⟨n, hx rfl⟩
  cases r with
  | one =>
    refine ⟨fun n ↦ {a n}, fun n ↦ ⟨singleton_subset_iff.mpr (hv (mem_range_self _)), _, rfl⟩,
      fun x ↦ ?_, by simp⟩
    simpa only [sUnion_singleton] using hall x
  | fin =>
    refine ⟨fun n ↦ a '' Iic n, fun n ↦ ⟨image_subset_range _ _ |>.trans hv,
      (finite_Iic n).image a⟩, fun x ↦ ?_, fun _ ↦ monotone_image.comp monotone_Iic⟩
    obtain ⟨n, hn⟩ := hall x
    exact ⟨n, mem_sUnion.mpr ⟨_, mem_image_of_mem _ (mem_Iic.mpr le_rfl), hn⟩⟩

variable [StronglyChoquetSpace X]

/-- Every nonempty subset has a nonempty relatively open part contained in
the ambient closure of a permitted selection from each open cover. -/
theorem exists_relative_dense_of_choquet {r : Size} (hw : Wins .point r .sequence X)
    {O : Set X} (hne : O.Nonempty) :
    ∃ W : Set X, IsOpen W ∧ (W ∩ O).Nonempty ∧ ∀ U : Set (Set X), Legal .point U →
      ∃ D ⊆ U, r.allows D ∧ W ∩ O ⊆ closure (⋃₀ D) := by
  classical
  by_contra! hn
  obtain ⟨V, hv, hwin⟩ := StronglyChoquetSpace.out (X := X)
  let S := ℕ × (ℕ → X × Set X)
  let B (s : S) :=
    match s.1 with
    | 0 => univ
    | n + 1 => if (s.2 n).2 ∈ 𝓝 (s.2 n).1 ∧ (s.2 n).1 ∈ O then
        interior (V n (past s.2 n) (s.2 n)) else univ
  have hb (s : S) : IsOpen (B s) ∧ (B s ∩ O).Nonempty := by
    unfold B
    split
    · exact ⟨isOpen_univ, by simpa using hne⟩
    split
    · rename_i hp
      exact ⟨isOpen_interior, _, mem_interior_iff_mem_nhds.mpr (hv _ _ _ hp.1).1, hp.2⟩
    exact ⟨isOpen_univ, by simpa using hne⟩
  have step (s : S) : ∃ A : ℕ → Set X, (∀ i, IsOpen (A i)) ∧ (∀ x, ∃ i, x ∈ A i) ∧
      (r = .fin → Monotone A) ∧ ∀ i, ¬ B s ∩ O ⊆ closure (A i) := by
    obtain ⟨U, hu, hbad⟩ := hn (B s) (hb s).1 (hb s).2
    obtain ⟨D, hd, hc, hm⟩ := enumerate_responses hw ⟨hne.choose⟩ hu
    exact ⟨fun i ↦ ⋃₀ D i, fun i ↦ isOpen_sUnion fun u h ↦ hu.2.1 u ((hd i).1 h), hc,
      fun h _ _ hle ↦ sUnion_mono (hm h hle), fun i ↦ hbad _ (hd i).1 (hd i).2⟩
  choose A ha hc hm hmiss using step
  choose x hx hnot using fun s i ↦ not_subset.mp (hmiss s i)
  let P (s : S) (i : ℕ) := (x s i, B s ∩ (closure (A s i))ᶜ)
  have hp (s : S) (i : ℕ) : (P s i).2 ∈ 𝓝 (P s i).1 ∧ (P s i).1 ∈ O :=
    ⟨inter_mem ((hb s).1.mem_nhds (hx s i).1)
      (isClosed_closure.isOpen_compl.mem_nhds (hnot s i)), (hx s i).2⟩
  let T (s : S) (i : ℕ) : S := (s.1 + 1, Function.update s.2 s.1 (P s i))
  obtain ⟨s, j, hs, ht, hcover⟩ := adaptive_selection hw ⟨hne.choose⟩ A ha hc
    (fun h s ↦ hm s h) (0, fun _ ↦ (hne.choose, O)) T
  let p (n : ℕ) := P (s n) (j n)
  have hlen (n : ℕ) : (s n).1 = n := by
    induction n with
    | zero => rw [hs]
    | succ n ih => rw [ht]; exact congrArg Nat.succ ih
  have he (i n : ℕ) (hi : i ≤ n) : (s (n + 1)).2 i = p i := by
    induction n, hi using Nat.le_induction with
    | base => rw [ht]; simp only [T, hlen, Function.update_self]; rfl
    | succ n hi ih =>
      rw [ht (n + 1)]
      simp only [T, hlen, Function.update_of_ne (Nat.ne_of_lt (Nat.lt_succ_of_le hi))]
      exact ih
  have hmove (n) : (p (n + 1)).2 ⊆ V n (past p n) (p n) := by
    have heq : past (s (n + 1)).2 n = past p n :=
      funext fun i ↦ he i n i.isLt.le
    change B (s (n + 1)) ∩ _ ⊆ _
    apply inter_subset_left.trans
    unfold B
    rw [hlen]
    simp only [he n n le_rfl, heq, ite_eq_left (hp (s n) (j n)), p]
    exact interior_subset
  obtain ⟨y, hy⟩ := hwin p (fun n ↦ (hp _ _).1) hmove
  obtain ⟨n, hny⟩ := hcover y
  exact (hy n).2 (subset_closure hny)

/-- In every nonempty open set find a nonempty open region on which each open
cover admits a dense selection of the prescribed size. -/
theorem exists_open_dense_of_choquet {r : Size} (hw : Wins .point r .sequence X)
    {O : Set X} (ho : IsOpen O) (hne : O.Nonempty) :
    ∃ W ⊆ O, IsOpen W ∧ W.Nonempty ∧ ∀ U : Set (Set X), Legal .point U →
      ∃ D ⊆ U, r.allows D ∧ W ⊆ closure (⋃₀ D) := by
  obtain ⟨W, hw', hn, h⟩ := exists_relative_dense_of_choquet hw hne
  exact ⟨W ∩ O, inter_subset_right, hw'.inter ho, hn, h⟩

/-- A nonempty strongly Choquet Menger space has a nonempty open region
on which each open cover admits a finite subfamily with dense union. -/
theorem exists_open_finite_dense_of_choquet
    (hw : Wins .point .fin .sequence X) (hne : Nonempty X) :
    ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ ∀ U : Set (Set X), Legal .point U →
      ∃ D ⊆ U, D.Finite ∧ W ⊆ closure (⋃₀ D) := by
  obtain ⟨W, -, ho, hn, h⟩ := exists_open_dense_of_choquet hw isOpen_univ ⟨hne.some, trivial⟩
  exact ⟨W, ho, hn, h⟩

/-- Every nonempty open set in a strongly Choquet Rothberger space contains
a nonempty open part lying in all regular open neighbourhoods of some point. -/
theorem exists_region_of_choquet_rothberger (hw : Wins .point .one .sequence X)
    {O : Set X} (ho : IsOpen O) (hne : O.Nonempty) :
    ∃ (W : Set X) (x : X), W ⊆ O ∧ IsOpen W ∧ W.Nonempty ∧
      ∀ U : Set X, IsRegularOpen U → x ∈ U → W ⊆ U := by
  obtain ⟨W, hs, hw', hne', h⟩ := exists_open_dense_of_choquet hw ho hne
  have hd (U : Set (Set X)) (hl : Legal .point U) : ∃ u ∈ U, W ⊆ closure u := by
    obtain ⟨D, hd, ⟨u, rfl⟩, hc⟩ := h _ hl
    exact ⟨u, hd (mem_singleton u), by rwa [sUnion_singleton] at hc⟩
  obtain ⟨x, hx⟩ := exists_point_of_dense_member hw' hne' hd
  exact ⟨W, x, hs, hw', hne', hx⟩

/-- In a nonempty semi-Hausdorff strongly Choquet Rothberger space
there is an isolated point. -/
theorem isolated_of_choquet_rothberger [SemiHausdorffSpace X]
    (hw : Wins .point .one .sequence X) (hne : Nonempty X) :
    HasIsolatedPoint X := by
  obtain ⟨W, x, -, ho, hn, h⟩ :=
    exists_region_of_choquet_rothberger hw isOpen_univ ⟨hne.some, trivial⟩
  exact ⟨x, singleton_of_region hn h ▸ ho⟩

/-- A nonempty semiregular strongly Choquet Rothberger space contains
a compact set with nonempty interior. -/
theorem not_nowhere_of_choquet_rothberger [SemiregularSpace X]
    (hw : Wins .point .one .sequence X) (hne : Nonempty X) :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨W, x, -, ho, hn, h⟩ :=
    exists_region_of_choquet_rothberger hw isOpen_univ ⟨hne.some, trivial⟩
  exact not_nowhere_of_region ho hn h

end TopologyByExample.SatE
