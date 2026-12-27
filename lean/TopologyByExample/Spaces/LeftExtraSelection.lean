/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraExhaustion
public import TopologyByExample.Spaces.LeftDeletionSelection
public import TopologyByExample.Theorems.CoverPairs
public import TopologyByExample.Spaces.MoreDeletionConsequences
public import TopologyByExample.Theorems.GroupableSubcovers

/-!
# Cover games on the countable left deletion line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

open CoverGames SelectionPrinciples Cardinal

private theorem transport_game {m : Memory} (h : Wins .point .fin m (CountableDeletion ℝ)) :
    Wins .point .fin m (Line countable) :=
  SumMenger.finite_countable_images
    (fun (_ : ℕ) (x : CountableDeletion ℝ) ↦ (⟨x.out⟩ : Line countable))
    (fun _ ↦ from_countable) (fun x ↦ ⟨0, CountableDeletion.mk x.val, rfl⟩) (fun _ ↦ h)

theorem two_markov (h : Cardinal.continuum.{0} = aleph 1) :
    Wins .point .fin .two (Line countable) :=
  transport_game (CountableDeletion.two_markov_sigma (mk_real.trans h).le)

theorem strategic : Wins .point .fin .history (Line countable) :=
  transport_game CountableDeletion.strategic_k_menger.point_finite

theorem groupable : OmegaChooseGroupable (Line countable) :=
  OmegaChooseGroupable.image from_countable
    (fun x ↦ ⟨CountableDeletion.mk x.val, rfl⟩) CountableDeletion.groupable

end TopologyByExample.LeftDeletion.Line
