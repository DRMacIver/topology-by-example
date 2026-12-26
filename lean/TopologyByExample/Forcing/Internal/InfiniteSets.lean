/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Layer025

/-!
# Injections into infinite sets

Statements about injections inside a transitive model, for arbitrary sets in place of
cardinals.

* `hasInjectionIn_cardIn_rev`: the cardinal of a set injects into the set.
* `hasInjectionIn_prod_of_infinite`: if two sets inject into an infinite set `A`, then so does
  their product.
* `powersetIn_mem_heredCardLtIn_of_injection`: a member of `H(θ)` which injects into a set with
  power set in `H(θ)` has its own power set in `H(θ)`.
* `mem_of_isOrdinal_of_mem_heredCardLtIn`: the ordinals in `H(θ)` are members of `θ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ A B X Y : ZFSet.{u}}

/-- The cardinal of a set injects into the set. -/
theorem hasInjectionIn_cardIn_rev (hA : A ∈ V) : HasInjectionIn V (cardIn V A) A :=
  hasInjectionIn_of_not_exists_lt_card (cardIn_mem hA) (isCardinalIn_cardIn hA) hA fun h ↦
    ZFSet.mem_irrefl _ ((cardIn_mem_iff hA (cardIn_mem hA) (isOrdinal_cardIn hA)).mpr h)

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

/-- If `A` injects into `B` and the power set of `B` is in `H(θ)`, then so is that of `A`. -/
theorem powersetIn_mem_heredCardLtIn_of_injection (hθ : θ ∈ V) (hreg : IsRegularCardinalIn V θ)
    (hω : ZFSet.omega.{u} ∈ θ) (hA : A ∈ heredCardLtIn V θ) (hB : B ∈ V)
    (hi : HasInjectionIn V A B) (hp : powersetIn V B ∈ heredCardLtIn V θ) :
    powersetIn V A ∈ heredCardLtIn V θ := by
  have hAV := ((mem_heredCardLtIn hθ hreg.1).mp hA).1
  obtain ⟨-, μ, hμ, hc⟩ := (mem_heredCardLtIn hθ hreg.1).mp hp
  have hm := powersetIn_mem hAV
  have hpB := powersetIn_mem hB
  refine mem_heredCardLtIn_of_subset hθ hreg hω hm (fun x hx ↦ ?_) ⟨μ, hμ, ?_⟩
  · obtain ⟨hx, hxA⟩ := (mem_powersetIn hAV).mp hx
    exact subset_mem_heredCardLtIn_of_mem hθ hreg.1 hx hA hxA
  · exact hasInjectionIn_trans hm (tc_mem hpB) (trans hθ hμ)
      (hasInjectionIn_trans hm hpB (tc_mem hpB)
        (hasInjectionIn_powersetIn_of_hasInjectionIn hAV hB hi)
        (hasInjectionIn_of_subset hpB (subset_tc _))) hc

/-- The ordinals in `H(θ)` are members of `θ`. -/
theorem mem_of_isOrdinal_of_mem_heredCardLtIn (hθ : θ ∈ V) (hc : IsCardinalIn V θ)
    (hA : A.IsOrdinal) (h : A ∈ heredCardLtIn V θ) : A ∈ θ := by
  obtain ⟨hAV, μ, hμ, hi⟩ := (mem_heredCardLtIn hθ hc).mp h
  have hθA : ¬ θ ⊆ A := fun hs ↦ hc.2 μ hμ (hasInjectionIn_trans hθ (tc_mem hAV) (trans hθ hμ)
    (hasInjectionIn_of_subset hθ (hs.trans (subset_tc A))) hi)
  rcases hA.mem_trichotomous hc.1 with h | h | h
  · exact h
  · exact (hθA h.symm.subset).elim
  · exact (hθA (hA.isTransitive _ h)).elim

end TopologyByExample.Forcing
