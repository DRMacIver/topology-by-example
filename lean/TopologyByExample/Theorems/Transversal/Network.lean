/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Tests
public import TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# Countable cs*-networks and full transversals

It suffices to test on countable supports. If every thinning has a
convergent full transversal, then inside any neighbourhood there is a
finite union of network members containing almost all points of almost
all rows. A second diagonal argument keeps tails from every row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
  {D : Set X} {L : Set (Set X)}

/-- A cs*-network tested only on convergent subsets of D. The centre can
always be added to each network member. -/
def NetworkOn (x : X) (D : Set X) (L : Set (Set X)) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U → ∀ A ⊆ D, A.Infinite → Converges x A →
    ∃ W ∈ L, W ⊆ U ∧ (W ∩ A).Infinite

/-- Countable cs*-character of the subspace supplies an ambient family. -/
theorem networkOn_of_subspace (hx : x ∈ D) (h : CountableCsStar D) :
    ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L := by
  let f : D → X := Subtype.val
  let y : D := ⟨x, hx⟩
  obtain ⟨L, hl, hw⟩ := h y
  refine ⟨Set.image f '' L, hl.image _, fun U hu hxu A ha hi hc ↦ ?_⟩
  have he : f '' (f ⁻¹' A) = A :=
    image_preimage_eq_of_subset fun z hz ↦ ⟨⟨z, ha hz⟩, rfl⟩
  have ht : Converges y (f ⁻¹' A) :=
    (converges_image_iff IsEmbedding.subtypeVal (show f y = x from rfl) _).mp
      (show Converges x (f '' (f ⁻¹' A)) by rw [he]; exact hc)
  obtain ⟨W, hm, hs, hin⟩ := hw _ (hu.preimage continuous_subtypeVal) hxu _
    (.of_image f (by rw [he]; exact hi)) ht
  refine ⟨_, mem_image_of_mem _ hm, image_subset_iff.mpr hs, ?_⟩
  exact (hin.image Subtype.val_injective.injOn).mono (by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨mem_image_of_mem _ hz.1, hz.2⟩)

/-- If a union of network members cannot almost cover almost all rows
then a thinner diagonal escapes each individual member. -/
theorem HasFull.finite_cover (h : HasFull x s) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) (hl : L.Countable)
    (hw : NetworkOn x D L) {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ F : Set (Set X), (F.Finite ∧ F ⊆ L) ∧ ⋃₀ F ⊆ U ∧ ¬ Large s (⋃₀ F)ᶜ := by
  obtain ⟨e, he⟩ := (hl.insert ∅).exists_eq_range (insert_nonempty _ _)
  let F n := (e '' Iic n) ∩ {W | W ∈ L ∧ W ⊆ U}
  have hf (n) : (F n).Finite := ((finite_Iic n).image _).inter_of_left _
  by_contra! hn
  have hb (n) : Large s (⋃₀ F n)ᶜ :=
    hn (F n) ⟨hf n, fun _ hz ↦ hz.2.1⟩ (sUnion_subset fun _ hz ↦ hz.2.2)
  obtain ⟨A, ha, hA, hit⟩ := h.simultaneous hs hd _ hb
  obtain ⟨a, hi, hm⟩ := choose_distinct _ hit
  have ht : range a ⊆ A := range_subset_iff.mpr fun n ↦ (hm n).1
  obtain ⟨W, hW, hsub, hin⟩ := hw U hu hx _ (ht.trans (ha.trans (iUnion_subset her)))
    (infinite_range_of_injective hi) (hA.subset ht)
  obtain ⟨j, rfl⟩ := show W ∈ range e from he ▸ mem_insert_of_mem _ hW
  apply hin
  refine ((finite_Iio j).image a).subset ?_
  rintro _ ⟨hz, n, rfl⟩
  exact ⟨n, lt_of_not_ge fun hj ↦ (hm n).2
    ⟨e j, ⟨mem_image_of_mem _ (mem_Iic.mpr hj), hW, hsub⟩, hz⟩, rfl⟩

/-- A countable cs*-network on the support provides cofinite capture
on every row under the full transversal hypothesis. -/
theorem HasFull.of_network (h : HasFull x s) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) (hl : L.Countable)
    (hw : NetworkOn x D L) :
    ∃ A, Converges x A ∧ Captures s A .one := by
  let G := {F : Set (Set X) | (F.Finite ∧ F ⊆ L) ∧ ¬ Large s (⋃₀ F)ᶜ}
  have hg : G.Countable := (countable_ofPred_finite_subset hl).mono fun _ hz ↦ hz.1
  obtain ⟨F, hf, -, hn⟩ := h.finite_cover hs hd her hl hw isOpen_univ (mem_univ x)
  obtain ⟨f, he⟩ := hg.exists_eq_range ⟨F, hf, hn⟩
  have hm (n) : f n ∈ G := he.symm ▸ mem_range_self n
  obtain ⟨A, -, hc, hb⟩ := trim (s := s) (fun n ↦ (⋃₀ f n)ᶜ) fun n ↦ (hm n).2
  refine ⟨A, fun V hv ↦ ?_, hc⟩
  obtain ⟨U, huv, hu, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨W, hw', hwU, hwc⟩ := h.finite_cover hs hd her hl hw hu hx
  obtain ⟨j, rfl⟩ := show W ∈ range f from he ▸ (show W ∈ G from ⟨hw', hwc⟩)
  exact hb Vᶜ (fun i ↦ (hs i).2.2 V hv) j (finite_empty.subset fun z hz ↦
    (hz.2 (fun h ↦ hz.1 (huv (hwU h)))).elim)

end TopologyByExample.Alpha.Transversal
