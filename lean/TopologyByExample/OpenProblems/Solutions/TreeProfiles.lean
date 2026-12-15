/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Theorems.TreeIncidenceRealisation

/-!
# Compact uniquely homogeneous spaces with discontinuous composition

Apply the tree incidence realisation to each model: the fan space itself gives
the countable case, and its products with the separable and nonseparable
compact Boolean factors give the uncountable cases.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TreeProfiles

open HomeoGroups Spaces.Incidence Axes BoundedAxes HomeomorphismProfiles

/-- TBE-OP-6246. Countable space with the mixed model in direction zero. -/
theorem op6246 : HomeomorphismProfile00100010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_countable mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.not.mpr fanSpace_mixed_not_abelian,
    t.not.mpr fanSpace_mixed_not_torsion, nc, d.mp⟩

/-- TBE-OP-6170. Uncountable separable space with the mixed model in direction zero. -/
theorem op6170 : HomeomorphismProfile00000010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_separable mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr fanSpace_mixed_not_abelian,
    t.not.mpr fanSpace_mixed_not_torsion, nc, d.mp⟩

/-- TBE-OP-6173. Nonseparable space with the mixed model in direction zero. -/
theorem op6173 : HomeomorphismProfile00000010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_nonseparable mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr fanSpace_mixed_not_abelian,
    t.not.mpr fanSpace_mixed_not_torsion, nc, d.mpr trivial⟩

/-- TBE-OP-6250. Countable space with the periodic model in direction zero. -/
theorem op6250 : HomeomorphismProfile00101010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_countable periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.not.mpr fanSpace_periodic_not_abelian,
    t.mpr fanSpace_periodic_torsion, nc, d.mp⟩

/-- TBE-OP-6185. Uncountable separable space with the periodic model in direction zero. -/
theorem op6185 : HomeomorphismProfile00001010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_separable periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr fanSpace_periodic_not_abelian,
    t.mpr fanSpace_periodic_torsion, nc, d.mp⟩

/-- TBE-OP-6189. Nonseparable space with the periodic model in direction zero. -/
theorem op6189 : HomeomorphismProfile00001010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_nonseparable periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr fanSpace_periodic_not_abelian,
    t.mpr fanSpace_periodic_torsion, nc, d.mpr trivial⟩

/-- TBE-OP-6254. Countable space with the cyclic model in direction zero. -/
theorem op6254 : HomeomorphismProfile00110010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_countable cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr fanSpace_cyclic_abelian,
    t.not.mpr fanSpace_cyclic_not_torsion, nc, d.mp⟩

/-- TBE-OP-6202. Uncountable separable space with the cyclic model in direction zero. -/
theorem op6202 : HomeomorphismProfile00010010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_separable cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_cyclic_abelian,
    t.not.mpr fanSpace_cyclic_not_torsion, nc, d.mp⟩

/-- TBE-OP-6204. Nonseparable space with the cyclic model in direction zero. -/
theorem op6204 : HomeomorphismProfile00010010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_nonseparable cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_cyclic_abelian,
    t.not.mpr fanSpace_cyclic_not_torsion, nc, d.mpr trivial⟩

/-- TBE-OP-6258. Countable space with the ternary model in direction zero. -/
theorem op6258 : HomeomorphismProfile00111010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_countable ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr fanSpace_ternary_abelian,
    t.mpr fanSpace_ternary_torsion,
    b.not.mpr fanSpace_ternary_not_bihomogeneous, nc, d.mp⟩

/-- TBE-OP-6214. Uncountable separable space with the ternary model in direction zero. -/
theorem op6214 : HomeomorphismProfile00011010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_separable ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_ternary_abelian,
    t.mpr fanSpace_ternary_torsion,
    b.not.mpr fanSpace_ternary_not_bihomogeneous, nc, d.mp⟩

/-- TBE-OP-6218. Nonseparable space with the ternary model in direction zero. -/
theorem op6218 : HomeomorphismProfile00011010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_nonseparable ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_ternary_abelian,
    t.mpr fanSpace_ternary_torsion,
    b.not.mpr fanSpace_ternary_not_bihomogeneous, nc, d.mpr trivial⟩

/-- TBE-OP-6261. Countable space with the boolean model in direction zero. -/
theorem op6261 : HomeomorphismProfile00111011011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_countable boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr fanSpace_boolean_abelian,
    t.mpr fanSpace_boolean_torsion, b.mpr fanSpace_boolean_bihomogeneous, nc, d.mp⟩

/-- TBE-OP-6222. Uncountable separable space with the boolean model in direction zero. -/
theorem op6222 : HomeomorphismProfile00011011011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_separable boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_boolean_abelian,
    t.mpr fanSpace_boolean_torsion, b.mpr fanSpace_boolean_bihomogeneous, nc, d.mp⟩

/-- TBE-OP-6225. Nonseparable space with the boolean model in direction zero. -/
theorem op6225 : HomeomorphismProfile00011011011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_nonseparable boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_boolean_abelian,
    t.mpr fanSpace_boolean_torsion, b.mpr fanSpace_boolean_bihomogeneous, nc, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.TreeProfiles
