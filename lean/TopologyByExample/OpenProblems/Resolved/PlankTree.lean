/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.PSpaces
import Mathlib.Order.Filter.Cocardinal
import Mathlib.Analysis.Real.Cardinality

/-!
# A connected Urysohn P-space

A tree of points is built by attaching, to every ordered pair `(x, y)` of points, three planks
indexed by `ℝ × Set ℝ`, a row of points indexed by `ℝ` and a row of points indexed by `Set ℝ`.
Neighbourhoods are described by the filter of co-countable subsets of `ℝ` and the filter of the
subsets of `Set ℝ` whose complement has at most the cardinality of the continuum. The planks lead
from `x` through both rows to `y`, and a closed and open set that contains `x` also contains `y`.
So the space is connected. Countable intersections of open sets are open, and any two points have
disjoint closed neighbourhoods.

The construction is a variant of the classical use of Tychonoff planks for regular spaces with
two points that no continuous function separates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.PlankTree

/-- The co-countable filter on the real line. -/
def F : Filter ℝ := cocountable

/-- The filter of the sets of sets of reals with a small complement. -/
def G : Filter (Set ℝ) :=
  cocardinal (Set ℝ) (Cardinal.isRegular_succ Cardinal.aleph0_le_continuum)

instance : CountableInterFilter F :=
  cardinalInterFilter_aleph_one_iff.mp
    (by unfold F cocountable; infer_instance)

instance : CardinalInterFilter G (Order.succ Cardinal.continuum) := by
  unfold G; infer_instance

instance : CountableInterFilter G :=
  CardinalInterFilter.toCountableInterFilter G
    (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _))

instance : F.NeBot := by
  refine ⟨fun h ↦ ?_⟩
  have h0 : (∅ : Set ℝ) ∈ F := h ▸ mem_bot
  have := mem_cocountable.mp h0
  rw [compl_empty] at this
  exact Cardinal.not_countable_real this

instance : G.NeBot := by
  refine ⟨fun h ↦ ?_⟩
  have h0 : (∅ : Set (Set ℝ)) ∈ G := h ▸ mem_bot
  have := mem_cocardinal.mp h0
  rw [compl_empty, Cardinal.mk_univ, Order.lt_succ_iff, Cardinal.mk_set, Cardinal.mk_real] at this
  exact absurd (Cardinal.cantor _) (not_lt.mpr this)

theorem ne_F (a : ℝ) : ∀ᶠ x in F, x ≠ a :=
  eventually_cocardinal_ne (hreg := Cardinal.isRegular_aleph_one) a

theorem ne_G (a : Set ℝ) : ∀ᶠ x in G, x ≠ a :=
  eventually_cocardinal_ne (hreg := Cardinal.isRegular_succ Cardinal.aleph0_le_continuum) a

/-- The order of the two quantifiers can be changed in one direction. -/
theorem swap {P : ℝ → Set ℝ → Prop} (h : ∀ᶠ a in F, ∀ᶠ b in G, P a b) :
    ∀ᶠ b in G, ∀ᶠ a in F, P a b := by
  have h1 : ∀ᶠ b in G, ∀ a, (∀ᶠ b in G, P a b) → P a b := by
    refine (eventually_cardinal_forall (c := Order.succ Cardinal.continuum) ?_).mpr fun a ↦ ?_
    · rw [Cardinal.mk_real]; exact Order.lt_succ _
    · by_cases ha : ∀ᶠ b in G, P a b
      · exact ha.mono fun b hb _ ↦ hb
      · exact Eventually.of_forall fun b hb ↦ absurd hb ha
  exact h1.mono fun b hb ↦ h.mono fun a ha ↦ hb a ha

/-- The points of the tree. -/
inductive Pt : Type
  | root : Pt
  /-- the plank next to the first point -/
  | near (x y : Pt) (a : ℝ) (b : Set ℝ) : Pt
  /-- the row between the first two planks -/
  | top (x y : Pt) (a : ℝ) : Pt
  /-- the middle plank -/
  | mid (x y : Pt) (a : ℝ) (b : Set ℝ) : Pt
  /-- the row between the last two planks -/
  | side (x y : Pt) (b : Set ℝ) : Pt
  /-- the plank next to the second point -/
  | far (x y : Pt) (a : ℝ) (b : Set ℝ) : Pt

open Pt

