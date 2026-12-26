/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Forcing.LaverHitting.Successor
public import TopologyByExample.Forcing.ConvergenceModels.Rows.Limit
public import TopologyByExample.Forcing.ConvergenceModels.Rows.SuccessorContext
public import TopologyByExample.Forcing.ConvergenceModels.Rows.SuccessorLift
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Row preservation at successor stages

Extend the prescribed master condition to the predecessor stage. Use its
hitting property to choose a master condition at the last coordinate, imposing
comparison with the prescribed continuation whenever that coordinate is
a condition. Inserting the name for this condition gives the desired extension.

The reflection of the predecessor and the evaluation of the iterand adapt
arguments from the countable support and Laver model libraries written by
Gemini (Google's AI model) under the direction of David R. MacIver.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open TransitiveModel PPointLimit Successor
open LaverHitting (name_later predecessor prescribed)
open LaverHitting.Successor (stage steps)

/-- A master condition extends through a successor stage whose iterand is
row preserving, with conditional comparison for the continuation. -/
theorem extension_succ {M : CTM.{u}} {κ γ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hproper : CSIterAllProper M spec) (hγ : γ ∈ κ)
    (hγ1 : insert γ γ ∈ κ)
    {J E : ZFSet.{u}} (hrow : ∀ K (hK : IsGeneric (stage spec hγ) K) e, Evaluates J K E e →
      RowPreservingFor J (M.extend _ hK).carrier ((csIterStageQ M spec hγ).eval hK) e)
    (ih : ConditionalExtension J M spec E (ZFSet.mem_insert_of_mem _ hγ)) :
    ConditionalExtension J M spec E (ZFSet.mem_insert_of_mem _ hγ1) := by
  intro θ N β q H p hθ hr hw hpow hel hA hL hβ hsub hbn hE hq hqg hh hn hhit hpn hp
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hs := ZFSet.mem_insert_of_mem κ hγ1
  have h : Model M.carrier θ N := ⟨hθ, hr, hw, hel⟩
  by_cases he : β = insert γ γ
  · subst β
    exact ⟨q, ⟨res_self hq, hqg, fun _ _ _ hle ↦ by rwa [res_self hp] at hle⟩, hhit⟩
  have hbg : β ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hsub hx) with rfl | hxg
    · apply False.elim
      apply he
      ext z
      refine ⟨fun hz ↦ hsub hz, fun hz ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      exact (csIter_isOrdinal spec hβ).isTransitive _ hx hz'
    exact hxg
  have hgn := predecessor h (csIter_reflect_ord spec hθ hr h.omega hel hs hA)
  have hgs : γ ⊆ insert γ γ := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  obtain ⟨ha, hl, hw'⟩ := csIter_reflect_stage spec hθ hr hs hpow hel hA hL hi hgs hgn
  obtain ⟨hb, hc, hw''⟩ := csIter_reflect_twoStep spec hθ hr h.omega hs hpow hel hA hL
    (ZFSet.mem_insert γ γ) hgn
  obtain ⟨r, hm, hhit'⟩ := ih hθ hr hw hw' hel ha hl hβ hbg hbn hE hq hqg hh hn hhit
    (h.restrict_mem hpn hgn) (res_mem hi hp)
  obtain ⟨T, ht, htn, hte⟩ := prescribed spec hγ hs h hgn hpn hp
  have ho : (stage spec hγ).one ∈ N :=
    elemSubmodel_empty_mem hθ hr h.omega hel.2.2 ⟨_, ha⟩
  have hn' : IsName (stage spec hγ).P H := name_later hbg hn
  have hE' := hE.later hi hbg
  obtain ⟨ε, hε, S, hpair, hgen, hgood⟩ := coordinate (csIterStageQ M spec hγ) h hw'' hb hc ha hl ho
    hm.2.1 hh hn' rfl hE'.index hE'.mem hE'.full hE'.sub hhit' ht htn
    (csIter_isProper_of_shelahIH spec hi (csIter_shelah_extension spec hproper hi)) hrow
  exact ⟨_, master spec hγ hs h hgn hb hβ hbg hp hm hte hpair hgen hgood,
    hit spec hγ hs h hpow hgn hA hL hb hh hn' hE' hε hpair hgood⟩

/-- In an iteration of limit length whose iterands preserve the rows named by E, master
conditions extend between any two stages. -/
theorem conditionalExtension_of_rows {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ) {J E : ZFSet.{u}}
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K) e, Evaluates J K E e →
      RowPreservingFor J (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ConditionalExtension J M S E hα :=
  extension_of_succ S hlim (fun γ hγ ↦ extension_succ S hproper hγ (hlim γ hγ) (hrow γ hγ)) hα

/-- In an iteration of limit length with row preserving iterands, master conditions extend
between any two stages. -/
theorem conditionalExtension {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) (J E : ZFSet.{u}) :
    ConditionalExtension J M S E hα :=
  conditionalExtension_of_rows S hproper hlim (fun γ hγ K hK e _ ↦ hrow γ hγ K hK J e) hα

end TopologyByExample.Forcing.IndexedRows
