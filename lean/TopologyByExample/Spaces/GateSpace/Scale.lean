/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Maps

/-!
# Radial contraction

Decreasing the radius preserves every inequality on a gate. Scaling
the radius thus gives a continuous contraction to the apex. The scale
can be chosen as a continuous function of the starting point and time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace

open Gate

variable {B : Type} [TopologicalSpace B] {π : C(B, Parameters)}

/-- Decrease the radius without changing the represented direction. -/
def Raw.scale (x : Raw π) (t : I) : Raw π where
  r := x.r * t
  h := x.h
  b := x.b
  w := x.w
  rad := ⟨mul_nonneg x.rad.1 t.property.1,
    (mul_le_of_le_one_right x.rad.1 t.property.2).trans x.rad.2⟩
  ht := x.ht
  wt := x.wt
  bound h := (mul_le_of_le_one_right x.rad.1 t.property.2).trans (x.bound h)
  full := x.full
  large h h' i hi := ⟨(x.large h h' i hi).1,
    (mul_le_of_le_one_right x.rad.1 t.property.2).trans (x.large h h' i hi).2⟩
  pair := x.pair

variable [MetrizableSpace B] [SecondCountableTopology B]

/-- Radial scaling by a number in the unit interval. -/
def scale (x : X π) (t : I) : X π := place ((raw x).scale t)

theorem radius_scale (x : X π) (t : I) : radius (scale x t) = radius x * t := radius_place _

theorem scale_le (x : X π) (t : I) : radius (scale x t) ≤ radius x :=
  (radius_scale x t).trans_le (mul_le_of_le_one_right (radius_mem _).1 t.property.2)

@[simp] theorem scale_one (x : X π) : scale x 1 = x := by
  refine Subtype.ext (Eq.trans ?_ (encode_raw x))
  change ((raw x).scale 1).encode = (raw x).encode
  simp only [Raw.encode, Raw.scale, Icc.coe_one, mul_one]

variable [Nonempty B]

@[simp] theorem scale_zero (x : X π) : scale x 0 = apex π := by
  rw [← radius_eq_zero_iff, radius_scale, Icc.coe_zero, mul_zero]

theorem continuous_scale (π : C(B, Parameters)) :
    Continuous (fun z : X π × I ↦ scale z.1 z.2) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  let f := fun z : X π × I ↦ (raw z.1).scale z.2
  have hx (h : 0 < (f z).r) : z.1 ≠ apex π :=
    (radius_pos_iff _).mp (h.trans_le
      (mul_le_of_le_one_right (radius_mem z.1).1 z.2.property.2))
  refine continuousAt_place (f := f)
    (((continuous_radius π).comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).continuousAt ?_ ?_ ?_
  · exact fun h ↦ (continuousAt_height (hx h)).comp continuousAt_fst
  · exact fun h h' ↦ (continuousAt_base (hx h) h').comp continuousAt_fst
  · exact fun h hh hh' i ↦ (continuousAt_label i (hx h) hh hh').comp continuousAt_fst

end TopologyByExample.GateSpace
