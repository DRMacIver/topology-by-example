/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenEscape.Statement
public import TopologyByExample.Forcing.CohenSymmetry.Density
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Coding tests and branches by antichains

Even when the rules are chosen in the extension, all possible records
belong to a single ground set of size at most ℵ₁. A nice name on this
ground set suffices to decide all the tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel CohenSymmetry

/-- All possible finite positive observations. -/
abbrev observations (M : Set ZFSet.{u}) [TransitiveModel M] :=
  nsvFinSubsetsIn M (aleph1In M)

/-- The ground set of all possible records, including the stage, input and answer. -/
def records (M : Set ZFSet.{u}) [TransitiveModel M] :=
  ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (observations M)))

variable {M : Set ZFSet.{u}} [TransitiveModel M] {s a n k : ZFSet.{u}}

/-- All records form a set in the ground model. -/
theorem records_mem : records M ∈ M :=
  prod_mem aleph1In_mem (prod_mem omega_mem (prod_mem omega_mem (nsvFinSubsetsIn_mem aleph1In_mem)))

/-- The possible records can be enumerated using at most ℵ₁ indices. -/
theorem records_small : Small M (records M) := by
  have h : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs := nsvFinSubsetsIn_mem h
  have hw' := hasInjectionIn_of_subset hw (omega_subset_aleph1In (M := M))
  have prod {A B : ZFSet.{u}} (ha : A ∈ M) (hb : B ∈ M)
      (hi : Small M A) (hj : Small M B) : Small M (ZFSet.prod A B) :=
    hasInjectionIn_prod_of_bounds h isCardinalIn_aleph1In omega_subset_aleph1In ha hb hi hj
  exact prod h (prod_mem hw (prod_mem hw hs)) (hasInjectionIn_refl h)
    (prod hw (prod_mem hw hs) hw' (prod hw hs hw'
      (hasInjectionIn_nsvFinSubsetsIn h h isCardinalIn_aleph1In omega_subset_aleph1In
        (hasInjectionIn_refl h))))

/-- Finite observations below a stage are available even in the ground model. -/
theorem observation_mem (ha : a ∈ aleph1In M) (hs : Set.Finite {i | i ∈ s}) (hsa : s ⊆ a) :
    s ∈ observations M := by
  have hsub : s ⊆ aleph1In M := fun i hi ↦ isOrdinal_aleph1In.isTransitive _ ha (hsa hi)
  obtain ⟨t, ht, hf, he⟩ := realise_finite hs (M := M) (fun _ hi ↦ trans aleph1In_mem (hsub hi))
  have heq : t = s := ZFSet.ext he
  subst t
  exact (mem_nsvFinSubsetsIn aleph1In_mem).mpr ⟨ht, hsub, hf⟩

/-- Construct a record in the ground set. -/
theorem record_mem (ha : a ∈ aleph1In M) (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hs : s ∈ observations M) :
    ZFSet.pair a (ZFSet.pair n (ZFSet.pair k s)) ∈ records M :=
  ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩⟩⟩

/-- Antichain representation of the part of an extension set lying in a ground domain. -/
structure Reading (M : Set ZFSet.{u}) [TransitiveModel M] (G : Set ZFSet.{u})
    (D X F : ZFSet.{u}) : Prop where
  /-- The domain belongs to the ground model. -/
  domain : D ∈ M
  /-- Each membership question has a deciding antichain. -/
  nice : F ∈ funsIn M D (antichainsIn M (Add M))
  /-- Membership is witnessed by a condition in the filter. -/
  read : ∀ d ∈ D, d ∈ X ↔ ∃ p ∈ apply F d, p ∈ G

/-- Obtain a reading without requiring the whole extension set to lie in the domain. -/
theorem exists_reading (N : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (Add N.carrier) G)
    {D X : ZFSet.{u}} (hd : D ∈ N.carrier) (hx : X ∈ (N.extend (Add N.carrier) hG).carrier) :
    ∃ F, Reading N.carrier G D X F := by
  obtain ⟨τ, ht, hn, rfl⟩ := hx
  obtain ⟨F, hf, _, hr⟩ := ccc_nice_antichain_map N (Add N.carrier) hd ht hn
  exact ⟨F, hd, hf, fun d h ↦ hr d h G hG⟩

end TopologyByExample.Forcing.CohenEscape
