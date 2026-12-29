/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenChains.Model
public import TopologyByExample.OpenProblems.Resolved.CohenChains.Decode
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Order.Filter.Finite

/-!
# Open chains in the remainder after adding Cohen reals

Suppose that a decreasing chain of open sets meets in one point. Choose
a basic clopen neighbourhood inside each member of the chain. A Cohen row
misses the supports of cofinally many neighbourhoods and splits their
finite intersections. Compactness gives points of both colours belonging
to the entire chain. This rules out chain points even for arbitrary
linear orders.

In the same model P-points exist by Ketonen's theorem. Thus TBE-OP-3003
fails, while the homogeneity assertion in TBE-OP-3424 holds vacuously.
The latter leaves the original question under MA and ¬CH open.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CohenChains

open Set Filter Cardinal
open Forcing.CohenMeets RemainderStars CardinalCharacteristics PearlTopologyProceedings2

/-- Some row is outside the prescribed countable supports cofinally often. -/
private theorem fresh_row (hc : (ℵ₁ : Cardinal.{0}) < 𝔠)
    {I : Type} [LinearOrder I] (s : I → Set (Set ℕ)) (hs : ∀ j, (s j).Countable) :
    ∃ i, ∀ j, ∃ k ≥ j, i ∉ s k := by
  by_contra! h
  choose b hb using h
  have hr : #(Set ℕ) = 𝔠 := by rw [mk_set, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ Set ℕ) :=
    (Cardinal.le_def _ _).mp (OrdinalCardinalities.omegaOne.trans_le (hc.le.trans_eq hr.symm))
  have hco (j : I) : ∃ α, j ≤ b (e α) := by
    by_contra! h'
    let f (α : OmegaOne) : s j := ⟨e α, hb _ j (h' α).le⟩
    have hi : Function.Injective f := fun _ _ he ↦ e.injective (congrArg Subtype.val he)
    exact aleph0_lt_aleph_one.not_ge (OrdinalCardinalities.omegaOne.ge.trans
      ((mk_le_of_injective hi).trans (hs j).le_aleph0))
  have he : (⋃ α, s (b (e α))) = Set.univ := eq_univ_of_forall fun i ↦ by
    obtain ⟨α, ha⟩ := hco (b i)
    exact mem_iUnion.mpr ⟨α, hb i _ ha⟩
  have hu : #(⋃ α, s (b (e α))) ≤ ℵ₁ := (mk_iUnion_le _).trans
    ((mul_le_mul' OrdinalCardinalities.omegaOne.le
      (ciSup_le' fun α ↦ (hs _).le_aleph0.trans aleph0_lt_aleph_one.le)).trans
        (mul_eq_self aleph0_lt_aleph_one.le).le)
  rw [he, mk_univ, hr] at hu
  exact hc.not_ge hu

/-- No point is an intersection of a decreasing chain of open sets. -/
theorem no_chain (hc : (ℵ₁ : Cardinal.{0}) < 𝔠) (hs : FiniteSplitting)
    {I : Type} [LinearOrder I] {p : BetaNatRemainder} (U : I → Set BetaNatRemainder)
    (ho : ∀ j, IsOpen (U j)) (hd : ∀ j k, j < k → U k ⊂ U j) :
    (⋂ j, U j) ≠ {p} := by
  intro he
  have hp : p ∈ ⋂ j, U j := he.symm ▸ mem_singleton p
  choose A hA hsub using fun j ↦ exists_star_subset (ho j) (mem_iInter.mp hp j)
  obtain ⟨a, s, hcnt, hsplit⟩ := hs
  obtain ⟨i, hi⟩ := fresh_row hc (fun j ↦ s (A j)) (fun _ ↦ hcnt _)
  let J := {j | i ∉ s (A j)}
  have both (B : Set ℕ) (hB : B = a i ∨ B = (a i)ᶜ) : B ∈ p.val := by
    have hf (u : Finset J) : (star B ∩ ⋂ j ∈ u, star (A j.val)).Nonempty := by
      let F := (fun j : J ↦ A j.val) '' (u : Set J)
      have hF : F.Finite := u.finite_toSet.image _
      have hmem : ⋂₀ F ∈ p.val := (sInter_mem hF).mpr (by rintro _ ⟨j, _, rfl⟩; exact hA _)
      have ht := hsplit F hF (infinite_of_mem (u := p) hmem) i (by
        rintro _ ⟨j, _, rfl⟩
        exact j.property)
      have hb : (⋂₀ F ∩ B).Infinite := by
        rcases hB with rfl | rfl
        · exact ht.1
        exact ht.2
      obtain ⟨q, hq⟩ := star_nonempty hb
      obtain ⟨hqF, hqB⟩ := inter_mem_iff.mp (mem_star.mp hq)
      exact ⟨q, hqB, mem_iInter₂.mpr fun j hj ↦
        (sInter_mem hF).mp hqF _ ⟨j, hj, rfl⟩⟩
    obtain ⟨q, hqb, hq⟩ := (isClopen_star B).isClosed.isCompact.inter_iInter_nonempty
      (fun j : J ↦ star (A j.val)) (fun _ ↦ (isClopen_star _).isClosed) hf
    have hqU : q ∈ ⋂ j, U j := mem_iInter.mpr fun j ↦ by
      obtain ⟨k, hjk, hk⟩ := hi j
      have hqk := hsub k (mem_iInter.mp hq (⟨k, hk⟩ : J))
      exact hjk.eq_or_lt.elim (fun e ↦ e.symm ▸ hqk) (fun h ↦ (hd _ _ h).1 hqk)
    obtain rfl : q = p := mem_singleton_iff.mp (he ▸ hqU)
    exact hqb
  exact Ultrafilter.compl_mem_iff_notMem.mp (both _ (.inr rfl)) (both _ (.inl rfl))

private theorem large (h : Hypothesis) :
    (ℵ₁ : Cardinal.{0}) < CardinalCharacteristics.dominatingNumber :=
  aleph_one_le_dominatingNumber.lt_of_ne h.2.1.symm

/-- TBE-OP-3003 fails in the Cohen model. -/
theorem not_op3003 (h : Hypothesis) : ¬ RudinD10PPointImpliesChainOfLengthContinuumPoint := by
  have hd : CardinalCharacteristics.dominatingNumber = 𝔠 := by
    refine dominatingNumber_le_continuum.antisymm ?_
    rw [h.1, show (2 : Ordinal) = 1 + 1 from one_add_one_eq_two.symm, ← succ_aleph]
    exact Order.succ_le_of_lt (large h)
  intro ht
  obtain ⟨p, I, t, w, _, _, U, ho, hU, he⟩ :=
    ht (SetTheory.existsPPointUltrafilter_of_dominatingNumber_eq_continuum hd)
  exact no_chain ((large h).trans_le dominatingNumber_le_continuum)
    (finiteSplitting h.2.2) U ho hU he

/-- The catalogue version of TBE-OP-3424 follows from absence of chain points. -/
theorem op3424 (h : Hypothesis) : RudinD10MaNotChChainPointsSameTypeInBetaNatRemainder := by
  rintro p q ⟨I, t, w, _, U, ho, hU, he⟩
  exact (no_chain ((large h).trans_le dominatingNumber_le_continuum)
    (finiteSplitting h.2.2) U ho hU he).elim

end TopologyByExample.OpenProblems.Resolved.CohenChains
