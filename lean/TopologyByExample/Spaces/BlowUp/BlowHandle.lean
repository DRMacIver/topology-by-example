/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowExterior
public import TopologyByExample.Spaces.BlowUp.BlowCylinder

/-!
# A sphere product and a blow-up

Given a marked ball, take the connected sum with a product of two
positive-dimensional spheres. Blow up the top cell of the joining
cylinder. Both ends avoid this cell, so both have canonical lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BlowUp

open CWComplexes CWConnectedSum

variable {X : Type} [TopologicalSpace X] {m : ℕ}

/-- The choices for taking a connected sum with a sphere product and
blowing up a cell in the joining cylinder. -/
structure Handle (b : Ball X (m + 1)) (k l : ℕ) where
  /-- Dimension of the first sphere is positive. -/
  first : 0 < k
  /-- Dimension of the second sphere is positive. -/
  second : 0 < l
  /-- The sphere dimensions add to the real dimension of the ball. -/
  dim : k + l = 2 * (m + 1)
  /-- Real parametrization of the original ball. -/
  a : CellAttach X (exterior b) (k + l)
  /-- The two centers coincide. -/
  center : a.center = centre b
  /-- The connected sum has a CW structure. -/
  sum_cw : CWComplexSpace (CWConnectedSum.Space a (productAttach k l))
  /-- A marked ball on the sum. -/
  c : Ball (CWConnectedSum.Space a (productAttach k l)) (m + 1)
  /-- A finite cell decomposition outside this ball. -/
  outside : Outside c
  /-- The first end avoids the open ball. -/
  left : ∀ x, leftEnd a (productAttach k l) x ∉ inside c
  /-- The second end avoids the open ball. -/
  right : ∀ y, rightEnd a (productAttach k l) y ∉ inside c

namespace Handle

variable {b : Ball X (m + 1)} {k l : ℕ} (h : Handle b k l)

/-- The connected sum before blowing up. -/
abbrev C := CWConnectedSum.Space h.a (productAttach k l)

/-- The blow-up of the connected sum. -/
abbrev T := BlowUp.Space h.c

/-- The second end as a subspace of the blow-up. -/
def lift : C(axes k l, h.T) :=
  ⟨fun y ↦ ⟨(rightEnd h.a (productAttach k l) y, origin _), Or.inl ⟨h.right y, rfl⟩⟩,
    ((rightEnd h.a (productAttach k l)).continuous.prodMk continuous_const).subtype_mk _⟩

theorem down_lift (y : axes k l) :
    down h.c (h.lift y) = rightEnd h.a (productAttach k l) y := rfl

section Construction

variable [T2Space X] (o : Outside b)

private theorem attachment {d : ℕ} (hd : d = 2 * (m + 1)) (p : Boundary d) :
    ∃ a : CellAttach X (exterior b) d, a.center = centre b ∧
      (∀ u, o.decomposition.dim (o.decomposition.label (endpoint a u)) < d) ∧
      o.decomposition.dim (o.decomposition.label (endpoint a p)) = 0 := by
  subst d
  exact ⟨o.attach p, o.attach_center p, o.endpoint_lower p, o.endpoint_vertex p⟩

/-- A marked exterior with no higher cells gives the required choices
for every pair of positive dimensions with the correct sum. -/
theorem existence (ho : ∀ i, o.d i ≤ 2 * (m + 1)) (hk : 0 < k) (hl : 0 < l)
    (hd : k + l = 2 * (m + 1)) : Nonempty (Handle b k l) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hl
  have : NeZero k := ⟨hk.ne'⟩
  have : Finite o.ι := o.finite
  let p := diskCorner k (j + 1)
  obtain ⟨a, ha, hf, hp⟩ := attachment o hd p
  let g := axisCells hk hl
  have hg : ∀ u, g.dim (g.label (endpoint (productAttach k (j + 1)) u)) < k + (j + 1) :=
    fun _ ↦ axisCells_bound hk hl _
  have hq : g.dim (g.label (endpoint (productAttach k (j + 1)) p)) = 0 := by
    rw [show endpoint (productAttach k (j + 1)) p = poles _ _ from Subtype.ext
      (ray_diskCorner k (j + 1))]
    exact axisCells_vertex hk hl
  obtain ⟨hw, c, ⟨e⟩, h₁, h₂⟩ := cylinder_ball (d := k + j) a (productAttach k (j + 1))
    o.decomposition g p (Nat.add_pos_left hk _) hf hg hp hq
    (fun i ↦ (ho i).trans_eq hd.symm) (fun i ↦ (axisCells_bound hk hl i).le) hd
  exact ⟨⟨hk, hl, hd, a, ha, hw, c, e, h₁, h₂⟩⟩

/-- Choose a marked cylinder in the connected sum. -/
def ofOutside (ho : ∀ i, o.d i ≤ 2 * (m + 1)) (hk : 0 < k) (hl : 0 < l)
    (hd : k + l = 2 * (m + 1)) : Handle b k l :=
  Classical.choice (existence o ho hk hl hd)

end Construction
end Handle
end TopologyByExample.BlowUp
