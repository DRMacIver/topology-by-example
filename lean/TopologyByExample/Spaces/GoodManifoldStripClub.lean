/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCarrier
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Club sections of closed long-strip sets

An unbounded closed subset of the long ray meets the ordinal cuts on a club.
The cofinality argument alternates points of the closed set with subsequent
ordinal cuts and takes their common supremum. This is the order-theoretic input
for the compact-vertical-slab proof of the strip-tail bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

/-- The well-order supplies its least element for the local order-topology argument. -/
local instance : OrderBot Index := WellFoundedLT.toOrderBot Index

/-- Countable bounded ordinal subsets have their ordinal suprema. -/
local instance : ConditionallyCompleteLinearOrderBot Index :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot Index

/-- This module uses the order topology only to prove the club projection lemma. -/
local instance : TopologicalSpace Index := Preorder.topology Index

local instance : OrderTopology Index := ⟨rfl⟩

private theorem continuous_cut : Continuous cut :=
  LongRay.continuous_ofOmegaOne.comp indexEquiv.toHomeomorph.continuous

/-- An unbounded closed subset of the long ray meets cofinally many ordinal cuts. -/
theorem isCofinal_cut_preimage {A : Set LongRay} (hAc : IsClosed A) (hA : ¬BddAbove A) :
    IsCofinal (cut ⁻¹' A) := by
  have hAcf := not_bddAbove_iff_isCofinal.1 hA
  choose x hxA hcx using fun a : Index ↦ hAcf (cut a)
  intro b
  let t : ℕ → Index := Nat.rec b fun _ a ↦ next (indexEquiv.symm (ofLex (x a)).1)
  have htstep (n : ℕ) : x (t n) < cut (t (n + 1)) := by
    change x (t n) < cut (next (indexEquiv.symm (ofLex (x (t n))).1))
    simpa only [cut, next, OrderIso.apply_symm_apply, LongRay.ofOmegaOne] using
      LongRay.lt_toLex_succ (x (t n))
  obtain ⟨d, hd⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range t)
  have htb : BddAbove (range t) := ⟨d, fun a ha ↦ (hd ha).le⟩
  let a : Index := sSup (range t)
  have hsup : IsLUB (range t) a := isLUB_csSup (range_nonempty t) htb
  have hcut : IsLUB (range (fun n ↦ cut (t n))) (cut a) := by
    change IsLUB (range (cut ∘ t)) (cut a)
    rw [Set.range_comp]
    exact hsup.isLUB_of_tendsto (strictMono_cut.monotone.monotoneOn (range t)) (range_nonempty t)
      continuous_cut.continuousAt.continuousWithinAt
  have hxSup : IsLUB (range (fun n ↦ x (t n))) (cut a) := by
    constructor
    · rintro _ ⟨n, rfl⟩
      exact (htstep n).le.trans (hcut.1 (mem_range_self (n + 1)))
    · intro z hz
      apply hcut.2
      rintro _ ⟨n, rfl⟩
      exact (hcx (t n)).trans (hz (mem_range_self n))
  refine ⟨a, ?_, hsup.1 (mem_range_self 0)⟩
  exact hAc.closure_subset (closure_mono (by
    rintro _ ⟨n, rfl⟩
    exact hxA (t n)) (hxSup.mem_closure (range_nonempty _)))

