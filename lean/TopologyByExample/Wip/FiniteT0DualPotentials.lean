/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Gluing potentials on the stars of vertices

In an oriented triangulation a codimension-one cycle prescribes differences
between the coefficients of adjacent top simplices. Suppose we have integrated
these differences separately on each vertex star. If differences between the
local potentials are constant on overlaps, they give a cocycle on the original
edges. On a simply connected poset this cocycle is a coboundary. Correcting
each potential by a constant therefore gives a single global potential.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.FinitePoset.Dual

open EdgePath

variable {P : Type*} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
  [SimplyConnectedSpace P]

/-- Integrate an additive edge cocycle by transport from a basepoint. -/
theorem integrate (d : Edge P → ℤ)
    (hd : ∀ (x y z : P) (h : x < y) (k : y < z),
      d ⟨(x, y), h⟩ + d ⟨(y, z), k⟩ = d ⟨(x, z), h.trans k⟩) :
    ∃ q : P → ℤ, ∀ (x y : P) (h : x < y), q x - q y = d ⟨(x, y), h⟩ := by
  let L := fun e ↦ Multiplicative.ofAdd (d e)
  have hL : IsCocycle L := fun x y z h k ↦ congrArg Multiplicative.ofAdd (hd x y z h k)
  obtain ⟨o⟩ := (inferInstance : Nonempty P)
  let r (x : P) := FundamentalGroupoid.fromPath
    (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath o x))
  refine ⟨fun x ↦ Multiplicative.toAdd ((holonomy hL).map (r x) : Multiplicative ℤ), ?_⟩
  intro x y h
  have e : r y = r x ≫ chartArrow x le_rfl h.le :=
    Subsingleton.elim (α := Path.Homotopic.Quotient o y) _ _
  have m : ((holonomy hL).map (r y) : Multiplicative ℤ) =
      (show Multiplicative ℤ from (holonomy hL).map (chartArrow x le_rfl h.le)) *
        (show Multiplicative ℤ from (holonomy hL).map (r x)) := by
    rw [e, Functor.map_comp]
    rfl
  dsimp only
  rw [m, holonomy_map_chartArrow, eps_self, eps_of_lt L h]
  simp [L]

variable {C : Type*}

/-- Glue local potentials up to one additive constant per vertex. The chambers
are the top simplices and incidence means that a vertex belongs to a chamber. -/
theorem glue (inc : P → C → Prop)
    (vertex : ∀ c, ∃ x, inc x c)
    (chain : ∀ c x y, inc x c → inc y c → x ≤ y ∨ y ≤ x)
    (extend : ∀ x y z, x ≤ y → y ≤ z → ∃ c, inc x c ∧ inc y c ∧ inc z c)
    (p : P → C → ℤ)
    (overlap : ∀ x y, x < y → ∀ c b, inc x c → inc y c → inc x b → inc y b →
      p y c - p x c = p y b - p x b) :
    ∃ f : C → ℤ, ∀ x c b, inc x c → inc x b → f c - f b = p x c - p x b := by
  choose t ht using fun e : Edge P ↦ extend e.val.1 e.val.2 e.val.2 e.property.le le_rfl
  let d (e : Edge P) := p e.val.2 (t e) - p e.val.1 (t e)
  have at_face (x y : P) (h : x < y) (c : C) (hx : inc x c) (hy : inc y c) :
      d ⟨(x, y), h⟩ = p y c - p x c :=
    overlap x y h _ _ (ht ⟨(x, y), h⟩).1 (ht ⟨(x, y), h⟩).2.1 hx hy
  obtain ⟨q, hq⟩ := integrate d (by
    intro x y z h k
    obtain ⟨c, hx, hy, hz⟩ := extend x y z h.le k.le
    rw [at_face x y h c hx hy, at_face y z k c hy hz, at_face x z _ c hx hz]
    omega)
  have agree (c : C) (x y : P) (h : x ≤ y) (hx : inc x c) (hy : inc y c) :
      p x c + q x = p y c + q y := by
    rcases h.eq_or_lt with rfl | h
    · rfl
    have := (hq x y h).trans (at_face x y h c hx hy)
    omega
  choose v hv using vertex
  have eq (c : C) (x : P) (hx : inc x c) : p (v c) c + q (v c) = p x c + q x := by
    rcases chain c (v c) x (hv c) hx with h | h
    · exact agree _ _ _ h (hv c) hx
    · exact (agree _ _ _ h hx (hv c)).symm
  refine ⟨fun c ↦ p (v c) c + q (v c), fun x c b hc hb ↦ ?_⟩
  dsimp only
  rw [eq c x hc, eq b x hb]
  omega

assert_standard_axioms glue

open Set

variable {G : Type*} [Group G]

/-- On a connected graph with a free cocompact action of a one-ended group,
a function with finitely supported differences is constant off a finite set. -/
theorem constant_at_infinity (ends : ∀ u : G → ℤ, (∀ h, {g | u g ≠ u (g * h)}.Finite) →
      ∃ k, {g | u g ≠ k}.Finite)
    (act : G → C → C) (mul : ∀ g h c, act (g * h) c = act g (act h c))
    (free : ∀ c, Function.Injective fun g ↦ act g c)
    (reps : Set C) (fin : reps.Finite) (cover : ∀ b, ∃ c ∈ reps, ∃ g, act g c = b)
    (adj : C → C → Prop) (preserve : ∀ g c b, adj c b → adj (act g c) (act g b))
    (conn : ∀ c b, Relation.ReflTransGen adj c b)
    (f : C → ℤ) (ex : {c | ∃ b, adj c b ∧ f c ≠ f b}.Finite) :
    ∃ k, {c | f c ≠ k}.Finite := by
  classical
  cases isEmpty_or_nonempty C with
  | inl h => exact ⟨0, Set.toFinite _⟩
  | inr h =>
    obtain ⟨o⟩ := h
    have cmp (c : C) : {g | f (act g o) ≠ f (act g c)}.Finite := by
      induction conn o c with
      | refl => simp
      | @tail b c _ edge ih =>
        apply (ih.union (ex.preimage (free b).injOn)).subset
        intro g hg
        by_cases he : f (act g o) = f (act g b)
        · exact Or.inr ⟨act g c, preserve g b c edge, he.symm.trans_ne hg⟩
        · exact Or.inl he
    obtain ⟨k, hk⟩ := ends (fun g ↦ f (act g o)) (fun h ↦ by simpa only [mul] using cmp (act h o))
    have few (c : C) : {g | f (act g c) ≠ k}.Finite := by
      apply (hk.union (cmp c)).subset
      intro g hg
      by_cases e : f (act g o) = k
      · exact Or.inr (e.trans_ne (Ne.symm hg))
      · exact Or.inl e
    refine ⟨k, (fin.biUnion (t := fun c ↦ (fun g ↦ act g c) '' {g | f (act g c) ≠ k})
      (fun c _ ↦ (few c).image _)).subset ?_⟩
    rintro b hb
    obtain ⟨c, hc, g, rfl⟩ := cover b
    exact mem_biUnion hc ⟨g, hb, rfl⟩

assert_standard_axioms constant_at_infinity

end TopologyByExample.FinitePoset.Dual
