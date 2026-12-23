/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A second bookkeeping function for the stages without a task

One bookkeeping function gives two: the first gives the tasks of an iteration, and at the stages at
which its value is empty the second gives every small set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel BoundedQSet
open PartitionForcing hiding stagePoset

variable {M : CTM.{u}}

/-- The second bookkeeping function gives all small sets at arbitrarily late stages at which the
first one gives the empty set. -/
@[expose] def ServesFreeStages (M : CTM.{u}) (b b' : ZFSet.{u}) : Prop :=
  IsFunction b' ∧ ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β ∅ ∈ b ∧ ZFSet.pair β x ∈ b'

/-- Over a model of GCH there is a bookkeeping function together with a second one for the stages
at which the first one gives the empty set. -/
theorem exists_servesFreeStages (hGCH : GCHIn M.carrier) :
    ∃ b ∈ M.carrier, ∃ b' ∈ M.carrier, IsBookkeeping M b ∧ ServesFreeStages M b b' := by
  obtain ⟨c, hc, hcf, hcs⟩ := PartitionForcing.exists_book hGCH
  have hcF := isFunction_of_isFunc hcf
  have h2 := aleph2In_mem (M := M.carrier)
  have hS := small_mem (V := M.carrier)
  have h0 := empty_mem M.carrier
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable
    (P := fun β y ↦ (∃ z ∈ PartitionForcing.Small M.carrier, ZFSet.pair β (ZFSet.pair y z) ∈ c) ∨
      (y = ∅ ∧ ∀ y' ∈ PartitionForcing.Small M.carrier, ∀ z ∈ PartitionForcing.Small M.carrier,
        ZFSet.pair β (ZFSet.pair y' z) ∉ c)) h2 hS (by zfdef) fun β _ ↦ by
      by_cases h : ∃ y ∈ PartitionForcing.Small M.carrier, ∃ z ∈ PartitionForcing.Small M.carrier,
        ZFSet.pair β (ZFSet.pair y z) ∈ c
      · obtain ⟨y, hy, hz⟩ := h
        exact ⟨y, hy, .inl hz⟩
      · exact ⟨∅, small_empty, .inr ⟨rfl, fun y hy z hz hyz ↦ h ⟨y, hy, z, hz, hyz⟩⟩⟩
  obtain ⟨b', hb', hbf', hbs'⟩ := exists_selector_of_definable
    (P := fun β z ↦ (∃ y ∈ PartitionForcing.Small M.carrier, ZFSet.pair β (ZFSet.pair y z) ∈ c) ∨
      (z = ∅ ∧ ∀ y ∈ PartitionForcing.Small M.carrier, ∀ z' ∈ PartitionForcing.Small M.carrier,
        ZFSet.pair β (ZFSet.pair y z') ∉ c)) h2 hS (by zfdef) fun β _ ↦ by
      by_cases h : ∃ y ∈ PartitionForcing.Small M.carrier, ∃ z ∈ PartitionForcing.Small M.carrier,
        ZFSet.pair β (ZFSet.pair y z) ∈ c
      · obtain ⟨y, hy, z, hz, hyz⟩ := h
        exact ⟨z, hz, .inl ⟨y, hy, hyz⟩⟩
      · exact ⟨∅, small_empty, .inr ⟨rfl, fun y hy z hz hyz ↦ h ⟨y, hy, z, hz, hyz⟩⟩⟩
  have hF := isFunction_of_isFunc hbf
  have hF' := isFunction_of_isFunc hbf'
  have key {y z α : ZFSet.{u}} (hy : y ∈ PartitionForcing.Small M.carrier)
      (hz : z ∈ PartitionForcing.Small M.carrier) (hα : α ∈ aleph2In M.carrier) :
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β y ∈ b ∧ ZFSet.pair β z ∈ b' := by
    obtain ⟨β, hβ, hαβ, h⟩ := hcs _ (small_pair hy hz) α hα
    refine ⟨β, hβ, hαβ, ?_, ?_⟩
    · have hv := pair_apply_mem hF ((dom_eq_of_isFunc hbf).symm ▸ hβ)
      rcases hbs β hβ with ⟨z', -, h'⟩ | ⟨-, h'⟩
      · exact (ZFSet.pair_inj.mp (hcF.2 _ _ _ h' h)).1 ▸ hv
      · exact (h' y hy z hz h).elim
    · have hv := pair_apply_mem hF' ((dom_eq_of_isFunc hbf').symm ▸ hβ)
      rcases hbs' β hβ with ⟨y', -, h'⟩ | ⟨-, h'⟩
      · exact (ZFSet.pair_inj.mp (hcF.2 _ _ _ h' h)).2 ▸ hv
      · exact (h' y hy z hz h).elim
  refine ⟨b, hb, b', hb', ⟨hbf, fun x hx α hα ↦ ?_⟩, hF', fun x hx α hα ↦ key small_empty hx hα⟩
  obtain ⟨β, hβ, hαβ, h, -⟩ := key hx small_empty hα
  exact ⟨β, hβ, hαβ, h⟩

/-- The stages at which the bookkeeping gives a set with the element `∅`. -/
noncomputable def towerStages (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ y ∈ ran b, ZFSet.pair β y ∈ b ∧ ∅ ∈ y) (aleph2In M.carrier)

/-- The set of the stages for towers belongs to the model. -/
theorem towerStages_mem {b : ZFSet.{u}} (hb : b ∈ M.carrier) : towerStages M b ∈ M.carrier := by
  have hr := ran_mem hb
  have h0 := empty_mem M.carrier
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

/-- Membership in the set of the stages for towers. -/
theorem mem_towerStages {b β c : ZFSet.{u}} (hf : IsFunction b) (hβ : β ∈ aleph2In M.carrier)
    (hc : ZFSet.pair β c ∈ b) : β ∈ towerStages M b ↔ ∅ ∈ c := by
  refine (ZFSet.mem_sep.trans (and_iff_right hβ)).trans ⟨?_, fun h ↦
    ⟨c, mem_ran.mpr ⟨β, hc⟩, hc, h⟩⟩
  rintro ⟨y, -, hy, h⟩
  exact hf.2 _ _ _ hy hc ▸ h

end TopologyByExample.Forcing.TowerCoding
