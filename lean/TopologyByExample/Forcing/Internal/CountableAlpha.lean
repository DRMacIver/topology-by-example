/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.BoundedTests
public import TopologyByExample.Forcing.Preservation.Choice
public import TopologyByExample.Forcing.Internal.Subspace
public import TopologyByExample.Forcing.Logic.CountableUnions
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Testing the α-properties on countable subspaces

Keep all the rows and the distinguished point. Restriction to this
subspace changes neither the convergence tests nor the possible
amalgams. Its countability uses just the countable union principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Countable unions can be added as a hypothesis on their own. -/
theorem CountableUnionsIn.exists_sentence_zf : HasSentenceZF.{u} (fun M _ ↦ CountableUnionsIn M) :=
  CountableUnionsIn.statement.hasSentence

namespace Internal

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] {S : Space M}
  {D x s : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem Space.Part.convergingSet_iff (Y : S.Part) (hx : x ∈ Y.val) (hd : D ⊆ Y.val) :
    ConvergingSet M Y.traces x D ↔ ConvergingSet M S.opens x D := by
  have he (U : ZFSet.{u}) : D \ (U ∩ Y.val) = D \ U := by
    ext z
    exact ZFSet.mem_sdiff.trans ((and_congr_right fun hz ↦ not_congr
      (ZFSet.mem_inter.trans (and_iff_left (hd hz)))).trans ZFSet.mem_sdiff.symm)
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun h U hu hxU ↦ ?_,
    fun h V hv hxV ↦ ?_⟩
  · rw [← he U]
    exact h _ (Y.trace_open hu) (ZFSet.mem_inter.mpr ⟨hxU, hx⟩)
  · obtain ⟨U, hu, rfl⟩ := Y.mem_traces.mp hv
    rw [he U]
    exact h _ hu (ZFSet.mem_inter.mp hxV).1

/-- Amalgams must lie in the union of the input sets. This makes the
property hereditary without an extra intersection argument. -/
theorem Amalgamates.subspace (h : Amalgamates M R S.carrier S.opens) (Y : S.Part) :
    Amalgamates M R Y.val Y.traces := by
  intro x hx s hs hc
  obtain ⟨hm, hu⟩ := (mem_funsIn omega_mem (powersetIn_mem Y.mem)).mp hs
  have sub (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :=
    ((mem_powersetIn Y.mem).mp (apply_mem_codomain hu hn)).2
  have hs' : s ∈ funsIn M ZFSet.omega (powersetIn M S.carrier) := by
    refine (mem_funsIn omega_mem (powersetIn_mem S.carrier_mem)).mpr
      ⟨hm, isFunc_mono hu (fun D hd ↦ ?_)⟩
    obtain ⟨hd, hs⟩ := (mem_powersetIn Y.mem).mp hd
    exact (mem_powersetIn S.carrier_mem).mpr ⟨hd, fun _ h ↦ Y.subset (hs h)⟩
  obtain ⟨A, ha, hg, hp, hr⟩ := h x (Y.subset hx) s hs'
    fun _ hn ↦ (Y.convergingSet_iff hx (sub _ hn)).mp (hc _ hn)
  have hA : A ⊆ Y.val := by
    intro y hy
    obtain ⟨n, hn, h⟩ := hg y hy
    exact sub n hn h
  exact ⟨A, (mem_powersetIn Y.mem).mpr ⟨trans (powersetIn_mem S.carrier_mem) ha, hA⟩,
    hg, (Y.convergingSet_iff hx hA).mpr hp, hr⟩

theorem Amalgamates.of_countable (cc : CountableUnionsIn M)
    (h : ∀ Y : S.Part, Y.Countable → Amalgamates M R Y.val Y.traces) :
    Amalgamates M R S.carrier S.opens := by
  intro x hx s hs hc
  have ht := S.carrier_mem
  obtain ⟨hm, hu⟩ := (mem_funsIn omega_mem (powersetIn_mem ht)).mp hs
  have he {D : ZFSet.{u}} : D ∈ ran s ↔ ∃ n ∈ ZFSet.omega, D = apply s n := by
    rw [mem_ran_iff (isFunction_of_isFunc hu), dom_eq_of_isFunc hu]
  have hb := sUnion_mem (ran_mem hm)
  let Y : S.Part := ⟨insert x (ZFSet.sUnion (ran s)), insert_mem (trans ht hx) hb, by
    intro y hy
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    · exact hx
    obtain ⟨D, hd, hy⟩ := ZFSet.mem_sUnion.mp hy
    exact ((mem_powersetIn ht).mp (ran_subset_of_isFunc hu hd)).2 hy⟩
  have hy : Y.Countable := by
    refine isCountableIn_insert (trans ht hx) hb
      (cc _ (ran_mem hm) (isCountableIn_ran_of_isFunc_omega hm hu) ?_)
    intro D hd
    obtain ⟨n, hn, rfl⟩ := he.mp hd
    exact (hc n hn).1
  have hxY : x ∈ Y.val := ZFSet.mem_insert _ _
  have sub {D : ZFSet.{u}} (hd : D ∈ ran s) : D ⊆ Y.val :=
    fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨_, hd, h⟩))
  have hs' : s ∈ funsIn M ZFSet.omega (powersetIn M Y.val) := by
    have hg := (isFunction_of_isFunc hu).isFunc_dom_ran
    rw [dom_eq_of_isFunc hu] at hg
    exact (mem_funsIn omega_mem (powersetIn_mem Y.mem)).mpr ⟨hm, isFunc_mono hg
      fun _ hd ↦ (mem_powersetIn Y.mem).mpr ⟨trans (ran_mem hm) hd, sub hd⟩⟩
  obtain ⟨A, ha, hg, hp, hr⟩ := h Y hy _ hxY s hs' fun n hn ↦
    (Y.convergingSet_iff hxY (sub (he.mpr ⟨n, hn, rfl⟩))).mpr (hc n hn)
  obtain ⟨ha, hA⟩ := (mem_powersetIn Y.mem).mp ha
  exact ⟨A, (mem_powersetIn ht).mpr ⟨ha, fun _ h ↦ Y.subset (hA h)⟩,
    hg, (Y.convergingSet_iff hxY hA).mp hp, hr⟩

/-- To test Al it suffices to test countable spaces. -/
theorem Al.of_tests (cc : CountableUnionsIn M) (hp : Al.law.Tests M ZFSet.omega) : Al M := by
  refine ForSpaces.iff_forall.mpr fun S h₂ ↦ ?_
  refine Amalgamates.of_countable cc fun Y hy ↦ ?_
  exact hp _ Y.mem _ Y.traces_mem Y.traces_topology hy
    (Amalgamates.subspace h₂ Y)

theorem Al.descend {e : Agreement M N} (cc : CountableUnionsIn M)
    (h : e.Protects ZFSet.omega) (hp : Al N) : Al M :=
  Al.of_tests cc ((Al.law.tests_iff h).mp (Al.law.tests hp))

theorem Al.agrees {e : Agreement M N} (cc : CountableUnionsIn N)
    (h : e.Protects ZFSet.omega) : Al N ↔ Al M :=
  Al.law.compare h rfl (Al.of_tests (e.countableUnions cc)) (Al.of_tests cc)

end Internal

end TopologyByExample.Forcing
