/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Parts
public import TopologyByExample.Theorems.PL.Motion.Band
public import TopologyByExample.Theorems.PL.Split
import Mathlib.Tactic.Linarith

/-!
# A closed tube about an edge of the order complex

Split both sides of a cover. The signed coordinates combine into
one real position, and the two transverse coordinates give the fibres
of a closed band. The tube is cut out by the sum of the weights of the
two endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample TopologyByExample.PL.Directions

namespace TopologyByExample.PL.Edge

variable {P : Type*} [PartialOrder P] [Fintype P] {p q : P}

local notation "R" => McCord.Realization P

/-- The closed neighbourhood carrying the slide along an edge. -/
def tube (p q : P) : Set R := {x | threshold ≤ x.weight p + x.weight q}

theorem isClosed_tube (p q : P) : IsClosed (tube p q) :=
  isClosed_le continuous_const
    ((McCord.Realization.continuous_weight p).add (McCord.Realization.continuous_weight q))

instance (p q : P) : CompactSpace (tube p q) := by
  have : CompactSpace R := McCord.compactSpace_realization
  exact isCompact_iff_compactSpace.mp (isClosed_tube p q).isCompact

theorem tube_pos {x : R} (hx : x ∈ tube p q) : 0 < x.weight p + x.weight q :=
  threshold_pos.trans_le hx

/-- Splittings at the two ends of a cover. -/
structure Chart (p q : P) where
  /-- There is no intervening vertex of the poset. -/
  cover : p ⋖ q
  /-- Extend the weight at p through the upper end q. -/
  lo : Split (Iio q) p (Iio p)
  /-- Extend the weight at q through the lower end p. -/
  hi : Split (Ioi p) q (Ioi q)

namespace Chart

variable (e : Chart p q)

/-- The signed coordinate corresponding to the weight of p. -/
def left (x : R) := e.lo.pos (below x q)

/-- The signed coordinate corresponding to the weight of q. -/
def right (x : R) := e.hi.pos (above x p)

/-- Position along the extended edge. -/
def position (x : R) := travel (e.left x) (e.right x)

/-- The remaining coordinates at both ends. -/
def transverse (x : R) : CrossSection p q :=
  (e.lo.side (below x q), e.hi.side (above x p))

theorem continuous_position : Continuous e.position :=
  (e.hi.continuous_pos.comp (continuous_above _)).sub (continuous_const.mul
    ((e.lo.continuous_pos.comp (continuous_below _)).min continuous_const))

theorem continuous_transverse : Continuous e.transverse :=
  (e.lo.continuous_side.comp (continuous_below _)).prodMk
    (e.hi.continuous_side.comp (continuous_above _))

theorem weight_left (x : R) : max (e.left x) 0 = x.weight p :=
  (e.lo.axis _).trans (below_wt x e.cover.lt)

theorem weight_right (x : R) : max (e.right x) 0 = x.weight q :=
  (e.hi.axis _).trans (above_wt x e.cover.lt)

theorem diamond {x : R} (hx : x ∈ tube p q) :
    |e.left x| + |e.right x| = length (e.transverse x) := by
  unfold left right length transverse
  dsimp only
  linarith only [e.lo.mass_eq (below x q), e.hi.mass_eq (above x p),
    split_mass e.cover (tube_pos hx)]

theorem read {x : R} (hx : x ∈ tube p q) :
    depth (length (e.transverse x)) (e.position x) = x.weight p + x.weight q ∧
      length (e.transverse x) - |e.position x| = e.left x ∧
      length (e.transverse x) - |length (e.transverse x) - e.position x| = e.right x := by
  rw [← e.weight_left x, ← e.weight_right x]
  exact unfold_travel (e.diamond hx) (by rw [e.weight_left, e.weight_right]; exact tube_pos hx)

/-- Coordinates of the tube in a closed band. -/
def coords (x : tube p q) : band p q :=
  ⟨(e.transverse x.val, e.position x.val), by
    change threshold ≤ depth (length (e.transverse x.val)) (e.position x.val)
    rw [(e.read x.property).1]
    exact x.property⟩

theorem continuous_coords : Continuous e.coords :=
  Continuous.subtype_mk
    ((e.continuous_transverse.prodMk e.continuous_position).comp continuous_subtypeVal) _

theorem coords_injective : Injective e.coords := by
  rintro ⟨x, hx⟩ ⟨y, hy⟩ h
  have h₂ : e.transverse x = e.transverse y := congrArg (fun z ↦ z.val.1) h
  have h₁ : e.position x = e.position y := congrArg (fun z ↦ z.val.2) h
  obtain ⟨-, hl, hr⟩ := e.read hx
  rw [h₁, h₂] at hl hr
  have hv := e.lo.inj (hl.symm.trans (e.read hy).2.1) (congrArg Prod.fst h₂)
  have hw := e.hi.inj (hr.symm.trans (e.read hy).2.2) (congrArg Prod.snd h₂)
  refine Subtype.ext (Subtype.ext (funext fun i ↦ ?_))
  change x.weight i = y.weight i
  rw [← split_weight e.cover (tube_pos hx), ← split_weight e.cover (tube_pos hy), hv, hw]

theorem coords_surjective : Surjective e.coords := by
  rintro ⟨⟨⟨l, r⟩, u⟩, hu⟩
  change threshold ≤ depth (length (l, r)) u at hu
  obtain ⟨a, b, hd, hm, ht⟩ := exists_weights (threshold_pos.trans_le hu)
  obtain ⟨v, hv, hv'⟩ := e.lo.onto a l
  obtain ⟨w, hw, hw'⟩ := e.hi.onto b r
  have h₁ : v.mass + w.mass = 1 := by
    rw [← e.lo.mass_eq, ← e.hi.mass_eq, hv, hv', hw, hw']
    change |a| + |b| = 1 - l.mass - r.mass at hd
    linarith only [hd]
  have h₂ : threshold ≤ v.wt p + w.wt q := by
    rw [← e.lo.axis, ← e.hi.axis, hv, hw, hm]
    exact hu
  obtain ⟨x, hx, hx'⟩ := exists_parts e.cover v w h₁ (threshold_pos.trans_le h₂)
  have h : x ∈ tube p q := by
    rw [← hx, ← hx', below_wt x e.cover.lt, above_wt x e.cover.lt] at h₂
    exact h₂
  refine ⟨⟨x, h⟩, Subtype.ext ?_⟩
  change (e.transverse x, e.position x) = ((l, r), u)
  unfold transverse position left right
  rw [hx, hx', hv, hv', hw, hw', ht]

/-- A homeomorphism to the band, obtained by reading both sides. -/
def homeomorph : tube p q ≃ₜ band p q :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective e.coords ⟨e.coords_injective, e.coords_surjective⟩)
    e.continuous_coords

end Chart

end TopologyByExample.PL.Edge
