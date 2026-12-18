/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Open Problems on `βℕ`, Ultrafilters, MAD Families, and Stone–Čech Remainders

This module formalizes 72 open problems from the literature on the Stone–Čech compactification
`βℕ`, its remainder `ℕ* = βℕ \ ℕ`, individual ultrafilters and their orderings (`≤_RK`, `≤_RF`),
remote points of non-pseudocompact spaces, maximal almost disjoint (MAD) families and cardinal
characteristics of the continuum, and uncountable discrete remainders `κ*` and uniform ultrafilter
spaces `U(κ)`.

Primary sources:
* K. P. Hart and J. van Mill, *Problems on `βℕ`*, 2025 (`hart-van-mill-2025`).
* E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007 (`pearl-2007-open-problems-ii`),
  especially Ch. 14 (Farah), Ch. 19 (Hrušák), Ch. 20, and Ch. 24 (Nyikos).
* J. van Mill and G. M. Reed (eds.), *Open Problems in Topology*, North-Holland, 1990
  (`van-mill-reed-1990-open-problems`), especially Ch. 1 (Dow), Ch. 2 (Steprāns), and Ch. 7
  (Hart–van Mill), restricted to problems remaining open in 2025.
* A. Blass, *Combinatorial Cardinal Characteristics of the Continuum* and Blass–Rupprecht
  (`blass-rupprecht-ultrafilters`), D. Chodounský and A. Dow on the Katowice problem
  (`chodounsky-dow-2013-katowice-problem`), and J. R. Porter and R. G. Woods, *Extensions and
  Absolutes of Hausdorff Spaces* (`porter-woods-1988-extensions-absolutes`).

Every problem is stated purely as a Lean 4 `Prop` definition with explicit standing hypotheses
and no postulates or classical-choice imports.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-! ### 1. Autohomeomorphisms and Self-Maps of `ℕ*` -/

/-- Triv as a proper normal subgroup of `Aut(ℕ*)` [hart-van-mill-2025, Problem 1, p. 3;
Type B (Consistency)]. Can the subgroup `Triv` of trivial autohomeomorphisms of `ℕ*` be a proper
normal subgroup of `Aut(ℕ*)`? -/
def TrivProperNormalSubgroupAut : Prop :=
  (∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬ IsTrivialBetaNatAutohomeo h) ∧
    ∀ h g : BetaNatRemainder ≃ₜ BetaNatRemainder,
      IsTrivialBetaNatAutohomeo h → IsTrivialBetaNatAutohomeo (g.symm.trans (h.trans g))

/-- Intermediate index of `Triv` in `Aut(ℕ*)` [hart-van-mill-2025, Problem 1, p. 3;
van-mill-reed-1990-open-problems, Ch. 2 (Steprāns) Question 3.1, p. 17; Type B (Consistency)].
Can the index `[Aut(ℕ*) : Triv]` lie strictly between `1` and `2^𝔠`? -/
def TrivIndexStrictlyBetweenOneAndTwoPowC : Prop :=
  ∃ T : Set (BetaNatRemainder ≃ₜ BetaNatRemainder),
    (∀ f ∈ T, ∀ g ∈ T, IsTrivialBetaNatAutohomeo (f.symm.trans g) → f = g) ∧
    (∀ f : BetaNatRemainder ≃ₜ BetaNatRemainder,
      ∃ g ∈ T, IsTrivialBetaNatAutohomeo (f.symm.trans g)) ∧
    (1 : Cardinal.{0}) < #T ∧ #T < (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})

/-- Simplicity of `Aut(ℕ*)` from a nontrivial autohomeomorphism [hart-van-mill-2025, Problem 2,
p. 3; Type A (ZFC)]. Does the existence of a nontrivial autohomeomorphism of `ℕ*` imply that
`Aut(ℕ*)` is a simple group? -/
def NontrivialAutohomeoImpliesAutSimple : Prop :=
  (∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬ IsTrivialBetaNatAutohomeo h) →
    ∀ N : Set (BetaNatRemainder ≃ₜ BetaNatRemainder),
      Homeomorph.refl BetaNatRemainder ∈ N →
      (∀ f ∈ N, f.symm ∈ N) →
      (∀ f ∈ N, ∀ g ∈ N, f.trans g ∈ N) →
      (∀ f ∈ N, ∀ g : BetaNatRemainder ≃ₜ BetaNatRemainder, g.symm.trans (f.trans g) ∈ N) →
      N = {Homeomorph.refl BetaNatRemainder} ∨ N = univ

/-- Nontrivial autohomeomorphisms with finitely many points of nontriviality [hart-van-mill-2025,
Problem 4, p. 3; van-mill-reed-1990-open-problems, Ch. 2 (Steprāns) Question 3.2, p. 18;
Type C (Consistency)]. Can `ℕ*` admit a nontrivial autohomeomorphism while for every
`h ∈ Aut(ℕ*)`, the triviality ideal `I(h)` is an intersection of finitely many prime ideals? -/
def NontrivialAutohomeoWithFinitePrimeIdeals : Prop :=
  (∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬ IsTrivialBetaNatAutohomeo h) ∧
    ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
      ∃ F : Finset BetaNatRemainder, ∀ A : Set ℕ,
        (∃ K : Set ℕ, K.Finite ∧ ∃ φ : ℕ → ℕ, InjOn φ (A \ K) ∧
          ∀ U : BetaNatRemainder, A ∈ U.val → (h U).val = U.val.map φ) ↔
          ∀ p ∈ F, A ∉ p.val

/-- Triviality ideals as P-ideals when all autohomeomorphisms are somewhere trivial
[hart-van-mill-2025, Problem 5, p. 3; Type A (ZFC)]. If every autohomeomorphism of `ℕ*` is
somewhere trivial, must every triviality ideal `I(h)` be a P-ideal? -/
def SomewhereTrivialImpliesTrivialityIdealPIdeal : Prop :=
  (∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
    ∃ A : Set ℕ, A.Infinite ∧ ∃ φ : ℕ → ℕ, InjOn φ A ∧
      ∀ U : BetaNatRemainder, A ∈ U.val → (h U).val = U.val.map φ) →
  ∀ (h : BetaNatRemainder ≃ₜ BetaNatRemainder) (A : ℕ → Set ℕ),
    (∀ n, ∃ φ : ℕ → ℕ, InjOn φ (A n) ∧
      ∀ U : BetaNatRemainder, A n ∈ U.val → (h U).val = U.val.map φ) →
    ∃ B : Set ℕ, (∀ n, (A n \ B).Finite) ∧
      ∃ φ : ℕ → ℕ, InjOn φ B ∧ ∀ U : BetaNatRemainder, B ∈ U.val → (h U).val = U.val.map φ

/-- Weakly 1-trivial autohomeomorphisms are trivial [hart-van-mill-2025, Problem 8, p. 4;
Type A (ZFC)]. If an autohomeomorphism `h` of `ℕ*` preserves the Rudin–Keisler type of every
point (`h(p) ≡_RK p` for all `p ∈ ℕ*`), must `h` be trivial? -/
def WeaklyOneTrivialImpliesTrivial : Prop :=
  ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
    (∀ p : BetaNatRemainder,
      IsRudinKeislerBelow p.val (h p).val ∧ IsRudinKeislerBelow (h p).val p.val) →
    IsTrivialBetaNatAutohomeo h

