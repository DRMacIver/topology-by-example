/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Twist

/-!
# Joining two equivariant maps along a lifted loop

Transporting the first map across the parameter order and comparing with
the second gives a discrepancy invariant under motion in the attaching
order. The twist by this discrepancy supplies the required interpolation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston.RisingLoop

open Equiv

variable {H J K R A G : Type} [PartialOrder H] [PartialOrder J] [PartialOrder R] [Group G]
  (E : RisingLoop J H K) (hJ : Splits J) (S : Flat (R × J) G) (T : Flat R (Perm A))
  (u v : R → A → G)

/-- The discrepancy between the two identifications at the right end. -/
def discrepancy (x : R) (s : A) : G :=
  (v x s)⁻¹ * (S.along hJ E.l x E.r * u x s)

theorem invariant_discrepancy
    (hu : ∀ ⦃x y⦄ (h : x ≤ y) s, u y (T.step h s) = S.step ((slice R E.l).monotone h) * u x s)
    (hv : ∀ ⦃x y⦄ (h : x ≤ y) s, v y (T.step h s) = S.step ((slice R E.r).monotone h) * v x s) :
    Invariant T (E.discrepancy hJ S u v) := by
  intro x y h s
  rw [discrepancy, discrepancy, hu h, hv h, ← mul_assoc (S.along _ _ _ _),
    S.along_natural hJ E.l h E.r, mul_inv_rev, mul_assoc, mul_assoc, inv_mul_cancel_left]

/-- The signed distance to the initial lift over a parameter. -/
def back (j : J) (k : K) : ℤ := E.height ((E.deck j)⁻¹ k) - E.height k

theorem back_left (k : K) : E.back E.l k = 0 := by
  rw [back, E.primitive.1, inv_one, Perm.one_apply, sub_self]

theorem back_right (k : K) : E.back E.r k = -1 := by
  have h := E.rise ((E.deck E.r)⁻¹ k)
  rw [← Perm.mul_apply, mul_inv_cancel, Perm.one_apply] at h
  unfold back
  omega

theorem back_step {i j : J} (h : i ≤ j) (k : K) :
    E.back j (E.lift.step (E.path.monotone h) k) +
      (E.height (E.lift.step (E.path.monotone h) k) - E.height k) = E.back i k := by
  have h₁ : E.deck j = E.lift.step (E.path.monotone h) * E.deck i := E.primitive.2 h
  rw [back, back, h₁, mul_inv_rev, ← Perm.mul_apply, inv_mul_cancel_right]
  omega

/-- Identify the cylinder action with the twisted action over the loop. -/
def bridge (x : R × J) (s : A × K × G) : G :=
  S.along hJ E.l x.1 x.2 * u x.1 s.1 *
    (E.discrepancy hJ S u v x.1 s.1 ^ E.back x.2 s.2.1 * s.2.2)

theorem bridge_left (x : R) (s : A × K × G) :
    E.bridge hJ S u v (x, E.l) s = u x s.1 * s.2.2 := by
  simp only [bridge, Flat.along_left, back_left, zpow_zero, one_mul]

theorem bridge_right (x : R) (s : A × K × G) :
    E.bridge hJ S u v (x, E.r) s = v x s.1 * s.2.2 := by
  simp only [bridge, back_right, discrepancy, zpow_neg_one, mul_inv_rev, inv_inv,
    mul_assoc, mul_inv_cancel_left]

/-- Traverse the loop on the second factor. -/
abbrev traverse : R × J →o R × H := OrderHom.id.prodMap E.path

theorem equivariant_bridge (hd : Invariant T (E.discrepancy hJ S u v))
    (hu : ∀ ⦃x y⦄ (h : x ≤ y) s, u y (T.step h s) = S.step ((slice R E.l).monotone h) * u x s) :
    Equivariant E.traverse S (E.twist T (E.discrepancy hJ S u v)) (E.bridge hJ S u v) := by
  rintro ⟨x, i⟩ ⟨y, j⟩ h ⟨s, k, g⟩
  have hxy : x ≤ y := h.1
  have hij : i ≤ j := h.2
  have hz : (x, E.path i) ≤ (y, E.path j) := ⟨hxy, E.path.monotone hij⟩
  change E.bridge hJ S u v (y, j) ((E.twist T (E.discrepancy hJ S u v)).step hz (s, k, g)) = _
  rw [E.twist_step _ _ hd hz]
  simp only [bridge]
  rw [hd hxy, hu hxy, ← mul_assoc (S.along hJ E.l y j), S.along_prod hJ E.l h,
    ← mul_assoc (_ ^ (_ : ℤ)), ← zpow_add, E.back_step hij]
  simp only [mul_assoc]

end TopologyByExample.KanThurston.RisingLoop
