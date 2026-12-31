/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Sym.Sym2
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Operators.ProductTransfers
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.DeriveFintype

/-!
# Failure of the fixed point property on a symmetric square

We give the ten points of a finite poset the topology of upper sets. Every
monotone self-map fixes a point. On unordered pairs the open sets are the upper
sets for the matching relation, since the symmetric square is a quotient of the
product. The matching relation allows a repeated entry and compares the two
entries separately, up to interchange.

The map on pairs takes values in three two-point antichains, one above the next.
It interchanges the two points on each level. We check directly that it preserves
the matching relation and moves every pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.SymmetricSquare

open scoped Topology

/-- The quotient topology on unordered pairs induced by the product topology. -/
public abbrev topology (X : Type*) [TopologicalSpace X] : TopologicalSpace (Sym2 X) :=
  TopologicalSpace.coinduced Sym2.mk.uncurry (inferInstance : TopologicalSpace (X × X))

/-- The entries can be matched so that each entry on the left is below its partner. -/
@[expose] public def pairLE {P : Type*} [LE P] (x y : Sym2 P) : Prop :=
  ∃ u v w z : P, x = s(u, v) ∧ y = s(w, z) ∧ u ≤ w ∧ v ≤ z

variable {P : Type*} [Preorder P] [TopologicalSpace P] [Topology.IsUpperSet P]

/-- On an upper set space the quotient topology is described by matching the entries. -/
public theorem isOpen_iff {U : Set (Sym2 P)} :
    IsOpen[topology P] U ↔ ∀ p q, pairLE p q → p ∈ U → q ∈ U := by
  let : Topology.IsUpperSet (P × P) := Topology.IsUpperSet.prod
  rw [topology, isOpen_coinduced, Topology.IsUpperSet.isOpen_iff_isUpperSet]
  constructor
  · rintro h _ _ ⟨a, b, c, d, rfl, rfl, hac, hbd⟩ hab
    exact h (show (a, b) ≤ (c, d) from ⟨hac, hbd⟩) hab
  · rintro h ⟨a, b⟩ ⟨c, d⟩ hle
    exact h _ _ ⟨a, b, c, d, rfl, rfl, hle.1, hle.2⟩

/-- Preserving the matching relation suffices for continuity on the symmetric square. -/
public theorem continuous_of_pairLE {F : Sym2 P → Sym2 P}
    (hF : ∀ p q, pairLE p q → pairLE (F p) (F q)) :
    Continuous[topology P, topology P] F := by
  rw [continuous_def]
  exact fun _ h ↦ isOpen_iff.mpr fun p q hpq ↦ isOpen_iff.mp h _ _ (hF p q hpq)

private theorem fixed_of_comparable {P : Type*} [PartialOrder P] [Finite P]
    {f : P → P} (hf : Monotone f) (x : P) (hx : x ≤ f x ∨ f x ≤ x) :
    ∃ y, f y = y := by
  rcases hx with hx | hx
  · obtain ⟨y, hy, hm⟩ :=
      (Set.toFinite {t : P | t ≤ f t}).exists_maximal ⟨x, hx⟩
    exact ⟨y, le_antisymm (hm (hf hy) hy) hy⟩
  · obtain ⟨y, hy, hm⟩ :=
      (Set.toFinite {t : P | f t ≤ t}).exists_minimal ⟨x, hx⟩
    exact ⟨y, le_antisymm hy (hm (hf hy) hy)⟩

private inductive V
  | a | b | c | d | e | f | g | h | i | j
  deriving DecidableEq, Fintype

open V

private def below (x : V) : V → Prop
  | a => x = a
  | b => x = b
  | c => x = c
  | d => x = a ∨ x = b ∨ x = d
  | e => x = a ∨ x = b ∨ x = e
  | f => x = a ∨ x = c ∨ x = f
  | g => x = a ∨ x = c ∨ x = g
  | h => x = a ∨ x = b ∨ x = c ∨ x = d ∨ x = f ∨ x = h
  | i => x = a ∨ x = b ∨ x = c ∨ x = e ∨ x = g ∨ x = i
  | j => x ≠ h ∧ x ≠ i

private instance : DecidableRel below := by
  intro x y
  cases y <;> unfold below <;> infer_instance

private instance : PartialOrder V where
  le := below
  le_refl := show ∀ x, below x x by decide
  le_trans := show ∀ x y z, below x y → below y z → below x z by decide
  le_antisymm := show ∀ x y, below x y → below y x → x = y by decide

private instance : DecidableLE V := inferInstanceAs (DecidableRel below)

