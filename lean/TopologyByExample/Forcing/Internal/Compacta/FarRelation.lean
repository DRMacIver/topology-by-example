/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.Internal.Compacta.BadSequence
public import TopologyByExample.Forcing.Internal.Compacta.CompactNormal
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Coding disjoint closures as a far relation

The far relation attached to a sequence is a set in the model. It satisfies the
separation axioms for a far relation in every compact Hausdorff space, and splits
all infinite sets of indices if the sequence has no convergent subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {X τ f A B : ZFSet.{u}}

/-- The closures of these two sets of terms are disjoint. -/
def TraceFar (X τ f A B : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, TraceAdherent τ f A x → ¬ TraceAdherent τ f B x

derive_zf TraceFar

theorem TraceFar.symm (h : TraceFar X τ f A B) : TraceFar X τ f B A :=
  fun x hx hb ha ↦ h x hx ha hb

namespace Space.Sequence

variable (d : S.Sequence)

/-- The relation on internal sets of indices. -/
def farRelation : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ A ∈ powersetIn M ZFSet.omega, ∃ B ∈ powersetIn M ZFSet.omega,
    z = ZFSet.pair A B ∧ TraceFar S.carrier S.opens d.graph A B)
    (ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega))

theorem farRelation_mem : d.farRelation ∈ M := by unfold farRelation; in_model

theorem of_mem_farRelation (h : ZFSet.pair A B ∈ d.farRelation) :
    TraceFar S.carrier S.opens d.graph A B := by
  obtain ⟨-, A', -, B', -, he, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

theorem mem_farRelation (ha : A ∈ powersetIn M ZFSet.omega) (hb : B ∈ powersetIn M ZFSet.omega)
    (h : TraceFar S.carrier S.opens d.graph A B) : ZFSet.pair A B ∈ d.farRelation :=
  ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, A, ha, B, hb, rfl, h⟩

/-- The separation clause of the far relation comes from normality. -/
private theorem far_partition (hn : Normal M S.carrier S.opens)
    (ha : A ∈ powersetIn M ZFSet.omega) (hb : B ∈ powersetIn M ZFSet.omega)
    (h : TraceFar S.carrier S.opens d.graph A B) :
    ∃ C ∈ powersetIn M ZFSet.omega, ZFSet.pair A C ∈ d.farRelation ∧
      ∃ D ∈ powersetIn M ZFSet.omega, (∀ n ∈ ZFSet.omega, n ∈ D ↔ n ∉ C) ∧
        ZFSet.pair D B ∈ d.farRelation := by
  have hA := trans (powersetIn_mem omega_mem) ha
  have hB := trans (powersetIn_mem omega_mem) hb
  obtain ⟨U, hu, V, hv, su, sv, hd⟩ := hn _ (d.traceClosure hA).mem_power
    _ (d.traceClosure hB).mem_power (d.traceClosure_closed hA) (d.traceClosure_closed hB)
      fun x hx hy ↦ h x ((d.mem_traceClosure hA).mp hx).1
        ((d.mem_traceClosure hA).mp hx).2 ((d.mem_traceClosure hB).mp hy).2
  have ht := d.trace_mem (trans S.opens_mem hu)
  have hs : ZFSet.omega \ d.trace U ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨by in_model, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
  refine ⟨_, hs, d.mem_farRelation ha hs ?_, _, ht, fun n hn ↦ ?_, d.mem_farRelation ht hb ?_⟩
  · intro x hx hxA hxC
    obtain ⟨n, hn, hnu⟩ := hxC U hu (su ((d.mem_traceClosure hA).mpr ⟨hx, hxA⟩))
    obtain ⟨hn, hnt⟩ := ZFSet.mem_sdiff.mp hn
    exact hnt (d.mem_trace.mpr ⟨hn, hnu⟩)
  · rw [ZFSet.mem_sdiff, and_iff_right hn, not_not]
  · intro x hx hxD hxB
    obtain ⟨n, hn, hnv⟩ := hxD V hv (sv ((d.mem_traceClosure hB).mpr ⟨hx, hxB⟩))
    exact hd _ (d.mem_trace.mp hn).2 hnv

theorem isFarOn (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens) :
    IsFarOn ZFSet.omega (powersetIn M ZFSet.omega) d.farRelation := by
  refine ⟨fun _ ha _ hb h ↦ d.mem_farRelation hb ha (d.of_mem_farRelation h).symm,
    fun A ha B _ h n hn hn' ↦ ?_, fun A ha A' _ B hb hs h ↦ ?_,
    fun A _ A' _ B hb C hc' he h h' ↦ ?_,
    fun _ ha _ hb h ↦ d.far_partition (hc.normal hh) ha hb (d.of_mem_farRelation h)⟩
  · exact d.of_mem_farRelation h _ (apply_mem_codomain d.func
      (((mem_powersetIn omega_mem).mp ha).2 hn)) (.of_mem hn) (.of_mem hn')
  · exact d.mem_farRelation ha hb fun x hx he ↦ d.of_mem_farRelation h x hx (he.mono hs)
  · subst C
    refine d.mem_farRelation hc' hb fun x hx he ↦ ?_
    exact (he.union S.topology).elim (d.of_mem_farRelation h x hx)
      (d.of_mem_farRelation h' x hx)

/-- Failure of subsequential convergence gives a splitting far relation. -/
theorem isSplittingFarOn (hc : Compact M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) (hn : ¬ d.HasConvergentSubsequence) :
    IsSplittingFarOn ZFSet.omega (powersetIn M ZFSet.omega) d.farRelation := by
  have hbad : BadSequence M S.carrier S.opens d.graph :=
    ⟨S.carrier_mem, S.opens_mem, S.topology, hc, hh, d.mem_funs,
      fun A ha hi x hx he ↦ hn ⟨A, ha, hi, x, hx, he⟩⟩
  intro b hb hi
  obtain ⟨A, ha, B, hb, sa, sb, hi, hj, -, h⟩ :=
    hbad.split_closed hb ⟨((mem_powersetIn omega_mem).mp hb).2, hi⟩
  refine ⟨A, ha, B, hb, d.mem_farRelation ha hb h, fun k hk ↦ ?_, fun k hk ↦ ?_⟩
  · obtain ⟨n, hn, hkn⟩ := hi.2 k hk
    exact ⟨n, sa hn, hkn, hn⟩
  · obtain ⟨n, hn, hkn⟩ := hj.2 k hk
    exact ⟨n, sb hn, hkn, hn⟩

end Space.Sequence

end TopologyByExample.Forcing.Internal
