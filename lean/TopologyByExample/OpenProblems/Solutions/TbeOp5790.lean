/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.Theorems.UniversalDendriteNonRigid

/-!
# Refutation of `TBE-OP-5790` (`PartialMatchWazewskiUniversalDendriteHasRigid`)

Ważewski's universal dendrite (`UniversalDendriteConstruction.Space`) is not rigid: for any two
branch points `a, b ∈ retainedPorts`, there is a self-homeomorphism sending `a` to `b`.

## References

* T. Ważewski, *Sur les courbes de Jordan ne renfermant aucune courbe simple fermée de Jordan*,
  Ann. Soc. Polon. Math. 2 (1923), 49–170.
* J. J. Charatonik, *Monotone mappings of universal dendrites*, Topology Appl. 38 (1991),
  163–187.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5790

/-- **Refutation of `TBE-OP-5790` (`PartialMatchWazewskiUniversalDendriteHasRigid`).**
Ważewski's universal dendrite is not rigid. -/
theorem not_partialMatchWazewskiUniversalDendriteHasRigid :
    ¬ PartialMatchWazewskiUniversalDendriteHasRigid :=
  TopologyByExample.UniversalDendriteConstruction.not_rigidSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5790
