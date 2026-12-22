/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.Separation

/-!
# Two reductions for perfectly normal spaces

Perfect normality makes a T₀ space Hausdorff. For the paracompactness question
we can obtain T₀ by taking the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.PerfectNormalityReductions

open FrontierMined

/-- TBE-OP-7006 and Watson's question TBE-OP-0557 have the same witnesses
up to taking the Kolmogorov quotient. -/
public theorem op7006 : Curated100Frontier7006 ↔
    SetTheoreticFlagship.WatsonPerfectlyNormalLocallyCompactNonparacompact := by
  constructor
  · rintro ⟨X, t, hl, hp, hn⟩
    have : PerfectlyNormalSpace (SeparationQuotient X) :=
      KolmogorovQuotient.perfectlyNormalSpace_iff.mpr hp
    exact ⟨SeparationQuotient X, inferInstance, inferInstance, this,
      KolmogorovQuotient.locallyCompactSpace_iff.mpr hl,
      fun h ↦ hn (KolmogorovQuotient.paracompactSpace_iff.mp h)⟩
  rintro ⟨X, t, _, hp, hl, hn⟩
  exact ⟨X, t, hl, hp, hn⟩

/-- The spaces in TBE-OP-5012 are precisely the counterexamples to TBE-OP-0399. -/
public theorem op5012 :
    ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 ↔
    ¬ CompactaAndHomogeneity.RudinLocallyConnectedPerfectCompactumMetrizable := by
  constructor
  · rintro ⟨X, t, hc, hl, hn, hp, ht⟩ h
    exact hn (h X hc inferInstance hl hp)
  intro h
  by_contra hn
  apply h
  intro X t hc ht hl hp
  by_contra hm
  exact hn ⟨X, t, hc, hl, hm, hp, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.PerfectNormalityReductions
