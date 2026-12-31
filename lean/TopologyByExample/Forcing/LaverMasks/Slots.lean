/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Branch
public import TopologyByExample.Forcing.LaverMasks.In
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# One test for each slot of a table

The real in a given slot of a table is used as a test, with a different
natural number for every occurrence. This makes the cutoff on exceptions
uniform over the rows at all sufficiently late levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open Hechler

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {H A c t u N : ZFSet.{u}}

/-- The domain of the coding of table entries. -/
def slots (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.sUnion (ran A))

theorem slot_mem (ha : A ∈ Tables M) (ht : t ∈ finSeqs ZFSet.omega) (hu : u ∈ apply A t) :
    ZFSet.pair t u ∈ slots A := by
  have hf := (mem_tables.mp ha).2
  have hr : apply A t ∈ ran A :=
    mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ht)⟩
  exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_sUnion.mpr ⟨_, hr, hu⟩⟩

theorem countable_slots (ha : A ∈ Tables M) : IsCountableIn M (slots A) := by
  obtain ⟨ha', hf⟩ := mem_tables.mp ha
  have hi : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
  have hr := isCountableIn_ran hi isCountableIn_finSeqs_omega ha' hf
  refine isCountableIn_prod hi (sUnion_mem (ran_mem ha')) isCountableIn_finSeqs_omega
    (isCountableIn_sUnion_of_isCountableIn (ran_mem ha') hr fun a h ↦ ?_)
  obtain ⟨t, ht⟩ := mem_ran.mp h
  exact isCountableIn_of_finite (trans (ran_mem ha') h)
    (finite_of_mem_finSubsetsIn (powersetIn_mem omega_mem)
      (ZFSet.pair_mem_prod.mp (hf.1 ht)).2)

/-- The indices of all slots on sufficiently high levels exceed any fixed bound. -/
theorem late_slots (ha : A ∈ Tables M) (hi : IsInjection (slots A) ZFSet.omega c)
    (hN : N ∈ ZFSet.omega) :
    ∃ L ∈ ZFSet.omega, ∀ t ∈ finSeqs ZFSet.omega, L ⊆ dom t →
      ∀ u ∈ apply A t, N ⊆ apply c (ZFSet.pair t u) := by
  let P := {p : ZFSet.{u} × ZFSet.{u} | p.1 ∈ finSeqs ZFSet.omega ∧ p.2 ∈ apply A p.1 ∧
    apply c (ZFSet.pair p.1 p.2) ∈ N}
  have hp : P.Finite := by
    refine (finite_of_mem_omega hN).of_injOn (f :=
      fun p : ZFSet.{u} × ZFSet.{u} ↦ apply c (ZFSet.pair p.1 p.2)) ?_ ?_
    · intro p h
      exact h.2.2
    rintro ⟨t, u⟩ h ⟨t', u'⟩ h' he
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (hi.apply_inj (slot_mem ha h.1 h.2.1)
      (slot_mem ha h'.1 h'.2.1) he)
    exact Prod.ext h₁ h₂
  obtain ⟨L, hL, he⟩ := exists_omega_bound_finite (hp.image fun p ↦ dom p.1) (by
    rintro _ ⟨p, hp, rfl⟩
    exact finSeqs_dom_mem_omega hp.1)
  refine ⟨L, hL, fun t ht hlt u hu ↦ omega_subset_of_not_mem
    (apply_mem_codomain hi.1 (slot_mem ha ht hu)) hN fun h ↦ ?_⟩
  exact ZFSet.mem_irrefl _ (hlt (he _ ⟨(t, u), ⟨ht, hu, h⟩, rfl⟩))

/-- Mark each slot as containing some member of the family or give it a finite
precision detecting noncontainment, with one level cutoff per actual member. -/
theorem detect_slots (hh : ∀ x ∈ H, x ⊆ ZFSet.omega) (hb : Bounded M H)
    (ha : A ∈ Tables M) :
    ∃ c ∈ M, ∃ f ∈ omegaFunsIn M,
      (∀ t ∈ finSeqs ZFSet.omega, ∀ u ∈ apply A t,
        apply c (ZFSet.pair t u) ∈ ZFSet.omega ∧
          (apply f (apply c (ZFSet.pair t u)) = ∅ → ∃ x ∈ H, x ⊆ u)) ∧
      ∀ x ∈ H, ∃ L ∈ ZFSet.omega, ∀ t ∈ finSeqs ZFSet.omega, L ⊆ dom t →
        ∀ u ∈ apply A t, apply f (apply c (ZFSet.pair t u)) = ∅ ∨
          ∃ j ∈ apply f (apply c (ZFSet.pair t u)), j ∈ x ∧ j ∉ u := by
  obtain ⟨c, hc, hi⟩ := countable_slots ha
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hI := finSeqs_mem_of_mem hω
  have hA := (mem_tables.mp ha).1
  let P (i j : ZFSet.{u}) := ∃ t ∈ finSeqs ZFSet.omega, ∃ u ∈ apply A t,
    apply c (ZFSet.pair t u) = i ∧ j ∈ u
  let X := ZFSet.pairSep P ZFSet.omega ZFSet.omega
  have hX : X ∈ M := pairSep_mem (by unfold P; zfdef) hω hω
  have hmem (t) (ht : t ∈ finSeqs ZFSet.omega) (u) (hu : u ∈ apply A t)
      (j) (hj : j ∈ ZFSet.omega) : ZFSet.pair (apply c (ZFSet.pair t u)) j ∈ X ↔ j ∈ u := by
    constructor
    · intro h
      obtain ⟨-, -, t', ht', u', hu', he, hj'⟩ := pair_mem_pairSep.mp h
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (hi.apply_inj
        (slot_mem ha ht' hu') (slot_mem ha ht hu) he)
      exact hj'
    exact fun h ↦ pair_mem_pairSep.mpr ⟨apply_mem_codomain hi.1 (slot_mem ha ht hu),
      hj, t, ht, u, hu, rfl, h⟩
  obtain ⟨f, hf, h0, h1⟩ := hb _ hX
  refine ⟨c, hc, f, hf, fun t ht u hu ↦ ?_, fun x hx ↦ ?_⟩
  · have he := apply_mem_codomain hi.1 (slot_mem ha ht hu)
    refine ⟨he, fun h ↦ ?_⟩
    obtain ⟨x, hx, hs⟩ := h0 _ he h
    exact ⟨x, hx, fun j hj ↦ (hmem _ ht _ hu _ (hh _ hx hj)).mp (hs j hj)⟩
  obtain ⟨N, hN, ht⟩ := h1 _ hx
  obtain ⟨L, hL, he⟩ := late_slots ha hi hN
  refine ⟨L, hL, fun t htt hlt u hu ↦
    (ht _ (apply_mem_codomain hi.1 (slot_mem ha htt hu)) (he t htt hlt u hu)).imp_right ?_⟩
  rintro ⟨j, hj, hjx, hn⟩
  exact ⟨j, hj, hjx, fun h ↦ hn ((hmem _ htt _ hu _ (hh _ hx hjx)).mpr h)⟩

end LaverMasks

end TopologyByExample.Forcing
