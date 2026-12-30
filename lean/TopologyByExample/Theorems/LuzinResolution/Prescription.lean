/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Singletons
public import TopologyByExample.Theorems.LuzinResolution.Locus
public import TopologyByExample.Theorems.LuzinResolution.Axis
public import TopologyByExample.Theorems.LuzinResolution.Local

/-!
# Prescribing an intrinsic closed subspace of the resolution

Choose the sites so that the singleton components of the locus
without second countable neighbourhoods form a prescribed compact
nowhere dense subset of the line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Components

open Metric

variable {K : Set ℝ}

variable {E U : Set ℝ}

/-- In a prism with placed Luzin sites, the points without second
countable neighbourhoods lie precisely over the chosen closure. -/
theorem locus_eq (h : Thin E) (hp : Placed E U) :
    locus (Space E) = axis E (closure U) := by
  ext p
  exact ((h.condensation_iff p).symm.trans (hp.locus p)).trans mem_axis.symm

/-- The singleton components lie exactly over the prescribed closed set. -/
theorem singletons_eq (A : Intervals K) (hk : IsClosed K) (hn : K.Nonempty)
    (hd : Dense Kᶜ) (h : Thin E) (hp : Placed E A.region) :
    singletons (Space E) = axis E K := by
  have he := locus_eq h hp
  have hd' : Disjoint K E := A.disjoint.mono_right hp.sub
  ext p
  constructor
  · rintro ⟨hx, hs⟩
    obtain ⟨ht, hv⟩ := mem_axis.mp (he ▸ hx)
    refine mem_axis.mpr ⟨?_, hv⟩
    by_contra hnot
    obtain ⟨J, hj, hc, hmem, hm⟩ := A.substantial hk hn ht hnot
    have hb := hj.trans A.bounded
    have H : axis E J ⊆ locus (Space E) := by
      rw [he]
      exact preimage_mono (image_mono hj)
    apply hm
    rw [← positions E hb]
    exact (hs _ H (connected_axis E hc hb) (mem_axis.mpr ⟨hmem, hv⟩)).image _
  intro hx
  obtain ⟨ht, hv⟩ := mem_axis.mp hx
  refine ⟨he.symm ▸ mem_axis.mpr ⟨A.near_region ht, hv⟩, ?_⟩
  intro Q hs hc hq
  rw [he] at hs
  have hj : t '' Q ⊆ closure A.region :=
    image_subset_iff.mpr fun _ h' ↦ (mem_axis.mp (hs h')).1
  have hn' := A.isolated_component hk hd (hc.image _ continuous_t.continuousOn)
    hj (mem_image_of_mem _ hq) ht
  have hq' : Q ⊆ axis E K := by
    intro y hy
    have he' : t y = t p := hn' (mem_image_of_mem _ hy) (mem_image_of_mem _ hq)
    exact mem_axis.mpr ⟨he'.symm ▸ ht, (mem_axis.mp (hs hy)).2⟩
  exact fun _ ha _ hb ↦ separates hd' (hq' ha) (hq' hb)
    (hn' (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- Any nonempty compact nowhere dense subset of the open axis
can be prescribed as the subspace of singleton components of the
locus with no second countable neighbourhood. -/
theorem prescribe (h : SetTheory.ExistsLuzinSet) (hk : IsClosed K) (hn : K.Nonempty)
    (hd : Dense Kᶜ) (hb : K ⊆ Ioo (-1 : ℝ) 1) :
    ∃ E : Set ℝ, Thin E ∧ ¬E.Countable ∧ (∀ x ∈ E, |x| ≤ 1) ∧
      (∃ U, Placed E U) ∧ Nonempty (singletons (Space E) ≃ₜ K) := by
  obtain ⟨B⟩ := centres hk hn hd hb
  obtain ⟨A⟩ := intervals B
  obtain ⟨E, he, hp⟩ := place h A.isOpen A.bounded
  refine ⟨E, he, ?_, hp.bounded, ⟨_, hp⟩, ?_⟩
  · intro hc
    exact hp.many _ Subset.rfl A.isOpen ⟨_, A.mem 0⟩ (hc.mono inter_subset_left)
  rw [singletons_eq A hk hn hd he hp]
  exact axis_homeo hk (hb.trans Ioo_subset_Icc_self) (A.disjoint.mono_right hp.sub)

end Components

end TopologyByExample.LuzinResolution
