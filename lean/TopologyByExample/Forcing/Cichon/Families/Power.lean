/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.DefinableInjection
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition

/-!
# Internal injections between Baire space and the powerset of ω

Subsets of ω can be recovered as zero sets of functions. Conversely each
function is coded by its graph together with a fixed pairing of naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem zero_set {a : ZFSet.{u}} (ha : a ∈ TransitiveModel.powersetIn N omega) :
    ∃ g ∈ omegaFunsIn N, ∀ n ∈ omega, n ∈ a ↔ pair n (zfNat 0) ∈ g := by
  have hw : omega ∈ N := TransitiveModel.omega_mem
  obtain ⟨haN, hs⟩ := (TransitiveModel.mem_powersetIn hw).mp ha
  let g := prod a {zfNat 0} ∪ prod (omega \ a) {zfNat 1}
  have hz (n : ℕ) := TransitiveModel.singleton_mem (TransitiveModel.trans hw (zfNat_mem_omega n))
  have hg : g ∈ N := TransitiveModel.union_mem (TransitiveModel.prod_mem haN (hz 0))
    (TransitiveModel.prod_mem (TransitiveModel.sdiff_mem hw haN) (hz 1))
  have he (n k : ZFSet.{u}) : pair n k ∈ g ↔
      (n ∈ a ∧ k = zfNat 0) ∨ ((n ∈ omega ∧ n ∉ a) ∧ k = zfNat 1) := by
    unfold g
    rw [mem_union, pair_mem_prod, pair_mem_prod, mem_sdiff, mem_singleton, mem_singleton]
  have hf : IsFunc omega omega g := by
    constructor
    · intro p hp
      rcases mem_union.mp hp with h | h
      · obtain ⟨n, hn, k, hk, rfl⟩ := mem_prod.mp h
        obtain rfl := mem_singleton.mp hk
        exact pair_mem_prod.mpr ⟨hs hn, zfNat_mem_omega _⟩
      · obtain ⟨n, hn, k, hk, rfl⟩ := mem_prod.mp h
        obtain rfl := mem_singleton.mp hk
        exact pair_mem_prod.mpr ⟨(mem_sdiff.mp hn).1, zfNat_mem_omega _⟩
    intro n hn
    by_cases h : n ∈ a
    · exact ⟨_, (he n _).mpr (Or.inl ⟨h, rfl⟩),
        fun k hk => ((he n k).mp hk).elim And.right fun e => (e.1.2 h).elim⟩
    · exact ⟨_, (he n _).mpr (Or.inr ⟨⟨hn, h⟩, rfl⟩),
        fun k hk => ((he n k).mp hk).elim (fun e => (h e.1).elim) And.right⟩
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hg, hf⟩, fun n _ => ?_⟩
  rw [he]
  exact ⟨fun h => Or.inl ⟨h, rfl⟩, fun h => h.elim And.left fun e =>
    (Nat.zero_ne_one (zfNat_injective e.2)).elim⟩

theorem power_to_baire : HasInjectionIn N (TransitiveModel.powersetIn N omega) (omegaFunsIn N) := by
  have hw : omega ∈ N := TransitiveModel.omega_mem
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hd : Definable2 N (fun a g => ∀ n ∈ omega, n ∈ a ↔ pair n (zfNat 0) ∈ g) :=
    ((Delta0Pred.ball_const ht hw ((Delta0Pred.mem hn 0 2).iff
      (Delta0Pred.pair_mem ht hn 0 1 3))).spec (ht hw (zfNat_mem_omega 0))).toDefinable
  refine hasInjectionIn_of_selector (TransitiveModel.powersetIn_mem hw) omegaFunsIn_mem hd
    (fun _ ha => zero_set ha) ?_
  intro a ha b hb g _ h k
  have hs := ((TransitiveModel.mem_powersetIn hw).mp ha).2
  have ht' := ((TransitiveModel.mem_powersetIn hw).mp hb).2
  ext n
  exact ⟨fun he => (k n (hs he)).mpr ((h n (hs he)).mp he),
    fun he => (h n (ht' he)).mpr ((k n (ht' he)).mp he)⟩

theorem baire_to_power : HasInjectionIn N (omegaFunsIn N) (TransitiveModel.powersetIn N omega) := by
  have hw : omega ∈ N := TransitiveModel.omega_mem
  have hp := TransitiveModel.prod_mem hw hw
  exact hasInjectionIn_trans omegaFunsIn_mem (TransitiveModel.powersetIn_mem hp)
    (TransitiveModel.powersetIn_mem hw) (hasInjectionIn_of_subset omegaFunsIn_mem ZFSet.sep_subset)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hp hw hasInjectionIn_omega_prod_omega)

end TopologyByExample.Forcing.Reflection
