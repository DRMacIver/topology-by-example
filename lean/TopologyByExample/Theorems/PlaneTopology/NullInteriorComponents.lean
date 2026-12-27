/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanContacts
public import TopologyByExample.Theorems.PlaneTopology.FinitelySuslinianFrontiers
import TopologyByExample.Theorems.FinitelySuslinianContacts
import TauCetiPlane.Analysis.Normed.Module.DiamFrontier

/-!
# The interior components of a full Peano continuum form a null family

Only finitely many components can have diameter above a prescribed
positive threshold. The proof uses the finite Suslinian property
of the outer boundary, allowing one contact per pair of components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti Topology

namespace TopologyByExample

variable {K : Set ℂ} [LocallyConnectedSpace K]

/-- The interior components of a locally connected full plane continuum
form a null family, in the sense of finiteness at each diameter scale. -/
theorem finite_large_interior_components (hk : IsCompact K) (hc : IsPreconnected K)
    (hu : IsPreconnected Kᶜ) {ε : ℝ} (he : 0 < ε) :
    {V ∈ connectedComponentIn (interior K) '' interior K | ε ≤ diam V}.Finite := by
  apply (isFinitelySuslinian_frontier hk hc hu).finite_of_pairwise_subsingleton_inter
    (A := frontier) he
  · rintro _ ⟨⟨x, hx, rfl⟩, -⟩ _ ⟨⟨y, hy, rfl⟩, -⟩ hne
    exact subsingleton_frontier_inter_of_ne_component hk hu hx hy hne
  rintro _ ⟨⟨x, hx, rfl⟩, h⟩
  have hb := hk.isBounded.subset ((connectedComponentIn_subset (interior K) x).trans
    interior_subset)
  have hj := (jordan_component_interior hk hu hx).1
  exact ⟨frontier_component_interior_subset K x, hj.isCompact, hj.isConnected.isPreconnected,
    h.trans (diam_le_diam_frontier hb)⟩

end TopologyByExample
