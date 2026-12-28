/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Stage
import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Boolean.Elementary.Components
import TopologyByExample.Forcing.Boolean.Elementary.Evaluation
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Countable elementary submodels for a finite support book

One elementary submodel suffices for all of its stages. Agreement of two generic
filters on this submodel is checked coordinatewise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {A K θ α β : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- A submodel containing the iteration and the chosen presentation names. -/
structure Submodel (B : Book M) (A θ K : ZFSet.{u}) : Prop
    extends CountableElemModel M.carrier θ K where
  /-- The set of finite words belongs to the submodel. -/
  words : Hechler.FS.{u} ∈ K
  /-- All presentation names at stages in the submodel belong to it. -/
  names : ∀ β ∈ K, β ∈ aleph2In M.carrier → B.reading A β ∈ K
  /-- The forcing at each such stage supports the elementary lifting theorem. -/
  stage : ∀ α ∈ K, ∀ hα : B.Index α, ForcingModel (B.poset hα) θ K
  /-- The submodel contains the length of the iteration. -/
  last : aleph2In M.carrier ∈ K

/-- A single parameter ensures closure under the iteration data and inclusion of `l`. -/
theorem submodel_parameter (B : Book M) (ha : A ∈ M.carrier) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ z ∈ M.carrier, ∀ θ K, PPointLimit.Model M.carrier θ K → z ∈ K →
      B.Submodel A θ K ∧ ∀ x ∈ l, x ∈ K := by
  let P := B.poset B.index_top
  let L := wfRecGraph (fsIterStep M.carrier B.f) (insert (aleph2In M.carrier) (aleph2In M.carrier))
  have hL : L ∈ M.carrier := fsIterLe_graph_mem B.mem B.func
  obtain ⟨z, hz, hz'⟩ := PPointLimit.exists_parameter (V := M.carrier)
    (xs := A :: Hechler.FS :: B.f :: L :: P.P :: powersetIn M.carrier P.P ::
      aleph2In M.carrier :: l) (by
        simpa [ha, Hechler.FS_mem, B.mem, hL, P.P_mem, powersetIn_mem P.P_mem,
          aleph2In_mem] using hl)
  refine ⟨z, hz, fun θ K hm hzK ↦ ?_⟩
  have he := CountableElemModel.ofIsCountableElemSubmodel
    ⟨hm.mem, hm.regular, hm.large⟩ hm.elem ⟨z, hzK⟩
  have h' := hz' θ K hm hzK
  simp only [List.forall_mem_cons] at h'
  obtain ⟨ha, hfs, hf, hle, hp, hpow, hlast, hl'⟩ := h'
  have stage (α) (hα : α ∈ K) (hi : B.Index α) : ForcingModel (B.poset hi) θ K := by
    have hαM := B.index_mem hi
    have hs := B.index_subset hi
    refine ⟨he.toElemModel, ?_, he.entry hle (isFunction_wfRecGraph _ _) hα
      (mem_wfRecGraph.mpr ⟨α, hi, rfl⟩), he.empty, ?_⟩
    · have eq : (B.poset hi).P = ZFSet.sep (fun p ↦ dom p ⊆ α) P.P :=
        ZFSet.ext fun _ ↦ by
          rw [ZFSet.mem_sep]
          exact mem_fsDomain_iff_dom_subset hαM aleph2In_mem hs
      rw [eq]
      exact he.sep (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2))
        [α] (by simp [hα]) hp (fun _ _ ↦ Iff.rfl)
    · refine he.subset (powersetIn_mem (B.poset hi).P_mem) (he.member hpow) fun X hx ↦ ?_
      obtain ⟨hx, hs'⟩ := (mem_powersetIn (B.poset hi).P_mem).mp hx
      exact (mem_powersetIn P.P_mem).mpr ⟨hx, hs'.trans (fsDomain_mono hαM aleph2In_mem hs)⟩
  refine ⟨⟨he, hfs, ?_, stage, hlast⟩, hl'⟩
  intro β hβ hi
  have hs := stage β hβ (B.index_lt hi)
  exact he.lookup ha (he.pair hs.points (he.pair hs.order (he.lookup hf hβ)))

/-- Include any given finite list of extra parameters. -/
theorem exists_submodel (B : Book M) (ha : A ∈ M.carrier) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ θ K, B.Submodel A θ K ∧ ∀ x ∈ l, x ∈ K := by
  obtain ⟨z, hz, hmodel⟩ := B.submodel_parameter ha l hl
  obtain ⟨θ, K, hm, hzk⟩ := PPointLimit.exists_model (singleton_mem hz) (isCountableIn_singleton hz)
  obtain ⟨hs, hL⟩ := hmodel θ K hm (hzk (ZFSet.mem_singleton.mpr rfl))
  exact ⟨θ, K, hs, hL⟩


/-- Two generic filters agreeing on conditions in the submodel hit the same old families
in the submodel. This does not require the families themselves to be countable. -/
theorem Submodel.hits (k : B.Submodel A θ K) (hβ : β ∈ K) (hi : B.Index β)
    (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H)
    (he : ∀ p ∈ K, p ∈ G ↔ p ∈ H) {D : ZFSet.{u}} (hd : D ∈ K) :
    (∃ p ∈ G, p ∈ D) ↔ ∃ p ∈ H, p ∈ D := by
  have hp := k.stage β hβ hi
  have hc := fsIter_hasCCC M B.mem B.func β hi
  constructor
  · intro h
    obtain ⟨p, ⟨h₁, h₂⟩, hd'⟩ := (hp.generic hc hg).meets_in_model hp.toElemModel hp.points hp.order
      hg (fun _ h ↦ h.1) hd h
    exact ⟨p, (he p h₂).mp h₁, hd'⟩
  intro h
  obtain ⟨p, ⟨h₁, h₂⟩, hd'⟩ := (hp.generic hc hh).meets_in_model hp.toElemModel hp.points hp.order
    hh (fun _ h ↦ h.1) hd h
  exact ⟨p, (he p h₂).mpr h₁, hd'⟩

/-- It suffices to test membership of the conditions coded in the model at each coordinate. -/
theorem Submodel.transfer (k : B.Submodel A θ K) (hα : B.Index α)
    (hg : IsGeneric (B.poset hα) G) (hh : IsGeneric (B.poset hα) H)
    (h : ∀ β ∈ α, β ∈ K → ∀ i ∈ K ∩ aleph1In M.carrier, i ∈ B.coord G β → i ∈ B.coord H β) :
    ∀ p ∈ K, p ∈ G → p ∈ H := by
  intro p hp hpg
  have hpd := hg.subset hpg
  obtain ⟨-, -, hf, hfin⟩ := (mem_fsDomain (B.index_mem hα)).mp hpd
  refine (mem_iff_coord hα hh hpd).mpr fun β i hi ↦ ?_
  obtain ⟨hβ, hi', hd, -⟩ := pair_mem_condition hα hpd hi
  have hβk := k.countable_sub (k.dom_mem hp) (isCountableIn_of_isFiniteIn
    (dom_mem (k.inside hp)) hfin) hd
  exact h _ hβ hβk _ (ZFSet.mem_inter.mpr ⟨k.entry hp hf hβk hi, hi'⟩)
    ((mem_iff_coord hα hg hpd).mp hpg _ _ hi)

end TopologyByExample.Forcing.Book
