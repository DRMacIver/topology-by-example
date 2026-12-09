/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevImage.Surjection
public import TopologyByExample.OpenProblems.Solutions.OkunevImage.Cardinals

/-!
# Negative answers to the continuous-surjection part of Okunev's Problem 3.1

Take X to be a countable topological sum of double arrows and Y to be the one-point
compactification of a discrete space of cardinality continuum. There is a continuous
surjection from Cₚ(X) onto Cₚ(Y), although spread, hereditary density and hereditary
Lindelöf degree all increase. The separate question about open surjections is not addressed.

Source: Oleg Okunev, *Homeomorphisms of function spaces and hereditary cardinal invariants*,
Problem 3.1, Topology and its Applications 80 (1997), 177–188.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- A surjection of the function spaces can increase hereditary density of the base spaces. -/
theorem TbeOp1477.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneHereditaryDensity := by
  intro h
  exact OkunevInvariants.not_mono_hd
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

/-- A function-space surjection can increase the hereditary Lindelöf degree of the base. -/
theorem TbeOp1478.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneHereditaryLindelof := by
  intro h
  exact OkunevInvariants.not_mono_hl
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

/-- A surjection of the function spaces can increase spread of the base spaces. -/
theorem TbeOp1479.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneSpread := by
  intro h
  exact OkunevInvariants.not_mono_spread
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

end TopologyByExample.OpenProblems.Solutions
