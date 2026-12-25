/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.RealRead

/-!
# The range of an internal family

Pair each index with the graph of its section. The resulting function is
in the model by bounded separation. Its range belongs to the model and
admits an internal injection back into the index set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

variable {N : Set ZFSet.{u}} {K T i g U : ZFSet.{u}} {x : ℕ → ℕ}

/-- A bounded test identifying the section graph among genuine functions. -/
def IsSection (T i g : ZFSet.{u}) : Prop :=
  ∀ n ∈ omega, ∀ k ∈ omega, pair n k ∈ g ↔ ∃ z ∈ dom T, z = pair i n ∧ pair z k ∈ T

theorem isSection_iff (h : Reads T i x) : IsSection T i g ↔ ReadsReal g x := by
  have he (n k : ℕ) : x n = k ↔
      ∃ z ∈ dom T, z = pair i (zfNat n) ∧ pair z (zfNat k) ∈ T := by
    rw [← h]
    exact ⟨fun hm => ⟨_, mem_dom.mpr ⟨_, hm⟩, rfl, hm⟩, by
      rintro ⟨z, _, rfl, hm⟩
      exact hm⟩
  constructor
  · intro hp n k
    exact (hp _ (zfNat_mem_omega n) _ (zfNat_mem_omega k)).trans (he n k).symm
  · intro hg n hn k hk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (hg n k).trans (he n k)

theorem surjection_ran {Y : ZFSet.{u}} (hf : IsFunc K Y U) : IsSurjection K (ran U) U := by
  have h := (isFunction_of_isFunc hf).isFunc_dom_ran
  rw [dom_eq_of_isFunc hf] at h
  refine ⟨h, fun y hy => ?_⟩
  obtain ⟨a, ha⟩ := mem_ran.mp hy
  exact ⟨a, (pair_mem_prod.mp (hf.1 ha)).1, ha⟩

variable [TransitiveModel N]

theorem isSection_definable (hT : T ∈ N) : Definable2 N (IsSection T) := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hw : omega ∈ N := TransitiveModel.omega_mem
  exact (Delta0Pred.ball_const ht hw (Delta0Pred.ball_const ht hw
    ((Delta0Pred.pair_mem ht hn 1 0 3).iff (Delta0Pred.bex_const ht (dom_mem hT)
      ((Delta0Pred.isPair ht hn 3 2 0).and
        (Delta0Pred.pair_mem_const ht hn hT 0 1)))))).toDefinable

theorem Family.range (h : Family N K T) (hK : K ∈ N) :
    ∃ d ∈ N, HasInjectionIn N d K ∧ d ⊆ omegaFunsIn N ∧
      ∀ i ∈ K, ∀ x, Reads T i x → ∃ g ∈ d, ReadsReal g x := by
  let U := pairSep (IsSection T) K (omegaFunsIn N)
  have hU : U ∈ N := TransitiveModel.pairSep_mem (isSection_definable h.1) hK omegaFunsIn_mem
  have hp {i g} : pair i g ∈ U ↔ i ∈ K ∧ g ∈ omegaFunsIn N ∧ IsSection T i g := by
    unfold U
    rw [mem_pairSep]
    constructor
    · rintro ⟨i', hi, g', hg, he, hh⟩
      obtain ⟨rfl, rfl⟩ := pair_inj.mp he
      exact ⟨hi, hg, hh⟩
    · exact fun hh => ⟨_, hh.1, _, hh.2.1, rfl, hh.2.2⟩
  have hs (i) (hi : i ∈ K) (x) (hx : Reads T i x) : pair i (sectionGraph T i) ∈ U :=
    hp.mpr ⟨hi, mem_omegaFunsIn.mpr ⟨sectionGraph_mem h.1 (TransitiveModel.trans hK hi),
      sectionGraph_func hx⟩, (isSection_iff hx).mpr hx.toReal⟩
  have hf : IsFunc K (omegaFunsIn N) U := by
    constructor
    · intro z hz
      obtain ⟨i, hi, g, hg, rfl, _⟩ := mem_pairSep.mp hz
      exact pair_mem_prod.mpr ⟨hi, hg⟩
    intro i hi
    obtain ⟨x, hx⟩ := h.reads hi
    refine ⟨_, hs i hi x hx, fun g hg => ?_⟩
    obtain ⟨_, hg', he⟩ := hp.mp hg
    exact ((isSection_iff hx).mp he).eq hx.toReal (mem_omegaFunsIn.mp hg').2
      (sectionGraph_func hx)
  have hd := ran_mem hU
  refine ⟨_, hd, hasInjectionIn_of_hasSurjectionIn hd hK ⟨U, hU, surjection_ran hf⟩, ?_, ?_⟩
  · intro g hg
    obtain ⟨i, hi⟩ := mem_ran.mp hg
    exact (hp.mp hi).2.1
  · exact fun i hi x hx => ⟨_, mem_ran.mpr ⟨i, hs i hi x hx⟩, hx.toReal⟩

end TopologyByExample.Forcing.Reflection
