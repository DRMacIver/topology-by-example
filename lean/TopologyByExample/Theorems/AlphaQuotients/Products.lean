/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.FiniteProducts
public import TopologyByExample.Theorems.AlphaProductsCompactFinite
public import TopologyByExample.Theorems.AlphaMoving.Tests

/-!
# Countable products preserving strong Fréchet selection

Suppose each factor preserves strong Fréchet selection under products
and each has a proper presentation by a Hausdorff α₃ space with
first-countable fibres. The same productivity holds for the countable
product. It also multiplies successfully with every α₄ space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.FirstFibres

universe u

variable {I : Type} {Y : I → Type} [∀ i, TopologicalSpace (Y i)]
  {Z : Type u} [TopologicalSpace Z]

/-- Induct on the number of coordinates, leaving Z fixed. -/
theorem finite_strong [Finite I] (hz : StronglyFrechetUrysohn Z)
    (h : ∀ i, ∀ (W : Type u) [TopologicalSpace W], StronglyFrechetUrysohn W →
      StronglyFrechetUrysohn (Y i × W)) : StronglyFrechetUrysohn ((∀ i, Y i) × Z) := by
  refine CompactProducts.finite_products (fun B [_] ↦ StronglyFrechetUrysohn (B × Z))
    ?_ ?_ (Y := Y) ?_
  · intro B _ _
    rcases isEmpty_or_nonempty B with h | h
    · exact fun _ p ↦ isEmptyElim p.1
    let _ : Unique B := uniqueOfSubsingleton (Classical.arbitrary B)
    exact hz.inducing (Homeomorph.uniqueProd B Z).isInducing
  · intro B C _ _ e hb
    exact hb.inducing (e.symm.prodCongr (Homeomorph.refl Z)).isInducing
  intro i B _ hb
  exact (h i _ hb).inducing (Homeomorph.prodAssoc (Y i) B Z).isInducing

variable {X : I → Type*} [∀ i, TopologicalSpace (X i)] [∀ i, T2Space (X i)]
  [Countable I] {p : ∀ i, X i → Y i}

/-- Countable products still multiply successfully with every strongly
Fréchet space, in any fixed universe. -/
theorem productive (hp : ∀ i, FirstFibres (p i)) (hx : ∀ i, Space .three (X i))
    (h : ∀ i, ∀ (W : Type u) [TopologicalSpace W], StronglyFrechetUrysohn W →
      StronglyFrechetUrysohn (Y i × W)) (hz : StronglyFrechetUrysohn Z) :
    StronglyFrechetUrysohn ((∀ i, Y i) × Z) := by
  refine strong_pi hp hx hz.alphaFour fun F hf ↦ ?_
  have : Finite F := hf.to_subtype
  exact finite_strong hz (fun i ↦ h i)

/-- The countable product also preserves α₄. For this conclusion the
individual tests need only be made in the lowest universe. -/
theorem productive_four (hp : ∀ i, FirstFibres (p i)) (hx : ∀ i, Space .three (X i))
    (h : ∀ i, ∀ (W : Type) [TopologicalSpace W], StronglyFrechetUrysohn W →
      StronglyFrechetUrysohn (Y i × W)) (hz : Space .four Z) :
    Space .four ((∀ i, Y i) × Z) :=
  Product.FourTest.prod (Product.four_of_strong fun _ _ ↦ productive hp hx h) hz

end TopologyByExample.Alpha.FirstFibres
