/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.MetricSpace.ProperSpace.Real

/-!
# Ordinary intervals inside open sets

Taking interiors after projection to the ordinary line preserves
open denseness. In the other direction ordinary intervals provide a
countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I : Rule}

theorem submetrizable (I : Rule) : SubmetrizableSpace (Line I) := by
  refine ⟨_, continuous_iff_le_induced.mp (continuous_val (I := I)), ?_⟩
  let : TopologicalSpace (Line I) := induced val inferInstance
  exact (IsEmbedding.induced (coord I).injective).metrizableSpace

theorem open_interval {U : Set (Line I)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ a b : ℝ, a < b ∧ val ⁻¹' Ioo a b ⊆ U := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨b, hb, hs⟩ := right (ho.mem_nhds hx)
  exact ⟨x.val, b, hb, (preimage_mono Ioo_subset_Ico_self).trans hs⟩

theorem pi_weight (I : Rule) : CountablePiWeight (Line I) := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := (CountablePiWeight.of_second (X := ℝ)).out
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.preimage (val : Line I → ℝ))⟩
  · rintro _ ⟨U, hu, rfl⟩
    obtain ⟨x, hx⟩ := (hb U hu).2
    exact ⟨(hb U hu).1.preimage continuous_val, ⟨x⟩, hx⟩
  · intro V ho hv
    obtain ⟨a, b, h, hs⟩ := open_interval ho hv
    obtain ⟨U, hu, ht⟩ := hr _ isOpen_Ioo (nonempty_Ioo.mpr h)
    exact ⟨_, mem_image_of_mem _ hu, (preimage_mono ht).trans hs⟩

theorem dense_interior {U : Set (Line I)} (ho : IsOpen U) (hu : Dense U) :
    Dense (interior (val '' U)) := by
  apply dense_iff_inter_open.mpr
  rintro V hv ⟨x, hx⟩
  obtain ⟨y, hy, hy'⟩ := hu.inter_open_nonempty _ (hv.preimage continuous_val)
    ⟨(⟨x⟩ : Line I), hx⟩
  obtain ⟨a, b, h, hs⟩ := open_interval (ho.inter (hv.preimage continuous_val)) ⟨y, hy', hy⟩
  obtain ⟨t, ht⟩ := nonempty_Ioo.mpr h
  exact ⟨t, (hs (show (⟨t⟩ : Line I) ∈ val ⁻¹' Ioo a b from ht)).2,
    interior_maximal (show Ioo a b ⊆ val '' U from fun r hr ↦
      ⟨⟨r⟩, (hs (show (⟨r⟩ : Line I) ∈ val ⁻¹' Ioo a b from hr)).1, rfl⟩) isOpen_Ioo ht⟩

theorem baire (I : Rule) : BaireSpace (Line I) := by
  refine ⟨fun U ho hu ↦ dense_iff.mpr ?_⟩
  apply (BaireSpace.baire_property (fun n ↦ interior (val '' U n)) (fun _ ↦ isOpen_interior)
    (fun n ↦ dense_interior (ho n) (hu n))).mono
  intro x hx
  refine ⟨⟨x⟩, mem_iInter.mpr fun n ↦ ?_, rfl⟩
  obtain ⟨y, hy, rfl⟩ := interior_subset (mem_iInter.mp hx n)
  exact hy

end Line

end TopologyByExample.LeftDeletion
