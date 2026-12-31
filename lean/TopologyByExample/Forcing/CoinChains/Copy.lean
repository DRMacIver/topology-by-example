/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoinChains.Matrix
public import TopologyByExample.Forcing.SequentialModels.Transport
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable closure in a copy of the matrix order

The union used for a lower bound contains precisely the entries made
by the chain. Keeping this equality lets us prescribe the next value
after taking the union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoinChains

open TransitiveModel LadderPoset NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {π U : ZFSet.{u}} (C : NamedOrder.IsCopy Q (matrix V) π)

include C

/-- Form the union of a chain in the copy. -/
theorem union_of_chain (hU : U ∈ V) (hc : IsCountableIn V U) (hs : U ⊆ Q.P)
    (ht : ∀ x ∈ U, ∀ y ∈ U, Q.Le x y ∨ Q.Le y x) :
    ∃ p ∈ (matrix V).P, ∀ z, z ∈ p ↔ ∃ x ∈ U, z ∈ apply π x := by
  have hm := C.mem
  obtain ⟨A, hA, ha, he⟩ := exists_countable_image (P := fun x y ↦ y = apply π x)
    (by zfdef) hU hc fun x hx ↦ ⟨_, ⟨apply_mem hm (trans hU hx), rfl⟩, fun _ h ↦ h.2⟩
  have hv (x) (hx : x ∈ U) : apply π x ∈ A :=
    (he _).mpr ⟨apply_mem hm (trans hU hx), x, hx, rfl⟩
  refine ⟨_, union_mem_matrix hA ha ?_ ?_, ?_⟩
  · intro p hp
    obtain ⟨-, x, hx, rfl⟩ := (he _).mp hp
    exact C.map_mem (hs hx)
  · intro p hp q hq
    obtain ⟨-, x, hx, rfl⟩ := (he _).mp hp
    obtain ⟨-, y, hy, rfl⟩ := (he _).mp hq
    exact (ht x hx y hy).imp (C.le_iff _ (hs hx) _ (hs hy)).mp
      (C.le_iff _ (hs hy) _ (hs hx)).mp
  intro z
  rw [ZFSet.mem_sUnion]
  refine ⟨?_, fun ⟨x, hx, hz⟩ ↦ ⟨_, hv _ hx, hz⟩⟩
  rintro ⟨p, hp, hz⟩
  obtain ⟨-, x, hx, rfl⟩ := (he _).mp hp
  exact ⟨x, hx, hz⟩

/-- Countable closure holds also for a presentation with redundant labels. -/
theorem closed : IsCountablyClosedIn V Q := by
  refine (isCountablyClosedIn_iff_isSigmaClosed Q).mpr fun f hf hff hd ↦ ?_
  have ht {m n : ℕ} (h : m ≤ n) : Q.Le (apply f (zfNat n)) (apply f (zfNat m)) := by
    induction n, h using Nat.le_induction with
    | base => exact .refl (apply_mem_codomain hff (zfNat_mem_omega _))
    | succ n _ ih => exact (hd n).trans ih
  have hu {x} (hx : x ∈ ran f) : ∃ n : ℕ, apply f (zfNat n) = x := by
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
    exact ⟨n, apply_eq_of_mem (isFunction_of_isFunc hff) hi⟩
  have hc := isCountableIn_of_hasInjectionIn (ran_mem hf) omega_mem
    (hasInjectionIn_ran_of_func omega_mem hf hff) isCountableIn_omega
  obtain ⟨p, hp, he⟩ := union_of_chain C (ran_mem hf) hc (ran_subset_of_isFunc hff)
    fun x hx y hy ↦ by
      obtain ⟨i, rfl⟩ := hu hx
      obtain ⟨j, rfl⟩ := hu hy
      exact (le_total j i).imp ht ht
  obtain ⟨q, hq, rfl⟩ := C.onto p hp
  refine ⟨q, hq, fun n ↦ ?_⟩
  have hn := zfNat_mem_omega.{u} n
  have hm := apply_mem_codomain hff hn
  exact (C.le_iff _ hq _ hm).mpr (le_iff.mpr ⟨hp, C.map_mem hm, fun _ h ↦
    (he _).mpr ⟨_, apply_mem_ran_of_isFunc hff hn, h⟩⟩)

end TopologyByExample.Forcing.CoinChains
