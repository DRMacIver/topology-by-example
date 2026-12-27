/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.BellamyPower.Height
public import TopologyByExample.Theorems.BellamyPower.Rigid
import TopologyByExample.Theorems.BellamyPower.Corners
import TopologyByExample.Theorems.BellamyPower.Embedding
import TopologyByExample.Theorems.BellamyPower.Transfer

/-!
# A subcontinuum of the fourth power of the pseudo-arc

Lift the embedded tower into a finite power using a light height on
the pseudo-arc. Every map into the lifted continuum from a connected
space with the circle lifting property is constant. In particular the
continuum contains no copy of the pseudo-arc.

This is a variant of the argument of A. Illanes, *Hereditarily non-weakly
chainable continua in products of plane continua*, Fund. Math. 239
(2017), 19–27, Theorem 4.1 and Corollary 4.2. Illanes obtains a
counterexample already in the square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open PseudoArcConstruction

/-- The fourth power contains a nondegenerate subcontinuum admitting
only constant maps from connected spaces with real lifts of circle maps. -/
theorem fourth_power :
    ∃ K : Set (Fin 4 → Space), IsCompact K ∧ IsConnected K ∧ K.Nontrivial ∧
      ∀ (T : Type*) [TopologicalSpace T] [ConnectedSpace T], Lifts T →
        ∀ g : T → K, Continuous g → ∀ u v, g u = g v := by
  let := TopologicalSpace.metrizableSpaceMetric Tower
  obtain ⟨a, b, hab⟩ := exists_pair_ne Tower
  obtain ⟨F, hF⟩ := embed_three
  obtain ⟨G, hc, hi, ha, hb⟩ := corners F.continuous hF hab
  obtain ⟨p, c, d, hp, hl, hr, he⟩ := height
  obtain ⟨K, hk, hn, hnt, ht⟩ := transfer hc hi hp ha hb hl hr
  exact ⟨K, hk, hn, hnt, fun T _ _ h ↦ ht T (tower_constant h) (he T)⟩

/-- Real lifts for circle-valued maps on the canonical pseudo-arc. -/
theorem pseudoArc_lifts : Lifts Space := by
  apply lifts_of_charts
  intro ε hε
  obtain ⟨p, hp, hm⟩ := arc_like ε hε
  exact ⟨p, p.continuous, hp, hm⟩

/-- A nondegenerate subcontinuum into which every map from the pseudo-arc
is constant. -/
theorem constant_from_pseudoArc :
    ∃ K : Set (Fin 4 → Space), IsCompact K ∧ IsConnected K ∧ K.Nontrivial ∧
      ∀ g : Space → K, Continuous g → ∀ u v, g u = g v := by
  obtain ⟨K, hk, hn, hnt, ht⟩ := fourth_power
  exact ⟨K, hk, hn, hnt, ht _ pseudoArc_lifts⟩

end TopologyByExample.BellamyPower
