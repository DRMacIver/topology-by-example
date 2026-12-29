/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Splitting

/-!
# The invariants after adding random reals to a model of large covering

Compute the seven invariants before deciding how to arrange the power of
`ℵ₁` and Souslin's hypothesis. The result applies both to an extension by
`ℵ₂` random reals and to extensions with a larger continuum.

This file was written by Codex (OpenAI's AI model) based on a proof by Claude (Anthropic's
AI model) and Codex working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- When `cov(ℳ) > ℵ₁` in the ground model, only the bounding number is left free. -/
theorem randomPoset_values_of_not_covering (M : CTM.{u}) {b : Bool}
    (hb : b ↔ ¬ BoundingNumberEqAleph1In M.carrier)
    (hc : ¬ MeagreCoveringEqAleph1In M.carrier) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : κ.IsOrdinal) (hω : ZFSet.omega ⊆ κ) (h2 : aleph2In M.carrier ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    InvariantValues (M.extend _ hG).carrier true b true false true false false := by
  have h1 : aleph1In M.carrier ⊆ κ := fun _ h ↦
    h2 (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In h)
  have hprod := hasInjectionIn_infinite_ord_prod_omega (M := M.carrier) hκ ho hω
  have hs := randomPoset_existsSierpinskiSetIn M hκ hω h1 hprod hG
  have hd := mt (randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG).mp
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc)
  exact .of_large
    (iff_of_true rfl (existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hs))
    (hb.trans (not_congr (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).symm))
    (iff_of_false Bool.false_ne_true
      (not_not_intro (existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hs)))
    (iff_of_true rfl (randomPoset_not_meagreUniformityEqAleph1In M hκ hω h2 hprod hG)) hd
    (randomPoset_not_borelIn M _ _ hG (not_borelIn_of_not_meagreCoveringEqAleph1In hc))

end TopologyByExample.Forcing
