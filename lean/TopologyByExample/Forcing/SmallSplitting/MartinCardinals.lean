/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.IndependentSplitting.Centring
import TopologyByExample.Forcing.Extension.ProductComm
import TopologyByExample.Forcing.NSVTower.CentredModel
import TopologyByExample.Forcing.NSVTower.CentredSentence
import TopologyByExample.Forcing.Souslin.ProductCCC

/-!
# Martin's axiom for a ccc poset and cardinal characteristics

Let `T` be a ccc poset. The product of `T` with a `σ`-centred poset is ccc. So Martin's axiom at
`ℵ₁` for the posets whose product with `T` is ccc implies `𝔱 > ℵ₁`, `𝔟 > ℵ₁` and `cov(ℳ) > ℵ₁`. The
continuum can have any value.

* `MartinAxiomFor.sigmaCentred`: Martin's axiom at `ℵ₁` for `σ`-centred posets.
* `MartinAxiomFor.not_towerNumberEqAleph1In`: `𝔱 > ℵ₁`.
* `MartinAxiomFor.not_boundingNumberEqAleph1In`: `𝔟 > ℵ₁`.
* `MartinAxiomFor.not_meagreCoveringEqAleph1In`: `cov(ℳ) > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc implies Martin's
axiom at `ℵ₁` for `σ`-centred posets. -/
theorem MartinAxiomFor.sigmaCentred {T : ForcingPoset M} (hT : HasCCC M T)
    (hMA : MartinAxiomFor M T) : MartinAxiomAleph1SigmaCentredIn M :=
  fun Q hQ ↦ hMA Q (prod_hasCCC_of_sigmaCentred Q T hQ hT)

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc implies
`𝔱 > ℵ₁`. -/
theorem MartinAxiomFor.not_towerNumberEqAleph1In {T : ForcingPoset M} (hT : HasCCC M T)
    (hMA : MartinAxiomFor M T) : ¬ TowerNumberEqAleph1In M :=
  (hMA.sigmaCentred hT).not_towerNumberEqAleph1In

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc implies
`𝔟 > ℵ₁`. -/
theorem MartinAxiomFor.not_boundingNumberEqAleph1In {T : ForcingPoset M} (hT : HasCCC M T)
    (hMA : MartinAxiomFor M T) : ¬ BoundingNumberEqAleph1In M :=
  ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In (hMA.sigmaCentred hT)

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc implies
`cov(ℳ) > ℵ₁`. -/
theorem MartinAxiomFor.not_meagreCoveringEqAleph1In {T : ForcingPoset M} (hT : HasCCC M T)
    (hMA : MartinAxiomFor M T) : ¬ MeagreCoveringEqAleph1In M :=
  not_meagreCoveringEqAleph1In_of_countable_forcing fun P hP ↦
    hMA P (prod_hasCCC_of_sigmaCentred P T (isSigmaCentredIn_of_isCountableIn P hP) hT)
      (hasInjectionIn_trans P.P_mem omega_mem aleph1In_mem hP
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))

end TopologyByExample.Forcing.CoherentTree
