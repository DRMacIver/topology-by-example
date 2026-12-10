/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.FactorQuotient
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.OrbitCoordinates
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.Resolution

/-!
# Compact `G_δ` subsets of Hausdorff paratopological groups are dyadic

Problem TBE-OP-3236 (A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 10.3.4, dyadic part, Hausdorff case) asks whether every compact
`G_δ` subset of a Hausdorff paratopological group is a dyadic compactum. The answer is yes.

Let `K` be a nonempty compact `G_δ` subset of a Hausdorff group `G` with jointly continuous
multiplication. The elements `h` with `K * h ⊆ K` form a compact subgroup `H` on which inversion
is continuous (`exists_compact_stabilizer`), acting freely on `K` by right translations. Writing
`K` as a countable intersection of open sets and shrinking neighbourhoods of `H` gives a countable
family of open sets separating the orbits, so the orbit space `K / H` is metrizable
(`stabilizer_orbit_metrizable`). For each continuous real function `f` on `H`, the closed normal
subgroup of `H` on which `f` is two-sided invariant gives a metrizable orbit space of `K`
(`factor_metrizable`); these orbit maps separate the points of `K`, and for every set of them
the saturation of an open set is open (`orbitCoordinates_open`). A compact space with such a
system of compact metric coordinates is a continuous image of a Cantor cube
(`dyadic_of_open_coordinates`), by a Zorn's lemma argument that adds one coordinate at a time
using continuous selections on zero-dimensional compacta.

The paratopological group need not be regular, and continuity of inversion is used only on the
compact subgroup `H`, where it is proved. Only the dyadic part of Problem 10.3.4 is settled here;
whether such sets are Dugundji is not addressed.

The argument and the proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. No published source recording this answer was found; the
spectral method resembles the classical proofs for topological groups (Ivanovskii, Kuz'minov,
Haydon, Choban, Uspenskij). Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-- A nonempty compact Gδ in a Hausdorff group with jointly continuous multiplication
is a continuous image of a Cantor cube. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.CompactGDeltaInHausdorffParatopologicalGroupDyadic := by
  intro G _ _ K hG hT hK hn hg
  let _ : ContinuousMul G := ⟨hG⟩
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  obtain ⟨H, hc, ht, hH⟩ := exists_compact_stabilizer K hK hn hG
  let _ : CompactSpace H := isCompact_iff_compactSpace.mp hc
  let _ := stabilizer_orbit_metrizable hK hg H hc hH
  have hinv := fun h => (hH h).mp
  let M (f : C(H, ℝ)) := OrbitSpace K (testSubgroup H f)
  have hm (f : C(H, ℝ)) : MetrizableSpace (M f) :=
    factor_metrizable hK H hc hinv (gaugeKernel f) (kernelGauge f)
      (continuous_kernelGauge f) (kernelGauge_nonneg f) (kernelGauge_eq_zero f)
  let _ (f : C(H, ℝ)) : MetricSpace (M f) := metrizableSpaceMetric (M f)
  let q (f : C(H, ℝ)) : K → M f := orbitMap (testSubgroup H f)
  apply dyadic_of_open_coordinates M q
  · intro f
    exact (orbitMap_openQuotient _ (testSubgroup_invariant H hinv f)).continuous
  · exact orbitCoordinates_separate H
  · exact orbitCoordinates_open _ (testSubgroup_invariant H hinv)

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
