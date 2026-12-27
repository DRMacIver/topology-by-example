/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsWindows
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A projection obstruction to core-compactness

An open set way below a window testing a given position forces all
assignments on almost all earlier positions to be realised by full rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [Nonempty L] [NoMaxOrder L]
  {D : Set (L → Bool)}

private theorem projection_onto (hd : Dense D) (a : L) (F : Finset L) (u : L → Bool)
    {V : Set (Point D)} (hw : WayBelowOpen V (window D {a} (fun _ ↦ false)))
    (hv : window D F u ⊆ V) {B : Set L} (hb : B ⊆ Iio a \ (F : Set L)) :
    Surjective (fun x : D ↦ fun i : B ↦ x.val i.val) := by
  classical
  intro y
  by_contra hn
  let W (i : B) := window D {i.val} (fun _ ↦ !(y i))
  have hc : window D {a} (fun _ ↦ false) ⊆ ⋃₀ (W '' Set.univ) := by
    intro p hp
    have hne : (fun i : B ↦ (full p).val i.val) ≠ y := fun he ↦ hn ⟨_, he⟩
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    have hl := lt_trans (show i.val < a from (hb i.property).1)
      (hp a (Finset.mem_singleton_self _)).1
    refine mem_sUnion.mpr ⟨_, mem_image_of_mem W (mem_univ i), fun j hj ↦ ?_⟩
    rw [Finset.mem_singleton.mp hj]
    exact ⟨hl, (full_bit p hl).trans (Bool.not_eq_iff.mpr hi.symm).symm⟩
  obtain ⟨T, ht, hfin, hT⟩ := hw.2 _ (by
    rintro _ ⟨i, _, rfl⟩
    exact window_open _ _) hc
  obtain ⟨A, _, hA, he⟩ := hfin.exists_subset_finite_image_eq ht
  let v (i : L) := if h : i ∈ B then y ⟨i, h⟩ else u i
  obtain ⟨p, hp⟩ := window_nonempty hd (F ∪ hA.toFinset.image Subtype.val) v
  have hm : p ∈ V := by
    refine hv fun i hi ↦ ?_
    have hn' : i ∉ B := fun h ↦ (hb h).2 hi
    obtain ⟨hl, h⟩ := hp _ (Finset.mem_union_left _ hi)
    exact ⟨hl, h.trans (dite_eq_right hn')⟩
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hT hm)
  rw [← he] at hu
  obtain ⟨i, hi, rfl⟩ := hu
  have hy := (hp i.val (Finset.mem_union_right _
    (Finset.mem_image_of_mem _ (hA.mem_toFinset.mpr hi)))).2
  have h : y i = !(y i) := (hy.trans (dite_eq_left i.property)).symm.trans
    (hx i.val (Finset.mem_singleton_self _)).2
  simp at h

/-- A necessary size bound on the full rows in a core-compact prefix space. -/
theorem size_of_core (hd : Dense D) [CoreCompactSpace (Point D)]
    {a : L} (ha : (Iio a).Infinite) : 2 ^ #(Iio a) ≤ #D := by
  obtain ⟨p, hp⟩ := window_nonempty hd {a} (fun _ ↦ false)
  obtain ⟨V, ho, hm, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _
    (window_open _ _) p hp
  obtain ⟨F, _, hf⟩ := window_mem (ho.mem_nhds hm)
  have h := mk_le_of_surjective (projection_onto hd a F p.bit hw hf Subset.rfl)
  rwa [mk_arrow, mk_bool, lift_id, lift_id, mk_sdiff_eq_left_of_finite ha F.finite_toSet] at h

theorem not_core (hd : Dense D) (h : ∃ a : L, (Iio a).Infinite ∧ #D < 2 ^ #(Iio a)) :
    ¬ CoreCompactSpace (Point D) := by
  intro hloc
  obtain ⟨a, ha, hb⟩ := h
  exact hb.not_ge (size_of_core hd ha)

end TopologyByExample.InitialRows
