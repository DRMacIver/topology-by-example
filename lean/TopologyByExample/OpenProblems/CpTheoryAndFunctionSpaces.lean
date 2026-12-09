/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Metacompactness

/-!
# Open Problems in `C_p`-Theory and Function Spaces

This module formalizes open problems on spaces of continuous functions `C_p(X)` endowed with
the topology of pointwise convergence, together with open problems on splitting, compact-open,
and Isbell topologies on `C(Y, Z)`. Standing convention throughout `C_p`-theory: base spaces
are Tychonoff (`T35Space`), with explicit `[Nonempty X]` or `[Infinite X]` hypotheses wherever
finite or empty spaces would otherwise be degenerate.

Primary sources include Arhangel'skii's chapter in *Open Problems in Topology* (1990),
Georgiou--Iliadis--Mynard, Okunev, and Tkachuk in *Open Problems in Topology II* (2007), the
*Encyclopedia of General Topology* (2004), Tsaban's selection-principles survey (2011), and
Tkachuk's *A `C_p`-Theory Problem Book* volumes and QAGT surveys (2017, 2023).

Every entry is a pure Lean 4 `Prop` definition, completely self-contained and without
incomplete proofs, custom postulates, or classical choice imports.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-! ### 1. Homeomorphism, Linear Equivalence, and Product Arithmetic of `C_p(X)` -/

/-- Linear homeomorphism of C_p(X) and C_p(X) x R for infinite compacta
[van-mill-reed-1990-open-problems, Ch. 31, Problem 1 (compact case), p. 604]. For every infinite
compact Hausdorff space X, is C_p(X) linearly homeomorphic to C_p(X) x R (equivalently, are X
and X + 1 l-equivalent)? -/
def CpProdRealLinearHomeoCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → T2Space X →
    AreLEquivalent X (X ⊕ Unit)

/-- Homeomorphism of C_p(X) and C_p(X) x R for infinite compacta
[van-mill-reed-1990-open-problems, Ch. 31, Problem 2 (compact case), p. 604]. For every infinite
compact Hausdorff space X, is C_p(X) homeomorphic to C_p(X) x R (equivalently, are X and X + 1
t-equivalent)? -/
def CpProdRealHomeoCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → T2Space X →
    AreTEquivalent X (X ⊕ Unit)

/-- Homeomorphism of C_p(X) and C_p(X) x R for infinite Tychonoff spaces
[encyclopedia-general-topology, Spaces of Functions in Pointwise Topology, p. 133]. For every
infinite Tychonoff space X, is C_p(X) homeomorphic to C_p(X) x R (equivalently, are X and X + 1
t-equivalent)? -/
def CpProdRealHomeoGeneral : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → AreTEquivalent X (X ⊕ Unit)

/-- Linear homeomorphism of C_p(X) with its square for compact metrizable X
[van-mill-reed-1990-open-problems, Ch. 31, Problem 4 (compact metrizable linear case), p. 605].
For every infinite compact metrizable space X, is C_p(X) linearly homeomorphic to C_p(X) x
C_p(X) (equivalently, are X and X + X l-equivalent)? -/
def CpSquareLinearHomeoCompactMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → MetrizableSpace X →
    AreLEquivalent X (X ⊕ X)

/-- Homeomorphism of C_p(X) with its square for compact metrizable X
[encyclopedia-general-topology, Spaces of Functions in Pointwise Topology, p. 135]. For every
infinite compact metrizable space X, is C_p(X) homeomorphic to C_p(X) x C_p(X) (equivalently,
are X and X + X t-equivalent)? -/
def CpSquareHomeoCompactMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → MetrizableSpace X →
    AreTEquivalent X (X ⊕ X)

/-- Continuous surjection from C_p(X) onto C_p(X) x C_p(X) [van-mill-reed-1990-open-problems,
Ch. 31, Problem 5, p. 605]. For every infinite Tychonoff space X, does there exist a continuous
surjection from C_p(X) onto C_p(X) x C_p(X)? -/
def CpContinuousSurjectionOntoSquare : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X →
    ∃ f : CpSpace X → CpSpace X × CpSpace X, Continuous f ∧ Surjective f

/-- Continuous surjection from C_p(X) onto its square for compact X
[van-mill-reed-1990-open-problems, Ch. 31, Problem 5 (compact case), p. 605]. For every infinite
compact Hausdorff space X, does there exist a continuous surjection from C_p(X) onto C_p(X) x
C_p(X)? -/
def CpContinuousSurjectionOntoSquareCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → T2Space X →
    ∃ f : CpSpace X → CpSpace X × CpSpace X, Continuous f ∧ Surjective f

/-- Countable power stability of C_p(X) for infinite countable spaces
[encyclopedia-general-topology, Spaces of Functions in Pointwise Topology, p. 135]. For every
infinite countable Tychonoff space X, is C_p(X) homeomorphic to its countable Cartesian power
C_p(X)^omega? -/
def CpCountablePowerHomeoCountableSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → Countable X →
    Nonempty (CpSpace X ≃ₜ (ℕ → CpSpace X))

/-! ### 2. `t`-Equivalence, `l`-Equivalence, and Covering Dimension -/

/-- Are C_p([0, 1]) and C_p([0, 1]^2) homeomorphic? [encyclopedia-general-topology, Spaces of
Functions in Pointwise Topology, p. 134]. Are the pointwise function spaces C_p([0, 1]) and
C_p([0, 1] x [0, 1]) homeomorphic (i.e., are [0, 1] and [0, 1]^2 t-equivalent)? -/
def CpIntervalHomeoCpSquare : Prop :=
  AreTEquivalent (Set.Icc (0 : ℝ) 1) (Set.Icc (0 : ℝ) 1 × Set.Icc (0 : ℝ) 1)

/-- Are C_p(2^omega) and C_p([0, 1]) homeomorphic? [encyclopedia-general-topology, Spaces of
Functions in Pointwise Topology, p. 134]. Is the Cantor set 2^omega t-equivalent to the closed
unit interval [0, 1] (i.e., are C_p(2^omega) and C_p([0, 1]) homeomorphic)? -/
def CpCantorHomeoCpInterval : Prop :=
  AreTEquivalent (ℕ → Bool) (Set.Icc (0 : ℝ) 1)

