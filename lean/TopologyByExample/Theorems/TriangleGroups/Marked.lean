/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Torsion
public import TopologyByExample.Theorems.TriangleGroups.Midpoint
public import TopologyByExample.Theorems.TriangleGroups.Sides
import Mathlib.Tactic.Linarith

/-!
# The marked vertices of a triangle endomorphism

An endomorphism which kills no rotation of the generating triple gives
three centres of the correct types. The product relation controls the
pairings of the three centres by the midpoint estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

/-- A choice of conjugators and positive rotation exponents at the images
of the marked vertices. -/
structure Marked {t : Signature} (f : t.D →* t.D) where
  /-- Conjugators lying in the even group. -/
  u : Fin 3 → t.D
  /-- Exponents in the strict fundamental range. -/
  k : Fin 3 → ℕ
  /-- No image is the identity. -/
  pos : ∀ i, 0 < k i
  /-- Exponent upper bound. -/
  lt : ∀ i, k i < t.n i
  /-- The image of each generator. -/
  image : ∀ i, u i * t.rot i ^ k i * (u i)⁻¹ = f (t.rot i)

namespace Marked

variable {t : Signature} {f : t.D →* t.D}

theorem exists_of_ne (hf : f ≠ 1) : Nonempty (Marked f) := by
  have h (i) : t.AtVertex (f (t.rot i)).val i := by
    have he : f (t.rot i) ^ t.n i = 1 := by rw [← map_pow, rot_pow, map_one]
    obtain ⟨j, hj⟩ := atVertex_of_pow _ (t.npos _) he
    by_cases hn : i = j
    · exact hn.symm ▸ hj
    exact (t.nontrivial_at hf i (eq_one_of_orders he hj.pow (t.coprime i j hn))).elim
  choose u k hp hl he using fun i ↦ (h i).rotation (t.nontrivial_at hf i)
  exact ⟨⟨u, k, hp, hl, he⟩⟩

variable (m : Marked f)

/-- The centre at which the image rotates. -/
@[expose] def point (i) := t.act (m.u i).val (t.vertex i)

/-- The ambient word acting about this centre. -/
@[expose] def word (f : t.D →* t.D) (i) := (f (t.rot i)).val

theorem mem (i) : m.point i ∈ t.sheet := t.act_mem _ (t.vertex_mem i).1

theorem ne {i j} (h : i ≠ j) : m.point i ≠ m.point j :=
  fun he ↦ h (t.vertex_orbits he)

theorem fixes (i) : t.act (word f i) (m.point i) = m.point i :=
  (rot_centre (m.pos i) (m.lt i) (m.image i) (m.mem i)).mpr rfl

theorem moves (i) {x} (hx : x ∈ t.sheet) :
    t.form x (t.act (word f i) x) =
      1 + 2 * sin (m.k i * t.angle i) ^ 2 * (t.form (m.point i) x ^ 2 - 1) := by
  let u := (m.u i).val
  have he : x = t.act u (t.act u⁻¹ x) := (t.act_cancel u x).symm
  have hw : word f i = u * (t.rot i).val ^ m.k i * u⁻¹ := by
    rw [word, ← m.image, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv,
      Subgroup.coe_pow]
  calc
    _ = t.form (t.act u⁻¹ x) (t.act u⁻¹ (t.act (word f i) x)) := (t.invariant _ _ _).symm
    _ = _ := by
      rw [hw, act_mul, act_mul, act_cancel', displacement _ _ _ (t.act_mem _ hx)]
      have h : t.form (m.point i) x = t.form (t.vertex i) (t.act u⁻¹ x) := by
        exact (congrArg (t.form (m.point i)) he).trans (t.invariant _ _ _)
      rw [h]

theorem cycle (i) :
    t.act (word f i) (t.act (word f (i + 1)) (m.point (i + 2))) = m.point (i + 2) := by
  have hp : word f i * word f (i + 1) * word f (i + 2) = 1 := by
    rw [word, word, word, ← Subgroup.coe_mul, ← Subgroup.coe_mul, ← map_mul,
      ← map_mul, rot_product, map_one, Subgroup.coe_one]
  have he := congrArg (fun w ↦ t.act w (m.point (i + 2))) hp
  simpa only [act_mul, m.fixes, act_one] using he

/-- Pairing across the side starting at vertex i. -/
@[expose] def side (i) := t.form (m.point i) (m.point (i + 1))

theorem side_lt (i) : 1 < m.side i :=
  one_lt_form (m.mem _) (m.mem _) (m.ne ((by decide : ∀ i : Fin 3, i ≠ i + 1) i))

theorem estimate (i) : AngleBound (m.side i) (m.side (i + 1)) (m.side (i + 2))
    (t.co i) (sin (m.k i * t.angle i)) := by
  refine ⟨t.sin_multiple (m.pos i) (m.lt i), t.co_nonneg i, ?_, ?_⟩
  · rw [sin_sq, sub_sub_cancel]
    exact t.cos_multiple (m.pos i) (m.lt i)
  let p := m.point i
  let q := m.point (i + 1)
  let r := m.point (i + 2)
  let s := t.act (word f (i + 1)) r
  have he : t.form p s = t.form p r := by
    have h := t.invariant (word f i) p s
    rwa [show t.act (word f i) p = p from m.fixes i,
      show t.act (word f i) s = r from m.cycle i, eq_comm] at h
  have hf : t.form q s = t.form q r := by
    have h := t.invariant (word f (i + 1)) q r
    rwa [show t.act (word f (i + 1)) q = q from m.fixes _] at h
  have hg : t.form r s = 1 + 2 * sin (m.k i * t.angle i) ^ 2 * (t.form p r ^ 2 - 1) := by
    have h := t.invariant (word f i) r s
    rw [show t.act (word f i) s = r from m.cycle i, form_symm, m.moves _ (m.mem _)] at h
    exact h.symm
  have hs := t.midpoint_bound (m.mem i) (m.mem (i + 1)) (m.mem (i + 2))
    (t.act_mem _ (m.mem _)) (m.ne ((by decide : ∀ i : Fin 3, i ≠ i + 1) i)) he hf hg
  rw [cos_sq'] at hs
  rw [side, side, side, cyc₁₁, cyc₂₁, form_symm t (m.point (i + 2)) (m.point i)]
  exact hs

end Marked

end Signature

end TopologyByExample.TriangleGroups
