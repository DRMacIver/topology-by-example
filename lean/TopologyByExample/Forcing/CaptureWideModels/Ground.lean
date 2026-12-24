/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.SafeIter
public import TopologyByExample.Forcing.CaptureWideModels.WideCalendar
public import TopologyByExample.Forcing.CaptureSchedule.Souslin
public import TopologyByExample.Forcing.CaptureStart.Setup
public import TopologyByExample.Forcing.CaptureStart.Fixed
import TopologyByExample.Forcing.CapturePatterns.Chain
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer032
import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Wide preparation ground model and cofinal `WideCalendar`

Mirroring `CaptureSchedule/Source.lean` for `wide := true`:

1. `WideSource`: bundles a ground model `M₀` with `CaptureStart.Setup`, and
   a generic filter `G` for the wide preparation `prep aleph2In_mem true`.
2. `WideSource.middle`: `M₀.extend _ s.generic`.
3. `WideSource.base`: `widePlanOfPrep s.generic isOrdinal_aleph2In`.
4. `WideSource.prepared`, `WideSource.length`, `WideSource.small`: `Setup`,
   `CHIn`, `ω₁`, `ω₂`, and `2^ℵ₁ = ℵ₂` survive the wide preparation.
5. `WideSource.reservoir_size`: `s.base.reservoir` injects into `ℵ₂`.
6. `WideSource.calendar`: produces a cofinal `WideCalendar` on
   `requestsWide s.middle.carrier` over `s.base.reservoir`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureStart CaptureWide
open CaptureIteration CaptureIteration.Plan
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- Ground model, vertex set, and wide preparation generic for `2 Q S` (and `6 Q S`). -/
structure WideSource where
  /-- Ground countable transitive model. -/
  ground : CTM.{u}
  /-- Ground vertex set `X` with `Setup`. -/
  X : ZFSet.{u}
  /-- Ground `Setup` data (`CHIn`, `TraceCCC`, `Sections`, `Construction`). -/
  setup : Setup ground.carrier X
  /-- Wide preparation generic filter on `ω₂`. -/
  G : Set ZFSet.{u}
  /-- Genericity of `G` for `prep aleph2In_mem true`. -/
  generic : IsGeneric (prep (aleph2In_mem (M := ground.carrier)) true) G

namespace WideSource

variable (s : WideSource.{u})

/-- The model in which the wide `ω₂`-length iteration is constructed. -/
abbrev middle : CTM.{u} := s.ground.extend _ s.generic

/-- The canonical wide `CaptureIteration.Plan` over `s.middle`. -/
abbrev base : Plan s.middle.carrier true := widePlanOfPrep s.generic isOrdinal_aleph2In

/-- All trace data and `CHIn` survive the wide preparation. -/
theorem prepared : Setup s.middle.carrier s.X :=
  s.setup.lift (fixed_closed (chain_prep aleph2In_mem) s.generic)
    (fun _ hp _ ha hs h ↦ ccc_closed (chain_prep aleph2In_mem) s.generic hp _ ha ⟨hs, h⟩)

/-- The wide preparation preserves `ω₁`. -/
theorem aleph1_eq : aleph1In s.middle.carrier = aleph1In s.ground.carrier :=
  (fixed_closed (chain_prep aleph2In_mem) s.generic).aleph1

/-- The iteration length is still `ω₂` after the wide preparation. -/
theorem length : s.base.κ = aleph2In s.middle.carrier :=
  (aleph2CC_and_countablyClosed_preserves_alephNat s.ground _
    (sequence_closed (chain_prep aleph2In_mem))
    (prep_cc s.setup.ch aleph2In_mem true) s.generic 2).symm

/-- A small power of `ℵ₁` (`2^ℵ₁ = ℵ₂`) survives the wide preparation. -/
theorem small (h : HasInjectionIn s.ground.carrier
    (powersetIn s.ground.carrier (aleph1In s.ground.carrier)) (aleph2In s.ground.carrier)) :
    HasInjectionIn s.middle.carrier
      (powersetIn s.middle.carrier (aleph1In s.middle.carrier))
      (aleph2In s.middle.carrier) := by
  rw [← s.length, s.aleph1_eq]
  exact aleph2CC_powerset_aleph1_bound s.ground _ (prep_cc s.setup.ch aleph2In_mem true) s.generic
    aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    (size_prep 1 s.setup.ch aleph2In_mem (hasInjectionIn_of_subset aleph2In_mem fun _ h ↦ h) true)
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 h)

