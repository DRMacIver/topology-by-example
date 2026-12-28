/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Absolute
public import TopologyByExample.Forcing.Capture.Steps.Branch.Interpreted

/-!
# Keeping a panel of tree guides in a larger model

If the two models agree on old countable data, the filters on the
levels still decide all subsets of the naturals. Every old region
test and label interpretation has the same meaning. Preservation of
the chain condition then keeps the entire record valid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureWide

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {S B Ω π D U R η c : ZFSet.{u}}

namespace CaptureGuides

/-- The ultrafilter test changes only with the set of reals. -/
theorem Ultra.lift (u : Ultra V U) (h : FixedCounts V W) : Ultra W U :=
  ⟨u.top, h.reals.symm ▸ u.sub, u.witness, u.inter, h.reals.symm ▸ u.ultra⟩

/-- Coherence, positivity, and the limit rules still hold for the old family. -/
theorem Family.lift_ground {P : (ZFSet.{u} → Prop) → Prop}
    (f : Family V S B Ω π P D) (h : FixedCounts V W) : Family W S B Ω π P D := by
  refine ⟨h.sub f.mem, ⟨?_, f.func.2⟩, fun _ ha ↦ (f.ultra _ ha).lift h,
    f.positive, f.pull, f.limits⟩
  rw [h.reals]
  intro z hz
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (f.func.1 hz)
  obtain ⟨hu, hs⟩ := (mem_powersetIn (powersetIn_mem omega_mem)).mp hu
  exact ZFSet.pair_mem_prod.mpr
    ⟨ha, (mem_powersetIn (h.sub (powersetIn_mem omega_mem))).mpr ⟨h.sub hu, hs⟩⟩

end CaptureGuides

namespace CaptureBranch

/-- Lift a whole panel without changing its guides or its tests. -/
theorem Panel.lift (p : Panel V Ω π S B U) (h : FixedCounts V W) : Panel W Ω π S B U :=
  ⟨h.sub p.mem, fun _ ha ↦ (p.family _ ha).lift_ground h, p.principal, p.covers⟩

/-- Accuracy also keeps the underlying region order ccc. -/
theorem Data.lift (d : Data V Ω U) (h : Accurate V W) : Data W Ω U := by
  obtain ⟨S, B, p⟩ := d.guides
  exact ⟨h.sub d.mem, (tall_iff h d.system.levels.mem).mpr d.system,
    S, B, p.lift h.toFixedCounts⟩

/-- The same sets are valid regions with the same marks. -/
theorem Data.valid_iff (d : Data V Ω U) (h : FixedCounts V W) :
    Valid W Ω U η R ↔ Valid V Ω U η R := by
  unfold Valid
  rw [regions_eq h d.system.levels]

/-- Interpreting a label is also absolute, including the default case. -/
theorem Data.means_iff (d : Data V Ω U) (h : FixedCounts V W) :
    Means W Ω U η c R ↔ Means V Ω U η c R := by
  unfold Means
  rw [d.valid_iff h, regions_eq h d.system.levels]

end CaptureBranch

end TopologyByExample.Forcing
