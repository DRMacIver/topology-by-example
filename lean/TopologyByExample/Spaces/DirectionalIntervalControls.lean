/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalInterval
public import Mathlib.Analysis.Convex.PartitionOfUnity

/-!
# Countable tests for homotopies to the ordinary interior

A map from a second countable domain has only countably many one-sided
labels in its image. Record them together with the closed sets on which
their sector tests will be needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X] (f : X → Point)

/-- A closed neighbourhood whose image stays in a one-sided sector, with
the label itself attained somewhere in the neighbourhood. -/
structure Control where
  /-- The basis element used before closing. -/
  base : countableBasis X
  /-- The selected label. -/
  label : Point
  /-- Only one-sided labels require control. -/
  direction : label ≠ ordinary (coord label)
  /-- The chosen label is attained. -/
  attained : label ∈ f '' closure base.val
  /-- The whole closed set satisfies the sector condition. -/
  maps : MapsTo f (closure base.val) (sector label)

namespace Control

variable {f}

private def side : Point → Bool
  | left _ => false
  | _ => true

private theorem unique {p q : Point} (hp : p ≠ ordinary (coord p))
    (hq : q ≠ ordinary (coord q)) (he : side p = side q)
    (hpq : p ∈ sector q) (hqp : q ∈ sector p) : p = q := by
  by_contra hn
  have h₁ := hpq.resolve_left hn
  have h₂ := hqp.resolve_left (Ne.symm hn)
  cases p <;> cases q <;>
    simp only [coord, side, Bool.false_eq_true, Bool.true_eq_false, ne_eq, not_true_eq_false]
      at hp hq he
  · exact lt_asymm (show _ < _ from h₁) h₂
  exact lt_asymm (show _ < _ from h₁) h₂

/-- One basis element admits at most one label on each side. -/
instance : Countable (Control f) := by
  apply Function.Injective.countable (f := fun t : Control f ↦ (t.base, side t.label))
  rintro ⟨U, p, hp, ⟨x, hx, hx'⟩, hm⟩ ⟨V, q, hq, ⟨y, hy, hy'⟩, hn⟩ he
  obtain ⟨rfl, h⟩ := Prod.mk.inj he
  obtain rfl := unique hp hq h (hx' ▸ hn hx) (hy' ▸ hm hy)
  rfl

/-- The ordinary part of a one-sided sector is convex. -/
theorem convex (t : Control f) : Convex ℝ (ordinary ⁻¹' sector t.label) := by
  have h := t.direction
  cases e : t.label with
  | left x =>
    have he : ordinary ⁻¹' sector (left x) = Iio x := by
      ext y
      simp [sector, coord, approach]
    rw [he]
    exact convex_Iio _
  | right x =>
    have he : ordinary ⁻¹' sector (right x) = Ioi x := by
      ext y
      simp [sector, coord, approach]
    rw [he]
    exact convex_Ioi _
  | ordinary x => exact (h (by rw [e]; rfl)).elim

/-- At every point sent to a one-sided label, one of the closed sets in
the list is a neighbourhood prescribing that same sector. -/
theorem exists_control [RegularSpace X] (hf : Continuous f) {x : X}
    (hx : f x ≠ ordinary (coord (f x))) :
    ∃ t : Control f, closure t.base.val ∈ 𝓝 x ∧ t.label = f x := by
  obtain ⟨F, hf', hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (((isOpen_sector (f x)).preimage hf).mem_nhds (show x ∈ f ⁻¹' sector (f x) from mem_sector _))
  obtain ⟨U, hu, hxu, hus⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp hf'
  have hm : MapsTo f (closure U) (sector (f x)) := fun _ h ↦ hs (closure_minimal hus hc h)
  exact ⟨⟨⟨U, hu⟩, f x, hx, mem_image_of_mem f (subset_closure hxu), hm⟩,
    mem_of_superset (((isBasis_countableBasis X).isOpen hu).mem_nhds hxu) subset_closure, rfl⟩

end Control

end TopologyByExample.DirectionalInterval
