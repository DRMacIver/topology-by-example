/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetition
public import TopologyByExample.Spaces.CantorFanOrbits
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Contraction of the Cantor cube fan

The radial homotopy multiplies the height and all weighted bits by the
same parameter. The orbit count follows from the action on the fan.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open scoped unitInterval
open CantorFan ContinuousMap

/-- The cone on the binary cube, with height zero collapsed. -/
abbrev Fan (J : Type) := CantorFan.Space J false

variable {J : Type}

instance fan_countableOrbits : Countable (Orbit (Fan J)) := by
  have : Finite (Orbit (Fan J)) := (few J false).out
  infer_instance

/-- The common endpoint of the rays. -/
def tip (J : Type) := axis J false 0

theorem eq_tip_iff (x : Fan J) : x = tip J ↔ height J false x = 0 := by
  constructor
  · rintro rfl
    rfl
  obtain ⟨⟨b, t⟩, rfl⟩ := surjective J false x
  rw [height_join]
  rintro rfl
  exact collapse J false b _ ((width_zero _ _).mpr (Or.inl rfl))

/-- Radial contraction written in ambient product coordinates. -/
def radial (p : I × Fan J) : Fan J :=
  ⟨(p.1 * p.2.val.1, fun i ↦ p.1.val * p.2.val.2 i), by
    obtain ⟨s, x⟩ := p
    obtain ⟨⟨b, t⟩, rfl⟩ := surjective J false x
    refine ⟨(b, s * t), Prod.ext rfl ?_⟩
    funext i
    cases h : b i <;> simp [CantorFan.join, CantorFan.code, width, h]⟩

theorem continuous_radial : Continuous (radial (J := J)) := by
  have hh : Continuous (fun p : I × Fan J ↦ p.2.val) := continuous_subtypeVal.comp continuous_snd
  exact ((continuous_fst.mul hh.fst).prodMk (continuous_pi fun i ↦
    (continuous_subtypeVal.comp continuous_fst).mul
      ((continuous_apply i).comp hh.snd))).subtype_mk _

theorem radial_zero (x : Fan J) : radial (0, x) = tip J :=
  (eq_tip_iff _).mpr (show (0 : I) * x.val.1 = 0 from zero_mul _)

theorem radial_one (x : Fan J) : radial (1, x) = x := by
  apply Subtype.ext
  exact Prod.ext (one_mul _) (funext fun _ ↦ one_mul _)

/-- The cone on a Cantor cube is contractible. -/
theorem fan_contractible (J : Type) : ContractibleSpace (Fan J) := by
  apply (contractible_iff_id_nullhomotopic _).mpr
  refine ⟨tip J, Homotopic.symm ?_⟩
  exact ⟨⟨⟨radial, continuous_radial⟩, radial_zero, radial_one⟩⟩

/-- Positive sublevels of height are connected neighbourhoods of the apex. -/
theorem sublevel_connected {t : I} (ht : 0 < t) :
    IsConnected {x : Fan J | height J false x < t} := by
  refine ⟨⟨tip J, ht⟩, isPreconnected_of_forall (tip J) fun x hx ↦ ?_⟩
  let f (s : I) := radial (s, x)
  have hc : Continuous f := continuous_radial.comp (continuous_id.prodMk continuous_const)
  refine ⟨range f, ?_, ⟨0, radial_zero _⟩, ⟨1, radial_one _⟩, isPreconnected_range hc⟩
  rintro _ ⟨s, rfl⟩
  exact lt_of_le_of_lt unitInterval.mul_le_right hx

end TopologyByExample.OrbitRepetition
