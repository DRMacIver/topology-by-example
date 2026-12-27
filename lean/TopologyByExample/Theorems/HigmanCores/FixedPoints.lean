/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Fixed
public import TopologyByExample.Theorems.HigmanCores.Named816a
public import TopologyByExample.Theorems.HigmanCores.Named02d

/-!
# The fixed-point property of the contracted spaces

Continuous self-maps on a finite order with its upper set topology
are precisely the monotone endomaps. In particular, the two named
orders have the fixed-point property independently of their labelling.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

theorem fixedPointProperty (i : Fin 40) : FixedPointProperty (Core i) :=
  fixedPointProperty_iff.mpr (fixed i)

theorem fixedPointProperty_816a : FixedPointProperty code816a.Space :=
  fixedPointProperty_iff.mpr (transfer_fixed iso816a.symm (fixed 11))

theorem fixedPointProperty_02d : FixedPointProperty code02d.Space :=
  fixedPointProperty_iff.mpr (transfer_fixed iso02d.symm (fixed 28))

end TopologyByExample.FinitePoset.HigmanCores
