/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiParacompact
public import TopologyByExample.Spaces.PsiBranches

/-!
# Countable paracompactness of branch spaces

A branch Ψ-space is countably paracompact exactly when its set of branches
is a Δ-set. See Rodrigues, Ronchim and Szeptycki, *Special sets of reals
and weak forms of normality on Isbell–Mrówka spaces*, Section 5.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PsiPartitions

open Ellentuck Set Filter

/-- A Δ-set admits open expansions with empty intersection for decreasing
sequences of arbitrary subsets with empty intersection. -/
def DeltaSet (X : Set Bits) : Prop :=
  ∀ S : ℕ → Set X, Antitone S → ⋂ n, S n = ∅ → ∃ U : ℕ → Set X,
    (∀ n, IsOpen (U n)) ∧ (∀ n, S n ⊆ U n) ∧ ⋂ n, U n = ∅

namespace branches

variable (X : Set Bits)

private theorem deltaSet_of_expansions (h : (branches X).Expansions) : DeltaSet X := by
  intro S hs he
  obtain ⟨Z, hz, hi⟩ := h S hs he
  let U := fun k : ℕ ↦ ⋂ m ∈ Iic k, ⋃ n ≥ k, {x : X | prefixCode x.val n ∈ Z m}
  refine ⟨U, ?_, ?_, ?_⟩
  · intro k
    apply (finite_Iic k).isOpen_biInter
    intro m _
    exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ isOpen_codes (Z m) n
  · intro k x hx
    refine mem_iInter₂.mpr fun m hm ↦ ?_
    have hf := (hz m x (hs hm hx)).preimage (prefixCode_injective x.val).injOn
    obtain ⟨l, hl⟩ := hf.bddAbove
    let n := max k (l + 1)
    refine mem_iUnion₂.mpr ⟨n, le_max_left _ _, ?_⟩
    by_contra hn
    exact (Nat.not_succ_le_self l) ((le_max_right _ _).trans
      (hl (show n ∈ prefixCode x.val ⁻¹' ((branches X).trace x \ Z m) from
        ⟨mem_range_self n, hn⟩)))
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨m, hm⟩ := hi x
  obtain ⟨l, hl⟩ := (hm.preimage (prefixCode_injective x.val).injOn).bddAbove
  let k := max m (l + 1)
  have hu : x ∈ U k := mem_iInter.mp hx k
  obtain ⟨n, hn, hz⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hu m (mem_Iic.mpr (le_max_left _ _)))
  exact (Nat.not_succ_le_self l) (((le_max_right m (l + 1)).trans hn).trans
    (hl (show n ∈ prefixCode x.val ⁻¹' ((branches X).trace x ∩ Z m) from
      ⟨mem_range_self n, hz⟩)))

private theorem expansions_of_deltaSet (h : DeltaSet X) : (branches X).Expansions := by
  intro S hs he
  obtain ⟨V, ho, hv, hi⟩ := h S hs he
  let Z (m : ℕ) := {c | ∀ (y : X) n, prefixCode y.val n = c → y ∈ V m}
  refine ⟨Z, ?_, ?_⟩
  · intro m x hx
    obtain ⟨k, hk⟩ := eventually_atTop.1 (eventually_codes (ho m) (hv m hx))
    apply ((finite_Iio k).image (prefixCode x.val)).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, ?_, rfl⟩
    apply mem_Iio.mpr
    by_contra! hkn
    apply hn
    intro y l he
    obtain rfl := prefixCode_length he
    exact hk _ hkn _ he
  intro x
  obtain ⟨m, hm⟩ := not_forall.mp (mt mem_iInter.mpr (eq_empty_iff_forall_notMem.mp hi x))
  refine ⟨m, Set.finite_empty.subset ?_⟩
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact (hm (hn x n rfl)).elim

/-- The Δ-set criterion for countable paracompactness of a branch space. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (branches X).Space ↔ DeltaSet X :=
  (branches X).countablyParacompactSpace_iff.trans
    ⟨deltaSet_of_expansions X, expansions_of_deltaSet X⟩

end branches

end TopologyByExample.PsiPartitions