/-- The conditions for an open set. -/
structure Op (O : Set Pt) : Prop where
  near : ∀ x y, x ∈ O → ∀ᶠ a in F, ∀ᶠ b in G, near x y a b ∈ O
  far : ∀ x y, y ∈ O → ∀ᶠ b in G, ∀ᶠ a in F, far x y a b ∈ O
  top : ∀ x y a, top x y a ∈ O → ∀ᶠ b in G, Pt.near x y a b ∈ O ∧ mid x y a b ∈ O
  side : ∀ x y b, side x y b ∈ O → ∀ᶠ a in F, mid x y a b ∈ O ∧ Pt.far x y a b ∈ O

theorem op_iInter {ι : Type} [Countable ι] {O : ι → Set Pt} (h : ∀ i, Op (O i)) :
    Op (⋂ i, O i) := by
  constructor
  · intro x y hx
    simp only [mem_iInter, eventually_countable_forall] at hx ⊢
    exact fun i ↦ (h i).near x y (hx i)
  · intro x y hx
    simp only [mem_iInter, eventually_countable_forall] at hx ⊢
    exact fun i ↦ (h i).far x y (hx i)
  · intro x y a hx
    simp only [mem_iInter, ← forall_and, eventually_countable_forall] at hx ⊢
    exact fun i ↦ (h i).top x y a (hx i)
  · intro x y a hx
    simp only [mem_iInter, ← forall_and, eventually_countable_forall] at hx ⊢
    exact fun i ↦ (h i).side x y a (hx i)

instance : TopologicalSpace Pt where
  IsOpen := Op
  isOpen_univ := by constructor <;> simp
  isOpen_inter O P hO hP := by
    rw [inter_eq_iInter]
    exact op_iInter (by rintro (_ | _) <;> assumption)
  isOpen_sUnion S hS := by
    constructor
    · rintro x y ⟨O, hO, hx⟩
      exact ((hS O hO).near x y hx).mono fun a h ↦ h.mono fun b h ↦ ⟨O, hO, h⟩
    · rintro x y ⟨O, hO, hx⟩
      exact ((hS O hO).far x y hx).mono fun a h ↦ h.mono fun b h ↦ ⟨O, hO, h⟩
    · rintro x y a ⟨O, hO, hx⟩
      exact ((hS O hO).top x y a hx).mono fun b h ↦ ⟨⟨O, hO, h.1⟩, ⟨O, hO, h.2⟩⟩
    · rintro x y b ⟨O, hO, hx⟩
      exact ((hS O hO).side x y b hx).mono fun b h ↦ ⟨⟨O, hO, h.1⟩, ⟨O, hO, h.2⟩⟩

theorem isOpen_iff {O : Set Pt} : IsOpen O ↔ Op O := Iff.rfl

theorem pSpace : PSpace Pt := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨f, hf, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hs
  exact isOpen_iff.mpr (op_iInter hf)

theorem clopen_mem {O : Set Pt} (hO : IsClopen O) {x : Pt} (hx : x ∈ O) (y : Pt) : y ∈ O := by
  have o := isOpen_iff.mp hO.isOpen
  have c := isOpen_iff.mp hO.compl.isOpen
  have h1 : ∀ᶠ a in F, top x y a ∈ O := by
    filter_upwards [o.near x y hx] with a ha
    by_contra h
    obtain ⟨b, hb, hb'⟩ := (ha.and (c.top x y a h)).exists
    exact hb'.1 hb
  have h2 : ∀ᶠ b in G, side x y b ∈ O := by
    filter_upwards [swap (h1.mono fun a ha ↦ o.top x y a ha)] with b hb
    by_contra h
    obtain ⟨a, ha, ha'⟩ := (hb.and (c.side x y b h)).exists
    exact ha'.1 ha.2
  by_contra h
  obtain ⟨b, hb, hb'⟩ := (h2.and (c.far x y h)).exists
  obtain ⟨a, ha, ha'⟩ := ((o.side x y b hb).and hb').exists
  exact ha' ha.2

theorem preconnectedSpace : PreconnectedSpace Pt := by
  refine preconnectedSpace_iff_clopen.mpr fun s hs ↦ ?_
  rcases s.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  · exact Or.inr (eq_univ_of_forall (clopen_mem hs hx))

/-- The colours used for the separation of two points: the two open sets, the remaining parts of
their closures, and the rest. -/
inductive Colour
  | left | right | leftEdge | rightEdge | none
  deriving DecidableEq

/-- The colour given to a plank by its end. -/
def Colour.inner : Colour → Colour
  | left => left
  | right => right
  | _ => none

/-- The colour given to a row by an end. -/
def Colour.edge : Colour → Colour
  | left => leftEdge
  | right => rightEdge
  | _ => none

section Colouring

variable (p q : Pt)

