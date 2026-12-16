/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.Spaces.Polish.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle08

/-!
# Open Problems in Continuum Theory, Vietoris Hyperspaces, and Classical Dimension Theory

This module formalizes 72 open problems from continuum theory, Vietoris hyperspaces and selections,
and classical dimension theory, drawn from *Open Problems in Topology* (van Mill & Reed, 1990) and
*Open Problems in Topology II* (Pearl, 2007):

* **Part I: Continuum Theory and Vietoris Hyperspaces (36 problems)**:
  1. Fixed-point property for nonseparating plane continua, tree-like continua, triod-like
     continua, uniquely arcwise connected continua, contractible continua, products, and cones
     (Hagopian, Ch. 31; Rogers, Ch. 20; Cook–Ingram–Lelek, Ch. 19).
  2. Hereditarily equivalent, indecomposable, and homogeneous continua, confluent images of
     chainable continua, the homeomorphism group of the pseudo-arc, and non-metric indecomposable
     continua (Lewis, Ch. 34; Prajs, Ch. 37; Rogers, Ch. 20). Resolved problems such as Lelek's
     span-zero conjecture (Hoehn 2011) and the planar homogeneous continuum classification
     (Hoehn–Oversteegen 2016) are excluded.
  3. Vietoris hyperspaces `2^X`, subcontinuum hyperspaces `C(X)`, symmetric products `F_n(X)`,
     dendroids, means, and continuous hyperspace selections (Illanes, Ch. 32; Charatonik et al.,
     Ch. 35; Gutev–Nogura, Ch. 17).
* **Part II: Classical Dimension Theory (36 problems)**:
  4. Discrepancies among `ind`, `Ind`, and `dim` in metrizable spaces, topological groups,
     algebraically and topologically homogeneous compacta, and chainable compacta (Pol, Ch. 18;
     Chatyrko, Ch. 57; Pasynkov, Ch. 59; Kulesza–Levy–Matveev, Ch. 67).
  5. Product theorems, sum theorems, powers of finite-dimensional spaces, and invariance of `dim`
     under `t`-equivalence `C_p(X) ≃ₜ C_p(Y)` (Pol, Ch. 18; Chatyrko, Ch. 57; Pasynkov, Ch. 59;
     Kulesza–Levy–Matveev, Ch. 67).
  6. Weakly and strongly infinite-dimensional compacta, countable-dimensional subspaces,
     dimension-preserving compactifications in `n`-cubes, and Corson compacta (Pol, Ch. 18;
     Chatyrko, Ch. 57; Fedorchuk, Ch. 58; Pasynkov, Ch. 59; Kulesza–Levy–Matveev, Ch. 67).

Every problem is stated purely definitionally as a Lean 4 `Prop` definition with explicit
standing separation and compactness assumptions.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.ContinuaAndDimension

/-! ### 1. Fixed-Point Property for Plane, Tree-Like, and Contractible Continua -/

/-- The Plane Fixed-Point Problem (Sternbach, Scottish Book Problem 107)
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 1, p. 305; Ch. 19
(Cook–Ingram–Lelek), p. 297; Type A (ZFC)]. Does every nonseparating plane continuum have the
fixed-point property? -/
def NonseparatingPlaneContinuumFPP : Prop :=
  ∀ K : Set (ℝ × ℝ), IsNonseparatingPlaneContinuum K → HasFixedPointProperty ↥K

/-- Fixed-point property for homeomorphisms of nonseparating plane continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 2, p. 306; Type A (ZFC)]. Does every
self-homeomorphism of a nonseparating plane continuum have a fixed point? -/
def NonseparatingPlaneContinuumHomeoFPP : Prop :=
  ∀ K : Set (ℝ × ℝ), IsNonseparatingPlaneContinuum K →
    ∀ h : ↥K ≃ₜ ↥K, ∃ x : ↥K, h x = x

/-- Minc's question on hereditarily indecomposable nonseparating plane continua
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 17, p. 268; Type A (ZFC)]. Does every
hereditarily indecomposable nonseparating plane continuum have the fixed-point property? -/
def HereditarilyIndecomposableNonseparatingPlaneFPP : Prop :=
  ∀ K : Set (ℝ × ℝ), IsNonseparatingPlaneContinuum K →
    IsHereditarilyIndecomposable ↥K → HasFixedPointProperty ↥K

