/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenEscape.Meeting
public import TopologyByExample.Forcing.CohenEscape.Records
public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
public import TopologyByExample.Forcing.Model.FunctionValues
import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite witnesses avoiding a Cohen coordinate

A finite family of positive witnesses can be combined with any member
of the generic filter without adding bits at an omitted coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}
  {D X F H d p q i s ξ π n N : ZFSet.{u}}

namespace Reading

variable (h : Reading M G D X F)
include h

/-- The antichain map belongs to the ground model. -/
theorem mem : F ∈ M :=
  ((mem_funsIn h.domain (antichainsIn_mem (Add M))).mp h.nice).1

/-- The antichain map is a function on the whole test domain. -/
theorem func : ZFSet.IsFunc D (antichainsIn M (Add M)) F :=
  ((mem_funsIn h.domain (antichainsIn_mem (Add M))).mp h.nice).2

/-- A condition containing a witness records the corresponding positive answer. -/
theorem seen (hd : d ∈ D) (hp : p ∈ apply F d) (hs : p ⊆ q) : Seen F d q :=
  ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc h.func hd⟩, pair_apply_mem_of_isFunc h.func hd, p,
    hp, hs⟩

/-- When the condition is generic, every positive answer it records is true. -/
theorem holds (hG : IsGeneric (Add M) G) (hd : d ∈ D) (hq : q ∈ G) (hs : Seen F d q) :
    d ∈ X := by
  obtain ⟨A, _, he, t, ht, hsub⟩ := hs
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc h.func) he
  have htP := ((mem_antichainsIn (Add M)).mp (apply_mem_codomain h.func hd)).2.1 ht
  exact (h.read d hd).mpr ⟨t, ht, hG.upward hq htP
    ((cohenPoset_le_iff aleph2In_mem).mpr ⟨hG.subset hq, htP, hsub⟩)⟩

end Reading

/-- Above any threshold, some column of a given coordinate is untouched. -/
theorem free_column (hp : p ∈ (CohenSymmetry.Add M).P)
    (hπ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega π)
    (hN : N ∈ ZFSet.omega) (ξ : ZFSet.{u}) :
    ∃ n ∈ ZFSet.omega, n ∉ N ∧
      ∀ k ∈ ZFSet.omega, ZFSet.pair ξ (apply π (ZFSet.pair n k)) ∉ dom p := by
  let R (x : ZFSet.{u}) (m : ℕ) :=
    ∃ k ∈ ZFSet.omega, x = ZFSet.pair ξ (apply π (ZFSet.pair (zfNat m) k))
  have hf : Set.Finite {m | ∃ x ∈ dom p, R x m} := by
    refine finite_of_relation (IsFiniteIn.finite ((mem_cohenPoset_P aleph2In_mem).mp hp).2.2.2) R ?_
      (fun _ h ↦ h)
    rintro x _ m l ⟨k, hk, rfl⟩ ⟨r, hr, he⟩
    have h := hπ.apply_inj (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hk⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, hr⟩) (ZFSet.pair_inj.mp he).2
    exact zfNat_injective (ZFSet.pair_inj.mp h).1
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hN
  obtain ⟨l, hl⟩ := hf.bddAbove
  refine ⟨_, zfNat_mem_omega (max m l + 1), fun h ↦ ?_, fun k hk h ↦ ?_⟩
  · exact (Nat.not_lt.mpr ((le_max_left m l).trans (Nat.le_succ _))) (zfNat_mem_iff.mp h)
  exact (Nat.not_succ_le_self (max m l))
    ((hl (show max m l + 1 ∈ {m | ∃ x ∈ dom p, R x m} from ⟨_, h, k, hk, rfl⟩)).trans
      (le_max_right m l))

/-- Retain a free column while witnessing an entire finite observation. -/
theorem combine {R a : ZFSet.{u}} (hG : IsGeneric (Add M) G)
    (hr : Reading M G D R F) (hx : Reading M G (aleph1In M) X H)
    (ha : a ∈ aleph1In M) (hd : d ∈ D) (hdr : d ∈ R)
    (hs : Set.Finite {i | i ∈ s}) (hsa : s ⊆ a) (hsx : s ⊆ X)
    (hf : ξ ∉ support F)
    (hh : ∀ i ∈ a, ∀ v ∈ apply H i, ∀ m b, ¬Bit v ξ m b)
    (hp : p ∈ G) (hfree : ∀ k ∈ ZFSet.omega, ZFSet.pair ξ (apply π (ZFSet.pair n k)) ∉ dom p) :
    ∃ r ∈ (CohenSymmetry.Add M).P, p ⊆ r ∧
      (∀ k ∈ ZFSet.omega, ZFSet.pair ξ (apply π (ZFSet.pair n k)) ∉ dom r) ∧
      ∀ q : ZFSet.{u}, r ⊆ q → Seen F d q ∧ ∀ i ∈ s, Seen H i q := by
  obtain ⟨t, ht, htG⟩ := (hr.read d hd).mp hdr
  have sub : s ⊆ aleph1In M := fun _ h ↦ isOrdinal_aleph1In.isTransitive _ ha (hsa h)
  choose! v hv hvG using fun i (hi : i ∈ s) ↦ (hx.read i (sub hi)).mp (hsx hi)
  let W := insert p (insert t (v '' {i | i ∈ s}))
  have hw : W.Finite := ((hs.image v).insert t).insert p
  have hsub : W ⊆ G := by
    rintro u (rfl | rfl | ⟨i, hi, rfl⟩)
    · exact hp
    · exact htG
    exact hvG i hi
  obtain ⟨r, hrP, hle, hbits⟩ := common_extension (M := M) aleph2In_mem hw
    (fun _ hu ↦ hG.subset (hsub hu))
    (fun _ hu _ hw ↦ hG.toIsFilter.compat (hsub hu) (hsub hw))
  refine ⟨r, hrP, hle p (.inl rfl), ?_, fun _ hq ↦
    ⟨hr.seen hd ht (fun _ h ↦ hq (hle t (.inr (.inl rfl)) h)), fun i hi ↦
      hx.seen (sub hi) (hv i hi) (fun _ h ↦ hq (hle _ (.inr (.inr ⟨i, hi, rfl⟩)) h))⟩⟩
  intro k hk h
  obtain ⟨b, hb⟩ := mem_dom.mp h
  obtain ⟨u, hu, hu'⟩ := hbits _ hb
  rcases hu with rfl | rfl | ⟨i, hi, rfl⟩
  · exact hfree k hk (mem_dom.mpr ⟨b, hu'⟩)
  · exact hf (mem_coordinates.mpr
      ⟨_, (mem_witnesses hr.func).mpr ⟨d, hd, ht⟩, _, b, hu'⟩)
  exact hh i (hsa hi) _ (hv i hi) _ b hu'

end TopologyByExample.Forcing.CohenEscape