open Classical in
/-- The rule for a point that is close to `u` and otherwise gets the colour `c`. -/
def pick (u : Pt) (c : Colour) : Colour :=
  if u = p then .left else if u = q then .right else c

/-- The colouring. -/
def colour : Pt → Colour
  | root => pick p q root .none
  | near x y a b => pick p q (near x y a b) (pick p q (top x y a) (colour x).inner)
  | top x y a => pick p q (top x y a) (colour x).edge
  | mid x y a b => pick p q (mid x y a b) (pick p q (top x y a) (pick p q (side x y b) .none))
  | side x y b => pick p q (side x y b) (colour y).edge
  | far x y a b => pick p q (far x y a b) (pick p q (side x y b) (colour y).inner)

variable {p q}

theorem pick_of_ne {u : Pt} (hp : u ≠ p) (hq : u ≠ q) (c : Colour) : pick p q u c = c := by
  rw [pick, ite_eq_right hp, ite_eq_right hq]

theorem near_top (x y : Pt) :
    ∀ᶠ a in F, ∀ᶠ b in G, colour p q (near x y a b) = (colour p q x).inner := by
  have h (u : Pt) : ∀ᶠ a in F, top x y a ≠ u := by
    by_cases h : ∃ a, top x y a = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_F a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  have h' (a : ℝ) (u : Pt) : ∀ᶠ b in G, near x y a b ≠ u := by
    by_cases h : ∃ b, near x y a b = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_G a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  filter_upwards [h p, h q] with a h1 h2
  filter_upwards [h' a p, h' a q] with b h3 h4
  rw [colour, pick_of_ne h3 h4, pick_of_ne h1 h2]

theorem far_side (x y : Pt) :
    ∀ᶠ b in G, ∀ᶠ a in F, colour p q (far x y a b) = (colour p q y).inner := by
  have h (u : Pt) : ∀ᶠ a in G, side x y a ≠ u := by
    by_cases h : ∃ a, side x y a = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_G a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  have h' (b : Set ℝ) (u : Pt) : ∀ᶠ a in F, far x y a b ≠ u := by
    by_cases h : ∃ a, far x y a b = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_F a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  filter_upwards [h p, h q] with a h1 h2
  filter_upwards [h' a p, h' a q] with b h3 h4
  rw [colour, pick_of_ne h3 h4, pick_of_ne h1 h2]

theorem at_top (x y : Pt) (a : ℝ) : ∀ᶠ b in G,
    colour p q (near x y a b) = pick p q (top x y a) (colour p q x).inner ∧
    colour p q (mid x y a b) = pick p q (top x y a) .none := by
  have h1 (u : Pt) : ∀ᶠ b in G, near x y a b ≠ u := by
    by_cases h : ∃ b, near x y a b = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_G a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  have h2 (u : Pt) : ∀ᶠ b in G, mid x y a b ≠ u := by
    by_cases h : ∃ b, mid x y a b = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_G a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  have h3 (u : Pt) : ∀ᶠ a in G, side x y a ≠ u := by
    by_cases h : ∃ a, side x y a = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_G a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  filter_upwards [h1 p, h1 q, h2 p, h2 q, h3 p, h3 q] with b a1 a2 a3 a4 a5 a6
  rw [colour, colour, pick_of_ne a1 a2, pick_of_ne a3 a4, pick_of_ne a5 a6]
  exact ⟨rfl, rfl⟩

theorem at_side (x y : Pt) (b : Set ℝ) : ∀ᶠ a in F,
    colour p q (mid x y a b) = pick p q (side x y b) .none ∧
    colour p q (far x y a b) = pick p q (side x y b) (colour p q y).inner := by
  have h1 (u : Pt) : ∀ᶠ a in F, far x y a b ≠ u := by
    by_cases h : ∃ a, far x y a b = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_F a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  have h2 (u : Pt) : ∀ᶠ a in F, mid x y a b ≠ u := by
    by_cases h : ∃ a, mid x y a b = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_F a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  have h3 (u : Pt) : ∀ᶠ a in F, top x y a ≠ u := by
    by_cases h : ∃ a, top x y a = u
    · obtain ⟨a, rfl⟩ := h
      filter_upwards [ne_F a] with b hb hab
      exact hb (by injection hab)
    · exact Eventually.of_forall fun a ha ↦ h ⟨a, ha⟩
  filter_upwards [h1 p, h1 q, h2 p, h2 q, h3 p, h3 q] with b a1 a2 a3 a4 a5 a6
  rw [colour, colour, pick_of_ne a1 a2, pick_of_ne a3 a4, pick_of_ne a5 a6]
  exact ⟨rfl, rfl⟩

