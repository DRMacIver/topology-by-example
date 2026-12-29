/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Points
public import TopologyByExample.Forcing.HitSystems.Weighted.Table
public import TopologyByExample.Forcing.HitSystems.Limit
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Weighted limits in proper countable support iterations

For a table of masses, the earlier generic determines a family of possible masses.
Apply the limit argument to the table of heavy sets. Each heavy set of a possible mass
is possible using the very same condition, so this table has the required limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit PartitionForcing

variable {M : CTM.{u}} {κ β T : ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ}

/-- At a limit it is enough to have weighted hits in each earlier extension. -/
theorem isWeightedIn_limit (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (ih : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      IsWeightedIn (M.extend _ hK).carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hβ) G) :
    IsWeightedIn (M.extend _ hG).carrier T := by
  refine isWeightedIn_extend hG (NoNewReals.aleph1_stage hprop hβ hG) hT ?_
  intro j D hD p hp hl
  suffices ∃ q, (P S hβ).Le q p ∧ ∃ γ ∈ aleph1In M.carrier,
      SettledFam T (P S hβ) (finSets M.carrier) (heavyTable (P S hβ) D j) q γ by
    obtain ⟨q, hqp, γ, hγ, hs⟩ := this
    exact ⟨q, hqp, γ, hγ, wSettledFam_of_heavyTable hs⟩
  refine settle_limit hprop hT h hne hlim finSets_mem (heavyTable_isFamily hD j) hp ?_
  intro k hkb hk K hK s hsp hsK
  have h1 := NoNewReals.aleph1_stage hprop hk hK
  have hd := ih k hkb hk K hK
  refine ⟨h.mono_hit le_rfl (subset_genericExtension _ hK.one_mem) h1 hd.hits, ?_⟩
  have ho := (ZFSet.isOrdinal_succ S.κ_ord).mem hβ
  have hw := hd j _ (stageValues_mem hK hsp.mem_left masses_mem hD.mem)
    (fun _ hv ↦ masses_congr h1 ▸ ZFSet.sep_subset hv) ((wUnbdd_congr h1).mpr
      (stageValues_miss support (definable_miss_support hT) (ho.isTransitive _ hkb)
        hK hsp.mem_left hsK masses_mem hD.mem (hl.mono hsp)))
  refine hw.hasLimits fun F hF E hE hh ↦ ?_
  obtain ⟨hf, t, ht, hts, htv, hrest⟩ := ZFSet.mem_sep.mp hF
  rw [finSets_congr h1] at hE
  exact ZFSet.mem_sep.mpr ⟨hE, t, ht, hts,
    mem_heavyTable.mpr ⟨ht, hE, F, hf, htv, hh⟩, hrest⟩

/-- A proper countable support iteration preserves weighted hits provided every iterand
does so over the extension at its stage. -/
theorem isWeightedIn_iteration (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsWeightedIn M.carrier T)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      IsWeightedIn (M.extend _ hK).carrier T →
        ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
          IsWeightedIn ((M.extend _ hK).extend _ hH).carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsWeightedIn (M.extend _ hG).carrier T :=
  ProperPreservation.extension_induction (C := fun N ↦ IsWeightedIn N.carrier T) hf hS
    fun _ _ hne hl ih _ hG ↦ isWeightedIn_limit hprop hT h hne hl ih hG


end TopologyByExample.Forcing.SubOstaszewski.Weighted
