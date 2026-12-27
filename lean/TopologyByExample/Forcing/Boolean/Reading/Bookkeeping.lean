/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.NameReading
public import TopologyByExample.Forcing.Cardinals.CofinalRepetitions
public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Wide `ω₂` catalog and cofinal calendar bookkeeping

- `wideCatalog`, `wideCatalog_mem`, `wideCatalog_size`.
- `wideDecoded`, `mem_wideDecoded`, `wide_catalog_read`, `wideCatalog_support_small`.
- `late_index`, `repetitions`, `WideCalendar`, `wide_calendar`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- All functions assigning to each element of `T` a countable subset of `pool`. -/
def wideCatalog (V : Set ZFSet.{u}) [TransitiveModel V] (pool T : ZFSet.{u}) : ZFSet.{u} :=
  funsIn V T (ctbl V pool)

/-- `wideCatalog` belongs to `V`. -/
theorem wideCatalog_mem {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hpool : pool ∈ V) (hT : T ∈ V) : wideCatalog V pool T ∈ V :=
  funsIn_mem hT (ctbl_mem hpool)

/-- Under CH and `2^ℵ₁ = ℵ₂`, `wideCatalog` injects into `ℵ₂`. -/
theorem wideCatalog_size {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V))
    (hT : T ∈ V) (hTsize : HasInjectionIn V T (aleph1In V)) :
    HasInjectionIn V (wideCatalog V pool T) (aleph2In V) :=
  hasInjectionIn_trans (wideCatalog_mem hpool hT) (funsIn_mem hT aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain hT (ctbl_mem hpool) aleph2In_mem
      (size_countable_subsets 1 hCH hpool hpsize))
    (hasInjectionIn_trans (funsIn_mem hT aleph2In_mem) (funsIn_mem aleph1In_mem aleph2In_mem)
      aleph2In_mem (hasInjectionIn_funsIn_of_domain_inj hT aleph1In_mem aleph2In_mem
        (omega_subset_alephNatIn 2 ZFSet.omega_zero) hTsize)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp))

/-- Evaluate a `wideCatalog` code against a generic filter `G`. -/
abbrev wideDecoded (T a : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} := readCoded T a G

/-- Membership in `wideDecoded`. -/
theorem mem_wideDecoded {T a : ZFSet.{u}} {G : Set ZFSet.{u}} {t : ZFSet.{u}} :
    t ∈ wideDecoded T a G ↔ t ∈ T ∧ ∃ p ∈ G, p ∈ apply a t := mem_readCoded

/-- Every `A ⊆ T` in a ccc generic extension is decoded from `wideCatalog M.carrier P.P T`. -/
theorem wide_catalog_read {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {T A : ZFSet.{u}} (hT : T ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hs : A ⊆ T) :
    ∃ a ∈ wideCatalog M.carrier P.P T, A = wideDecoded T a G := by
  obtain ⟨a, ha, -, heq⟩ := exists_nice_subset_rel hc hG hT hA hs
  exact ⟨a, ha, heq⟩

/-- Every code in `wideCatalog V pool T` has an `ℵ₁`-sized support in `pool`. -/
theorem wideCatalog_support_small {V : Set ZFSet.{u}} [TransitiveModel V]
    {pool T a : ZFSet.{u}} (hpool : pool ∈ V) (hT : T ∈ V)
    (hTsize : HasInjectionIn V T (aleph1In V)) (ha : a ∈ wideCatalog V pool T) :
    HasInjectionIn V (ZFSet.sUnion (ran a)) (aleph1In V) := by
  obtain ⟨ham, hf⟩ := (mem_funsIn hT (ctbl_mem hpool)).mp ha
  have he : ∀ C ∈ ran a, C ∈ ctbl V pool := fun _ hC ↦
    (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hC).choose_spec)).2
  exact hasInjectionIn_sUnion_of_aleph1 (ran_mem ham)
    (hasInjectionIn_trans (ran_mem ham) hT aleph1In_mem
      (hasInjectionIn_ran_of_func hT ham hf) hTsize)
    fun C hC ↦ hasInjectionIn_trans (trans (ctbl_mem hpool) (he C hC)) omega_mem aleph1In_mem
      ((mem_ctbl hpool).mp (he C hC)).2.2 (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- A cofinal timetable of length `ω₂` hitting every code in `wideCatalog V pool T`. -/
structure WideCalendar (V : Set ZFSet.{u}) [TransitiveModel V] (pool T b : ZFSet.{u}) : Prop where
  /-- The domain belongs to `V`. -/
  domain_mem : T ∈ V
  /-- The domain injects into `ℵ₁`. -/
  domain_small : HasInjectionIn V T (aleph1In V)
  /-- The timetable function belongs to `V`. -/
  book_mem : b ∈ V
  /-- Every code in `wideCatalog V pool T` recurs cofinally below `ω₂`. -/
  hits : ∀ a ∈ wideCatalog V pool T, ∀ i ∈ aleph2In V,
    ∃ j ∈ aleph2In V, i ⊆ j ∧ apply b j = a

/-- Existence of a cofinal `WideCalendar` under CH and `2^ℵ₁ = ℵ₂`. -/
theorem wide_calendar {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V))
    (hT : T ∈ V) (hTsize : HasInjectionIn V T (aleph1In V)) :
    ∃ b, WideCalendar V pool T b :=
  let ⟨b, hb, hh⟩ := exists_cofinal_repetitions (wideCatalog_mem hpool hT)
    (wideCatalog_size hCH hp hpool hpsize hT hTsize)
  ⟨b, hT, hTsize, hb, hh⟩

end TopologyByExample.Forcing.Boolean.Reading
