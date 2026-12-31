/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Bound
public import TopologyByExample.Forcing.VariableLadders.Book
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Nice names as tables of positive decisions

For each element of the possible range, take a maximal antichain of
conditions asserting membership. The whole table has size at most ℵ₁
and uses a bounded set of strips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PartitionForcing

namespace Edges

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {B X b F : ZFSet.{u}}

/-- For each entry the table gives a set of positive conditions. -/
structure Labels (D : Edges.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (B X b F : ZFSet.{u}) : Prop where
  /-- The table is in the ground model. -/
  mem : F ∈ V
  /-- All the labels have the required type. -/
  legal : ∀ x ∈ X, ∀ t ∈ apply F x, D.Legal V B b t
  /-- A small set contains all the labels. -/
  support : ∃ H ∈ V, SmallIn V H ∧ ∀ x ∈ X, apply F x ⊆ H

theorem Labels.relation (h : D.Labels V B X b F) (hX : X ∈ V)
    (hx : SmallIn V X) (hxs : X ⊆ PartitionForcing.Small V) (hb : b ∈ aleph2In V) :
    ∃ R ∈ PartitionForcing.Small V, ∀ x ∈ X, ∀ t, ZFSet.pair x t ∈ R ↔ t ∈ apply F x := by
  obtain ⟨H, hH, hs, ht⟩ := h.support
  have hf := h.mem
  let R := ZFSet.pairSep (fun x t ↦ t ∈ apply F x) X H
  have hr : R ∈ V := pairSep_mem (by zfdef) hX hH
  have hrl : R ⊆ ZFSet.prod X H := by
    intro z hz
    obtain ⟨x, hx, t, hu, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hu⟩
  have hrs : R ⊆ PartitionForcing.Small V := by
    intro z hz
    obtain ⟨x, hx, t, -, rfl, hu⟩ := ZFSet.mem_pairSep.mp hz
    exact small_pair (hxs hx) ((h.legal _ hx _ hu).larger
      (isOrdinal_aleph2In.subset_of_mem hb)).small
  have hn := hasInjectionIn_trans hr (prod_mem hX hH) aleph1In_mem
    (hasInjectionIn_of_subset hr hrl) (smallIn_prod hX hH hx hs)
  refine ⟨R, small_of_subset hr hrs hn, fun x hxx t ↦ ⟨fun hu ↦ ?_, fun hu ↦ ?_⟩⟩
  · obtain ⟨_, -, _, -, he, hm⟩ := ZFSet.mem_pairSep.mp hu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hm
  · exact ZFSet.mem_pairSep.mpr ⟨x, hxx, t, ht _ hxx hu, rfl, hu⟩

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {Y : ZFSet.{u}}

theorem Valid.labels (h : D.Valid M.carrier) (hB : B ∈ M.carrier) (hc : CHIn M.carrier)
    (hG : IsGeneric (h.order hB aleph2In_mem) G)
    (hX : X ∈ M.carrier) (hx : SmallIn M.carrier X)
    (hy : Y ∈ (M.extend _ hG).carrier) :
    ∃ b ∈ aleph2In M.carrier, ∃ F, D.Labels M.carrier B X b F ∧
      ∀ x ∈ X, x ∈ Y ↔ ∃ t ∈ apply F x, t ∈ G := by
  let P := h.order hB aleph2In_mem
  obtain ⟨σ, hσ, hn, rfl⟩ := hy
  obtain ⟨F, hf, -, he⟩ := ccc_nice_antichain_map M P hX hσ hn
  obtain ⟨hm, hfn⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp hf
  have ha (A) (hA : A ∈ ran F) : A ∈ M.carrier ∧ P.IsAntichain A := by
    obtain ⟨_, ht⟩ := mem_ran.mp hA
    exact (mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hfn.1 ht)).2
  have hS := sUnion_mem (ran_mem hm)
  have hs := hasInjectionIn_sUnion_of_aleph1 (ran_mem hm) (smallIn_ran hx hX hm hfn)
    (fun A hA ↦ h.aleph2cc hB hc A (ha _ hA).1 (ha _ hA).2)
  obtain ⟨b, hb, hl⟩ := bounded hS hs (D := D) (B := B) fun _ ht ↦ by
    obtain ⟨A, hA, hu⟩ := ZFSet.mem_sUnion.mp ht
    exact (h.mem_order hB aleph2In_mem).mp ((ha _ hA).2.1 hu)
  have hsub (x) (hxx : x ∈ X) : apply F x ⊆ ZFSet.sUnion (ran F) :=
    fun _ ht ↦ ZFSet.mem_sUnion.mpr
      ⟨_, mem_ran.mpr ⟨x, pair_apply_mem_of_isFunc hfn hxx⟩, ht⟩
  exact ⟨b, hb, F, ⟨hm, fun _ hu _ ht ↦ hl _ (hsub _ hu ht), _, hS, hs, hsub⟩,
    fun x hu ↦ he x hu G hG⟩

end Edges

end TopologyByExample.Forcing.VariableLadders
