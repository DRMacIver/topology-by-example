/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.TruthFilter
public import Mathlib.Topology.Separation.Regular

/-!
# Iterated limits along Boolean homomorphisms

If a function converges at a composite Boolean point, take the inner
limits wherever they exist. Closed neighborhoods of the original limit
eventually contain these inner limits. Hence the outer limit exists
and agrees with the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open Filter Topology

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
  {b : BoundedLatticeHom P.completion Prop}
  {f : BoundedLatticeHom Q.completion P.completion}
  {X : Type*} [TopologicalSpace X] [RegularSpace X]
  {a : X} {F : Q.Generics → X} {G : P.Generics → X}

/-- Limits at the intermediate points converge to the direct limit.
The inner limits need only exist eventually. -/
theorem tendsto_truthFilter_comp
    (h : Tendsto F (Q.truthFilter (b.comp f)) (𝓝 a))
    (k : ∀ᶠ x in P.truthFilter b, Tendsto F (Q.truthFilter (x.property.point.comp f)) (𝓝 (G x))) :
    Tendsto G (P.truthFilter b) (𝓝 a) := by
  rw [(closed_nhds_basis a).tendsto_right_iff]
  intro s hs
  have hh : ∀ᶠ y in Q.truthFilter (b.comp f), F y ∈ s := h hs.1
  filter_upwards [k, eventually_comp hh] with x hx he
  exact hs.2.mem_of_tendsto hx he

end TopologyByExample.Forcing.ForcingPoset
