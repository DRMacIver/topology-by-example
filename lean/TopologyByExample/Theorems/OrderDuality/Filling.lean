/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Potentials
public import TopologyByExample.Theorems.OrderDuality.LocallyFiniteComparison
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Filling codimension-one cycles from local differences

A chamber is a top simplex. Each ridge separates two chambers. The
boundary of an oriented top chain reads off differences across ridges.
Connectivity around each edge guarantees that local primitives agree up
to constants on overlaps. On a simply connected space they glue, and a
one-ended group action lets us choose the global constant for finite support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Relation

namespace TopologyByExample.FinitePoset.Dual

variable {P C R G : Type*} [PartialOrder P]

/-- Combinatorial data for the dual graph of a pure complex, with an ordering
of the two chambers at each ridge. -/
structure Chambers (P C R : Type*) [PartialOrder P] where
  /-- Incidence between vertices and chambers. -/
  inc : P → C → Prop
  /-- A chamber has a vertex. -/
  vertex : ∀ c, ∃ x, inc x c
  /-- Vertices of a chamber form a chain. -/
  chain : ∀ c x y, inc x c → inc y c → x ≤ y ∨ y ≤ x
  /-- Every chain of at most three vertices extends to a chamber. -/
  extend : ∀ x y z, x ≤ y → y ≤ z → ∃ c, inc x c ∧ inc y c ∧ inc z c
  /-- First incident chamber. -/
  left : R → C
  /-- Second incident chamber. -/
  right : R → C
  /-- A ridge contains a vertex. -/
  common : ∀ r, ∃ x, inc x (left r) ∧ inc x (right r)

namespace Chambers

variable (D : Chambers P C R)

/-- Chambers on either side of a ridge. -/
def Adj (c b : C) : Prop :=
  ∃ r, (c = D.left r ∧ b = D.right r) ∨ (b = D.left r ∧ c = D.right r)

/-- Dual graph connectivity in the star of a vertex or edge. -/
def Links : Prop :=
  ∀ x y, x ≤ y → ∀ c b, D.inc x c → D.inc y c → D.inc x b → D.inc y b →
    ReflTransGen (fun s t ↦ D.Adj s t ∧ D.inc x s ∧ D.inc y s ∧ D.inc x t ∧ D.inc y t) c b

variable [TopologicalSpace P] [Topology.IsUpperSet P]

theorem connected [PreconnectedSpace P] (links : D.Links) (o b : C) :
    ReflTransGen D.Adj o b := by
  let S := {x | ∃ c, D.inc x c ∧ ReflTransGen D.Adj o c}
  have reach (x : P) (hx : x ∈ S) (c : C) (hc : D.inc x c) : ReflTransGen D.Adj o c := by
    obtain ⟨d, hd, path⟩ := hx
    exact path.trans (ReflTransGen.mono (fun _ _ h ↦ h.1) d c (links x x le_rfl d c hd hd hc hc))
  have cl : IsClopen S := by
    constructor
    · rw [Topology.IsUpperSet.isClosed_iff_isLower]
      intro y x h hy
      obtain ⟨c, hx, hc, _⟩ := D.extend x y y h le_rfl
      exact ⟨c, hx, reach y hy c hc⟩
    · rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
      intro x y h hx
      obtain ⟨c, hc, hy, _⟩ := D.extend x y y h le_rfl
      exact ⟨c, hy, reach x hx c hc⟩
  obtain ⟨x, hx⟩ := D.vertex o
  obtain ⟨y, hy⟩ := D.vertex b
  have all := (isClopen_iff.mp cl).resolve_left
    (Set.ne_empty_iff_nonempty.mpr ⟨x, o, hx, .refl⟩)
  exact reach y (all.symm ▸ mem_univ y) b hy

/-- A function prescribing differences across all ridges incident with a vertex. -/
def LocalPrimitive (z : R → ℤ) (x : P) (p : C → ℤ) : Prop :=
  ∀ r, D.inc x (D.left r) → D.inc x (D.right r) → p (D.left r) - p (D.right r) = z r

theorem primitive [SimplyConnectedSpace P] (links : D.Links) (z : R → ℤ)
    (loc : ∀ x, ∃ p, D.LocalPrimitive z x p) :
    ∃ f : C → ℤ, ∀ r, f (D.left r) - f (D.right r) = z r := by
  choose p hp using loc
  have overlap (x y : P) (h : x < y) (c b : C)
      (xc : D.inc x c) (yc : D.inc y c) (xb : D.inc x b) (yb : D.inc y b) :
      p y c - p x c = p y b - p x b := by
    have path := links x y h.le c b xc yc xb yb
    clear xb yb
    induction path with
    | refl => rfl
    | tail _ edge ih =>
      rcases edge with ⟨⟨r, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩, xu, yu, xv, yv⟩
      · have := hp x r xu xv
        have := hp y r yu yv
        omega
      · have := hp x r xv xu
        have := hp y r yv yu
        omega
  obtain ⟨f, hf⟩ := glue D.inc D.vertex D.chain D.extend p overlap
  refine ⟨f, fun r ↦ ?_⟩
  obtain ⟨x, hx, hy⟩ := D.common r
  exact (hf x _ _ hx hy).trans (hp x r hx hy)

