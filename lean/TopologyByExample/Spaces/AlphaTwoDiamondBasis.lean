/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondCapture
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The initial rows prevent the first alpha property

A countable set converging to zero lies in a finite block by compact
capture. Some initial row remains rich for that block, so infinitely
many of its spikes are omitted.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

variable {G : Agenda} {s : State}

/-- The distinguished sequence in an initial row. -/
def basisSeq (s : State) (n k : ℕ) := gen s (.inl n) (unit k)

theorem Good.basis_injective (g : Good s) (n : ℕ) : Injective (basisSeq s n) := by
  intro i j he
  have h : spike s.M n i (.inl (n,j)) = spike s.M n j (.inl (n,j)) :=
    congrFun (congrArg Subtype.val he) _
  by_contra hn
  simp [g.basis, hn] at h

theorem basis_converges (s : State) (n : ℕ) :
    Converges 0 (range (basisSeq s n)) := by
  intro U hu
  have hf : (basisSeq s n ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
    rw [Nat.cofinite_eq_atTop]
    exact gen_tendsto s (.inl n) hu)
  refine (hf.image (basisSeq s n)).subset ?_
  rintro _ ⟨⟨i,rfl⟩,hi⟩
  exact ⟨i,hi,rfl⟩

theorem Complete.bounded_set (h : Complete G s)
    {A : Set (Points s)} (hc : A.Countable) (ht : Converges 0 A) :
    ∃ d, A ⊆ part s d := by
  have ht' : Tendsto (Subtype.val : A → Points s) cofinite (𝓝 0) := by
    intro U hu
    exact mem_cofinite.mpr (((ht U hu).preimage Subtype.val_injective.injOn).subset
      fun x hx ↦ ⟨x.property,hx⟩)
  have hk : IsCompact (insert (0 : Points s) A) := by
    simpa only [Subtype.range_coe] using ht'.isCompact_insert_range_of_cofinite
  obtain ⟨f,hf⟩ := (hc.insert 0).exists_eq_range (insert_nonempty ..)
  obtain ⟨d,hd⟩ := h.sequence _ hk f (fun i ↦ by rw [hf]; exact mem_range_self _)
  exact ⟨d,(subset_insert _ _).trans (hf.subset.trans (range_subset_iff.mpr hd))⟩

theorem Complete.not_one (h : Complete G s) : ¬ Space .one (Points s) := by
  intro ha
  obtain ⟨A,_,hc,_,ht,hk⟩ := ha.out 0 (fun n ↦ range (basisSeq s n))
    (fun n ↦ ⟨countable_range _,infinite_range_of_injective (h.good.basis_injective n),
      basis_converges s n⟩) (by simp)
  obtain ⟨d,hd⟩ := h.bounded_set hc ht
  obtain ⟨n,hn⟩ := (h.good.rich d (by rw [h.rows]; exact subset_univ _)).nonempty
  have hf : (basisSeq s n ⁻¹' (range (basisSeq s n) \ A)).Finite :=
    (hk n).preimage (h.good.basis_injective n).injOn
  obtain ⟨N,hN⟩ := hf.bddAbove
  obtain ⟨l,hl,m,_,hm,hx⟩ := hn (N+1)
  have hm' : basisSeq s n l ∈ A := by
    by_contra he
    exact (not_lt.mpr (hN (show l ∈ basisSeq s n ⁻¹' (range (basisSeq s n) \ A)
      from ⟨mem_range_self _,he⟩))) hl
  exact hx (hm _ (hd hm'))

end TopologyByExample.Alpha.DiamondGroup
