/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Guards
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Selector
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Scheduling possible reservations

In a fixed reference realization, visit the table and promise pairs
from the ground models. Whenever one of its entries can be read as
a finite set of paths avoiding the current marks, protect such an
entry for the remainder of the construction. A table actual in some
other realization will have these entries whenever the promise is
carried by the current condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {B C D H K N Q R T Y : ZFSet.{u}}
  {a b e g i p r s t u θ θ' σ ζ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A possible reservation read in this realization. -/
def Request (P : ForcingPoset M.carrier) (K : ZFSet.{u}) (G : Set ZFSet.{u})
    (H ζ p s : ZFSet.{u}) :=
  ∃ σ ∈ names P K, val G σ = p ∧ ∃ b ∈ codes P K, ZFSet.pair (ZFSet.pair σ ζ) b ∈ H ∧
    Ev G b s ∧ Clear p s

/-- At a later condition, if a reservation is possible then one is
respected by every condition in the run. -/
def Reserved (P : ForcingPoset M.carrier) (K N : ZFSet.{u}) (G : Set ZFSet.{u})
    (Y Q : ZFSet.{u}) :=
  ∀ H ∈ N, ∀ ζ ∈ names P K, ∀ a ∈ Q, ∃ p ∈ Q, Further p a ∧
    ((∃ s ∈ Y, Request P K G H ζ p s) → ∃ s ∈ Y, Request P K G H ζ p s ∧
      ∀ r ∈ Q, Clear r s)

namespace Scope

variable (S : Scope P C θ θ' K N g)

include S

/-- A duty for each table and each promise name. -/
theorem duties (hg : Suits P K N g G) :
    ∃ D, Schedule (world hg) (S.poolSet hg) (S.paths hg) D ∧
      ∀ ⦃p B Q⦄, Run (world hg) (S.poolSet hg) (S.paths hg) D p B Q →
        Reserved P K N G (finSubsetsIn (world hg) (S.paths hg)) Q := by
  obtain ⟨e, hen, he⟩ := S.evaluation hg
  let Y := finSubsetsIn (world hg) (S.paths hg)
  let T (H ζ p s : ZFSet.{u}) := ∃ σ ∈ names P K, ZFSet.pair σ p ∈ e ∧ ∃ b ∈ codes P K,
    ZFSet.pair (ZFSet.pair σ ζ) b ∈ H ∧ EvR e b s ∧ Clear p s
  have eq (H ζ p s) : T H ζ p s ↔ Request P K G H ζ p s := by
    refine ⟨fun ⟨σ, hσ, hp, b, hb, hh, hv, hc⟩ ↦
      ⟨_, hσ, (he.pair.mp hp).2, _, hb, hh, (S.eval_iff he hb).mp hv, hc⟩,
      fun ⟨σ, hσ, hp, b, hb, hh, hv, hc⟩ ↦
      ⟨_, hσ, he.pair.mpr ⟨hσ, hp⟩, _, hb, hh, (S.eval_iff he hb).mpr hv, hc⟩⟩
  let R (i p B : ZFSet.{u}) := ∃ H ∈ N, ∃ ζ ∈ names P K, i = ZFSet.pair H ζ ∧
    ((∃ s ∈ Y, T H ζ p s) → ∃ s ∈ Y, T H ζ p s ∧ s ⊆ B)
  have hf := S.quiet _ hg.generic
  have hN := hf.sub S.outer.model.elem.1
  have hn := hf.sub (S.outer.model.trans S.name_set)
  have hc := hf.sub (S.outer.model.trans S.codes_mem)
  have hy : Y ∈ world hg := finSubsetsIn_mem (S.paths_mem hg)
  have hev := (S.larger hg).trans hen
  have hcl : Definable2 (world hg) Clear := (pure_clear 0 1).toDefinablePred
  have hd : Definable3 (world hg) R := by
    unfold R T
    zfdef [def_evr, hcl]
  have hnc := isCountableIn_of_subset hn (hf.sub S.inner.model.elem.1)
    (fun _ h ↦ (mem_names.mp h).1) (hf.up S.inner.model.elem.2.1)
  obtain ⟨D, hd, hD⟩ := schedule (S.inner_pool hg).mem (S.paths_mem hg) (prod_mem hN hn)
      (isCountableIn_prod hN hn (hf.up S.outer.model.elem.2.1) hnc) hd fun i hi p hp B hb h ↦ by
    obtain ⟨H, hH, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp hi
    by_cases h' : ∃ s ∈ Y, T H ζ p s
    · obtain ⟨s, hs, hh⟩ := h'
      have hc : Clear p s := by
        obtain ⟨_, _, _, _, _, _, _, h⟩ := hh
        exact h
      exact ⟨_, hp, h.refl, _, union_mem_finSubsetsIn (S.paths_mem hg) hb hs,
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h), h.union hc, _, hH, _, hζ, rfl,
        fun _ ↦ ⟨_, hs, hh, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
    exact ⟨_, hp, h.refl, _, hb, fun _ h ↦ h, h, _, hH, _, hζ, rfl,
      fun hh ↦ (h' hh).elim⟩
  refine ⟨_, hd, fun _ _ Q hQ H hH ζ hζ a ha ↦ ?_⟩
  obtain ⟨p, hp, he, B, -, ⟨_, -, _, -, he', hh⟩, hcl⟩ :=
    hD hQ _ (ZFSet.pair_mem_prod.mpr ⟨hH, hζ⟩) _ ha
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  refine ⟨_, hp, he, fun ⟨s, hs, ht⟩ ↦ ?_⟩
  obtain ⟨t, ht, ht', hs⟩ := hh ⟨_, hs, (eq _ _ _ _).mpr ht⟩
  exact ⟨_, ht, (eq _ _ _ _).mp ht', fun _ hr ↦ (hcl _ hr).mono hs⟩

end Scope

end TopologyByExample.Forcing.CaptureMarks
