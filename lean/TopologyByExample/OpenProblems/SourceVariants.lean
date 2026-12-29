/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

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

/-- A `T₁` space is *stratifiable over* `κ` if every open set `U` has open sets `S α U`, for
`α < κ`, whose closures lie in `U` and whose union is `U`, monotone in `U` and in `α`. No
additivity is assumed. -/
def IsStratifiableOver (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ S : κ.ord.ToType → Set X → Set X,
    (∀ α U, IsOpen U → IsOpen (S α U) ∧ closure (S α U) ⊆ U) ∧
    (∀ U, IsOpen U → ⋃ α, S α U = U) ∧
    (∀ α U W, IsOpen U → IsOpen W → U ⊆ W → S α U ⊆ S α W) ∧
    (∀ α β U, IsOpen U → α ≤ β → S α U ⊆ S β U)

/-- A space is *linearly stratifiable of cardinality* `κ` if `κ` is the least infinite cardinal
over which it is stratifiable. -/
def IsLinearlyStratifiableAt (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ℵ₀ ≤ κ ∧ IsStratifiableOver κ X ∧
    ∀ μ : Cardinal.{0}, ℵ₀ ≤ μ → μ < κ → ¬ IsStratifiableOver μ X

/-- A linearly ordered family of sets is *linearly closure-preserving* if closure commutes with
the union over every set of indices that is bounded above. -/
def IsLinearlyClosurePreserving {X I : Type} [TopologicalSpace X] [LinearOrder I]
    (B : I → Set X) : Prop :=
  ∀ J : Set I, BddAbove J → closure (⋃ i ∈ J, B i) = ⋃ i ∈ J, closure (B i)

/-- A linear order has a cofinal subset of order type `κ`. -/
def HasCofinalOrderType (κ : Cardinal.{0}) (I : Type) [LinearOrder I] : Prop :=
  ∃ c : κ.ord.ToType → I, StrictMono c ∧ ∀ i, ∃ α, i ≤ c α

/-- `M₂` *over* `κ`: a regular `T₁` space with a linearly closure-preserving quasi-base having a
cofinal set of order type `κ`. -/
def IsMTwoOver (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧ ∃ (I : Type) (_ : LinearOrder I) (B : I → Set X),
    HasCofinalOrderType κ I ∧ IsLinearlyClosurePreserving B ∧
      ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ i, x ∈ interior (B i) ∧ B i ⊆ U

/-- `M₁` *over* `κ`: a regular `T₁` space with a linearly closure-preserving base having a cofinal
set of order type `κ`. -/
def IsMOneOver (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧ ∃ (I : Type) (_ : LinearOrder I) (B : I → Set X),
    HasCofinalOrderType κ I ∧ IsLinearlyClosurePreserving B ∧ IsTopologicalBasis (range B)

/-- `M₀` *over* `κ`: a regular `T₁` space with a linearly closure-preserving base of clopen sets
having a cofinal set of order type `κ`. -/
def IsMZeroOver (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧ ∃ (I : Type) (_ : LinearOrder I) (B : I → Set X),
    HasCofinalOrderType κ I ∧ IsLinearlyClosurePreserving B ∧ IsTopologicalBasis (range B) ∧
      ∀ i, IsClopen (B i)

/-- Quasi-bases of linearly stratifiable spaces without additivity [encyclopedia-general-topology,
e-13, p. 282; Type A (ZFC)]: if an uncountable regular cardinal `κ` is the least infinite cardinal
over which `X` is stratifiable, is `X` an `M₂`-space over `κ`? -/
def LinearlyStratifiableImpliesMTwo : Prop :=
  ∀ (κ : Cardinal.{0}), (ℵ₀ : Cardinal.{0}) < κ → κ.IsRegular →
    ∀ (X : Type) [TopologicalSpace X], IsLinearlyStratifiableAt κ X → IsMTwoOver κ X

/-- Bases of linearly stratifiable spaces without additivity [encyclopedia-general-topology,
e-13, p. 282; Type A (ZFC)]: if an uncountable regular cardinal `κ` is the least infinite cardinal
over which `X` is stratifiable, is `X` an `M₁`-space over `κ`? -/
def LinearlyStratifiableImpliesMOne : Prop :=
  ∀ (κ : Cardinal.{0}), (ℵ₀ : Cardinal.{0}) < κ → κ.IsRegular →
    ∀ (X : Type) [TopologicalSpace X], IsLinearlyStratifiableAt κ X → IsMOneOver κ X

/-- Clopen bases of strongly zero-dimensional linearly stratifiable spaces without additivity
[encyclopedia-general-topology, e-13, p. 282; Type A (ZFC)]: if `X` is strongly zero-dimensional
and an uncountable regular cardinal `κ` is the least infinite cardinal over which `X` is
stratifiable, is `X` an `M₀`-space over `κ`? -/
def StronglyZeroDimLinearlyStratifiableImpliesMZero : Prop :=
  ∀ (κ : Cardinal.{0}), (ℵ₀ : Cardinal.{0}) < κ → κ.IsRegular →
    ∀ (X : Type) [TopologicalSpace X],
      StronglyZeroDimensional X → IsLinearlyStratifiableAt κ X → IsMZeroOver κ X

/-- Clopen `π`-bases of metrizable spaces with a Vietoris selection [pearl-2007-open-problems-ii,
Ch. 17, Questions 12 and 13, p. 167; Type A (ZFC)]: must every infinite metrizable space in which
each point is an intersection of clopen sets, and which has a continuous Vietoris selection,
have a clopen `π`-base? -/
def MetrizableVietorisSelectionClopenPiBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → MetrizableSpace X → TotallySeparatedSpace X →
      Opit2Ch01To17.HasVietorisSelection X →
        ∀ U : Set X, IsOpen U → U.Nonempty → ∃ V : Set X, IsClopen V ∧ V.Nonempty ∧ V ⊆ U

/-- Normal manifolds of dimension at least two whose covering and large inductive dimensions
agree and exceed the manifold dimension [pearl-2007-open-problems-ii, Ch. 57, Question 7 remark,
p. 628; Type C (Consistency)]: for every `n ≥ 2`, is there a normal connected `n`-manifold `M`
with `dim M = Ind M` finite and greater than `n`? -/
def NormalManifoldEqualDimLargeIndGtNFromTwo : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∃ (M : Type) (_ : TopologicalSpace M) (k : ℕ),
      Opit2Ch57To70.IsTopManifold n M ∧ NormalSpace M ∧ n < k ∧
      CoveringDimLe k M ∧ ¬ CoveringDimLe (k - 1) M ∧
      LargeInductiveDimLe k M ∧ ¬ LargeInductiveDimLe (k - 1) M

open PorterWoodsMonkSetTheory in
/-- Collapse of the continuum by nonstabilising intersections of ideals
[zapletal-2008-forcing-idealized, Question 7.1.2, p. 303; Type A (ZFC)]. Let `I` be the
intersection of a decreasing sequence of universally Baire, Borel generated `σ`-ideals `Is n` on
a Polish space such that every `I`-positive Borel set has, for each `n`, an `I`-positive Borel
subset in `Is n`. Must the forcing with `I`-positive Borel sets collapse the continuum to `ℵ₀`?
The sets `E n x` code a name for a partial map from `ℕ` onto the ground model reals: conditions
in `E n x` force the value `x` at `n`. -/
def NonstabilizingIntersectionCollapsesContinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Is : ℕ → Set (Set X)),
    IsPolishSpace X → (∀ n, IsBorelSigmaIdeal (Is n)) →
    (∀ n, ∀ A : Set ((ℕ → Bool) × X), IsUniversallyBaire A →
      IsUniversallyBaire {y : ℕ → Bool | {x | (y, x) ∈ A} ∈ Is n}) →
    (∀ n, Is (n + 1) ⊆ Is n) →
    let I : Set (Set X) := ⋂ n, Is n
    (∀ B : Set X, IsBorelSet B → B ∉ I →
      ∀ n, ∃ D : Set X, IsBorelSet D ∧ D ⊆ B ∧ D ∈ Is n ∧ D ∉ I) →
    ∃ E : ℕ → (ℕ → Bool) → Set (IdealPoset X I),
      (∀ n x y, x ≠ y → ∀ p ∈ E n x, ∀ q ∈ E n y, p.val ∩ q.val ∈ I) ∧
      ∀ x (p : IdealPoset X I), ∃ n, ∃ q ∈ E n x, p.val ∩ q.val ∉ I

/-- Finite productivity of regular sequential `c_ω`-spaces [qagt-v41n1-p29-hrusak, Question 1,
p. 4 (regular variant); Type A (ZFC)]. Is the product `X × Y` of any two regular Hausdorff
sequential `c_ω`-spaces a sequential `c_ω`-space? -/
def HrusakShibakovRegularSequentialCOmegaFiniteProducts : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T3Space X → T3Space Y → SequentialSpace X → SequentialSpace Y →
    QagtPartQ3.IsCOmegaSpace X → QagtPartQ3.IsCOmegaSpace Y →
    SequentialSpace (X × Y) ∧ QagtPartQ3.IsCOmegaSpace (X × Y)

/-- Whether `F_Σ`, the set of free ultrafilters on `ℕ` none of whose members has a convergent
sum of reciprocals, admits an open continuous surjection onto `ℕ*`
[hart-van-mill-2025, Problem 18]. -/
def HartVanMillSummableRemainderOpenMapOntoBetaNatRemainder : Prop :=
  let F : Set BetaNatRemainder :=
    {p | ∀ A ∈ p.val, ¬ Summable (fun k : A ↦ ((k : ℕ) : ℝ)⁻¹)}
  ∃ f : ↥F → BetaNatRemainder, Continuous f ∧ IsOpenMap f ∧ Surjective f

open CardinalInvariantsAndPartitions in
/-- Pseudoradial `C_p(X)` that is not R-monolithic [encyclopedia-general-topology, d-4, p. 167;
Type A (ZFC)]. Is there a Tychonoff space `X` with `C_p(X)` pseudoradial for which some
`B ⊆ closure A` is closed under limits of well-ordered sequences of length at most
`max ℵ₀ #A` but is not closed? -/
def CpPseudoradialNotRMonolithic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsPseudoradialSpace (CpSpace X) ∧
    ∃ A B : Set (CpSpace X), B ⊆ closure A ∧ ¬ IsClosed B ∧
      ∀ (S : Set (CpSpace X)) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S)
        (f : CpSpace X), S ⊆ B → #S ≤ max ℵ₀ #A →
        Tendsto (Subtype.val : S → CpSpace X) atTop (𝓝 f) → f ∈ B

/-- Baire tree of size at most `𝔠`, with levels of any size and special off-diagonal square
[handbook-set-theoretic-topology, Ch. 6, Remark 9.15(vi), p. 289; Type A (ZFC)]. Does there
exist in ZFC a branching Baire tree `U` of height at most `ω₁` and cardinality at most `𝔠` such
that `{(t, u) ∈ U × U : ht t = ht u ∧ t ≠ u}` is a countable union of antichains? -/
def ZfcBaireTreeWideLevelsSpecialOffDiagonal : Prop :=
  ∃ (U : Type) (_ : PartialOrder U) (ht : U → (Cardinal.aleph 1 : Cardinal.{0}).ord.ToType),
    Nonempty U ∧ (∀ x y : U, y < x → ht y < ht x) ∧
    (∀ x : U, ∀ β, β < ht x → ∃! y : U, y < x ∧ ht y = β) ∧
    #U ≤ (Cardinal.continuum : Cardinal.{0}) ∧
    (∀ x : U, ∃ y z : U, x ≤ y ∧ x ≤ z ∧ ¬ y ≤ z ∧ ¬ z ≤ y) ∧
    (∀ D : ℕ → Set U,
      (∀ n, (∀ x : U, ∃ y ∈ D n, x ≤ y) ∧ ∀ x ∈ D n, ∀ y : U, x ≤ y → y ∈ D n) →
      ∀ x : U, ∃ y : U, x ≤ y ∧ ∀ n, y ∈ D n) ∧
    ∃ f : {p : U × U // ht p.fst = ht p.snd ∧ p.fst ≠ p.snd} → ℕ,
      ∀ p q, f p = f q → p ≠ q →
        ¬ (p.val.fst ≤ q.val.fst ∧ p.val.snd ≤ q.val.snd)

open PearlTopologyProceedings1 SetTheory in
/-- Good's `MA + ¬CH` question on countable paracompactness of normal squares
[pearl-2003-topology-proceedings-problems, Contributed Problems P38, p. 50; Type B (Conditional)].
Does `MA + ¬CH` imply that a normal square of a normal countably paracompact `T₁` space is
countably paracompact? TBE-OP-4347 states the conclusion alone. It is a model question: a model
of `MA + ¬CH` in which the conclusion fails answers it. -/
def NormalSquareCountablyParacompactOfMaNotCh : Prop :=
  MartinsAxiom ∧ (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) →
    PearlP38MaNotChNormalSquareCountablyParacompact

/-- Separable locally connected Suslinian continua [pearl-2007-open-problems-ii, Ch. 65,
Problem 5.5, p. 706, with the local connectedness assumed in the original question;
Type A (ZFC)]. Is every separable locally connected Suslinian continuum hereditarily
separable? -/
def SeparableLocallyConnectedSuslinianContinuumHereditarilySeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Opit2Ch57To70.IsSuslinianContinuum X →
    SeparableSpace X → LocallyConnectedSpace X → HereditarilySeparableSpace X

/-- `LΣ`-degree of scattered compacta of size `ℵ₁` and finite height under `MA(ℵ₁)`
[pearl-2007-open-problems-ii, Ch. 6, Problem 7, p. 48; Type B (Conditional)]. Does `MA(ℵ₁)`
imply that every scattered compact Hausdorff space of cardinality `ℵ₁` and finite
Cantor–Bendixson height `n` belongs to `LΣ(≤ n + 1)`? TBE-OP-3073 states the conclusion alone.
It is a model question: a model of `MA(ℵ₁)` in which the conclusion fails answers it. -/
def MaAlephOneScatteredCompactFiniteHeightLSigma : Prop :=
  SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) →
    Opit2Ch01To17.OkunevMaOmegaOneScatteredCompactHeightNLSigma

open PorterWoodsMonkSetTheory in
/-- An interior gap in the spectrum of Borel orders (Miller)
[miller-1995-descriptive-set-theory-forcing, Question 10.5, p. 39; Type C (Consistency)].
Is it consistent with ZFC that there are countable ordinals `3 ≤ γ < α < β` such that `γ` and
`β` are exact Borel orders of separable metrizable spaces, while `α` is not? TBE-OP-0767 does
not ask for an attained order below the gap. The index `i` stands for the class `Σ⁰_(1+i)`, so
two predecessors of `γ` mean order at least three. -/
def BorelOrderSpectrumHasInteriorGap : Prop :=
  ∃ (ι : Type) (_ : LinearOrder ι) (_ : WellFoundedLT ι) (γ α β : ι),
    #ι ≤ ℵ₀ ∧ (∃ a₀ a₁ : ι, a₀ < a₁ ∧ a₁ < γ) ∧ γ < α ∧ α < β ∧
    let Attained (δ : ι) : Prop :=
      ∃ (X : Type) (_ : TopologicalSpace X) (L : ι → Set (Set X)),
        SecondCountableTopology X ∧ MetrizableSpace X ∧
        (∀ i, ∀ A : Set X, A ∈ L i ↔
          IsOpen A ∨ ∃ f : ℕ → Set X, (∀ k, ∃ j < i, (f k)ᶜ ∈ L j) ∧ A = ⋃ k, f k) ∧
        (∀ B : Set X, IsBorelSet B → B ∈ L δ) ∧
        (∀ j < δ, ∃ B : Set X, IsBorelSet B ∧ B ∉ L j)
    Attained γ ∧ ¬ Attained α ∧ Attained β

/-- The case `m = ω` of Przymusiński's question on powers
[cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 138, p. 386; Type A (ZFC)].
For every positive `k`, is there a Tychonoff space all of whose finite powers are paracompact,
whose countable power is not paracompact, and whose Lindelöf positive finite powers are exactly
the first `k`? TBE-OP-1194 is the case of finite `m`. -/
def PrzymusinskiAllFinitePowersParacompactExactLindelofPowers : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧
      (∀ n : ℕ, ParacompactSpace (Fin n → X)) ∧ ¬ ParacompactSpace (ℕ → X) ∧
      (∀ n : ℕ, 1 ≤ n → (LindelofSpace (Fin n → X) ↔ n ≤ k))

/-- The perfectly normal form of Nyikos's question on locally connected continua
[pearl-2003-topology-proceedings-problems, Contributed Problems F29, p. 29; Type A (ZFC)].
Is there in ZFC a perfectly normal, locally connected continuum without a base of open sets
whose closures are locally connected? TBE-OP-4466 omits perfect normality, which the source
gives as a preference. -/
def PearlF29PerfectlyNormalContinuumNoLcClosureBase : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsContinuum X ∧ PerfectlyNormalSpace X ∧ LocallyConnectedSpace X ∧
    ¬ ∃ B : Set (Set X), IsTopologicalBasis B ∧ ∀ U ∈ B, LocallyConnectedSpace ↥(closure U)

/-- The three-space form of the bottleneck problem for countable spaces
[pearl-2007-open-problems-ii, Ch. 63, Question 2.7, p. 685; Type A (ZFC)]. Do there exist
three topologies on `ℕ` such that every topology on `ℕ` is comparable under topological
embeddability with at least one of them? TBE-OP-2686 gives four. -/
def GalwayThreeSpaceBottleneckCountable : Prop :=
  ∃ t : Fin 3 → TopologicalSpace ℕ, ∀ s : TopologicalSpace ℕ, ∃ i : Fin 3,
    (∃ e : ℕ → ℕ, @IsEmbedding ℕ ℕ s (t i) e) ∨ ∃ e : ℕ → ℕ, @IsEmbedding ℕ ℕ (t i) s e

/-- Uniform ultrafilters extending a countably complete filter on `κ⁺`, when `κ` carries no
free countably complete ultrafilter [van-mill-reed-1990-open-problems, Ch. 7 (Hart-van Mill),
Question 79, p. 119; Type A (ZFC)]. TBE-OP-4251 excludes only free `κ`-complete
ultrafilters. -/
def HartVanMillFilterUltrafilterCountNoCountablyCompleteUltrafilter : Prop :=
  ∀ (κ μ : Type) (ℱ : Filter μ),
    Infinite κ →
    (∀ U : Ultrafilter κ, (∀ A : ℕ → Set κ, (∀ n, A n ∈ U) → (⋂ n, A n) ∈ U) →
      ∃ x : κ, U = pure x) →
    #μ = Order.succ #κ →
    ℱ ≠ ⊥ →
    (∀ A ∈ ℱ, #A = #μ) →
    (∀ A : ℕ → Set μ, (∀ n, A n ∈ ℱ) → (⋂ n, A n) ∈ ℱ) →
    #{u : Ultrafilter μ | (∀ A ∈ u, #A = #μ) ∧ ∀ A ∈ ℱ, A ∈ u} =
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ #μ)

/-- Banakh–Choban Problem 1 with the covering dimension used by its source
[banakh-choban-2012-topological-algebra-problems, Problem 1; Type A (ZFC)].
Is every infinite Hausdorff topological group `G` a topological quotient of a Hausdorff
topological group `H` with `dim H = 0` and `w(H) = w(G)`? TBE-OP-0687 asks only for a base of
clopen sets. -/
def BanakhChobanQuotientOfStronglyZeroDimSameWeight : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → Infinite G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
      IsTopologicalGroup H ∧ T2Space H ∧ StronglyZeroDimensional H ∧ topWeight H = topWeight G ∧
      ∃ φ : H →* G, Continuous φ ∧ IsOpenMap φ ∧ Function.Surjective φ

/-- The stronger character bound for spaces with symmetrizable square
[pearl-2007-open-problems-ii, Ch. 4, Problem 18(1), p. 31; Type A (ZFC)]. If `X` is a regular
`T₁` space whose square is symmetrizable, must `χ(X) ≤ 𝔠`? TBE-OP-3464 asks for the bound
`2 ^ 𝔠`. -/
def LiuTanakaSymmetricSquareCharacterContinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → Opit2Ch01To17.IsSymmetricSpace (X × X) →
    topCharacter X ≤ Cardinal.continuum.{0}

/-- The topology on `ℕ → ℕ` whose basic open sets are given by the conditions of eventually
different real forcing: a finite initial segment, and finitely many functions to be avoided
from then on. -/
abbrev eventuallyDifferentTopology : TopologicalSpace (ℕ → ℕ) :=
  TopologicalSpace.generateFrom {U | ∃ (s : ℕ → ℕ) (m : ℕ) (F : Finset (ℕ → ℕ)),
    U = {x | (∀ n < m, x n = s n) ∧ ∀ n ≥ m, ∀ f ∈ F, x n ≠ f n}}

/-- Nontriviality of the ill-founded `ω*`-iteration of eventually different real forcing
[zapletal-2008-forcing-idealized, Question 7.4.2, p. 306; Type A (ZFC)]. Let `I` be the ideal of
eventually different real forcing, that is, the sets meagre in `eventuallyDifferentTopology`.
Can `(ℕ → ℕ)^ω` fail to be a countable union of Borel sets `H l`, where `H l` depends only on the
coordinates from `l` on and its sections at coordinate `l` belong to `I`? -/
def EventuallyDifferentForcingIdealOmegaStarNontrivial : Prop :=
  ¬ ∃ H : ℕ → Set (ℕ → ℕ → ℕ),
    (∀ l, PorterWoodsMonkSetTheory.IsBorelSet (H l)) ∧
    (∀ l (x x' : ℕ → ℕ → ℕ), (∀ u, l < u → x' u = x u) → x' l = x l →
      (x' ∈ H l ↔ x ∈ H l)) ∧
    (∀ l (x : ℕ → ℕ → ℕ),
      @IsMeagre (ℕ → ℕ) eventuallyDifferentTopology {y | Function.update x l y ∈ H l}) ∧
    (⋃ l, H l) = univ

end TopologyByExample.OpenProblems.SourceVariants