/-- Fixed-point property for planar tree-like continua [van-mill-reed-1990-open-problems,
Ch. 20 (Rogers), Question 3, p. 306; Type A (ZFC)]. Does every planar tree-like continuum have
the fixed-point property? (Tree-likeness is expressed via arbitrarily fine finite open covers
whose nerve is a finite tree.) -/
def PlanarTreeLikeContinuumFPP : Prop :=
  ∀ K : Set (ℝ × ℝ), IsMetricContinuum ↥K →
    (∀ (k : ℕ) (W : Fin k → Set ↥K), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
      ∃ (m : ℕ) (U : Fin m → Set ↥K), 0 < m ∧
        (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
        (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
        (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
          p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
          ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
        {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1) →
    HasFixedPointProperty ↥K

/-- Bellamy's question on homogeneous tree-like continua [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 11, p. 265; van-mill-reed-1990-open-problems, Ch. 20 (Rogers),
Question 26, p. 309; Type A (ZFC)]. Does every homogeneous tree-like metric continuum have the
fixed-point property? -/
def HomogeneousTreeLikeContinuumFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
      ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
        (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
        (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
        (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
          p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
          ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
        {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1) →
    HasFixedPointProperty X

/-- Fixed-point property for triod-like continua [pearl-2007-open-problems-ii, Ch. 31 (Hagopian),
Problem 2, p. 263; van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 6, p. 306;
Type A (ZFC)]. Does every triod-like metric continuum have the fixed-point property? -/
def TriodLikeContinuumFPP : Prop :=
  let T : Set (ℝ × ℝ) :=
    {p | (0 ≤ p.1 ∧ p.1 ≤ 1 ∧ p.2 = 0) ∨
         (-1 ≤ p.1 ∧ p.1 ≤ 0 ∧ p.2 = 0) ∨
         (p.1 = 0 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1)}
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X →
    (∀ ε : ℝ, 0 < ε →
      ∃ f : X → ↥T, Continuous f ∧ Surjective f ∧
        ∀ y : ↥T, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε) →
    HasFixedPointProperty X

/-- Bing's Question 4 on uniquely arcwise connected plane continua [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Bing's Question 4, p. 270; Type A (ZFC)]. Does every uniquely arcwise
connected plane continuum have the fixed-point property? -/
def UniquelyArcwiseConnectedPlaneContinuumFPP : Prop :=
  ∀ K : Set (ℝ × ℝ), IsMetricContinuum ↥K → ArcConnectedSpace ↥K →
    (∀ (x y : ↥K) (A B : Set ↥K),
      (∃ e : unitInterval ≃ₜ ↥A, (e 0).val = x ∧ (e 1).val = y) →
      (∃ e : unitInterval ≃ₜ ↥B, (e 0).val = x ∧ (e 1).val = y) → A = B) →
    HasFixedPointProperty ↥K

/-- Bing's Question 6 on homeomorphisms of uniquely arcwise connected continua
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Bing's Question 6, p. 270; Type A (ZFC)]. Does
every self-homeomorphism of a uniquely arcwise connected metric continuum have a fixed point? -/
def UniquelyArcwiseConnectedContinuumHomeoFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → ArcConnectedSpace X →
    (∀ (x y : X) (A B : Set X),
      (∃ e : unitInterval ≃ₜ ↥A, (e 0).val = x ∧ (e 1).val = y) →
      (∃ e : unitInterval ≃ₜ ↥B, (e 0).val = x ∧ (e 1).val = y) → A = B) →
    ∀ h : X ≃ₜ X, ∃ x : X, h x = x

/-- Bing's Question 12 on homeomorphisms of contractible continua [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Bing's Question 12, p. 272; Type A (ZFC)]. Does every self-homeomorphism of a
contractible metric continuum have a fixed point? -/
def ContractibleContinuumHomeoFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∃ (x₀ : X) (H : X × unitInterval → X), Continuous H ∧
      (∀ x, H (x, 0) = x) ∧ (∀ x, H (x, 1) = x₀)) →
    ∀ h : X ≃ₜ X, ∃ x : X, h x = x

/-- Bing's Question 10 on products of plane continua with an arc [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Bing's Question 10, p. 271; Type A (ZFC)]. If a plane continuum has the
fixed-point property, does its product with the unit interval have the fixed-point property? -/
def PlaneContinuumWithFPPProductArcFPP : Prop :=
  ∀ K : Set (ℝ × ℝ), IsMetricContinuum ↥K → HasFixedPointProperty ↥K →
    HasFixedPointProperty (↥K × unitInterval)

/-- Prajs / Knill question on cones over dendroids [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 30, p. 273; Type A (ZFC)]. Does the cone over every dendroid
(realized as the one-point compactification of `X × [0, 1)`) have the fixed-point property? -/
def ConeOverDendroidFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X →
    HasFixedPointProperty (OnePoint (X × ↥(Set.Ico (0 : ℝ) 1)))

/-! ### 2. Hereditarily Equivalent, Indecomposable, and Homogeneous Continua -/

/-- Classification of hereditarily equivalent continua (Mazurkiewicz / Cook / Lewis)
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 1, p. 303;
van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek), p. 298; Type A (ZFC)]. Is every
nondegenerate hereditarily equivalent metric continuum homeomorphic to the unit interval or to
the pseudo-arc? -/
def HereditarilyEquivalentArcOrPseudoArc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyEquivalent X →
    Nonempty (X ≃ₜ unitInterval) ∨
    Nonempty (X ≃ₜ TopologyByExample.PseudoArcConstruction.Space)

/-- Chainability of hereditarily equivalent continua [van-mill-reed-1990-open-problems,
Ch. 20 (Rogers), Question 10, p. 307; Type A (ZFC)]. Is every nondegenerate hereditarily
equivalent metric continuum chainable? -/
def HereditarilyEquivalentChainable : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X → IsHereditarilyEquivalent X →
    IsChainableContinuum X

/-- Homogeneity of indecomposable hereditarily equivalent continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 13, p. 307; Type A (ZFC)]. Is every
indecomposable hereditarily equivalent metric continuum homogeneous? -/
def IndecomposableHereditarilyEquivalentHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsIndecomposableContinuum X → IsHereditarilyEquivalent X →
    IsHomogeneousSpace X

/-- Krasinkiewicz–Minc question on hereditarily decomposable homogeneous continua
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), p. 352; van-mill-reed-1990-open-problems,
Ch. 20 (Rogers), Question 21, p. 308; Type A (ZFC)]. Must every nondegenerate hereditarily
decomposable homogeneous metric continuum be homeomorphic to the circle `S¹`? -/
def HereditarilyDecomposableHomogeneousIsCircle : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsHereditarilyDecomposable X → IsHomogeneousSpace X →
    Nonempty (X ≃ₜ Circle)

/-- Dimension of homogeneous indecomposable continua [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 8, p. 305; van-mill-reed-1990-open-problems, Ch. 20 (Rogers),
Question 30, p. 309; Type A (ZFC)]. Is every nondegenerate homogeneous indecomposable metric
continuum one-dimensional? -/
def HomogeneousIndecomposableOneDimensional : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsHomogeneousSpace X → IsIndecomposableContinuum X →
    CoveringDimLe 1 X ∧ ¬ CoveringDimLe 0 X

