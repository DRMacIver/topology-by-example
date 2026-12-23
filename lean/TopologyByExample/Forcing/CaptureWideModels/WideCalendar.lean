/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Requests
public import TopologyByExample.Forcing.CaptureSchedule.Repeat
public import TopologyByExample.Forcing.CaptureEvents.Interpret
public import TopologyByExample.Forcing.TreePoset.Stage

/-!
# Cofinal wide calendar for `requestsWide`

We build a `wide := true` (and poset-generic) cofinal scheduling calendar on
the combined request domain `requestsWide V = speeds ∪ aleph1In V ∪ slots (aleph1In V)`
under `CHIn` and `2^ℵ₁ = ℵ₂`:

1. `wideCatalog V pool T`: functions assigning each `t ∈ T` a countable subset
   of `pool`.
2. `wideCatalog_size`: under `CHIn V`, `2^ℵ₁ = ℵ₂`, `HasInjectionIn V T (aleph1In V)`,
   and `HasInjectionIn V pool (aleph2In V)`, `wideCatalog V pool T` injects into `ℵ₂`.
3. `wideDecoded` and `wide_catalog_read`: every subset `A ⊆ T` in a ccc generic
   extension `M[G]` is decoded from a code `a ∈ wideCatalog M.carrier P.P T`.
4. `wide_calendar`: via `CaptureIteration.Plan.repetitions`, there is a function
   `b : aleph2In V → wideCatalog V pool T` hitting every code cofinally often in `ω₂`.
5. `wide_requests_calendar`: specializes `wide_calendar` to `requestsWide V`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureIteration
open CaptureIteration.Plan
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {pool T A E a b : ZFSet.{u}}

/-- All functions assigning to each element of `T` a countable subset of `pool`. -/
def wideCatalog (V : Set ZFSet.{u}) [TransitiveModel V] (pool T : ZFSet.{u}) : ZFSet.{u} :=
  funsIn V T (ctbl V pool)

/-- `wideCatalog` belongs to `V`. -/
theorem wideCatalog_mem (hpool : pool ∈ V) (hT : T ∈ V) : wideCatalog V pool T ∈ V :=
  funsIn_mem hT (ctbl_mem hpool)

/-- Under CH and `2^ℵ₁ = ℵ₂`, any `wideCatalog` over an `ℵ₁`-sized domain and
an `ℵ₂`-sized pool injects into `ℵ₂`. -/
theorem wideCatalog_size (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V))
    (hT : T ∈ V) (hTsize : HasInjectionIn V T (aleph1In V)) :
    HasInjectionIn V (wideCatalog V pool T) (aleph2In V) := by
  have hc := size_countable_subsets 1 hCH hpool hpsize
  exact hasInjectionIn_trans (wideCatalog_mem hpool hT) (funsIn_mem hT aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain hT (ctbl_mem hpool) aleph2In_mem hc)
    (hasInjectionIn_trans (funsIn_mem hT aleph2In_mem) (funsIn_mem aleph1In_mem aleph2In_mem)
      aleph2In_mem (hasInjectionIn_funsIn_of_domain_inj hT aleph1In_mem aleph2In_mem
        (omega_subset_alephNatIn 2 ZFSet.omega_zero) hTsize)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp))

/-- Evaluate a `wideCatalog` code against a generic filter `G`. -/
def wideDecoded (T a : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ p ∈ G, p ∈ apply a t) T

/-- Membership in `wideDecoded`. -/
theorem mem_wideDecoded {G : Set ZFSet.{u}} {t : ZFSet.{u}} :
    t ∈ wideDecoded T a G ↔ t ∈ T ∧ ∃ p ∈ G, p ∈ apply a t :=
  ZFSet.mem_sep

