/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ProductCellularity
public import TopologyByExample.Cardinals.MetricCellularity
public import TopologyByExample.Cardinals.LiftCellularity

/-!
# Cellularity of products of pseudometric spaces

The cellularity of a product of nonempty pseudometric spaces is the
least infinite cardinal bounding all factor densities. Thus any dense
continuous image in a metric space retains this density bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

universe u v

universe w

variable {I : Type u} {X : I → Type v} [∀ i, PseudoMetricSpace (X i)]

/-- Every coordinate projection from a nonempty product has dense range. -/
theorem lift_density_le_cellularity_pi [∀ i, Nonempty (X i)] (i : I) :
    lift.{u} (density (X i)) ≤ cellularity (∀ j, X j) := by
  classical
  have hs : Function.Surjective (fun x : ∀ j, X j ↦ x i) := fun y ↦
    ⟨Function.update (fun j ↦ Classical.arbitrary (X j)) i y, Function.update_self ..⟩
  have h := lift_cellularity_le_of_denseRange (continuous_apply i) hs.denseRange
  rwa [lift_umax.{v, u}, lift_id'.{v, u}, cellularity_eq_density] at h

theorem cellularity_pi_le_iff [∀ i, Nonempty (X i)] {κ : Cardinal.{max u v}}
    (hk : ℵ₀ ≤ κ) :
    cellularity (∀ i, X i) ≤ κ ↔ ∀ i, lift.{u} (density (X i)) ≤ κ :=
  ⟨fun h i ↦ (lift_density_le_cellularity_pi i).trans h, cellularity_pi_le hk⟩

/-- The single-factor density can be recovered from any nonempty power. -/
theorem cellularity_power_eq (I : Type u) [Nonempty I] (E : Type v)
    [PseudoMetricSpace E] [Nonempty E] : cellularity (I → E) = lift.{u} (density E) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact le_antisymm (cellularity_pi_le (aleph0_le_lift.mpr (aleph0_le_density _))
    (fun _ ↦ le_rfl)) (lift_density_le_cellularity_pi (X := fun _ ↦ E) i)

/-- A metric space densely parametrized by a power has density at most
the density of the original metric factor. -/
theorem lift_density_le_of_power {E : Type v} {Y : Type w}
    [PseudoMetricSpace E] [PseudoMetricSpace Y] {f : (I → E) → Y}
    (hf : Continuous f) (hd : DenseRange f) :
    lift.{v} (density Y) ≤ lift.{w} (density E) := by
  have he : cellularity (I → E) ≤ lift.{u} (density E) :=
    cellularity_pi_le (aleph0_le_lift.mpr (aleph0_le_density _)) (fun _ ↦ le_rfl)
  have h := (lift_cellularity_le_of_denseRange hf hd).trans (lift_le.mpr he)
  rw [cellularity_eq_density, lift_lift] at h
  rwa [← Cardinal.lift_le.{u}, lift_lift, lift_lift]

/-- A homeomorphism between powers preserves the densities of metric factors. -/
theorem lift_density_of_power_homeomorph {J : Type*} [Nonempty I] [Nonempty J]
    {E : Type v} {Y : Type w} [PseudoMetricSpace E] [PseudoMetricSpace Y]
    (e : (I → E) ≃ₜ (J → Y)) :
    lift.{w} (density E) = lift.{v} (density Y) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨j⟩ := ‹Nonempty J›
  refine le_antisymm (lift_density_le_of_power ((continuous_apply i).comp e.symm.continuous)
    (Function.Surjective.denseRange fun x ↦ ⟨e (fun _ ↦ x), ?_⟩))
    (lift_density_le_of_power ((continuous_apply j).comp e.continuous)
      (Function.Surjective.denseRange fun x ↦ ⟨e.symm (fun _ ↦ x), ?_⟩))
  · simp
  · simp

end TopologyByExample.Cardinals
