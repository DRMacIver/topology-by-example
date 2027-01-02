/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Model.Expressions
import TopologyByExample.Forcing.Model.PairingNaturals
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Coding two sets as a subset of a product

Tag the members by zero or one. In particular, pairs of reals are
coded by reals even when the reals cannot be well-ordered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- Label the two components of a pair of subsets of `A` inside `ω × A`. -/
theorem hasInjectionIn_powerset_pair {A : ZFSet.{u}} (ha : A ∈ M) :
    HasInjectionIn M (ZFSet.prod (powersetIn M A) (powersetIn M A))
      (powersetIn M (ZFSet.prod ZFSet.omega A)) := by
  have hp := powersetIn_mem ha
  have hw := omega_mem (M := M)
  have h0 := zfNat_mem (M := M) 0
  have h1 := zfNat_mem (M := M) 1
  let tag (n x : ZFSet.{u}) := ZFSet.prod {n} x
  let code (z : ZFSet.{u}) :=
    tag (zfNat 0) (pairLeft z) ∪ tag (zfNat 1) (pairRight z)
  refine hasInjectionIn_of_unique (P := fun z w ↦ w = code z)
    (prod_mem hp hp) (powersetIn_mem (prod_mem hw ha)) (by unfold code tag; zfdef)
    (fun z hz ↦ ?_) (fun _ _ _ _ _ _ h k ↦ h.trans k.symm) ?_
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨hx, hxs⟩ := (mem_powersetIn ha).mp hx
    obtain ⟨hy, hys⟩ := (mem_powersetIn ha).mp hy
    refine ⟨_, (mem_powersetIn (prod_mem hw ha)).mpr ?_, rfl⟩
    simp only [code, pairLeft_pair, pairRight_pair]
    have sub {x : ZFSet.{u}} (n : ℕ) (hs : x ⊆ A) :
        tag (zfNat n) x ⊆ ZFSet.prod ZFSet.omega A := by
      intro z hz
      obtain ⟨a, h, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mp h ▸ zfNat_mem_omega n, hs hb⟩
    exact ⟨union_mem (prod_mem (singleton_mem h0) hx) (prod_mem (singleton_mem h1) hy),
      fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ sub 0 hxs h) (fun h ↦ sub 1 hys h)⟩
  · intro z hz z' hz' _ _ h k
    obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp hz'
    have hne : zfNat.{u} 0 ≠ zfNat 1 := fun e ↦ Nat.zero_ne_one (zfNat_injective e)
    apply ZFSet.pair_inj.mpr
    constructor
    · ext t
      simpa [code, tag, ZFSet.pair_mem_prod, hne] using
        congrArg (fun w ↦ ZFSet.pair (zfNat 0) t ∈ w) (h.symm.trans k) |>.to_iff
    · ext t
      simpa [code, tag, ZFSet.pair_mem_prod, hne.symm] using
        congrArg (fun w ↦ ZFSet.pair (zfNat 1) t ∈ w) (h.symm.trans k) |>.to_iff

/-- In ZF the square of the reals injects into the reals. -/
theorem hasInjectionIn_real_square :
    HasInjectionIn M (ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega))
      (powersetIn M ZFSet.omega) := by
  have hw := omega_mem (M := M)
  have hp := powersetIn_mem hw
  have hww := prod_mem hw hw
  exact hasInjectionIn_trans (prod_mem hp hp) (powersetIn_mem hww) hp
    (hasInjectionIn_powerset_pair hw)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hww hw hasInjectionIn_omega_prod_omega)

end TopologyByExample.Forcing
