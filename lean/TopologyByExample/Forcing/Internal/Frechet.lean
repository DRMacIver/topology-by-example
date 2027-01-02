/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.CountableCovers
public import TopologyByExample.Forcing.Internal.Separation
public import TopologyByExample.Forcing.Definability.RealChoice

/-!
# First countability and selection in ZF

To reach an adherent point by a sequence, only countable choice on the given
subset is used. Countable tightness supplies a well-orderable subset, so in
first countable spaces it is equivalent in ZF to the Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- All adherent points of all internal subsets are limits of internal sequences. -/
def FrechetUrysohn (M : Set ZFSet.{u}) [TransitiveZF M] (X τ : ZFSet.{u}) : Prop :=
  ∀ A ∈ powersetIn M X, ∀ x ∈ X, Adherent τ A x →
    ∃ f ∈ funsIn M ZFSet.omega A, ConvergesAlong τ f ZFSet.omega x

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M} {X τ A x : ZFSet.{u}}

theorem FrechetUrysohn.sequential (h : FrechetUrysohn M S.carrier S.opens) :
    Sequential M S.carrier S.opens := by
  intro A ha hc
  have hm := ((mem_powersetIn S.carrier_mem).mp ha).1
  refine S.open_of_nhds (sdiff_mem S.carrier_mem hm) fun x hx ↦ ?_
  obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
  have hn' : ¬ Adherent S.opens A x := by
    intro had
    obtain ⟨f, hf, h'⟩ := h A ha x hx had
    exact hn (hc f hf x hx h')
  unfold Adherent at hn'
  push Not at hn'
  obtain ⟨U, hu, hxU, hd⟩ := hn'
  exact ⟨_, hu, hxU, fun _ hy ↦ ZFSet.mem_sdiff.mpr
    ⟨S.topology.subset hu hy, fun h ↦ hd _ h hy⟩⟩

theorem FrechetUrysohn.countablyTight (h : FrechetUrysohn M X τ) (hX : X ∈ M) :
    CountablyTight M X τ := by
  intro A ha x hx had
  obtain ⟨f, hf, ht⟩ := h A ha x hx had
  have hm := ((mem_powersetIn hX).mp ha).1
  obtain ⟨hfm, hff⟩ := (mem_funsIn omega_mem hm).mp hf
  let g : Map M ZFSet.omega A := ⟨f, hfm, hff⟩
  refine ⟨_, (mem_powersetIn hm).mpr ⟨g.ran_mem, g.ran_subset⟩,
    g.countable_ran omega_mem isCountableIn_omega, fun U hu hxu ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := ht U hu hxu
  exact ⟨_, g.mem_ran.mpr ⟨_, ZFSet.omega_succ hn, rfl⟩,
    hn' _ (ZFSet.omega_succ hn) (ZFSet.mem_insert _ _)⟩

/-- The local choice hypothesis is about the subset from which points are picked. -/
theorem FirstCountable.sequence (h : FirstCountable M S.carrier S.opens)
    (ha : A ∈ M) (hx : x ∈ S.carrier) (had : Adherent S.opens A x)
    (hc : ChoiceOn M ZFSet.omega A) :
    ∃ f ∈ funsIn M ZFSet.omega A, ConvergesAlong S.opens f ZFSet.omega x := by
  obtain ⟨B, hb, ⟨e, he, hi⟩, hn, hbase⟩ := h _ hx
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hb
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have pick : ∀ n ∈ ZFSet.omega, ∃ y ∈ A, ∀ U ∈ B, apply e U ∈ n → y ∈ U := by
    intro n hno
    have hf := finite_of_mem_finSubsetsIn hm (finite_initial hm he hi hno)
    obtain ⟨V, hv, hxv, ht⟩ := S.topology.finite_refine hx hf (P := fun U y ↦ y ∈ U)
      fun U hU ↦ ⟨U, hs (ZFSet.mem_sep.mp hU).1, hn U (ZFSet.mem_sep.mp hU).1,
        fun _ hy ↦ hy⟩
    obtain ⟨y, hy, hyV⟩ := had V hv hxv
    exact ⟨y, hy, fun U hU heu ↦ ht _ hyV U (ZFSet.mem_sep.mpr ⟨hU, heu⟩)⟩
  obtain ⟨f, hf, hfn, ht⟩ := hc.select hw ha (by in_model) pick
  refine ⟨_, (mem_funsIn hw ha).mpr ⟨hf, hfn⟩, fun U hu hxu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := hbase U hu hxu
  exact ⟨_, apply_mem_codomain hi.1 hv, fun n hn he ↦ hs (ht n hn V hv he)⟩

/-- In ZF the countable subset supplied by tightness already admits an enumeration. -/
theorem FirstCountable.frechet_iff (h : FirstCountable M S.carrier S.opens) :
    FrechetUrysohn M S.carrier S.opens ↔ CountablyTight M S.carrier S.opens := by
  refine ⟨fun hf ↦ hf.countablyTight S.carrier_mem, fun ht A ha x hx had ↦ ?_⟩
  obtain ⟨B, hb, hc, had'⟩ := ht A ha x hx had
  have ham := ((mem_powersetIn S.carrier_mem).mp ha).1
  obtain ⟨hm, hs⟩ := (mem_powersetIn ham).mp hb
  obtain ⟨f, hf, hconv⟩ := h.sequence (S := S) hm hx had'
    ((hc.wellOrderable hm).choiceOn omega_mem hm)
  obtain ⟨hf, hfn⟩ := (mem_funsIn omega_mem hm).mp hf
  exact ⟨_, (mem_funsIn omega_mem ham).mpr ⟨hf, isFunc_mono_right hfn hs⟩, hconv⟩

/-- Only countable choice for sets of reals is needed for small spaces. -/
theorem FirstCountable.frechet_of_small (h : FirstCountable M S.carrier S.opens)
    (hs : Small M S.carrier) (hc : RealChoiceIn M) : FrechetUrysohn M S.carrier S.opens := by
  intro A ha x hx had
  obtain ⟨hm, hsub⟩ := (mem_powersetIn S.carrier_mem).mp ha
  have hi := hasInjectionIn_trans hm S.carrier_mem (powersetIn_mem omega_mem)
    (hasInjectionIn_of_subset hm hsub) hs
  exact h.sequence (S := S) hm hx had (hc.choiceOn omega_mem isCountableIn_omega hm hi)

/-- Countable choice suffices for arbitrary first countable spaces. -/
theorem FirstCountable.frechet (h : FirstCountable M S.carrier S.opens)
    (hc : CountableChoiceIn M) : FrechetUrysohn M S.carrier S.opens := by
  intro A ha x hx had
  have hm := ((mem_powersetIn S.carrier_mem).mp ha).1
  exact h.sequence (S := S) hm hx had (hc _ omega_mem isCountableIn_omega _ hm)

end TopologyByExample.Forcing.Internal