/-- Preservation of covering dimension under t-equivalence [van-mill-reed-1990-open-problems,
Ch. 31, Problem 20, p. 608]. If X and Y are t-equivalent Tychonoff spaces and dim X <= n, must
dim Y <= n? -/
def TEquivPreservesCoveringDim : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ),
    T35Space X → T35Space Y → AreTEquivalent X Y →
    CozeroCoveringDimLe n X → CozeroCoveringDimLe n Y

/-- Preservation of covering dimension under t-equivalence for compacta
[van-mill-reed-1990-open-problems, Ch. 31, Problem 20 (compact case), p. 608]. If X and Y are
t-equivalent compact Hausdorff spaces and dim X <= n, must dim Y <= n? -/
def TEquivPreservesCoveringDimCompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ),
    T35Space X → T35Space Y → CompactSpace X → T2Space X →
    CompactSpace Y → T2Space Y → AreTEquivalent X Y →
    CoveringDimLe n X → CoveringDimLe n Y

/-- Monotonicity of covering dimension for linear topological factors of C_p(X)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 23, p. 609]. If C_p(Y) is a linear
topological factor of C_p(X) (equivalently, there exist continuous linear maps T : C_p(X) ->
C_p(Y) and S : C_p(Y) -> C_p(X) with T o S = id) and dim X <= n, must dim Y <= n? -/
def LinearFactorCoveringDimMonotone : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ),
    T35Space X → T35Space Y →
    (∃ (T : CpSpace X → CpSpace Y) (S : CpSpace Y → CpSpace X),
      Continuous T ∧ Continuous S ∧ (∀ g, T (S g) = g) ∧
      (∀ f₁ f₂ : CpSpace X, ∀ y : Y,
        (T ⟨fun x => f₁.val x + f₂.val x, f₁.property.add f₂.property⟩).val y =
        (T f₁).val y + (T f₂).val y) ∧
      (∀ (c : ℝ) (f : CpSpace X) (y : Y),
        (T ⟨fun x => c * f.val x,
          (continuous_const : Continuous fun _ : X => c).mul f.property⟩).val y =
        c * (T f).val y) ∧
      (∀ g₁ g₂ : CpSpace Y, ∀ x : X,
        (S ⟨fun y => g₁.val y + g₂.val y, g₁.property.add g₂.property⟩).val x =
        (S g₁).val x + (S g₂).val x) ∧
      (∀ (c : ℝ) (g : CpSpace Y) (x : X),
        (S ⟨fun y => c * g.val y,
          (continuous_const : Continuous fun _ : Y => c).mul g.property⟩).val x =
        c * (S g).val x)) →
    CozeroCoveringDimLe n X → CozeroCoveringDimLe n Y

/-- Is the Lindelof property preserved by t-equivalence? [encyclopedia-general-topology, Spaces
of Functions in Pointwise Topology, p. 134]. If X and Y are t-equivalent Tychonoff spaces and X
is Lindelof, must Y be Lindelof? -/
def TEquivPreservesLindelof : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    LindelofSpace X → LindelofSpace Y

/-- Metrizability of first-countable spaces t-equivalent to separable metrizable spaces
[encyclopedia-general-topology, Spaces of Functions in Pointwise Topology, p. 134]. If a
first-countable Tychonoff space Y is t-equivalent to a separable metrizable space X, must Y be
metrizable? -/
def TEquivFirstCountableToSeparableMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → SeparableSpace X → MetrizableSpace X →
    FirstCountableTopology Y → AreTEquivalent X Y → MetrizableSpace Y

/-- t-equivalence of every infinite compactum to one with a convergent sequence
[van-mill-reed-1990-open-problems, Ch. 31, Problem 25, p. 609]. Is every infinite compact
Hausdorff space X t-equivalent to some compact Hausdorff space Y that contains a nontrivial
convergent sequence? -/
def CompactTEquivToCompactWithConvergentSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → T2Space X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ CompactSpace Y ∧ T2Space Y ∧
      HasNontrivialConvergentSequence Y ∧ AreTEquivalent X Y

/-- l-equivalence of every nonempty compactum to one with a point of countable character
[van-mill-reed-1990-open-problems, Ch. 31, Problem 26, p. 610]. Is every nonempty compact
Hausdorff space X l-equivalent to some compact Hausdorff space Y that possesses a point of
countable character? -/
def CompactLEquivToCompactWithFirstCountablePoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X → CompactSpace X → T2Space X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ CompactSpace Y ∧ T2Space Y ∧
      (∃ y : Y, topCharacterAt Y y ≤ ℵ₀) ∧ AreLEquivalent X Y

/-- t-equivalence of X and X x (omega + 1) for infinite compact metrizable X
[van-mill-reed-1990-open-problems, Ch. 31, Problem 38, p. 612]. For every infinite compact
metrizable space X, is X t-equivalent to X x S, where S is a convergent sequence with its limit
(OnePoint N)? -/
def CompactMetrizableTEquivProdConvergentSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → MetrizableSpace X →
    AreTEquivalent X (X × OnePoint ℕ)

/-! ### 3. Tightness and `t`-Equivalence -/

/-- Tightness of a space t-equivalent to a compact space [pearl-2007-open-problems-ii, Ch. 53,
Problem 3, p. 582]. If X is a compact Hausdorff space and Y is a Tychonoff space t-equivalent to
X, must t(X) = t(Y)? -/
def TEquivCompactTightnessEqual : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → CompactSpace X → T2Space X →
    AreTEquivalent X Y → topTightness X = topTightness Y

/-- Tightness of t-equivalent sigma-compact spaces [pearl-2007-open-problems-ii, Ch. 53, Problem
2 (t-equivalence), p. 582]. If X and Y are t-equivalent sigma-compact Tychonoff spaces, must
t(X) = t(Y)? -/
def TEquivSigmaCompactTightnessEqual : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → SigmaCompactSpace X → SigmaCompactSpace Y →
    AreTEquivalent X Y → topTightness X = topTightness Y

