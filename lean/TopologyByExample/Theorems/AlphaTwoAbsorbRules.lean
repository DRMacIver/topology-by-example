/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoAbsorbOpen
public import TopologyByExample.Theorems.AlphaTwoAbsorbBlocks
public import TopologyByExample.Theorems.AlphaTwoAbsorbKernel
public import TopologyByExample.Theorems.AlphaTwoAbsorbThin
import TopologyByExample.Theorems.AlphaProductsClosed
import TopologyByExample.Theorems.AlphaProductsCopies
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Theorems.QuotientCoverTests
import Mathlib.Topology.Algebra.SeparationQuotient.Basic

/-!
# Upgrading α₄ in a strategically k-Menger group

Inside a compact set absorbing convergence at the identity, form the
compact subgroup of limits of ordered tail products. Its small weight
gives α₁ selection for the original rows. The quotient transfers remove
the separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Absorber

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

open CoverGames Cardinals CardinalCharacteristics

/-- Every compact subgroup has weight less than the bounding number. -/
def SmallSubgroups (G : Type u) [TopologicalSpace G] [Group G] : Prop :=
  ∀ K : Subgroup G, IsCompact (K : Set G) → weight K < Cardinal.lift.{u} boundingNumber

/-- The compact group weight bound applies to every compact subgroup. -/
theorem small_subgroups [Space .four G] : SmallSubgroups G := by
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Space .four K := of_embedding IsEmbedding.subtypeVal
  exact CompactGroup.small_weight

variable [T2Space G] {U C : Set G}

private theorem at_one (hw : SmallSubgroups G) (h1 : 1 ∈ U) (hu : IsSeqClosed Uᶜ) (hsub : U ⊆ C)
    (hc : IsCompact C) (S : ℕ → Set G) (hs : ∀ n, (S n).Countable ∧ Converges 1 (S n)) :
    ∃ A ⊆ ⋃ n, S n, (∀ n, (S n \ A).Finite) ∧ Converges 1 A := by
  obtain ⟨R, P, hr, hf, he, hp, hm, hstep⟩ :=
    blocks h1 hu S (fun n ↦ (hs n).2)
  let T (n) := {z | Word R n z}
  have ht (n) : T n ⊆ C := by
    intro z hz
    have h := Word.product hp hm hstep hz _ (he n)
    rw [one_mul] at h
    exact hsub h
  obtain ⟨K, hk, hlim⟩ := kernel hc ht
  have hR (n) : (R n).Countable ∧ Converges 1 (R n) :=
    ⟨(hs n).1.mono (hr n), fun V hv ↦ ((hs n).2 _ hv).subset (sdiff_subset_sdiff_left (hr n))⟩
  obtain ⟨A, ha, he', hv⟩ := thin hc K (hw K hk) T ht (fun z ↦ (hlim z).mpr) R hR
    (fun _ _ h _ hx ↦ Word.single h hx)
  refine ⟨A, ha.trans (iUnion_mono hr), fun n ↦ ((hf n).union (he' n)).subset ?_, hv⟩
  intro z hz
  by_cases h : z ∈ R n
  · exact .inr ⟨h, hz.2⟩
  exact .inl ⟨hz.1, h⟩

/-- A sequentially open set inside a compact set suffices under the weight bound. -/
theorem one_of_open (hw : SmallSubgroups G) (h1 : 1 ∈ U) (hu : IsSeqClosed Uᶜ) (hsub : U ⊆ C)
    (hc : IsCompact C) : Space .one G := by
  constructor
  intro x S hs _
  let e := Homeomorph.mulRight x⁻¹
  have hx : e x = 1 := mul_inv_cancel _
  have hg (n) : (e '' S n).Countable ∧ Converges 1 (e '' S n) :=
    ⟨(hs n).1.image _, hx ▸ (hs n).2.2.map e.continuous⟩
  obtain ⟨A, ha, he, ht⟩ := at_one hw h1 hu hsub hc _ hg
  rw [← image_iUnion] at ha
  let B := e ⁻¹' A
  have hB : B ⊆ ⋃ n, S n := fun z hz ↦ by
    obtain ⟨w, hw, he⟩ := ha hz
    exact e.injective he ▸ hw
  have hfin (n) : (S n \ B).Finite := ((he n).preimage e.injective.injOn).subset
    fun z hz ↦ ⟨mem_image_of_mem _ hz.1, hz.2⟩
  refine ⟨B, hB, (countable_iUnion fun n ↦ (hs n).1).mono hB, ?_, ?_, hfin⟩
  · intro hf
    exact (hs 0).2.1 (((hfin 0).union hf).subset fun _ h ↦
      or_iff_not_imp_right.mpr fun hn ↦ ⟨h, hn⟩)
  exact (show Converges (e x) A from hx.symm ▸ ht).trace e.isEmbedding

/-- Criterion for the five α-properties in a strategically k-Menger group. -/
theorem criterion (h : Wins .compact .fin .history G) (k : Kind) :
    Space k G ↔ SmallSubgroups G ∧
      ∃ U C : Set G, 1 ∈ U ∧ IsSeqClosed Uᶜ ∧ U ⊆ C ∧ IsCompact C := by
  constructor
  · intro hk
    have : Space .four G := by
      cases k with
      | one => exact of_one hk
      | half => exact three_four (two_three (half_two hk))
      | two => exact three_four (two_three hk)
      | three => exact three_four hk
      | four => exact hk
    exact ⟨small_subgroups, compact_neighbourhood h⟩
  rintro ⟨hw, U, C, h1, hu, hs, hc⟩
  exact of_one (one_of_open hw h1 hu hs hc)

/-- In an α₄ group it suffices to absorb all null sequences in a compact set. -/
theorem one_of_absorption [Space .four G] (hc : IsCompact C)
    (h : ∀ s : ℕ → G, Tendsto s atTop (𝓝 1) → ∀ᶠ n in atTop, s n ∈ C) :
    Space .one G := by
  have : AdmitsTopologicalGroupStructure G := ⟨inferInstance, inferInstance⟩
  refine one_of_open (U := (seqClosure Cᶜ)ᶜ) small_subgroups ?_ ?_ ?_ hc
  · rintro ⟨s, hs, ht⟩
    obtain ⟨n, hn⟩ := (h s ht).exists
    exact hs n hn
  · rw [compl_compl]
    exact isSeqClosed_seqClosure_of_group _
  exact fun _ hx ↦ by_contra fun hn ↦ hx (subset_seqClosure hn)

variable {X : Type u} [TopologicalSpace X] [AdmitsTopologicalGroupStructure X] [Space .four X]

/-- Every strategically k-Menger group with α₄ has α₁. -/
theorem one (h : Wins .compact .fin .history X) : Space .one X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have := KolmogorovQuotient.alphaFour_iff.mpr (inferInstance : Space .four X)
  have hw := QuotientCoverTests.wins_iff.mpr h
  exact KolmogorovQuotient.alphaOne_iff.mp ((criterion hw .one).mpr
    ((criterion hw .four).mp this))

end TopologyByExample.Alpha.Absorber
