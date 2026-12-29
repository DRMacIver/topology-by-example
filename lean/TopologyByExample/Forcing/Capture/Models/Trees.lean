/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Models.Result
public import TopologyByExample.Forcing.LargePower.Base
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Cell
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Continuum
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Ready
import TopologyByExample.Forcing.OneRandomReal.Model
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.PowerCollapse.Realised

/-!
# Small category covering and failure of Borel's conjecture with a Souslin tree

The pure prediction iteration yields large power. A closed collapse gives small power without an
uncountable Q-set. Combining prediction with coding yields an uncountable Q-set, and adding a
single random real in that model gives the smaller splitting number.

The two iterations are stated over an arbitrary ground, with the forcing steps recorded, so that
they can also be used in uniform constructions.

This file was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CaptureIteration.Plan

variable {M : CTM.{u}}

/-- Localisation yields the extra slalom family. In the ground choose a single
tree coding a pair, so preserving that tree gives the pair in the extension. -/
private theorem result (s : Source.{u}) (hd : DiamondIn s.ground.carrier)
    {f : ZFSet.{u}} (I : s.base.Iter f s.base.κ) {G} (hg : IsGeneric I.poset G)
    (hl : CreatureQSet.LocalizesIn (CreatureQSet.widths s.middle.carrier)
      (CreatureQSet.Bound s.middle.carrier) s.middle.carrier (s.middle.extend _ hg).carrier)
    (hc : ContinuumEqAleph2In (s.middle.extend _ hg).carrier)
    {v : UniverseProfile} (hv : v.Holds (s.middle.extend _ hg).carrier) :
    CaptureResult s.ground (s.middle.extend _ hg) v := by
  have h1 := ccc_aleph1In_eq s.middle _ (I.ccc s.ccc) hg
  have hs := subset_genericExtension I.poset hg.one_mem
  refine ⟨hv, ⟨.cons (.ofGeneric _ _ s.generic) (.cons (.ofGeneric _ _ hg) (.nil _))⟩,
    hc, hl.oneBoundLocalizationIn hs s.prepared.ch h1, fun _ ↦ ?_⟩
  obtain ⟨W, hw, ht, hp⟩ := diamondIn_exists_souslinPair_code hd
  have hfix := CaptureStart.prep_fixed s.generic
  exact hp _ (hfix.sub.trans hs) (h1.trans hfix.aleph1) (I.old_tree hw ht hg)

/-- Over a ground with diamond and `2^ℵ₁ > ℵ₂`, two forcing steps give large splitting and
bounding numbers with `𝔠 = ℵ₂ < 2^ℵ₁` and a Souslin tree. -/
theorem history_capture_power (h : PowerBase M) :
    ∃ N : CTM.{u}, CaptureResult M N (withTree true false true true false true false false) := by
  obtain ⟨s, rfl⟩ := Source.exists_ground h.diamond
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨d, K⟩ := s.base.speed_schedule s.length s.prepared.ch
  have r := CaptureModels.idle_runs s S hb D d K
  obtain ⟨f, B, G, hG, hcov⟩ := s.build D (empty_mem _) K r
  have he := B.power s.length s.prepared.ch s.ccc hG (s.large h.aleph3_inj)
  refine ⟨_, result s h.diamond B.iter hG (r.localizes f B G hG)
    (B.continuum s.length s.prepared.ch s.ccc hG) ?_⟩
  exact (s.cell D K (fun _ h ↦ h) B hG hcov true (iff_of_true rfl he)).holds
      (s.souslin B.iter hG) (fun hQ ↦ he hQ.powerAleph1EqContinuumIn)
      (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov) rfl rfl rfl rfl

/-- Over a ground with diamond and `2^ℵ₁ = ℵ₂`, two forcing steps give large splitting and
bounding numbers with an uncountable Q-set and a Souslin tree. -/
theorem history_capture_qset (hd : DiamondIn M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) :
    ∃ N : CTM.{u}, CaptureResult M N (withQSet false true true false true false false false) := by
  obtain ⟨s, rfl⟩ := Source.exists_ground hd
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨P⟩ := CreatureQSet.exists_params s.prepared.ch
  obtain ⟨d, K⟩ := s.base.graph_schedule s.length s.prepared.ch (s.small hp)
  have r := CaptureModels.graph_runs s S hb D P d K
  obtain ⟨f, B, G, hG, hcov⟩ := s.build D (D.graphs_mem P) K r
  have hQ := B.qset D P (fun _ h ↦ h) rfl s.length s.ccc hG K indices_subset
  have hc := s.cell D K speeds_subset B hG hcov false (by simp [hQ.powerAleph1EqContinuumIn])
  refine ⟨_, result s hd B.iter hG (r.localizes f B G hG)
    (B.continuum s.length s.prepared.ch s.ccc hG) ?_⟩
  exact holds_of_cell { hc with }
      (iff_of_false Bool.false_ne_true (not_not_intro (s.souslin B.iter hG)))
      (iff_of_false Bool.false_ne_true (not_not_intro hQ))
      (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov) rfl rfl

/-- Large splitting and bounding numbers, with large power at `ℵ₁`. -/
theorem realised_capture_power :
    (withTree true false true true false true false false).Realised.{u} := by
  obtain ⟨_, hM⟩ := exists_powerBase.{u}
  obtain ⟨N, h⟩ := history_capture_power hM
  exact ⟨N, h.profile⟩

/-- The same characteristics with small power and no uncountable Q-set. -/
theorem realised_capture_plain :
    (withTree false false true true false true false false).Realised.{u} := by
  obtain ⟨_, hM⟩ := exists_powerBase.{u}
  obtain ⟨N, h⟩ := history_capture_power hM
  exact realised_of_collapse N rfl h.profile h.continuum

/-- Large splitting and bounding numbers with an uncountable Q-set. -/
theorem realised_capture_qset :
    (withQSet false true true false true false false false).Realised.{u} := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨N, h⟩ := history_capture_qset hd
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
  exact ⟨N, h.profile⟩

/-- An uncountable Q-set with small splitting number and large bounding number. -/
theorem realised_capture_random_qset :
    (withQSet true true true false true false false false).Realised.{u} :=
  CaptureSmall.transfer_souslin realised_capture_qset

end TopologyByExample.Forcing.UniverseProfile
