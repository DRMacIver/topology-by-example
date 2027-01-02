/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSequences

/-!
# The set of finite binary sequences

The finite binary sequences form a countable set in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section BinaryFinSeqs

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- All finite binary sequences `2^{<ω} = finSeqs (zfNat 2)`. -/
def rndBinSeqs : ZFSet.{u} :=
  finSeqs (zfNat.{u} 2)

theorem rndBinSeqs_mem {M : Set ZFSet.{u}} [TransitiveZF M] : rndBinSeqs.{u} ∈ M :=
  finSeqs_mem_of_mem (M := M)
    (TransitiveModel.trans (M := M) TransitiveModel.omega_mem (zfNat_mem_omega 2))

/-- `rndBinSeqs` is countable in `M`. -/
theorem isCountableIn_rndBinSeqs : IsCountableIn M (rndBinSeqs.{u}) :=
  isCountableIn_finSeqs (TransitiveModel.zfNat_mem 2) (isCountableIn_zfNat 2)

end BinaryFinSeqs

end TopologyByExample.Forcing
