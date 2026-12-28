/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Valuation
import TopologyByExample.Forcing.CountablyClosed.AddSubsets
import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Reading subsets of old sets from a generic filter

A ground relation between conditions and labels describes the set of
labels seen by a generic filter. Every new set restricted to a ground set
has such a description, by the atomic truth lemma. For a ground predicate
of conditions, having a witness below every member of a generic filter
suffices for having a witness in the filter. The same reading relation
is used for quotient forcing and for capture at limit stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {G : Set ZFSet.{u}}

namespace ForcingPoset

/-- Labels in `X` related by `R` to some member of the generic. -/
def readRelation (P : ForcingPoset M) (G : Set ZFSet.{u}) (X R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ genericSet P G, ZFSet.pair p x ∈ R) X

theorem mem_readRelation (hG : G ⊆ P.P) {X R x : ZFSet.{u}} :
    x ∈ P.readRelation G X R ↔ x ∈ X ∧ ∃ p ∈ G, ZFSet.pair p x ∈ R := by
  simp only [readRelation, ZFSet.mem_sep, mem_genericSet hG]

theorem readRelation_mem (hG : IsGeneric P G) {X R : ZFSet.{u}} (hX : X ∈ M) (hR : R ∈ M) :
    P.readRelation G X R ∈ genericExtension M P.P G := by
  let := transitiveModel_genericExtension hG
  have hs := subset_genericExtension P hG.one_mem
  exact sep_mem_of_definable (P := fun x ↦ ∃ p ∈ genericSet P G, ZFSet.pair p x ∈ R)
    (Delta0Pred.bex_const trans (genericSet_mem_genericExtension P hG.toIsFilter)
      (Delta0Pred.pair_mem_const trans nonempty (hs hR) 0 1)).toDefinable (hs hX)

/-- The same ground relation works for every generic evaluation of this name. -/
theorem exists_readRelation_of_name {X τ : ZFSet.{u}} (hX : X ∈ M) (hτ : τ ∈ M)
    (ht : IsName P.P τ) :
    ∃ R ∈ M, ∀ G : Set ZFSet.{u}, IsGeneric P G → P.readRelation G X R = X ∩ val G τ := by
  let F (p x : ZFSet.{u}) := ForcesMem P p (check P.one x) τ
  refine ⟨ZFSet.pairSep F P.P X, pairSep_mem (definable2_forcesCheckMem P hτ) P.P_mem hX,
    fun G hG ↦ ?_⟩
  ext x
  rw [mem_readRelation hG.subset, ZFSet.mem_inter]
  refine and_congr_right fun hx ↦ ?_
  have h := truth_mem hG (check_mem P.one_mem (trans hX hx)) hτ
    (isName_check P.one_mem_P x) ht
  rw [val_check hG.one_mem] at h
  rw [h]
  refine exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
  refine ⟨fun h ↦ ?_, fun hf ↦ ZFSet.mem_pairSep.mpr ⟨p, hG.subset hp, x, hx, rfl, hf⟩⟩
  obtain ⟨p', -, x', -, he, hf⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hf

theorem exists_readRelation (hG : IsGeneric P G) {X D : ZFSet.{u}}
    (hX : X ∈ M) (hD : D ∈ genericExtension M P.P G) :
    ∃ R ∈ M, P.readRelation G X R = X ∩ D := by
  obtain ⟨τ, hτ, ht, rfl⟩ := hD
  obtain ⟨R, hR, h⟩ := exists_readRelation_of_name hX hτ ht
  exact ⟨R, hR, h _ hG⟩

end ForcingPoset

end TopologyByExample.Forcing
