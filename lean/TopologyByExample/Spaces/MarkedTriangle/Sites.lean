/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Turns
public import TopologyByExample.Theorems.TriangleGroups.Dual.FiniteOrbits
import Mathlib.Tactic.Group

/-!
# Vertex stabilizers for the marked subgroup

The only vertices with nontrivial stabilizer are the translates
of the two marked sites. Their stabilizers are the cyclic groups
of the two turns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

/-- The vertex with the involutory turn. -/
def firstSite : Vertex first := vertex path.val 0

/-- The vertex with the turn of order fifty-five. -/
def lastSite : Vertex first := vertex (1 : first.D).val 2

theorem fixed_vertex {t : Signature} (x d : t.D) (i : Fin 3) :
    tr₀ x (vertex d.val i) = vertex d.val i ↔ d⁻¹ * x * d ∈ zpowers (t.rot i) := by
  rw [tr₀_vertex, ← Subgroup.coe_mul, eq_comm, vertex_eq, mul_assoc]

theorem first_fixed (x : H) : tr₀ x.val firstSite = firstSite ↔ x ∈ zpowers firstTurn := by
  rw [firstSite, fixed_vertex]
  constructor
  · rintro ⟨n, hn⟩
    refine ⟨n, Subtype.ext ?_⟩
    change (path * first.rot 0 * path⁻¹) ^ n = x.val
    change first.rot 0 ^ n = _ at hn
    rw [conj_zpow, hn]
    group
  · rintro ⟨n, rfl⟩
    refine ⟨n, ?_⟩
    change first.rot 0 ^ n = path⁻¹ * ((path * first.rot 0 * path⁻¹) ^ n) * path
    rw [conj_zpow]
    group

theorem last_fixed (x : H) : tr₀ x.val lastSite = lastSite ↔ x ∈ zpowers lastTurn := by
  rw [lastSite, fixed_vertex, inv_one, one_mul, mul_one]
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨n, Subtype.ext hn⟩
  · rintro ⟨n, rfl⟩
    exact ⟨n, rfl⟩

theorem fixed_sites (v : Vertex first) (x : H) (hx : x ≠ 1) (he : tr₀ x.val v = v) :
    (∃ g : H, tr₀ g.val firstSite = v) ∨ (∃ g : H, tr₀ g.val lastSite = v) := by
  classical
  induction v using vertex_cases with
  | h d i =>
    have h := (fixed_vertex _ _ _).mp he
    have ht : IsOfFinOrder (first.rot i) :=
      isOfFinOrder_iff_pow_eq_one.mpr ⟨first.n i, by have := first.two i; omega, first.rot_pow i⟩
    rw [ht.mem_zpowers_iff_mem_range_orderOf, Letters.first_realizes.exact_order, Finset.mem_image]
      at h
    obtain ⟨k, hk, h⟩ := h
    have eq : d * first.rot i ^ k * d⁻¹ = x.val := by rw [h]; group
    have hn : k ≠ 0 := by
      intro hz
      apply hx
      exact Subtype.ext (eq.symm.trans (by
        rw [hz, pow_zero, mul_one, mul_inv_cancel, Subgroup.coe_one]))
    have hm : d * first.rot i ^ k * d⁻¹ ∈ H := eq.symm ▸ x.property
    rcases short (Finset.mem_range.mp hk) hn hm with ⟨rfl, -, hu⟩ | ⟨rfl, hu⟩
    · refine .inl ⟨⟨_, hu⟩, ?_⟩
      change tr₀ (d * path⁻¹) firstSite = _
      rw [firstSite, tr₀_vertex, ← Subgroup.coe_mul, inv_mul_cancel_right]
    · refine .inr ⟨⟨_, hu⟩, ?_⟩
      change tr₀ d lastSite = _
      rw [lastSite, tr₀_vertex, Subgroup.coe_one, mul_one]

end TopologyByExample.TriangleGroups.Marked