/-- Tightness of l-equivalent sigma-compact spaces [pearl-2007-open-problems-ii, Ch. 53, Problem
2 (l-equivalence), p. 582]. If X and Y are l-equivalent sigma-compact Tychonoff spaces, must
t(X) = t(Y)? -/
def LEquivSigmaCompactTightnessEqual : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → SigmaCompactSpace X → SigmaCompactSpace Y →
    AreLEquivalent X Y → topTightness X = topTightness Y

/-- Countable tightness of compact subspaces of C_p(C_p(X)) [pearl-2007-open-problems-ii, Ch.
53, Problem 9, p. 583]. If X is a compact Hausdorff space of countable tightness, must every
compact subspace K of C_p(C_p(X)) have countable tightness? -/
def CompactSubspaceOfCpCpHasCountableTightness : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → CountablyTightSpace X →
    ∀ K : Set (CpSpace (CpSpace X)), IsCompact K → CountablyTightSpace K

/-- Embedding omega_1 + 1 into C_p(C_p(X)) for countably tight compact X
[pearl-2007-open-problems-ii, Ch. 53, Problem 10, p. 583]. Does there exist a compact Hausdorff
space X of countable tightness such that the ordinal space omega_1 + 1 embeds into C_p(C_p(X))? -/
def OmegaOnePlusOneInCpCpOfCountablyTightCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ CompactSpace X ∧ T2Space X ∧ CountablyTightSpace X ∧
    ∃ f : OnePoint OmegaOne → CpSpace (CpSpace X), IsEmbedding f

/-- Countable tightness of compact subspaces of C_p(X) for Lindelof X
[van-mill-reed-1990-open-problems, Ch. 31, Problem 28, p. 610]. If X is a Lindelof Tychonoff
space and K is a compact subspace of C_p(X), must K have countable tightness? -/
def CompactSubspaceOfCpLindelofCountableTightness : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X →
    ∀ K : Set (CpSpace X), IsCompact K → CountablyTightSpace K

/-- Tightness of compact subspaces bounded by Lindelof degree of C_p(X)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 29, p. 610]. For every nonempty Tychonoff
space X and every compact subspace K of C_p(X), is t(K) <= L(C_p(X))? -/
def CompactSubspaceTightnessLeLindelofCp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X →
    ∀ K : Set (CpSpace X), IsCompact K →
    topTightness K ≤ topLindelofDegree (CpSpace X)

/-- Closed embedding of countably tight spaces into countably tight C_p(X)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 15, p. 607]. Does every Tychonoff space Y of
countable tightness embed as a closed subspace of C_p(X) for some Tychonoff space X such that
C_p(X) has countable tightness? -/
def CountableTightnessClosedInCountablyTightCp : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CountablyTightSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : Y → CpSpace X),
      T35Space X ∧ CountablyTightSpace (CpSpace X) ∧ IsClosedEmbedding f

/-- Closed embedding of countably tight spaces into C_p(X) for Lindelof X
[van-mill-reed-1990-open-problems, Ch. 31, Problem 16, p. 607]. Does every Tychonoff space Y of
countable tightness embed as a closed subspace of C_p(X) for some Lindelof Tychonoff space X? -/
def CountableTightnessClosedInCpOfLindelof : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CountablyTightSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : Y → CpSpace X),
      T35Space X ∧ LindelofSpace X ∧ IsClosedEmbedding f

/-! ### 4. Normality, Lindelöfness, Powers, and Closed Embeddings into `C_p(X)` -/

/-- Productivity of the Lindelof property for squares of C_p(X)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 6, p. 605]. For every Tychonoff space X, if
C_p(X) is Lindelof, must C_p(X) x C_p(X) be Lindelof? -/
def CpLindelofSquareLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace (CpSpace X) →
    LindelofSpace (CpSpace X × CpSpace X)

/-- Productivity of Lindelof C_p(X) for compact X [van-mill-reed-1990-open-problems, Ch. 31,
Problem 6 (compact case), p. 605]. For every compact Hausdorff space X, if C_p(X) is Lindelof,
must C_p(X) x C_p(X) be Lindelof? -/
def CpLindelofSquareLindelofCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    LindelofSpace (CpSpace X) → LindelofSpace (CpSpace X × CpSpace X)

/-- Productivity of normality for squares of C_p(X) [van-mill-reed-1990-open-problems, Ch. 31,
Problem 7, p. 606]. For every Tychonoff space X, if C_p(X) is normal, must C_p(X) x C_p(X) be
normal? -/
def CpNormalSquareNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → NormalSpace (CpSpace X) →
    NormalSpace (CpSpace X × CpSpace X)

/-- Productivity of normality for squares of C_p(X) when X is compact
[van-mill-reed-1990-open-problems, Ch. 31, Problem 7 (compact case), p. 606]. For every compact
Hausdorff space X, if C_p(X) is normal, must C_p(X) x C_p(X) be normal? -/
def CpNormalSquareNormalCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    NormalSpace (CpSpace X) → NormalSpace (CpSpace X × CpSpace X)

/-- Collectionwise normality of normal C_p(X, {0, 1}) [van-mill-reed-1990-open-problems, Ch. 31,
Problem 8, p. 606]. For every zero-dimensional Tychonoff space X, if C_p(X, {0, 1}) is normal,
must C_p(X, {0, 1}) be collectionwise normal? -/
def CpBoolNormalImpliesCollectionwiseNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ZeroDimensionalSpace X →
    NormalSpace {f : X → Bool // Continuous f} →
    IsCollectionwiseNormal {f : X → Bool // Continuous f}

/-- Closed embedding of the Sorgenfrey line into a Lindelof C_p(X)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 9 (Lindelof case), p. 606]. Does there exist
a Tychonoff space X such that C_p(X) is Lindelof and the Sorgenfrey line embeds as a closed
subspace of C_p(X)? -/
def SorgenfreyLineClosedInLindelofCp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (f : SorgenfreyLine → CpSpace X),
    T35Space X ∧ LindelofSpace (CpSpace X) ∧ IsClosedEmbedding f

/-- Closed embedding of the Sorgenfrey line into a normal C_p(X)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 9 (normal case), p. 606]. Does there exist a
Tychonoff space X such that C_p(X) is normal and the Sorgenfrey line embeds as a closed subspace
of C_p(X)? -/
def SorgenfreyLineClosedInNormalCp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (f : SorgenfreyLine → CpSpace X),
    T35Space X ∧ NormalSpace (CpSpace X) ∧ IsClosedEmbedding f

