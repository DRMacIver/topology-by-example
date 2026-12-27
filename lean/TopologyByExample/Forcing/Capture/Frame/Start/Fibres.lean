/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Numbering
public import TopologyByExample.Forcing.Capture.Frame.Start.Borel
public import TopologyByExample.Forcing.Capture.Frame.Traces.Words
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Recovering a map from its Borel fibres

A map from a finite power of the vertices to words over an old bounded
alphabet is determined by a countable table of Borel sets. If all
countable subsets of old sets are old, the table is old, and hence
the map is old.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X m Y H F : ZFSet.{u}}
/-- Numbering the letters at each coordinate embeds their relation in the
square of the natural numbers. -/
theorem alphabet_countable (ha : Alphabet V Y H) : IsCountableIn V H := by
  obtain ⟨b, ⟨⟨β, hb⟩, -⟩, hh⟩ := ha.bound
  obtain ⟨R, hr⟩ := Capture.Trace.numbering ha.values ha.mem ha.sub hb hh
  have hy := ha.values
  have hd : Definable2 V fun p q ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ y ∈ Y, ∃ k ∈ ZFSet.omega.{u},
      p = ZFSet.pair j y ∧ q = ZFSet.pair j k ∧ R j y k := by zfdef [hr.defn]
  have hp := prod_mem (omega_mem (M := V)) omega_mem
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable ha.mem hp hd fun p hp ↦ by
    obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ha.sub hp)
    obtain ⟨k, hk, he⟩ := hr.total _ hj _ hy hp
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩, _, hj, _, hy, _, hk, rfl, rfl, he⟩
  refine isCountableIn_of_hasInjectionIn ha.mem hp ⟨_, hf, isInjection_of_apply_inj hff ?_⟩
    hasInjectionIn_omega_prod_omega
  intro p hp q hq eq
  obtain ⟨j, hj, y, -, k, -, rfl, ep, h₁⟩ := he _ hp
  obtain ⟨j', -, y', -, k', -, rfl, eq', h₂⟩ := he _ hq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ep.symm.trans (eq.trans eq'))
  rw [hr.inj _ hj _ _ _ h₁ h₂]

namespace FixedCounts

variable (h : FixedCounts V W)
include h

/-- The table indexed by all permitted letters can be chosen in the smaller model. -/
theorem table (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (ha : Alphabet V Y H)
    (hf : Words W X m Y H F) :
    ∃ E ∈ V, ∀ j y, ZFSet.pair j y ∈ H →
      apply E (ZFSet.pair j y) = fibre (tuples V X m) F j y := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := h.sub (tuples_mem _ hx _ hv)
  have hb := borel_mem _ hx _ hv
  have hy := h.sub ha.values
  have hd : Definable2 W fun p A ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ y ∈ Y,
      p = ZFSet.pair j y ∧ A = fibre (tuples V X m) F j y := by
    zfdef [def_fibre ht hf.mem, fibre_mem ht hf.mem]
  obtain ⟨E, he, hef, hh⟩ := exists_selector_of_definable (h.sub ha.mem) (h.sub hb) hd
    fun p hp ↦ by
      obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ha.sub hp)
      exact ⟨_, (h.test_iff hx hm).mp (hf.fibres _ hj _ hy), _, hj, _, hy, rfl, rfl⟩
  refine ⟨_, h.func ha.mem (h.up (alphabet_countable ha)) hb he hef, fun j y hp ↦ ?_⟩
  obtain ⟨j', -, y', -, he, he'⟩ := hh _ hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact he'

/-- Every Borel map into an old product of finite alphabets is old. -/
theorem words (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (ha : Alphabet V Y H)
    (hf : Words W X m Y H F) : Words V X m Y H F := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ hx _ hv
  have ht' := CaptureEvents.tuples_ext h.sub hx hm
  have hy := ha.values
  have hH := ha.mem
  have hff := hf.func
  rw [ht', h.sequences hy] at hff
  have hh (t) (ht : t ∈ tuples V X m) := ((mem_funsIn omega_mem hy).mp
    (apply_mem_codomain hff ht)).2
  have hs (t) (ht : t ∈ tuples V X m) := hf.allowed t (ht'.symm ▸ ht)
  obtain ⟨E, he, he'⟩ := h.table hx hm ha hf
  have hd : Definable2 V fun t w ↦ ∀ j ∈ ZFSet.omega.{u},
      ZFSet.pair j (apply w j) ∈ H ∧ t ∈ apply E (ZFSet.pair j (apply w j)) := by
    zfdef
  obtain ⟨g, hg, hgf, hg'⟩ := exists_selector_of_definable ht (funsIn_mem omega_mem hy) hd
    fun t ht ↦ by
      refine ⟨_, apply_mem_codomain hff ht, fun j hj ↦ ?_⟩
      have hp := hs _ ht (pair_apply_mem_of_isFunc (hh _ ht) hj)
      rw [he' _ _ hp]
      exact ⟨hp, ZFSet.mem_sep.mpr ⟨ht, rfl⟩⟩
  refine ⟨?_, hff, hs, fun j hj y hy ↦ (h.test_iff hx hm).mp (hf.fibres _ hj _ hy)⟩
  suffices F = g by rw [this]; exact hg
  refine eq_of_apply_eq hff hgf fun t ht ↦ eq_of_apply_eq (hh _ ht)
    ((mem_funsIn omega_mem hy).mp (apply_mem_codomain hgf ht)).2 fun j hj ↦ ?_
  obtain ⟨hp, ht'⟩ := hg' _ ht _ hj
  rw [he' _ _ hp] at ht'
  exact (ZFSet.mem_sep.mp ht').2

/-- Localization persists with the original widths and alphabet bounds. -/
theorem localizes (hx : X ∈ V) (hl : Localizes V V X) : Localizes V W X := by
  intro m hm w hw Y H hH F hf
  obtain ⟨L, hL, he⟩ := hl _ hm _ hw _ _ hH _ (h.words hx hm hH hf)
  rw [CaptureEvents.tuples_ext h.sub hx hm]
  exact ⟨_, ⟨h.sub hL.mem, hL.sub, hL.bound⟩, he⟩

end FixedCounts

end TopologyByExample.Forcing.CaptureStart
