/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Sites
public import TopologyByExample.Spaces.MarkedTriangle.OrbitChoice
public import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.Algebra.Group.Subgroup.Finite

/-!
# The equivariant map on vertices

After conjugation to preserve the last rotation group, choose an
equivariant bijection respecting the two nonfree vertex orbits
and fixing the last marked site.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

theorem cyclic_preserved {G : Type} [Group G] (B : G ≃* G) {c : G}
    (ho : orderOf c ≠ 0) (hb : B c ∈ zpowers c) (x : G) :
    x ∈ zpowers c ↔ B x ∈ zpowers c := by
  have : Finite (zpowers c) := Nat.finite_of_card_ne_zero ((Nat.card_zpowers c).trans_ne ho)
  have he : (zpowers c).map B.toMonoidHom = zpowers c := by
    rw [MonoidHom.map_zpowers]
    refine eq_of_le_of_card_ge (zpowers_le.mpr hb) ?_
    rw [Nat.card_zpowers, Nat.card_zpowers]
    exact (B.orderOf_eq c).ge
  constructor
  · intro h
    exact he ▸ (show B x ∈ (zpowers c).map B.toMonoidHom from ⟨x, h, rfl⟩)
  intro h
  rw [← he] at h
  obtain ⟨y, hy, eq⟩ := h
  exact B.injective eq ▸ hy

theorem conjugate_stabilizer {G S : Type} [Group G] [MulAction G S] (z g : G) (x : S) :
    g • z • x = z • x ↔ (z⁻¹ * g * z) • x = x := by
  rw [mul_assoc, mul_smul, mul_smul, inv_smul_eq_iff]

theorem vertex_map (B : H ≃* H) (hb : B lastTurn ∈ zpowers lastTurn) :
    ∃ u : Vertex first ≃ Vertex first, u lastSite = lastSite ∧
      ∀ (g : H) x, u (tr₀ g.val x) = tr₀ (B g).val (u x) := by
  let _ := act₀ H
  have hv (g : H) : g • lastSite = lastSite ↔ B g • lastSite = lastSite :=
    (last_fixed _).trans ((cyclic_preserved B (by rw [lastTurn_order]; decide) hb g).trans
      (last_fixed _).symm)
  apply orbit_permutation B lastSite hv
  intro x
  by_cases h : ∃ g : H, g ≠ 1 ∧ g • x = x
  · obtain ⟨g, hg, he⟩ := h
    rcases fixed_sites x g hg he with ⟨r, hr⟩ | ⟨r, hr⟩
    · obtain ⟨d, hd⟩ := on_first B
      let A := B.trans (MulAut.conj d⁻¹)
      have ha : A firstTurn = firstTurn := by
        change d⁻¹ * B firstTurn * (d⁻¹)⁻¹ = _
        rw [hd, inv_inv, mul_assoc, inv_mul_cancel_right, inv_mul_cancel_left]
      have ha' := cyclic_preserved A (c := firstTurn) (by rw [firstTurn_order]; decide)
        (ha.symm ▸ mem_zpowers firstTurn)
      change r • firstSite = x at hr
      subst x
      refine ⟨B r • d • firstSite, ?_, fun y ↦ ?_⟩
      · rw [(orbitOf_eq H (B r • _) firstSite).mpr ⟨B r * d, mul_smul _ _ _⟩,
          (orbitOf_eq H _ firstSite).mpr ⟨r, rfl⟩]
      rw [conjugate_stabilizer, conjugate_stabilizer (B r), conjugate_stabilizer d,
        ← map_inv, ← map_mul, ← map_mul]
      have eq (g) : d⁻¹ * B g * d = A g := by
        change _ = d⁻¹ * B g * (d⁻¹)⁻¹
        rw [inv_inv]
      rw [eq]
      exact (first_fixed _).trans ((ha' _).trans (first_fixed _).symm)
    · change r • lastSite = x at hr
      subst x
      refine ⟨B r • lastSite, ?_, fun y ↦ ?_⟩
      · rw [(orbitOf_eq H _ lastSite).mpr ⟨B r, rfl⟩,
          (orbitOf_eq H _ lastSite).mpr ⟨r, rfl⟩]
      rw [conjugate_stabilizer, conjugate_stabilizer (B r), ← map_inv, ← map_mul, ← map_mul]
      exact hv _
  have free (g : H) : g • x = x ↔ g = 1 :=
    ⟨fun e ↦ by_contra fun hn ↦ h ⟨g, hn, e⟩, fun e ↦ e.symm ▸ one_smul H x⟩
  exact ⟨x, rfl, fun g ↦ by rw [free, free, map_eq_one_iff _ B.injective]⟩

end TopologyByExample.TriangleGroups.Marked