/-- Characterization of homogeneous tree-like continua [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 4, p. 304; van-mill-reed-1990-open-problems, Ch. 20 (Rogers),
Question 23, p. 309; Type A (ZFC)]. Is every nondegenerate homogeneous tree-like metric
continuum homeomorphic to the pseudo-arc? (The planar case was resolved by Hoehn–Oversteegen
2016; the general non-planar tree-like case remains open.) -/
def HomogeneousTreeLikeIsPseudoArc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
      ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
        (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
        (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
        (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
          p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
          ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
        {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1) →
    Nonempty (X ≃ₜ TopologyByExample.PseudoArcConstruction.Space)

/-- Local connectedness of simply connected homogeneous continua [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 3, p. 347; Type A (ZFC)]. Must every simply connected homogeneous metric
continuum be locally connected? -/
def SimplyConnectedHomogeneousLocallyConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    PathPreconnectedSpace X →
    (∀ γ : Circle → X, Continuous γ →
      ∃ H : Circle × unitInterval → X, Continuous H ∧
        (∀ z, H (z, 0) = γ z) ∧ (∀ z₁ z₂, H (z₁, 1) = H (z₂, 1))) →
    LocallyConnectedSpace X

/-- Local connectedness of arcwise-connected homogeneous curves [van-mill-reed-1990-open-problems,
Ch. 20 (Rogers), Question 20, p. 308; Type A (ZFC)]. Must every arcwise-connected homogeneous
one-dimensional metric continuum be locally connected? -/
def ArcwiseConnectedHomogeneousCurveLocallyConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ArcConnectedSpace X → CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    LocallyConnectedSpace X

/-- Lelek's question on confluent images of chainable continua [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 6, p. 304; van-mill-reed-1990-open-problems, Ch. 19
(Cook–Ingram–Lelek), p. 300; Type A (ZFC)]. Is every confluent continuous image of a chainable
metric continuum chainable? -/
def ConfluentImageOfChainableIsChainable : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y],
    IsChainableContinuum X → IsMetricContinuum Y →
    ∀ f : X → Y, Continuous f → Surjective f →
      (∀ K : Set Y, IsCompact K → IsConnected K →
        ∀ x ∈ f ⁻¹' K, f '' connectedComponentIn (f ⁻¹' K) x = K) →
      IsChainableContinuum Y

/-- Total disconnectedness of the homeomorphism group of the pseudo-arc
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 21, p. 308;
van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 34, p. 310; Type A (ZFC)]. Is the
topological group of self-homeomorphisms of the pseudo-arc (with the compact-open topology)
totally disconnected? -/
def PseudoArcHomeoGroupTotallyDisconnected : Prop :=
  let P := TopologyByExample.PseudoArcConstruction.Space
  TotallyDisconnectedSpace
    {p : C(P, P) × C(P, P) //
      (∀ x, p.1 (p.2 x) = x) ∧ (∀ x, p.2 (p.1 x) = x)}

/-- Non-metrizable hereditarily indecomposable continuum with a single composant
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 36, p. 313; Type A (ZFC)]. Does there
exist a non-metrizable hereditarily indecomposable Hausdorff continuum having only one composant
(equivalently, every two points belong to a proper subcontinuum)? -/
def NonMetricHereditarilyIndecomposableSingleComposant : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsContinuum X ∧ ¬ MetrizableSpace X ∧ IsHereditarilyIndecomposable X ∧
    ∀ x y : X, ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K ≠ univ ∧ x ∈ K ∧ y ∈ K

/-! ### 3. Vietoris Hyperspaces, Symmetric Products, Dendroids, and Selections -/

/-- Knaster's 1952 problem on the fixed-point property for `C(X)` [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), p. 282; Type A (ZFC)]. If a metric continuum `X` has the fixed-point property,
must its hyperspace of subcontinua `C(X)` have the fixed-point property? -/
def KnasterSubcontinuaHyperspaceFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    HasFixedPointProperty X → HasFixedPointProperty (SubcontinuaHyperspace X)

/-- Equivalence of the fixed-point property for `C(X)` and `2^X` [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), p. 282; Type A (ZFC)]. For every metric continuum `X`, does `C(X)` have the
fixed-point property if and only if `2^X` has the fixed-point property? -/
def HyperspaceFPPSubcontinuaIffVietoris : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (HasFixedPointProperty (SubcontinuaHyperspace X) ↔
      HasFixedPointProperty (VietorisHyperspace X))

/-- Fixed-point property for `C(X)` of dendroids [pearl-2007-open-problems-ii, Ch. 35
(Charatonik et al.), Problem 27, p. 326; Type A (ZFC)]. Does the hyperspace `C(X)` of
subcontinua have the fixed-point property for every dendroid `X`? -/
def DendroidSubcontinuaHyperspaceFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X →
    HasFixedPointProperty (SubcontinuaHyperspace X)

/-- Fixed-point property for `2^X` of dendroids [pearl-2007-open-problems-ii, Ch. 35
(Charatonik et al.), Problem 27, p. 326; Type A (ZFC)]. Does the Vietoris hyperspace `2^X` have
the fixed-point property for every dendroid `X`? -/
def DendroidVietorisHyperspaceFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X →
    HasFixedPointProperty (VietorisHyperspace X)

/-- Fixed-point property for `n`-th symmetric products of chainable continua
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 29, p. 283; Type A (ZFC)]. Does the
`n`-th symmetric product `F_n(X)` have the fixed-point property for every chainable metric
continuum `X` and every `n ≥ 3`? -/
def ChainableSymmetricProductFPP : Prop :=
  ∀ (X : Type) [MetricSpace X], IsChainableContinuum X →
    ∀ n : ℕ, 3 ≤ n →
      HasFixedPointProperty {F : VietorisHyperspace X // F.val.Finite ∧ F.val.ncard ≤ n}

/-- Product of a continuum with the fixed-point property and the pseudo-arc
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 14, p. 306; Type A (ZFC)]. Does there
exist a metric continuum `X` with the fixed-point property whose product with the pseudo-arc
lacks the fixed-point property? -/
def PseudoArcProductContinuumFPP : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ HasFixedPointProperty X ∧
    ¬ HasFixedPointProperty (X × TopologyByExample.PseudoArcConstruction.Space)

