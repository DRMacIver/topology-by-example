/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Orbit.Config
import TopologyByExample.Forcing.FilledTowers.Hechler.Bits
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.Model.Ordinals
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Choosing a cofinal schedule

Every late task can use the same ground enumeration of names for
binary relations. The tag chooses between Hechler forcing, coding
of a zeroth row and optional specialisation of a whole relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Hechler

/-- The layout and the tables for the changes depend on the tower stages,
independently of the choice of schedule. -/
theorem exists_config_for {M : CTM.{u}} (hch : CHIn M.carrier)
    {D : Code.{u}} (ht : D.T = limitStages M.carrier) (ok : D.Ok M.carrier)
    (full : D.Full M.carrier) {raw tag s : ZFSet.{u}} (hr : raw ∈ M.carrier)
    (hq : tag ∈ M.carrier) (hs' : s ∈ M.carrier) :
    ∃ c : Config.{u}, c.Valid M ∧ c.D = D ∧ c.raw = raw ∧ c.tag = tag ∧ c.switch = s := by
  obtain ⟨A, ha⟩ := Hechler.exists_listing hch
  obtain ⟨f, hf, hi, hs⟩ := WithHechler.coordinates M
  obtain ⟨L, hl, hv, e⟩ := Layout.exists_layout hf hi
  obtain ⟨C, hc, E, he, hu, hb⟩ := exists_table (M := M.carrier)
  refine ⟨⟨D, L, A, C, E, raw, tag, fsDomain M.carrier (aleph2In M.carrier), s⟩,
    ⟨ok, full, ha, hl, hv, ?_, hc, hb, he, hu, hr, hq, hs', rfl⟩, rfl, rfl, rfl, rfl⟩
  simpa only [ht, e] using hs

/-- A cofinal set of indices gives cofinally many late free stages. -/
theorem late_of_cofinal {M : CTM.{u}} {α : ZFSet.{u}} {P : ZFSet.{u} → Prop}
    (hα : α ∈ aleph2In M.carrier)
    (hall : ∀ δ ∈ aleph2In M.carrier, ∃ γ ∈ aleph2In M.carrier, δ ∈ γ ∧ P γ) :
    ∃ β ∈ aleph2In M.carrier, α ∈ β ∧ β ∉ limitStages M.carrier ∧
      β ∉ aleph1In M.carrier ∧ P (ZFSet.sUnion β) := by
  obtain ⟨δ, hδ, hαδ, ho⟩ : ∃ δ ∈ aleph2In M.carrier, α ∈ insert δ δ ∧
      δ ∉ aleph1In M.carrier := by
    by_cases h : α ∈ aleph1In M.carrier
    · exact ⟨_, aleph1In_mem_aleph2In, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_irrefl _⟩
    exact ⟨_, hα, ZFSet.mem_insert _ _, h⟩
  obtain ⟨γ, hγ, hδγ, hp⟩ := hall _ hδ
  have hαγ : α ∈ γ := (ZFSet.mem_insert_iff.mp hαδ).elim (fun h ↦ h.symm ▸ hδγ)
    (fun h ↦ (isOrdinal_aleph2In.mem hγ).isTransitive _ hδγ h)
  refine ⟨_, isLimitOrdinal_aleph2In.2.2 γ hγ, ZFSet.mem_insert_of_mem _ hαγ,
    insert_notMem_limitStages _, fun h ↦ ho (isOrdinal_aleph1In.isTransitive _ h
      (ZFSet.mem_insert_of_mem _ hδγ)), ?_⟩
  rwa [sUnion_insert_self (isOrdinal_aleph2In.mem hγ)]

/-- Choose the schedule with any prescribed switch. -/
theorem exists_config_of_switch (M : CTM.{u}) (hch : CHIn M.carrier) (hgch : GCHIn M.carrier)
    {s : ZFSet.{u}} (hs' : s ∈ M.carrier) :
    ∃ c : Config.{u}, c.Valid M ∧ c.Lists M ∧ c.D.T = limitStages M.carrier ∧
      c.switch = s := by
  obtain ⟨D, ht, ok, full⟩ := exists_code hch limitStages_mem limitStages_subset
    (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  obtain ⟨raw, hr, tag, hq, -, -, hall⟩ := exists_tagged_listing
    fsNicePreorders_mem FSBook.empty_nice (hasInjectionIn_fsNicePreorders_aleph2_of_gch hgch)
    omega_mem ZFSet.omega_zero (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨c, hc, hd, hcraw, hctag, hs⟩ := exists_config_for hch ht ok full hr hq hs'
  refine ⟨c, hc, ?_, hd ▸ ht, hs⟩
  intro F hF t hτ α hα
  simp only [Config.proposal, hcraw, hctag, hd, ht]
  exact late_of_cofinal hα (P := fun γ ↦ apply raw γ = F ∧ apply tag γ = t) (hall _ hF _ hτ)

theorem exists_config_with (M : CTM.{u}) (hch : CHIn M.carrier) (hgch : GCHIn M.carrier)
    (sh : Bool) : ∃ c : Config.{u}, c.Valid M ∧ c.Lists M ∧ c.D.T = limitStages M.carrier ∧
      (c.switch ≠ ∅ ↔ sh = true) ∧ (c.switch ≠ ∅ → c.switch = insert ∅ ∅) := by
  let s : ZFSet.{u} := if sh then insert ∅ ∅ else ∅
  have hs' : s ∈ M.carrier := by
    unfold s
    split
    exacts [insert_mem (empty_mem _) (empty_mem _), empty_mem _]
  have he' : s ≠ ∅ ↔ sh = true := by
    cases sh
    · exact iff_of_false (fun h ↦ h rfl) Bool.false_ne_true
    exact iff_of_true empty_ne_zfNat_one.symm rfl
  obtain ⟨c, hc, hl, ht, hcs⟩ := exists_config_of_switch M hch hgch hs'
  refine ⟨c, hc, hl, ht, hcs.symm ▸ he', fun h ↦ hcs.trans ?_⟩
  exact ite_eq_left (he'.mp (hcs ▸ h))

theorem exists_config (M : CTM.{u}) (hch : CHIn M.carrier) (hgch : GCHIn M.carrier) :
    ∃ c : Config.{u}, c.Valid M ∧ c.D.T = limitStages M.carrier := by
  obtain ⟨c, hc, -, ht, -⟩ := exists_config_with M hch hgch false
  exact ⟨c, hc, ht⟩

end TopologyByExample.Forcing.MixedTower.Orbit