/-- The wide reservoir of conditions has size at most `ℵ₂`. -/
theorem reservoir_size :
    HasInjectionIn s.middle.carrier s.base.reservoir (aleph2In s.middle.carrier) := by
  have hκm : aleph2In s.middle.carrier ∈ s.middle.carrier := aleph2In_mem
  have hEm : CaptureIteration.entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
  have h1_2 : HasInjectionIn s.middle.carrier
      (aleph1In s.middle.carrier) (aleph2In s.middle.carrier) :=
    hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  have hE_size : HasInjectionIn s.middle.carrier
      (CaptureIteration.entries s.middle.carrier true) (aleph2In s.middle.carrier) :=
    hasInjectionIn_trans hEm (prod_mem hκm hκm) hκm
      (hasInjectionIn_prod_map aleph1In_mem aleph1In_mem hκm hκm h1_2 h1_2)
      (hasInjectionIn_card_prod_self hκm isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hprod_size : HasInjectionIn s.middle.carrier
      (ZFSet.prod (aleph2In s.middle.carrier) (CaptureIteration.entries s.middle.carrier true))
      (aleph2In s.middle.carrier) :=
    size_product 2 hκm hEm (hasInjectionIn_of_subset hκm fun _ h ↦ h) hE_size
  have hctbl_size := size_countable_subsets 1 s.prepared.ch (prod_mem hκm hEm) hprod_size
  refine hasInjectionIn_trans s.base.reservoir_mem (ctbl_mem (prod_mem hκm hEm)) hκm
    (hasInjectionIn_of_subset s.base.reservoir_mem fun p hp ↦ ?_) hctbl_size
  obtain ⟨hm, hs, hf, hc⟩ :=
    (mem_cntPartialFunsIn s.base.sys.coords (entries_mem true)).mp (ZFSet.mem_sep.mp hp).1
  have hp_cnt : IsCountableIn s.middle.carrier p := by
    obtain ⟨e, heM, he_inj⟩ := hc
    have hdm : dom p ∈ s.middle.carrier := dom_mem hm
    have hrm : ran p ∈ s.middle.carrier := ran_mem hm
    let g := ZFSet.pairSep (fun z w ↦ ∃ k ∈ dom p, ∃ v ∈ ran p, z = ZFSet.pair k v ∧
      ZFSet.pair k w ∈ e) p ZFSet.omega.{u}
    have hgM : g ∈ s.middle.carrier := pairSep_mem (by zfdef) hm omega_mem
    refine ⟨g, hgM, ⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, ?_⟩
    · obtain ⟨k, v, rfl⟩ := hf.1 z hz
      have hk : k ∈ dom p := mem_dom.mpr ⟨v, hz⟩
      have hvr : v ∈ ran p := mem_ran.mpr ⟨k, hz⟩
      obtain ⟨w, hw, hu⟩ := he_inj.1.2 k hk
      exact ⟨w, Filling.pair_mem_pairSep.mpr ⟨hz,
        (ZFSet.pair_mem_prod.mp (he_inj.1.1 hw)).2, k, hk, v, hvr, rfl, hw⟩,
        fun w' hw' ↦ by
          obtain ⟨k', _, v', _, heq, hkw⟩ := (Filling.pair_mem_pairSep.mp hw').2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
          exact hu w' hkw⟩
    · intro z₁ hz₁ z₂ hz₂ w hw h₁ h₂
      obtain ⟨k₁, hk₁, v₁, _, rfl, hkw₁⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨k₂, hk₂, v₂, _, rfl, hkw₂⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      have hkeq := he_inj.2 k₁ hk₁ k₂ hk₂ w hw hkw₁ hkw₂
      subst hkeq
      rw [hf.2 k₁ v₁ v₂ hz₁ hz₂]
  refine (mem_ctbl (prod_mem hκm hEm)).mpr ⟨hm, ?_, hp_cnt⟩
  intro z hz
  obtain ⟨k, hk, e, he, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨s.length ▸ hk, he⟩

/-- Existence of a cofinal `WideCalendar` on `requestsWide s.middle.carrier`
over `s.base.reservoir` when `2^ℵ₁ = ℵ₂` holds in the ground model. -/
theorem calendar (h : HasInjectionIn s.ground.carrier
    (powersetIn s.ground.carrier (aleph1In s.ground.carrier)) (aleph2In s.ground.carrier)) :
    ∃ b, WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) b :=
  wide_requests_calendar s.prepared.ch (s.small h) s.base.reservoir_mem s.reservoir_size

/-- Construct a `WideSource` from any ground model satisfying `Setup`. -/
theorem exists_of_setup (M₀ : CTM.{u}) {X : ZFSet.{u}} (hsetup : Setup M₀.carrier X) :
    ∃ s : WideSource.{u}, s.ground = M₀ ∧ s.X = X := by
  obtain ⟨G, hG, -⟩ := exists_generic M₀ (prep (aleph2In_mem (M := M₀.carrier)) true)
    (prep (aleph2In_mem (M := M₀.carrier)) true).one_mem_P
  exact ⟨⟨M₀, X, hsetup, G, hG⟩, rfl, rfl⟩

/-- Construct a `WideSource` with `2^ℵ₁ = ℵ₂` from the constructible universe. -/
theorem graphs :
    ∃ s : WideSource.{u}, HasInjectionIn s.middle.carrier
      (powersetIn s.middle.carrier (aleph1In s.middle.carrier)) (aleph2In s.middle.carrier) := by
  obtain ⟨M, -, h, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨X, hx⟩ := exists_setup hd
  let P := prep (aleph2In_mem (M := M.carrier)) true
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let s : WideSource.{u} := ⟨M, X, hx, G, hG⟩
  exact ⟨s, s.small (h _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)⟩

end WideSource

end TopologyByExample.Forcing.CaptureWideModels
