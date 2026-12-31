/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Limit
public import TopologyByExample.Theorems.FixedPointSweep.Compression

/-!
# Persistence at positive compression width

The incidence relations are compact. A simultaneous solution for
arbitrarily small widths with no affine neighbourhood would limit
to such a solution at width zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {H : E m → E m} {F : Cuts}

/-- Condition tested at a prospective pair of contacts. -/
def Good (H : E m → E m) (R : Route m δ) (s : ℝ) (p : Params m) : Prop :=
  H (primal s p.1 p.2.2) = primal s p.2.1 p.2.2 →
    R.e (shadow s p.1 p.2.2) = shadow s p.2.1 p.2.2 → AffineAt H (primal s p.1 p.2.2)

theorem isOpen_good (H : E m → E m) (hc : Continuous H) (R : Route m δ) :
    IsOpen {q : ℝ × Params m | Good H R q.1 q.2} := by
  have c₁ : Continuous (fun q : ℝ × Params m ↦ primal q.1 q.2.1 q.2.2.2) := by fun_prop
  have c₂ : Continuous (fun q : ℝ × Params m ↦ primal q.1 q.2.2.1 q.2.2.2) := by fun_prop
  have c₃ : Continuous (fun q : ℝ × Params m ↦ shadow q.1 q.2.1 q.2.2.2) := by fun_prop
  have c₄ : Continuous (fun q : ℝ × Params m ↦ shadow q.1 q.2.2.1 q.2.2.2) := by fun_prop
  have h₁ := (isClosed_eq (hc.comp c₁) c₂).isOpen_compl
  have h₂ := (isClosed_eq (R.e.continuous.comp c₃) c₄).isOpen_compl
  have h₃ := (isOpen_affine H).preimage c₁
  convert h₁.union (h₂.union h₃) using 1
  ext q
  simp only [Good, mem_union, mem_compl_iff, mem_ofPred_eq, comp_apply, mem_preimage]
  tauto

theorem good_near (hc : Continuous H) (h : P.grid.Prepared (F.tiling m).grid H)
    (hp : Positioned R P (F.tiling m)) (ha : Avoid R P (middle P (F.tiling m) H)) :
    ∀ᶠ s : ℝ in 𝓝 0, ∀ p ∈ P.incidence ×ˢ (F.tiling m).incidence ×ˢ Icc (0 : ℝ) 1,
      Good H R s p := by
  apply (P.compact_incidence.prod
    ((F.tiling m).compact_incidence.prod isCompact_Icc)).eventually_forall_of_forall_eventually
  rintro ⟨⟨x, u⟩, ⟨y, v⟩, t⟩ ⟨hx, hy, _⟩
  apply (isOpen_good H hc R).eventually_mem
  simp only [mem_ofPred_eq, Good, primal, shadow, sub_zero, mix_one, zero_mul, mix_zero]
  exact affine_limit h hp ha hx hy

end TopologyByExample.FixedPointIndex.Sweep
