/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigma
public import TopologyByExample.Theorems.CountableTypeProducts
public import TopologyByExample.Theorems.LindelofPowers

/-!
# Countable products of Lindelöf Σ-spaces

Approximate a product of compact witnesses by intersections of
cylinders with the prescribed coordinate sections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.LindelofSigma

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Products of two Lindelöf Σ-spaces remain Lindelöf Σ. -/
theorem prod (h : LindelofSigma X) (k : LindelofSigma Y) : LindelofSigma (X × Y) := by
  obtain ⟨N, hn, hp⟩ := h
  obtain ⟨M, hm, hq⟩ := k
  refine ⟨(fun z : Set X × Set Y ↦ z.1 ×ˢ z.2) '' (N ×ˢ M), (hn.prod hm).image _, fun z ↦ ?_⟩
  obtain ⟨K, hx, hk, hK⟩ := hp z.1
  obtain ⟨L, hy, hl, hL⟩ := hq z.2
  refine ⟨K ×ˢ L, ⟨hx, hy⟩, hk.prod hl, fun U hu ↦ ?_⟩
  obtain ⟨W, ho, hs, hw⟩ := mem_nhdsSet_iff_exists.mp hu
  obtain ⟨A, B, ha, hb, hka, hlb, hab⟩ := generalized_tube_lemma hk hl ho hs
  obtain ⟨C, hc, hkc, hca⟩ := hK _ (ha.mem_nhdsSet.mpr hka)
  obtain ⟨D, hd, hld, hdb⟩ := hL _ (hb.mem_nhdsSet.mpr hlb)
  exact ⟨_, ⟨(C, D), ⟨hc, hd⟩, rfl⟩, prod_mono hkc hld,
    (prod_mono hca hdb).trans (hab.trans hw)⟩

/-- Countable products of Lindelöf Σ-spaces are Lindelöf Σ. -/
theorem pi {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, LindelofSigma (A i)) : LindelofSigma (∀ i, A i) := by
  choose N hn hp using h
  let B : Set (Set (∀ i, A i)) := ⋃ i, Set.preimage (eval i) '' N i
  have hb : B.Countable := countable_iUnion fun i ↦ (hn i).image _
  refine ⟨sInter '' {F | F.Finite ∧ F ⊆ B}, (countable_ofPred_finite_subset hb).image _,
    fun x ↦ ?_⟩
  choose K hx hk hK using fun i ↦ hp i (x i)
  refine ⟨univ.pi K, fun i _ ↦ hx i, isCompact_univ_pi hk, fun U hu ↦ ?_⟩
  rw [nhdsSet_pi_of_isCompact hk] at hu
  obtain ⟨I, hi, V, hv, hvu⟩ := Filter.mem_pi.mp hu
  choose W hw hkw hwv using fun i ↦ hK i (V i) (hv i)
  let f : ι → Set (∀ i, A i) := fun i ↦ eval i ⁻¹' W i
  have hs : f '' I ⊆ B := image_subset_iff.mpr fun i _ ↦
    mem_iUnion.mpr ⟨i, mem_image_of_mem _ (hw i)⟩
  refine ⟨⋂₀ (f '' I), mem_image_of_mem _ ⟨hi.image _, hs⟩, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
  · refine mem_sInter.mpr ?_
    rintro _ ⟨i, _, rfl⟩
    exact hkw i (hy i trivial)
  · exact hvu fun i h ↦ hwv i (mem_sInter.mp hy _ (mem_image_of_mem f h))

/-- In particular every Lindelöf Σ-space is powerfully Lindelöf. -/
theorem powerful (h : LindelofSigma X) : PowerfullyLindelof X :=
  (pi (ι := ℕ) (A := fun _ ↦ X) (fun _ ↦ h)).lindelof

end TopologyByExample.LindelofSigma
