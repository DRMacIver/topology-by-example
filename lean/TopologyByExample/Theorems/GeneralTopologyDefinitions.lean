/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.DiscreteFamilies

/-!
# Covering, normality and homogeneity predicates

This file collects several standard predicates of general topology:

* `TopologyByExample.VanDouwenDSpace`: van Douwen's D-spaces (not to be confused with the
  domain-theoretic `TopologyByExample.DSpace`);
* `TopologyByExample.SigmaDiscreteClosedRefinable`: every open cover has a `σ`-discrete closed
  refinement (the classical definition of subparacompactness; its equivalence with Burke's
  characterisation `TopologyByExample.SubparacompactSpace` is not proved here);
* `TopologyByExample.SigmaMetacompact`: every open cover has a `σ`-point-finite open refinement;
* `TopologyByExample.KZeroSpace`: van Douwen's `K₀`-spaces;
* `TopologyByExample.AcyclicallyMonotonicallyNormal`: Roscoe's acyclic monotone normality;
* `TopologyByExample.TwoHomogeneous`: ordered pairs of distinct points are carried onto each
  other by autohomeomorphisms.

These definitions were written by Antigravity (Google's AI model) and factored out by
Claude (Anthropic's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

universe u

/-- A topological space `X` is a *D-space* (van Douwen) if for every neighbourhood assignment
`N : X → Set X` (with `x ∈ N x` and `IsOpen (N x)`), there exists a closed discrete subset
`D : Set X` such that `⋃ d ∈ D, N d = univ`. -/
def VanDouwenDSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ N : X → Set X, (∀ x, x ∈ N x ∧ IsOpen (N x)) →
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ⋃ d ∈ D, N d = univ

/-- Every open cover of `X` has a `σ`-discrete closed refinement: this is the classical
definition of a *subparacompact* space. -/
def SigmaDiscreteClosedRefinable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (ι : ℕ → Type u) (F : ∀ n, ι n → Set X),
      (∀ n, IsDiscreteFamily (F n) ∧ ∀ i, IsClosed (F n i) ∧ ∃ U ∈ 𝒰, F n i ⊆ U) ∧
      ⋃ n, ⋃ i, F n i = univ

/-- A space `X` is *`σ`-metacompact* if every open cover has a `σ`-point-finite open
refinement. -/
def SigmaMetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ∀ x : X, {V ∈ 𝒱 n | x ∈ V}.Finite) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- A space `X` is a *`K₀`-space* (van Douwen) if for every closed subspace `F ⊆ X` there is a
function `κ` mapping open subsets of `F` to open subsets of `X` with `κ(∅) = ∅`, `κ(U) ∩ F = U`,
and `κ(U ∩ V) = κ(U) ∩ κ(V)` for open `U, V`. -/
def KZeroSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F →
    ∃ κ : Set ↥F → Set X,
      (∀ U : Set ↥F, IsOpen U → IsOpen (κ U) ∧ (Subtype.val : ↥F → X) ⁻¹' (κ U) = U) ∧
      κ ∅ = ∅ ∧
      ∀ U V : Set ↥F, IsOpen U → IsOpen V → κ (U ∩ V) = κ U ∩ κ V

/-- A space `X` is *acyclically monotonically normal* (Roscoe) if it is `T₁` and admits a
monotone normality operator forbidding cycles of distinct points. -/
def AcyclicallyMonotonicallyNormal (X : Type u) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ H : X → Set X → Set X,
    (∀ x U, IsOpen U → x ∈ U → IsOpen (H x U) ∧ x ∈ H x U ∧ H x U ⊆ U) ∧
    (∀ x U V, IsOpen U → IsOpen V → x ∈ U → U ⊆ V → H x U ⊆ H x V) ∧
    (∀ x y, x ≠ y → Disjoint (H x ({y}ᶜ)) (H y ({x}ᶜ))) ∧
    ∀ (n : ℕ) (x : Fin (n + 2) → X), Injective x →
      (⋂ i : Fin (n + 2),
        H (x i) ({x ⟨(i.val + 1) % (n + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩}ᶜ)) = ∅

/-- A topological space `X` is *2-homogeneous* if every ordered pair of distinct points can be
mapped to any other ordered pair of distinct points by an autohomeomorphism. -/
def TwoHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x₁ x₂ y₁ y₂ : X, x₁ ≠ x₂ → y₁ ≠ y₂ → ∃ h : X ≃ₜ X, h x₁ = y₁ ∧ h x₂ = y₂

/-- A topological space `X` is *screenable* if every open cover has a `σ`-disjoint open
refinement. -/
def IsScreenable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ (𝒱 n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- The star of a point `x` with respect to a family `𝒰` of subsets of `X`. -/
def starPoint {X : Type u} (x : X) (𝒰 : Set (Set X)) : Set X :=
  ⋃₀ {U ∈ 𝒰 | x ∈ U}

/-- A topological space `X` is a *Moore space* if it is regular, `T₁`, and developable (admits
a sequence of open covers whose point-stars form a neighborhood base at every point). -/
def IsMooreSpace (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
    ∃ 𝒢 : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ) ∧
      (∀ x U, IsOpen U → x ∈ U → ∃ n, starPoint x (𝒢 n) ⊆ U)

/-- A space `X` is *weakly `θ`-refinable*. -/
def IsWeaklyThetaRefinable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, ∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
      (⋃ n, ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n : ℕ, (∃ V ∈ 𝒱 n, x ∈ V) ∧ {V ∈ 𝒱 n | x ∈ V}.Finite

/-- A Tychonoff space `X` is *Čech-complete* if it is a `G_δ` subset of its Stone–Čech
compactification. -/
def IsCechComplete (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ IsGδ (range (stoneCechUnit : X → StoneCech X))

/-- Player TWO has a winning strategy in the selection game `G₁(𝒜, ℬ)` on move type `α`. -/
def TwoWinsG1 {α : Type u} (𝒜 ℬ : Set (Set α)) : Prop :=
  ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set α) → α,
    ∀ A : ℕ → Set α, (∀ n, A n ∈ 𝒜) →
      (∀ n : ℕ, τ n (fun i => A i.val) ∈ A n) ∧
      range (fun n => τ n (fun i => A i.val)) ∈ ℬ

/-- Two subsets `A, B ⊆ X` are *mutually separated* if each is disjoint from the closure of the
other. -/
def AreMutuallySeparated {X : Type u} [TopologicalSpace X] (A B : Set X) : Prop :=
  Disjoint (closure A) B ∧ Disjoint A (closure B)

/-- A point `p` of a continuum `X` is a *local separating point* of `X` if there is an open
neighborhood `U ∋ p` and two points `x, y` in the component of `p` in `U` separated in `U \ {p}`.
-/
def IsLocalSeparatingPoint {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  ∃ (U A B : Set X) (x y : X), IsOpen U ∧ p ∈ U ∧
    x ∈ connectedComponentIn U p ∧ y ∈ connectedComponentIn U p ∧
    AreMutuallySeparated A B ∧ A ∪ B = U \ {p} ∧ x ∈ A ∧ y ∈ B

end TopologyByExample
