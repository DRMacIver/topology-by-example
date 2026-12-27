/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Order
public import TopologyByExample.OpenProblems.Resolved.TightModel.Tag
import Mathlib.Data.Set.Finite.Lattice

/-!
# Moving a finite restriction down a branch

The same finite loss calculation works for reading a dense request
below a submodel height and for protecting a previously issued promise
above the height.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

/-- A pattern that fits a node fits any longer node. -/
theorem fits_mono (hd : d ∈ B.T) (ht : t ∈ B.T) (hdt : d ⊆ t) (h : Fits u d) : Fits u t :=
  fun v hv _ hi ↦ (bin_of_mem B.souslin hd).dom_subset (bin_of_mem B.souslin ht)
    hdt (h v hv hi)

/-- A lower reading refines the upper one on all entries with ordinal
below δ, provided finitely many more exceptions are made. -/
theorem refine_mask (hδ : δ ∈ aleph1In V) (hu : u ∈ b3FinSubsetsIn V B.T)
    (hd : d ∈ B.T) (ht : t ∈ B.T) (hdt : d ⊆ t) (h : Fits u d)
    (he : e ∈ b3FinSubsetsIn V (aleph1In V)) :
    ∃ f ∈ b3FinSubsetsIn V δ, ∀ s i, i ∈ δ → ZFSet.pair s i ∈ B.mask (B.targets u t) e →
      ZFSet.pair s i ∈ B.mask (B.targets u d) f := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff B.tree).mp hu
  have h' := B.fits_mono hd ht hdt h
  let loss (v : ZFSet.{u}) := {i | i ∈ aleph1In V ∧
    ZFSet.pair (replacePrefix v d) i ∈ B.A ∧ ZFSet.pair (replacePrefix v t) i ∉ B.A}
  have hc : (⋃ v ∈ {v | v ∈ u}, loss v).Finite :=
    hf.biUnion fun v hv ↦ B.inc _ (B.shifted (hs hv) hd (h v hv)) _
      (B.shifted (hs hv) ht (h' v hv)) (B.shift_mono hd ht hdt (hs hv) (h v hv))
  let E := {i | i ∈ e} ∪ ⋃ v ∈ {v | v ∈ u}, loss v
  have hE : E.Finite := ((mem_finSubsetsIn_iff aleph1In_mem).mp he).2.union hc
  have hδv := trans aleph1In_mem hδ
  obtain ⟨f, -, -, heq⟩ := CohenSymmetry.realise_finite (M := V)
    (hE.inter_of_left {i | i ∈ δ}) fun _ h ↦ trans hδv h.2
  have hfin : f ∈ b3FinSubsetsIn V δ := (mem_finSubsetsIn_iff hδv).mpr
    ⟨fun i hi ↦ ((heq i).mp hi).2, hE.subset fun i hi ↦ ((heq i).mp hi).1⟩
  refine ⟨f, hfin, fun s i hi hx ↦ ?_⟩
  obtain ⟨hx, y, hy, hm, hn⟩ := B.mem_mask.mp hx
  have hs' := ZFSet.pair_mem_prod.mp (B.sub hx)
  obtain ⟨v, hv, rfl⟩ := (B.mem_targets hs ht h').mp hy
  have hv' := hs hv
  have hsd := B.shorten hs'.1 (B.shifted hv' hd (h _ hv)) (B.shifted hv' ht (h' _ hv))
    (B.shift_mono hd ht hdt hv' (h _ hv)) hm
  refine B.mem_mask.mpr ⟨hx, _, (B.mem_targets hs hd h).mpr ⟨v, hv, rfl⟩, hsd, ?_⟩
  by_cases ha : ZFSet.pair (replacePrefix v d) i ∈ B.A
  · refine .inl ((heq _).mpr ⟨?_, hi⟩)
    rcases hn with hn | hn
    · exact .inl hn
    exact .inr (Set.mem_iUnion₂.mpr ⟨v, hv, hs'.2, ha, hn⟩)
  exact .inr ha

/-- A row at or above δ can be covered by a single restriction at δ. -/
theorem cover_row (hδ : δ ∈ aleph1In V) (hu : u ∈ b3FinSubsetsIn V B.T)
    (ht : t ∈ B.T) (hle : δ ⊆ dom t) (h : ∀ v ∈ u, dom v ⊆ δ)
    (he : e ∈ b3FinSubsetsIn V (aleph1In V)) :
    ∃ z ∈ B.masks δ, ∀ s i, i ∈ δ → ZFSet.pair s i ∈ B.mask (B.targets u t) e →
      ZFSet.pair s i ∈ z := by
  obtain ⟨d, hd, heq, hdt⟩ := TreePoset.exists_restrict B.souslin ht hδ hle
  have hf : Fits u d := fun v hv ↦ heq.symm ▸ h v hv
  obtain ⟨f, hf', hr⟩ := B.refine_mask hδ hu hd ht hdt hf he
  have hw : B.targets u d ∈ b3FinSubsetsIn V (level B.T δ) := heq ▸ B.finite_targets hu hd hf
  exact ⟨_, B.mask_in hδ hw hf', hr⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