/-- Every Lindelof space as a closed subspace of a Lindelof C_p(X)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 11, p. 606]. Does every Lindelof Tychonoff
space Y embed as a closed subspace of C_p(X) for some Tychonoff space X with C_p(X) Lindelof? -/
def EveryLindelofClosedInLindelofCp : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → LindelofSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : Y → CpSpace X),
      T35Space X ∧ LindelofSpace (CpSpace X) ∧ IsClosedEmbedding f

/-- Hereditary Lindelof property of all finite powers of C_p(X)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 18, p. 608]. For every Tychonoff space X, if
C_p(X) is hereditarily Lindelof, must every finite power C_p(X)^n be hereditarily Lindelof? -/
def CpHereditarilyLindelofFinitePowers : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HereditarilyLindelofSpace (CpSpace X) →
    ∀ n : ℕ, HereditarilyLindelofSpace (Fin n → CpSpace X)

/-- Countable spread of all finite powers of C_p(X) [van-mill-reed-1990-open-problems, Ch. 31,
Problem 19, p. 608]. For every Tychonoff space X, if C_p(X) has countable spread, must every
finite power C_p(X)^n have countable spread? -/
def CpCountableSpreadFinitePowers : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → topSpread (CpSpace X) ≤ ℵ₀ →
    ∀ n : ℕ, topSpread (Fin n → CpSpace X) ≤ ℵ₀

/-- Lindelofness of realcompact spaces with Lindelof C_p(X) [van-mill-reed-1990-open-problems,
Ch. 31, Problem 34, p. 611]. If X is a realcompact Tychonoff space and C_p(X) is Lindelof, must
X be Lindelof? -/
def CpLindelofRealcompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → RealcompactSpace X → LindelofSpace (CpSpace X) →
    LindelofSpace X

/-! ### 5. Metacompactness in `C_p(X)`: Tkachuk's Twenty Questions -/

/-- Does metacompactness of C_p(X) imply C_p(X) is Lindelof? [pearl-2007-open-problems-ii, Ch.
55, Problem 1, p. 596]. For every Tychonoff space X, if C_p(X) is metacompact, must C_p(X) be
Lindelof? -/
def CpMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → MetacompactSpace (CpSpace X) → LindelofSpace (CpSpace X)

/-- Lindelofness of C_p(X) when all iterated C_{p,n}(X) are metacompact
[pearl-2007-open-problems-ii, Ch. 55, Problem 2, p. 596]. For a Tychonoff space X, if every
iterated pointwise function space C_{p,n}(X) (n >= 1) is metacompact, must C_p(X) be Lindelof? -/
def CpIteratedMetacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      Nonempty (F 0 ≃ₜ X) →
      (∀ n, Nonempty (F (n + 1) ≃ₜ CpSpace (F n))) →
      ∀ n, MetacompactSpace (F (n + 1))) →
    LindelofSpace (CpSpace X)

/-- Realcompactness of metacompact C_p(X) [pearl-2007-open-problems-ii, Ch. 55, Problem 3, p.
596]. For every Tychonoff space X, if C_p(X) is metacompact, must C_p(X) be realcompact? -/
def CpMetacompactImpliesRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → MetacompactSpace (CpSpace X) → RealcompactSpace (CpSpace X)

/-- Countable tightness of X from metacompactness of C_p(X) [pearl-2007-open-problems-ii, Ch.
55, Problem 4, p. 596]. For every Tychonoff space X, if C_p(X) is metacompact, must X have
countable tightness? -/
def CpMetacompactImpliesCountableTightness : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → MetacompactSpace (CpSpace X) → CountablyTightSpace X

/-- Productivity of metacompactness for squares of C_p(X) [pearl-2007-open-problems-ii, Ch. 55,
Problem 5, p. 596]. For every Tychonoff space X, if C_p(X) is metacompact, must C_p(X) x C_p(X)
be metacompact? -/
def CpMetacompactSquareMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → MetacompactSpace (CpSpace X) →
    MetacompactSpace (CpSpace X × CpSpace X)

/-- Metacompactness of the square of a Lindelof C_p(X) [pearl-2007-open-problems-ii, Ch. 55,
Problem 6, p. 596]. For every Tychonoff space X, if C_p(X) is Lindelof, must C_p(X) x C_p(X) be
metacompact? -/
def CpLindelofSquareMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace (CpSpace X) →
    MetacompactSpace (CpSpace X × CpSpace X)

/-- Countable union of metacompact subspaces of C_p(X) [pearl-2007-open-problems-ii, Ch. 55,
Problem 7, p. 596]. If C_p(X) is a countable union of metacompact subspaces, must C_p(X) itself
be metacompact? -/
def CpCountableUnionMetacompactIsMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ Y : ℕ → Set (CpSpace X),
      (⋃ n, Y n = univ) ∧ ∀ n, MetacompactSpace (Y n)) →
    MetacompactSpace (CpSpace X)

/-- Countable union of closed metacompact subspaces of C_p(X) [pearl-2007-open-problems-ii, Ch.
55, Problem 8, p. 597]. If C_p(X) is a countable union of closed metacompact subspaces, must
C_p(X) itself be metacompact? -/
def CpCountableUnionClosedMetacompactIsMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ Y : ℕ → Set (CpSpace X),
      (⋃ n, Y n = univ) ∧ ∀ n, IsClosed (Y n) ∧ MetacompactSpace (Y n)) →
    MetacompactSpace (CpSpace X)