/-- Autohomeomorphisms of `2^X` for hereditarily indecomposable continua
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 46, p. 286; Type A (ZFC)]. For every
hereditarily indecomposable metric continuum `X`, is every self-homeomorphism of `2^X` induced
by a self-homeomorphism of `X`? -/
def HereditarilyIndecomposableVietorisAutohomeoInduced : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyIndecomposable X →
    ∀ H : VietorisHyperspace X ≃ₜ VietorisHyperspace X,
      ∃ h : X ≃ₜ X, ∀ F : VietorisHyperspace X, (H F).val = h '' F.val

/-- Uniqueness of the second symmetric product for hereditarily indecomposable continua
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 37, p. 285; Type A (ZFC)]. If `X` is a
hereditarily indecomposable metric continuum and `Y` is a metric continuum with `F_2(X) ≃ₜ
F_2(Y)`, must `X` be homeomorphic to `Y`? -/
def HereditarilyIndecomposableUniqueSecondSymmetricProduct : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsMetricContinuum X → IsHereditarilyIndecomposable X → IsMetricContinuum Y →
    Nonempty ({F : VietorisHyperspace X // F.val.Finite ∧ F.val.ncard ≤ 2} ≃ₜ
      {F : VietorisHyperspace Y // F.val.Finite ∧ F.val.ncard ≤ 2}) →
    Nonempty (X ≃ₜ Y)

/-- Non-unicoherent second symmetric product of an indecomposable continuum
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 32, p. 284; Type A (ZFC)]. Does there
exist an indecomposable metric continuum `X` whose second symmetric product `F_2(X)` is not
unicoherent? -/
def IndecomposableSecondSymmetricProductUnicoherent : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsIndecomposableContinuum X ∧
    ¬ IsUnicoherent {F : VietorisHyperspace X // F.val.Finite ∧ F.val.ncard ≤ 2}

/-- Dendroids admitting a monotone mean [pearl-2007-open-problems-ii, Ch. 32 (Illanes),
Problem 14, p. 282; Type A (ZFC)]. If a dendroid admits a monotone mean (a continuous
idempotent symmetric binary operation with connected point-preimages), must it be a dendrite? -/
def DendroidMonotoneMeanIsDendrite : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X →
    (∃ m : X × X → X, Continuous m ∧ (∀ x, m (x, x) = x) ∧
      (∀ x y, m (x, y) = m (y, x)) ∧ ∀ z, IsConnected (m ⁻¹' {z})) →
    DendriteSpace X

/-- Weak orderability of locally compact spaces with a continuous weak selection
[pearl-2007-open-problems-ii, Ch. 17 (Gutev–Nogura), Question 3, p. 163; Type A (ZFC)]. Must
every locally compact Hausdorff space admitting a continuous weak selection be weakly
orderable? (Hrušák and Martínez-Ruiz, Fund. Math. 203 (2009), are reported to give a separable
locally compact counterexample.) -/
def LocallyCompactWeakSelectionWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], LocallyCompactSpace X → T2Space X →
    HasWeakSelection X → IsWeaklyOrderable X

/-- Upper bound `ind(X) ≤ 1` for spaces with a continuous Vietoris selection
[pearl-2007-open-problems-ii, Ch. 17 (Gutev–Nogura), Question 16, p. 168; Type A (ZFC)]. Does
every Hausdorff space admitting a continuous selection on `2^X` satisfy `ind(X) ≤ 1`? -/
def VietorisSelectionImpliesSmallIndDimLeOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X →
    (∃ s : VietorisHyperspace X → X, Continuous s ∧ ∀ F, s F ∈ F.val) →
    SmallInductiveDimLe 1 X

/-- Zero-dimensionality of topological groups with a continuous Vietoris selection
[pearl-2007-open-problems-ii, Ch. 17 (Gutev–Nogura), Question 18, p. 169; Type A (ZFC)]. Must
every Hausdorff topological group `G` admitting a continuous selection on `2^G` be
zero-dimensional (`ind(G) = 0`)? -/
def TopologicalGroupVietorisSelectionZeroDimensional : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    (∃ s : VietorisHyperspace G → G, Continuous s ∧ ∀ F, s F ∈ F.val) →
    SmallInductiveDimLe 0 G

/-- Completely metrizable `ind = 0 < dim` space with a continuous Vietoris selection
[pearl-2007-open-problems-ii, Ch. 17 (Gutev–Nogura), Question 15, p. 168; Type A (ZFC)]. Does
there exist a completely metrizable space `X` with `ind(X) = 0`, `dim(X) > 0`, and a continuous
selection on `2^X`? -/
def ZeroDimCompleteMetricNonStrongZeroDimVietorisSelection : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsCompletelyMetrizableSpace X ∧ SmallInductiveDimLe 0 X ∧ ¬ CoveringDimLe 0 X ∧
    ∃ s : VietorisHyperspace X → X, Continuous s ∧ ∀ F, s F ∈ F.val

/-! ### 4. Discrepancies Among `ind`, `Ind`, and `dim` in Metric, Group, and Compact Spaces -/

/-- Gap `dim(X) - ind(X) > 1` for metrizable spaces [pearl-2007-open-problems-ii, Ch. 67
(Kulesza–Levy–Matveev), Question 1, p. 727; van-mill-reed-1990-open-problems, Ch. 18 (Pol),
Question 1, p. 281; Type A (ZFC)]. Does there exist in ZFC a metrizable space `X` with finite
small inductive dimension `ind(X)` such that `dim(X) - ind(X) > 1`? -/
def MetricSpaceDimMinusIndGtOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧ ∃ n : ℕ, SmallInductiveDimLe n X ∧ ¬ CoveringDimLe (n + 1) X

/-- Arbitrary finite `Ind(X) = n` with `ind(X) = 0` in metrizable spaces
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 1.1, p. 282; Type A (ZFC)]. For every
integer `n ≥ 2`, does there exist in ZFC a metrizable space `X` with `ind(X) = 0` and
`Ind(X) = n`? (The case `n = 1` is witnessed by Roy's space.) -/
def MetricSpaceIndZeroLargeIndN : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      MetrizableSpace X ∧ SmallInductiveDimLe 0 X ∧
      LargeInductiveDimLe n X ∧ ¬ LargeInductiveDimLe (n - 1) X

/-- Complete metrizable space of weight `ℵ₁` with `ind = 0` and `dim > 1`
[pearl-2007-open-problems-ii, Ch. 57 (Chatyrko), Question 3, pp. 626–627; Type A (ZFC)]. Does
there exist in ZFC a completely metrizable space `X` of weight `ℵ₁` with `ind(X) = 0` and
`dim(X) > 1`? -/
def CompleteMetricWeightAlephOneIndZeroDimGtOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsCompletelyMetrizableSpace X ∧ topWeight X = Cardinal.aleph 1 ∧
    SmallInductiveDimLe 0 X ∧ ¬ CoveringDimLe 1 X

/-- Discrepancy between `ind` and `Ind` in metrizable topological groups
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), p. 282; Type A (ZFC)]. Does there exist a
metrizable topological group `G` with `ind(G) < Ind(G)`? -/
def MetrizableTopologicalGroupIndLtLargeInd : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ MetrizableSpace G ∧
    ∃ n : ℕ, SmallInductiveDimLe n G ∧ ¬ LargeInductiveDimLe n G

/-- Existence of an `ind`-preserving metric completion [pearl-2007-open-problems-ii, Ch. 67
(Kulesza–Levy–Matveev), Question 2, p. 727; Type A (ZFC)]. Does there exist a metrizable space
`X` that admits no completely metrizable dense extension (metric completion) with the same small
inductive dimension `ind`? -/
def MetricSpaceNoIndPreservingCompletion : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), MetrizableSpace X ∧
    ∀ (Y : Type) [TopologicalSpace Y], IsCompletelyMetrizableSpace Y →
      (∃ e : X → Y, IsEmbedding e ∧ Dense (range e)) →
      ∃ n : ℕ, ¬ (SmallInductiveDimLe n Y ↔ SmallInductiveDimLe n X)

/-- Decomposition of metrizable spaces into `ind(X) + 1` zero-dimensional pieces
[pearl-2007-open-problems-ii, Ch. 57 (Chatyrko), Question 11, p. 629; Type A (ZFC)]. Does there
exist a metrizable space `X` with finite positive `ind(X) = n` that cannot be expressed as a
union of `n + 1` subspaces with `ind = 0`? -/
def MetricSpaceNotUnionOfIndPlusOneZeroDim : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), MetrizableSpace X ∧
    ∃ n : ℕ, 1 ≤ n ∧ SmallInductiveDimLe n X ∧ ¬ SmallInductiveDimLe (n - 1) X ∧
      ∀ A : Fin (n + 1) → Set X, (⋃ i, A i = univ) →
        ∃ i, ¬ SmallInductiveDimLe 0 ↥(A i)

