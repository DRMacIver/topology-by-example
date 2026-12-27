/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Limits
public import TopologyByExample.Forcing.Capture.Frame.Base.Recursion
public import TopologyByExample.Forcing.Capture.Frame.Base.Tasks

/-!
# Constructing a measurable ultrafilter

The binary decisions and any further dense tasks can be imposed together.
All filter members are positive. In particular, a set of letters whose
complement is negligible automatically belongs to the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y Y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}
variable {C g b U e d J I : ZFSet.{u}} [TransitiveModel V]

/-- An internal ultrafilter with measurable limits, respecting the initial
requests and the positivity requirement. -/
structure Guide (V : Set ZFSet.{u}) [TransitiveModel V] (S B : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) (U : ZFSet.{u}) :
    Prop where
  /-- The filter belongs to the model. -/
  mem : U ∈ V
  /-- It is a nonprincipal ultrafilter on ω. -/
  ultra : Narrow.IsUltra V U
  /-- Ultrafilter limits are measurable. -/
  limits : Measurable S B U
  /-- Each filter member is positive. -/
  positive : ∀ A ∈ U, P (fun l ↦ l ∈ A)
  /-- Each initial request is in the filter. -/
  initial : ∀ u ∈ S, Large U (Γ u)

/-- The task of deciding a test on a prescribed domain. -/
def decision (S B Y i g : ZFSet.{u}) : Prop :=
  ∃ d ∈ B, ∃ e ∈ B, i = ZFSet.pair d e ∧ Answers S B d e g Y

/-- These tasks can be scheduled in ℵ₁ steps. -/
theorem decision_tasksOn (F : Frame V S X B) (hs : Stored V S B) (hY : Y ∈ V) :
    Tasks V (ZFSet.prod B B) (decision S B Y) := by
  have hB := hs.tests
  have hS := hs.domain
  refine ⟨prod_mem hB hB, ⟨_, ZFSet.pair_mem_prod.mpr ⟨F.empty_test, F.empty_test⟩⟩,
    hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hB hB hs.size hs.size, ?_⟩
  unfold decision Answers Requires row
  zfdef

/-- Schedule decisions on the natural numbers. -/
theorem decision_tasks (F : Frame V S X B) (hs : Stored V S B) :
    Tasks V (ZFSet.prod B B) (decision S B ZFSet.omega) :=
  decision_tasksOn F hs omega_mem

/-- A chain meeting the decision tasks handles all tests on each finite arity. -/
theorem deciding_of_meets (F : Frame V S X B) (hP : Positive S B P Y)
    (hm : Meets S B P C (ZFSet.prod B B) (decision S B Y) Y) : Deciding F C Y := by
  intro e he m
  have hd := (F.arity_test m).test
  obtain ⟨b, hb, d', -, e', -, heq, hh⟩ := hm _ (ZFSet.pair_mem_prod.mpr ⟨hd, he⟩) (by
    intro g _ hg
    obtain ⟨b, hb, h, hbg, hh⟩ := answers_dense F hP he m (d := ZFSet.sep (F.Arity m) S)
      (fun _ he ↦ ZFSet.mem_sep.mp he) hg
    exact ⟨_, hb, h, hbg, _, hd, _, he, rfl, hh⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨b, hb, hh⟩

/-- Decide all tests and meet additional dense tasks, retaining the initial scheme. -/
theorem deciding_chain (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (hΓ : Scheme S B P Γ) (hΔ : Tasks V J Δ) :
    ∃ C ∈ V, Chain S B P C Y ∧ Deciding F C Y ∧ (∀ u ∈ S, Along S C (Γ u) Y) ∧
      Meets S B P C J Δ Y := by
  have hd := decision_tasksOn F hs (trans hs.tests hP.letters)
  have ht := hd.combine hΔ
  obtain ⟨C, hc, hchain, hinit, hh⟩ := recursion F hs hP hi hΓ ht.mem ht.size ht.defn
  obtain ⟨hd', hmore⟩ := hd.split hΔ hh
  obtain ⟨g, hg⟩ := hchain.exists_mem
  exact ⟨C, hc, hchain, deciding_of_meets F hP hd', fun u hu ↦ ⟨g, hg, hinit g hg u hu⟩, hmore⟩

/-- Build the ultrafilter while allowing arbitrary additional tasks. -/
theorem guide (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P)
    (hi : Presents V P I) (hΓ : Scheme S B P Γ) (he : Escapes S Γ) (hΔ : Tasks V J Δ) :
    ∃ U, Guide V S B P Γ U ∧ ∀ j ∈ J, Dense S B P (Δ j) →
      ∃ g ∈ B, Δ j g ∧ ∀ u ∈ S, Large U (row g u) := by
  obtain ⟨C, hc, hchain, hdec, hi', hmore⟩ := deciding_chain F hs hP hi hΓ hΔ
  have hlarge := fun {R} ↦ (Chain.large_iff (R := R) hs.domain hc omega_mem).mpr
  have he' (n) (hn : n ∈ ZFSet.omega) : Along S C fun l ↦ n ∈ l := by
    obtain ⟨u, hu, hr⟩ := he n hn
    exact (hi' u hu).mono hr
  have hU := hchain.ultra hP he' (Chain.dichotomy hs hdec)
  refine ⟨_, ⟨Chain.generated_mem hs.domain hc omega_mem, hU, Chain.measurable hs hc hdec hchain hP,
    fun _ ha ↦ hchain.positive hP (Chain.mem_generated.mp ha).2, fun u hu ↦
      hlarge (hi' u hu)⟩, ?_⟩
  intro j hj hdense
  obtain ⟨g, hg, hh⟩ := hmore j hj hdense
  exact ⟨g, hchain.sub hg, hh, fun u hu ↦ hlarge ⟨g, hg, u, hu, fun _ _ ↦ id⟩⟩

end Trace

end TopologyByExample.Forcing.Capture