/-- Conjugacy of the shift and its inverse in `Aut(ℕ*)` under `¬CH` [hart-van-mill-2025,
Problem 11, p. 4; Type C (Consistency)]. Is it consistent with `¬CH` that the shift
autohomeomorphism of `ℕ*` (induced by `n ↦ n + 1`) is conjugate to its inverse in `Aut(ℕ*)`?
(Independent of ZFC: true under CH by Brian, false under PFA.) -/
def ShiftConjugateToInverseInAut : Prop :=
  Cardinal.continuum.{0} ≠ (ℵ₁ : Cardinal.{0}) ∧
    ∀ σ : BetaNatRemainder ≃ₜ BetaNatRemainder,
      (∀ U : BetaNatRemainder, (σ U).val = U.val.map Nat.succ) →
      ∃ g : BetaNatRemainder ≃ₜ BetaNatRemainder, g.symm.trans (σ.trans g) = σ.symm

/-- Existence of a universal autohomeomorphism of `ℕ*` under `¬CH` [hart-van-mill-2025,
Problem 12, p. 4; Type C (Consistency)]. Is it consistent with `¬CH` that `ℕ*` admits a universal
autohomeomorphism realizing every autohomeomorphism of every closed subspace via an embedding?
(Independent of ZFC: true under CH, false under PFA.) -/
def ExistsUniversalAutohomeoBetaNatRemainder : Prop :=
  Cardinal.continuum.{0} ≠ (ℵ₁ : Cardinal.{0}) ∧
    ∃ f : BetaNatRemainder ≃ₜ BetaNatRemainder,
      ∀ (F : Set BetaNatRemainder), IsClosed F → ∀ g : F ≃ₜ F,
        ∃ e : F → BetaNatRemainder, IsEmbedding e ∧ ∀ x : F, f (e x) = e (g x)

/-- Nonseparable extremally disconnected continuous image of `ℕ*` [pearl-2007-open-problems-ii,
Ch. 14 (Farah / Dow) Question 2, p. 136; Type A (ZFC)]. Does there exist in ZFC a nonseparable,
extremally disconnected compact Hausdorff space that is a continuous image of `ℕ*`? -/
def ZfcNonseparableExtremallyDisconnectedImageBetaNatRemainder : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    CompactSpace Y ∧ T2Space Y ∧ ExtremallyDisconnected Y ∧ ¬ SeparableSpace Y ∧
    ∃ f : BetaNatRemainder → Y, Continuous f ∧ Surjective f

/-- Two-to-one continuous images of `ℕ*` [pearl-2007-open-problems-ii, Ch. 14 (Farah) §4, p. 138;
Type A (ZFC)]. Is every compact Hausdorff space that is an exactly two-to-one continuous image of
`ℕ*` homeomorphic to `ℕ*`? (True under CH and under PFA.) -/
def TwoToOneImageBetaNatRemainderHomeomorphic : Prop :=
  ∀ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y → T2Space Y →
    ∀ f : BetaNatRemainder → Y, Continuous f → Surjective f →
      (∀ y : Y, (f ⁻¹' {y}).Finite ∧ (f ⁻¹' {y}).ncard = 2) →
      Nonempty (Y ≃ₜ BetaNatRemainder)

/-- Nontrivial finite-to-one continuous surjection on `ℕ*` [pearl-2007-open-problems-ii, Ch. 14
(Farah) Question 5, p. 139; Type A (ZFC)]. Does there exist in ZFC a positive integer `n` and a
continuous surjection `f : ℕ* → ℕ*` with fibers of cardinality at most `n` that is not induced by
any map `φ : ℕ → ℕ`? -/
def NontrivialFiniteToOneSurjectionBetaNatRemainder : Prop :=
  ∃ (n : ℕ) (f : BetaNatRemainder → BetaNatRemainder),
    0 < n ∧ Continuous f ∧ Surjective f ∧
    (∀ y : BetaNatRemainder, (f ⁻¹' {y}).Finite ∧ (f ⁻¹' {y}).ncard ≤ n) ∧
    ¬ ∃ φ : ℕ → ℕ, ∀ U : BetaNatRemainder, (f U).val = U.val.map φ

