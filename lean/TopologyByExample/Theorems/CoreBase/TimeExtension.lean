/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Branching
public import Mathlib.Topology.Homotopy.Equiv

/-!
# Enlarging the time coordinate of the marked grid

At each time up to three allow an arbitrary subspace of a fixed pointed space.
The distinguished point gives the old copy at every time. For instance one may
add a comb at one interior time, or allow the whole space up to the final interval.
The additional coordinate is independent of the vertex, grid and tag.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CoreBase

/-- Extra coordinates allowed at each time. -/
structure TimeExtension (Z : Type) where
  /-- The old copy of the grid uses this coordinate. -/
  root : Z
  /-- Available coordinates at time `t`. -/
  fibre : ℝ → Set Z
  /-- The original grid is retained. -/
  mem : ∀ t, root ∈ fibre t
  /-- Beyond time three the extension adds no points. -/
  late : ∀ t, 3 < t → ∀ z ∈ fibre t, z = root

namespace TimeExtension

variable {F Z : Type} (E : TimeExtension Z) {v : F × Grid} {P C Q : Bool}

/-- The new time grid as a subspace of the product. -/
abbrev Space (v : F × Grid) (P C Q : Bool) :=
  {x : CoreBase.Space v P C Q × Z // x.2 ∈ E.fibre x.1.time}

/-- The old time grid inside the enlarged one. -/
def incl (x : CoreBase.Space v P C Q) : E.Space v P C Q := ⟨(x, E.root), E.mem x.time⟩

/-- Attach the whole pointed space at just one time. -/
def atTime (z : Z) (t : ℝ) (ht : t ≤ 3) : TimeExtension Z where
  root := z
  fibre s := {w | s = t ∨ w = z}
  mem _ := Or.inr rfl
  late _ hs _ hw := hw.resolve_left (ne_of_gt (ht.trans_lt hs))

variable [TopologicalSpace F] [TopologicalSpace Z]

/-- A single contraction preserving the sets of available coordinates at every time. -/
def Contracts : Prop :=
  ∃ H : Homotopy (ContinuousMap.id Z) (ContinuousMap.const Z E.root),
    ∀ t z, z ∈ E.fibre t → ∀ u : I, H (u, z) ∈ E.fibre t

/-- A contraction relative to the distinguished point works for a single attachment. -/
theorem contracts_atTime {z : Z} {t : ℝ} (ht : t ≤ 3)
    (H : Homotopy (ContinuousMap.id Z) (ContinuousMap.const Z z))
    (h : ∀ u : I, H (u, z) = z) : (atTime z t ht).Contracts := by
  refine ⟨H, ?_⟩
  rintro s w (hs | rfl) u
  · exact Or.inl hs
  · exact Or.inr (h u)

theorem continuous_incl :
    Continuous (E.incl : CoreBase.Space v P C Q → E.Space v P C Q) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

theorem continuous_proj :
    Continuous (fun x : E.Space v P C Q ↦ x.val.1) :=
  continuous_subtypeVal.fst

omit [TopologicalSpace F] [TopologicalSpace Z] in
/-- The final interval still has single-point time fibres when so prescribed. -/
theorem whisker_unique (hQ : Q = true) {x y : E.Space v P C Q}
    (hx : 3 < x.val.1.time) (he : x.val.1.time = y.val.1.time) : x = y :=
  Subtype.ext (Prod.ext (CoreBase.Space.whisker_unique hQ hx he)
    ((E.late _ hx _ x.property).trans (E.late _ (hx.trans_eq he) _ y.property).symm))

end TimeExtension

end TopologyByExample.CoreBase
