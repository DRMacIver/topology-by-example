/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Decided
public import TopologyByExample.Forcing.ProperPreservation.FixedSuccessor
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Families of closed sets in countable support iterations

Let `e` and `r` be relations between natural numbers in the ground model, and let `F` be a family
in the ground model which consists of sets closed under `r` and catches the rows of `e`. A countable
support iteration of proper posets keeps this property of `F` if every iterand preserves the sets
closed under `r`. Such an iterand need not preserve other sets.

The argument adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's AI
model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting PPointLimit PartitionForcing
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ α e r F : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **Families of closed sets.** A countable support iteration of proper posets which preserve the
sets closed under `r` keeps every family of such sets in the ground model which catches the rows
of `e`. -/
theorem catchesRows_iterate_on (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (he : e ∈ M.carrier) (hr : r ∈ M.carrier) (hne : NonemptyRows e)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreservingOn (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e r)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (hF : F ∈ M.carrier) (hFc : ∀ B ∈ F, ClosedUnder r B)
    (hh : CatchesRows M.carrier ZFSet.omega e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega e F := by
  have h0 := zero_mem_stages S
  let P := csIterPoset M S h0
  have h0α : (∅ : ZFSet.{u}) ⊆ α := ZFSet.empty_subset _
  have hv : val G (check P.one e) = e := val_check hG.one_mem e
  have hz := extend_zero h0 (csIter_generic_restrict S h0 hα h0α hG)
  refine IndexedRows.CatchesRows.preserved_if
    (R := fun w _ _ r H ↦ ∀ i ∈ w, ∀ j ∈ w, ZFSet.pair i j ∈ r → i ∈ H → j ∈ H)
    hproper hlim h0 hα h0α omega_mem hG (check_mem P.one_mem he)
    (isName_check P.one_mem_P e) hr hr ?_ ?_ hv hne (hz.symm ▸ hF) hFc (hz.symm ▸ hh)
  · exact (PureDelta0.ball 0 (.ball 5 (.ball 6 ((PureDelta0.pair_mem 1 0 4).imp
       ((PureDelta0.mem 1 2).imp (.mem 0 2)))))).toPureFormula
  · intro γ hγ K hK e' hev H hclosed
    rw [IndexedRows.eq_of_evaluates_nameTable_check (P := P) omega_mem he hne hK.one_mem hev]
    intro θ N T hθ hreg h1 hp hN hP hl _ he hrN hmeet hH hit
    exact hrow γ hγ K hK H hH hclosed hθ hreg h1 hp hN hP hl he hrN hmeet hit

end TopologyByExample.Forcing.ProperPreservation
