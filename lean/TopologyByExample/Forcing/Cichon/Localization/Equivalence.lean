/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Grouped
public import TopologyByExample.Forcing.Cichon.Localization.Witness

/-!
# Boolean-valued Tukey equivalence between localization and null inclusion

The two reductions work over every complete Boolean algebra. For the
reduction from localization we construct a single real name witnessing
failure of inclusion wherever localization fails. This suffices to use
the uncountable meet in the definition of null inclusion at points that
respect only countably many prescribed joins.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

open Filter hiding map_inf

namespace TopologyByExample.Forcing.Cichon

open Preparation Cichon.Localization Point

variable {B : Type u} [CompleteBooleanAlgebra B]

private theorem subNull_apply (x z y : RealName B) (w : Point B)
    (hx : w (subNull x z)) (hy : w (nullSet x y)) : w (nullSet z y) := by
  have h : subNull x z ⊓ nullSet x y ≤ nullSet z y :=
    le_himp_iff.mp (iInf_le _ y)
  apply OrderHomClass.mono w h
  rw [map_inf]
  exact ⟨hx, hy⟩

/-- Localizing Baire reals reduces to bounding null codes under inclusion.
The reduction compares Boolean values on every condition. -/
theorem localization_tukey_subNull :
    BooleanRelation.Tukey (@rel B _ 0) (@subNull B _) := by
  have hf (x : RealName B) : ∃ a : RealName B,
      ∀ᶠ w in evaluations B, real w a = challengeCode (real w x) :=
    real_name (readable_challengeCode x)
  have hg (z : RealName B) : ∃ b : RealName B,
      ∀ᶠ w in evaluations B, real w b = response (real w z) :=
    real_name (readable_response z)
  choose F hF using hf
  choose G hG using hg
  refine ⟨F, G, fun x z ↦ ?_⟩
  obtain ⟨y, hy⟩ := real_name (f := fun w ↦ witness (real w x) (real w z)) (readable_witness x z)
  apply le_of_eventually
  filter_upwards [hF x, hG z, hy, eventually_localized x (G z),
    eventually_visits (F x) y, eventually_visits z y] with w hx hz hw hl hu hv h
  rw [hz] at hl
  rw [hx, hw] at hu
  rw [hw] at hv
  apply hl.mpr
  by_contra hn
  obtain ⟨hmem, hnot⟩ := witness_spec hn
  exact hnot (hv.mp (subNull_apply _ _ _ w h (hu.mpr hmem)))

end TopologyByExample.Forcing.Cichon