/-- Closed unbounded long-ray sets have a club of ordinal sections. -/
theorem isClub_cut_preimage {A : Set LongRay} (hAc : IsClosed A) (hA : ¬BddAbove A) :
    IsClub (cut ⁻¹' A) where
  dirSupClosed := by
    intro B hBA hB _ a ha
    exact (hAc.preimage continuous_cut).closure_subset
      (closure_mono hBA (ha.mem_closure hB))
  isCofinal := isCofinal_cut_preimage hAc hA

/-- A closed set with compact vertical factor and unbounded projection meets a club of
positive ordinal vertical sections. -/
theorem exists_club_sections {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    {C : Set (OpenLongRay × Y)} (hC : IsClosed C) (hCu : ¬BddAbove (Prod.fst '' C)) :
    ∃ D : Set Index, IsClub D ∧ ∀ a ∈ D, ∀ ha : zero < a,
      ∃ y : Y, (positiveCut ⟨a, ha⟩, y) ∈ C := by
  let A : Set OpenLongRay := Prod.fst '' C
  have hAc : IsClosed A := isClosedMap_fst_of_compactSpace C hC
  let B : Set LongRay := closure (Subtype.val '' A)
  have hBu : ¬BddAbove B := by
    rintro ⟨b, hb⟩
    obtain ⟨c, hbc⟩ := exists_gt b
    apply hCu
    refine ⟨⟨c, bot_le.trans_lt hbc⟩, fun x hx ↦ ?_⟩
    exact (hb (subset_closure (mem_image_of_mem Subtype.val hx))).trans hbc.le
  refine ⟨cut ⁻¹' B, isClub_cut_preimage isClosed_closure hBu, ?_⟩
  intro a ha hapos
  have hx : positiveCut ⟨a, hapos⟩ ∈ closure A := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact ha
  obtain ⟨p, hp, hpa⟩ := hAc.closure_subset hx
  refine ⟨p.2, ?_⟩
  simpa only [← hpa, Prod.eta] using hp

/-- Some compact vertical part retains an unbounded projection when the factor is
sigma compact. -/
theorem exists_compact_unbounded_projection {Y : Type*} [TopologicalSpace Y]
    [SigmaCompactSpace Y] (C : Set (OpenLongRay × Y)) (hCu : ¬BddAbove (Prod.fst '' C)) :
    ∃ K : Set Y, IsCompact K ∧ ¬BddAbove (Prod.fst '' {p ∈ C | p.2 ∈ K}) := by
  obtain ⟨K, hKc, hKcover⟩ := SigmaCompactSpace.exists_compact_covering (X := Y)
  by_contra! h
  choose b hb using fun n ↦ h (K n) (hKc n)
  obtain ⟨d, hd⟩ := OpenLongRay.bddAbove_of_countable (countable_range b)
  apply hCu
  refine ⟨d, ?_⟩
  rintro x ⟨p, hp, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hKcover.symm ▸ mem_univ p.2)
  exact (hb n ⟨p, ⟨hp, hn⟩, rfl⟩).trans (hd (mem_range_self n))

/-- The club-section conclusion holds for any sigma-compact vertical factor. -/
theorem exists_club_sections_sigmaCompact {Y : Type*} [TopologicalSpace Y]
    [SigmaCompactSpace Y] {C : Set (OpenLongRay × Y)}
    (hC : IsClosed C) (hCu : ¬BddAbove (Prod.fst '' C)) :
    ∃ D : Set Index, IsClub D ∧ ∀ a ∈ D, ∀ ha : zero < a,
      ∃ y : Y, (positiveCut ⟨a, ha⟩, y) ∈ C := by
  obtain ⟨K, hKc, hKu⟩ := exists_compact_unbounded_projection C hCu
  let : CompactSpace K := isCompact_iff_compactSpace.1 hKc
  let f : OpenLongRay × K → OpenLongRay × Y := fun p ↦ (p.1, p.2.val)
  have hf : Continuous f := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  have hproj : Prod.fst '' (f ⁻¹' C) = Prod.fst '' {p ∈ C | p.2 ∈ K} := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨f p, ⟨hp, p.2.property⟩, rfl⟩
    · rintro ⟨p, ⟨hp, hpK⟩, rfl⟩
      exact ⟨(p.1, ⟨p.2, hpK⟩), hp, rfl⟩
  obtain ⟨D, hD, hDC⟩ := exists_club_sections (hC.preimage hf) (hproj.symm ▸ hKu)
  refine ⟨D, hD, ?_⟩
  intro a ha hapos
  obtain ⟨y, hy⟩ := hDC a ha hapos
  exact ⟨y.val, hy⟩

end TopologyByExample.GoodManifold
