/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Frontier equivalences via the Kolmogorov quotient

In each pair the weaker separation assumptions suffice after passing to the
T₀ reflection. Perfect normality descends to the quotient, where it implies T₁.
The point is that the quotient also preserves each obstruction, even though
several of the other properties require a separation hypothesis.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open TopologicalSpace
namespace TopologyByExample.OpenProblems.Resolved.QuotientEquivalences

open FrontierMined KolmogorovQuotient

/-- TBE-OP-5226 and TBE-OP-5012. A compact metrizable quotient would be
second countable, and its countable base would pull back to the original space. -/
public theorem op5226 :
    OtherPropertiesRowMUA4x098PerfectlyNormalAndLocallyConnectedAndNotSecondCHC85853 ↔
    ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 := by
  constructor
  · rintro ⟨X, t, hc, hl, hp, hn⟩
    have : CompactSpace (SeparationQuotient X) := compactSpace_iff.mpr hc
    refine ⟨SeparationQuotient X, inferInstance, this, locallyConnectedSpace_iff.mpr hl,
      ?_, KolmogorovQuotient.perfectlyNormalSpace_iff.mpr hp, inferInstance⟩
    intro hm
    exact hn (secondCountableTopology_iff.mp inferInstance)
  rintro ⟨X, t, hc, hl, hn, hp, ht⟩
  exact ⟨X, t, hc, hl, hp, fun _ ↦ hn (metrizableSpace_of_t3_secondCountable X)⟩

/-- TBE-OP-8566 and TBE-OP-7892. The quotient reflects countable tightness.
A regular Lindelöf quotient is paracompact, hence fully normal here. -/
public theorem op8566 : Curated100Frontier8566 ↔ Curated100Frontier7892 := by
  constructor
  · rintro ⟨X, t, ⟨hf, ht⟩, hl, hn⟩
    exact ⟨X, t, inferInstance,
      perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace, hn⟩
  rintro ⟨X, t, hl, hp, hn⟩
  have : LindelofSpace (SeparationQuotient X) := lindelofSpace_iff.mpr hl
  have : PerfectlyNormalSpace (SeparationQuotient X) :=
    KolmogorovQuotient.perfectlyNormalSpace_iff.mpr hp
  exact ⟨SeparationQuotient X, inferInstance,
    ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩,
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace,
    fun ht ↦ hn (countablyTightSpace_iff.mp ht)⟩

/-- TBE-OP-9926 and TBE-OP-9191. On the quotient all convergent sequences
have finite range by anticompactness and are eventually constant by T₁. -/
public theorem op9926 : Curated100Frontier9926 ↔ Curated100Frontier9191 := by
  constructor
  · rintro ⟨X, t, ha, hp, hn⟩
    have : AnticompactSpace (SeparationQuotient X) := anticompactSpace_of
    have : PerfectlyNormalSpace (SeparationQuotient X) :=
      KolmogorovQuotient.perfectlyNormalSpace_iff.mpr hp
    exact ⟨SeparationQuotient X, inferInstance, this, AnticompactSpace.sequentiallyDiscreteSpace,
      fun hz ↦ hn (zeroDimensionalSpace_iff.mp hz)⟩
  rintro ⟨X, t, hp, hd, hn⟩
  exact ⟨X, t, SequentiallyDiscreteSpace.anticompactSpace_of_perfectlyNormalSpace, hp, hn⟩

end TopologyByExample.OpenProblems.Resolved.QuotientEquivalences
