/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Glasner.Result
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Glasner's two questions

The input is the theorem `Katznelson.Glasner.glasner` from *A monothetic
Polish group answering Glasner's question*, a formalization by OpenAI Codex
maintained by Sohail Farhangi. The generator of the dense cyclic subgroup
moves every point of the compact action, precluding any global fixed point.

This bridge was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.GlasnerApplications

open ArhangelskiiTkachenkoGroups2 Opit2Ch38To55

/-- A monothetic minimally almost periodic group failing extreme amenability. -/
public theorem op0079 : GlasnerMonotheticMapNotExtremelyAmenable := by
  obtain ⟨G, τ, gr, htop, hp, comm, hχ, g, hd, X, σ, hn, hc, hm, a, ha, h₁, hmul, hmove⟩ :=
    Katznelson.Glasner.glasner
  let : CommGroup G := { gr with mul_comm := comm }
  refine ⟨G, inferInstance, τ, g, htop, inferInstance, ?_, ?_, ?_⟩
  · exact hd.mono (by rintro _ ⟨n, rfl⟩; exact ⟨n, rfl⟩)
  · intro χ hcont x
    exact DFunLike.congr_fun (hχ χ hcont) x
  · intro he
    obtain ⟨x, hx⟩ := he X a hc inferInstance hn ⟨ha, h₁, hmul⟩
    exact hmove x (hx g)

/-- The same group refutes the fixed-point assertion for all Hausdorff abelian groups. -/
public theorem op0078 : ¬ GlasnerMinimallyAlmostPeriodicAbelianFixedPoint := by
  obtain ⟨G, _, _, _, htop, ht, _, hχ, hn⟩ := op0079
  intro he
  apply hn
  intro X _ act hc h₂ hne ha
  exact he G htop ht hχ X act hne hc h₂ ha

assert_standard_axioms op0078
assert_standard_axioms op0079

end TopologyByExample.OpenProblems.Solutions.GlasnerApplications