/-- Simultaneous extension of autohomeomorphisms on disjoint clopen pieces
[van-mill-reed-1990-open-problems, Ch. 2 (Steprāns) Question 3.8, p. 20; Type A (ZFC)]. Given
pairwise disjoint infinite subsets `A_n ⊆ ℕ` and autohomeomorphisms `h_n` of `A_n*`, does there
exist an autohomeomorphism of `ℕ*` extending every `h_n`? -/
def ExtendDisjointClopenAutohomeomorphismsBetaNatRemainder : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ n, (A n).Infinite) → Pairwise (fun m n => Disjoint (A m) (A n)) →
    ∀ h : ∀ n, {U : BetaNatRemainder // A n ∈ U.val} ≃ₜ {U : BetaNatRemainder // A n ∈ U.val},
      ∃ H : BetaNatRemainder ≃ₜ BetaNatRemainder,
        ∀ (n : ℕ) (U : BetaNatRemainder) (hU : A n ∈ U.val), H U = (h n ⟨U, hU⟩).val

/-! ### 2. Subspaces, Embeddings, Retracts, and Continuous Images of `βℕ` and `ℕ*` -/

/-- Non-normality of `βℕ \ {p}` for all `p ∈ ℕ*` [hart-van-mill-2025, Problem 13, p. 5;
Type A (ZFC)]. Is the punctured Stone–Čech compactification `βℕ \ {p}` non-normal for every
`p ∈ ℕ*` in ZFC? (True under CH; distinct from `weak_p_point_deletion_normal` on `ℕ* \ {p}`.) -/
def PuncturedBetaNatAlwaysNonNormal : Prop :=
  ∀ p : BetaNatRemainder, ¬ NormalSpace {q : Ultrafilter ℕ // q ≠ p.val}

/-- Consistency of a non-butterfly point in `ℕ*` [hart-van-mill-2025, Problem 14, p. 5;
Type B (Consistency)]. Can `ℕ*` contain a point `p` that is not a butterfly point (i.e., there
do not exist disjoint subsets `A, B ⊆ ℕ* \ {p}` whose closures intersect in `{p}`)? -/
def ExistsNonButterflyPointBetaNatRemainder : Prop :=
  ∃ p : BetaNatRemainder, ¬ ∃ A B : Set BetaNatRemainder,
    Disjoint A B ∧ p ∉ A ∧ p ∉ B ∧ closure A ∩ closure B = {p}

/-- Partial `C*`-embedding of punctured `ℕ*` [hart-van-mill-2025, Problem 15, p. 5;
Type B (Consistency)]. Can `ℕ* \ {p}` be `C*`-embedded in `ℕ*` for some point `p ∈ ℕ*` while
failing to be `C*`-embedded in `ℕ*` for another point `q ∈ ℕ*`? -/
def PartialCstarEmbeddingPuncturedBetaNatRemainder : Prop :=
  (∃ p : BetaNatRemainder, IsCStarEmbedded ({p}ᶜ : Set BetaNatRemainder)) ∧
    (∃ q : BetaNatRemainder, ¬ IsCStarEmbedded ({q}ᶜ : Set BetaNatRemainder))

/-- Embedding all compact zero-dimensional F-spaces of weight `≤ 𝔠` into `ℕ*`
[hart-van-mill-2025, Problem 16, p. 5; Type A (ZFC)]. Does every compact zero-dimensional
Hausdorff F-space of weight at most `𝔠` embed into `ℕ*`? (True under CH and in the `ℵ₂`-Cohen
model.) -/
def EveryCompactZdFspaceWeightCEmbedsBetaNatRemainder : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X → T2Space X → ZeroDimensionalSpace X → FSpace X →
    topWeight X ≤ (𝔠 : Cardinal.{0}) →
    ∃ e : X → BetaNatRemainder, IsEmbedding e

/-- Embedding compact zero-dimensional F-spaces of weight `≤ 𝔠` as closed P-sets in `ℕ*`
[hart-van-mill-2025, Problem 17, p. 6; Type A (ZFC)]. Does every compact zero-dimensional
Hausdorff F-space of weight at most `𝔠` embed into `ℕ*` as a closed P-set? -/
def EveryCompactZdFspaceWeightCEmbedsAsPset : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X → T2Space X → ZeroDimensionalSpace X → FSpace X →
    topWeight X ≤ (𝔠 : Cardinal.{0}) →
    ∃ e : X → BetaNatRemainder, IsEmbedding e ∧ IsClosed (range e) ∧
      ∀ U : ℕ → Set BetaNatRemainder, (∀ n, IsOpen (U n) ∧ range e ⊆ U n) →
        range e ⊆ interior (⋂ n, U n)

/-- Nowhere dense `𝔠`-OK copy of `ℕ*` inside `ℕ*` [hart-van-mill-2025, Problem 19, p. 7;
Type A (ZFC)]. Can `ℕ*` contain a nowhere dense topological copy of itself that is a `𝔠`-OK set?
-/
def NowhereDenseCopyBetaNatRemainderCOk : Prop :=
  ∃ e : BetaNatRemainder → BetaNatRemainder,
    IsEmbedding e ∧ IsNowhereDense (range e) ∧
    ∀ U : ℕ → Set BetaNatRemainder, (∀ n, IsOpen (U n) ∧ range e ⊆ U n) →
      ∃ (ι : Type) (V : ι → Set BetaNatRemainder),
        #ι = (𝔠 : Cardinal.{0}) ∧ (∀ i, IsOpen (V i) ∧ range e ⊆ V i) ∧
        ∀ (n : ℕ) (s : Finset ι), s.card = n + 1 → ⋂ i ∈ s, V i ⊆ U n

/-- Strong zero-dimensionality of every subspace of `ℕ*` [hart-van-mill-2025, Problem 20, p. 7;
Type A (ZFC)]. Must every subspace of `ℕ*` be strongly zero-dimensional? -/
def EverySubspaceBetaNatRemainderStronglyZd : Prop :=
  ∀ S : Set BetaNatRemainder, StronglyZeroDimensional S

/-- The `𝔠`-set conjecture for `ℕ*` [hart-van-mill-2025, Problem 21, p. 7;
pearl-2007-open-problems-ii, Ch. 19 (Hrušák) Problem 5, p. 181; Type A (ZFC)]. Is every nowhere
dense subset of `ℕ*` a `𝔠`-set (contained in the closure of each member of a pairwise disjoint
family of `𝔠` open sets)? -/
def EveryNowhereDenseBetaNatRemainderIsCSet : Prop :=
  ∀ A : Set BetaNatRemainder, IsNowhereDense A →
    ∃ (ι : Type) (U : ι → Set BetaNatRemainder),
      #ι = (𝔠 : Cardinal.{0}) ∧ (∀ i, IsOpen (U i) ∧ A ⊆ closure (U i)) ∧
      Pairwise (fun i j => Disjoint (U i) (U j))

/-- Every nowhere dense subset of `ℕ*` is a 2-set [pearl-2007-open-problems-ii, Ch. 19 (Hrušák)
Problem 6, p. 181; Type A (ZFC)]. Is every nowhere dense subset of `ℕ*` contained in the common
closure of two disjoint open subsets of `ℕ*`? -/
def EveryNowhereDenseBetaNatRemainderIsTwoSet : Prop :=
  ∀ A : Set BetaNatRemainder, IsNowhereDense A →
    ∃ U V : Set BetaNatRemainder,
      IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ A ⊆ closure U ∧ A ⊆ closure V

/-- Co-absoluteness of Parovičenko spaces and `cf(𝔠) = ℵ₁` [hart-van-mill-2025, Question 39,
p. 12; van-mill-reed-1990-open-problems, Ch. 1 (Dow) Question 7, p. 8; Type A (ZFC)]. Does the
statement that every Parovičenko space is co-absolute with `ℕ*` imply `cf(𝔠) = ℵ₁`? (Dow proved
the converse implication.) -/
def ParovicenkoCoabsoluteIffCofContinuumAleph1 : Prop :=
  (∀ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X → T2Space X → ZeroDimensionalSpace X → FSpace X →
    topWeight X = (𝔠 : Cardinal.{0}) → (∀ x : X, ¬ IsOpen ({x} : Set X)) →
    (∀ G : Set X, IsGδ G → G.Nonempty → (interior G).Nonempty) →
    ∃ (E : Type) (_ : TopologicalSpace E),
      CompactSpace E ∧ T2Space E ∧ ExtremallyDisconnected E ∧
      (∃ f : E → X, Continuous f ∧ Surjective f ∧
        ∀ F : Set E, IsClosed F → f '' F = univ → F = univ) ∧
      (∃ g : E → BetaNatRemainder, Continuous g ∧ Surjective g ∧
        ∀ F : Set E, IsClosed F → g '' F = univ → F = univ)) →
  (Cardinal.ord (𝔠 : Cardinal.{0})).cof = (ℵ₁ : Cardinal.{0})

/-- Compact Hausdorff preimages of `ℕ*` are non-homogeneous [hart-van-mill-2025, Question 40,
p. 13; Type A (ZFC)]. Must every compact Hausdorff space admitting a continuous surjection onto
`ℕ*` be non-homogeneous? -/
def CompactMappingOntoBetaNatRemainderNonHomogeneous : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X), CompactSpace X → T2Space X →
    (∃ f : X → BetaNatRemainder, Continuous f ∧ Surjective f) → ¬ IsHomogeneousSpace X

/-- Locally connected continuum whose proper subcontinua all contain `βℕ` [hart-van-mill-2025,
Question 42, p. 13; Type A (ZFC)]. Does there exist a locally connected continuum in which every
nondegenerate proper subcontinuum contains a copy of `βℕ`? -/
def LocallyConnectedContinuumEverySubcontinuumContainsBetaNat : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsContinuum X ∧ LocallyConnectedSpace X ∧
    ∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ → ContainsBetaNat K

/-- Extremally disconnected normal locally compact non-paracompact space [hart-van-mill-2025,
Question 43, p. 13; Type A (ZFC)]. Does there exist in ZFC an extremally disconnected, normal,
locally compact Hausdorff space that is not paracompact? (Kunen–Parsons built one from a weakly
compact cardinal.) -/
def ExtremallyDisconnectedNormalLocallyCompactNonParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ LocallyCompactSpace X ∧ NormalSpace X ∧
    ExtremallyDisconnected X ∧ ¬ ParacompactSpace X

/-- Hereditarily paracompact compacta of weight `≤ 𝔠` as continuous images of `ℕ*`
[hart-van-mill-2025, Question 44, p. 14; Type A (ZFC)]. Must every compact Hausdorff hereditarily
paracompact space of weight at most `𝔠` be a continuous image of `ℕ*`? -/
def HereditarilyParacompactCompactWeightCImageBetaNatRemainder : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X),
    Nonempty X → CompactSpace X → T2Space X → HereditarilyParacompactSpace X →
    topWeight X ≤ (𝔠 : Cardinal.{0}) →
    ∃ f : BetaNatRemainder → X, Continuous f ∧ Surjective f