/-- Existence of a dense metacompact subspace in every C_p(X) [pearl-2007-open-problems-ii, Ch.
55, Problem 9, p. 597]. Does C_p(X) contain a dense metacompact subspace for every Tychonoff
space X? -/
def CpHasDenseMetacompactSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    ∃ D : Set (CpSpace X), Dense D ∧ MetacompactSpace D

/-- Embedding every Tychonoff space into a space with metacompact C_p
[pearl-2007-open-problems-ii, Ch. 55, Problem 10, p. 597]. Does every Tychonoff space X embed
into a Tychonoff space Y such that C_p(Y) is metacompact? -/
def EverySpaceEmbedsInMetacompactCp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      T35Space Y ∧ IsEmbedding f ∧ MetacompactSpace (CpSpace Y)

/-- Does metacompact C_p(X) imply Lindelof C_p(X) for compact X? [pearl-2007-open-problems-ii,
Ch. 55, Problem 11, p. 597]. For every compact Hausdorff space X, if C_p(X) is metacompact, must
C_p(X) be Lindelof? -/
def CpMetacompactCompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    MetacompactSpace (CpSpace X) → LindelofSpace (CpSpace X)

/-- Countable tightness of compact X with metacompact C_p(X) [pearl-2007-open-problems-ii, Ch.
55, Problem 12, p. 597]. For every compact Hausdorff space X, if C_p(X) is metacompact, must X
have countable tightness? -/
def CpMetacompactCompactImpliesCountableTightness : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    MetacompactSpace (CpSpace X) → CountablyTightSpace X

/-- Inheritance of metacompactness of C_p by closed subspaces of compacta
[pearl-2007-open-problems-ii, Ch. 55, Problem 13, p. 597]. For a compact Hausdorff space X with
C_p(X) metacompact, must C_p(Y) be metacompact for every closed subspace Y of X? -/
def CpMetacompactCompactClosedSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    MetacompactSpace (CpSpace X) →
    ∀ Y : Set X, IsClosed Y → MetacompactSpace (CpSpace Y)

/-- Metacompactness of C_p(X, [0, 1]) implying metacompactness of C_p(X)
[pearl-2007-open-problems-ii, Ch. 55, Problem 14, p. 597]. For a compact Hausdorff space X, if
C_p(X, [0, 1]) is metacompact, must C_p(X) be metacompact? -/
def CpUnitIntervalMetacompactImpliesCpMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    MetacompactSpace {f : X → Set.Icc (0 : ℝ) 1 // Continuous f} →
    MetacompactSpace (CpSpace X)

/-- Metacompactness of C_p(X) x C_p(X) for compact X with metacompact C_p(X)
[pearl-2007-open-problems-ii, Ch. 55, Problem 15, p. 597]. For every compact Hausdorff space X,
if C_p(X) is metacompact, must C_p(X) x C_p(X) be metacompact? -/
def CpMetacompactCompactSquareMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    MetacompactSpace (CpSpace X) → MetacompactSpace (CpSpace X × CpSpace X)

/-- Metacompactness of C_p(X) x C_p(X) for compact X with Lindelof C_p(X)
[pearl-2007-open-problems-ii, Ch. 55, Problem 16, p. 597]. For every compact Hausdorff space X,
if C_p(X) is Lindelof, must C_p(X) x C_p(X) be metacompact? -/
def CpLindelofCompactSquareMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    LindelofSpace (CpSpace X) → MetacompactSpace (CpSpace X × CpSpace X)

/-- Metrizability of dyadic compacta with metacompact C_p(X) [pearl-2007-open-problems-ii, Ch.
55, Problem 17, p. 598]. If X is a dyadic compact Hausdorff space and C_p(X) is metacompact,
must X be metrizable? -/
def DyadicCompactCpMetacompactImpliesMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → DyadicSpace X → MetacompactSpace (CpSpace X) →
    MetrizableSpace X

/-- Is C_p(omega_1 + 1) metacompact? [pearl-2007-open-problems-ii, Ch. 55, Problem 18, p. 598].
Is the pointwise function space C_p(omega_1 + 1) metacompact? -/
def CpOmegaOnePlusOneMetacompact : Prop :=
  MetacompactSpace (CpSpace (OnePoint OmegaOne))

/-- Does C_p(omega_1 + 1) have a dense metacompact subspace? [pearl-2007-open-problems-ii, Ch.
55, Problem 19, p. 598]. Does the pointwise function space C_p(omega_1 + 1) contain a dense
metacompact subspace? -/
def CpOmegaOnePlusOneDenseMetacompactSubspace : Prop :=
  ∃ D : Set (CpSpace (OnePoint OmegaOne)), Dense D ∧ MetacompactSpace D

/-- Embedding omega_1 + 1 into a space Y with metacompact C_p(Y) [pearl-2007-open-problems-ii,
Ch. 55, Problem 20, p. 598]. Does omega_1 + 1 embed into some Tychonoff space Y such that C_p(Y)
is metacompact? -/
def OmegaOnePlusOneEmbedsInMetacompactCp : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : OnePoint OmegaOne → Y),
    T35Space Y ∧ IsEmbedding f ∧ MetacompactSpace (CpSpace Y)

/-! ### 6. Compacta in `C_p`-Theory, Iterated `C_p`, and `t`/`l`-Embeddings -/

/-- Gul'ko's problem: compacta with all iterated C_{p,n}(X) Lindelof are Corson
[van-mill-reed-1990-open-problems, Ch. 31, Problem 27, p. 610]. If X is a compact Hausdorff
space such that every iterated function space C_{p,n}(X) (n >= 1) is Lindelof, must X be a
Corson compactum? -/
def CompactIteratedCpLindelofImpliesCorson : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      Nonempty (F 0 ≃ₜ X) →
      (∀ n, Nonempty (F (n + 1) ≃ₜ CpSpace (F n))) →
      ∀ n, LindelofSpace (F (n + 1))) →
    CorsonCompactSpace X

