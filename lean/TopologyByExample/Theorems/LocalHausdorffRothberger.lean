/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.AdaptiveSelections

/-!
# Locally Hausdorff Rothberger spaces are punctiform

If a compact subspace contained a nonempty subset without isolated points,
an adaptive sequence of open covers could always leave an open piece of
that subset uncovered. Compactness would prevent any play from covering
the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [LocallyHausdorffSpace X]

private theorem avoid_open_part {A O : Set X} (ha : Preperfect A) (ho : IsOpen O)
    (hn : (O ∩ A).Nonempty) (y : X) :
    ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∃ V ⊆ O, IsOpen V ∧ (V ∩ A).Nonempty ∧ Disjoint U (V ∩ A) := by
  obtain ⟨W, hw, ht⟩ := LocallyHausdorffSpace.out y
  obtain ⟨H, hs, hh, hy⟩ := mem_nhds_iff.mp hw
  have : T2Space H := (IsEmbedding.inclusion hs).t2Space
  by_cases he : ((H ∩ O) ∩ A).Nonempty
  · have h : ∃ z ∈ (H ∩ O) ∩ A, y ≠ z := by
      obtain ⟨z, hz⟩ := he
      by_cases hyz : y = z
      · subst z
        obtain ⟨w, hw, hne⟩ := preperfect_iff_nhds.mp ha y hz.2 _
          ((hh.inter ho).mem_nhds hz.1)
        exact ⟨w, hw, hne.symm⟩
      exact ⟨z, hz, hyz⟩
    obtain ⟨z, ⟨⟨hz, hzo⟩, hza⟩, hne⟩ := h
    let a : H := ⟨y, hy⟩
    let b : H := ⟨z, hz⟩
    obtain ⟨U, V, hu, hv, hay, hbz, hd⟩ := t2_separation
      (show a ≠ b from fun h ↦ hne (congrArg Subtype.val h))
    refine ⟨_, hh.isOpenMap_subtypeVal _ hu, ⟨a, hay, rfl⟩, (Subtype.val '' V) ∩ O,
      inter_subset_right, (hh.isOpenMap_subtypeVal _ hv).inter ho, ⟨z, ⟨⟨b, hbz, rfl⟩, hzo⟩,
        hza⟩, (disjoint_image_of_injective Subtype.val_injective hd).mono_right
          (inter_subset_left.trans inter_subset_left)⟩
  exact ⟨H, hh, hy, O, Subset.rfl, ho, hn, disjoint_left.mpr fun z hz h ↦
    he ⟨z, ⟨hz, h.1⟩, h.2⟩⟩

/-- No compact set in a locally Hausdorff Rothberger space contains a nonempty
subset without isolated points. -/
theorem preperfect_empty_of_compact (hw : Wins .point .one .sequence X)
    {K A : Set X} (hk : IsCompact K) (hs : A ⊆ K) (ha : Preperfect A) : A = ∅ := by
  classical
  by_contra h
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp h
  have : LindelofSpace X := menger_lindelof hw.finite
  let S := {O : Set X // IsOpen O ∧ (O ∩ A).Nonempty}
  have step (s : S) : ∃ (U : ℕ → Set X) (V : ℕ → S), (∀ n, IsOpen (U n)) ∧
      (∀ y, ∃ n, y ∈ U n) ∧ ∀ n, (V n).val ⊆ s.val ∧ Disjoint (U n) ((V n).val ∩ A) := by
    choose W ho hp B hb hv hn hd using avoid_open_part ha s.property.1 s.property.2
    obtain ⟨I, hi, hc⟩ := isLindelof_univ.elim_countable_subcover W ho
      (fun y _ ↦ mem_iUnion.mpr ⟨y, hp y⟩)
    obtain ⟨y, hy, -⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    obtain ⟨f, rfl⟩ := hi.exists_eq_range ⟨y, hy⟩
    refine ⟨W ∘ f, fun n ↦ ⟨B (f n), hv _, hn _⟩, fun n ↦ ho _, fun z ↦ ?_,
      fun n ↦ ⟨hb _, hd _⟩⟩
    obtain ⟨_, ⟨n, rfl⟩, hz⟩ := mem_iUnion₂.mp (hc (mem_univ z))
    exact ⟨n, hz⟩
  choose U V ho hc hnext using step
  let s₀ : S := ⟨univ, isOpen_univ, x, mem_univ _, hx⟩
  obtain ⟨s, j, -, he, hcov⟩ := adaptive_selection hw ⟨x⟩ U ho hc (by simp) s₀ V
  have hm : Antitone (fun n ↦ (s n).val) := antitone_nat_of_succ_le fun n ↦ by
    rw [he]
    exact (hnext _ _).1
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover (fun n ↦ U (s n) (j n)) (fun _ ↦ ho _ _)
    (fun z _ ↦ mem_iUnion.mpr (hcov z))
  obtain ⟨N, hN⟩ := F.finite_toSet.bddAbove
  obtain ⟨z, hz, hza⟩ := (s (N + 1)).property.2
  obtain ⟨n, hn, hu⟩ := mem_iUnion₂.mp (hf (hs hza))
  have hzn : z ∈ (s (n + 1)).val := hm (Nat.succ_le_succ (hN hn)) hz
  rw [he] at hzn
  exact disjoint_left.mp (hnext _ _).2 hu ⟨hzn, hza⟩

/-- Locally Hausdorff Rothberger spaces are punctiform. -/
theorem punctiform_of_locallyHausdorff (hw : Wins .point .one .sequence X) :
    PunctiformSpace X := by
  have : T1Space X := LocallyHausdorffSpace.t1
  refine ⟨fun K hk hp ↦ ?_⟩
  by_contra h
  have hn := not_subsingleton_iff.mp h
  exact hn.nonempty.ne_empty
    (preperfect_empty_of_compact hw hk Subset.rfl (hp.preperfect_of_nontrivial hn))

/-- A locally Hausdorff Rothberger space with compact neighbourhoods is scattered. -/
theorem scattered_of_locallyHausdorff [WeaklyLocallyCompactSpace X]
    (hw : Wins .point .one .sequence X) : ScatteredSpace X := by
  refine ⟨fun A ha ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
  have hn : (interior K ∩ A).Nonempty := ⟨x, mem_interior_iff_mem_nhds.mpr hxk, hx⟩
  exact hn.ne_empty (preperfect_empty_of_compact hw hk
    (inter_subset_left.trans interior_subset) (ha.open_inter isOpen_interior))

/-- Without isolated points a locally Hausdorff Rothberger space has no compact
neighbourhoods. -/
theorem nowhere_of_locallyHausdorff (hw : Wins .point .one .sequence X)
    (hn : ¬HasIsolatedPoint X) : NowhereLocallyCompactSpace X := by
  have : PerfectSpace X :=
    by_contra fun h ↦ hn (hasIsolatedPoint_iff_not_perfectSpace.mpr h)
  exact ⟨fun _ hk ↦ preperfect_empty_of_compact hw hk interior_subset
    isOpen_interior.preperfect⟩

end TopologyByExample.CoverGames
