/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Late

/-!
# Finite sets carrying most of a mass

Project a family of masses to the finite sets carrying all but a prescribed
fraction of one member. This permits the same fusion with countable supports
as for ordinary finite sets. The different tolerances needed for the tree
argument amount to using two projections of the same family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {D p E T β : ZFSet.{u}}
  {k : ℕ}

/-- The table of all finite sets carrying the required share of some mass. -/
@[expose] noncomputable def heavyTable (Q : ForcingPoset V) (D : ZFSet.{u}) (k : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun p E ↦ ∃ F ∈ masses V, ZFSet.pair p F ∈ D ∧ Heavy k F E) Q.P (finSets V)

theorem mem_heavyTable : ZFSet.pair p E ∈ heavyTable Q D k ↔ p ∈ Q.P ∧ E ∈ finSets V ∧
    ∃ F ∈ masses V, ZFSet.pair p F ∈ D ∧ Heavy k F E :=
  pair_mem_pairSep

theorem heavyTable_isFamily (hD : IsFamily Q (masses V) D) (k : ℕ) :
    IsFamily Q (finSets V) (heavyTable Q D k) where
  mem := by
    have hd := hD.mem
    have hm := masses_mem (V := V)
    have hh := definable_heavy (V := V) k
    exact pairSep_mem (by zfdef [hh]) Q.P_mem finSets_mem
  sub := by
    intro z hz
    obtain ⟨_, hp, _, he, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, he⟩
  down := by
    intro s t E hs hts
    obtain ⟨-, he, F, hF, hsF, hh⟩ := mem_heavyTable.mp hs
    exact mem_heavyTable.mpr ⟨hts.mem_left, he, F, hF, hD.down hsF hts, hh⟩

theorem wSettledFam_of_heavyTable (hs : SettledFam T Q (finSets V) (heavyTable Q D k) p β) :
    WSettledFam k T Q D p β := by
  intro x hx hβx n hn r hr hrp
  obtain ⟨s, hs, hsr, E, he, hnear, hse⟩ := hs x hx hβx n hn r hr hrp
  obtain ⟨-, -, F, hF, hsf, hh⟩ := mem_heavyTable.mp hse
  exact ⟨s, hs, hsr, F, hF, ⟨E, he, hh, hnear⟩, hsf⟩

/-- Any family containing the heavy sets of a family with weighted limits
has ordinary limits. -/
theorem WHasLimits.hasLimits {Y Z : ZFSet.{u}} (h : WHasLimits V k T Y)
    (hZ : ∀ F ∈ Y, ∀ E ∈ finSets V, Heavy k F E → E ∈ Z) : HasLimits V T Z := by
  obtain ⟨β, hβ, h⟩ := h
  refine ⟨β, hβ, fun x hx hβx n hn ↦ ?_⟩
  obtain ⟨F, hF, E, hE, hh, hn⟩ := h x hx hβx n hn
  exact ⟨E, hZ F hF E hE hh, hn⟩

end TopologyByExample.Forcing.SubOstaszewski.Weighted
