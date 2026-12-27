/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Interpret
public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Factor

/-!
# Countable support of prefix tests via the quotient

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η l v α β δ d e U : ZFSet.{u}}

open CaptureLocate CaptureRecurrence
open CaptureIteration CaptureIteration.Plan CaptureWide

variable {wide : Bool} {C : Plan M.carrier wide} {I : C.Iter f i} {K : C.Iter f δ}

/-- Restriction to any cut containing the support preserves the
forcing of every column of the event. -/
def Depends (K : C.Iter f δ) (T E U : ZFSet.{u}) :=
  ∀ j ∈ δ, U ⊆ j → ∀ p ∈ K.poset.P, ∀ t ∈ T, CaptureEvents.Forces K.poset E p t →
    CaptureEvents.Forces K.poset E (restrict p j) t

/-- Definability of the support condition. -/
theorem depends_def (K : C.Iter f δ) (ht : T ∈ M.carrier) :
    Definable2 M.carrier (Depends K T) := by
  have hδ := K.mem
  have hp := K.poset.P_mem
  unfold Depends
  zfdef [def_forces K.poset]

/-- Equivalent form expressed through pairs of generics with matching
projections. -/
theorem depends_iff (ht : T ∈ M.carrier) (he : Code K.poset T E) :
    Depends K T E U ↔ ∀ j ∈ δ, U ⊆ j → ∀ G H, IsGeneric K.poset G → IsGeneric K.poset H →
      C.project j G = C.project j H → ∀ t ∈ T, Happens E G t ↔ Happens E H t := by
  constructor
  · intro h j hj hs G H hg hh h₀ t ht'
    have hsub := K.ord.isTransitive _ hj
    have hv {G H} (hg : IsGeneric K.poset G) (hh : IsGeneric K.poset H)
        (h₀ : C.project j G = C.project j H) (ha : Happens E G t) : Happens E H t := by
      obtain ⟨p, hp, ha⟩ := ha
      have hp' := K.cut_mem_project (K.stage _ hj) hsub hg hp
      rw [h₀] at hp'
      exact (h _ hj hs _ (hg.subset hp) _ ht' (he.forces ha)).truth he.mem (trans ht ht') hh hp'.2
    exact ⟨hv hg hh h₀, hv hh hg h₀.symm⟩
  intro h j hj hs p hp t ht' hf
  refine (CaptureEvents.forces_iff he (trans ht ht')).mpr ?_
  intro G hg hp'
  let I := K.stage _ hj
  have hsub := K.ord.isTransitive _ hj
  have hG := K.project_generic I hsub hg
  have hv := K.mem_iff.mp hp
  have hq : p ∈ (K.quotient I hG).P := (K.mem_quotient I hG).mpr
    ⟨hv, I.mem_iff.mpr (hv.cut I.mem), hp'⟩
  obtain ⟨H, hH, hpH⟩ := exists_generic (M.extend _ hG) _ hq
  have hh := K.from_quotient I hsub hG hH
  exact (h j hj hs H G hh hg (K.project_from_quotient I hsub hG hH) t ht').mp
    (hf.truth he.mem (trans ht ht') hh hpH)

/-- A common countable support for all the columns. -/
def Bounded (K : C.Iter f δ) (T E : ZFSet.{u}) :=
  ∃ U ∈ M.carrier, U ⊆ δ ∧ IsCountableIn M.carrier U ∧ Depends K T E U

/-- Countably many events with countable supports have one common
countable support. -/
theorem common_support (ht : T ∈ M.carrier) (hd : D ∈ M.carrier)
    (hc : IsCountableIn M.carrier D) (h : ∀ E ∈ D, Bounded K T E) :
    ∃ U ∈ M.carrier, U ⊆ δ ∧ IsCountableIn M.carrier U ∧ ∀ E ∈ D, Depends K T E U := by
  obtain ⟨U, hu, hs, hc, hr⟩ := witness_union hd hc K.mem (depends_def K ht) h
  refine ⟨U, hu, hs, hc, fun E he ↦ ?_⟩
  obtain ⟨_, -, hsub, hd⟩ := hr E he
  exact fun _ hj h ↦ hd _ hj fun _ hk ↦ h (hsub hk)

end TopologyByExample.Forcing.CaptureProjection
