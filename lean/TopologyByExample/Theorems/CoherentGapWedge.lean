/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.GapObstruction
public import TopologyByExample.Theorems.CoherentGap

/-!
# A Fréchet–Urysohn space with no embedding in a countably tight group

The two sides of the coherent gap on the countable ordinals give the tests at the tip.
Each countable family of differences is captured by a single ordinal.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Adapted by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Topology

namespace TopologyByExample.FrechetGap

/-- The coherent graphs and their relative complements satisfy the three gap conditions. -/
theorem isGap : IsGap A B := ⟨cross, cover, gap⟩

/-- The normal Fréchet–Urysohn example built from the coherent graphs. -/
abbrev Space := Wedge A B

/-- The square of the coherent example fails countable tightness. -/
theorem square : ¬ CountablyTightSpace (Space × Space) := isGap.square

/-- Even without a separation axiom the ambient group must have uncountable tightness. -/
theorem no_embedding {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [CountablyTightSpace G] {e : Space → G} (he : IsEmbedding e) : False :=
  isGap.no_embedding he

/-- The obstruction only uses countable tightness of the ambient group. -/
theorem no_countably_tight_group :
    ∃ (X : Type) (_ : TopologicalSpace X),
      NormalSpace X ∧ T1Space X ∧ FrechetUrysohnSpace X ∧
      ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
        IsTopologicalGroup G ∧ T2Space G ∧ CountablyTightSpace G ∧ IsEmbedding e := by
  refine ⟨Wedge A B, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, _, _, _, he⟩
  exact no_embedding he

end TopologyByExample.FrechetGap
