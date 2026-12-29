/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Rigidity
import Mathlib.Tactic.Group

/-!
# Endomorphisms of the perfect triangle fibre product

The two projections factor separately. Each induces a map preserving
the label kernel, and the trivial centre of the common quotient ensures
that two inner automorphisms come from a single conjugation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup

namespace TopologyByExample.TriangleGroups

namespace Letters

open Signature

private abbrev fst := fibre.left first_realizes.hom second_realizes.hom
private abbrev snd := fibre.right first_realizes.hom second_realizes.hom

private theorem both : first_realizes.hom.range = second_realizes.hom.range :=
  range_first.trans range_second.symm

private theorem factor_first (h : first.Rigid) (F : Gamma →* Gamma) :
    ∃ p : first.D →* first.D, ∀ x, fst (F x) = p (fst x) := by
  rcases fibre.factor (fst.comp F) h.normal both with hp | ⟨q, hq⟩
  · exact hp
  rw [h.trivial (fun i j ↦ (Signature.disjoint j i).symm) q] at hq
  exact ⟨1, hq⟩

private theorem factor_second (h : second.Rigid) (F : Gamma →* Gamma) :
    ∃ q : second.D →* second.D, ∀ x, snd (F x) = q (snd x) := by
  rcases fibre.factor (snd.comp F) h.normal both with ⟨p, hp⟩ | hq
  · rw [h.trivial Signature.disjoint p] at hp
    exact ⟨1, hp⟩
  exact hq

private theorem same_label (u : first.D) (v : second.D)
    (hc : ∀ x : Gamma, first_realizes.hom (u * fst x * u⁻¹) =
      second_realizes.hom (v * snd x * v⁻¹)) :
    first_realizes.hom u = second_realizes.hom v := by
  let a : G := ⟨first_realizes.hom u, range_first ▸ (show first_realizes.hom u ∈
    first_realizes.hom.range from ⟨u, rfl⟩)⟩
  let b : G := ⟨second_realizes.hom v, range_second ▸ (show second_realizes.hom v ∈
    second_realizes.hom.range from ⟨v, rfl⟩)⟩
  have he : b⁻¹ * a ∈ center G := by
    rw [mem_center_iff]
    intro g
    have hg : g.val ∈ first_realizes.hom.range := range_first.symm ▸ g.property
    obtain ⟨x, hx⟩ := hg
    obtain ⟨z, hz⟩ := fibre.left_surj both.le x
    have h := hc z
    have hl : first_realizes.hom (fst z) = g.val := by rw [show fst z = x from hz, hx]
    have hr : second_realizes.hom (snd z) = g.val := (fibre.agree z).symm.trans hl
    rw [map_mul, map_mul, map_inv, map_mul, map_mul, map_inv, hl, hr] at h
    have h' : a * g * a⁻¹ = b * g * b⁻¹ := Subtype.ext h
    calc
      _ = b⁻¹ * (b * g * b⁻¹) * a := by group
      _ = _ := by rw [← h']; group
  rw [show center G = ⊥ from alternatingGroup.center_eq_bot (by simp), mem_bot,
    inv_mul_eq_one] at he
  exact congrArg Subtype.val he.symm

private theorem nonzero : ∃ x : Gamma, first_realizes.hom (fst x) ≠ 1 := by
  obtain ⟨x, hx⟩ := fibre.left_surj both.le (first.rot 0)
  refine ⟨x, ?_⟩
  rw [show fst x = _ from hx, Realizes.left]
  exact fun h ↦ (by decide : 1 ≠ (2 : ℕ)) (by rw [← order_a, h, orderOf_one])

/-- Every endomorphism of the fibre product is trivial or inner. -/
theorem endomorphisms (h₁ : first.Rigid) (h₂ : second.Rigid) (F : Gamma →* Gamma) :
    F = 1 ∨ ∃ u, ∀ z, F z = u * z * u⁻¹ := by
  obtain ⟨p, hp⟩ := factor_first h₁ F
  obtain ⟨q, hq⟩ := factor_second h₂ F
  have hc (x : Gamma) : first_realizes.hom (p (fst x)) =
      second_realizes.hom (q (snd x)) := by rw [← hp, ← hq]; exact fibre.agree _
  have f := first_realizes.inner h₁ first_aligned (f := p) (by
    intro x hx
    have h := hc ⟨(x, 1), hx.trans (map_one _).symm⟩
    exact h.trans ((congrArg _ (map_one q)).trans (map_one _)))
  have g := second_realizes.inner h₂ second_aligned (f := q) (by
    intro x hx
    have h := hc ⟨(1, x), (map_one _).trans hx.symm⟩
    exact h.symm.trans ((congrArg _ (map_one p)).trans (map_one _)))
  obtain ⟨x, hx⟩ := nonzero
  rcases f with rfl | ⟨u, hu⟩ <;> rcases g with rfl | ⟨v, hv⟩
  · exact Or.inl (MonoidHom.ext fun z ↦ fibre.ext (hp z) (hq z))
  · have h := hc x
    rw [hv, MonoidHom.one_apply, map_one, map_mul, map_mul, map_inv, eq_comm,
      mul_inv_eq_one, mul_eq_left] at h
    exact (hx ((fibre.agree x).trans h)).elim
  · have h := hc x
    rw [hu, MonoidHom.one_apply, map_one, map_mul, map_mul, map_inv,
      mul_inv_eq_one, mul_eq_left] at h
    exact (hx h).elim
  · have he := same_label u v (fun z ↦ by rw [← hu, ← hv, hc])
    refine Or.inr ⟨⟨(u, v), he⟩, fun z ↦ fibre.ext ?_ ?_⟩
    · exact (hp z).trans (hu _)
    · exact (hq z).trans (hv _)

end Letters

end TopologyByExample.TriangleGroups
