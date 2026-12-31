/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Hit

/-!
# The narrow sequence at the chosen coordinate

After adjoining the complement of the generic set to every splitting
row, the rows meet every infinite set in the successor model on a tail.
A set almost contained in the generic set is handled using a positive
diagonal and the uniform splitting bound for all stems.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

variable {L W A : ZFSet.{u}}

/-- Adjoin the complement of A to every row. -/
def enlarged (O L A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun η k ↦ ZFSet.pair η k ∈ L ∨ k ∉ A) O ZFSet.omega

theorem enlarged_mem (ho : O ∈ V) (hl : L ∈ V) (ha : A ∈ V) : enlarged O L A ∈ V :=
  pairSep_mem (by zfdef) ho omega_mem

namespace Run

variable (g : Run V I O R e H)

include g

theorem hit (ho : O = aleph1In V) (hl : L ∈ V) (hs : Splitting V I O L)
    (hy : Y ∈ V) (hr : Reads R H X Y)
    (ha : Often fun j ↦ j ∈ X ∧ j ∈ values (assignments V I) e H) :
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → Tower.Hits L η (· ∈ X) := by
  obtain ⟨_, h0, rfl, -⟩ := g.copy.zero
  obtain ⟨W, hw, hm⟩ := g.marks h0 hy
  subst O
  obtain ⟨ξ, hξ, hh⟩ := hs.diagonals g.imem hl hw
  refine ⟨ξ, hξ, fun η hη hlt m hmw ↦ ?_⟩
  have hηV := trans g.omem hη
  have hmV := trans (omega_mem (M := V)) hmw
  have hF : natSeqs.{u} ∈ V := natSeqs_mem
  have hf := assignments_mem g.imem
  have he := g.emem
  let U := ZFSet.sep (fun p ↦ ∃ s ∈ natSeqs, ∃ φ ∈ assignments V I,
    ZFSet.pair p (ZFSet.pair s φ) ∈ e ∧ ∃ j ∈ ZFSet.omega, j ∈ ran s ∧ m ∈ j ∧
      ZFSet.pair η j ∈ L ∧ ZFSet.pair p j ∈ Y) (aleph1In V)
  have hu : U ∈ V := sep_mem_of_definable (by zfdef) g.omem
  by_contra hno
  obtain ⟨p, hp, hnone⟩ := g.decides hu fun p hp h ↦ by
    obtain ⟨-, s, -, φ, -, -, j, hj, -, hmj, hjl, hjy⟩ := ZFSet.mem_sep.mp h
    exact hno ⟨j, hj, hmj, hjl, (hr.2 _ hj).mpr ⟨_, hp, hjy⟩⟩
  obtain ⟨q, hq, hqp, s, φ, hd, hb⟩ := g.refine_with hp (g.block_mem hw hm)
  obtain ⟨u, hu, hle, hpos⟩ := g.diagonal hm hr hq hd hb ha
  obtain ⟨r, hro, hrq, t, ψ, ht, h⟩ := g.realize hm (g.carrier hq) hd hu hle
    (hh η hη hlt _ hu hpos) hmw
  exact hnone r hro (g.compose hrq hqp) (ZFSet.mem_sep.mpr
    ⟨hro, t, ht.1, ψ, ht.2.1, ht.2.2, h⟩)

theorem enlarged_hits (ho : O = aleph1In V) (hl : L ∈ V) (hs : Splitting V I O L)
    (hy : Y ∈ V) (hr : Reads R H X Y) (hx : Often (· ∈ X)) :
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η →
      Tower.Hits (enlarged O L (values (assignments V I) e H)) η (· ∈ X) := by
  let A := values (assignments V I) e H
  have hh : Often fun j ↦ (j ∈ X ∧ j ∈ A) ∨ (j ∈ X ∧ j ∉ A) := hx.mono fun j _ hj ↦
    (em (j ∈ A)).imp (And.intro hj) (And.intro hj)
  rcases often_or hh with ha | ha
  · obtain ⟨ξ, hξ, hh⟩ := g.hit ho hl hs hy hr ha
    exact ⟨ξ, hξ, fun η hη hlt ↦ (hh η hη hlt).mono fun _ hk h ↦
      ⟨pair_mem_pairSep.mpr ⟨hη, hk, .inl h.1⟩, h.2⟩⟩
  obtain ⟨_, h0, rfl, -⟩ := g.copy.zero
  exact ⟨∅, h0, fun _ hη _ ↦ ha.mono fun _ hk h ↦
    ⟨pair_mem_pairSep.mpr ⟨hη, hk, .inr h.2⟩, h.1⟩⟩

end Run

end TopologyByExample.Forcing.Malykhin
