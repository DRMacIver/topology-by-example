/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Copy
public import TopologyByExample.Forcing.CompactPoints.Iterand
public import TopologyByExample.Forcing.ThinSets.Formula
import TopologyByExample.Forcing.FarRelationRows.FreeStage

/-!
# Choosing a protecting order for a thin set

Use the guessed relation at a limit stage to ask for an uncountable thin
set. Add the requirement of protecting paired masters to the formula
selecting the order. If no order works the default order is trivial.

This adapts the choice of a named order by Claude (Anthropic's AI model)
and Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel CanjarIteration

open PPointLimit ProperIteration NamedOrder PartitionTight StageReflect
open MillerReflect SymmetricSystems FarRelationRows CompactPoints ThinSets

namespace Ideal

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {T X r : ZFSet.{u}}

private theorem stable_trivial {hX : X ∈ V} {hr : r ∈ V} {ho : IsOrderOn X r}
    (he : r = trivialOrder) : Stable T (orderPoset hX hr ho) := by
  intro θ K L h δ H hpow hP hl hpf hlf h1 hδ _ hrel p hp hpk
  obtain ⟨q, hqp, hg, hm⟩ := isPicIn_trivial he θ K L h H hpow hP hl hpf hlf _ hp hpk
  refine ⟨q, hqp, hg, hm, ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ K := eq_empty_of_trivial he p hp ▸ hpk
  have hk : Model V θ K := ⟨H.mem, H.regular, H.large, H.left⟩
  intro D hD u hu hud v _ _ hvu
  have huK : u ∈ K := (eq_empty_of_trivial he u hu).symm ▸ h0
  have hd : δ ∈ aleph1In V := hδ ▸ hk.height_mem
  obtain ⟨a, ha, h⟩ := hrel _ (hk.section_mem h1 hD huK) (ZFSet.mem_sep.mpr ⟨hd, hud⟩)
  exact ⟨_, ha, u, hu, (ZFSet.mem_sep.mp h).2, .of_le hvu⟩

/-- Select an order satisfying the thin set request and the reflection requirement. -/
def choice (B : FarRelationRows.Book M) : Choice M (Pairs M) where
  form V ρ := GuessForm pure_codedWitness V ρ ∧
    ∃ P ∈ V, FieldF V (ρ 0) P ∧ ProtectedF V P (ρ 0)
  par
    | 0 => ZFSet.omega
    | _ => aleph1In M.carrier
  aux β P _ := stageName B β P
  pure := .and (pure_guessForm pure_codedWitness)
    (pure_ex (.and (pure_fieldF 1 0) (pure_protectedF 0 1)))
  par_mem i := by
    rcases i with _ | i
    exacts [omega_mem, aleph1In_mem]
  X_mem := pairs_mem aleph2In_mem
  X_small := pairs_small
  empty_mem_X := ZFSet.mem_insert _ _
  aux_mem hβ hP _ := stageName_mem B hβ hP
  definable_aux := definable_stageName B
  isName_aux hβ P ho := isName_stageName B P ho hβ

variable (B : FarRelationRows.Book M)

theorem supplies : Supplies (choice B).orders.spec fun _ Q ↦ Stable T Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with ⟨-, R, hR, hf, hp⟩ | he
  · obtain rfl := (fieldF_iff hX hr hor hR).mp hf
    exact ((protectedF_iff _).mp hp).stable
  · exact stable_trivial he

variable {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
  (ho : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- The parameters of the thin set formula evaluated by a generic filter. -/
def request (B : FarRelationRows.Book M) (β : ZFSet.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :=
  let V := (M.extend P hG).carrier
  ZFSet.pair (ZFSet.pair (aleph1In V) (realsIn V)) (decodeRel V (ZFSet.sUnion β)
    (val G (guessName B (ZFSet.sUnion β) P.P)))

/-- If some protecting order with small conditions can fulfil the request,
the chosen order fulfils it. -/
theorem makes (hcc : HasAleph2CC M.carrier P)
    (hPs : P.P ⊆ PartitionForcing.Small M.carrier) (hpw : PowerOneLeTwoIn (M.extend P hG).carrier)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier)
    (Q : ForcingPoset (M.extend P hG).carrier)
    (hQs : Q.P ⊆ PartitionForcing.Small (M.extend P hG).carrier)
    (hQp : Protected (M.extend P hG).carrier Q)
    (hQ : ∀ H (hH : IsGeneric Q H), CodedF Witness ((M.extend P hG).extend _ hH).carrier
      (request B β P hG))
    {H : Set ZFSet.{u}} (hH : IsGeneric ((choice B).orders.stagePoset P ho hG hβ) H) :
    CodedF Witness ((M.extend P hG).extend _ hH).carrier (request B β P hG) := by
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hα : ZFSet.sUnion β ∈ N.carrier := hMN (sUnion_mem hβ)
  have hc := guessName_mem_codes B P ho (sUnion_mem hβ)
  have hY : val G (guessName B (ZFSet.sUnion β) P.P) ∈ N.carrier :=
    ⟨_, guessName_mem B (sUnion_mem hβ) P.P_mem, MillerReflect.code_name P triples_mem hc, rfl⟩
  have hv : val G ((choice B).aux β P.P P.le) = ZFSet.pair (ZFSet.sUnion β)
      (val G (guessName B (ZFSet.sUnion β) P.P)) := val_stageName B (ho ▸ hG.one_mem)
  have key {r : ZFSet.{u}} (hr : r ∈ N.carrier) (hor : IsOrderOn (Pairs M) r) :=
    guessForm_iff pure_codedWitness N (par := (choice B).par) rfl h1.symm
      (hMN (pairs_mem aleph2In_mem)) hr hor hα hY
  obtain ⟨r, hr, hor, π, C, hp⟩ := hQp.exists_copy (code_mem_hered hpw Q hQs)
  have hor' : IsOrderOn (pairs (aleph2In M.carrier)) r := by rwa [h2] at hor
  have hex : (choice B).form N.carrier
      (vars r (val G ((choice B).aux β P.P P.le)) (choice B).par) := by
    rw [hv]
    let R := orderPoset (hMN (pairs_mem aleph2In_mem)) hr hor'
    have hr' : IsCopy R Q π ∧ Protected N.carrier R := by
      unfold R
      revert C hp
      generalize pairs_mem (V := N.carrier) aleph2In_mem = hX
      revert hor hX
      rw [h2]
      exact fun _ _ C hp ↦ ⟨C, hp⟩
    refine ⟨(key hr hor').mpr ⟨⟨hr'.2.paired.isPicIn, hr'.2.paired.totallyProper⟩,
      fun H hH ↦ ?_⟩, R.P, R.P_mem, (fieldF_iff _ _ hor' R.P_mem).mpr rfl,
        (protectedF_iff R).mpr hr'.2⟩
    obtain ⟨H', hH', he⟩ := hr'.1.exists_extend hH
    exact he ▸ hQ H' hH'
  have h := form_of_exists (choice B) hβ P ho hcc hPs hG ⟨r, hr, hor', hex⟩
  rw [hv] at h
  exact ((key _ _).mp h.1).2 H hH

end Ideal

end TopologyByExample.Forcing.MarkedTree