/-- Compacta of weight `≤ ℵ₁` as 1-soft remainders of `ℕ` [hart-van-mill-2025, Question 45,
p. 14; Type A (ZFC)]. Is every nonempty compact Hausdorff space of weight at most `ℵ₁`
homeomorphic to a 1-soft remainder of `ℕ`? -/
def CompactWeightAleph1OneSoftRemainder : Prop :=
  ∀ (K : Type) (_ : TopologicalSpace K),
    Nonempty K → CompactSpace K → T2Space K → topWeight K ≤ (ℵ₁ : Cardinal.{0}) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : ℕ → Y),
      CompactSpace Y ∧ T2Space Y ∧ IsEmbedding e ∧ Dense (range e) ∧
      Nonempty ({y : Y // y ∉ range e} ≃ₜ K) ∧
      ∀ A : Set ℕ, A.Infinite → Aᶜ.Infinite →
        (closure (e '' A) ∩ closure (e '' Aᶜ)).Nonempty →
        ∃ h : Y ≃ₜ Y, (∀ y : Y, y ∉ range e → h y = y) ∧
          {n : ℕ | n ∈ A ∧ h (e n) ∉ e '' A}.Infinite

/-- Universal compact space of weight `ℵ₁` under `¬CH` [hart-van-mill-2025, Question 46, p. 14;
Type B (Consistency)]. Under `¬CH`, can there exist a compact Hausdorff space of weight `ℵ₁`
mapping continuously onto every nonempty compact Hausdorff space of weight at most `ℵ₁`? -/
def ExistsUniversalCompactWeightAleph1UnderNotCh : Prop :=
  Cardinal.continuum.{0} ≠ (ℵ₁ : Cardinal.{0}) ∧
    ∃ (U : Type) (_ : TopologicalSpace U),
      CompactSpace U ∧ T2Space U ∧ topWeight U = (ℵ₁ : Cardinal.{0}) ∧
      ∀ (X : Type) (_ : TopologicalSpace X),
        Nonempty X → CompactSpace X → T2Space X → topWeight X ≤ (ℵ₁ : Cardinal.{0}) →
        ∃ f : U → X, Continuous f ∧ Surjective f

/-- Continuum-by-continuum independent matrices on Parovičenko spaces
[van-mill-reed-1990-open-problems, Ch. 1 (Dow) Question 6, p. 8; Type A (ZFC)]. Does every
Parovičenko space admit a `𝔠 × 𝔠` independent matrix of clopen sets? -/
def ParovicenkoSpaceHasContinuumIndependentMatrix : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X → T2Space X → ZeroDimensionalSpace X → FSpace X →
    topWeight X = (𝔠 : Cardinal.{0}) → (∀ x : X, ¬ IsOpen ({x} : Set X)) →
    (∀ G : Set X, IsGδ G → G.Nonempty → (interior G).Nonempty) →
    ∃ (ι : Type) (M : ι → ι → Set X),
      #ι = (𝔠 : Cardinal.{0}) ∧ (∀ i j, IsClopen (M i j)) ∧
      (∀ i, Pairwise (fun j₁ j₂ => Disjoint (M i j₁) (M i j₂))) ∧
      ∀ (F : Finset ι) (g : ι → ι), (⋂ i ∈ F, M i (g i)).Nonempty

/-! ### 3. Individual Ultrafilters, Orders (`≤_RK`, `≤_RF`), and Ultrafilter Dynamics -/

/-- Simultaneous absence of P-points and Q-points [hart-van-mill-2025, Problem 24, p. 8;
blass-rupprecht-ultrafilters, p. 18; Type B (Consistency)]. Is it consistent with ZFC that `ℕ*`
contains neither P-points nor Q-points? -/
def NoPPointAndNoQPoint : Prop :=
  (∀ U : Ultrafilter ℕ, ¬ IsPPointUltrafilter U) ∧
    (∀ U : Ultrafilter ℕ, ¬ IsQPointUltrafilter U)

/-- Rapid ultrafilter without Q-points [hart-van-mill-2025, Problem 25, p. 8;
Type B (Consistency)]. Is it consistent with ZFC that there exists a rapid ultrafilter on `ℕ`
while no Q-point exists? -/
def RapidUltrafilterWithoutQPoint : Prop :=
  (∃ U : Ultrafilter ℕ, IsRapidUltrafilter U) ∧
    (∀ U : Ultrafilter ℕ, ¬ IsQPointUltrafilter U)

/-- Existence of a gruff ultrafilter on `ℚ` in ZFC [hart-van-mill-2025, Problem 27, p. 9;
Type A (ZFC)]. Does there exist in ZFC a free ultrafilter on `ℚ` admitting a filter base of
closed nowhere dense subsets of `ℚ` without isolated points? -/
def ExistsGruffUltrafilterOnRat : Prop :=
  ∃ (U : Ultrafilter ℚ) (ℬ : Set (Set ℚ)),
    (∀ q : ℚ, U ≠ pure q) ∧
    (∀ B ∈ ℬ, B ∈ U ∧ IsClosed B ∧ IsNowhereDense B ∧ ∀ x : B, ¬ IsOpen ({x} : Set B)) ∧
    ∀ A ∈ U, ∃ B ∈ ℬ, B ⊆ A

/-- Existence of a density-zero (`I_d`) ultrafilter [hart-van-mill-2025, Problem 29, p. 10;
Type A (ZFC)]. Does there exist a free ultrafilter `u` on `ℕ` such that for every `f : ℕ → ℕ`,
some `A ∈ u` has image `f '' A` of asymptotic density zero? -/
def ExistsDensityZeroUltrafilter : Prop :=
  ∃ u : BetaNatRemainder, ∀ f : ℕ → ℕ, ∃ A ∈ u.val,
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
      ({k : ℕ | k < n ∧ k ∈ f '' A}.ncard : ℝ) < ε * (n : ℝ)

/-- Point outside every maximal shift orbit closure in `ℤ*` [hart-van-mill-2025, Problem 31,
p. 10; Type A (ZFC)]. Does there exist a point `u ∈ ℤ*` that belongs to no maximal orbit closure
under the shift `z ↦ z + 1` on `ℤ*`? -/
def ExistsUltrafilterOutsideMaximalShiftOrbitClosure : Prop :=
  ∃ u : BetaDiscreteRemainder ℤ,
    ∀ v : BetaDiscreteRemainder ℤ,
      u ∈ closure {w : BetaDiscreteRemainder ℤ | ∃ k : ℤ, w.val = v.val.map (fun z => z + k)} →
      ∃ v' : BetaDiscreteRemainder ℤ,
        closure {w : BetaDiscreteRemainder ℤ | ∃ k : ℤ, w.val = v.val.map (fun z => z + k)} ⊂
        closure {w : BetaDiscreteRemainder ℤ | ∃ k : ℤ, w.val = v'.val.map (fun z => z + k)}

/-- Common ultrafilter recurrence for commuting maps of the Cantor set [hart-van-mill-2025,
Problem 33, p. 10; Type A (ZFC)]. Does there exist `p ∈ ℕ*` such that for every pair of commuting
continuous self-maps `f, g` of the Cantor set `ℕ → Bool`, some point `x` is simultaneously the
`p`-limit of `(f^[n] x)` and of `(g^[n] x)`? -/
def CommonUltrafilterRecurrenceCommutingCantorMaps : Prop :=
  ∃ p : BetaNatRemainder,
    ∀ f g : (ℕ → Bool) → (ℕ → Bool),
      Continuous f → Continuous g → (∀ x, f (g x) = g (f x)) →
      ∃ x : ℕ → Bool,
        Tendsto (fun n => f^[n] x) (p.val : Filter ℕ) (𝓝 x) ∧
        Tendsto (fun n => g^[n] x) (p.val : Filter ℕ) (𝓝 x)

/-- Covering `ℕ*` by permutation images of a closed nowhere dense P-set [hart-van-mill-2025,
Problem 34, p. 10; Type A (ZFC)]. Does there exist a closed nowhere dense P-set `A ⊆ ℕ*` whose
images under all permutations of `ℕ` cover `ℕ*`? -/
def ClosedNowhereDensePsetPermutationCover : Prop :=
  ∃ A : Set BetaNatRemainder,
    IsClosed A ∧ IsNowhereDense A ∧
    (∀ U : ℕ → Set BetaNatRemainder, (∀ n, IsOpen (U n) ∧ A ⊆ U n) →
      A ⊆ interior (⋂ n, U n)) ∧
    ∀ V : BetaNatRemainder, ∃ (π : Equiv.Perm ℕ) (U : BetaNatRemainder),
      U ∈ A ∧ V.val = U.val.map π

/-- Finite-partition equivalence versus Rudin–Keisler equivalence [hart-van-mill-2025, Problem 10,
p. 4; Type A (ZFC)]. Do there exist in ZFC two free ultrafilters `p, q ∈ ℕ*` that are equivalent
via finite partitions (preserving intersection sizes across paired finite partitions) yet not
Rudin–Keisler equivalent? -/
def FinitePartitionEquivDiffersFromRk : Prop :=
  ∃ p q : BetaNatRemainder,
    (∃ I J : ℕ → Set ℕ,
      (∀ n, (I n).Finite ∧ (J n).Finite) ∧
      (⋃ n, I n = univ) ∧ Pairwise (fun m n => Disjoint (I m) (I n)) ∧
      (⋃ n, J n = univ) ∧ Pairwise (fun m n => Disjoint (J m) (J n)) ∧
      ∀ P ∈ p.val, ∃ Q ∈ q.val, ∀ n, (P ∩ I n).ncard = (Q ∩ J n).ncard) ∧
    ¬ (IsRudinKeislerBelow p.val q.val ∧ IsRudinKeislerBelow q.val p.val)

/-- Small-character ultrafilter without P-points [hart-van-mill-2025, Question 51, p. 16;
van-mill-reed-1990-open-problems, Ch. 7 Question 59, p. 115; Type B (Consistency)]. Can there
exist a free ultrafilter on `ℕ` of character strictly less than `𝔠` in a universe with no
P-points? -/
def SmallCharacterUltrafilterWithoutPPoints : Prop :=
  (∀ U : Ultrafilter ℕ, ¬ IsPPointUltrafilter U) ∧
    ∃ p : BetaNatRemainder, topCharacterAt BetaNatRemainder p < (𝔠 : Cardinal.{0})

/-- Point of `ℕ*` with `π`-character of countable cofinality [hart-van-mill-2025, Question 53,
p. 16; Type B (Consistency)]. Can there exist a point `p ∈ ℕ*` whose `π`-character
`πχ(p, ℕ*)` has countable cofinality? -/
def PiCharacterCountableCofinalityBetaNatRemainder : Prop :=
  ∃ p : BetaNatRemainder,
    (Cardinal.ord (topPiCharacterAt BetaNatRemainder p)).cof = (ℵ₀ : Cardinal.{0})

/-- Tightness strictly smaller than character at a point of `ℕ*` [hart-van-mill-2025,
Question 54, p. 16; Type B (Consistency)]. Can there exist a point `p ∈ ℕ*` whose local tightness
`t(p, ℕ*)` is strictly smaller than its character `χ(p, ℕ*)`? -/
def TightnessStrictlyLessThanCharacterBetaNatRemainder : Prop :=
  ∃ p : BetaNatRemainder,
    sInf {κ : Cardinal.{0} | ∀ A : Set BetaNatRemainder, p ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ p ∈ closure B} < topCharacterAt BetaNatRemainder p

/-- Every point of `ℕ*` has a Rudin–Keisler incomparable partner [hart-van-mill-2025, Question 57,
p. 18; Type A (ZFC)]. Does every free ultrafilter `p ∈ ℕ*` have a Rudin–Keisler incomparable
partner `q ∈ ℕ*`? -/
def EveryPointHasRkIncomparablePartner : Prop :=
  ∀ p : BetaNatRemainder, ∃ q : BetaNatRemainder,
    ¬ IsRudinKeislerBelow p.val q.val ∧ ¬ IsRudinKeislerBelow q.val p.val

/-- Strictly decreasing `ω₁`-chain of copies of `βℕ` with one-point intersection
[hart-van-mill-2025, Question 58, p. 18; Type A (ZFC)]. The case of length `ω₁`: does `ℕ*`
contain a strictly decreasing `ω₁`-chain of topological copies of `βℕ` whose intersection is a
singleton? -/
def DecreasingOmega1ChainBetaNatOnePointIntersection : Prop :=
  ∃ K : OrdinalCombinatorics.OmegaOne → Set BetaNatRemainder,
    (∀ α, Nonempty (K α ≃ₜ Ultrafilter ℕ)) ∧
    (∀ α β, α < β → K β ⊂ K α) ∧
    ∃ p : BetaNatRemainder, ⋂ α, K α = {p}

/-- Unbounded Rudin–Frolík chain of cardinality `𝔠` without CH [hart-van-mill-2025, Question 60,
p. 19; Type A (ZFC)]. Under `¬CH`, does there exist an unbounded chain of order type `𝔠` in the
Rudin–Frolík order on `ℕ*`, that is, a strictly RF-increasing sequence indexed by the initial
ordinal of `𝔠` with no RF upper bound? -/
def UnboundedRfChainOfLengthContinuumWithoutCh : Prop :=
  let rfLe (p q : BetaNatRemainder) : Prop :=
    ∃ f : Ultrafilter ℕ → Ultrafilter ℕ, IsEmbedding f ∧ f p.val = q.val
  Cardinal.continuum.{0} ≠ (ℵ₁ : Cardinal.{0}) →
    ∃ e : (Cardinal.continuum.{0}).ord.ToType → BetaNatRemainder,
      (∀ α β, α < β → rfLe (e α) (e β) ∧ ¬ rfLe (e β) (e α)) ∧
      ¬ ∃ u : BetaNatRemainder, ∀ α, rfLe (e α) u

/-- Every finite partial order embeds in the Rudin–Keisler order [hart-van-mill-2025, Question 61,
p. 19; Type A (ZFC)]. Does every finite partially ordered set embed order-isomorphically into the
Rudin–Keisler preorder on `ℕ*`? -/
def EveryFinitePosetEmbedsInRkOrder : Prop :=
  ∀ (P : Type) (_ : Finite P) (_ : PartialOrder P),
    ∃ e : P → BetaNatRemainder,
      ∀ x y : P, x ≤ y ↔ IsRudinKeislerBelow (e x).val (e y).val

/-- Strict drop in the Novák number between `ℕ*` and `ℕ* × ℕ*` [hart-van-mill-2025, Question 38,
p. 12; Type B (Consistency)]. Can the Novák number `n(ℕ*)` (least cardinality of a cover by
nowhere dense sets) be strictly greater than `n(ℕ* × ℕ*)`? -/
def NovakNumberPowersBetaNatRemainderStrictDrop : Prop :=
  sInf {κ : Cardinal.{0} | ∃ 𝒩 : Set (Set (BetaNatRemainder × BetaNatRemainder)),
      (∀ A ∈ 𝒩, IsNowhereDense A) ∧ ⋃₀ 𝒩 = univ ∧ #𝒩 = κ} <
    sInf {κ : Cardinal.{0} | ∃ 𝒩 : Set (Set BetaNatRemainder),
      (∀ A ∈ 𝒩, IsNowhereDense A) ∧ ⋃₀ 𝒩 = univ ∧ #𝒩 = κ}

/-! ### 4. Remote Points and Non-Pseudocompact Spaces -/

/-- CCC non-pseudocompact space without remote points [van-mill-reed-1990-open-problems, Ch. 1
(Dow) Question 1, p. 7; porter-woods-1988-extensions-absolutes, §4.4; Type A (ZFC)]. Does there
exist a Tychonoff space of countable cellularity that is not pseudocompact and has no remote
points? -/
def CccNonPseudocompactNoRemotePoints : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ topCellularity X ≤ (ℵ₀ : Cardinal.{0}) ∧ ¬ PseudocompactSpace X ∧
    ∀ p : StoneCech X, ¬ IsRemotePoint p

/-- Dow's cellularity conjecture for remote points of `ℕ × X` [van-mill-reed-1990-open-problems,
Ch. 1 (Dow) Question 2, p. 7; Type B (Consistency)]. Can it hold that for every compact Hausdorff
space `X`, if `ℕ × X` has a remote point then `X` has a nonempty open subset of countable
cellularity? -/
def OmegaTimesCompactRemotePointsCccOpenConjecture : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X), CompactSpace X → T2Space X →
    (∃ p : StoneCech (ℕ × X), IsRemotePoint p) →
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ topCellularity U ≤ (ℵ₀ : Cardinal.{0})

/-- Remote points in products of compacta with discrete spaces [van-mill-reed-1990-open-problems,
Ch. 1 (Dow) Question 3, p. 7; Type A (ZFC)]. For every compact Hausdorff space `X`, does there
exist a discrete space `κ` such that `κ × X` has a remote point? -/
def EveryCompactAdmitsDiscreteProductWithRemotePoint : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X), Nonempty X → CompactSpace X → T2Space X →
    ∃ (κ : Type) (_ : TopologicalSpace κ), DiscreteTopology κ ∧
      ∃ p : StoneCech (κ × X), IsRemotePoint p

/-- Existence of `ω`-far points for all non-pseudocompact spaces [van-mill-reed-1990-open-problems,
Ch. 1 (Dow) Question 4, p. 7; Type A (ZFC)]. Does every Tychonoff non-pseudocompact space `X`
have an `ω`-far point in `βX \ X` (a remainder point outside the closure of every countable
discrete nowhere dense subset of `X`)? -/
def NonPseudocompactHasOmegaFarPoint : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X), T35Space X → ¬ PseudocompactSpace X →
    ∃ p : StoneCech X, p ∉ range (stoneCechUnit : X → StoneCech X) ∧
      ∀ D : Set X, D.Countable → IsDiscrete D → IsNowhereDense D →
        p ∉ closure (stoneCechUnit '' D)

/-! ### 5. MAD Families, Refinement Properties, and Cardinal Characteristics -/

/-- Existence of a `𝔟`-partitionable MAD family in ZFC [pearl-2007-open-problems-ii, Ch. 19
(Hrušák) Problem 2, p. 180; Type A (ZFC)]. Does there exist in ZFC a MAD family `𝒜` on `ℕ`
partitionable into `𝔟` subfamilies whose complements in `𝒜` are each nowhere MAD? -/
def ExistsBPartitionableMadFamily : Prop :=
  ∃ (𝒜 : Set (Set ℕ)) (ι : Type) (P : ι → Set (Set ℕ)),
    IsMADFamily 𝒜 ∧ #ι = CardinalCharacteristics.boundingNumber ∧
    (⋃ i, P i = 𝒜) ∧ Pairwise (fun i j => Disjoint (P i) (P j)) ∧
    ∀ i : ι, ∀ X : Set ℕ,
      (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 \ P i → (X \ ⋃ a ∈ F, a).Infinite) →
      ∃ Y ⊆ X, Y.Infinite ∧ ∀ a ∈ 𝒜 \ P i, AlmostDisjoint Y a

/-- Refinement property `RPC(ω)` for every MAD family [pearl-2007-open-problems-ii, Ch. 19 (Hrušák)
Problem 3, p. 180; hart-van-mill-2025, §3, p. 7; Type A (ZFC)]. For every MAD family `𝒜` on `ℕ`,
does `I⁺(𝒜)` admit an almost disjoint refinement? -/
def EveryMadFamilyIplusAdRefinement : Prop :=
  ∀ 𝒜 : Set (Set ℕ), IsMADFamily 𝒜 →
    ∃ ℬ : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily ℬ ∧
      ∀ X : Set ℕ,
        (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite) →
        ∃ b ∈ ℬ, b ⊆ X

/-- Extending nowhere MAD families under `RPC(ω)` [pearl-2007-open-problems-ii, Ch. 19 (Hrušák)
Problem 4, p. 181; Type C (Conditional)]. Assuming `RPC(ω)` holds for every MAD family, can every
nowhere MAD family be extended to a completely separable MAD family? -/
def RpcImpliesNowhereMadExtendsCompletelySeparable : Prop :=
  EveryMadFamilyIplusAdRefinement →
    ∀ ℬ : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily ℬ →
      (∀ X : Set ℕ,
        (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ ℬ → (X \ ⋃ a ∈ F, a).Infinite) →
        ∃ Y ⊆ X, Y.Infinite ∧ ∀ b ∈ ℬ, AlmostDisjoint Y b) →
      ∃ 𝒜 : Set (Set ℕ), ℬ ⊆ 𝒜 ∧ IsCompletelySeparableMAD 𝒜

/-- Existence of a Cohen-indestructible MAD family in ZFC [pearl-2007-open-problems-ii, Ch. 19
(Hrušák) Problem 10, p. 182; Type A (ZFC)]. Does there exist in ZFC a Cohen-indestructible MAD
family on `ℕ` (characterized via Kurilić's criterion on maps `ℚ → ℕ` with nowhere dense fibers)?
-/
def ExistsCohenIndestructibleMadFamily : Prop :=
  ∃ 𝒜 : Set (Set ℕ), IsMADFamily 𝒜 ∧
    ∀ f : ℚ → ℕ, (∀ n : ℕ, IsNowhereDense (f ⁻¹' {n})) →
      ∃ A ∈ 𝒜, ¬ IsNowhereDense (f ⁻¹' A)

/-- Minimum size of a separable crowded sequentially compact Hausdorff space
[pearl-2007-open-problems-ii, Ch. 20, p. 187; Type A (ZFC)]. Does the minimum cardinality of a
separable, crowded (no isolated points), sequentially compact Hausdorff space equal `𝔞`? -/
def SmallestSeparableCrowdedSeqCompactT2EqualsA : Prop :=
  sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ SeqCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} =
    almostDisjointNumber

/-- Splitting number as a lower bound on ultrapower cofinalities [blass-rupprecht-ultrafilters,
p. 23; Type A (ZFC)]. Is the splitting number `𝔰` always at most the cofinality of the ultrapower
`(ℕ → ℕ)/U` for every free ultrafilter `U` on `ℕ`? -/
def SplittingLeUltrapowerCofinality : Prop :=
  ∀ U : BetaNatRemainder,
    CardinalCharacteristics.splittingNumber ≤
      sInf {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
        ∀ g : ℕ → ℕ, ∃ f ∈ F, {n : ℕ | g n ≤ f n} ∈ U.val}

/-! ### 6. Uncountable Remainders `κ*`, Uniform Ultrafilters `U(κ)`, and Katowice Problems -/

/-- Uniform Katowice problem [hart-van-mill-2025, Question 37, p. 11;
chodounsky-dow-2013-katowice-problem; Type B (Consistency)]. Can `ℕ*` be homeomorphic to the
space `U(κ)` of uniform ultrafilters on some uncountable cardinal `κ`? -/
def UniformKatowiceProblem : Prop :=
  ∃ κ : Type, ¬ Countable κ ∧
    Nonempty (BetaNatRemainder ≃ₜ {U : Ultrafilter κ // ∀ A : Set κ, A ∈ U → #A = #κ})

/-- Homeomorphic uniform ultrafilter spaces of distinct cardinals [pearl-2007-open-problems-ii,
Ch. 24 (Nyikos) Problem 2, p. 208; Type B (Consistency)]. Can there exist two infinite cardinals
`κ ≠ λ` whose spaces of uniform ultrafilters `U(κ)` and `U(λ)` are homeomorphic? -/
def DistinctUniformUltrafilterSpacesHomeomorphic : Prop :=
  ∃ κ μ : Type, Infinite κ ∧ Infinite μ ∧ #κ ≠ #μ ∧
    Nonempty ({U : Ultrafilter κ // ∀ A : Set κ, A ∈ U → #A = #κ} ≃ₜ
      {V : Ultrafilter μ // ∀ B : Set μ, B ∈ V → #B = #μ})

/-- Axiom `Ω` and nontrivial autohomeomorphisms of `ℕ*` [pearl-2007-open-problems-ii, Ch. 24
(Nyikos) Problem 4, p. 213; chodounsky-dow-2013-katowice-problem; Type C (Conditional)]. Does
Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply that `ℕ*` admits a nontrivial autohomeomorphism? -/
def AxiomOmegaImpliesNontrivialAutohomeoBetaNatRemainder : Prop :=
  Nonempty (BetaNatRemainder ≃ₜ BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne) →
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬ IsTrivialBetaNatAutohomeo h

/-- Axiom `Ω` and the existence of P-points in `ℕ*` [pearl-2007-open-problems-ii, Ch. 24 (Nyikos)
Problem 6, p. 213; Type C (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply that `ℕ*` contains a
P-point? -/
def AxiomOmegaImpliesExistsPPoint : Prop :=
  Nonempty (BetaNatRemainder ≃ₜ BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne) →
    ExistsPPointUltrafilter

/-- Axiom `Ω` and large disjoint clopen families meeting `U(ω₁)` [pearl-2007-open-problems-ii,
Ch. 24 (Nyikos) Problem 9, p. 214; Type C (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply that
`ω₁*` contains a pairwise disjoint family of strictly more than `ℵ₁` clopen sets each meeting
`U(ω₁)`? -/
def AxiomOmegaImpliesDisjointClopenFamilyMeetingUOmega1 : Prop :=
  Nonempty (BetaNatRemainder ≃ₜ BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne) →
    ∃ (ι : Type) (C : ι → Set (BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne)),
      (ℵ₁ : Cardinal.{0}) < #ι ∧
      (∀ i, IsClopen (C i) ∧ ∃ U ∈ C i,
        ∀ A : Set OrdinalCombinatorics.OmegaOne, A ∈ U.val → #A = (ℵ₁ : Cardinal.{0})) ∧
      Pairwise (fun i j => Disjoint (C i) (C j))

/-- Axiom `Ω` and absence of `ω₂`-ovals in `ℕ*` [pearl-2007-open-problems-ii, Ch. 24 (Nyikos)
Problem 11, p. 214; Type C (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply that `ℕ*` has no
`ω₂`-oval (union of a strictly increasing `ω₂`-chain of clopen sets)? -/
def AxiomOmegaImpliesNoOmega2Ovals : Prop :=
  Nonempty (BetaNatRemainder ≃ₜ BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne) →
    ¬ ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I) (C : I → Set BetaNatRemainder),
      #I = (Cardinal.aleph 2 : Cardinal.{0}) ∧
      (∀ i : I, #(Iio i) < (Cardinal.aleph 2 : Cardinal.{0})) ∧
      (∀ i, IsClopen (C i)) ∧ (∀ i j, i < j → C i ⊂ C j)

/-- Axiom `Ω` and dual `ω₁`-ovals in `ℕ*` [pearl-2007-open-problems-ii, Ch. 24 (Nyikos)
Problem 12, p. 214; Type C (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply that `ℕ*` contains
an `ω₁`-oval whose exterior `interior (Eᶜ)` is also an `ω₁`-oval? -/
def AxiomOmegaImpliesDualOmega1Ovals : Prop :=
  Nonempty (BetaNatRemainder ≃ₜ BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne) →
    ∃ (C D : OrdinalCombinatorics.OmegaOne → Set BetaNatRemainder),
      (∀ α, IsClopen (C α) ∧ IsClopen (D α)) ∧
      (∀ α β, α < β → C α ⊂ C β ∧ D α ⊂ D β) ∧
      interior ((⋃ α, C α)ᶜ) = ⋃ α, D α

/-- Weak `P_{ℵ₂}`-points in `U(ω₁)` [van-mill-reed-1990-open-problems, Ch. 1 (Dow) Question 5,
p. 7; Type A (ZFC)]. Does `U(ω₁)` contain a weak `P_{ℵ₂}`-point (a point not in the closure of
any subset of `U(ω₁) \ {p}` of cardinality at most `ℵ₁`)? -/
def UniformOmega1HasWeakPAleph2Point : Prop :=
  ∃ p : {U : Ultrafilter OrdinalCombinatorics.OmegaOne //
      ∀ A : Set OrdinalCombinatorics.OmegaOne, A ∈ U → #A = (ℵ₁ : Cardinal.{0})},
    ∀ S : Set {U : Ultrafilter OrdinalCombinatorics.OmegaOne //
        ∀ A : Set OrdinalCombinatorics.OmegaOne, A ∈ U → #A = (ℵ₁ : Cardinal.{0})},
      #S ≤ (ℵ₁ : Cardinal.{0}) → p ∉ S → p ∉ closure S

/-- Clopen subset of subuniform ultrafilters on `ω₁` with one-point boundary
[van-mill-reed-1990-open-problems, Ch. 1 (Dow) Question 8, p. 8; Type A (ZFC)]. Does the space
`S(ω₁) = ω₁* \ U(ω₁)` of subuniform ultrafilters on `ω₁` contain a clopen subset whose closure
in `ω₁*` adds exactly one point? -/
def SubuniformOmega1ClopenOnePointClosure : Prop :=
  ∃ C : Set (BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne),
    (∀ U ∈ C, ∃ A : Set OrdinalCombinatorics.OmegaOne, A ∈ U.val ∧ #A < (ℵ₁ : Cardinal.{0})) ∧
    IsClopen ((Subtype.val :
      {U : BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne //
        ∃ A : Set OrdinalCombinatorics.OmegaOne, A ∈ U.val ∧ #A < (ℵ₁ : Cardinal.{0})} →
      BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne) ⁻¹' C) ∧
    ∃ p : BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne, closure C \ C = {p}

/-- Uncountable cardinal with a uniform ultrafilter of character `< 2^κ` [hart-van-mill-2025,
Question 62, p. 19; Type B (Consistency)]. Can there exist an uncountable cardinal `κ` and a
uniform ultrafilter `p ∈ U(κ)` whose character in `Ultrafilter κ` is strictly less than `2^κ`? -/
def UncountableCardinalUniformUltrafilterSmallCharacter : Prop :=
  ∃ (κ : Type) (p : Ultrafilter κ),
    ¬ Countable κ ∧ (∀ A : Set κ, A ∈ p → #A = #κ) ∧
    topCharacterAt (Ultrafilter κ) p < (2 : Cardinal.{0}) ^ #κ

/-- Character inversion between uniform ultrafilters across cardinals [hart-van-mill-2025,
Question 63, p. 19; Type B (Consistency)]. Can there exist infinite cardinals `κ < λ` and uniform
ultrafilters `p ∈ U(κ)` and `q ∈ U(λ)` with `χ(q, βλ) < χ(p, βκ)`? -/
def CharacterInversionUniformUltrafilters : Prop :=
  ∃ (κ μ : Type) (p : Ultrafilter κ) (q : Ultrafilter μ),
    Infinite κ ∧ Infinite μ ∧ #κ < #μ ∧
    (∀ A : Set κ, A ∈ p → #A = #κ) ∧ (∀ B : Set μ, B ∈ q → #B = #μ) ∧
    topCharacterAt (Ultrafilter μ) q < topCharacterAt (Ultrafilter κ) p

/-- Ultrapower of `ℝ` strictly larger than its Archimedean quotient [hart-van-mill-2025,
Question 66, p. 20; Type A (ZFC)]. Does there exist an infinite cardinal `κ` and a uniform
ultrafilter `p ∈ U(κ)` such that `|ℝ^κ / p|` exceeds the cardinality of its quotient by
Archimedean equivalence, and that quotient has cardinality `𝔠`? -/
def UltrapowerRealsExceedsArchimedeanQuotient : Prop :=
  ∃ (κ : Type) (p : Ultrafilter κ), Infinite κ ∧ (∀ A : Set κ, A ∈ p → #A = #κ) ∧
    #{C : Set (κ → ℝ) | ∃ f : κ → ℝ, C = {g : κ → ℝ |
        ∃ n : ℕ, {i : κ | |f i| ≤ (n : ℝ) * |g i| ∧ |g i| ≤ (n : ℝ) * |f i|} ∈ p}} <
      #{C : Set (κ → ℝ) | ∃ f : κ → ℝ, C = {g : κ → ℝ | {i : κ | f i = g i} ∈ p}} ∧
    #{C : Set (κ → ℝ) | ∃ f : κ → ℝ, C = {g : κ → ℝ |
        ∃ n : ℕ, {i : κ | |f i| ≤ (n : ℝ) * |g i| ∧ |g i| ≤ (n : ℝ) * |f i|} ∈ p}} = 𝔠

/-- `C*`-embedded bi-Bernstein set in `U(ω₁)` [hart-van-mill-2025, Question 67, p. 20;
Type A (ZFC)]. Does `U(ω₁)` contain a `C*`-embedded bi-Bernstein subset (a subset such that
neither it nor its complement in `U(ω₁)` contains an infinite compact subset)? -/
def CstarEmbeddedBiBernsteinInUOmega1 : Prop :=
  ∃ B : Set {U : Ultrafilter OrdinalCombinatorics.OmegaOne //
      ∀ A : Set OrdinalCombinatorics.OmegaOne, A ∈ U → #A = (ℵ₁ : Cardinal.{0})},
    IsCStarEmbedded B ∧
    ∀ K : Set {U : Ultrafilter OrdinalCombinatorics.OmegaOne //
        ∀ A : Set OrdinalCombinatorics.OmegaOne, A ∈ U → #A = (ℵ₁ : Cardinal.{0})},
      IsCompact K → K.Infinite → ¬ K ⊆ B ∧ ¬ K ⊆ Bᶜ

/-- Two disjoint open sets in `U(ω₁)` with a single common closure point [hart-van-mill-2025,
Question 68, p. 20; Type A (ZFC)]. Do there exist disjoint open sets `G₁, G₂` in `U(ω₁)` whose
closures intersect in a single point? -/
def TwoOpenSetsUOmega1SingleCommonClosurePoint : Prop :=
  ∃ G₁ G₂ : Set {U : Ultrafilter OrdinalCombinatorics.OmegaOne //
      ∀ A : Set OrdinalCombinatorics.OmegaOne, A ∈ U → #A = (ℵ₁ : Cardinal.{0})},
    IsOpen G₁ ∧ IsOpen G₂ ∧ Disjoint G₁ G₂ ∧
    ∃ p, closure G₁ ∩ closure G₂ = {p}

end TopologyByExample.OpenProblems.BetaNatAndUltrafilters
