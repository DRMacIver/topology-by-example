/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import TopologyByExample.Theorems.OrderDuality.LinkCheck
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting stars in a regular covering of posets

The points comparable with a fixed point project bijectively to those
comparable with its image. The inverse respects order within this star.
Thus simplices through a marked vertex lift uniquely to a given sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FinitePoset.Dual

open TopologyByExample.FiniteT0.Lefschetz (Chain)

variable {P Q G : Type*} [PartialOrder P] [PartialOrder Q] {π : P → Q}

/-- The two unique lifting properties for edges. -/
structure OrderCover (π : P → Q) : Prop where
  /-- Projection preserves order. -/
  mono : Monotone π
  /-- Lift from the lower endpoint. -/
  up : ∀ x y, π x ≤ y → ∃! z, x ≤ z ∧ π z = y
  /-- Lift from the upper endpoint. -/
  down : ∀ x y, y ≤ π x → ∃! z, z ≤ x ∧ π z = y

namespace OrderCover

section Topological

variable [TopologicalSpace P] [Topology.IsUpperSet P] [TopologicalSpace Q]
  [Topology.IsUpperSet Q] [Group G] [MulAction G P]

theorem regular (hp : IsQuotientCoveringMap π G) : OrderCover π := by
  have mono : Monotone π := fun _ _ h ↦
    IsUpperSet.specializes_iff_le.mp ((IsUpperSet.specializes_iff_le.mpr h).map hp.continuous)
  have sm (g : G) : Monotone (fun x : P ↦ g • x) := fun _ _ h ↦
    IsUpperSet.specializes_iff_le.mp
      ((IsUpperSet.specializes_iff_le.mpr h).map (hp.continuous_const_smul g))
  have inj (x : P) : InjOn π (Ici x) := by
    obtain ⟨U, hu, disj⟩ := hp.disjoint x
    have sub : Ici x ⊆ U := fun y hy ↦ (IsUpperSet.specializes_iff_le.mpr hy).mem_open
      isOpen_interior (mem_interior_iff_mem_nhds.mpr hu) |> interior_subset
    intro a ha b hb eq
    obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp eq
    have hg := disj g ⟨_, ⟨b, sub hb, rfl⟩, sub ha⟩
    simp [hg]
  have up (x : P) (y : Q) (h : π x ≤ y) : ∃! z, x ≤ z ∧ π z = y := by
    have ho : IsOpen (π '' Ici x) := hp.isCoveringMap.isOpenMap _ <|
      IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
    obtain ⟨z, hz, eq⟩ := IsUpperSet.isOpen_iff_isUpperSet.mp ho h
      (mem_image_of_mem π (self_mem_Ici))
    exact ⟨z, ⟨hz, eq⟩, fun w hw ↦ inj x hw.1 hz (hw.2.trans eq.symm)⟩
  refine ⟨mono, up, fun x y h ↦ ?_⟩
  obtain ⟨u, rfl⟩ := hp.surjective y
  obtain ⟨v, ⟨hu, hv⟩, _⟩ := up u (π x) h
  obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp hv.symm
  refine ⟨g • u, ⟨sm g hu, hp.map_smul g⟩, fun w hw ↦ ?_⟩
  obtain ⟨k, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp hw.2
  have eq := inj (k • u) hw.1 (sm k hu) ((hp.map_smul g).trans (hp.map_smul k).symm)
  exact congrArg (fun a : G ↦ a • u) (hp.isCancelSMul.right_cancel' k g v eq.symm)

end Topological

variable (h : OrderCover π)

include h in
theorem strict : StrictMono π := by
  intro x y xy
  refine lt_of_le_of_ne (h.mono xy.le) fun eq ↦ xy.ne ?_
  exact (h.up x (π y) (h.mono xy.le)).unique ⟨le_rfl, eq⟩ ⟨xy.le, rfl⟩

/-- The distinguished lift, with an arbitrary value off the star. -/
def lift (x : P) (y : Q) : P := by
  classical
  exact if u : π x ≤ y then (h.up x y u).exists.choose
    else if d : y ≤ π x then (h.down x y d).exists.choose else x

theorem lift_up (x : P) (y : Q) (u : π x ≤ y) : x ≤ h.lift x y ∧ π (h.lift x y) = y := by
  rw [lift, dite_eq_left u]
  exact (h.up x y u).exists.choose_spec

theorem lift_down (x : P) (y : Q) (d : y ≤ π x) : h.lift x y ≤ x ∧ π (h.lift x y) = y := by
  by_cases u : π x ≤ y
  · obtain rfl := d.antisymm u
    have eq := (h.up x (π x) le_rfl).unique (h.lift_up x _ le_rfl) ⟨le_rfl, rfl⟩
    rw [eq]
    exact ⟨le_rfl, rfl⟩
  rw [lift, dite_eq_right u, dite_eq_left d]
  exact (h.down x y d).exists.choose_spec

theorem lift_proj {x y : P} (rel : x ≤ y ∨ y ≤ x) : h.lift x (π y) = y := by
  rcases rel with u | d
  · exact (h.up x _ (h.mono u)).unique (h.lift_up x _ (h.mono u)) ⟨u, rfl⟩
  · exact (h.down x _ (h.mono d)).unique (h.lift_down x _ (h.mono d)) ⟨d, rfl⟩

theorem proj_lift {x : P} {y : Q} (rel : π x ≤ y ∨ y ≤ π x) : π (h.lift x y) = y :=
  rel.elim (fun u ↦ (h.lift_up _ _ u).2) fun d ↦ (h.lift_down _ _ d).2

theorem lift_le {x : P} {a b : Q} (ha : π x ≤ a ∨ a ≤ π x) (hb : π x ≤ b ∨ b ≤ π x)
    (ab : a ≤ b) : h.lift x a ≤ h.lift x b := by
  rcases ha with u | d
  · obtain ⟨z, ⟨hz, eq⟩, _⟩ := h.up (h.lift x a) b ((h.proj_lift (Or.inl u)).le.trans ab)
    rwa [← (h.up x b (u.trans ab)).unique ⟨(h.lift_up x a u).1.trans hz, eq⟩
      (h.lift_up x b (u.trans ab))]
  rcases hb with v | e
  · exact (h.lift_down x a d).1.trans (h.lift_up x b v).1
  obtain ⟨z, ⟨hz, eq⟩, _⟩ := h.down (h.lift x b) a (ab.trans (h.proj_lift (Or.inr e)).ge)
  rwa [← (h.down x a d).unique ⟨hz.trans (h.lift_down x b e).1, eq⟩ (h.lift_down x a d)]

variable {j k : ℕ}

open Classical in
/-- The image of a simplex has the same number of vertices. -/
def push (s : Chain P k) : Chain Q k where
  carrier := s.carrier.image π
  isChain := by
    intro a ha b hb _
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hb
    exact (s.isChain.total hx hy).imp (fun u ↦ h.mono u) fun d ↦ h.mono d
  card_eq := by
    rw [Finset.card_image_iff.mpr, s.card_eq]
    intro x hx y hy eq
    rcases (s.isChain.total hx hy) with u | d
    · exact u.eq_or_lt.resolve_right fun lt ↦ (h.strict lt).ne eq
    · exact (d.eq_or_lt.resolve_right fun lt ↦ (h.strict lt).ne eq.symm).symm

theorem mem_push {s : Chain P k} {x : P} (hx : x ∈ s.carrier) :
    π x ∈ (h.push s).carrier := by
  classical
  exact Finset.mem_image_of_mem π hx

theorem push_sub {s : Chain P j} {t : Chain P k} (sub : s.carrier ⊆ t.carrier) :
    (h.push s).carrier ⊆ (h.push t).carrier := by
  classical
  exact Finset.image_mono π sub

theorem reflect {s : Chain P j} {t : Chain P k} {x : P} (hs : x ∈ s.carrier)
    (ht : x ∈ t.carrier) (sub : (h.push s).carrier ⊆ (h.push t).carrier) :
    s.carrier ⊆ t.carrier := by
  classical
  intro a ha
  obtain ⟨b, hb, eq⟩ := Finset.mem_image.mp (sub (h.mem_push ha))
  rw [← h.lift_proj (s.isChain.total hs ha), ← eq, h.lift_proj (t.isChain.total ht hb)]
  exact hb

theorem inj_star (x : P) : InjOn (h.push (k := k)) {s | x ∈ s.carrier} := by
  intro s hs t ht eq
  apply Chain.ext
  exact Finset.Subset.antisymm (h.reflect hs ht (by rw [eq])) (h.reflect ht hs (by rw [eq]))

theorem lift_simplex {x : P} {s : Chain Q k} (hx : π x ∈ s.carrier) :
    ∃ t : Chain P k, x ∈ t.carrier ∧ h.push t = s := by
  classical
  have ret (a : Q) (ha : a ∈ s.carrier) : π (h.lift x a) = a :=
    h.proj_lift (s.isChain.total hx ha)
  let t := s.carrier.image (h.lift x)
  have chain : IsChain (· ≤ ·) (t : Set P) := by
    intro a ha b hb _
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hb
    have l := s.isChain.total hx hu
    have r := s.isChain.total hx hv
    exact (s.isChain.total hu hv).imp (h.lift_le l r) (h.lift_le r l)
  have card : t.card = k := by
    rw [show t = _ from rfl, Finset.card_image_iff.mpr, s.card_eq]
    intro a ha b hb eq
    exact (ret _ ha).symm.trans ((congrArg π eq).trans (ret _ hb))
  refine ⟨⟨t, chain, card⟩, Finset.mem_image.mpr ⟨π x, hx, h.lift_proj (Or.inl le_rfl)⟩, ?_⟩
  apply Chain.ext
  change t.image π = s.carrier
  unfold t
  rw [Finset.image_image, Function.comp_def, Finset.image_congr (g := id) ret, Finset.image_id]

open LinkCheck

include h in
/-- A pair of elimination orders on a link works unchanged at any lift. -/
theorem lift_resolved (x : P) (base : Resolved (π x)) : Resolved x := by
  obtain ⟨s, fin, first, second⟩ := base
  let t := {r : Chain P 3 | x ∈ r.carrier ∧ h.push r ∈ s}
  have sub : MapsTo h.push t s := fun _ hr ↦ hr.2
  have inj : InjOn h.push t := (h.inj_star x).mono fun _ hr ↦ hr.1
  refine ⟨t, Set.Finite.of_injOn sub inj fin, first.pull h.push sub inj ?_,
    second.pull h.push ?_ ((h.inj_star x).mono fun _ hr ↦ hr.1) ?_⟩
  · intro a r hr hit
    obtain ⟨b, hb, rfl⟩ := h.lift_simplex (x := x) (s := a) (hit (h.mem_push hr.1))
    exact ⟨b, h.reflect hr.1 hb hit, fun _ _ u ↦ h.push_sub u⟩
  · rintro r ⟨hx, no⟩
    exact ⟨h.mem_push hx, fun hs ↦ no ⟨hx, hs⟩⟩
  · rintro e r hr ⟨hx, hit⟩
    obtain ⟨a, ha, rfl⟩ := h.lift_simplex hx
    exact ⟨a, ⟨ha, h.reflect ha hr.1 hit⟩, fun _ _ u ↦ ⟨hx, h.push_sub u.2⟩⟩

assert_standard_axioms regular
assert_standard_axioms lift_resolved

end OrderCover

namespace Chambers

variable (D : Chambers P (Chain P 4) (Chain P 3))

/-- The abstract chambers and ridges coincide with the actual order simplices. -/
structure Genuine : Prop where
  /-- Incidence is membership. -/
  inc : ∀ x c, D.inc x c ↔ x ∈ c.carrier
  /-- A ridge separates two distinct chambers. -/
  sep : ∀ r, D.left r ≠ D.right r
  /-- These are exactly the cofaces of the ridge. -/
  touch : ∀ c r, D.Touch c r ↔ r.carrier ⊆ c.carrier

variable {D}

theorem Genuine.star (g : D.Genuine) (x : P) (r : Chain P 3) :
    r ∈ D.star x ↔ x ∈ r.carrier := by
  classical
  have l := (g.touch (D.left r) r).mp (Or.inl rfl)
  have u := (g.touch (D.right r) r).mp (Or.inr rfl)
  constructor
  · rintro ⟨hl, hu⟩
    by_contra no
    have eq (c : Chain P 4) (sub : r.carrier ⊆ c.carrier) (h : D.inc x c) :
        insert x r.carrier = c.carrier :=
      Finset.eq_of_subset_of_card_le (Finset.insert_subset ((g.inc x c).mp h) sub)
        (by rw [Finset.card_insert_of_notMem no, r.card_eq, c.card_eq])
    exact g.sep r (Chain.ext ((eq _ l hl).symm.trans (eq _ u hu)))
  · exact fun h ↦ ⟨(g.inc _ _).mpr (l h), (g.inc _ _).mpr (u h)⟩

theorem Genuine.local_exact (g : D.Genuine) (O : D.Orientation (OrderHomologyR.boundary ℤ P 3))
    (x : P) (solved : LinkCheck.Resolved x)
    (z : OrderHomologyR.ChainSpace ℤ P 3) (hz : OrderHomologyR.boundary ℤ P 2 z = 0) :
    ∃ p, D.LocalPrimitive (fun r ↦ O.weight r * z r) x p := by
  classical
  obtain ⟨s, fin, first, second⟩ := solved
  refine D.local_exact O g.sep x (fun r ↦ (g.star x r).mpr) fin.toFinset ?_ ?_ z hz
  · simpa only [Set.Finite.coe_toFinset, show D.Touch =
      (fun c r ↦ r.carrier ⊆ c.carrier) from funext fun c ↦ funext fun r ↦
        propext (g.touch c r)] using first
  · have eq : D.star x \ (↑fin.toFinset : Set (Chain P 3)) = {r | x ∈ r.carrier ∧ r ∉ s} := by
      ext r
      simp only [Set.mem_sdiff, g.star, Finset.mem_coe, Set.Finite.mem_toFinset, Set.mem_ofPred_eq]
    rw [eq]
    exact second

assert_standard_axioms Genuine.local_exact

end Chambers

end TopologyByExample.FinitePoset.Dual
