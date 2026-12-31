/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCrossedEmbedding
public import TopologyByExample.Theorems.AlphaWedgeAxes
public import TopologyByExample.Theorems.AlphaProductsCompactTightPowers
public import TopologyByExample.Theorems.AlphaProductsCompact
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Strong fan selection in powers of the incompatible matrices

The wedge maps to the axes in a product of compact Hausdorff Fréchet
spaces. That product is sequential, hence countably tight. All of its
countable powers have countable strong fan tightness and so do their
subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Alpha.Crossed.Labels


/-- A compact Hausdorff sequential space containing the glued matrix. -/
abbrev Container := CompactSide false × CompactSide true

/-- Send the two matrices to the two coordinate axes. -/
theorem embeds : ∃ f : Joined incompatible → Container, IsEmbedding f := by
  have := Crossed.t1 incompatible false
  have := Crossed.t1 incompatible true
  exact ⟨_, ((embedding false).prodMap (embedding true)).comp
    (WedgeAt.axes isClosed_singleton isClosed_singleton).isEmbedding⟩

/-- Countable powers inherit countable strong fan tightness. -/
theorem fan_power : FanTightness .one (ℕ → Joined incompatible) := by
  obtain ⟨f, hf⟩ := embeds
  have := t2 false
  have := t2 true
  have := frechet false
  have := frechet true
  have : SequentialSpace Container := CompactProducts.sequential
  have : CoreCompactSpace Container := coreCompactSpace_of_locallyCompactSpace
  have : CountablyTightSpace Container := CompactHausdorff.sequential_countablyTight
  exact FanTightness.of_isEmbedding (IsEmbedding.piMap (fun _ : ℕ ↦ hf))
    CompactProducts.fan_power_core

/-- The square also has countable strong fan tightness. -/
theorem fan_square : FanTightness .one (Joined incompatible × Joined incompatible) := by
  obtain ⟨f, hf⟩ := embeds
  have := t2 false
  have := t2 true
  have := frechet false
  have := frechet true
  have : SequentialSpace Container := CompactProducts.sequential
  have : CoreCompactSpace (Container × Container) := coreCompactSpace_of_locallyCompactSpace
  have : SequentialSpace (Container × Container) := CompactProducts.sequential
  have : CountablyTightSpace (Container × Container) := CompactHausdorff.sequential_countablyTight
  exact FanTightness.of_isEmbedding (hf.prodMap hf)
    (CompactProducts.strong_fan CompactProducts.filter_core.clusters)

/-- In ZFC one can require both strong fan properties. -/
theorem realize : ∃ p : Crossed.Pair,
    FanTightness .one (Joined p × Joined p) ∧ FanTightness .one (ℕ → Joined p) :=
  ⟨incompatible, fan_square, fan_power⟩

end TopologyByExample.Alpha.Crossed.Labels