/-- Compatible choices of orientation on the chambers and the ridges.
The signs convert the simplicial boundary to differences on the dual graph. -/
structure Orientation (δ : (C →₀ ℤ) →ₗ[ℤ] (R →₀ ℤ)) where
  /-- Chamber signs relative to the order of the vertices. -/
  sign : C → ℤ
  /-- Incidence signs on ridges. -/
  weight : R → ℤ
  /-- Chamber signs are units. -/
  unit : ∀ c, sign c * sign c = 1
  /-- Ridge signs are units. -/
  unit' : ∀ r, weight r * weight r = 1
  /-- Boundary formula. -/
  coeff : ∀ b r, δ b r = weight r *
    (sign (D.left r) * b (D.left r) - sign (D.right r) * b (D.right r))

/-- Data of the deck transformations needed on chambers. -/
structure Deck (G : Type*) [Group G] where
  /-- Translate a chamber by a deck transformation. -/
  act : G → C → C
  /-- Translation respects multiplication. -/
  mul : ∀ g h c, act (g * h) c = act g (act h c)
  /-- No nontrivial deck transformation stabilises a chamber. -/
  free : ∀ c, Function.Injective fun g ↦ act g c
  /-- The quotient has finitely many chambers. -/
  cover : ∃ s : Set C, s.Finite ∧ ∀ b, ∃ c ∈ s, ∃ g, act g c = b
  /-- Deck transformations preserve adjacency. -/
  preserve : ∀ g c b, D.Adj c b → D.Adj (act g c) (act g b)

variable {δ : (C →₀ ℤ) →ₗ[ℤ] (R →₀ ℤ)} [Group G]

/-- A top cycle is zero on an infinite connected cover. -/
theorem top [PreconnectedSpace P] [Infinite G] (links : D.Links)
    (O : D.Orientation δ) (A : D.Deck G) (b : C →₀ ℤ) (hb : δ b = 0) : b = 0 := by
  classical
  let f (c : C) := O.sign c * b c
  have same (r : R) : f (D.left r) = f (D.right r) := by
    have h := O.coeff b r
    rw [hb, Finsupp.zero_apply] at h
    apply sub_eq_zero.mp
    change O.sign _ * _ - O.sign _ * _ = 0
    rw [← one_mul (O.sign _ * _ - _), ← O.unit' r, mul_assoc, ← h, mul_zero]
  ext c
  obtain ⟨g, hg⟩ := (b.support.finite_toSet.preimage (A.free c).injOn).exists_notMem
  have eq (d : C) : f c = f d := by
    induction D.connected links c d with
    | refl => rfl
    | tail _ edge ih =>
      rcases edge with ⟨r, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
      · exact ih.trans (same r)
      · exact ih.trans (same r).symm
  have h := eq (A.act g c)
  unfold f at h
  rw [Finsupp.notMem_support_iff.mp hg, mul_zero] at h
  rw [Finsupp.zero_apply, ← one_mul (b c), ← O.unit c, mul_assoc, h, mul_zero]

/-- Integrating the ridge coefficients locally suffices for a global finite filling. -/
theorem fill [SimplyConnectedSpace P] (links : D.Links) (O : D.Orientation δ) (A : D.Deck G)
    (ends : ∀ u : G → ℤ, (∀ h, {g | u g ≠ u (g * h)}.Finite) → ∃ k, {g | u g ≠ k}.Finite)
    (z : R →₀ ℤ) (loc : ∀ x, ∃ p, D.LocalPrimitive (fun r ↦ O.weight r * z r) x p) :
    z ∈ LinearMap.range δ := by
  classical
  obtain ⟨f, hf⟩ := D.primitive links _ loc
  have ex : {c | ∃ b, D.Adj c b ∧ f c ≠ f b}.Finite := by
    have key (r : R) (hne : f (D.left r) ≠ f (D.right r)) : r ∈ z.support := by
      apply Finsupp.mem_support_iff.mpr
      intro h
      exact hne (sub_eq_zero.mp ((hf r).trans (by rw [h, mul_zero])))
    apply ((z.support.finite_toSet.image D.left).union
      (z.support.finite_toSet.image D.right)).subset
    rintro c ⟨b, ⟨r, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩, ne⟩
    · exact Or.inl ⟨r, key r ne, rfl⟩
    · exact Or.inr ⟨r, key r ne.symm, rfl⟩
  obtain ⟨s, hs, cover⟩ := A.cover
  obtain ⟨k, hk⟩ := constant_at_infinity ends A.act A.mul A.free s hs cover D.Adj A.preserve
    (D.connected links) f ex
  let b (c : C) := O.sign c * (f c - k)
  have fin : (Function.support b).Finite := hk.subset fun c h he ↦
    h (by simp [b, show f c = k from he])
  refine ⟨Finsupp.ofSupportFinite b fin, ?_⟩
  ext r
  rw [O.coeff]
  simp only [Finsupp.ofSupportFinite_coe, b, ← mul_assoc, O.unit, one_mul, sub_sub_sub_cancel_right]
  rw [hf, ← mul_assoc, O.unit', one_mul]

assert_standard_axioms top
assert_standard_axioms fill

end Chambers

end TopologyByExample.FinitePoset.Dual
