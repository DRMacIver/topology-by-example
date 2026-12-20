/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLiftAbelianization
public import TopologyByExample.Theorems.AbelianCoinvariants
import Mathlib.Tactic.Abel
import Mathlib.Tactic.TypeStar

/-!
# Affine translations of chains

A free group acts on the one-chains by affine transformations.
Evaluating the action at zero and taking finite partial lifts gives
one-chains satisfying the cocycle identity on any fixed finite family
of pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter

namespace TopologyByExample.PartialLifts

open CWComplexes.CyclicChains

variable {G A B : Type*} [Group G] [MulAction G A] [MulAction G B]

private theorem free_cocycle
    (d : (B →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ))
    (de : ∀ g : G, ∀ z, d (translate g z) = translate g (d z))
    (e : A →₀ ℤ) (v : G → (B →₀ ℤ)) (hv : ∀ g, d (v g) = translate g e - e) :
    ∃ b : FreeGroup G → (B →₀ ℤ),
      (∀ w, d (b w) = translate (FreeGroup.lift id w) e - e) ∧
      ∀ w y, b (w * y) = b w + translate (FreeGroup.lift id w) (b y) := by
  let p (g : G) : Equiv.Perm (B →₀ ℤ) :=
    { toFun := fun z ↦ translate g z + v g
      invFun := fun z ↦ translate g⁻¹ (z - v g)
      left_inv := by
        intro z
        dsimp only
        rw [add_sub_cancel_right, ← translate_mul, inv_mul_cancel, translate_one]
      right_inv := by
        intro z
        dsimp only
        rw [← translate_mul, mul_inv_cancel, translate_one, sub_add_cancel] }
  let q := FreeGroup.lift (id : G → G)
  let f := FreeGroup.lift p
  have h (w : FreeGroup G) (z : B →₀ ℤ) :
      f w z = f w 0 + translate (q w) z ∧ d (f w z) + e = translate (q w) (d z + e) := by
    induction w using FreeGroup.induction_on generalizing z with
    | one => simp [translate_one]
    | of g =>
      simp only [f, q, FreeGroup.lift_apply_of, id_eq]
      change translate g z + v g = translate g 0 + v g + translate g z ∧
        d (translate g z + v g) + e = translate g (d z + e)
      rw [map_zero, zero_add, add_comm (v g), map_add, de, hv, map_add]
      exact ⟨rfl, by abel⟩
    | inv_of g _ =>
      rw [map_inv, map_inv]
      simp only [f, q, FreeGroup.lift_apply_of, id_eq]
      change translate g⁻¹ (z - v g) = translate g⁻¹ (0 - v g) + translate g⁻¹ z ∧
        d (translate g⁻¹ (z - v g)) + e = translate g⁻¹ (d z + e)
      rw [de, map_sub d, hv, map_sub, map_sub, map_sub, map_sub, ← translate_mul,
        inv_mul_cancel, translate_one, map_add, map_zero]
      exact ⟨by abel, by abel⟩
    | mul u w hu hw =>
      rw [map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, translate_mul,
        translate_mul]
      constructor
      · rw [(hu (f w z)).1, (hu (f w 0)).1, (hw z).1, map_add, add_assoc]
      · rw [(hu _).2, (hw z).2]
  refine ⟨fun w ↦ f w 0, fun w ↦ ?_, fun w y ↦ ?_⟩
  · rw [eq_sub_iff_add_eq]
    simpa only [map_zero, zero_add] using (h w 0).2
  · dsimp only
    rw [map_mul, Equiv.Perm.mul_apply]
    exact (h w _).1

/-- For each individual group element the boundary equation holds eventually.
For each pair of group elements the cocycle equation also holds eventually. -/
theorem cocycle (hl : PartialLifts G)
    (d : (B →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ))
    (de : ∀ g : G, ∀ z, d (translate g z) = translate g (d z))
    (zero : ∀ z, z ∈ LinearMap.range d ↔ augmentation A z = 0) (a : A) :
    ∃ b : Finset G → G → (B →₀ ℤ),
      (∀ g, ∀ᶠ s in atTop,
        d (b s g) = translate g (Finsupp.single a 1) - Finsupp.single a 1) ∧
      ∀ g h, ∀ᶠ s in atTop, b s (g * h) = b s g + translate g (b s h) := by
  let e := Finsupp.single a (1 : ℤ)
  have h (g : G) : translate g e - e ∈ LinearMap.range d := by
    rw [zero, map_sub]
    simp only [e, translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, augmentation,
      Finsupp.lsum_single, LinearMap.id_apply, sub_self]
  choose v hv using h
  obtain ⟨b, hb, hmul⟩ := free_cocycle d de e v hv
  obtain ⟨l, hr, hm⟩ := hl.eventual
  refine ⟨fun s ↦ b ∘ l s, fun g ↦ ?_, fun g h ↦ ?_⟩
  · filter_upwards [hr g] with s hs
    simp only [Function.comp_apply, hb, hs, e]
  · filter_upwards [hr g, hm g h] with s hs hm'
    simp only [Function.comp_apply, hm', hmul, hs]

end TopologyByExample.PartialLifts
