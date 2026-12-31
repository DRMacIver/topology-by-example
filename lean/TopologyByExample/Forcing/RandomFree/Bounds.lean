/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Order
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Bounds on a finite family of promises

For one condition there are two bounds. Beyond a countable ordinal
the old promises never forbid a slot. Below a natural number there
is room to honour all the promises separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T θ s F z : ZFSet.{u}}

/-- Read a promise back from its code. -/
theorem Condition.read (h : Condition V T θ s F) (ht : T ∈ V) (hz : z ∈ F) :
    Approximated V T (fst z) ∧ snd (snd z) ∈ ZFSet.omega ∧
      Fits s (fst z) (fst (snd z)) (snd (snd z)) ZFSet.omega := by
  obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp
    (subset_of_mem_finSubsetsIn (promises_mem ht) h.tasks hz)
  obtain ⟨t, -, k, hk, rfl⟩ := ZFSet.mem_prod.mp hw
  simp only [fst_pair, snd_pair]
  exact ⟨mem_relations.mp hd, hk, h.fits d t k hz⟩

/-- The promises of one condition do not restrict sufficiently high points. -/
theorem Condition.support (h : Condition V T θ s F) (ht : Sparse V T) :
    ∃ γ ∈ W, ∀ d t k, ZFSet.pair d (ZFSet.pair t k) ∈ F → ∀ x ∈ W, γ ∈ x →
      ∀ n ∈ ZFSet.omega, ZFSet.pair x n ∉ d := by
  classical
  choose! g hg hb using fun z hz ↦ ht.bound _ (h.read ht.mem (z := z) hz).1
  obtain ⟨γ, hγ, hc⟩ := exists_aleph1In_above_finite
    ((finite_of_mem_finSubsetsIn (promises_mem ht.mem) h.tasks).image g)
    (fun _ ⟨x, hx, he⟩ ↦ he ▸ hg x hx)
  refine ⟨γ, hγ, fun d t k hz x hx hγx n hn hd ↦ ?_⟩
  have hxg := hb _ hz x hx n hn (by rwa [fst_pair])
  exact ZFSet.mem_irrefl x ((isOrdinal_aleph1In.mem hx).isTransitive _
    ((isOrdinal_aleph1In.mem hx).isTransitive _ hγx (hc _ ⟨_, hz, rfl⟩)) hxg)

/-- Each condition can be witnessed using a common finite interval of slots. -/
theorem Condition.bounded (h : Condition V T θ s F) (ht : T ∈ V) :
    ∃ m ∈ ZFSet.omega, Respects V T s F m := by
  classical
  have hsf := finite_of_mem_finSubsetsIn aleph1In_mem h.points
  choose! g hg hb using fun z hz ↦ (h.read ht (z := z) hz).2.2.bounded hsf
    (h.read ht hz).2.1
  obtain ⟨m, hm, hc⟩ := exists_omega_bound_finite
    ((finite_of_mem_finSubsetsIn (promises_mem ht) h.tasks).image g)
    (fun _ ⟨x, hx, he⟩ ↦ he ▸ hg x hx)
  refine ⟨m, hm, (respects_iff ht h.points h.tasks).mpr fun d t k hz ↦ ?_⟩
  have sub := (isOrdinal_omega.mem hm).isTransitive _ (hc _ ⟨_, hz, rfl⟩)
  have hh := hb _ hz
  simp only [fst_pair, snd_pair] at hh
  exact ⟨fun _ h ↦ sub (hh.1 h), hh.2.widen sub⟩

end TopologyByExample.Forcing.RandomFree
