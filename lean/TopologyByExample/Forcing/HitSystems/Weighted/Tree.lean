/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Table
public import TopologyByExample.Forcing.HitSystems.TreeSettlement
import TopologyByExample.Forcing.HitSystems.TreeSequence
import TopologyByExample.Forcing.HitSystems.Weighted.TreeMass
import TopologyByExample.Forcing.TreePoset.Properness

/-!
# Weighted hits survive the destruction of Souslin trees

Use the tree argument on the finite sets carrying almost all of an available mass.
To find a good level, approximate the limiting mass of a sequence of free extensions
simultaneously on every compact test. To put a heavy set into a late neighbourhood,
trim an available mass at twice the precision required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset TreeStep

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T D p q a F α s d t E : ZFSet.{u}} {k : ℕ}

private theorem puts_heavyTable :
    Puts (conds V) (heavyTable (treePoset V) D k) q d t E ↔ E ∈ finSets V ∧
      ∃ F ∈ masses V, Puts (conds V) D q d t F ∧ Heavy k F E := by
  constructor
  · rintro ⟨r, hr, hrq, hrE, hrest⟩
    obtain ⟨-, hE, F, hF, hrF, hh⟩ := mem_heavyTable.mp hrE
    exact ⟨hE, F, hF, ⟨r, hr, hrq, hrF, hrest⟩, hh⟩
  · rintro ⟨hE, F, hF, ⟨r, hr, hrq, hrF, hrest⟩, hh⟩
    exact ⟨r, hr, hrq, mem_heavyTable.mpr ⟨hr, hE, F, hF, hrF, hh⟩, hrest⟩

/-- At every precision the capturing sets have late limits. -/
private theorem hasLimits_captured (hT : T ∈ V) (h : IsDenseSystemIn V T)
    (hf : IsWeightedIn V T) (hD : IsFamily (treePoset V) (masses V) D)
    (hq : ZFSet.pair a F ∈ conds V) (hl : WLateFam T (treePoset V) D (ZFSet.pair a F))
    (hα : α ∈ aleph1In V) (ha : ∀ e ∈ a, LevLe e α) (hs : s ∈ fins V)
    (hsl : ∀ c ∈ s, Lev c α) (hsa : Free s a) (j : ℕ) :
    HasLimits V T (captured V T (finSets V) (heavyTable (treePoset V) D j)
      (ZFSet.pair a F) s α) := by
  let Y := captured V T (finSets V) (heavyTable (treePoset V) D j) (ZFSet.pair a F) s α
  have hY : Y ∈ V := captured_mem hT finSets_mem (heavyTable_isFamily hD j).mem
    (trans conds_mem hq) (trans fins_mem hs) (trans aleph1In_mem hα)
  let Z := ZFSet.sep (fun G ↦ ∀ E ∈ finSets V, Heavy (2 * j + 1) G E → E ∈ Y) (masses V)
  have hZ : Z ∈ V := by
    have hh := definable_heavy (V := V) (2 * j + 1)
    have he := finSets_mem (N := V)
    exact sep_mem_of_definable (by zfdef [hh]) masses_mem
  refine (hf (2 * j + 1) Z hZ ZFSet.sep_subset ?_).hasLimits
    (fun _ hz ↦ (ZFSet.mem_sep.mp hz).2)
  intro b hb
  obtain ⟨η, hη, hbη⟩ := exists_bound_cov (fun _ _ _ hn _ hx ↦ h.nb_le hn hx) hb
  obtain ⟨d, hd, hαd, f, hfA, hmiss, hput⟩ :=
    exists_puts_sequence support (definable_miss_support hT) masses_mem hD hq hl
      hα ha hs hsl hsa hη
  obtain ⟨G, hG, hGη, hGc⟩ := exists_tree_mass h hη j f hfA hmiss
  refine ⟨G, ZFSet.mem_sep.mpr ⟨hG, ?_⟩, fun x hx hbx ↦ hGη x hx (hbη x hbx)⟩
  intro E hE hh
  refine ZFSet.mem_sep.mpr ⟨hE, d, hd, hαd, ?_⟩
  intro t ht htl hts c hc hmeet hem
  refine hGc c hc ((hput t ht htl hts).mono ?_) ?_
  · intro i hi hi'
    obtain ⟨E', hE', hh', hem'⟩ := (light_iff (hfA i) j).mp hi'
    exact hmeet E' hE' (puts_heavyTable.mpr ⟨hE', f i, hfA i, hi, hh'⟩) hem'
  · rw [show 2 * (j + 1) = 2 * j + 1 + 1 by omega]
    exact (light_iff hG _).mpr ⟨E, hE, hh, hem⟩

/-- If the stricter table is unbounded for these nodes, the required table
has late limits for them. -/
private theorem hasLimits_puts (hf : IsWeightedIn V T)
    (hD : IsFamily (treePoset V) (masses V) D) (hq : q ∈ conds V)
    (hd : d ∈ aleph1In V) (ht : t ∈ fins V)
    (hu : Unbdd V T (ZFSet.sep (Puts (conds V) (heavyTable (treePoset V) D (2 * k + 1))
      q d t) (finSets V))) :
    HasLimits V T (ZFSet.sep (Puts (conds V) (heavyTable (treePoset V) D k) q d t)
      (finSets V)) := by
  refine (hf.hasLimits k (puts_mem masses_mem hD.mem hq hd ht) ZFSet.sep_subset ?_).hasLimits ?_
  · intro c hc
    obtain ⟨E, hE, hem⟩ := hu c hc
    obtain ⟨he, F, hF, hput, hh⟩ := puts_heavyTable.mp (ZFSet.mem_sep.mp hE).2
    refine ⟨F, ZFSet.mem_sep.mpr ⟨hF, hput⟩, ?_⟩
    rw [show 2 * (k + 1) = 2 * k + 1 + 1 by omega]
    exact (light_iff hF _).mpr ⟨E, he, hh, hem⟩
  · intro F hF E hE hh
    obtain ⟨hf, hp⟩ := ZFSet.mem_sep.mp hF
    exact ZFSet.mem_sep.mpr ⟨hE, puts_heavyTable.mpr ⟨hE, F, hf, hp, hh⟩⟩

/-- The forcing which destroys all ground-model Souslin trees preserves weighted hits. -/
theorem isWeightedIn_treePoset {M : CTM.{u}} (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsWeightedIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (treePoset M.carrier) G) : IsWeightedIn (M.extend _ hG).carrier T := by
  refine isWeightedIn_extend hG (proper_preserves_aleph1 M _ isProperIn_treePoset hG) hT ?_
  intro k D hD p hp hl
  have hC : Criteria M.carrier T (finSets M.carrier)
      (heavyTable (treePoset M.carrier) D (2 * k + 1))
      (heavyTable (treePoset M.carrier) D k) p := by
    constructor
    · intro a F α s hq hle hα ha hs hsl hsa
      exact hasLimits_captured hT h hf hD hq (hl.mono (le_iff.mpr ⟨hq, hp, hle⟩))
        hα ha hs hsl hsa _
    · exact fun hq _ hd ht hu ↦ hasLimits_puts hf hD hq hd ht hu
  obtain ⟨q, hqp, β, hβ, hs⟩ := hC.settle hT h finSets_mem
    (heavyTable_isFamily hD (2 * k + 1)).mem (heavyTable_isFamily hD k) hp
  exact ⟨q, hqp, β, hβ, wSettledFam_of_heavyTable hs⟩


end TopologyByExample.Forcing.SubOstaszewski.Weighted
