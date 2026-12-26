/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.RealRead

/-!
# An internal enumeration of a small set of reals

A nonempty internal set of Baire functions admitting an internal injection
into K admits a surjection from K. Turn this surjection into a family by
reading the graph of each function on the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K d U i g : ZFSet.{u}} {x : ℕ → ℕ}

/-- Graph entries of the family whose ith function is given by U. -/
def Flat (K d U z k : ZFSet.{u}) : Prop :=
  ∃ i ∈ K, ∃ n ∈ omega, ∃ g ∈ d, z = pair i n ∧ pair i g ∈ U ∧ pair n k ∈ g

theorem flat_definable (hK : K ∈ N) (hd : d ∈ N) (hU : U ∈ N) :
    Definable2 N (Flat K d U) := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hw : omega ∈ N := TransitiveModel.omega_mem
  exact (Delta0Pred.bex_const ht hK (Delta0Pred.bex_const ht hw
    (Delta0Pred.bex_const ht hd ((Delta0Pred.isPair ht hn 2 1 3).and
      ((Delta0Pred.pair_mem_const ht hn hU 2 0).and
        (Delta0Pred.pair_mem ht hn 1 4 0)))))).toDefinable

/-- The graph on K × ω obtained from the function U. -/
def flatten (K d U : ZFSet.{u}) := pairSep (Flat K d U) (prod K omega) omega

theorem reads_flatten (hf : IsFunc K d U) (hg : pair i g ∈ U) (hr : ReadsReal g x) :
    Reads (flatten K d U) i x := by
  obtain ⟨hi, hgd⟩ := pair_mem_prod.mp (hf.1 hg)
  intro n k
  rw [entry, flatten, mem_pairSep, ← hr]
  constructor
  · rintro ⟨z, _, y, _, he, j, _, m, _, f, _, he', hj, hm⟩
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he'
    obtain rfl := (hf.2 i hi).unique hg hj
    exact hm
  · intro he
    exact ⟨_, pair_mem_prod.mpr ⟨hi, zfNat_mem_omega _⟩, _, zfNat_mem_omega _, rfl, i, hi,
      _, zfNat_mem_omega _, g, hgd, rfl, hg, he⟩

/-- Every nonempty small internal set of Baire reals has an internal enumeration. -/
theorem enumeration (hK : K ∈ N) (hd : d ∈ N) (hne : ∃ g, g ∈ d)
    (hinj : HasInjectionIn N d K) (hs : d ⊆ omegaFunsIn N) :
    ∃ T, Family N K T ∧ ∀ g ∈ d, ∀ x, ReadsReal g x → ∃ i ∈ K, Reads T i x := by
  obtain ⟨g, hg⟩ := hne
  obtain ⟨U, hU, hf, hon⟩ := hasSurjectionIn_of_hasInjectionIn hd hK hg hinj
  have hT : flatten K d U ∈ N :=
    TransitiveModel.pairSep_mem (flat_definable hK hd hU)
      (TransitiveModel.prod_mem hK TransitiveModel.omega_mem) TransitiveModel.omega_mem
  refine ⟨_, family_of_reads hT ?_ ?_, ?_⟩
  · intro a ha
    obtain ⟨z, hz, k, hk, rfl, _⟩ := mem_pairSep.mp ha
    exact pair_mem_prod.mpr ⟨hz, hk⟩
  · intro i hi
    obtain ⟨f, hif, _⟩ := hf.2 i hi
    have hfd := (pair_mem_prod.mp (hf.1 hif)).2
    obtain ⟨x, _, hx⟩ := readsReal_inside (hs hfd)
    exact ⟨x, reads_flatten hf hif hx⟩
  · intro f hfd x hx
    obtain ⟨i, hi, hif⟩ := hon f hfd
    exact ⟨i, hi, reads_flatten hf hif hx⟩

end TopologyByExample.Forcing.Reflection
