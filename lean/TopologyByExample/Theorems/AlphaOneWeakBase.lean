/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakBases
public import TopologyByExample.Theorems.CompactTests
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Weak bases at the point at infinity

An increasing sequence of sets cofinal over closed compact sets gives
a weak base at infinity if each closed subset of any stage is compact.
This criterion also forces countable extent in the ordinary subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open RadialMore CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- The complement of each weak basic set at infinity may contain only
compact closed subsets of the ordinary subspace. -/
@[expose] def Stages (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ E : ℕ → Set X, Monotone E ∧
    (∀ K : Set X, IsClosed K → IsCompact K → ∃ n, K ⊆ E n) ∧
    ∀ n, ∀ F ⊆ E n, IsClosed F → IsCompact F

/-- Weak first countability is inherited by the open subspace of ordinary points. -/
theorem weak_base_of_onePoint [h : Weak (OnePoint X)] : Weak X :=
  weak_of_openEmbedding isOpenEmbedding_coe h

/-- Take complements of the weak base at infinity. -/
theorem stages_of_weak [h : Weak (OnePoint X)] : Stages X := by
  let j : X → OnePoint X := (↑)
  obtain ⟨B, -, hb, ho⟩ := h.out
  refine ⟨fun n ↦ (j ⁻¹' B ∞ n)ᶜ, fun _ _ h ↦ compl_subset_compl.mpr
    (preimage_mono (hb _ h)), ?_, ?_⟩
  · intro K hc hk
    obtain ⟨n, hn⟩ := (ho _).mp (isOpen_compl_image_coe.mpr ⟨hc, hk⟩) ∞
      infty_notMem_image_coe
    exact ⟨n, fun x hx hxb ↦ hn hxb (mem_image_of_mem _ hx)⟩
  intro n F hs hc
  apply (isOpen_compl_image_coe.mp ?_).2
  rw [ho]
  intro z hz
  cases z with
  | infty =>
    refine ⟨n, ?_⟩
    rintro _ hm ⟨x, hx, rfl⟩
    exact hs hx hm
  | coe x =>
    have hx : x ∈ Fᶜ := fun h ↦ hz (mem_image_of_mem _ h)
    obtain ⟨m, hm⟩ := (ho _).mp (isOpen_image_coe.mpr hc.isOpen_compl) ↑x
      (mem_image_of_mem _ hx)
    refine ⟨m, hm.trans ?_⟩
    rintro _ ⟨y, hy, rfl⟩ ⟨w, hw, he⟩
    exact hy (OnePoint.coe_injective he ▸ hw)

/-- Combine the weak base on the open subspace with the complements of the stages. -/
theorem weak_of_stages [h : Weak X] (he : Stages X) : Weak (OnePoint X) := by
  let j : X → OnePoint X := (↑)
  obtain ⟨B, hb, hd, ho⟩ := h.out
  obtain ⟨E, hm, hc, ht⟩ := he
  let D : OnePoint X → ℕ → Set (OnePoint X) := OnePoint.rec
    (fun n ↦ (j '' E n)ᶜ) fun x n ↦ j '' B x n
  refine ⟨D, ?_, ?_, fun U ↦ ?_⟩
  · rintro (_ | x) n
    · exact infty_notMem_image_coe
    exact mem_image_of_mem _ (hb x n)
  · rintro (_ | x) i k hik
    · exact compl_subset_compl.mpr (image_mono (hm hik))
    exact image_mono (hd x hik)
  constructor
  · intro hU z hz
    cases z with
    | infty =>
      obtain ⟨hcl, hk⟩ := (isOpen_iff_of_mem hz).mp hU
      obtain ⟨n, hn⟩ := hc _ hcl hk
      refine ⟨n, ?_⟩
      intro y hy
      cases y with
      | infty => exact hz
      | coe x => exact by_contra fun hx ↦ hy ⟨x, hn hx, rfl⟩
    | coe x =>
      obtain ⟨n, hn⟩ := (ho _).mp (hU.preimage OnePoint.continuous_coe) x hz
      exact ⟨n, image_subset_iff.mpr hn⟩
  intro hU
  have hu : IsOpen (j ⁻¹' U) := by
    refine (ho _).mpr fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := hU (j x) hx
    exact ⟨n, image_subset_iff.mp hn⟩
  by_cases hi : ∞ ∈ U
  · obtain ⟨n, hn⟩ := hU ∞ hi
    refine (isOpen_iff_of_mem hi).mpr ⟨hu.isClosed_compl, ht n _ ?_ hu.isClosed_compl⟩
    intro x hx
    refine by_contra fun he ↦ hx (hn ?_)
    rintro ⟨y, hy, hyx⟩
    exact he (OnePoint.coe_injective hyx ▸ hy)
  exact (isOpen_iff_of_notMem hi).mpr hu

/-- Exact criterion for weak first countability of a one-point compactification. -/
theorem weak_iff : Weak (OnePoint X) ↔ Weak X ∧ Stages X :=
  ⟨fun _ ↦ ⟨weak_base_of_onePoint, stages_of_weak⟩, fun ⟨_, h⟩ ↦ weak_of_stages h⟩

/-- Ordinary compact stages already have the required closed subset property. -/
theorem weak_of_hemi [Weak X] [h : Hemicompact X] : Weak (OnePoint X) := by
  obtain ⟨K, hk, hs⟩ := h.out
  let E (n : ℕ) := ⋃ i ≤ n, K i
  have hm : Monotone E := fun _ _ h ↦ iUnion₂_mono' fun i hi ↦
    ⟨i, le_trans hi h, Subset.rfl⟩
  have hc (n) : IsCompact (E n) :=
    (finite_Iic n).isCompact_biUnion fun i _ ↦ hk i
  refine weak_of_stages ⟨E, hm, fun C _ hC ↦ ?_, fun n _ he hf ↦
    (hc n).of_isClosed_subset hf he⟩
  obtain ⟨n, hn⟩ := hs C hC
  exact ⟨n, hn.trans fun _ hx ↦ mem_iUnion₂.mpr ⟨n, le_rfl, hx⟩⟩

/-- Closed discrete sets meet each weak stage in only finitely many points. -/
theorem extent_of_weak [Weak (OnePoint X)] :
    ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro S hs
  by_contra hn
  have hc {A : Set X} (ha : A ⊆ S) : IsClosed A :=
    isClosed_iff_accPt.mpr fun x hx ↦ (hn ⟨x, hx.mono (principal_mono.mpr ha)⟩).elim
  obtain ⟨E, -, hco, ht⟩ := stages_of_weak (X := X)
  have hf (n) : (S ∩ E n).Finite := by
    by_contra hi
    have hk := ht n _ inter_subset_right (hc (A := S ∩ E n) inter_subset_left)
    obtain ⟨x, -, hx⟩ := hk.isCountablyCompact.exists_accPt_of_infinite Subset.rfl hi
    exact hn ⟨x, hx.mono (principal_mono.mpr inter_subset_left)⟩
  apply hs
  refine (countable_iUnion fun n ↦ (hf n).countable).mono fun x hx ↦ ?_
  obtain ⟨n, he⟩ := hco {x} (hc (singleton_subset_iff.mpr hx)) isCompact_singleton
  exact mem_iUnion.mpr ⟨n, hx, he rfl⟩

end TopologyByExample.OnePointTests
