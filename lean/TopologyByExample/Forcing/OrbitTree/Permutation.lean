/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Flips
public import TopologyByExample.Forcing.OrbitTree.Action

/-!
# Order automorphisms of the first coordinate

The permutations respect extension in both directions and compose by symmetric difference.
All sufficiently high single-coordinate flips fix a given label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTree.LabelAction

open TransitiveModel SouslinPair Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c e π g h i k : ZFSet.{u}}
  (a : LabelAction V T c e π)

include a

theorem zero (hg : g ∈ finSubsetsIn V (aleph1In V)) : apply (apply π g) ∅ = ∅ :=
  a.off _ hg _ (omega_subset_aleph1In ZFSet.omega_zero) fun t _ ↦ zero_not_code c t

theorem identity (hi : i ∈ aleph1In V) : apply (apply π ∅) i = i := by
  have h0 := empty_mem_finSubsetsIn (aleph1In_mem (M := V))
  by_cases hx : ∃ t ∈ T, i = code c t
  · obtain ⟨t, ht, rfl⟩ := hx
    rw [a.at_code _ h0 _ ht, flip_fixed (g := ∅) (a.binary ht) fun _ _ ↦ ZFSet.notMem_empty _]
  exact a.off _ h0 _ hi fun t ht he ↦ hx ⟨t, ht, he⟩

theorem mul (hg : g ∈ finSubsetsIn V (aleph1In V)) (hh : h ∈ finSubsetsIn V (aleph1In V))
    (hi : i ∈ aleph1In V) :
    apply (apply π g) (apply (apply π h) i) = apply (apply π (add g h)) i := by
  have hf := add_fin aleph1In_mem hg hh
  by_cases hx : ∃ t ∈ T, i = code c t
  · obtain ⟨t, ht, rfl⟩ := hx
    rw [a.at_code _ hh _ ht, a.at_code _ hg _
      (a.closed ht (finite_of_mem_finSubsetsIn aleph1In_mem hh)), a.at_code _ hf _ ht,
      flip_flip, add]
  have hu (t) (ht : t ∈ T) (he : i = code c t) := hx ⟨t, ht, he⟩
  rw [a.off _ hh _ hi hu, a.off _ hg _ hi hu, a.off _ hf _ hi hu]

theorem decode (hg : g ∈ finSubsetsIn V (aleph1In V)) (hi : i ∈ aleph1In V) :
    apply e (apply (apply π g) i) = flip g (apply e i) := by
  by_cases hx : ∃ t ∈ T, i = code c t
  · obtain ⟨t, ht, rfl⟩ := hx
    rw [a.at_code _ hg _ ht, a.dec _ (a.closed ht
      (finite_of_mem_finSubsetsIn aleph1In_mem hg)), a.dec _ ht]
  have hu (t) (ht : t ∈ T) (he : i = code c t) := hx ⟨t, ht, he⟩
  have hb := (a.binary (apply_mem_codomain a.func hi))
  rw [a.unused _ hi hu, dom_empty] at hb
  rw [a.off _ hg _ hi hu, a.unused _ hi hu,
    flip_fixed (g := g) hb fun x hx ↦ (ZFSet.notMem_empty x hx).elim]

theorem order_mono (hg : g ∈ finSubsetsIn V (aleph1In V))
    (h : ZFSet.pair i k ∈ order (aleph1In V) e) :
    ZFSet.pair (apply (apply π g) i) (apply (apply π g) k) ∈ order (aleph1In V) e := by
  obtain ⟨hi, hk, hki⟩ := pair_order.mp h
  refine pair_order.mpr ⟨apply_mem_codomain (a.func_action _ hg) hi,
    apply_mem_codomain (a.func_action _ hg) hk, ?_⟩
  rw [a.decode hg hi, a.decode hg hk]
  exact flip_mono (a.binary (apply_mem_codomain a.func hk))
    (a.binary (apply_mem_codomain a.func hi)) hki _

theorem order_iff (hg : g ∈ finSubsetsIn V (aleph1In V))
    (hi : i ∈ aleph1In V) (hk : k ∈ aleph1In V) :
    ZFSet.pair (apply (apply π g) i) (apply (apply π g) k) ∈ order (aleph1In V) e ↔
      ZFSet.pair i k ∈ order (aleph1In V) e := by
  refine ⟨fun h ↦ ?_, a.order_mono hg⟩
  have hh := a.order_mono hg h
  rwa [a.mul hg hg hi, a.mul hg hg hk, add_self, a.identity hi, a.identity hk] at hh

end TopologyByExample.Forcing.OrbitTree.LabelAction

namespace TopologyByExample.Forcing.OrbitTree.Action

open TransitiveModel SouslinPair Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c e π g h i k : ZFSet.{u}}
  (a : Action V T c e π)

include a

theorem fixed (hi : i ∈ aleph1In V) : ∃ γ ∈ aleph1In V, ∀ δ ∈ aleph1In V,
    γ ∈ δ → apply (apply π {δ}) i = i := by
  by_cases hx : ∃ t ∈ T, i = code c t
  · obtain ⟨t, ht, rfl⟩ := hx
    obtain ⟨hd, hb⟩ := a.level ht
    refine ⟨_, hd, fun δ hδ hlt ↦ ?_⟩
    rw [a.at_code _ (singleton_mem_finSubsetsIn aleph1In_mem hδ) _ ht]
    exact congrArg (code c) (flip_fixed hb fun x hx hh ↦
      ZFSet.mem_asymm hlt ((ZFSet.mem_singleton.mp hh) ▸ hx))
  exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ hδ _ ↦
    a.off _ (singleton_mem_finSubsetsIn aleph1In_mem hδ) _ hi fun t ht he ↦ hx ⟨t, ht, he⟩⟩

end TopologyByExample.Forcing.OrbitTree.Action
