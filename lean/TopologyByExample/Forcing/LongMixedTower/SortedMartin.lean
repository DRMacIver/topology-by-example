/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.SortedOrders
public import TopologyByExample.Forcing.LongMixedTower.WideExtension
public import TopologyByExample.Forcing.LongMixedTower.WideMartin
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
import TopologyByExample.Forcing.LongMixedTower.SortedBook
import TopologyByExample.Forcing.Sorted.Axiom

/-!
# Weak separation and refined splitting together

The enumeration of relations still hits every small name cofinally often when we
reserve the limits for Cohen forcing. Sorting the orders we accept allows the same
extension to witness refined splitting. With the one-point tree, we obtain filters
for the specialising order of any putative Souslin tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LongMixedTower

open TransitiveModel Hechler HechlerSouslin IndependentSplitting EfimovSpace Sorted
open _root_.TopologyByExample.Forcing.FSFrame

/-- The mixed extension with refined splitting as well as weak separation. -/
theorem exists_long_mixed_sorted (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier)) (T : ForcingPoset M.carrier)
    (hT : HasCCC M.carrier T)
    (ht : ∀ s ∈ T.P, ∀ s' ∈ T.P, T.Compat s s' ↔ ∃ r ∈ T.P, s ⊆ r ∧ s' ⊆ r) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasCCC M.carrier (prodPoset P T) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ExistsQSetIn (M.extend P hG).carrier ∧
      WeakSeparationIn (M.extend P hG).carrier ∧
      RefinedSplittingIn (M.extend P hG).carrier ∧
      MeetsAdmission .sorted (M.extend P hG).carrier T.P := by
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  obtain ⟨b, hb, hbf, -⟩ := exists_fsBookkeeping_of_pow1To2 hpow
  obtain ⟨S, -⟩ := exists_setup M hb hbf
  obtain ⟨R, hR, hRs, hC⟩ := exists_cohenOrder S.code.mem
  obtain ⟨F, hF, he⟩ := exists_constant_smallName hR hRs
  obtain ⟨raw, hr, hrf, hlim, hhit⟩ := exists_reserved_listing hpow hF
  have hTc := fun s h s' h' ↦ (ht s h s' h').mpr
  refine exists_long_mixed_for M hc hp hA hs T hT hTc .sorted RefinedSplittingIn
    S.codes hr hrf hhit fun _ _ _ h ↦ ⟨fun _ hβ ↦ h.addsReals S.codes.B_mem hβ, fun _ hG ↦ ?_⟩
  refine h.refinedSplittingIn hrf S.codes.B_mem hTc hT (fun s h s' h' ↦ (ht s h s' h').mp)
    S hR hRs hC ?_ hG
  intro β hβ hl g hg
  rw [hlim β hβ hl]
  exact he g hg

/-- For the one-point tree the sorted orders include all the specialising orders. -/
theorem not_existsBinarySouslinTreeIn_of_sorted {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : MeetsAdmission .sorted N {∅}) : ¬ ExistsBinarySouslinTreeIn N := by
  refine Sorted.not_existsBinarySouslinTreeIn_of_filters fun Q hQc hQi hQt hs ↦
    h Q hQi fun π hπ l hπf hπ0 hπs hl ↦ ?_
  obtain ⟨Y, hY, -, hw⟩ := withSort_of_poset hQc hQt hs hπ hπf hπ0 hπs hl
  exact ⟨Y, hY, admitsSort_of_withSort hw (admissible_point hQc hQt hπ hπf hπ0 hπs hl)⟩

end TopologyByExample.Forcing.LongMixedTower
