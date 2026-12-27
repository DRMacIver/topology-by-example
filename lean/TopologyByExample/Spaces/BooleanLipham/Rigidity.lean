/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Displacement
import TopologyByExample.Spaces.TinyBundle002

/-!
# All continuous injections are translations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable {D : Set (Set X)} {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}

variable {T : Stage → Task D} {p : Stage → Entry X}
  {a : Stage} {x : Coordinate → X}

/-- Connectedness turns the coordinatewise cardinal bound into rigidity.
No surjectivity or continuity of the inverse is needed. -/
theorem Process.rigid [PolishSpace X] [IsTopologicalAddGroup X]
    (s : Process f d T p) (w : Wall f) (ht : Surjective T)
    (hb : IsTopologicalBasis D) (hd : DenseRange d)
    (e : built d p univ → built d p univ) (hi : Injective e) (hc : Continuous e) :
    ∀ x, e x = x + e 0 := by
  have : PreconnectedSpace (built d p univ) :=
    isPreconnected_iff_preconnectedSpace.mp (s.connected ht hd)
  intro x
  refine Subtype.ext (funext fun i ↦ ?_)
  let δ (z : built d p univ) := (e z).val i + z.val i
  have h : Continuous δ := ((continuous_apply i).comp (continuous_subtypeVal.comp hc)).add
    ((continuous_apply i).comp continuous_subtypeVal)
  have he : δ x = δ 0 := by
    by_contra hn
    exact (s.small_shift w ht hb hd e hi hc i).not_ge
      (VanMill.large_connected (isPreconnected_range h) (mem_range_self x) (mem_range_self 0) hn)
  change (e x).val i + x.val i = (e 0).val i + 0 at he
  change (e x).val i = x.val i + (e 0).val i
  rw [add_zero] at he
  rw [add_comm, ← he, w.cancel]

end TopologyByExample.BooleanLipham