/-- Urysohn's identity of dimensions for algebraically homogeneous compact spaces
[pearl-2007-open-problems-ii, Ch. 57 (Chatyrko), Question 4, p. 627; Ch. 59 (Pasynkov),
Question 1, p. 647; Type A (ZFC)]. Do `dim`, `ind`, and `Ind` coincide for every algebraically
homogeneous compact Hausdorff space (quotient `G / H` of a Hausdorff topological group `G` by a
closed subgroup `H`)? -/
def AlgebraicallyHomogeneousCompactDimCoincidence : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (H : Subgroup G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsClosed (H : Set G) ∧
      ∃ q : G → X, Continuous q ∧ IsOpenMap q ∧ Surjective q ∧
        ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    (∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X) ∧
    (∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X)

/-- Coincidence of `ind` and `Ind` for first-countable homogeneous compacta
[pearl-2007-open-problems-ii, Ch. 59 (Pasynkov), Question 3, p. 648;
van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 2.3, p. 282; Type A (ZFC)]. Does
`ind(X) = Ind(X)` hold for every first-countable homogeneous compact Hausdorff space `X`? -/
def HomogeneousFirstCountableCompactIndEqLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → FirstCountableTopology X → IsHomogeneousSpace X →
    ∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X

/-- Coincidence of `ind` and `Ind` for homogeneous dyadic compacta [pearl-2007-open-problems-ii,
Ch. 59 (Pasynkov), Question 3, p. 648; Type A (ZFC)]. Does `ind(X) = Ind(X)` hold for every
homogeneous dyadic compact Hausdorff space `X`? -/
def HomogeneousDyadicCompactIndEqLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → DyadicSpace X → IsHomogeneousSpace X →
    ∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X

/-- Coincidence of `ind` and `Ind` for homogeneous hereditarily normal compacta
[pearl-2007-open-problems-ii, Ch. 59 (Pasynkov), Question 3, p. 648; Type A (ZFC)]. Does
`ind(X) = Ind(X)` hold for every homogeneous completely normal (`T₅`) compact Hausdorff space
`X`? -/
def HomogeneousHereditarilyNormalCompactIndEqLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CompletelyNormalSpace X → IsHomogeneousSpace X →
    ∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X

/-- Compact Hausdorff spaces with `dim = 1`, `ind = 2`, and `Ind = n` for `n ≥ 5`
[pearl-2007-open-problems-ii, Ch. 57 (Chatyrko), Question 5, p. 627; Ch. 59 (Pasynkov),
Question 8, p. 650; Type A (ZFC)]. For every integer `n ≥ 5`, does there exist a compact
Hausdorff space `X` with `dim(X) = 1`, `ind(X) = 2`, and `Ind(X) = n`? -/
def CompactDimOneIndTwoLargeIndN : Prop :=
  ∀ n : ℕ, 5 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      CoveringDimLe 1 X ∧ ¬ CoveringDimLe 0 X ∧
      SmallInductiveDimLe 2 X ∧ ¬ SmallInductiveDimLe 1 X ∧
      LargeInductiveDimLe n X ∧ ¬ LargeInductiveDimLe (n - 1) X

/-- Chainable compact Hausdorff space with `ind < Ind` [van-mill-reed-1990-open-problems,
Ch. 18 (Pol), Question 2.2, p. 282; Type A (ZFC)]. Does there exist a chainable (snake-like)
compact Hausdorff space `X` with `ind(X) < Ind(X)`? -/
def ChainableCompactIndLtLargeInd : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ ConnectedSpace X ∧ T2Space X ∧
    (∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
      ∃ f : X → unitInterval, Continuous f ∧ Surjective f ∧
        ∀ t : unitInterval, ∃ i : Fin k, f ⁻¹' {t} ⊆ U i) ∧
    ∃ n : ℕ, SmallInductiveDimLe n X ∧ ¬ LargeInductiveDimLe n X

/-! ### 5. Product Theorems, Sum Theorems, Powers, and Function-Space Invariance -/

/-- Logarithmic product inequality for paracompact products [pearl-2007-open-problems-ii,
Ch. 57 (Chatyrko), Question 14, p. 630; Type A (ZFC)]. If `X` and `Y` are nonempty Hausdorff
spaces whose product `X × Y` is paracompact, does `dim(X × Y) ≤ dim(X) + dim(Y)` hold? -/
def ParacompactProductCoveringDimSubadditive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    Nonempty X → Nonempty Y → T2Space X → T2Space Y → ParacompactSpace (X × Y) →
    ∀ m n : ℕ, CoveringDimLe m X → CoveringDimLe n Y → CoveringDimLe (m + n) (X × Y)

/-- Product theorem `Ind(X × I) ≤ Ind(X) + 1` for compact Hausdorff spaces
[pearl-2007-open-problems-ii, Ch. 59 (Pasynkov), Question 12, p. 651; Type A (ZFC)]. For every
compact Hausdorff space `X` and `n : ℕ`, does `Ind(X) ≤ n` imply `Ind(X × I) ≤ n + 1`? -/
def CompactProductUnitIntervalLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    ∀ n : ℕ, LargeInductiveDimLe n X → LargeInductiveDimLe (n + 1) (X × unitInterval)

/-- Compacta with `ind(X) = ind(Y) = 1` and `ind(X × Y) = 3` [pearl-2007-open-problems-ii,
Ch. 57 (Chatyrko), Question 13, p. 630; Type A (ZFC)]. Do there exist compact Hausdorff spaces
`X` and `Y` with `ind(X) = 1`, `ind(Y) = 1`, and `ind(X × Y) = 3`? -/
def CompactProductSmallIndExceedsSum : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    CompactSpace X ∧ T2Space X ∧ CompactSpace Y ∧ T2Space Y ∧
    SmallInductiveDimLe 1 X ∧ ¬ SmallInductiveDimLe 0 X ∧
    SmallInductiveDimLe 1 Y ∧ ¬ SmallInductiveDimLe 0 Y ∧
    SmallInductiveDimLe 3 (X × Y) ∧ ¬ SmallInductiveDimLe 2 (X × Y)

/-- Raising covering dimension by taking the product with the irrationals
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Problem 3 & Question 3.1, p. 283;
Type A (ZFC)]. Does there exist a Tychonoff space `X` whose Čech–Stone covering dimension
strictly increases upon taking the product with the Baire space of irrationals `ℕ^ℕ`? -/
def ProductWithIrrationalsRaisesDim : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧ T1Space X ∧
    ∃ n : ℕ, CoveringDimLe n (StoneCech X) ∧
      ¬ CoveringDimLe n (StoneCech (X × (ℕ → ℕ)))

/-- Disagreement of `dim` and `Ind` on a normal product of zero-dimensional spaces
[pearl-2007-open-problems-ii, Ch. 57 (Chatyrko), Question 16, p. 631; Type A (ZFC)]. Do there
exist Tychonoff spaces `X` and `Y` with `dim(βX) = dim(βY) = 0` whose product `X × Y` is normal
Hausdorff while `dim(X × Y) ≠ Ind(X × Y)`? -/
def NormalProductZeroDimDisagreement : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    CompletelyRegularSpace X ∧ T1Space X ∧ CompletelyRegularSpace Y ∧ T1Space Y ∧
    CoveringDimLe 0 (StoneCech X) ∧ CoveringDimLe 0 (StoneCech Y) ∧
    NormalSpace (X × Y) ∧
    ∃ n : ℕ, ¬ (CoveringDimLe n (X × Y) ↔ LargeInductiveDimLe n (X × Y))

/-- Finite closed sum of `Ind = 1` compacta with `Ind = n` for `n ≥ 4`
[pearl-2007-open-problems-ii, Ch. 57 (Chatyrko), Question 8, p. 628; Type A (ZFC)]. For every
integer `n ≥ 4`, does there exist a compact Hausdorff space `X` with `Ind(X) = n` that is a
union of `n` closed subspaces each having `Ind = 1`? -/
def CompactUnionOfClosedLargeIndOneSpaces : Prop :=
  ∀ n : ℕ, 4 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      LargeInductiveDimLe n X ∧ ¬ LargeInductiveDimLe (n - 1) X ∧
      ∃ Y : Fin n → Set X, (⋃ i, Y i = univ) ∧
        ∀ i, IsClosed (Y i) ∧
          LargeInductiveDimLe 1 ↥(Y i) ∧ ¬ LargeInductiveDimLe 0 ↥(Y i)

/-- Normal space of `Ind = 2` as union of two `Ind = 0` subspaces [pearl-2007-open-problems-ii,
Ch. 57 (Chatyrko), Question 10, p. 629; Type A (ZFC)]. Does there exist a normal Hausdorff space
`X = A ∪ B` with `Ind(A) = Ind(B) = 0` and `Ind(X) = 2`? -/
def NormalUnionTwoZeroDimLargeIndTwo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧
    LargeInductiveDimLe 2 X ∧ ¬ LargeInductiveDimLe 1 X ∧
    ∃ A B : Set X, A ∪ B = univ ∧
      LargeInductiveDimLe 0 ↥A ∧ LargeInductiveDimLe 0 ↥B

/-- Separable metric union `X = X₁ ∪ X₂` with `dim(X) > dim(X₁ × X₂) + 1`
[pearl-2007-open-problems-ii, Ch. 57 (Chatyrko), Question 17, p. 631; Type A (ZFC)]. Does there
exist a separable metrizable space `X = X₁ ∪ X₂`, with `X₁` and `X₂` nonempty, such that
`dim(X) > dim(X₁ × X₂) + 1`? -/
def SeparableMetricUnionDimGtProductPlusOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SeparableSpace X ∧ MetrizableSpace X ∧
    ∃ (X₁ X₂ : Set X) (d : ℕ),
      X₁ ∪ X₂ = univ ∧ X₁.Nonempty ∧ X₂.Nonempty ∧ CoveringDimLe d (↥X₁ × ↥X₂) ∧
        ¬ CoveringDimLe (d + 1) X

/-- Oscillating power dimensions of a finite-dimensional metrizable space
[pearl-2007-open-problems-ii, Ch. 67 (Kulesza–Levy–Matveev), Question 3, p. 728;
Type A (ZFC)]. Does there exist a finite-dimensional metrizable space `X` such that
`dim(X^n) = dim(X^(n+1))` for infinitely many `n` and `dim(X^m) < dim(X^(m+1))` for infinitely
many `m`? -/
def FiniteDimSpacePowersOscillatingDim : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧ (∃ d : ℕ, CoveringDimLe d X) ∧
    (∀ N : ℕ, ∃ n ≥ N, ∀ k : ℕ,
      CoveringDimLe k (Fin n → X) ↔ CoveringDimLe k (Fin (n + 1) → X)) ∧
    (∀ N : ℕ, ∃ m ≥ N, ∃ k : ℕ,
      CoveringDimLe k (Fin m → X) ∧ ¬ CoveringDimLe k (Fin (m + 1) → X))

/-- One-dimensional space with `dim(X^n) = 1` and `dim(X^(n+1)) = 2`
[pearl-2007-open-problems-ii, Ch. 67 (Kulesza–Levy–Matveev), Question 4, p. 728;
Type A (ZFC)]. For every `n ≥ 1`, does there exist a metrizable space `X` with `dim(X) = 1`,
`dim(X^n) = 1`, and `dim(X^(n+1)) = 2`? -/
def DimOnePowerNDimOnePowerNPlusOneDimTwo : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      MetrizableSpace X ∧
      CoveringDimLe 1 X ∧ ¬ CoveringDimLe 0 X ∧
      CoveringDimLe 1 (Fin n → X) ∧
      CoveringDimLe 2 (Fin (n + 1) → X) ∧ ¬ CoveringDimLe 1 (Fin (n + 1) → X)

/-- Arhangel'skii's `t`-equivalence dimension problem for compact metrizable spaces
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 11.1, p. 287; Type A (ZFC)]. If two
compact metrizable spaces `X` and `Y` have homeomorphic function spaces `C_p(X) ≃ₜ C_p(Y)`,
must `dim(X) = dim(Y)`? -/
def TEquivalencePreservesDimCompacta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X →
    CompactSpace Y → MetrizableSpace Y →
    AreTEquivalent X Y →
    ∀ n : ℕ, CoveringDimLe n X ↔ CoveringDimLe n Y

