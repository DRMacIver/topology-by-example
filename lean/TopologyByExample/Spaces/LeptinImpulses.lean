/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinSigns
public import TopologyByExample.Spaces.LeptinPatterns

/-!
# Decomposing characters on finite sets of cells

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open scoped symmDiff
open RankedP

variable {I J : Type}

/-- The array with a single occupied cell. -/
def impulse (p : J × I) : Power I J :=
  fun j ↦ ⟨{i | (j, i) = p}, (finite_singleton p.2).subset fun _ h ↦ congrArg Prod.snd h⟩

theorem mask_insert {p : J × I} {T : Set (J × I)} (hp : p ∉ T) {x : Power I J}
    (hx : p ∈ cells x) :
    mask (insert p T) x = mask T x * impulse p := by
  funext j
  apply Row.ext
  ext i
  change (i ∈ (x j).val ∧ (j, i) ∈ insert p T) ↔
    i ∈ ((x j).val ∩ {a | (j, a) ∈ T}) ∆ {a | (j, a) = p}
  rw [mem_symmDiff, mem_insert_iff]
  simp only [mem_inter_iff, mem_ofPred_eq]
  by_cases he : (j, i) = p
  · subst p
    simp [hp, show i ∈ (x j).val from hx]
  simp [he]

theorem mask_skip {p : J × I} (T : Set (J × I)) {x : Power I J} (hx : p ∉ cells x) :
    mask (insert p T) x = mask T x := by
  funext j
  apply Row.ext
  ext i
  change (i ∈ (x j).val ∧ (j, i) ∈ insert p T) ↔ (i ∈ (x j).val ∧ (j, i) ∈ T)
  exact and_congr_right fun hi ↦ ⟨fun h ↦ h.elim
    (fun he ↦ (hx (he ▸ (show (j, i) ∈ cells x from hi))).elim) id, Or.inr⟩

/-- Two bidual elements agreeing on the signs agree on a character
restricted to any finite set of cells. -/
theorem finite_approximation {Φ Ψ : Bidual I J}
    (he : ∀ j i, Φ (sign j i) = Ψ (sign j i)) (χ : Dual I J)
    {T : Set (J × I)} (ht : T.Finite) :
    ∃ θ : Dual I J, Φ θ = Ψ θ ∧ ∀ x, θ x = χ (mask T x) := by
  classical
  induction T, ht using Set.Finite.induction_on with
  | empty =>
    refine ⟨1, by rw [map_one, map_one], fun x ↦ ?_⟩
    have h : mask ∅ x = 1 := funext fun j ↦ Row.ext (inter_empty _)
    rw [h, map_one]
    rfl
  | @insert p T hp _ ih =>
    obtain ⟨θ, hθ, h⟩ := ih
    rcases value χ (impulse p) with hd | hd
    · refine ⟨θ, hθ, fun x ↦ ?_⟩
      by_cases hx : p ∈ cells x
      · rw [mask_insert hp hx, map_mul, hd, mul_one, h]
      rw [mask_skip T hx, h]
    refine ⟨θ * sign p.1 p.2, by rw [map_mul, map_mul, he, hθ], fun x ↦ ?_⟩
    change θ x * (if p.2 ∈ (x p.1).val then -1 else 1 : Circle) = _
    by_cases hx : p.2 ∈ (x p.1).val
    · rw [ite_eq_left hx, mask_insert hp hx, map_mul, hd, h]
    rw [ite_eq_right hx, mask_skip T hx, mul_one, h]

end TopologyByExample.Leptin