/-- Every subset `A ⊆ T` in a ccc generic extension is decoded from a code
in `wideCatalog M.carrier P.P T`. -/
theorem wide_catalog_read {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hT : T ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hs : A ⊆ T) :
    ∃ a ∈ wideCatalog M.carrier P.P T, A = wideDecoded T a G := by
  obtain ⟨E, hE, he⟩ := CaptureEvents.read hG hT hA hs
  let Good (t C : ZFSet.{u}) := (∀ p ∈ C, At E p t) ∧
    ∀ p ∈ P.P, At E p t → ∃ q ∈ C, P.Compat p q
  have hPm := P.P_mem
  have hEm := hE.mem
  have hcompat : Definable2 M.carrier P.Compat := (P.delta0_compat 0 1).toDefinable
  have hd : Definable2 M.carrier Good := by unfold Good; zfdef [def_at, hcompat]
  have hex : ∀ t ∈ T, ∃ C ∈ ctbl M.carrier P.P, Good t C := by
    intro t ht
    have ht' := trans hT ht
    have hD : ZFSet.sep (fun p ↦ At E p t) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [def_at]) hPm
    obtain ⟨C, hCa, hCs, hCm⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
    obtain ⟨hCmem, hant⟩ := (mem_antichainsIn P).mp hCa
    exact ⟨C, (mem_ctbl hPm).mpr ⟨hCmem, hant.1, hc _ hCmem hant⟩,
      fun _ h ↦ (ZFSet.mem_sep.mp (hCs h)).2,
      fun p hp hAt ↦ hCm p (ZFSet.mem_sep.mpr ⟨hp, hAt⟩)⟩
  obtain ⟨a, ha, hf, hh⟩ := exists_selector_of_definable hT (ctbl_mem hPm) hd hex
  refine ⟨a, (mem_funsIn hT (ctbl_mem hPm)).mpr ⟨ha, hf⟩, ?_⟩
  rw [← he]
  ext t
  rw [eval, ZFSet.mem_sep, mem_wideDecoded]
  refine and_congr_right fun ht ↦ ⟨?_, fun ⟨p, hg, hpa⟩ ↦ ⟨p, hg, (hh t ht).1 p hpa⟩⟩
  rintro ⟨p, hpg, hpos⟩
  have ht' := trans hT ht
  have ham := apply_mem ha ht'
  have hd' : Definable1 M.carrier (fun r ↦ ∃ q ∈ apply a t, P.Le r q) := by
    zfdef [le_def P]
  obtain ⟨r, hr, ⟨q, hq, hl⟩, -⟩ := hG.meets_definable_denseBelow hpg hd' (by
    intro v hv hvp
    obtain ⟨q, hq, r, hr, h₁, h₂⟩ := (hh t ht).2 v hv (hE.down hvp hpos)
    exact ⟨r, hr, h₁, q, hq, h₂⟩)
  exact ⟨q, hG.upward hr hl.mem_right hl, hq⟩

/-- Every code in `wideCatalog V pool T` has an `ℵ₁`-sized support of conditions
in `pool`. -/
theorem wideCatalog_support_small (hpool : pool ∈ V) (hT : T ∈ V)
    (hTsize : HasInjectionIn V T (aleph1In V)) (ha : a ∈ wideCatalog V pool T) :
    HasInjectionIn V (ZFSet.sUnion (ran a)) (aleph1In V) := by
  obtain ⟨ham, hf⟩ := (mem_funsIn hT (ctbl_mem hpool)).mp ha
  have he : ∀ C ∈ ran a, C ∈ ctbl V pool := fun C hC ↦
    (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hC).choose_spec)).2
  have hc := hasInjectionIn_trans (ran_mem ham) hT aleph1In_mem
    (hasInjectionIn_ran_of_func hT ham hf) hTsize
  exact hasInjectionIn_sUnion_of_aleph1 (ran_mem ham) hc fun C hC ↦
    small_countable ((mem_ctbl hpool).mp (he C hC)).1 ((mem_ctbl hpool).mp (he C hC)).2.2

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

/-- Existence of a cofinal `WideCalendar` for any `ℵ₁`-sized domain and `ℵ₂`-sized pool
under CH and `2^ℵ₁ = ℵ₂`. -/
theorem wide_calendar (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V))
    (hT : T ∈ V) (hTsize : HasInjectionIn V T (aleph1In V)) :
    ∃ b, WideCalendar V pool T b := by
  obtain ⟨b, hb, hh⟩ := repetitions (wideCatalog_mem hpool hT)
    (wideCatalog_size hCH hp hpool hpsize hT hTsize)
  exact ⟨b, hT, hTsize, hb, hh⟩

/-- Specialization of `wide_calendar` to `requestsWide V`. -/
theorem wide_requests_calendar (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V)) :
    ∃ b, WideCalendar V pool (requestsWide V) b :=
  wide_calendar hCH hp hpool hpsize requestsWide_mem requestsWide_small

end TopologyByExample.Forcing.CaptureWideModels
