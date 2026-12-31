/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Cylinder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A uniform margin for comparisons near the base

The constraints on intersections are open on the graph of the
comparison map. Compactness supplies a single bound on both the
allowed perturbation and the initial height of the sweep.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ a : ℝ} {H : E m → E m}

/-- Region containing every end of a comparison in the cylinder. -/
def tiny (m : ℕ) : Set (E m) := {x | ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100}

theorem tiny_open (m : ℕ) : IsOpen (tiny m) :=
  (isOpen_lt continuous_fst.norm continuous_const).inter
    (isOpen_lt continuous_snd continuous_const)

/-- Cylinder and height bounds for the modified comparison. -/
def Narrow (H : E m → E m) (δ a : ℝ) : Prop :=
  ∀ x ∈ cylinder m, ∀ y ∈ cylinder m, H x = y →
    x ∈ tiny m ∧ y ∈ tiny m ∧ (x.2 ≤ a → y.2 ≤ a → 5 * δ < dist x.1 y.1)

theorem narrow_margin (hc : Continuous H) (hd : 0 < δ)
    (hs : ∀ x ∈ cylinder m, H x ∈ cylinder m → ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
      ‖(H x).1‖ < 1 / 100 ∧ (H x).2 < 1 / 100)
    (hg : ∀ x y : V m, ‖x‖ ≤ 1 → H (x, 0) = (y, 0) → δ < dist x y) :
    ∃ d : ℝ, 0 < d ∧ d < 1 / 1000 ∧ ∃ a : ℝ, 0 < a ∧
      ∀ L : E m → E m, (∀ x, dist (L x) x < a) → Narrow (L ∘ H) d a := by
  let d := min (δ / 6) (1 / 2000)
  have hd' : 5 * d < δ := by have : d ≤ δ / 6 := min_le_left _ _; linarith
  refine ⟨d, by unfold d; positivity, (min_le_right _ _).trans_lt (by norm_num), ?_⟩
  let G := {q : ℝ × E m × E m | q.1 < dist (H q.2.1) q.2.2 ∨
    (q.2.1 ∈ tiny m ∧ q.2.2 ∈ tiny m) ∧
    (q.1 < q.2.1.2 ∨ q.1 < q.2.2.2 ∨ 5 * d < dist q.2.1.1 q.2.2.1)}
  have ho : IsOpen G :=
    (isOpen_lt continuous_fst (by fun_prop : Continuous fun q : ℝ × E m × E m ↦
      dist (H q.2.1) q.2.2)).union
      ((((tiny_open m).preimage continuous_snd.fst).inter
        ((tiny_open m).preimage continuous_snd.snd)).inter
        ((isOpen_lt continuous_fst continuous_snd.fst.snd).union
          ((isOpen_lt continuous_fst continuous_snd.snd.snd).union
            (isOpen_lt continuous_const (continuous_snd.fst.fst.dist continuous_snd.snd.fst)))))
  have ev : ∀ᶠ a : ℝ in 𝓝 0, ∀ p ∈ cylinder m ×ˢ cylinder m, (a, p) ∈ G := by
    apply ((compact_cylinder m).prod (compact_cylinder m)).eventually_forall_of_forall_eventually
    rintro ⟨⟨x, t⟩, y, u⟩ ⟨hx, hy⟩
    apply ho.eventually_mem
    by_cases h : H (x, t) = (y, u)
    · have e := hs (x, t) hx (by rwa [h])
      rw [h] at e
      refine Or.inr ⟨⟨⟨e.1, e.2.1⟩, e.2.2⟩, ?_⟩
      rcases hx.2.1.eq_or_lt with ht | ht
      · rcases hy.2.1.eq_or_lt with hu | hu
        · refine Or.inr (Or.inr (hd'.trans (hg x y hx.1 ?_)))
          change 0 = t at ht
          change 0 = u at hu
          rwa [← ht, ← hu] at h
        exact Or.inr (Or.inl hu)
      exact Or.inl ht
    exact Or.inl (dist_pos.mpr h)
  obtain ⟨a, ha, ht⟩ := ((ev.filter_mono nhdsWithin_le_nhds).and
    (self_mem_nhdsWithin : ∀ᶠ a : ℝ in 𝓝[>] 0, 0 < a)).exists
  refine ⟨a, ht, fun L hL x hx y hy h ↦ ?_⟩
  have hlt : dist (H x) y < a := by rw [← h, comp_apply, dist_comm]; exact hL _
  obtain ⟨⟨h₁, h₂⟩, h₃⟩ := (ha (x, y) ⟨hx, hy⟩).resolve_left hlt.not_gt
  exact ⟨h₁, h₂, fun hu hv ↦ (h₃.resolve_left hu.not_gt).resolve_left hv.not_gt⟩

end TopologyByExample.FixedPointIndex.Sweep
