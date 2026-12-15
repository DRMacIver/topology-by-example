/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Biconnected non-sober witnesses from `CompactUltrafilterCantor`

`TopologyByExample.CompactUltrafilterCantor` is a compact `T₁` biconnected space that is not
strongly connected. Its copy of `ℕ` carries the trace of a free ultrafilter: every open set meeting
it meets it in a member of the ultrafilter, so it is preirreducible and its closure is an
irreducible closed set. In a `T₁` space the closure of a point is the point, so this closed set,
which contains every point of `ℕ`, has no generic point, and the space is not sober. Its underlying
set is `{∞} ⊔ ℕ ⊔ C × C` with `C` the Cantor set, so it has cardinality `𝔠`.

This settles `TBE-OP-11096` (biconnected, cardinality `𝔠`, not sober) and `TBE-OP-10298`
(biconnected, not sober, not strongly connected).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterCantorNotSober

open CompactUltrafilterCantor

/-- The copy of `ℕ` in `CompactUltrafilterCantor` is preirreducible. -/
theorem isPreirreducible_range_nat :
    IsPreirreducible (range nat : Set CompactUltrafilterCantor) := by
  rintro u v hu hv ⟨_, ⟨m, rfl⟩, hmu⟩ ⟨_, ⟨k, rfl⟩, hkv⟩
  have hU := (isOpen_iff.mp hu).1 ⟨m, hmu⟩
  have hV := (isOpen_iff.mp hv).1 ⟨k, hkv⟩
  obtain ⟨n, hnu, hnv⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
  exact ⟨nat n, ⟨n, rfl⟩, hnu, hnv⟩

/-- `CompactUltrafilterCantor` is not sober. -/
theorem not_soberSpace : ¬SoberSpace CompactUltrafilterCantor := by
  intro _
  have hirr : IsIrreducible (closure (range nat : Set CompactUltrafilterCantor)) :=
    ⟨⟨nat 0, subset_closure ⟨0, rfl⟩⟩, isPreirreducible_range_nat.closure⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_closure
  rw [IsGenericPoint, closure_singleton] at hx
  have h0 : nat 0 ∈ ({x} : Set CompactUltrafilterCantor) := hx ▸ subset_closure ⟨0, rfl⟩
  have h1 : nat 1 ∈ ({x} : Set CompactUltrafilterCantor) := hx ▸ subset_closure ⟨1, rfl⟩
  have h01 : (nat 0 : CompactUltrafilterCantor) = nat 1 := h0.trans h1.symm
  cases h01

/-- `CompactUltrafilterCantor` is in bijection with `Option ℕ ⊕ C × C`. -/
def equivSum : CompactUltrafilterCantor ≃ Option ℕ ⊕ ((ℕ → Bool) × (ℕ → Bool)) where
  toFun
    | infty => .inl none
    | nat n => .inl (some n)
    | pt p => .inr (p.fst, p.snd)
  invFun
    | .inl none => infty
    | .inl (some n) => nat n
    | .inr p => pt ⟨p.1, p.2⟩
  left_inv x := by cases x <;> rfl
  right_inv x := by rcases x with (_ | _) | _ <;> rfl

/-- `CompactUltrafilterCantor` has cardinality `𝔠`. -/
theorem mk_eq_continuum : #CompactUltrafilterCantor = 𝔠 := by
  rw [Cardinal.mk_congr equivSum, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_option]
  simp only [Cardinal.lift_id, Cardinal.mk_pi, Cardinal.mk_bool, Cardinal.prod_const,
    Cardinal.mk_nat]
  rw [Cardinal.two_power_aleph0, Cardinal.continuum_mul_self,
    Cardinal.add_eq_right Cardinal.aleph0_le_continuum]
  rw [Cardinal.add_one_eq le_rfl]
  exact Cardinal.aleph0_le_continuum

/-- TBE-OP-11096: a biconnected space of cardinality `𝔠` that is not sober. -/
theorem op11096 : Curated100Frontier11096 :=
  ⟨CompactUltrafilterCantor, inferInstance, biconnectedSpace, mk_eq_continuum, not_soberSpace⟩

/-- TBE-OP-10298: a biconnected space that is neither sober nor strongly connected. -/
theorem op10298 : Curated100Frontier10298 :=
  ⟨CompactUltrafilterCantor, inferInstance, biconnectedSpace, not_soberSpace,
    not_stronglyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.UltrafilterCantorNotSober
