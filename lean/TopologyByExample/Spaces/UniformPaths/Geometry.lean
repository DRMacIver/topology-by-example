/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Index
public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Parallel turns and labelled spokes

In a product of the circle and five real lines we draw a spiral. Each turn has
a sequence of parallel copies converging to it. Labelled spokes connect the vertices
to a common point. At the limiting index the turns trace a circle and the spokes
fill out a lens. The two compact families together give a compact metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

/-- The circle parametrized modulo one. -/
abbrev Phase := AddCircle (1 : ℝ)

/-- Coordinates are phase, height, radius, two markers, and a label coordinate. -/
abbrev Ambient := Phase × ℝ × ℝ × ℝ × ℝ × ℝ

/-- One turn of the spiral or one of its parallel approximations. -/
def helix (p : (K × K) × I) : Ambient :=
  let s := rate p.1.1
  let q : Phase := (p.2.val : ℝ)
  (q, s / (1 + s * p.2.val), 0, dist q 0 * s, dist q 0 * s * rate p.1.2, 0)

/-- One labelled spoke from a vertex to a common endpoint. -/
def ray (p : Slot × I) : Ambient :=
  let u := p.2.val
  (0, rate p.1.val.1 * (1 - u), u, 0, 0, p.1.val.2.val * u * (1 - u))

lemma turn_denom (i : K) (t : I) : 0 < 1 + rate i * t.val :=
  add_pos_of_pos_of_nonneg one_pos (mul_nonneg (rate_nonneg i) t.property.1)

lemma continuous_mod : Continuous (fun t : ℝ => (t : Phase)) :=
  AddCircle.continuous_mk' _

lemma continuous_helix : Continuous helix := by
  have hq : Continuous fun p : (K × K) × I => (p.2.val : Phase) :=
    continuous_mod.comp continuous_snd.subtypeVal
  have hs : Continuous fun p : (K × K) × I => rate p.1.1 := by fun_prop
  exact hq.prodMk ((hs.div (continuous_const.add (hs.mul continuous_snd.subtypeVal))
    (fun p => (turn_denom p.1.1 p.2).ne')).prodMk (continuous_const.prodMk
      (((hq.dist continuous_const).mul hs).prodMk
        ((((hq.dist continuous_const).mul hs).mul (continuous_rate.comp continuous_fst.snd)).prodMk
          continuous_const))))

lemma continuous_ray : Continuous ray := by unfold ray; fun_prop

/-- The compact union of turns and spokes with the subspace metric. -/
abbrev X := ↥(range helix ∪ range ray)

instance : CompactSpace X :=
  isCompact_iff_compactSpace.mp ((isCompact_range continuous_helix).union
    (isCompact_range continuous_ray))

/-- Turn with index i and parallel parameter k. -/
def turn (i k : K) (t : I) : X := ⟨helix ((i, k), t), Or.inl ⟨_, rfl⟩⟩

/-- Spoke prescribed by its slot. -/
def spoke (p : Slot) (t : I) : X := ⟨ray (p, t), Or.inr ⟨_, rfl⟩⟩

lemma continuous_turn : Continuous (fun p : (K × K) × I => turn p.1.1 p.1.2 p.2) :=
  continuous_helix.subtype_mk _

lemma continuous_spoke : Continuous (fun p : Slot × I => spoke p.1 p.2) :=
  continuous_ray.subtype_mk _

lemma continuous_turn_at (i k : K) : Continuous (turn i k) :=
  continuous_turn.comp ((continuous_const (y := (i, k))).prodMk continuous_id)

lemma continuous_spoke_at (p : Slot) : Continuous (spoke p) :=
  continuous_spoke.comp (continuous_const.prodMk continuous_id)

lemma cases_X (x : X) : (∃ i k t, turn i k t = x) ∨ ∃ p t, spoke p t = x := by
  rcases x.property with ⟨⟨⟨i, k⟩, t⟩, h⟩ | ⟨⟨p, t⟩, h⟩
  · exact Or.inl ⟨i, k, t, Subtype.ext h⟩
  · exact Or.inr ⟨p, t, Subtype.ext h⟩

/-- Phase around the spiral. -/
def phase (x : X) : Phase := x.val.1

/-- Height above the limiting circle and lens. -/
def height (x : X) : ℝ := x.val.2.1

/-- Progress along a spoke, measured from the vertex. -/
def radius (x : X) : ℝ := x.val.2.2.1

@[fun_prop] lemma continuous_phase : Continuous phase := continuous_subtypeVal.fst

@[fun_prop] lemma continuous_height : Continuous height := continuous_subtypeVal.snd.fst

@[fun_prop] lemma continuous_radius : Continuous radius := continuous_subtypeVal.snd.snd.fst

@[simp] lemma phase_turn (i k : K) (t : I) : phase (turn i k t) = (t.val : Phase) := rfl

@[simp] lemma phase_spoke (p : Slot) (t : I) : phase (spoke p t) = 0 := rfl

lemma height_turn (i k : K) (t : I) :
    height (turn i k t) = rate i / (1 + rate i * t.val) := rfl

lemma height_spoke (p : Slot) (t : I) :
    height (spoke p t) = rate p.val.1 * (1 - t.val) := rfl

@[simp] lemma radius_turn (i k : K) (t : I) : radius (turn i k t) = 0 := rfl

@[simp] lemma radius_spoke (p : Slot) (t : I) : radius (spoke p t) = t.val := rfl

/-- The starting point of all turns at one index. -/
def vertex (i : K) := turn i ∞ 0

/-- The common endpoint of all spokes. -/
def hub := spoke (limitSlot 0) 1

lemma turn_zero (i k : K) : turn i k 0 = vertex i := by
  apply Subtype.ext
  simp [turn, helix, vertex]

lemma turn_one (n : ℕ) (k : K) : turn n k 1 = vertex (n + 1 : ℕ) := by
  apply Subtype.ext
  simp [turn, helix, vertex, AddCircle.coe_period]
  field_simp

lemma spoke_zero (p : Slot) : spoke p 0 = vertex p.val.1 := by
  apply Subtype.ext
  simp [spoke, ray, turn, helix, vertex]

lemma spoke_one (p : Slot) : spoke p 1 = hub := by
  apply Subtype.ext
  simp [hub, spoke, ray]

lemma turn_infty (k : K) (t : I) : turn ∞ k t = turn ∞ ∞ t := by
  apply Subtype.ext
  simp [turn, helix]

instance : Nontrivial X := ⟨vertex ∞, hub, fun h => by
  have := congrArg radius h
  simp [vertex, hub] at this⟩

/-- The spiral consisting of the limiting parallel at each finite turn. -/
def spiral := ⋃ n : ℕ, range (turn n ∞)

lemma spiral_preconnected : IsPreconnected spiral := by
  apply IsPreconnected.iUnion_of_chain
  · exact fun n => isPreconnected_range (continuous_turn_at n ∞)
  · exact fun n => ⟨vertex (n + 1 : ℕ), ⟨1, turn_one n ∞⟩, ⟨0, turn_zero _ ∞⟩⟩

/-- Middle parameter. -/
def half : I := ⟨1/2, by constructor <;> norm_num⟩

/-- Midpoint of a turn. -/
def centre (n : ℕ) (k : K) := turn n k half

end TopologyByExample.UniformPaths
