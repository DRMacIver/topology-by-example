/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
public import TopologyByExample.OpenProblems.Resolved.TightModel.BoundsAt
import TopologyByExample.OpenProblems.Resolved.TightModel.Widths

/-!
# Bounding families of small sets without full GCH

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


namespace Sized

/-- All subsets of an ℵ₁-sized set. -/
theorem power (h : Sized V 1 X) (hb : PowBound V) : Sized V 2 (powersetIn V X) :=
  ⟨powersetIn_mem h.mem, hasInjectionIn_trans (powersetIn_mem h.mem)
    (powersetIn_mem aleph1In_mem) aleph2In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn h.mem aleph1In_mem h.inj) hb⟩

/-- Arrays of length ω₁. -/
theorem arrays (h : Sized V 2 X) (hb : PowBound V) :
    Sized V 2 (funsIn V (aleph1In V) X) :=
  ⟨funsIn_mem aleph1In_mem h.mem, hasInjectionIn_trans (funsIn_mem aleph1In_mem h.mem)
    (funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain aleph1In_mem h.mem aleph2In_mem h.inj)
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hb)⟩

/-- Countable arrays. -/
theorem sequences (h : Sized V 2 X) (hb : PowBound V) :
    Sized V 2 (funsIn V ZFSet.omega X) :=
  ⟨funsIn_mem omega_mem h.mem, hasInjectionIn_trans (funsIn_mem omega_mem h.mem)
    (funsIn_mem omega_mem aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain omega_mem h.mem aleph2In_mem h.inj)
    (hasInjectionIn_funsIn_omega_aleph2_of_pow1To2 hb)⟩

/-- A set of cardinality at most ℵ₂ has at most ℵ₂ subsets of size at most ℵ₁. -/
theorem parts (h : Sized V 2 X) (hb : PowBound V) : Sized V 2 (pieces V X) := by
  let A := pieces V X \ {∅}
  have ha : A ∈ V := sdiff_mem (pieces_mem h.mem) (singleton_mem (empty_mem _))
  have hh : Sized V 2 A := by
    refine (h.arrays hb).code ha (R := fun a f ↦ a = ran f)
      LevelSelection.Chart.def_range ?_ (fun _ _ _ _ _ _ hx hy ↦ hx.trans hy.symm)
    intro a haa
    obtain ⟨hap, hn⟩ := ZFSet.mem_sdiff.mp haa
    obtain ⟨h₀, hi⟩ := ZFSet.mem_sep.mp hap
    obtain ⟨ham, hs⟩ := (mem_powersetIn h.mem).mp h₀
    obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty a).resolve_left (ZFSet.notMem_singleton.mp hn)
    obtain ⟨f, hf, hfn, hv⟩ := hasSurjectionIn_of_hasInjectionIn ham aleph1In_mem hx hi
    refine ⟨f, (mem_funsIn aleph1In_mem h.mem).mpr ⟨hf, ?_, hfn.2⟩,
      ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
    · intro z hz
      obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hs hy⟩
    · obtain ⟨i, _, hi⟩ := hv _ hx
      exact mem_ran.mpr ⟨_, hi⟩
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hfn.1 hi)).2
  refine (hh.union (tag 2 (empty_mem V))).sub (pieces_mem h.mem) fun a ha ↦ ?_
  by_cases he : a ∈ ({∅} : ZFSet.{u})
  · exact ZFSet.mem_union.mpr (.inr he)
  exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sdiff.mpr ⟨ha, he⟩))

/-- The set of countable subsets satisfies the same bound. -/
theorem countable (h : Sized V 2 X) (hb : PowBound V) : Sized V 2 (cntSubsetsIn V X) := by
  refine (h.parts hb).sub (cntSubsetsIn_mem h.mem) fun a ha ↦ ?_
  obtain ⟨hm, hs, hc⟩ := (mem_cntSubsetsIn h.mem).mp ha
  exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn h.mem).mpr ⟨hm, hs⟩,
    hasInjectionIn_trans hm omega_mem aleph1In_mem hc
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))⟩

end Sized

end TopologyByExample.Forcing.TightIteration
