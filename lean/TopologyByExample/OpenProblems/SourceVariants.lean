/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Questions closer to their sources than the settled statements

Each question here follows up a catalogue entry that has been settled as stated, where the
source asks something different or where the answer used a degenerate case. The settled
statements are unchanged.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.SourceVariants

/-- Condensation of the function space of the Cantor cube of weight `ω₁`
[qagt-v35n1-p1-tkachuk, Problem 68, p. 36; Type C (Consistency)]. Does `C_p({0,1}^{ω₁})` admit a
continuous bijection onto a compact Hausdorff space in ZFC? -/
def CpCantorCubeOmegaOneCondensesCompact : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K)
    (f : CpSpace (OrdinalCombinatorics.OmegaOne → Bool) → K),
    CompactSpace K ∧ T2Space K ∧ Continuous f ∧ Bijective f

/-- Manifolds of weight `< 𝔠` under `¬CH` [handbook-set-theoretic-topology, Ch. 14,
Problem 4.19, p. 661; Type C (Consistency)]: is it consistent with `¬CH` that every connected
general `n`-manifold (`n ≥ 1`) of weight `< 𝔠` either is a Moore space or contains an embedded
copy of `ω₁`? -/
def ConsistentNotChManifoldWeightLtCDevelopableOrOmegaOne : Prop :=
  (Cardinal.aleph 1 : Cardinal.{0}) < Cardinal.continuum ∧
    ∀ (n : ℕ), 1 ≤ n → ∀ (M : Type) [TopologicalSpace M],
      EncyclopediaAndHandbook.IsGeneralNManifold n M → ConnectedSpace M →
      topWeight M < (Cardinal.continuum : Cardinal.{0}) →
      IsMooreSpace M ∨ ∃ e : TopologyByExample.OmegaOne → M, IsEmbedding e

/-- Vaughan's question on reducing `2^𝔠` in the countable-compactness test for products of
families [handbook-set-theoretic-topology, Ch. 12, p. 587; Type A (ZFC)]: is there a cardinal
`κ < 2^𝔠` such that a product of `T₃.₅` spaces is countably compact whenever all its
subproducts of at most `κ` factors are? -/
def VaughanReduceTwoPowCInFamilyProductCountableCompactness : Prop :=
  ∃ κ : Cardinal.{0}, κ < (2 : Cardinal.{0}) ^ (Cardinal.continuum : Cardinal.{0}) ∧
    ∀ (I : Type) (X : I → Type) [∀ i, TopologicalSpace (X i)], (∀ i, T35Space (X i)) →
      (∀ J : Set I, #J ≤ κ → CountablyCompactSpace (∀ i : J, X i)) →
      CountablyCompactSpace (∀ i, X i)

/-- Countably paracompact normal space with a Dowker square in ZFC
[pearl-2007-open-problems-ii, Ch. 63, Question 3.8, p. 686, a variant; Type B (Consistency /
Independence)]. Does there exist in ZFC a normal, countably paracompact `T₁` space whose square is
a Dowker space? -/
def NormalCountablyParacompactDowkerSquareZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ CountablyParacompactSpace X ∧ IsDowkerSpace (X × X)

/-- Product of two linearly Lindelöf `p`-spaces [pearl-2007-open-problems-ii, Ch. 26 (Pearl),
Question 20, p. 230, a variant; Type A (ZFC)]. Is the product of any two linearly Lindelöf
Tychonoff `p`-spaces linearly Lindelöf? -/
def ProductTwoLinearlyLindelofPSpacesLinearlyLindelof : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → LinearlyLindelofSpace X → LinearlyLindelofSpace Y →
    (∃ 𝒰 : ℕ → Set (Set (StoneCech X)),
      (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ range (stoneCechUnit : X → StoneCech X) ⊆ ⋃₀ 𝒰 n) ∧
      ∀ x : X, (⋂ n, starPoint (stoneCechUnit x) (𝒰 n)) ⊆
        range (stoneCechUnit : X → StoneCech X)) →
    (∃ 𝒱 : ℕ → Set (Set (StoneCech Y)),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V) ∧ range (stoneCechUnit : Y → StoneCech Y) ⊆ ⋃₀ 𝒱 n) ∧
      ∀ y : Y, (⋂ n, starPoint (stoneCechUnit y) (𝒱 n)) ⊆
        range (stoneCechUnit : Y → StoneCech Y)) →
    LinearlyLindelofSpace (X × Y)

