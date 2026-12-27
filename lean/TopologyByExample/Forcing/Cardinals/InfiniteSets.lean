/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse

/-!
# The size of a product with an infinite set

Statements about injections inside a transitive model, for arbitrary sets in place of cardinals.

* `hasInjectionIn_cardIn_rev`: the cardinal of a set injects into the set.
* `hasInjectionIn_prod_of_infinite`: if two sets inject into an infinite set `A`, then so does
  their product.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A X Y : ZFSet.{u}}

/-- The cardinal of a set injects into the set. -/
theorem hasInjectionIn_cardIn_rev (hA : A ∈ V) : HasInjectionIn V (cardIn V A) A := by
  by_contra h
  exact ZFSet.mem_irrefl _ ((cardIn_mem_iff hA (cardIn_mem hA) (isOrdinal_cardIn hA)).mpr
    (exists_mem_hasInjectionIn_of_not_hasInjectionIn (cardIn_mem hA) (isOrdinal_cardIn hA) hA h))

/-- The cardinal of an infinite set is infinite. -/
theorem omega_subset_cardIn (hA : A ∈ V) (hω : HasInjectionIn V ZFSet.omega A) :
    ZFSet.omega ⊆ cardIn V A := by
  have hc := isCardinalIn_cardIn hA
  rcases isOrdinal_omega.mem_trichotomous hc.1 with h | h | h
  · exact hc.1.isTransitive _ h
  · exact h.subset
  · exact ((isCardinalIn_alephNatIn (M := V) 0).2 _ h
      (hasInjectionIn_trans omega_mem hA (cardIn_mem hA) hω (hasInjectionIn_cardIn hA))).elim

/-- If `X` and `Y` inject into an infinite set, then so does their product. -/
theorem hasInjectionIn_prod_of_infinite (hA : A ∈ V) (hω : HasInjectionIn V ZFSet.omega A)
    (hX : X ∈ V) (hY : Y ∈ V) (hXA : HasInjectionIn V X A) (hYA : HasInjectionIn V Y A) :
    HasInjectionIn V (ZFSet.prod X Y) A := by
  have hc := cardIn_mem hA
  have hi := hasInjectionIn_cardIn hA
  exact hasInjectionIn_trans (prod_mem hX hY) hc hA
    (hasInjectionIn_prod_of_bounds hc (isCardinalIn_cardIn hA) (omega_subset_cardIn hA hω) hX hY
      (hasInjectionIn_trans hX hA hc hXA hi) (hasInjectionIn_trans hY hA hc hYA hi))
    (hasInjectionIn_cardIn_rev hA)

end TopologyByExample.Forcing
