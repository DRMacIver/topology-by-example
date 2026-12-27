/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Obstructions
public import TopologyByExample.Theorems.DendriteArms.ManyArms

/-!
# Isolation under monotone maps for dendrites

This proves the characterization of Martínez-de-la-Vega and Mouron,
Monotone classes of dendrites, Canadian Journal of Mathematics 68 (2016),
675–697, Theorem 1.1. For the difficult direction we use the comparison
theorems for countable orders and the realization of cut orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

open TopologyByExample.DendriteArms TopologyByExample.DendriteRays

namespace TopologyByExample.DendriteIsolation

variable {X : Type} [TopologicalSpace X] {r z : X}

/-- A single arc meeting infinitely many branch points rules out
isolation under mutual monotone surjectivity. -/
theorem not_isolated_of_infiniteOnArc (hX : DendriteSpace X)
    (h : (branches X ∩ arcHull r z).Infinite) : ¬ Isolated X := by
  have := tree_of_dendrite hX
  have : MetrizableSpace X := hX.2.1
  let _ := metrizableSpaceMetric X
  obtain ⟨S⟩ := Survey.exists_survey r z
  rcases BranchSite.alternatives S h with ⟨a, ha⟩ | ⟨a, ha, hr⟩
  · by_cases hc : (rays X).Countable
    · exact countable_case hX ha hc
    obtain ⟨b, hb, he⟩ := alternatives hc
    exact alternative_case hX hb he
  exact rich_case hX ha hr

/-- A dendrite is isolated for mutual monotone surjections if and
only if it has finitely many branch points. -/
theorem isolated_iff_finite (hX : DendriteSpace X) :
    Isolated X ↔ (branches X).Finite := by
  refine ⟨fun hx ↦ ?_, isolated_of_finite hX⟩
  by_contra hi
  exact not_isolated_of_finiteOnArcs hX hi
    (fun _ _ ↦ by_contra fun h ↦ not_isolated_of_infiniteOnArc hX h hx) hx

/-- The classification also holds when the competitors range over all
Hausdorff spaces, hence in particular over all continua. -/
theorem isolated_hausdorff_iff_finite (hX : DendriteSpace X) :
    (∀ (Y : Type) [TopologicalSpace Y] [T2Space Y],
      (∃ f : X → Y, MonotoneOnto f) → (∃ g : Y → X, MonotoneOnto g) →
        Nonempty (X ≃ₜ Y)) ↔ (branches X).Finite := by
  rw [← isolated_iff_finite hX]
  constructor
  · intro h Y _ hY
    have := tree_of_dendrite hY
    exact h Y
  rintro h Y _ _ ⟨f, hf⟩
  exact h Y (hf.dendrite hX) ⟨f, hf⟩

end TopologyByExample.DendriteIsolation
