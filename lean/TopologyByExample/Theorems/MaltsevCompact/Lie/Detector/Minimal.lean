/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.IdealRoot
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Integrality

/-!
# Short weights at a coroot of minimal norm

The trace formula identifies coroot evaluation with a scalar multiple
of the inner product. Minimality and Cauchy–Schwarz bound every weight
evaluation by two in absolute value. The integral weight theorem then
leaves just five possibilities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

attribute [local instance] tracePair

open scoped InnerProductSpace

variable {I : Submodule ℂ (Mat ι)}

namespace Cartan

variable {T : Cartan S} {α β : T.Weight}

theorem Triple.pair_bound (p : Triple α) (q : Triple β) (h : ‖p.h.val‖ ≤ ‖q.h.val‖) :
    |β p.h| ≤ 2 := by
  have ht := realTrace_norm q.h.val
  rw [(T.herm q.h).eq, q.trace, q.value] at ht
  have hp : 0 < ‖q.e‖ ^ 2 := sq_pos_of_pos (norm_pos_iff.mpr q.e_ne)
  refine le_of_mul_le_mul_right ?_ hp
  calc
    |β p.h| * ‖q.e‖ ^ 2 = |realTrace (p.h.val * q.h.val)| := by
      rw [q.trace, abs_mul, abs_of_pos hp]
    _ = |(inner ℂ p.h.val q.h.val).re| := by
      change _ = |realTrace (p.h.valᴴ * q.h.val)|
      rw [(T.herm p.h).eq]
    _ ≤ ‖inner ℂ p.h.val q.h.val‖ := Complex.abs_re_le_norm _
    _ ≤ ‖p.h.val‖ * ‖q.h.val‖ := norm_inner_le_norm _ _
    _ ≤ ‖q.h.val‖ * ‖q.h.val‖ := mul_le_mul_of_nonneg_right h (norm_nonneg _)
    _ = 2 * ‖q.e‖ ^ 2 := by rw [ht, sq]

theorem minimal (T : Cartan S) (h : ∃ α, T.RootIn I α) :
    ∃ α, T.RootIn I α ∧ ∃ p : Triple α, ∀ β, T.RootIn I β → |β p.h| ≤ 2 := by
  classical
  let J := {α : T.Weight // T.RootIn I α}
  have hf : Set.Finite {α : T.Weight | T.RootIn I α} :=
    T.finite_roots.subset fun _ ha ↦ RootIn.root ha
  let _ : Fintype J := hf.fintype
  let f (i : J) := Classical.choice i.property.root.triple
  obtain ⟨α, hα⟩ := h
  obtain ⟨i, _, hi⟩ := Finset.exists_min_image Finset.univ (fun i ↦ ‖(f i).h.val‖)
    ⟨⟨α, hα⟩, Finset.mem_univ _⟩
  exact ⟨i.val, i.property, f i, fun β hb ↦
    (f i).pair_bound (f ⟨β, hb⟩) (hi _ (Finset.mem_univ _))⟩

theorem Triple.short (p : Triple α) (hi : MatrixIdeal S I)
    (hm : ∀ β, T.RootIn I β → |β p.h| ≤ 2)
    {X : Mat ι} (hx : X ∈ I) (hn : X ≠ 0) {z : ℂ} (he : ⁅p.h.val, X⁆ = z • X) :
    z = -2 ∨ z = -1 ∨ z = 0 ∨ z = 1 ∨ z = 2 := by
  obtain ⟨β, rfl, Y, hy, hny, hβ⟩ := hi.weight_of_eigen p.h hx hn he
  by_cases hz : β = 0
  · simp [hz]
  have hb := abs_le.mp (hm β ⟨hz, Y, hy, hny, hβ⟩)
  obtain ⟨n, he⟩ := p.integral hβ hny
  rw [he] at hb ⊢
  have hl : -2 ≤ n := by exact_mod_cast hb.1
  have hu : n ≤ 2 := by exact_mod_cast hb.2
  interval_cases n <;> norm_num

end Cartan

end TopologyByExample.MaltsevCompact.Lie