/-- A set of colours that is respected by the passage from points to neighbours is open. -/
theorem isOpen_colours {S : Set Colour} (h1 : ∀ c ∈ S, c.inner ∈ S)
    (h2 : ∀ c : Colour, c.edge ∈ S → c.inner ∈ S ∧ Colour.none ∈ S) :
    IsOpen {z | colour p q z ∈ S} := by
  have key (u : Pt) (c : Colour) (h : pick p q u c.edge ∈ S) :
      pick p q u c.inner ∈ S ∧ pick p q u .none ∈ S := by
    unfold pick at h ⊢
    split_ifs at h ⊢
    · exact ⟨h, h⟩
    · exact ⟨h, h⟩
    · exact h2 c h
  refine isOpen_iff.mpr ⟨fun x y hx ↦ ?_, fun x y hx ↦ ?_, fun x y a hx ↦ ?_, fun x y b hx ↦ ?_⟩
  · exact (near_top x y).mono fun a h ↦ h.mono fun b h ↦ by
      rw [mem_ofPred_eq, h]; exact h1 _ hx
  · exact (far_side x y).mono fun a h ↦ h.mono fun b h ↦ by
      rw [mem_ofPred_eq, h]; exact h1 _ hx
  · rw [mem_ofPred_eq, colour] at hx
    filter_upwards [at_top x y a] with b hb
    rw [mem_ofPred_eq, mem_ofPred_eq, hb.1, hb.2]
    exact key _ _ hx
  · rw [mem_ofPred_eq, colour] at hx
    filter_upwards [at_side x y b] with a hb
    rw [mem_ofPred_eq, mem_ofPred_eq, hb.1, hb.2]
    exact (key _ _ hx).symm

theorem colour_left : colour p q p = .left := by
  cases p <;> rw [colour, pick, ite_eq_left rfl]

theorem colour_right (h : p ≠ q) : colour p q q = .right := by
  cases q <;> rw [colour, pick, ite_eq_right h.symm, ite_eq_left rfl]

end Colouring

theorem t25Space : T25Space Pt := by
  refine ⟨fun p q hpq ↦ ?_⟩
  have hU : IsOpen {z | colour p q z ∈ ({.left} : Set Colour)} := by
    refine isOpen_colours ?_ ?_ <;> rintro (_ | _) <;> simp [Colour.inner, Colour.edge]
  have hV : IsOpen {z | colour p q z ∈ ({.right} : Set Colour)} := by
    refine isOpen_colours ?_ ?_ <;> rintro (_ | _) <;> simp [Colour.inner, Colour.edge]
  have hU' : IsOpen {z | colour p q z ∈ ({.right, .rightEdge, .none} : Set Colour)} := by
    refine isOpen_colours ?_ ?_ <;> rintro (_ | _) <;> simp [Colour.inner, Colour.edge]
  have hV' : IsOpen {z | colour p q z ∈ ({.left, .leftEdge, .none} : Set Colour)} := by
    refine isOpen_colours ?_ ?_ <;> rintro (_ | _) <;> simp [Colour.inner, Colour.edge]
  rw [Filter.disjoint_iff]
  refine ⟨_, mem_lift' (hU.mem_nhds (by simp [colour_left])),
    _, mem_lift' (hV.mem_nhds (by simp [colour_right hpq])), ?_⟩
  refine disjoint_of_subset (closure_minimal ?_ hU'.isClosed_compl)
    (closure_minimal ?_ hV'.isClosed_compl) ?_
  · intro z hz; simp_all
  · intro z hz; simp_all
  · rw [Set.disjoint_left]
    intro z h1 h2
    simp only [mem_compl_iff, mem_ofPred_eq, mem_insert_iff, mem_singleton_iff, not_or] at h1 h2
    cases h : colour p q z <;> simp_all

theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace Pt := by
  intro h
  have := preconnectedSpace
  have := isPreconnected_univ.subsingleton (α := Pt)
    (mem_univ root) (mem_univ (top root root 0))
  cases this

/-- There is a P-space in which any two points have disjoint closed neighbourhoods and which is
not totally disconnected. -/
public theorem op10342 : FrontierMined.Curated100Frontier10342 :=
  ⟨Pt, inferInstance, pSpace, t25Space, not_totallyDisconnectedSpace⟩

/-- There is a P-space in which any two points have disjoint closed neighbourhoods and which is
not totally separated. -/
public theorem op10343 : FrontierMined.Curated100Frontier10343 :=
  ⟨Pt, inferInstance, pSpace, t25Space, fun _ ↦ not_totallyDisconnectedSpace inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.PlankTree
