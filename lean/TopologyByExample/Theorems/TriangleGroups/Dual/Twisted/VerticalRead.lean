/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Vertical
public import TopologyByExample.Theorems.TriangleGroups.Dual.Orientation

/-!
# Potentials for vertical cycles

Read the incidence equations upstairs by summing each coefficient
over the free orbit. A closed integral edge chain then determines
a potential on chambers of the universal tiling.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

open Finset

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t)

theorem ends_read (z) (d : t.D) (i) :
    atCell L.K (vertex d.val i) (L.ends z) =
      ∑ k ∈ range (t.n i), (atCell L.K (edge (around d i k).val (i + 1)) z -
        atCell L.K (edge (around d i k).val (i + 2)) z) := by
  obtain ⟨z, rfl⟩ := descend_surjective L.K z
  have hs : sample L.K (vertex d.val i) (d₁ t z) =
      ∑ k ∈ range (t.n i), (sample L.K (edge (around d i k).val (i + 1)) z -
        sample L.K (edge (around d i k).val (i + 2)) z) := by
    ext g
    have he : push (g⁻¹ • ·) (d₁ t z) = d₁ t (push (g⁻¹ • ·) z) := (tr_d₁ g⁻¹.val z).symm
    simp only [Finsupp.finsetSum_apply, Finsupp.sub_apply, sample_translate, he,
      d₁_coeff _ _ _ (L.order i)]
  simp only [ends_proj, read_sample, hs, map_sum, map_sub]

theorem sides_read (z) (w : t.W) (i) :
    atCell L.K (edge w i) (L.sides z) = atCell L.K w z + atCell L.K (w * t.s i) z := by
  obtain ⟨z, rfl⟩ := descend_surjective L.K z
  have hs : sample L.K (edge w i) (d₂ t z) =
      sample L.K w z + sample L.K (w * t.s i) z := by
    ext g
    have he : push (g⁻¹ • ·) (d₂ t z) = d₂ t (push (g⁻¹ • ·) z) := (tr_d₂ g⁻¹.val z).symm
    simp only [Finsupp.add_apply, sample_translate, he, d₂_coeff]
  simp only [sides_proj, read_sample, hs, map_add]

/-- An integral chamber potential for an edge chain. -/
def Potential (z : L.F₁) (p : t.W → ℤ) : Prop :=
  ∀ w i, p w - p (w * t.s i) = sign w * atCell L.K (edge w i) z

theorem potential (z) (h : L.ends z = 0) : ∃ p, L.Potential z p := by
  let a := fun e : Edge t ↦ atCell L.K e z
  have hs : (signed a).Closed := signed_closed _ fun d i ↦ by
    unfold a
    rw [← L.ends_read, h, map_zero]
  obtain ⟨p, -, hp⟩ := (signed a).integrate hs
  exact ⟨p, hp⟩

theorem sides_potential (b : L.F₂) :
    L.Potential (L.sides b) (fun w ↦ sign w * atCell L.K w b) := by
  intro w i
  simp only [sides_read, sign_step, neg_mul, sub_neg_eq_add, mul_add]

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
