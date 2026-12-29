/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Stages
public import TopologyByExample.Forcing.HereditaryRows.StageFilters
import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Scheduling all thin relations

A nice name for a relation uses only the conditions of a bounded stage. Transpose its
antichains to get one decision table. At every sufficiently late free set stage the current
table family contains it, so the iteration treats all thin relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel FreePoset FreeBranches

variable {M : CTM.{u}} {B : Book M} {D J F : ZFSet.{u}}

/-- If the relation read from a name is thin, it embeds in the common thin relation for
this stage. -/
@[expose] def Carries (V : Set ZFSet.{u}) [TransitiveModel V] (R S : ZFSet.{u}) : Prop :=
  Thin V S → ∃ U, Thin V U ∧ Uses V U R ∧ ∃ e ∈ V, Embeds V S e U

private theorem Lists.table (h : Lists M D) (hf : F ∈ fsNicePreorders M.carrier) :
    ∃ x, (∀ G a b, a ∈ aleph1In M.carrier → b ∈ aleph1In M.carrier →
      (ZFSet.pair a b ∈ fsEvalRel M.carrier F G ↔
        ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ x)) ∧
    ∃ δ ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, δ ∈ β → x ∈ apply D β := by
  obtain ⟨α, hα, hs⟩ := fsNicePreorder_support_bound hf
  have hp := fsDomain_mem (trans aleph2In_mem hα)
  have hw := prod_mem (aleph1In_mem (M := M.carrier)) aleph1In_mem
  have hF := trans fsNicePreorders_mem hf
  refine ⟨ZFSet.pairSep (fun p z ↦ p ∈ apply F z) _ _, ?_,
    h _ hα _ (pairSep_mem (by zfdef) hp hw) ?_⟩
  · intro G a b ha hb
    have hab := ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    rw [mem_fsEvalRel]
    exact ⟨fun ⟨_, _, p, hp, hg⟩ ↦ ⟨p, hg, pair_mem_pairSep.mpr ⟨hs _ hab _ hp, hab, hp⟩⟩,
      fun ⟨p, hg, hp⟩ ↦ ⟨ha, hb, p, (pair_mem_pairSep.mp hp).2.2, hg⟩⟩
  · intro z hz
    obtain ⟨p, hp, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hy⟩

theorem Follows.companions (h : Follows B D J) (hl : Lists M D)
    (hj : ∀ γ ∈ aleph2In M.carrier, ∃ α ∈ aleph2In M.carrier, γ ∈ α ∧ apply J α ≠ ∅) :
    B.SchedulesCompanions Carries := by
  intro F hf γ hγ
  obtain ⟨x, hx, δ, hδ, hs⟩ := hl.table hf
  obtain ⟨β, hβ, hγβ, hδβ⟩ := FilteredBook.exists_max hγ hδ
  obtain ⟨α, hα, hβα, hαj⟩ := hj β hβ
  have ht {ξ} (hξ : ξ ∈ aleph2In M.carrier) (hs : ξ ⊆ β) : ξ ∈ α :=
    (isOrdinal_aleph2In.mem hξ).mem_of_subset_of_mem (isOrdinal_aleph2In.mem hα) hs hβα
  refine ⟨α, hα, ht hγ hγβ, fun G hg hS ↦ ?_⟩
  obtain ⟨he, -⟩ | ⟨-, U, -, hu, hc, hr⟩ := h α hα G hg
  · exact (hαj he).elim
  refine ⟨U, hu, hr, hc x (hs α hα (ht hδ hδβ)) _ hS.mem ?_ hS⟩
  rw [B.aleph1_stage (B.index_lt hα) hg]
  exact fun a ha b hb ↦ hx _ a b ha hb

theorem Follows.alwaysCopy (h : Follows B D J)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (he : apply J α = ∅) :
    Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα := by
  intro G hg
  obtain ⟨-, hc⟩ | ⟨hne, -⟩ := h α hα G hg
  · rw [B.aleph1_stage (B.index_lt hα) hg] at hc
    exact hc
  · exact (hne he).elim

/-- An iteration with presentations, cofinal Hechler stages, and copies for the
common thin relations. -/
theorem exists_schedule (M : CTM.{u}) (hc : CHIn M.carrier) (h : Prepared M) :
    ∃ (B : Book M) (A : ZFSet.{u}), B.HasPresentations A ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      (∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα) ∧ B.SchedulesCompanions Carries := by
  obtain ⟨D, hd, hl, ha⟩ := h.exists_tables
  obtain ⟨J, hj, -, late⟩ := exists_cofinal_listing (omega_mem (M := M.carrier)) ZFSet.omega_zero
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨B, hb⟩ := ha.exists_book hc hd hj
  obtain ⟨A, hA⟩ := hb.presentations
  refine ⟨B, A, hA, hb.good, fun γ hγ ↦ ?_, hb.companions hl fun γ hγ ↦ ?_⟩
  · obtain ⟨α, hα, hγα, hαj⟩ := late ∅ ZFSet.omega_zero γ hγ
    exact ⟨α, hα, hγα, hb.alwaysCopy hα hαj⟩
  · obtain ⟨α, hα, hγα, hαj⟩ := late _ (ZFSet.omega_succ ZFSet.omega_zero) γ hγ
    refine ⟨α, hα, hγα, ?_⟩
    rw [hαj]
    exact fun z ↦ ZFSet.notMem_empty _ (z ▸ ZFSet.mem_insert _ _)

end TopologyByExample.Forcing.FreeBook