-- If neither a nor j is comparable with its image, the image of one of the
-- middle points is trapped in an interval entirely comparable with that point.
private theorem trap : ∀ x y : V, x ≤ y →
    (a ≤ x ∨ x ≤ a) ∨ (j ≤ y ∨ y ≤ j) ∨
      ∃ z : V, a ≤ z ∧ z ≤ j ∧ ∀ w : V, x ≤ w → w ≤ y → z ≤ w ∨ w ≤ z := by
  decide

private theorem fixed (F : V → V) (hF : Monotone F) : ∃ x, F x = x := by
  rcases trap (F a) (F j) (hF (by decide : a ≤ j)) with ha | hj | ⟨z, hz, hz', hw⟩
  · exact fixed_of_comparable hF a ha
  · exact fixed_of_comparable hF j hj
  · exact fixed_of_comparable hF z (hw (F z) (hF hz) (hF hz'))

private abbrev aligned (u v x y : V) : Prop :=
  (u ≤ x ∧ v ≤ y) ∨ (u ≤ y ∧ v ≤ x)

-- The retraction followed by the swap. Its values on the three levels are
-- respectively bc or ac, ce or cd, and cj or hi.
private def out (x y : V) : V × V :=
  if aligned c d x y ∨ aligned b g x y then
    if aligned c e x y ∨ aligned b f x y then
      if (x = h ∧ y = i) ∨ (x = i ∧ y = h) then (c, j) else (h, i)
    else (c, e)
  else if aligned c e x y ∨ aligned b f x y then (c, d)
  else if aligned b c x y then (a, c) else (b, c)

private theorem symmetric : ∀ x y : V, out x y = out y x := by decide

private def move : Sym2 V → Sym2 V :=
  Sym2.lift ⟨fun x y ↦ s((out x y).1, (out x y).2),
    fun x y ↦ congrArg (fun p : V × V ↦ s(p.1, p.2)) (symmetric x y)⟩

private theorem respects : ∀ x y u v : V, x ≤ u → y ≤ v →
    aligned (out x y).1 (out x y).2 (out u v).1 (out u v).2 := by
  decide +kernel

private theorem move_order (p q : Sym2 V) (hp : pairLE p q) :
    pairLE (move p) (move q) := by
  obtain ⟨x, y, u, v, rfl, rfl, hx, hy⟩ := hp
  rcases respects x y u v hx hy with ⟨hx', hy'⟩ | ⟨hx', hy'⟩
  · exact ⟨_, _, _, _, rfl, rfl, hx', hy'⟩
  · exact ⟨_, _, _, _, rfl, Sym2.eq_swap, hx', hy'⟩

private theorem displaced : ∀ x y : V,
    ¬ (((out x y).1 = x ∧ (out x y).2 = y) ∨
      ((out x y).1 = y ∧ (out x y).2 = x)) := by
  decide

private theorem move_ne (p : Sym2 V) : move p ≠ p :=
  p.ind fun x y hxy ↦ displaced x y (Sym2.eq_iff.mp hxy)

/-- A ten-point partial order has the fixed-point property for monotone maps,
but there is a fixed-point-free map on unordered pairs preserving the matching relation. -/
public theorem order_counterexample :
    ∃ (X : Type) (_ : PartialOrder X) (_ : Fintype X), Fintype.card X = 10 ∧
      (∀ f : X → X, Monotone f → ∃ x, f x = x) ∧
      ∃ F : Sym2 X → Sym2 X, (∀ p q, pairLE p q → pairLE (F p) (F q)) ∧
        ∀ p, F p ≠ p :=
  ⟨V, inferInstance, inferInstance, by decide, fixed, move, move_order, move_ne⟩

/-- A ten-point T₀ space has the fixed-point property and its symmetric square fails it. -/
public theorem counterexample :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : Fintype X), Fintype.card X = 10 ∧
      T0Space X ∧ FixedPointProperty X ∧ ¬ @FixedPointProperty (Sym2 X) (topology X) := by
  obtain ⟨X, _, _, hX, hfixed, F, hF, hmove⟩ := order_counterexample
  let : TopologicalSpace X := Topology.upperSet X
  refine ⟨X, inferInstance, inferInstance, hX, ?_, ?_, ?_⟩
  · exact (t0Space_iff_inseparable X).2 fun _ _ h ↦ le_antisymm
      (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
      (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)
  · exact ⟨fun f hf ↦ hfixed f (Topology.IsUpperSet.monotone_iff_continuous.mpr hf)⟩
  · intro h
    obtain ⟨p, hp⟩ := h.out F (continuous_of_pairLE hF)
    exact hmove p hp

end TopologyByExample.SymmetricSquare