/-! ### 6. Infinite-Dimensional Compacta, Compactifications, and Special Classes -/

/-- Product of two weakly infinite-dimensional compact metrizable spaces
[pearl-2007-open-problems-ii, Ch. 57 (Chatyrko), Question 22, p. 633;
van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 7.2, p. 285; Type A (ZFC)]. Is the
product of two weakly infinite-dimensional compact metrizable spaces weakly
infinite-dimensional? -/
def ProductWeaklyInfiniteDimCompacta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    (∀ A B : ℕ → Set X,
      (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
      ∃ L : ℕ → Set X, (⋂ n, L n = ∅) ∧
        ∀ n, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
          A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ) →
    (∀ A B : ℕ → Set Y,
      (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
      ∃ L : ℕ → Set Y, (⋂ n, L n = ∅) ∧
        ∀ n, ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
          A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ) →
    (∀ A B : ℕ → Set (X × Y),
      (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
      ∃ L : ℕ → Set (X × Y), (⋂ n, L n = ∅) ∧
        ∀ n, ∃ U V : Set (X × Y), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
          A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ)

/-- Zero-dimensional-fiber maps onto weakly infinite-dimensional compacta
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 7.1, p. 285; Type A (ZFC)]. If
`f : X → Y` is a continuous surjection between compact metrizable spaces with zero-dimensional
fibers and `Y` is weakly infinite-dimensional, must `X` be weakly infinite-dimensional? -/
def ZeroDimFiberMapOntoWeaklyInfiniteDim : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, Continuous f → Surjective f →
      (∀ y : Y, CoveringDimLe 0 ↥(f ⁻¹' {y})) →
      (∀ A B : ℕ → Set Y,
        (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
        ∃ L : ℕ → Set Y, (⋂ n, L n = ∅) ∧
          ∀ n, ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
            A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ) →
      (∀ A B : ℕ → Set X,
        (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
        ∃ L : ℕ → Set X, (⋂ n, L n = ∅) ∧
          ∀ n, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
            A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ)

/-- Weakly infinite-dimensional compactum without one-dimensional subcompacta
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Problem 7, p. 285; Type A (ZFC)]. Does there
exist a positive-dimensional weakly infinite-dimensional compact metrizable space containing no
one-dimensional compact subspace? -/
def WeaklyInfiniteDimCompactumNoOneDimSubcompactum : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ MetrizableSpace X ∧ ¬ CoveringDimLe 0 X ∧
    (∀ A B : ℕ → Set X,
      (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
      ∃ L : ℕ → Set X, (⋂ n, L n = ∅) ∧
        ∀ n, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
          A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ) ∧
    ∀ K : Set X, IsCompact K → ¬ (CoveringDimLe 1 ↥K ∧ ¬ CoveringDimLe 0 ↥K)

/-- Van Mill's problem on infinite-dimensional compacta whose finite powers lack 1-dim subsets
[pearl-2007-open-problems-ii, Ch. 58 (Fedorchuk), Question 21, p. 641;
van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 8.1, p. 285; Type A (ZFC)]. Does there
exist an infinite-dimensional compact metrizable space `X` such that no finite power `X^n`
(`n ≥ 1`) contains a one-dimensional subspace? -/
def InfiniteDimCompactumAllPowersNoOneDimSubsets : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ MetrizableSpace X ∧ (∀ d : ℕ, ¬ CoveringDimLe d X) ∧
    ∀ (n : ℕ), 1 ≤ n → ∀ S : Set (Fin n → X),
      ¬ (CoveringDimLe 1 ↥S ∧ ¬ CoveringDimLe 0 ↥S)

/-- Compact one-dimensional subsets inside compacta with one-dimensional subspaces
[pearl-2007-open-problems-ii, Ch. 58 (Fedorchuk), Question 22, p. 641; Type A (ZFC)]. Does every
compact metrizable space containing a one-dimensional subspace contain a compact one-dimensional
subspace? -/
def CompactMetricOneDimSubsetImpliesCompactOneDimSubset : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (∃ S : Set X, CoveringDimLe 1 ↥S ∧ ¬ CoveringDimLe 0 ↥S) →
    ∃ K : Set X, IsCompact K ∧ CoveringDimLe 1 ↥K ∧ ¬ CoveringDimLe 0 ↥K

/-- Strong infinite-dimensionality of infinite-dimensional homogeneous compacta
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Problem 9, p. 286;
pearl-2007-open-problems-ii, Ch. 59 (Pasynkov), Question 5, p. 649; Type A (ZFC)]. Must every
infinite-dimensional homogeneous compact metrizable space be strongly infinite-dimensional? -/
def HomogeneousInfiniteDimCompactumIsStronglyInfiniteDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsHomogeneousSpace X →
    (∀ d : ℕ, ¬ CoveringDimLe d X) →
    ¬ (∀ A B : ℕ → Set X,
      (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
      ∃ L : ℕ → Set X, (⋂ n, L n = ∅) ∧
        ∀ n, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
          A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ)

/-- Weak infinite-dimensionality of metrizable spaces with `ind = 0`
[pearl-2007-open-problems-ii, Ch. 58 (Fedorchuk), Question 13, p. 639; Type A (ZFC)]. Is every
metrizable space `X` with `ind(X) = 0` weakly infinite-dimensional? -/
def MetricIndZeroIsWeaklyInfiniteDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X → SmallInductiveDimLe 0 X →
    ∀ A B : ℕ → Set X,
      (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
      ∃ L : ℕ → Set X, (⋂ n, L n = ∅) ∧
        ∀ n, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
          A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ

/-- Engelking's problem on countable-dimensional countable powers of finite-dimensional spaces
[pearl-2007-open-problems-ii, Ch. 67 (Kulesza–Levy–Matveev), p. 728; Type A (ZFC)]. Does there
exist a finite-dimensional metrizable space `X` whose countable power `X^ℕ` is
infinite-dimensional yet countable-dimensional (a countable union of zero-dimensional
subspaces)? -/
def CountablePowerFiniteDimCountableDim : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧ (∃ d : ℕ, CoveringDimLe d X) ∧
    (∀ d : ℕ, ¬ CoveringDimLe d (ℕ → X)) ∧
    ∃ A : ℕ → Set (ℕ → X), (⋃ n, A n = univ) ∧ ∀ n, CoveringDimLe 0 ↥(A n)

/-- Tumarkin-type problem for countable unions of zero-dimensional sets in the Hilbert cube
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Problem 6, p. 284; Type A (ZFC)]. Must every
positive-dimensional countable union of zero-dimensional subsets of the Hilbert cube `I^ℕ`
contain a one-dimensional subspace? -/
def CountableUnionZeroDimInHilbertCubeContainsOneDim : Prop :=
  ∀ E : Set (ℕ → unitInterval), ¬ CoveringDimLe 0 ↥E →
    (∃ A : ℕ → Set (ℕ → unitInterval), (⋃ n, A n = E) ∧ ∀ n, CoveringDimLe 0 ↥(A n)) →
    ∃ S : Set (ℕ → unitInterval), S ⊆ E ∧ CoveringDimLe 1 ↥S ∧ ¬ CoveringDimLe 0 ↥S

/-- Dimension-preserving compactifications inside Euclidean `n`-cubes (Menger / Pol)
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Problem 4, p. 283; Type A (ZFC)]. Does every
nonempty subset `A` of the `n`-cube `[0, 1]^n` with `dim(A) ≤ k` admit a compactification `K`
embeddable in `[0, 1]^n` with `dim(K) ≤ k`? -/
def CompactificationInNCubePreservingDim : Prop :=
  ∀ (n k : ℕ) (A : Set (Fin n → unitInterval)), A.Nonempty → CoveringDimLe k ↥A →
    ∃ K : Set (Fin n → unitInterval), IsCompact K ∧ CoveringDimLe k ↥K ∧
      ∃ e : ↥A → ↥K, IsEmbedding e ∧ Dense (range e)

/-- Coincidence of `dim`, `ind`, and `Ind` for homogeneous Corson compacta
[pearl-2007-open-problems-ii, Ch. 59 (Pasynkov), Questions 7 & 10, pp. 649–650;
Type A (ZFC)]. Do `dim`, `ind`, and `Ind` coincide for every homogeneous Corson compact
Hausdorff space? -/
def CorsonCompactDimIndCoincidence : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CorsonCompactSpace X → IsHomogeneousSpace X →
    (∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X) ∧
    (∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X)

/-- Monotonicity of covering dimension for metrizable subspaces of Corson compacta
[pearl-2007-open-problems-ii, Ch. 59 (Pasynkov), Question 17, p. 651; Type A (ZFC)]. Does
`dim(A) ≤ dim(X)` hold for every metrizable subspace `A` of a Corson compact Hausdorff space
`X`? -/
def CorsonCompactMetrizableSubsetDimMonotone : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CorsonCompactSpace X →
    ∀ A : Set X, MetrizableSpace ↥A →
      ∀ n : ℕ, CoveringDimLe n X → CoveringDimLe n ↥A

end TopologyByExample.OpenProblems.ContinuaAndDimension
