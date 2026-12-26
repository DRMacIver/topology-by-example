/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.LevelStep
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Totally proper and countable posets keep hitting sets

A totally proper poset adds no sets of natural numbers, and a countable poset is contained in each
elementary submodel. Hence both keep every hitting set for a sequence of relations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelHitting

open TransitiveModel RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {L c H : ZFSet.{u}}

/-- Totally proper posets keep all hitting sets. -/
theorem rowsPreservingAt_of_totallyProper (h : TotallyProper V Q) :
    RowsPreservingAt V Q L c H := by
  intro θ N T hθ hr h1 hp hn hP hl _ _ hit hT hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  obtain ⟨S, -, hST, hg⟩ := h.isProperIn θ hθ hr h1 hp N hn hP hl T hTP hT
  refine ⟨S, hST, hg, fun b hb D hD ht r hr' ↦ ?_⟩
  have hwN := elemSubmodel_omega_mem hθ hr hw hn.2.2 ⟨_, hP⟩
  let Z := ZFSet.sep (Settles Q D) Q.P
  have hZ : Z ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn hP
      (PureDelta0.ball 4 ((PureDelta0.bex 2 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.pair_mem 0 1 5))).or (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 2 4).imp
          (PureDelta0.pair_mem 0 1 5).not)))) [Q.P, Q.le, D, ZFSet.omega] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl) <;> assumption
  obtain ⟨a, ha, hca⟩ := hg.2 Z hZ ZFSet.sep_subset (fun p hp ↦ by
    obtain ⟨S, hS, hs⟩ := h.exists_settles (trans hn.1 hD) hp
    exact ⟨S, ZFSet.mem_sep.mpr ⟨hS.mem_left, hs⟩, hS⟩) r hr'
  obtain ⟨haZ, haN⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨haP, has⟩ := ZFSet.mem_sep.mp haZ
  obtain ⟨X, -, i, hiw, hi, hiD, hXa⟩ :=
    IndexedRows.choice_below hθ hr hw hn hP hl (hit b hb) hD ht haN haP
  obtain ⟨d, hd, hab, hbD⟩ := (has i hiw).resolve_right fun h ↦ h X hXa.mem_left hXa hiD
  obtain ⟨s, hs, hsr, hsa⟩ := hca
  exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, i, hi, hbD⟩, s, hs, hsr, hsa.trans hab⟩

/-- Countable posets keep all hitting sets. -/
theorem rowsPreservingAt_of_countable (hc : IsCountableIn V Q.P) :
    RowsPreservingAt V Q L c H := by
  intro θ N T hθ hr h1 _ hn hP hl _ _ hit _ hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hsub {r : ZFSet.{u}} (h : r ∈ Q.P) : r ∈ N :=
    elemSubmodel_countable_subset hθ hr hw hn.2.2 hP hc h
  refine ⟨T, .refl hTP, ⟨hTP, fun D hD hs hden r hr' ↦ ?_⟩, fun b hb D hD hD' r hr' ↦ ?_⟩
  · obtain ⟨X, hX, hXr⟩ := hden r hr'.mem_left
    exact ⟨X, ZFSet.mem_inter.mpr ⟨hX, hsub (hs hX)⟩, X, hs hX, hXr, .refl (hs hX)⟩
  · obtain ⟨X, -, i, -, hi, hXD, hXr⟩ := IndexedRows.choice_below hθ hr hw hn hP hl (hit b hb)
      hD hD' (hsub hr'.mem_left) hr'.mem_left
    exact ⟨X, ZFSet.mem_sep.mpr ⟨hXr.mem_left, i, hi, hXD⟩, X, hXr.mem_left, hXr,
      .refl hXr.mem_left⟩

end TopologyByExample.Forcing.LevelHitting
