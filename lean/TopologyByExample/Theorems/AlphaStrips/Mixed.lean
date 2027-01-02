/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaStrips.Puncture
public import TopologyByExample.Theorems.AlphaQuotients.Products
public import TopologyByExample.Theorems.AlphaStrips.Lower
public import TopologyByExample.Theorems.AlphaProductsBound

/-!
# Countable products of compactifications from different systems

Every factor has a proper presentation by a space with the first
property and preserves strong Fréchet selection in products. Both
product conclusions follow for any countable list of factors. The
other four α-properties and strict Fréchet selection all have the
same criterion on such a product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Strips

open CardinalCharacteristics

/-- The alternative giving the first property. -/
def Good (J : Set BoundingIndex) (C : Set ℕ) := #J < boundingNumber ∨ Cᶜ.Finite

theorem System.one {J : Set BoundingIndex} {C : Set ℕ} (s : System) (hg : Good J C) :
    Space .one (s.K J C) :=
  (Psi.space_iff (s.almostDisjoint J C)).mpr
    (hg.elim (fun h ↦ s.one_of_small h C) (s.one_of_cofinite J))

theorem System.good_of_three {J : Set BoundingIndex} {C : Set ℕ} (s : System)
    (h : Space .three (s.K J C)) : Good J C :=
  or_iff_not_imp_left.mpr fun hj ↦ by_contra fun hc ↦
    s.not_three (le_of_not_gt hj) hc ((Psi.space_iff (s.almostDisjoint J C)).mp h)

/-- In the presence of Fréchet closure, a common criterion for the first
and third properties controls strict selection and both intermediate
levels as well. -/
theorem levels {X : Type*} [TopologicalSpace X] {P : Prop} (hs : StronglyFrechetUrysohn X)
    (ho : P → Space .one X) (ht : Space .three X → P) :
    [P, Space .one X, Space .half X, Space .two X, Space .three X,
      StrictlyFrechetUrysohn X].TFAE := by
  have := hs.frechet
  tfae_have 1 → 2 := ho
  tfae_have 2 → 3 := one_half
  tfae_have 3 → 4 := half_two
  tfae_have 4 → 5 := two_three
  tfae_have 5 → 1 := ht
  tfae_have 4 → 6 := fun _ ↦ StrictlyFrechetUrysohn.of_alphaTwo
  tfae_have 6 → 4 := fun h ↦ h.alphaTwo
  tfae_finish

variable {I : Type} (s : I → System) (J : I → Set BoundingIndex) (C : I → Set ℕ)
  [Countable I] {Z : Type*} [TopologicalSpace Z]

/-- Arbitrary countable mixtures preserve strong Fréchet selection. -/
theorem mixed_strong (hz : StronglyFrechetUrysohn Z) :
    StronglyFrechetUrysohn ((∀ i, (s i).K (J i) (C i)) × Z) := by
  have : ∀ i, T2Space ((s i).K (J i) univ) := fun i ↦ (s i).hausdorff _ _
  choose p hp using fun i ↦ (s i).forget (J i) univ (subset_univ (C i))
  exact FirstFibres.productive hp (fun i ↦ two_three (one_two ((s i).full _)))
    (fun i _ _ ↦ (s i).prod_strong _ _) hz

/-- Arbitrary countable mixtures preserve the fourth property. -/
theorem mixed_four (hz : Space .four Z) :
    Space .four ((∀ i, (s i).K (J i) (C i)) × Z) :=
  Product.FourTest.prod (Product.four_of_strong fun _ _ ↦ mixed_strong s J C) hz

/-- On a countable product the fourth property and strong selection
always hold. At the other four levels the answer is coordinatewise. -/
theorem mixed :
    let X := ∀ i, (s i).K (J i) (C i)
    StronglyFrechetUrysohn X ∧ Space .four X ∧
      [∀ i, Good (J i) (C i), Space .one X, Space .half X, Space .two X, Space .three X,
        StrictlyFrechetUrysohn X].TFAE := by
  have hs : StronglyFrechetUrysohn (∀ i, (s i).K (J i) (C i)) :=
    (mixed_strong s J C (Z := Unit) StrictlyFrechetUrysohn.of_firstCountable.strong).inducing
      (Homeomorph.prodUnique _ Unit).symm.isInducing
  exact ⟨hs, hs.alphaFour, levels hs (fun h ↦ one_pi fun i ↦ (s i).one (h i))
    (fun h i ↦ (s i).good_of_three (of_pi h i))⟩

end TopologyByExample.Alpha.Strips
