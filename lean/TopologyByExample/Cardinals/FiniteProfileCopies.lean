/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.FiniteProfileWave2
public import TopologyByExample.Cardinals.LeafBundle003

/-!
# Finite profiles of two copies of small finite spaces

The sizes and unfloored profiles (size, weight, density, Lindelöf degree, spread, extent) of two
copies, `Bool × X`, of the four-point crown and of the open extension of a point, the profiles
computed from the product of their specialization tables.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Sizes

open Cardinal

/-- Two copies of the four-point crown have eight points. -/
theorem twoCopiesFourPointCrown : #(Bool × FourPointCrown) = 8 := by
  rw [mk_prod, lift_id, lift_id, mk_bool, fourPointCrown]
  norm_num

/-- Two copies of the open extension of a point have four points. -/
theorem twoCopiesOnePointOpenExtension : #(Bool × OpenExtension Unit) = 4 := by
  rw [mk_prod, lift_id, lift_id, mk_bool, onePointOpenExtension]
  norm_num

end TopologyByExample.Cardinals.Sizes

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

/-- Two copies of the four-point crown. -/
theorem twoCopiesFourPointCrown : Profile (Bool × FourPointCrown) 8 8 4 4 4 4 := by
  have := FourPointCrown.t0Space
  exact ((Table.discrete Bool).prod crown).profile_t0
    ![(false, (true, false)), (false, (true, true)), (true, (true, false)), (true, (true, true))]
    ![(false, (false, false)), (false, (false, true)), (true, (false, false)),
      (true, (false, true))]
    ![(false, (true, false)), (false, (true, true)), (true, (true, false)), (true, (true, true))]
    (fun i ↦ if i.1 then (if i.2.2 then 3 else 2) else (if i.2.2 then 1 else 0))
    (by decide +kernel)

/-- Two copies of the open extension of a point. -/
theorem twoCopiesOnePointOpenExtension : Profile (Bool × OpenExtension Unit) 4 4 2 2 2 2 :=
  ((Table.discrete Bool).prod (Table.discrete Unit).openExtension).profile_t0
    ![(false, some ()), (true, some ())] ![(false, none), (true, none)]
    ![(false, none), (true, none)] (fun i ↦ if i.1 then 1 else 0) (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored
