/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.DispersionCardinality

/-!
# Three cardinality exclusions from countable dispersion

The empty set and a singleton are special cases of countable dispersion
sets. Hereditary Lindelöfness then bounds the cardinality by the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.DispersionFrontierBounds

open Cardinal FrontierMined

private theorem bound (X : Type) [TopologicalSpace X] [HereditarilyLindelofSpace X]
    [HasCountableDispersionSet X] : #X ≤ 2 ^ 𝔠 :=
  DispersionCardinality.cardinality.trans (cantor _).le

/-- TBE-OP-8772. The empty set suffices for total disconnectedness. -/
public theorem op8772 : ¬ Curated100Frontier8772 := by
  rintro ⟨X, t, hl, hd, h⟩
  exact h (bound X)

/-- TBE-OP-8884. A dispersion point gives a singleton dispersion set. -/
public theorem op8884 : ¬ Curated100Frontier8884 := by
  rintro ⟨X, t, hd, hl, h⟩
  exact h (bound X)

/-- TBE-OP-9628. The countable dispersion set gives the continuum bound directly. -/
public theorem op9628 : ¬ Curated100Frontier9628 := by
  rintro ⟨X, t, hd, hl, h⟩
  exact h (bound X)

end TopologyByExample.OpenProblems.Solutions.DispersionFrontierBounds
