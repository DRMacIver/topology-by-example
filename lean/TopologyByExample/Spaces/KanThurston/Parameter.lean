/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Fence
public import TopologyByExample.Spaces.KanThurston.Walk
public import TopologyByExample.Spaces.KanThurston.Twist
public import TopologyByExample.Spaces.KanThurston.Height

/-!
# Finite parameter orders for labelled walks

A walk by comparable pairs gives a monotone map from a finite
contractible order. The label at each vertex is the transport from
the start. For a loop of infinite order, left multiplication on the
group of labels supplies the required auxiliary states.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

variable {H G : Type} [PartialOrder H] [Group G]

/-- A finite contractible parameter order, with a map and its accumulated labels. -/
structure Parameter (L : Flat H G) (x y : H) (g : G) where
  /-- The parameter order. -/
  J : Type
  [order : PartialOrder J]
  [finite : Finite J]
  [top : TopologicalSpace J]
  [upper : Topology.IsUpperSet J]
  [contractible : ContractibleSpace J]
  /-- The initial vertex. -/
  l : J
  /-- The terminal vertex. -/
  r : J
  /-- The monotone path. -/
  path : J →o H
  /-- The specified initial value. -/
  start : path l = x
  /-- The specified terminal value. -/
  finish : path r = y
  /-- Accumulated labels. -/
  d : J → G
  /-- Each edge preserves the accumulated labels. -/
  primitive : (L.pull path).Primitive l d
  /-- The final label is the prescribed element. -/
  total : d r = g

attribute [instance] Parameter.order Parameter.finite Parameter.top Parameter.upper
  Parameter.contractible

namespace Parameter

variable {L : Flat H G} {x y z m : H} {g : G}

/-- One vertex for the constant walk. -/
def single (L : Flat H G) (x : H) : Parameter L x x 1 where
  J := Unit
  upper := ⟨Subsingleton.elim _ _⟩
  contractible := ⟨⟨ContinuousMap.HomotopyEquiv.refl Unit⟩⟩
  l := ()
  r := ()
  path := OrderHom.const Unit x
  start := rfl
  finish := rfl
  d := fun _ ↦ 1
  primitive := ⟨rfl, fun _ _ h ↦ by
    change 1 = L.step (le_refl x) * 1
    rw [L.unit, one_mul]⟩
  total := rfl

/-- Append a peak, transporting first upwards and then back down. -/
def append (p : Parameter L x y g) (hy : y ≤ m) (hz : z ≤ m) :
    Parameter L x z ((L.step hz)⁻¹ * (L.step hy * g)) where
  J := Peak p.r
  contractible := (Peak.equiv p.r).contractibleSpace_iff.mpr p.contractible
  l := .left p.l
  r := .right ()
  path := Peak.extend p.r p.path z m (p.finish.trans_le hy) hz
  start := p.start
  finish := rfl
  d := Peak.values p.r p.path z m (p.finish.trans_le hy) hz L p.d
  primitive := Peak.primitive p.r p.path z m (p.finish.trans_le hy) hz L p.primitive
  total := by
    change _⁻¹ * (L.step (p.finish.le.trans hy) * p.d p.r) = _
    have e {a b : H} (h : a = b) : L.step h.le = 1 := by
      subst b
      exact L.unit _
    rw [p.total, L.comp p.finish.le hy, e p.finish, mul_one]

/-- Realise a walk on a finite contractible parameter order. -/
theorem exists_of_walk (w : L.Walk x y g) : Nonempty (Parameter L x y g) := by
  induction w with
  | refl => exact ⟨single L x⟩
  | up _ h ih =>
    obtain ⟨p⟩ := ih
    have a := p.append h le_rfl
    rw [L.unit, inv_one, one_mul] at a
    exact ⟨a⟩
  | down _ h ih =>
    obtain ⟨p⟩ := ih
    have a := p.append le_rfl h
    rw [L.unit, one_mul] at a
    exact ⟨a⟩

/-- A loop of infinite order acts by a translation on its label group. -/
def rising (p : Parameter L x x g) (hg : ¬ IsOfFinOrder g) : RisingLoop p.J H G where
  l := p.l
  r := p.r
  b := x
  path := p.path
  start := p.start
  finish := p.finish
  lift := L.map (MulAction.toPermHom G G)
  deck j := MulAction.toPermHom G G (p.d j)
  primitive := by
    constructor
    · simp only [p.primitive.1, map_one]
    intro a b h
    simp only [p.primitive.2 h, map_mul]
    rfl
  height := (exists_height hg).choose
  rise k := by
    rw [p.total]
    exact (exists_height hg).choose_spec k

end Parameter

end TopologyByExample.KanThurston
