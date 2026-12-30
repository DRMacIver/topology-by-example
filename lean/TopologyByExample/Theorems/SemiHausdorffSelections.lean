/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.AdaptiveSelections

/-!
# Two uses of regular open neighbourhoods in semi-Hausdorff spaces

Finitely many regular open sets distinguish only finitely many points. In a region
without isolated points, one can always choose a regular open neighbourhood of a
prescribed point leaving a nonempty open part of the region uncovered. Adaptive
selection and feeble compactness rule out such regions in a Rothberger space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SemiHausdorffSpace

open CoverGames

variable {X : Type*} [TopologicalSpace X] [SemiHausdorffSpace X]

/-- A semi-Hausdorff space with countably many regular open sets is finite. -/
theorem finite_of_regularOpens [CountablyManyRegularOpenSets X] : Finite X := by
  let R := {U : Set X | IsRegularOpen U}
  have : Finite R := ((finite_regularOpen_iffs (X := X)).1.mp inferInstance).to_subtype
  refine Finite.of_injective (fun x : X ↦ {u : R | x ∈ u.val}) fun x y h ↦ ?_
  by_contra hne
  obtain ⟨U, hu, hx, hy⟩ := out hne
  exact hy ((Set.ext_iff.mp h ⟨U, hu⟩).mp hx)

private theorem avoid_regular {O : Set X} (ho : IsOpen O) (hn : O.Nonempty)
    (ha : ∀ x ∈ O, ¬ IsOpen ({x} : Set X)) (y : X) :
    ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ (O \ closure U).Nonempty := by
  obtain ⟨z, hz, hyz⟩ : ∃ z ∈ O, y ≠ z := by
    by_contra! h
    obtain ⟨z, hz⟩ := hn
    have he : O = {z} := Subset.antisymm (fun x hx ↦ (h x hx).symm.trans (h z hz))
      (singleton_subset_iff.mpr hz)
    exact ha z hz (he ▸ ho)
  obtain ⟨U, hu, hy, hzu⟩ := out hyz
  refine ⟨U, hu.isOpen, hy, ?_⟩
  by_contra hem
  have hs := sdiff_eq_empty.mp (not_nonempty_iff_eq_empty.mp hem)
  exact hzu (isRegularOpen_iff.mp hu ▸ interior_maximal hs ho hz)

/-- In a feebly compact semi-Hausdorff Rothberger space the isolated points are dense. -/
theorem denseIsolatedPoints (hf : FeeblyCompactSpace X) (hw : Wins .point .one .sequence X) :
    DenseIsolatedPoints X := by
  classical
  refine dense_iff_inter_open.mpr ?_
  intro O ho hn
  by_contra hem
  obtain ⟨x, hx⟩ := hn
  have : LindelofSpace X := menger_lindelof hw.finite
  let S := {V : Set X // IsOpen V ∧ V.Nonempty ∧ V ⊆ O}
  have step (s : S) : ∃ (U : ℕ → Set X) (V : ℕ → S), (∀ n, IsOpen (U n)) ∧
      (∀ y, ∃ n, y ∈ U n) ∧ ∀ n, (V n).val ⊆ s.val \ U n := by
    choose A ha hy hb using avoid_regular s.property.1 s.property.2.1
      (fun y hy' hi ↦ hem ⟨y, s.property.2.2 hy', hi⟩)
    obtain ⟨I, hi, hc⟩ := isLindelof_univ.elim_countable_subcover A ha
      (fun y _ ↦ mem_iUnion.mpr ⟨y, hy y⟩)
    obtain ⟨y, hyi, -⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    obtain ⟨f, rfl⟩ := hi.exists_eq_range ⟨y, hyi⟩
    refine ⟨A ∘ f, fun n ↦ ⟨_, s.property.1.sdiff isClosed_closure, hb (f n),
      sdiff_subset.trans s.property.2.2⟩, fun n ↦ ha _, fun z ↦ ?_,
      fun _ _ h ↦ ⟨h.1, fun h' ↦ h.2 (subset_closure h')⟩⟩
    obtain ⟨_, ⟨n, rfl⟩, hz⟩ := mem_iUnion₂.mp (hc (mem_univ z))
    exact ⟨n, hz⟩
  choose U V hu hc hv using step
  obtain ⟨s, j, -, he, hcov⟩ :=
    adaptive_selection hw ⟨x⟩ U hu hc (by simp) ⟨O, ho, ⟨x, hx⟩, Subset.rfl⟩ V
  have hm : Antitone (fun n ↦ (s n).val) := antitone_nat_of_succ_le fun n ↦ by
    rw [he]
    exact (hv _ _).trans sdiff_subset
  obtain ⟨m, hd⟩ := FeeblyCompactSpace.iff_countable.mp hf (fun n ↦ U (s n) (j n))
    (fun _ ↦ hu _ _) hcov
  obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp hd _ (s (m + 1)).property.1
    (s (m + 1)).property.2.1
  obtain ⟨n, hnm, hzn⟩ := mem_iUnion₂.mp hz'
  have hmem : z ∈ (s (n + 1)).val := hm (Nat.succ_le_succ hnm) hz
  rw [he] at hmem
  exact (hv _ _ hmem).2 hzn

end TopologyByExample.SemiHausdorffSpace