/-- Lindelofness of C_p(X) from Lindelofness of C_p(C_p(X)) for compact X
[van-mill-reed-1990-open-problems, Ch. 31, Problem 39, p. 612]. For a compact Hausdorff space X,
if C_p(C_p(X)) is Lindelof, must C_p(X) be Lindelof? -/
def CpCpLindelofCompactImpliesCpLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    LindelofSpace (CpSpace (CpSpace X)) → LindelofSpace (CpSpace X)

/-- Continuous images of compact co-Lindelof spaces [van-mill-reed-1990-open-problems, Ch. 31,
Problem 30, p. 610]. If Y is a compact Hausdorff space that embeds into C_p(X) for some Lindelof
Tychonoff space X (i.e., Y is co-Lindelof), must every Hausdorff continuous image Z of Y also
embed into C_p(X') for some Lindelof Tychonoff space X'? -/
def CompactCoLindelofContinuousImage : Prop :=
  ∀ (X Y Z : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z],
    T35Space X → LindelofSpace X → CompactSpace Y → T2Space Y →
    CompactSpace Z → T2Space Z →
    (∃ e : Y → CpSpace X, IsEmbedding e) →
    (∃ g : Y → Z, Continuous g ∧ Surjective g) →
    ∃ (X' : Type) (_ : TopologicalSpace X') (e' : Z → CpSpace X'),
      T35Space X' ∧ LindelofSpace X' ∧ IsEmbedding e'

/-- Metrizability of compacta whose C_p(X) has caliber aleph_1
[van-mill-reed-1990-open-problems, Ch. 31, Problem 31, p. 611]. If X is a compact Hausdorff
space such that aleph_1 is a caliber of C_p(X) (every uncountable family of nonempty open
subsets of C_p(X) has an uncountable subfamily with nonempty intersection), must X be
metrizable? -/
def CompactCpCaliberAlephOneImpliesMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    (∀ (ι : Type) (U : ι → Set (CpSpace X)),
      ¬ Countable ι → (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
      ∃ J : Set ι, ¬ J.Countable ∧ (⋂ i ∈ J, U i).Nonempty) →
    MetrizableSpace X

/-- t-embedding of uncountable Cantor cubes in Tychonoff cubes
[van-mill-reed-1990-open-problems, Ch. 31, Problem 36, p. 612]. For every uncountable set iota,
is the Cantor cube {0, 1}^iota t-embedded in the Tychonoff cube [0, 1]^iota (i.e., does there
exist a continuous extension operator C_p({0, 1}^iota) -> C_p([0, 1]^iota))? -/
def UncountableCantorCubeTEmbeddedInTychonoffCube : Prop :=
  ∀ (ι : Type), ¬ Countable ι →
    let D : Set (ι → Set.Icc (0 : ℝ) 1) :=
      {x | ∀ i : ι, (x i).val = 0 ∨ (x i).val = 1}
    ∃ e : CpSpace D → CpSpace (ι → Set.Icc (0 : ℝ) 1),
      Continuous e ∧ ∀ (f : CpSpace D) (x : D), (e f).val x.val = f.val x

/-- t-embedding every compactum into a homogeneous compactum [van-mill-reed-1990-open-problems,
Ch. 31, Problem 37 (t-embedding), p. 612]. Is every compact Hausdorff space Y t-embedded as a
closed subspace of some topologically homogeneous compact Hausdorff space X? -/
def CompactTEmbeddedInHomogeneousCompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CompactSpace Y → T2Space Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (j : Y → X),
      T35Space X ∧ CompactSpace X ∧ T2Space X ∧ IsHomogeneousSpace X ∧
      IsClosedEmbedding j ∧
      ∃ e : CpSpace Y → CpSpace X,
        Continuous e ∧ ∀ (f : CpSpace Y) (y : Y), (e f).val (j y) = f.val y

/-- l-embedding every compactum into a homogeneous compactum [van-mill-reed-1990-open-problems,
Ch. 31, Problem 37 (l-embedding), p. 612]. Is every compact Hausdorff space Y l-embedded as a
closed subspace of some topologically homogeneous compact Hausdorff space X? -/
def CompactLEmbeddedInHomogeneousCompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CompactSpace Y → T2Space Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (j : Y → X),
      T35Space X ∧ CompactSpace X ∧ T2Space X ∧ IsHomogeneousSpace X ∧
      IsClosedEmbedding j ∧
      ∃ e : CpSpace Y → CpSpace X,
        Continuous e ∧
        (∀ (f : CpSpace Y) (y : Y), (e f).val (j y) = f.val y) ∧
        (∀ f g : CpSpace Y, ∀ x : X,
          (e ⟨fun y => f.val y + g.val y, f.property.add g.property⟩).val x =
          (e f).val x + (e g).val x) ∧
        (∀ (c : ℝ) (f : CpSpace Y) (x : X),
          (e ⟨fun y => c * f.val y,
            (continuous_const : Continuous fun _ : Y => c).mul f.property⟩).val x =
          c * (e f).val x)

/-! ### 7. `D`-Spaces, Covering Variants, Functional Countability, and Selection in `C_p(X)` -/

/-- Is every Lindelof C_p(X) a D-space? [tkachuk-2014-cp-theory-vol2, Open Problems on D-spaces
in C_p(X); also QAGT 35 (2017), pp. 1-50]. For every Tychonoff space X, if C_p(X) is Lindelof,
must C_p(X) be a D-space? -/
def CpLindelofImpliesDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace (CpSpace X) → IsDSpace (CpSpace X)

/-- Is every normal C_p(X) a D-space? [tkachuk-2014-cp-theory-vol2, Open Problems on normality
and D-spaces in C_p(X); also QAGT 35 (2017)]. For every Tychonoff space X, if C_p(X) is normal,
must C_p(X) be a D-space? -/
def CpNormalImpliesDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → NormalSpace (CpSpace X) → IsDSpace (CpSpace X)

/-- Does subparacompactness of C_p(X) imply Lindelofness? [qagt-v35n1-p1-tkachuk, Sixteen years
of C_p-theory, QAGT 35(1) (2017); also Tkachuk Vol. 2]. For every Tychonoff space X, if C_p(X)
is subparacompact, must C_p(X) be Lindelof? -/
def CpSubparacompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSubparacompact (CpSpace X) → LindelofSpace (CpSpace X)

/-- Does meta-Lindelofness of C_p(X) imply Lindelofness? [qagt-v35n1-p1-tkachuk, Sixteen years
of C_p-theory, QAGT 35(1) (2017); also Tkachuk Vol. 2]. For every Tychonoff space X, if C_p(X)
is meta-Lindelof, must C_p(X) be Lindelof? -/
def CpMetaLindelofImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsMetaLindelof (CpSpace X) → LindelofSpace (CpSpace X)

/-- Separability of compact Frechet-Urysohn spaces with functionally countable punctured square
[qagt-v41n2-p75-tkachuk, C_p-theory in 2022, QAGT 41(2) (2023), pp. 75-118 (Question 8)]. If X
is a compact Hausdorff Frechet-Urysohn space such that the punctured square (X x X) \ Delta_X is
functionally countable (every continuous real-valued function on it has countable range), must X
be separable? -/
def CompactFrechetPuncturedSquareFuncCountableSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → FrechetUrysohnSpace X →
    (∀ f : C({p : X × X // p.fst ≠ p.snd}, ℝ), (range (fun p => f p)).Countable) →
    SeparableSpace X

/-- Equivalence of S_1(Gamma_0, Gamma_0) on C_p(X) and S_1(Gamma, Gamma) on X
[tsaban-2011-selection-survey, Section 9, Problem 9.2, p. 14]. For an infinite Tychonoff space
X, is the local sequence-selection property S_1(Gamma_0, Gamma_0) (Arhangel'skii's alpha_2
property at 0) in C_p(X) equivalent to the covering selection principle S_1(Gamma, Gamma) on X? -/
def CpSelectionS1GammaZeroEquivS1Gamma : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → Infinite X →
    let zero : CpSpace X := ⟨fun _ => (0 : ℝ), continuous_const⟩
    ((∀ f : ℕ → ℕ → CpSpace X,
        (∀ n, Tendsto (f n) atTop (𝓝 zero)) →
        ∃ k : ℕ → ℕ, Tendsto (fun n => f n (k n)) atTop (𝓝 zero)) ↔
      SelectionS1 (gammaCovers X) (gammaCovers X))

/-- Equivalence of S_1(Gamma_0, Omega_0) on C_p(X) and S_1(Gamma, Omega) on X
[tsaban-2011-selection-survey, Section 9, Problem 9.3, p. 15]. For an infinite Tychonoff space
X, is the local selection property S_1(Gamma_0, Omega_0) at 0 in C_p(X) (from every sequence of
nonzero sequences converging to 0, one can select one term from each whose range has 0 in its
closure) equivalent to S_1(Gamma, Omega) on X? -/
def CpSelectionS1GammaZeroOmegaZeroEquiv : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → Infinite X →
    let zero : CpSpace X := ⟨fun _ => (0 : ℝ), continuous_const⟩
    ((∀ f : ℕ → ℕ → CpSpace X,
        (∀ n m, f n m ≠ zero) →
        (∀ n, Tendsto (f n) atTop (𝓝 zero)) →
        ∃ k : ℕ → ℕ, zero ∈ closure (range (fun n => f n (k n)))) ↔
      SelectionS1 (gammaCovers X) (omegaCovers X))

/-! ### 8. Splitting, Compact-Open, and Isbell Topologies on `C(Y, Z)` -/

/-- Regularity of C(Y, Z) with the greatest splitting topology [pearl-2007-open-problems-ii, Ch.
3, Problem 2 (regular case), p. 16]. For any topological space Y and any regular space Z, is the
function space C(Y, Z) equipped with the greatest (finest) splitting topology necessarily
regular? -/
def GreatestSplittingTopologyRegular : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    RegularSpace Z →
    let tSplit : TopologicalSpace C(Y, Z) :=
      sInf {t : TopologicalSpace C(Y, Z) |
        ∀ (X : Type) [TopologicalSpace X] (g : X × Y → Z) (hg : Continuous g),
          @Continuous X C(Y, Z) _ t
            (fun x => ⟨fun y => g (x, y),
              hg.comp ((continuous_const : Continuous fun _ : Y => x).prodMk continuous_id)⟩)}
    @RegularSpace C(Y, Z) tSplit

/-- Complete regularity of C(Y, Z) with the greatest splitting topology
[pearl-2007-open-problems-ii, Ch. 3, Problem 2 (Tychonoff case), p. 16]. For any topological
space Y and any Tychonoff space Z, is C(Y, Z) equipped with the greatest (finest) splitting
topology necessarily Tychonoff? -/
def GreatestSplittingTopologyTychonoff : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    T35Space Z →
    let tSplit : TopologicalSpace C(Y, Z) :=
      sInf {t : TopologicalSpace C(Y, Z) |
        ∀ (X : Type) [TopologicalSpace X] (g : X × Y → Z) (hg : Continuous g),
          @Continuous X C(Y, Z) _ t
            (fun x => ⟨fun y => g (x, y),
              hg.comp ((continuous_const : Continuous fun _ : Y => x).prodMk continuous_id)⟩)}
    @T35Space C(Y, Z) tSplit

/-- Regularity of C(Y, Z) with the Isbell topology [pearl-2007-open-problems-ii, Ch. 3, Problem
7 (regular case), p. 17]. For any topological space Y and any regular space Z, is the function
space C(Y, Z) equipped with the Isbell topology necessarily regular? -/
def IsbellTopologyRegular : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    RegularSpace Z →
    let tIsbell : TopologicalSpace C(Y, Z) :=
      TopologicalSpace.generateFrom
        {S : Set C(Y, Z) | ∃ (H : Set (Set Y)) (W : Set Z),
          (∀ U ∈ H, IsOpen U) ∧
          (∀ U ∈ H, ∀ V : Set Y, IsOpen V → U ⊆ V → V ∈ H) ∧
          (∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
            ∃ ℱ : Finset (Set Y),
              (↑ℱ : Set (Set Y)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set Y)) ∈ H) ∧
          IsOpen W ∧ S = {f : C(Y, Z) | {y : Y | f y ∈ W} ∈ H}}
    @RegularSpace C(Y, Z) tIsbell

/-- Complete regularity of C(Y, Z) with the Isbell topology [pearl-2007-open-problems-ii, Ch. 3,
Problem 7 (Tychonoff case), p. 17]. For any topological space Y and any Tychonoff space Z, is
C(Y, Z) equipped with the Isbell topology necessarily Tychonoff? -/
def IsbellTopologyTychonoff : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    T35Space Z →
    let tIsbell : TopologicalSpace C(Y, Z) :=
      TopologicalSpace.generateFrom
        {S : Set C(Y, Z) | ∃ (H : Set (Set Y)) (W : Set Z),
          (∀ U ∈ H, IsOpen U) ∧
          (∀ U ∈ H, ∀ V : Set Y, IsOpen V → U ⊆ V → V ∈ H) ∧
          (∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
            ∃ ℱ : Finset (Set Y),
              (↑ℱ : Set (Set Y)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set Y)) ∈ H) ∧
          IsOpen W ∧ S = {f : C(Y, Z) | {y : Y | f y ∈ W} ∈ H}}
    @T35Space C(Y, Z) tIsbell

/-- ZFC existence of a metrizable consonant space that is not completely metrizable
[pearl-2007-open-problems-ii, Ch. 3, Problem 11, p. 19]. Does there exist in ZFC a metrizable
consonant space (every Scott-open family of open sets is compactly generated) that is not
completely metrizable? -/
def MetrizableConsonantNotCompletelyMetrizableZFC : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    T35Space Y ∧ MetrizableSpace Y ∧ ¬ IsCompletelyMetrizableSpace Y ∧
    ∀ H : Set (Set Y),
      (∀ U ∈ H, IsOpen U) →
      (∀ U ∈ H, ∀ V : Set Y, IsOpen V → U ⊆ V → V ∈ H) →
      (∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
        ∃ ℱ : Finset (Set Y),
          (↑ℱ : Set (Set Y)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set Y)) ∈ H) →
      ∀ U ∈ H, ∃ K : Set Y,
        IsCompact K ∧ K ⊆ U ∧ ∀ V : Set Y, IsOpen V → K ⊆ V → V ∈ H

/-- Existence of a Tychonoff R-harmonic space that is not locally compact
[pearl-2007-open-problems-ii, Ch. 3, Problem 13, p. 20]. Does there exist a Tychonoff space Y
that is R-harmonic (the compact-open, Isbell, and greatest splitting topologies all coincide on
C(Y, R)) yet fails to be locally compact? -/
def TychonoffRHarmonicNotLocallyCompact : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    T35Space Y ∧ ¬ LocallyCompactSpace Y ∧
    let tSplit : TopologicalSpace C(Y, ℝ) :=
      sInf {t : TopologicalSpace C(Y, ℝ) |
        ∀ (X : Type) [TopologicalSpace X] (g : X × Y → ℝ) (hg : Continuous g),
          @Continuous X C(Y, ℝ) _ t
            (fun x => ⟨fun y => g (x, y),
              hg.comp ((continuous_const : Continuous fun _ : Y => x).prodMk continuous_id)⟩)}
    let tIsbell : TopologicalSpace C(Y, ℝ) :=
      TopologicalSpace.generateFrom
        {S : Set C(Y, ℝ) | ∃ (H : Set (Set Y)) (W : Set ℝ),
          (∀ U ∈ H, IsOpen U) ∧
          (∀ U ∈ H, ∀ V : Set Y, IsOpen V → U ⊆ V → V ∈ H) ∧
          (∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
            ∃ ℱ : Finset (Set Y),
              (↑ℱ : Set (Set Y)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set Y)) ∈ H) ∧
          IsOpen W ∧ S = {f : C(Y, ℝ) | {y : Y | f y ∈ W} ∈ H}}
    ContinuousMap.compactOpen = tIsbell ∧ tIsbell = tSplit

/-- Existence of a Tychonoff R-concordant space that is not consonant
[pearl-2007-open-problems-ii, Ch. 3, Problem 15, p. 20]. Does there exist a Tychonoff space Y
that is R-concordant (the Isbell and greatest splitting topologies coincide on C(Y, R)) yet is
not consonant? -/
def TychonoffRConcordantNotConsonant : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    T35Space Y ∧
    (let tSplit : TopologicalSpace C(Y, ℝ) :=
      sInf {t : TopologicalSpace C(Y, ℝ) |
        ∀ (X : Type) [TopologicalSpace X] (g : X × Y → ℝ) (hg : Continuous g),
          @Continuous X C(Y, ℝ) _ t
            (fun x => ⟨fun y => g (x, y),
              hg.comp ((continuous_const : Continuous fun _ : Y => x).prodMk continuous_id)⟩)}
     let tIsbell : TopologicalSpace C(Y, ℝ) :=
      TopologicalSpace.generateFrom
        {S : Set C(Y, ℝ) | ∃ (H : Set (Set Y)) (W : Set ℝ),
          (∀ U ∈ H, IsOpen U) ∧
          (∀ U ∈ H, ∀ V : Set Y, IsOpen V → U ⊆ V → V ∈ H) ∧
          (∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
            ∃ ℱ : Finset (Set Y),
              (↑ℱ : Set (Set Y)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set Y)) ∈ H) ∧
          IsOpen W ∧ S = {f : C(Y, ℝ) | {y : Y | f y ∈ W} ∈ H}}
     tIsbell = tSplit) ∧
    ¬ (∀ H : Set (Set Y),
      (∀ U ∈ H, IsOpen U) →
      (∀ U ∈ H, ∀ V : Set Y, IsOpen V → U ⊆ V → V ∈ H) →
      (∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
        ∃ ℱ : Finset (Set Y),
          (↑ℱ : Set (Set Y)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set Y)) ∈ H) →
      ∀ U ∈ H, ∃ K : Set Y,
        IsCompact K ∧ K ⊆ U ∧ ∀ V : Set Y, IsOpen V → K ⊆ V → V ∈ H)

end TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