/-- The closures of the interiors of the zero sets of a space. -/
def regularZeroSets (W : Type) [TopologicalSpace W] : Set (Set W) :=
  {S | ∃ A : Set W, IsZeroSet A ∧ S = closure (interior A)}

/-- A `z`-irreducible map: a perfect irreducible surjection for which taking images is a
bijection between the closures of interiors of zero sets. -/
def IsZIrreducible {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] (f : Y → Z) : Prop :=
  IsPerfectMap f ∧ Surjective f ∧
    (∀ A : Set Y, IsClosed A → f '' A = univ → A = univ) ∧
    BijOn (fun A : Set Y ↦ f '' A) (regularZeroSets Y) (regularZeroSets Z)

/-- Projectivity of Tychonoff quasi-F-spaces in the category of `z`-irreducible maps
[porter-woods-1988-extensions-absolutes, Ch. 9 Problem 9K(4) Notes, p. 761; Type A (ZFC)]. Is
every Tychonoff quasi-F-space projective in the category of Tychonoff spaces and `z`-irreducible
maps? -/
def QuasiFSpaceProjectiveInZIrreducibleCategory : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ U : Set X, IsCozeroSet U → Dense U → IsCStarEmbedded U) →
    ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
      T35Space Y → T35Space Z →
      ∀ (f : Y → Z) (g : X → Z), IsZIrreducible f → IsZIrreducible g →
        ∃ h : X → Y, IsZIrreducible h ∧ f ∘ h = g

/-- Chatyrko's problem on `trdim` and the Cantor set, for normal products
[pearl-2003-topology-proceedings-problems, Contributed Problems R9, p. 52, a variant; Type A
(ZFC)]. If `X` is a `T₁` space and `X` and `X × 2^ℕ` are normal, does `trdim(X) ≤ α` hold if and
only if `trdim(X × 2^ℕ) ≤ α`? -/
def TrdimProductCantorSetInvariantOfNormalProduct : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    NormalSpace X → T1Space X → NormalSpace (X × (ℕ → Bool)) →
    (PearlTopologyProceedings1.TransfiniteCoveringDimLe α X ↔
      PearlTopologyProceedings1.TransfiniteCoveringDimLe α (X × (ℕ → Bool)))

/-- Kimura's problem on compactifications and transfinite dimensions, for metrizable spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems R8, p. 52; Type A (ZFC)]. Does
there exist a metrizable space possessing `trdim` such that none of its Hausdorff
compactifications possesses `trind`? -/
def MetrizableTrdimNoCompactificationWithTrind : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (α : Ordinal.{0}),
    MetrizableSpace X ∧ PearlTopologyProceedings1.TransfiniteCoveringDimLe α X ∧
    ∀ (K : Type) [TopologicalSpace K] (e : X → K),
      CompactSpace K → T2Space K → IsEmbedding e → Dense (range e) →
      ∀ β : Ordinal.{0}, ¬ PearlTopologyProceedings1.TransfiniteSmallIndLe β K

/-- A space is `α`-normal if disjoint closed sets `A` and `B` have disjoint open sets `U` and `V`
such that `A ∩ U` is dense in `A` and `B ∩ V` is dense in `B`. -/
def IsAlphaNormal (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧
      A ⊆ closure (A ∩ U) ∧ B ⊆ closure (B ∩ V) ∧ Disjoint U V

/-- Compactness from `α`-normal powers [pearl-2003-topology-proceedings-problems, Question 6,
p. 158; Type A (ZFC)]. If every power of a `T₁` space is `α`-normal, must the space be compact? -/
def AllPowersAlphaNormalImpliesCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → (∀ κ : Type, IsAlphaNormal (κ → X)) → CompactSpace X

end TopologyByExample.OpenProblems.SourceVariants
