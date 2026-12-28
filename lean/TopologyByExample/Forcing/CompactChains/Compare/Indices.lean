/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Compare.Countable
public import TopologyByExample.Forcing.CompactChains.Answers.Ground

/-!
# The correspondence on indices of cells

The two lifts of the base model have the same countable ordinals.
Countability of a task family and its coherence conditions agree
between corresponding members, so the indices also correspond.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open NoNewReals PointProduct.Single
open PartitionTight hiding reals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C θ K t t' e e' X X' R R' k k' I I' : ZFSet.{u}}

/-- Two corresponding point orders in extensions preserving the first
uncountable ordinal. -/
structure Align (P : ForcingPoset M.carrier) (C θ K : ZFSet.{u}) (G H : Set ZFSet.{u})
    (R k I R' k' I' : ZFSet.{u}) extends Bridge P C θ K G H where
  ord : aleph1In (M.extend P source).carrier = aleph1In M.carrier
  ord' : aleph1In (M.extend P target).carrier = aleph1In M.carrier
  gen : GenFor P K G
  gen' : GenFor P K H
  rel : Link P K G H R R'
  list : Link P K G H k k'
  seq : Link P K G H I I'
  reals : Link P K G H (realsIn (M.extend P source).carrier) (realsIn (M.extend P target).carrier)

namespace Align

variable (B : Align P C θ K G H R k I R' k' I')

include B

theorem symm : Align P C θ K H G R' k' I' R k I :=
  ⟨B.toBridge.symm, B.ord', B.ord, B.gen', B.gen, B.rel.symm, B.list.symm, B.seq.symm,
    B.reals.symm⟩

theorem height : Model.height (M.extend P B.source).carrier (genericSubmodel P K G) =
    Model.height (M.extend P B.target).carrier (genericSubmodel P K H) :=
  (lift_height B.base B.source B.gen B.ord).trans
    (lift_height B.base B.target B.gen' B.ord').symm

theorem fixed {x : ZFSet.{u}}
    (hx : x ∈ Model.height (M.extend P B.source).carrier (genericSubmodel P K G)) :
    Link P K G H x x :=
  B.old (ZFSet.mem_inter.mp ((lift_height B.base B.source B.gen B.ord) ▸ hx)).1

theorem one : Link P K G H (aleph1In (M.extend P B.source).carrier)
    (aleph1In (M.extend P B.target).carrier) := by
  rw [B.ord, B.ord']
  exact B.old (B.base.model.aleph1 B.base.P_mem)

private theorem tasks (he : Link P K G H e e')
    (hd : ∀ d ∈ e, IsTask (M.extend P B.source).carrier {∅} d) :
    ∀ d ∈ e', IsTask (M.extend P B.target).carrier {∅} d := by
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hn : ∃ x, x ∈ ({∅} : ZFSet.{u}) := ⟨∅, h0⟩
  have h : BDef ({∅} : ZFSet.{u}) (fun ρ ↦ ∀ d ∈ ρ 0, ∀ γ ∈ ρ 1,
      ∃ β ∈ ρ 1, ZFSet.pair ∅ (ZFSet.pair γ β) ∈ d) := by bdef hn
  intro d h' a ha
  obtain rfl := ZFSet.mem_singleton.mp ha
  exact ((B.bounded h (.cons he (.cons B.one .nil))).mp
    (fun d hd' ↦ hd d hd' ∅ h0)) d h'

theorem coherent (he : Link P K G H e e') (hx : Link P K G H X X')
    (hc : Coherent (M.extend P B.source).carrier e ∅ X) :
    Coherent (M.extend P B.target).carrier e' ∅ X' := by
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hn : ∃ x, x ∈ ({∅} : ZFSet.{u}) := ⟨∅, h0⟩
  have h : BDef ({∅} : ZFSet.{u}) (fun ρ ↦ ∀ r ∈ ρ 0, ∀ γ ∈ ρ 1, ZFSet.pair r γ ∈ ρ 2 →
      ∀ r' ∈ r, ∀ α ∈ γ, ∃ γ' ∈ γ, α ∈ γ' ∧ ZFSet.pair r' γ' ∈ ρ 2 ∧
        ∀ d ∈ ρ 3, ∃ β ∈ γ, ZFSet.pair ∅ (ZFSet.pair γ' β) ∈ d) := by bdef hn
  exact (B.bounded h (.cons B.omega (.cons B.one (.cons hx (.cons he .nil))))).mp hc

theorem carry_tasks (he : Link P K G H e e') (hc : IsCountableIn (M.extend P B.source).carrier e)
    (hd : ∀ d ∈ e, IsTask (M.extend P B.source).carrier {∅} d) :
    IsCountableIn (M.extend P B.target).carrier e' ∧
      (∀ d ∈ e', IsTask (M.extend P B.target).carrier {∅} d) :=
  ⟨B.countable he hc, B.tasks he hd⟩

theorem carry_index (ht : Link P K G H t t')
    (hl : t ∈ labels (M.extend P B.source).carrier (genericSubmodel P K G)) :
    t' ∈ labels (M.extend P B.target).carrier (genericSubmodel P K H) ∧
      fst t' = fst t ∧ Link P K G H (fst (snd t)) (fst (snd t')) := by
  obtain ⟨r, e, a, rfl, hr, he, _, hc, hd, ha⟩ := exists_of_mem_indices hl
  obtain rfl := ZFSet.mem_singleton.mp ha
  obtain ⟨e', he'⟩ := B.image he
  have h0 := B.nat ZFSet.omega_zero
  obtain rfl := B.unique ht (B.pair (B.nat hr) (B.pair he' h0))
  obtain ⟨hc', hd'⟩ := B.carry_tasks he' hc hd
  refine ⟨mem_indices.mpr ⟨hr, B.mem_right he', B.mem_right h0, hc', hd', ha⟩, ?_, ?_⟩
  · rw [fst_pair, fst_pair]
  rwa [snd_pair, snd_pair, fst_pair, fst_pair]

end Align

end TopologyByExample.Forcing.CompactPoints.Cells
