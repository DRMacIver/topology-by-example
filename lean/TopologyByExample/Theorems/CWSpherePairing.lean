/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWSphereNormalize

/-!
# Pairing the cup square with a product of two-cycles

On a product with vanishing first rational homology in the first factor,
the cup square of a two-cocycle pairs against the product of two-cycles
as twice the product of the two axis pairings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Evaluation of a four-cochain on the signed shuffle product of two-cycles. -/
def pairProd (z : concreteZSucc ℚ X 1) (w : concreteZSucc ℚ Y 1) (d : Co (X × Y) 4) : ℚ :=
  pair z (fun s ↦ pair w (sh22 d s))

/-- The shuffle product of two cycles annihilates coboundaries. -/
lemma pairProd_δ (z : concreteZSucc ℚ X 1) (w : concreteZSucc ℚ Y 1) (d : Co (X × Y) 3) :
    pairProd z w (δ d) = 0 := by
  have he (s : Simplex X 2) :
      sh22 (δ d) s = (fun t ↦ δ (fun u ↦ sh12 d u t) s) + δ (sh21 d s) :=
    funext fun t ↦ sh22_δ d s t
  have he' : (fun s ↦ pair w (sh22 (δ d) s)) = δ (fun u ↦ pair w (sh12 d u)) := by
    funext s
    rw [he, map_add, pair_δ, add_zero, delta1]
    simp only [delta1]
    rw [← map_sub, ← map_add]
    rfl
  rw [pairProd, he', pair_δ]

private lemma eval_horizontal (z : concreteZSucc ℚ X 1) (y : Simplex Y 0)
    (c : Co (X × Y) 2) (l : Co (X × Y) 1) :
    pair z (fun s ↦ sh20 (adjust c l) s y) = pair z (fun s ↦ sh20 c s y) := by
  have he : (fun s ↦ sh20 (adjust c l) s y) =
      (fun s ↦ sh20 c s y) - δ (fun u ↦ sh10 l u y) := by
    funext s
    rw [Pi.sub_apply, ← sh20_δ]
    rfl
  rw [he, map_sub, pair_δ, sub_zero]

private lemma eval_vertical (w : concreteZSucc ℚ Y 1) (x : Simplex X 0)
    (c : Co (X × Y) 2) (l : Co (X × Y) 1) :
    pair w (sh02 (adjust c l) x) = pair w (sh02 c x) := by
  have he : sh02 (adjust c l) x = sh02 c x - δ (sh01 l x) := by
    funext t
    rw [Pi.sub_apply, ← sh02_δ]
    rfl
  rw [he, map_sub, pair_δ, sub_zero]

private lemma normalized [PathConnectedSpace X] [PathConnectedSpace Y]
    (x : Simplex X 0) (y : Simplex Y 0)
    {c : Co (X × Y) 2} (hc : δ c = 0) (hm : ∀ s t, sh11 c s t = 0)
    (s : Simplex X 2) (t : Simplex Y 2) :
    sh22 (square c) s t = 2 * sh20 c s y * sh02 c x t := by
  have hh (b : Simplex Y 0) : sh20 c s b = sh20 c s y := by
    obtain ⟨p, h₀, h₁⟩ := edge b y
    have h := horizontal hc s p
    simp only [delta1, hm, h₀, h₁, sub_zero, add_zero] at h
    exact sub_eq_zero.mp h.symm
  have hv (a : Simplex X 0) : sh02 c a t = sh02 c x t := by
    obtain ⟨p, h₀, h₁⟩ := edge x a
    have h := vertical hc p t
    simp only [delta1, hm, h₀, h₁, sub_zero, add_zero] at h
    exact sub_eq_zero.mp h.symm
  rw [sh22_square, hm, zero_mul, sub_zero, hh (sub t ![0]), hv (sub s ![2]),
    hv (sub s ![0]), hh (sub t ![2])]
  ring

private lemma normalized_pair [PathConnectedSpace X] [PathConnectedSpace Y]
    (x : Simplex X 0) (y : Simplex Y 0)
    {c : Co (X × Y) 2} (hc : δ c = 0) (hm : ∀ s t, sh11 c s t = 0)
    (z : concreteZSucc ℚ X 1) (w : concreteZSucc ℚ Y 1) :
    pairProd z w (square c) = 2 * pair z (fun s ↦ sh20 c s y) * pair w (sh02 c x) := by
  have h (s : Simplex X 2) :
      sh22 (square c) s = (2 * sh20 c s y) • sh02 c x :=
    funext fun t ↦ normalized x y hc hm s t
  have h' : (fun s ↦ pair w (sh22 (square c) s)) =
      (2 * pair w (sh02 c x)) • (fun s ↦ sh20 c s y) := by
    funext s
    rw [h, map_smul, Pi.smul_apply, smul_eq_mul, smul_eq_mul]
    ring
  rw [pairProd, h', map_smul, smul_eq_mul]
  ring

/-- An exact cup square forces the product of the axis pairings to vanish. -/
theorem product_zero [PathConnectedSpace X] [PathConnectedSpace Y]
    (x : Simplex X 0) (y : Simplex Y 0) (h : Subsingleton (SingularHomology ℚ X 1))
    {c : Co (X × Y) 2} (hc : δ c = 0) (hb : ∃ a : Co (X × Y) 3, δ a = square c)
    (z : concreteZSucc ℚ X 1) (w : concreteZSucc ℚ Y 1) :
    pair z (fun s ↦ sh20 c s y) * pair w (sh02 c x) = 0 := by
  obtain ⟨l, hl⟩ := horizontal_adjust y hc
  obtain ⟨k, hk⟩ := mixed_adjust x h (adjust_closed hc l)
    (fun s t t' ↦ (hl s t).trans (hl s t').symm)
  obtain ⟨b, hb'⟩ := adjust_square (adjust_closed hc l) k (adjust_square hc l hb)
  have he := normalized_pair x y (adjust_closed (adjust_closed hc l) k) hk z w
  rw [← hb', pairProd_δ, eval_horizontal, eval_horizontal, eval_vertical, eval_vertical,
    mul_assoc] at he
  exact (mul_eq_zero.mp he.symm).resolve_left (by norm_num)

end TopologyByExample.CWComplexes.Cochain
