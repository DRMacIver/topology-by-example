/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SitePaths
public import TopologyByExample.Theorems.CoreCube.SiteOriginal

/-!
# Injective path obstructions for the two-site construction

The two original attachments form a site extension of the bare row space.
Both obstructions therefore apply without hypotheses on the attached spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- A site with a countable neighbourhood prevents both forms of injective
path connectedness, independently of the choice of active sites. -/
theorem no_injective_paths_of_countable_nhds (d : A.D)
    {U : Set A.B} (hc : U.Countable) (hu : U ∈ 𝓝 d.val) :
    ¬InjectivelyPathConnectedSpace (Space A S T) ∧
      ¬LocallyInjectivelyPathConnectedSpace (Space A S T) :=
  SiteExtension.no_injective_paths_of_countable_nhds asSiteExtension d hc hu

/-- If a real coordinate is injective above a threshold, a site in that
region prevents both forms of injective path connectedness. -/
theorem no_injective_paths_of_whisker (τ : A.B → ℝ) (hτ : Continuous τ) (d : A.D)
    {c : ℝ} (hd : c < τ d.val) (hi : InjOn τ (τ ⁻¹' Ioi c)) :
    ¬InjectivelyPathConnectedSpace (Space A S T) ∧
      ¬LocallyInjectivelyPathConnectedSpace (Space A S T) :=
  SiteExtension.no_injective_paths_of_whisker asSiteExtension τ hτ d hd hi

end TopologyByExample.CoreCube.Space
