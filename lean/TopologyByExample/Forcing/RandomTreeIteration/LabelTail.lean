/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.CopyLabels
public import TopologyByExample.Forcing.IndependentSplitting.Quotient
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve

/-!
# Labelled catching from an intermediate model

The relation and the family it catches can appear during the iteration. The labels
and the countable sets of tests and neighbourhoods are fixed in the ground model.
At limits of countable cofinality we can use the same lemma as for families in the
ground model. At stages before the starting point, every set of labelled indices
is caught simply because it belongs to the starting model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample

open Forcing Forcing.TransitiveModel Forcing.Book IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {α β γ I Z F r E : ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)

/-- The same stage, obtained by restricting first to any later stage. -/
theorem IndependentSplitting.st_res_eq (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hK : IsGeneric (B.poset hβ) (B.res (B.res G α) β)) :
    (M.extend _ hK).carrier = St hG hβ := by
  generalize he : B.res (B.res G α) β = K at hK
  obtain rfl : K = B.res G β := he.symm.trans (res_res hα hβ hs)
  rfl

/-- Preservation along the tail of a book. At each step it suffices to keep the
property for names or to settle relations into the countable set of codes. -/
theorem Forcing.Book.catchesLabelled_from (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier)
    (hI : I ∈ M.carrier) (hIF : IsCountableIn M.carrier (ZFSet.prod I F))
    (hγ : B.Index γ) (hr : r ∈ St hG hγ) (hE : E ∈ St hG hγ) (hEI : ∀ e ∈ E, e ⊆ I)
    (h : CatchesLabelled (aleph1In M.carrier) Z F r E (St hG hγ))
    (hkeep : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        St hG hγ ⊆ (M.extend _ hK).carrier →
        (CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hK).carrier →
          KeepsLabels (M.extend _ hK).carrier (aleph1In M.carrier) Z F (B.rel hβ K) r E) ∨
        Settles (M.extend _ hK).carrier (aleph1In M.carrier) (ZFSet.prod I F) (B.rel hβ K))
    (α : ZFSet.{u}) : ∀ hα : B.Index α,
      CatchesLabelled (aleph1In M.carrier) Z F r E (St hG hα) := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα
  have ha := B.index_ordinal hα
  have hg := B.index_ordinal hγ
  by_cases hγα : γ ∈ α
  swap
  · have hs : α ⊆ γ := by
      rcases ha.mem_trichotomous hg with h | rfl | h
      exacts [hg.isTransitive _ h, fun _ h ↦ h, (hγα h).elim]
    exact fun Y hY ↦ h Y (st_mono hG hγ hα hs hY)
  have hW := aleph1In_mem (M := M.carrier)
  have hX := prod_mem hI hF
  have hM := ground_subset hG hα
  have hA := st_mono hG hα hγ (ha.isTransitive _ hγα)
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ hγα).elim
  · have hi := B.index_lt hβ
    have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have hK := res_generic hα hi hs (res_gen hG hα)
    have he := st_res_eq hG hα hi hs hK
    have hc : CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hK).carrier :=
      he.symm ▸ ih β (ZFSet.mem_insert _ _) hi
    have hN : St hG hγ ⊆ (M.extend _ hK).carrier := by
      rw [he]
      refine st_mono hG hi hγ ?_
      rcases ZFSet.mem_insert_iff.mp hγα with rfl | h
      exacts [fun _ h ↦ h, (B.index_ordinal hi).isTransitive _ h]
    by_cases hg : B.Good β
    · rcases hkeep β hβ hg _ hK hN with hk | hs
      · exact catchesLabelled_succ hZ hF hβ hg (res_gen hG hα) hK (hN hr) (hN hE) (hk hc)
      exact catchesLabelled_succ_of_settles hZ hF hI hEI hβ hg (res_gen hG hα) hK
        (hN hr) (hN hE) hs hc
    · have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact hc.of_no_new (extend_mono hα hi hs (res_gen hG hα) hK) (hm hW) (hm hZ)
        (hm hF) (hm hI) (hN hr) (hN hE) hEI fun _ hC hCX ↦
          no_new_bad hβ hg (res_gen hG hα) hK hX hC hCX
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno
        (res_gen hG hα) hX hIF (code_mem (hM hW) (hM hZ) (hM hF) (hM hI) (hA hr) hY)
          fun z hz ↦ by
            obtain ⟨i, hi, U, hU, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
            exact ZFSet.pair_mem_prod.mpr ⟨hi, hU⟩
      have hi := B.index_of_mem hα hβ
      rw [st_res_eq hG hα hi (ha.isTransitive _ hβ) hK] at hC
      by_cases hγβ : γ ∈ β
      · have hm := ground_subset hG hi
        have hb := st_mono hG hi hγ ((ha.mem hβ).isTransitive _ hγβ)
        exact (ih β hβ hi).of_code (hm hW) (hm hZ) (hm hF) (hm hI) (hb hr) (hb hE)
          hEI hC hYs hu
      · have hm := ground_subset hG hγ
        have hs : β ⊆ γ := by
          rcases (ha.mem hβ).mem_trichotomous hg with h | rfl | h
          exacts [hg.isTransitive _ h, fun _ h ↦ h, (hγβ h).elim]
        exact h.of_code (hm hW) (hm hZ) (hm hF) (hm hI) hr hE hEI
          (st_mono hG hγ hi hs hC) hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      refine FSFrame.catchesLabelled_limit (I := fsFrame M.carrier) (hb := B.mem)
        (hbf := B.func) hZ hα (fsIter_hasCCC M B.mem B.func α hα) h0 hlim hK hKc hKα hcof
          (res_gen hG hα) fun β hβ hL ↦ ?_
      have hi := B.index_of_mem hα hβ
      exact (congrArg (CatchesLabelled (aleph1In M.carrier) Z F r E)
        (st_res_eq hG hα hi (ha.isTransitive _ hβ) hL)).mpr (ih β hβ hi)

end TopologyByExample
