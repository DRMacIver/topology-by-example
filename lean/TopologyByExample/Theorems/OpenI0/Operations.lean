/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenI0.Polynomial

/-!
# Operations on trigonometric sums

Concatenation adds masses. Multiplication multiplies masses and sends
the atom locations to the product of their sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section

namespace Trig

variable {V W D : Set Circle} {p q : Trig}

/-- Multiply all coefficients by a scalar. -/
def scale (c : ℂ) (p : Trig) : Trig where
  ι := p.ι
  c i := c * p.c i
  z := p.z

theorem eval_scale (c : ℂ) (p : Trig) (n : ℤ) : (p.scale c).eval n = c * p.eval n := by
  change ∑ i, c * p.c i * wave (p.z i) n = _
  simp only [eval, Finset.mul_sum, mul_assoc]

theorem mass_scale (c : ℂ) (p : Trig) : (p.scale c).mass = ‖c‖ * p.mass := by
  change ∑ i, ‖c * p.c i‖ = _
  simp only [mass, norm_mul, Finset.mul_sum]

theorem Inside.scale (h : p.Inside V) (c : ℂ) : (p.scale c).Inside V := h

/-- Concatenate two families of atoms. -/
def append (p q : Trig) : Trig where
  ι := p.ι ⊕ q.ι
  c := Sum.elim p.c q.c
  z := Sum.elim p.z q.z

theorem eval_append (p q : Trig) (n : ℤ) :
    (p.append q).eval n = p.eval n + q.eval n :=
  Fintype.sum_sum_type (fun i ↦ Sum.elim p.c q.c i * wave (Sum.elim p.z q.z i) n)

theorem mass_append (p q : Trig) : (p.append q).mass = p.mass + q.mass :=
  Fintype.sum_sum_type (fun i ↦ ‖Sum.elim p.c q.c i‖)

theorem Inside.append (hp : p.Inside V) (hq : q.Inside V) : (p.append q).Inside V := by
  rintro (i | j)
  · exact hp i
  · exact hq j

/-- Product of polynomials, with one atom for each pair of indices. -/
def mul (p q : Trig) : Trig where
  ι := p.ι × q.ι
  c i := p.c i.1 * q.c i.2
  z i := p.z i.1 * q.z i.2

theorem eval_mul (p q : Trig) (n : ℤ) :
    (p.mul q).eval n = p.eval n * q.eval n := by
  change ∑ i : p.ι × q.ι, p.c i.1 * q.c i.2 * wave (p.z i.1 * q.z i.2) n = _
  rw [Fintype.sum_prod_type, eval, eval, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ ↦ by rw [wave_mul]; ring

theorem mass_mul (p q : Trig) : (p.mul q).mass = p.mass * q.mass := by
  change ∑ i : p.ι × q.ι, ‖p.c i.1 * q.c i.2‖ = _
  simp only [Fintype.sum_prod_type, mass, norm_mul, Finset.sum_mul, Finset.mul_sum]
  exact Finset.sum_comm

theorem Inside.mul (hp : p.Inside V) (hq : q.Inside W)
    (hs : ∀ x ∈ V, ∀ y ∈ W, x * y ∈ D) : (p.mul q).Inside D :=
  fun i ↦ hs _ (hp i.1) _ (hq i.2)

end Trig
end
end TopologyByExample.OpenI0
