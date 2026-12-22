/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.PseudoArc
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Open Pure-Topology Problems from the *Houston Problem Book* and *Continuum Theory*

This module exhaustively formalizes 149 genuinely open pure-topology problems from
*Continua: With the Houston Problem Book* (H. Cook, W. T. Ingram, K. T. Kuperberg, A. Lelek, and
P. Minc, eds., Marcel Dekker, 1995; `cook-ingram-kuperberg-lelek-minc-1995-continua`) — covering
both the University of Houston Mathematics Problem Book (Problems 1–218, pp. 365–398) and the
accompanying survey and research chapters — together with *Continuum Theory: An Introduction*
(S. B. Nadler, Jr., Marcel Dekker, 1992; `nadler-continuum-theory`).

Problems marked solved in the book, problems resolved between 1995 and 2026 (including Hoehn 2011
on span zero, Hoehn–Oversteegen 2016 on homogeneous plane continua, Barge–Bruin–Štimac 2012 on
Ingram's conjecture, M. E. Rudin 2001 on Nikiel's conjecture, Minc 1996 on weakly chainable
tree-like FPP, Minc 2003 on finite-to-one maps from hereditarily indecomposable continua, Camargo–
Uzcátegui 2017 on continuity implying `T`-additivity, Macías on non-idempotence of `T` on products
of indecomposable continua, Aarts–Fokkink–Oversteegen on Knaster buckethandle fixed points,
Goodykoontz 1985 on harmonic-fan hyperspace retractions, Navy 1981 on para-Lindelöf spaces,
Just–Miller–Scheepers–Szeptycki 1996 on Hurewicz metric spaces, Boyles 1981 on bounded-orbit plane
maps, Fathi–Herman 1977 on minimal maps of odd spheres, and Fedorchuk / Burke–Davis on
collectionwise normal spaces with a `σ`-locally countable base), non-topological problems,
shape-theoretic / PL-manifold / smooth-dynamics problems, and duplicates of the existing catalogue
are excluded.

Every auxiliary helper predicate is declared as an `abbrev`, so every `def` in this module
corresponds one-to-one with a curated open problem of type `Prop`, with explicit standing
hypotheses, no unfinished proofs, and zero custom axioms.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.HoustonAndNadlerContinua

universe u v

/-! ### Local Auxiliary Predicates (`abbrev`) -/

/-- A subset `A ⊆ X` is an `F_σ` set (a countable union of closed subsets). -/
abbrev IsFSigma {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n : ℕ, IsClosed (F n)) ∧ A = ⋃ n : ℕ, F n

/-- The Borel `σ`-algebra on `X`: the smallest `σ`-algebra containing all closed sets. -/
abbrev BorelSets (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {S : Set X | ∀ 𝒮 : Set (Set X),
    (∀ F, IsClosed F → F ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
    (∀ A : ℕ → Set X, (∀ n, A n ∈ 𝒮) → (⋃ n, A n) ∈ 𝒮) → S ∈ 𝒮}

/-- Two subsets `A, B ⊆ X` are *mutually separated* if each is disjoint from the closure of the
other. -/
abbrev AreMutuallySeparated {X : Type u} [TopologicalSpace X] (A B : Set X) : Prop :=
  Disjoint (closure A) B ∧ Disjoint A (closure B)

/-- A space `X` is *connected between* subsets `A` and `B` if no separation of `X` separates `A`
from `B`. -/
abbrev IsConnectedBetween {X : Type u} [TopologicalSpace X] (A B : Set X) : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → Disjoint U V → U ∪ V = univ → A ⊆ U → B ⊆ V → False

/-- A space `X` is *connected im kleinen* at `p : X` if every open neighborhood of `p` contains a
connected subset having `p` in its interior. -/
abbrev IsConnectedImKleinenAt {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  ∀ U : Set X, IsOpen U → p ∈ U → ∃ C : Set X, IsConnected C ∧ p ∈ interior C ∧ C ⊆ U

/-- A metric continuum `X` is *tree-like* if every finite open cover is refined by a finite open
cover whose nerve is a tree. -/
abbrev IsTreeLikeContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧
    ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
      ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
        (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
        (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
        (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
          p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
          ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
        {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1

/-- A metric continuum `(X, d)` is *circle-like* if for every `ε > 0` it admits a continuous
surjection onto `Circle` whose point-inverses have diameter `< ε`. -/
abbrev IsCircleLikeContinuum (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ f : X → Circle, Continuous f ∧ Surjective f ∧
      ∀ y : Circle, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- A metric continuum `(X, d)` is *disk-like* if for every `ε > 0` it admits a continuous
surjection onto `[0, 1]²` whose point-inverses have diameter `< ε`. -/
abbrev IsDiskLikeContinuum (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ f : X → unitInterval × unitInterval, Continuous f ∧ Surjective f ∧
      ∀ y : unitInterval × unitInterval, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- The standard simple triod `T ⊆ ℝ × ℝ`. -/
abbrev simpleTriodSet : Set (ℝ × ℝ) :=
  {p | (0 ≤ p.1 ∧ p.1 ≤ 1 ∧ p.2 = 0) ∨
       (-1 ≤ p.1 ∧ p.1 ≤ 0 ∧ p.2 = 0) ∨
       (p.1 = 0 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1)}

/-- A metric continuum `(X, d)` is *simple-triod-like* if for every `ε > 0` it admits a continuous
surjection onto the simple triod whose fibers have diameter `< ε`. -/
abbrev IsSimpleTriodLike (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ f : X → ↥simpleTriodSet, Continuous f ∧ Surjective f ∧
      ∀ y : ↥simpleTriodSet, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- A metric continuum `(X, d)` is *almost chainable* (Burgess) if for every `ε > 0` there is an
open cover `D` of mesh `< ε` containing a chain `C` with an end link `L` such that no member of
`D \ C` meets any link of `C` other than `L`, and every point of `X` is within `< ε` of `⋃₀ C`. -/
abbrev IsAlmostChainable (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ (n : ℕ) (C : Fin n → Set X) (R : Set (Set X)), 0 < n ∧
      (∀ i, IsOpen (C i) ∧ (C i).Nonempty ∧ Metric.diam (C i) < ε) ∧
      (∀ U ∈ R, IsOpen U ∧ Metric.diam U < ε) ∧
      ((⋃ i, C i) ∪ ⋃₀ R = univ) ∧
      (∀ i j : Fin n, (C i ∩ C j).Nonempty ↔ (i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1)) ∧
      (∀ U ∈ R, ∀ i : Fin n, i.val + 1 < n → Disjoint U (C i)) ∧
      ∀ x : X, ∃ i : Fin n, ∃ y ∈ C i, dist x y < ε

/-- The unit 2-sphere `S² ⊆ ℝ³`. -/
abbrev twoSphereSet : Set (Fin 3 → ℝ) :=
  {p | (p 0) ^ 2 + (p 1) ^ 2 + (p 2) ^ 2 = 1}

/-- The closed unit 2-disk `D² ⊆ ℝ²`. -/
abbrev closedTwoDiskSet : Set (ℝ × ℝ) :=
  {p | p.1 ^ 2 + p.2 ^ 2 ≤ 1}

/-- The unit circle `S¹ ⊆ ℝ²` as the boundary of `D²`. -/
abbrev unitCirclePlaneSet : Set (ℝ × ℝ) :=
  {p | p.1 ^ 2 + p.2 ^ 2 = 1}

/-- The Hilbert cube `Q = [0, 1]^ℕ`. -/
abbrev HilbertCubeSpace : Type :=
  ℕ → unitInterval

/-- The topological *cone* over `X`, realized as the one-point compactification of `X × [0, 1)`. -/
abbrev ConeSpace (X : Type u) : Type u :=
  OnePoint (X × ↥(Set.Ico (0 : ℝ) 1))

/-- The Menger universal curve `μ¹ = M₁³ ⊆ [0, 1]³`. -/
abbrev mengerCurveSet : Set (Fin 3 → ℝ) :=
  {p | (∀ i, 0 ≤ p i ∧ p i ≤ 1) ∧
    ∀ k : ℕ, ∀ i j : Fin 3, i ≠ j →
      ¬ ((∃ m : ℕ, (3 * (m : ℝ) + 1) / (3 : ℝ) ^ (k + 1) < p i ∧
            p i < (3 * (m : ℝ) + 2) / (3 : ℝ) ^ (k + 1)) ∧
         (∃ m : ℕ, (3 * (m : ℝ) + 1) / (3 : ℝ) ^ (k + 1) < p j ∧
            p j < (3 * (m : ℝ) + 2) / (3 : ℝ) ^ (k + 1)))}

/-- A metric continuum `X` is a *pseudo-circle* (Bing) if it is planar, circle-like, hereditarily
indecomposable, and not chainable (unique up to homeomorphism by Fearnley–Rogers). -/
abbrev IsPseudoCircle (X : Type) [MetricSpace X] : Prop :=
  IsPlanarSpace X ∧ IsCircleLikeContinuum X ∧ IsHereditarilyIndecomposable X ∧
    ¬ IsChainableContinuum X

/-- A topological space `X` is a *curve* if it is a 1-dimensional metric continuum. -/
abbrev IsCurve (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ CoveringDimLe 1 X ∧ ¬ CoveringDimLe 0 X

/-- A continuum `X` is a *real curve* if it is a continuous bijective image of `ℝ`. -/
abbrev IsRealCurve (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∃ f : ℝ → X, Continuous f ∧ Bijective f

/-- A metric continuum `X` is a *regular curve* (in Menger's sense) if any two distinct points can
be separated by a finite set. -/
abbrev IsRegularCurve (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ x y : X, x ≠ y →
    ∃ (F U V : Set X), F.Finite ∧ IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      x ∈ U ∧ y ∈ V ∧ U ∪ V = Fᶜ

/-- A metric continuum `X` is a *regular curve of finite order* if every point has arbitrarily small
open neighborhoods with finite boundaries of uniformly bounded cardinality at that point. -/
abbrev IsRegularCurveFiniteOrder (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ x : X, ∃ n : ℕ, ∀ W : Set X, IsOpen W → x ∈ W →
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ W ∧ (frontier U).Finite ∧ (frontier U).ncard ≤ n

/-- A metric continuum `X` is a *rational curve* if any two distinct points can be separated by a
countable set. -/
abbrev IsRationalCurve (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ x y : X, x ≠ y →
    ∃ (C U V : Set X), C.Countable ∧ IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      x ∈ U ∧ y ∈ V ∧ U ∪ V = Cᶜ

/-- A metric continuum `X` is *completely regular* if every nondegenerate subcontinuum has nonempty
interior. -/
abbrev IsCompletelyRegularContinuum (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial →
    (interior K).Nonempty

/-- A metric continuum `X` is *finitely Suslinean* if for every `ε > 0` there is no infinite
pairwise disjoint family of subcontinua of diameter `> ε`. -/
abbrev IsFinitelySuslinean (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∀ K : ℕ → Set X, (∀ n, IsCompact (K n) ∧ IsConnected (K n) ∧ ε < Metric.diam (K n)) →
      ¬ Pairwise (fun m n => Disjoint (K m) (K n))

/-- A point `p` of a continuum `X` is a *local separating point* of `X` if there is an open
neighborhood `U ∋ p` and two points `x, y` in the component of `p` in `U` separated in `U \ {p}`.
-/
abbrev IsLocalSeparatingPoint {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  ∃ (U A B : Set X) (x y : X), IsOpen U ∧ p ∈ U ∧
    x ∈ connectedComponentIn U p ∧ y ∈ connectedComponentIn U p ∧
    AreMutuallySeparated A B ∧ A ∪ B = U \ {p} ∧ x ∈ A ∧ y ∈ B

/-- A point `x` of a continuum `X` is a *weak cut point* if there exist `p, q : X` such that every
subcontinuum containing `p` and `q` also contains `x`. -/
abbrev IsWeakCutPoint {X : Type u} [TopologicalSpace X] (x : X) : Prop :=
  ∃ p q : X, p ≠ x ∧ q ≠ x ∧
    ∀ K : Set X, IsCompact K → IsConnected K → p ∈ K → q ∈ K → x ∈ K

/-- A continuum `X` is *mutually aposyndetic* if every two distinct points lie in the interiors of
disjoint subcontinua. -/
abbrev IsMutuallyAposyndetic (X : Type u) [TopologicalSpace X] : Prop :=
  IsContinuum X ∧ ∀ x y : X, x ≠ y →
    ∃ H K : Set X, IsCompact H ∧ IsConnected H ∧ IsCompact K ∧ IsConnected K ∧
      Disjoint H K ∧ x ∈ interior H ∧ y ∈ interior K

/-- A continuum `X` is *strictly non-mutually aposyndetic* if every two subcontinua with nonempty
interior intersect. -/
abbrev IsStrictlyNonMutuallyAposyndetic (X : Type u) [TopologicalSpace X] : Prop :=
  IsContinuum X ∧ ∀ H K : Set X,
    IsCompact H → IsConnected H → (interior H).Nonempty →
    IsCompact K → IsConnected K → (interior K).Nonempty → (H ∩ K).Nonempty

/-- A continuum `X` is *semi-aposyndetic* if for any two distinct points, `X` is aposyndetic at
one of them with respect to the other. -/
abbrev IsSemiAposyndetic (X : Type u) [TopologicalSpace X] : Prop :=
  IsContinuum X ∧ ∀ x y : X, x ≠ y →
    (∃ K : Set X, IsCompact K ∧ IsConnected K ∧ y ∉ K ∧ x ∈ interior K) ∨
    (∃ K : Set X, IsCompact K ∧ IsConnected K ∧ x ∉ K ∧ y ∈ interior K)

/-- A continuum `X` is *semi-locally connected* at `p : X` if every open neighborhood `D ∋ p`
contains an open neighborhood `E ∋ p` whose complement `X \ E` has only finitely many components.
-/
abbrev IsSemiLocallyConnectedAt {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  ∀ D : Set X, IsOpen D → p ∈ D →
    ∃ E : Set X, IsOpen E ∧ p ∈ E ∧ E ⊆ D ∧
      {C : Set X | ∃ x ∈ Eᶜ, C = connectedComponentIn Eᶜ x}.Finite

/-- A continuum `X` is *totally non-semi-locally connected* if it fails to be semi-locally
connected at every point. -/
abbrev IsTotallyNonSemiLocallyConnected (X : Type u) [TopologicalSpace X] : Prop :=
  IsContinuum X ∧ ∀ p : X, ¬ IsSemiLocallyConnectedAt p

/-- A continuum `X` is *irreducible about* a subset `A ⊆ X` if no proper subcontinuum contains `A`.
-/
abbrev IsIrreducibleAbout {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  IsContinuum X ∧ ∀ K : Set X, IsCompact K → IsConnected K → A ⊆ K → K = univ

/-- A continuum `X` is *irreducible between* `p` and `q` if it is irreducible about `{p, q}`. -/
abbrev IsIrreducibleBetween {X : Type u} [TopologicalSpace X] (p q : X) : Prop :=
  IsIrreducibleAbout ({p, q} : Set X)

/-- A continuum `X` is *irreducible* if it is irreducible between some pair of its points. -/
abbrev IsIrreducibleContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ p q : X, IsIrreducibleBetween p q

/-- A continuum `X` is of *type lambda* between `p` and `q` (Kuratowski) if it is irreducible
between `p` and `q` and admits a monotone surjection onto `[0, 1]` whose fibers have empty interior.
-/
abbrev IsTypeLambdaIrreducibleBetween {X : Type u} [TopologicalSpace X] (p q : X) : Prop :=
  IsIrreducibleBetween p q ∧ ∃ φ : X → unitInterval,
    IsMonotoneMap φ ∧ φ p = 0 ∧ φ q = 1 ∧ ∀ t : unitInterval, interior (φ ⁻¹' {t}) = ∅

/-- A continuum `X` is *lambda-connected* if every two distinct points are joined by an irreducible
subcontinuum of type lambda. -/
abbrev IsLambdaConnected (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ p q : X, p ≠ q →
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ ∃ (hp : p ∈ K) (hq : q ∈ K),
      IsTypeLambdaIrreducibleBetween (⟨p, hp⟩ : ↥K) ⟨q, hq⟩

/-- A continuum `X` is *uniquely lambda-connected* if every two distinct points are joined by a
unique irreducible subcontinuum of type lambda. -/
abbrev IsUniquelyLambdaConnected (X : Type u) [TopologicalSpace X] : Prop :=
  IsLambdaConnected X ∧ ∀ p q : X, p ≠ q → ∀ K₁ K₂ : Set X,
    (IsCompact K₁ ∧ IsConnected K₁ ∧ ∃ (hp : p ∈ K₁) (hq : q ∈ K₁),
      IsTypeLambdaIrreducibleBetween (⟨p, hp⟩ : ↥K₁) ⟨q, hq⟩) →
    (IsCompact K₂ ∧ IsConnected K₂ ∧ ∃ (hp : p ∈ K₂) (hq : q ∈ K₂),
      IsTypeLambdaIrreducibleBetween (⟨p, hp⟩ : ↥K₂) ⟨q, hq⟩) → K₁ = K₂

/-- A continuum `X` is *`δ`-connected* if every two distinct points are joined by a hereditarily
decomposable irreducible subcontinuum. -/
abbrev IsDeltaConnected (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ p q : X, p ≠ q →
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ IsHereditarilyDecomposable ↥K ∧
      ∃ (hp : p ∈ K) (hq : q ∈ K), IsIrreducibleBetween (⟨p, hp⟩ : ↥K) ⟨q, hq⟩

/-- A continuum `X` is *uniquely `δ`-connected* if every two distinct points are joined by a unique
hereditarily decomposable irreducible subcontinuum. -/
abbrev IsUniquelyDeltaConnected (X : Type u) [TopologicalSpace X] : Prop :=
  IsDeltaConnected X ∧ ∀ p q : X, p ≠ q → ∀ K₁ K₂ : Set X,
    (IsCompact K₁ ∧ IsConnected K₁ ∧ IsHereditarilyDecomposable ↥K₁ ∧
      ∃ (hp : p ∈ K₁) (hq : q ∈ K₁), IsIrreducibleBetween (⟨p, hp⟩ : ↥K₁) ⟨q, hq⟩) →
    (IsCompact K₂ ∧ IsConnected K₂ ∧ IsHereditarilyDecomposable ↥K₂ ∧
      ∃ (hp : p ∈ K₂) (hq : q ∈ K₂), IsIrreducibleBetween (⟨p, hp⟩ : ↥K₂) ⟨q, hq⟩) → K₁ = K₂

/-- A space `X` is *`σ`-connected* if it is connected and not the union of countably many (at least
two) pairwise disjoint nonempty closed subsets. -/
abbrev IsSigmaConnected (X : Type u) [TopologicalSpace X] : Prop :=
  ConnectedSpace X ∧ ∀ F : ℕ → Set X,
    (∀ n, IsClosed (F n)) → Pairwise (fun m n => Disjoint (F m) (F n)) →
    (⋃ n, F n = univ) → ∃ n, F n = univ

/-- A space `X` is *hereditarily `σ`-connected* if every connected subset is `σ`-connected. -/
abbrev IsHereditarilySigmaConnected (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, IsConnected S → IsSigmaConnected ↥S

/-- A space `X` is a *semi-continuum* (continuumwise connected) if every two points lie in a common
subcontinuum of `X`. -/
abbrev IsSemiContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x y : X, ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ x ∈ K ∧ y ∈ K

/-- A space `X` is *hereditarily locally connected* if every connected subset (equivalently, for
continua, every subcontinuum) is locally connected. -/
abbrev IsHereditarilyLocallyConnected (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, IsConnected S → LocallyConnectedSpace ↥S

/-- A nondegenerate connected space `X` is *biconnected* if it is not the union of two disjoint
nondegenerate connected subsets. -/
abbrev IsBiconnected (X : Type u) [TopologicalSpace X] : Prop :=
  Nontrivial X ∧ ConnectedSpace X ∧
    ∀ A B : Set X, IsConnected A → IsConnected B → Disjoint A B → A ∪ B = univ →
      A.Subsingleton ∨ B.Subsingleton

/-- A point `p : X` is a *dispersion point* (explosion point) of `X` if `X` is connected and
`X \ {p}` is totally disconnected. -/
abbrev IsDispersionPoint {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  Nontrivial X ∧ ConnectedSpace X ∧ TotallyDisconnectedSpace ↥(({p} : Set X)ᶜ)

/-- A nondegenerate connected space `X` is *widely connected* if every nondegenerate connected
subset is dense in `X`. -/
abbrev IsWidelyConnected (X : Type u) [TopologicalSpace X] : Prop :=
  Nontrivial X ∧ ConnectedSpace X ∧
    ∀ C : Set X, IsConnected C → C.Nontrivial → Dense C

/-- A subset `C ⊆ X` is a *cyclic element* of a continuum `X` if it is a singleton cut/end point or
a maximal connected subset without cut points (nondegenerate true cyclic element). -/
abbrev IsTrueCyclicElement {X : Type u} [TopologicalSpace X] (C : Set X) : Prop :=
  IsConnected C ∧ C.Nontrivial ∧
    (∀ x ∈ C, IsConnected (C \ {x})) ∧
    ∀ D : Set X, IsConnected D → C ⊆ D → (∀ x ∈ D, IsConnected (D \ {x})) → D = C

/-- A *finite graph* is a metric continuum expressible as a finite union of embedded arcs meeting
pairwise at most at their endpoints. -/
abbrev IsFiniteGraph (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∃ (k : ℕ) (e : Fin k → unitInterval → X),
    (∀ i, IsEmbedding (e i)) ∧ (⋃ i, range (e i) = univ) ∧
    ∀ i j, i ≠ j → ∀ s t : unitInterval, e i s = e j t →
      (s = 0 ∨ s = 1) ∧ (t = 0 ∨ t = 1)

/-- A point `p` of a continuum `X` is an *arc endpoint* if it is never an interior point of an
embedded arc. -/
abbrev IsArcEndpoint {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  ∀ e : unitInterval → X, IsEmbedding e → ∀ t : unitInterval, e t = p → t = 0 ∨ t = 1

/-- A point `p` of a continuum `X` is a *ramification point* if it is the vertex of an embedded
simple triod. -/
abbrev IsRamificationPoint {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  ∃ e : Fin 3 → unitInterval → X,
    (∀ i, IsEmbedding (e i) ∧ e i 0 = p) ∧
    ∀ i j, i ≠ j → range (e i) ∩ range (e j) = {p}

/-- A *finite tree* is a dendrite with only finitely many endpoints. -/
abbrev IsFiniteTree (X : Type u) [TopologicalSpace X] : Prop :=
  DendriteSpace X ∧ {p : X | IsArcEndpoint p}.Finite

/-- A *fan* is a dendroid with at most one ramification point. -/
abbrev IsFan (X : Type u) [TopologicalSpace X] : Prop :=
  IsDendroid X ∧ {p : X | IsRamificationPoint p}.Subsingleton

/-- A *Lelek fan* is a smooth fan whose set of endpoints is dense (unique up to homeomorphism by
Bula–Oversteegen and Charatonik). -/
abbrev IsLelekFan (X : Type) [TopologicalSpace X] : Prop :=
  IsFan X ∧ Dense {p : X | IsArcEndpoint p} ∧
    ∃ v : X, ∀ (x : X) (s : ℕ → X), Tendsto s atTop (𝓝 x) →
      ∀ (A : Set X) (An : ℕ → Set X),
        (IsCompact A ∧ IsConnected A ∧ ∃ (hv : v ∈ A) (hx : x ∈ A),
          IsIrreducibleBetween (⟨v, hv⟩ : ↥A) ⟨x, hx⟩) →
        (∀ n, IsCompact (An n) ∧ IsConnected (An n) ∧ ∃ (hv : v ∈ An n) (hx : s n ∈ An n),
          IsIrreducibleBetween (⟨v, hv⟩ : ↥(An n)) ⟨s n, hx⟩) →
        ∀ U : Set X, IsOpen U → A ⊆ U → ∃ N : ℕ, ∀ n ≥ N, An n ⊆ U

/-- A *dendron* is a compact Hausdorff continuum in which any two distinct points are separated by
a third point. -/
abbrev IsDendron (X : Type u) [TopologicalSpace X] : Prop :=
  IsContinuum X ∧ ∀ x y : X, x ≠ y →
    ∃ (z : X) (U V : Set X), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      x ∈ U ∧ y ∈ V ∧ U ∪ V = ({z} : Set X)ᶜ

/-- A metric continuum `X` is *uniquely arcwise connected* if it is arcwise connected and any two
arcs sharing endpoints coincide. -/
abbrev IsUniquelyArcwiseConnected (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ArcConnectedSpace X ∧
    ∀ x y : X, x ≠ y → ∀ A B : Set X,
      (∃ e : unitInterval ≃ₜ ↥A, (e 0).val = x ∧ (e 1).val = y) →
      (∃ e : unitInterval ≃ₜ ↥B, (e 0).val = x ∧ (e 1).val = y) → A = B

/-- A path-connected continuum `X` is *pathwise indecomposable* (Bellamy) if it is not the union of
two proper path-connected subcontinua. -/
abbrev IsPathwiseIndecomposable (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ PathConnectedSpace X ∧
    ∀ A B : Set X,
      IsCompact A → IsConnected A → PathConnectedSpace ↥A → A ≠ univ →
      IsCompact B → IsConnected B → PathConnectedSpace ↥B → B ≠ univ →
      A ∪ B ≠ univ

/-- A topological space `X` is *contractible* if the identity is homotopic to a constant map. -/
abbrev IsContractible (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (x₀ : X) (H : X × unitInterval → X), Continuous H ∧
    (∀ x, H (x, 0) = x) ∧ ∀ x, H (x, 1) = x₀

/-- A topological space `X` is *`g`-contractible* (Bellamy) if it admits a continuous surjection
`f : X → X` that is homotopic to a constant map. -/
abbrev IsGContractible (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (f : X → X) (x₀ : X) (H : X × unitInterval → X),
    Continuous f ∧ Surjective f ∧ Continuous H ∧
    (∀ x, H (x, 0) = f x) ∧ ∀ x, H (x, 1) = x₀

/-- A space `X` is *pseudo-contractible* (Kuperberg) if there exist a continuum `C`, points
`a, b ∈ C`, a point `x₀ ∈ X`, and a continuous `F : X × C → X` with `F(x, a) = x` and
`F(x, b) = x₀`. -/
abbrev IsPseudoContractible (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (C : Type) (_ : TopologicalSpace C) (a b : C) (x₀ : X) (F : X × C → X),
    IsMetricContinuum C ∧ Continuous F ∧ (∀ x, F (x, a) = x) ∧ ∀ x, F (x, b) = x₀

/-- A space `X` is *pseudo-deformable to a proper subset* if there exist a continuum `C`, points
`a, b ∈ C`, and continuous `F : X × C → X` with `F(x, a) = x` and `range (F · b) ≠ univ`. -/
abbrev IsPseudoDeformableToProper (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (C : Type) (_ : TopologicalSpace C) (a b : C) (F : X × C → X),
    IsMetricContinuum C ∧ Continuous F ∧ (∀ x, F (x, a) = x) ∧
    ∃ y : X, ∀ x : X, F (x, b) ≠ y

/-- A point `a : X` is *unstable* for `f : X → Y` (metric spaces) if for every `ε > 0` there is a
continuous `g : X → Y` within `ε` of `f` missing `f a`. -/
abbrev IsUnstableMapAt {X Y : Type} [TopologicalSpace X] [MetricSpace Y]
    (f : X → Y) (a : X) : Prop :=
  Continuous f ∧ ∀ ε : ℝ, 0 < ε →
    ∃ g : X → Y, Continuous g ∧ (∀ x : X, dist (f x) (g x) < ε) ∧ f a ∉ range g

/-- A point `a : X` is *homotopically unstable* for `f : X → Y` if for every `ε > 0` there is an
`ε`-homotopy from `f` whose time-1 map misses `f a`. -/
abbrev IsHomotopicallyUnstableAt {X Y : Type} [TopologicalSpace X] [MetricSpace Y]
    (f : X → Y) (a : X) : Prop :=
  Continuous f ∧ ∀ ε : ℝ, 0 < ε →
    ∃ H : X × unitInterval → Y, Continuous H ∧
      (∀ x, H (x, 0) = f x) ∧ (∀ x t, dist (f x) (H (x, t)) < ε) ∧
      ∀ x, H (x, 1) ≠ f a

/-- A continuous map `f : X → Y` is *strongly homotopically stable at `a`* if every homotopy
starting at `f` keeps `a` fixed at `f a` for all `t ∈ [0, 1]`. -/
abbrev IsStronglyHomotopicallyStableAt {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (a : X) : Prop :=
  Continuous f ∧ ∀ H : X × unitInterval → Y, Continuous H →
    (∀ x, H (x, 0) = f x) → ∀ t : unitInterval, H (a, t) = f a

/-- A point `y : X` is *pseudo-unstable* in `X` (Kuperberg) if there exist a continuum `C`, `a ∈ C`,
and continuous `F : X × C → X` with `F(x, a) = x` and `F(x, c) ≠ y` for all `c ≠ a`. -/
abbrev IsPseudoUnstablePoint {X : Type} [TopologicalSpace X] (y : X) : Prop :=
  ∃ (C : Type) (_ : TopologicalSpace C) (a : C) (F : X × C → X),
    IsMetricContinuum C ∧ Continuous F ∧ (∀ x, F (x, a) = x) ∧
    ∀ (x : X) (c : C), c ≠ a → F (x, c) ≠ y

/-- A path family is uniform if one subdivision length works for every member at each scale. -/
abbrev IsUniformPathFamily {X : Type} [MetricSpace X] (P : Set (C(unitInterval, X))) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ p ∈ P,
    ∃ t : Fin (n + 1) → unitInterval,
      t ⟨0, Nat.zero_lt_succ n⟩ = 0 ∧ t ⟨n, Nat.lt_succ_self n⟩ = 1 ∧ StrictMono t ∧
      ∀ i : Fin n, ∀ s₁ s₂ : unitInterval,
        t i.castSucc ≤ s₁ → s₁ ≤ t i.succ → t i.castSucc ≤ s₂ → s₂ ≤ t i.succ →
        dist (p s₁) (p s₂) < ε

/-- For each pair of endpoints, there is a uniform family of paths between them whose images
cover the space (Kuperberg). -/
abbrev IsUniformlyPathwiseConnected (X : Type) [MetricSpace X] : Prop :=
  ∀ x y : X, ∃ P : Set (C(unitInterval, X)), IsUniformPathFamily P ∧
    (∀ p ∈ P, p 0 = x ∧ p 1 = y) ∧
    ∀ z : X, ∃ p ∈ P, z ∈ range p

/-- For each pair of distinct endpoints, there is a uniform family of arcs between them whose
images cover every arc between those endpoints (Kuperberg). -/
abbrev IsUniformlyArcwiseConnected (X : Type) [MetricSpace X] : Prop :=
  ∀ x y : X, x ≠ y → ∃ P : Set (C(unitInterval, X)), IsUniformPathFamily P ∧
    (∀ p ∈ P, IsEmbedding (p : unitInterval → X) ∧ p 0 = x ∧ p 1 = y) ∧
    ∀ q : C(unitInterval, X), IsEmbedding (q : unitInterval → X) → q 0 = x → q 1 = y →
      ∀ z ∈ range q, ∃ p ∈ P, z ∈ range p

/-- Witness form of span `σ(X) ≥ ε` for a connected metric space `X`. -/
abbrev HasSpanGe (X : Type) [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ Z : Set (X × X), IsConnected Z ∧ Z.Nonempty ∧
    Prod.fst '' Z = Prod.snd '' Z ∧ ∀ p ∈ Z, ε ≤ dist p.1 p.2

/-- Witness form of surjective span `σ*(X) ≥ ε` for a connected metric space `X`. -/
abbrev HasSurjSpanGe (X : Type) [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ Z : Set (X × X), IsConnected Z ∧ Z.Nonempty ∧
    Prod.fst '' Z = univ ∧ Prod.snd '' Z = univ ∧ ∀ p ∈ Z, ε ≤ dist p.1 p.2

/-- Witness form of semi-span `σ₀(X) ≥ ε` for a connected metric space `X`. -/
abbrev HasSemiSpanGe (X : Type) [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ Z : Set (X × X), IsConnected Z ∧ Z.Nonempty ∧
    Prod.fst '' Z ⊆ Prod.snd '' Z ∧ ∀ p ∈ Z, ε ≤ dist p.1 p.2

/-- Witness form of surjective semi-span `σ₀*(X) ≥ ε` for a connected metric space `X`. -/
abbrev HasSurjSemiSpanGe (X : Type) [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ Z : Set (X × X), IsConnected Z ∧ Z.Nonempty ∧
    Prod.snd '' Z = univ ∧ ∀ p ∈ Z, ε ≤ dist p.1 p.2

/-- Witness form of symmetric span `s(X) ≥ ε` for a metric continuum `X`. -/
abbrev HasSymSpanGe (X : Type) [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ Z : Set (X × X), IsCompact Z ∧ IsConnected Z ∧ Z.Nonempty ∧
    (∀ p : X × X, p ∈ Z ↔ (p.2, p.1) ∈ Z) ∧ ∀ p ∈ Z, ε ≤ dist p.1 p.2

/-- Span zero (`σ(X) = 0`) for a metric space `X`. -/
abbrev HasSpanZero (X : Type) [MetricSpace X] : Prop :=
  ∀ ε : ℝ, 0 < ε → ¬ HasSpanGe X ε

/-- Surjective span zero (`σ*(X) = 0`) for a metric space `X`. -/
abbrev HasSurjSpanZero (X : Type) [MetricSpace X] : Prop :=
  ∀ ε : ℝ, 0 < ε → ¬ HasSurjSpanGe X ε

/-- Surjective semi-span zero (`σ₀*(X) = 0`) for a metric space `X`. -/
abbrev HasSurjSemiSpanZero (X : Type) [MetricSpace X] : Prop :=
  ∀ ε : ℝ, 0 < ε → ¬ HasSurjSemiSpanGe X ε

/-- Witness form of Lelek's width `w(X) ≥ a` for a compact metric space `X`: for every `ε > 0`,
there is a finite cover `𝒰` by nonempty open sets of mesh `< ε` such that for every chain
subcollection `𝒞 ⊆ 𝒰`, some `A ∈ 𝒰` stays at distance `≥ a` from `⋃₀ 𝒞`. -/
abbrev HasWidthGe (X : Type) [MetricSpace X] (a : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ (k : ℕ) (U : Fin k → Set X),
      (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧ Metric.diam (U i) < ε) ∧ (⋃ i, U i = univ) ∧
      ∀ (m : ℕ) (c : Fin m → Fin k),
        (∀ r s : Fin m, (U (c r) ∩ U (c s)).Nonempty ↔
          (r.val ≤ s.val + 1 ∧ s.val ≤ r.val + 1)) →
        ∃ i : Fin k, ∀ x ∈ U i, ∀ r : Fin m, ∀ y ∈ U (c r), a ≤ dist x y

/-- An *MO-mapping* between compact metric spaces is a composition `g ∘ h` with `h` open surjective
and `g` monotone surjective. -/
abbrev IsMoMap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z) (h : X → Z) (g : Z → Y),
    CompactSpace Z ∧ MetrizableSpace Z ∧
    Continuous h ∧ IsOpenMap h ∧ Surjective h ∧ IsMonotoneMap g ∧ f = g ∘ h

/-- A continuous surjection `f : X → Y` is *pseudo-confluent* if every irreducible subcontinuum of
`Y` is the image of some subcontinuum of `X`. -/
abbrev IsPseudoConfluentMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ Q : Set Y, IsCompact Q → IsConnected Q → IsIrreducibleContinuum ↥Q →
      ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ f '' K = Q

/-- A continuous map `f : X → Y` is a *local homeomorphism* if every point of `X` has an open
neighborhood mapped homeomorphically onto an open subset of `Y`. -/
abbrev IsLocalHomeo {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsOpen (f '' U) ∧
    ∃ h : ↥U ≃ₜ ↥(f '' U), ∀ u : ↥U, (h u).val = f u.val

/-- A continuous surjection `f : X → Y` between compact metric spaces is *monotonely refinable*
(Grace) if for every `ε > 0` there is a monotone `ε`-map `g : X → Y` within `ε` of `f`. -/
abbrev IsMonotonelyRefinable {X Y : Type} [MetricSpace X] [MetricSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧ ∀ ε : ℝ, 0 < ε →
    ∃ g : X → Y, IsMonotoneMap g ∧
      (∀ x : X, dist (g x) (f x) < ε) ∧
      ∀ y : Y, ∀ x₁ x₂ : X, g x₁ = y → g x₂ = y → dist x₁ x₂ < ε

/-- A continuous surjection `f : X → Y` is a *covering map* with discrete fibers. -/
abbrev IsCoveringMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ y : Y, ∃ (U : Set Y) (F : Type u) (_ : TopologicalSpace F),
      IsOpen U ∧ y ∈ U ∧ DiscreteTopology F ∧
      ∃ h : ↥(f ⁻¹' U) ≃ₜ ↥U × F, ∀ x : ↥(f ⁻¹' U), (h x).1.val = f x.val

/-- A `k`-fold covering map `f : X → Y` (`k : ℕ`). -/
abbrev IsKFoldCoveringMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (k : ℕ) (f : X → Y) : Prop :=
  IsCoveringMap f ∧ ∀ y : Y, (f ⁻¹' {y}).Finite ∧ (f ⁻¹' {y}).ncard = k

/-- A function `f : X → Y` is *exactly `k`-to-1* if every fiber has cardinality `k`. -/
abbrev IsExactlyKToOne {X : Type u} {Y : Type v} (k : ℕ) (f : X → Y) : Prop :=
  ∀ y : Y, (f ⁻¹' {y}).Finite ∧ (f ⁻¹' {y}).ncard = k

/-- A continuous surjection `f : X → Y` between continua is *`k`-crisp* (Heath) if the preimage of
every proper subcontinuum of `Y` consists of `k` pairwise disjoint subcontinua each mapped
homeomorphically onto it. -/
abbrev IsKCrispMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (k : ℕ) (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ C : Set Y, IsCompact C → IsConnected C → C.Nonempty → C ≠ univ →
      ∃ K : Fin k → Set X,
        Pairwise (fun i j => Disjoint (K i) (K j)) ∧
        (f ⁻¹' C = ⋃ i, K i) ∧
        ∀ i : Fin k, IsCompact (K i) ∧ IsConnected (K i) ∧
          ∃ h : ↥(K i) ≃ₜ ↥C, ∀ x : ↥(K i), (h x).val = f x.val

/-- A continuous surjection `π : X → Y` represents a *continuous decomposition* (open, closed,
compact fibers, Hausdorff quotient). -/
abbrev IsContinuousDecomposition {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (π : X → Y) : Prop :=
  T2Space Y ∧ Continuous π ∧ IsOpenMap π ∧ IsClosedMap π ∧ Surjective π ∧
    ∀ y : Y, IsCompact (π ⁻¹' {y})

/-- Jones's set function `T(A)` on a continuum `X`. -/
abbrev JonesT {X : Type u} [TopologicalSpace X] (A : Set X) : Set X :=
  {x : X | ∀ K : Set X, IsCompact K → IsConnected K → x ∈ interior K → (K ∩ A).Nonempty}

/-- Jones's set function `T` is *continuous* on a continuum `X` if `A ↦ T(A)` is a continuous
self-map of the Vietoris hyperspace `2^X`. -/
abbrev IsJonesTContinuous (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ τ : VietorisHyperspace X → VietorisHyperspace X,
    Continuous τ ∧ ∀ A : VietorisHyperspace X, (τ A).val = JonesT A.val

/-- A continuous map `f : X → Circle` is *essential* if it is not null-homotopic. -/
abbrev IsEssentialCircleMap {X : Type u} [TopologicalSpace X] (f : X → Circle) : Prop :=
  Continuous f ∧ ¬ ∃ (c : Circle) (H : X × unitInterval → Circle),
    Continuous H ∧ (∀ x, H (x, 0) = f x) ∧ ∀ x, H (x, 1) = c

/-- A continuous map `μ : C(X) → ℝ` is a *Whitney map* on subcontinua. -/
abbrev IsWhitneyMap {X : Type u} [TopologicalSpace X]
    (μ : SubcontinuumHyperspace X → ℝ) : Prop :=
  Continuous μ ∧
  (∀ x : X, ∀ K : SubcontinuumHyperspace X, K.val.val = {x} → μ K = 0) ∧
  ∀ A B : SubcontinuumHyperspace X, A.val.val ⊂ B.val.val → μ A < μ B

/-- A space `X` is *invertible* (Doyle–Hocking) if for every nonempty open `U ⊆ X` there is a
homeomorphism `h : X ≃ₜ X` carrying `X \ U` into `U`. -/
abbrev IsInvertibleSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty → ∃ h : X ≃ₜ X, h '' Uᶜ ⊆ U

/-- A topological space `X` has the *complete invariance property (CIP)* if every nonempty closed
subset is the fixed-point set of a continuous self-map. -/
abbrev HasCompleteInvarianceProperty (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, IsClosed A → A.Nonempty → ∃ f : X → X, Continuous f ∧ {x : X | f x = x} = A

/-- A topological space `X` has *CIPH* (CIP for homeomorphisms) if every nonempty closed subset is
the fixed-point set of a self-homeomorphism. -/
abbrev HasCiph (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, IsClosed A → A.Nonempty → ∃ h : X ≃ₜ X, {x : X | h x = x} = A

/-- A compact metrizable space `X` is a *compact ANR* if whenever it embeds in a compact metrizable
space `Y`, some open neighborhood of its image retracts onto it. -/
abbrev IsCompactMetrizableAnr (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ MetrizableSpace X ∧ Nonempty X ∧
    ∀ (Y : Type) [TopologicalSpace Y] (e : X → Y),
      CompactSpace Y → MetrizableSpace Y → IsEmbedding e →
      ∃ (U : Set Y) (r : ↥U → X), IsOpen U ∧ ∃ hU : range e ⊆ U, Continuous r ∧
        ∀ x : X, r ⟨e x, hU ⟨x, rfl⟩⟩ = x

/-- A space `X` is *totally paracompact* if every topological basis contains a locally finite
subcover. -/
abbrev IsTotallyParacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ B : Set (Set X), IsTopologicalBasis B →
    ∃ C ⊆ B, LocallyFinite (fun U : ↥C => U.val) ∧ ⋃₀ C = univ

/-- A space `(X, τ₁)` is *regularly submetrizable* (Cook) if there is a coarser metrizable
topology `τ₂` on `X` such that every `τ₁`-open neighborhood of `p` contains a `τ₁`-open
neighborhood of `p` whose `τ₂`-closure lies inside the original neighborhood. -/
abbrev IsRegularlySubmetrizable (X : Type u) [t₁ : TopologicalSpace X] : Prop :=
  ∃ t₂ : TopologicalSpace X, t₁ ≤ t₂ ∧ @MetrizableSpace X t₂ ∧
    ∀ (p : X) (O : Set X), t₁.IsOpen O → p ∈ O →
      ∃ D : Set X, t₁.IsOpen D ∧ p ∈ D ∧ @closure X t₂ D ⊆ O

/-- A space `X` has a *`σ`-locally countable base*. -/
abbrev HasSigmaLocallyCountableBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X),
    (∀ n, IsLocallyCountable (fun U : ↥(B n) => U.val)) ∧ IsTopologicalBasis (⋃ n, B n)

/-- A space `X` is *`sL`-collectionwise Hausdorff* (Fleissner–Reed) if every discrete family of
closed Lindelöf sets can be separated by pairwise disjoint open sets. -/
abbrev IsSlCollectionwiseHausdorff (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type u) (F : ι → Set X),
    (∀ i, IsClosed (F i) ∧ LindelofSpace ↥(F i)) → IsDiscreteFamily F →
    ∃ U : ι → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
      Pairwise (fun i j => Disjoint (U i) (U j))

/-- A space `X` has a *base of countable order (BCO)* (Arhangel'skii) if there is a basis `B` such
that every strictly decreasing sequence `B₀ ⊃ B₁ ⊃ ...` in `B` containing a point `x` forms a
local base at `x`. -/
abbrev HasBaseOfCountableOrder (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ (x : X) (U : ℕ → Set X), (∀ n, U n ∈ B ∧ x ∈ U n ∧ U (n + 1) ⊂ U n) →
      ∀ W : Set X, IsOpen W → x ∈ W → ∃ n : ℕ, U n ⊆ W

/-- A space `X` satisfies *condition `(R₂)`* (Oversteegen–Tymchatyn) if it has a basis of closed
sets `B` (every `p ∈ V` open has `U ∈ B` with `p ∈ interior U` and `U ⊆ V`) such that no two
disjoint members of `B` are connected in `X`. -/
abbrev SatisfiesConditionR2 (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), (∀ U ∈ B, IsClosed U) ∧
    (∀ (p : X) (V : Set X), IsOpen V → p ∈ V → ∃ U ∈ B, p ∈ interior U ∧ U ⊆ V) ∧
    ∀ U ∈ B, ∀ W ∈ B, Disjoint U W → ¬ IsConnectedBetween U W

/-- A collection `𝒞` of subsets of `X` is a *null family* if for every open cover `𝒰` of `X`,
only finitely many members of `𝒞` fail to lie inside a member of `𝒰`. -/
abbrev IsNullFamily {X : Type u} [TopologicalSpace X] (C : Set (Set X)) : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    {A ∈ C | ∀ U ∈ 𝒰, ¬ A ⊆ U}.Finite

/-- A space `X` is *hereditarily strongly infinite-dimensional* (Lelek) if every nonempty subspace
is either zero-dimensional (`SmallInductiveDimLe 0`) or strongly infinite-dimensional. -/
abbrev IsHereditarilyStronglyInfDim (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, S.Nonempty → SmallInductiveDimLe 0 ↥S ∨ ¬ IsWeaklyInfiniteDimensional ↥S

/-- A topological space `X` is an *`n`-manifold* (connected Hausdorff locally homeomorphic to
`ℝ^n`). -/
abbrev IsTopologicalNManifold (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ConnectedSpace X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (↥U ≃ₜ (Fin n → ℝ))

/-- A *closed surface* is a compact connected 2-manifold without boundary. -/
abbrev IsClosedSurface (M : Type) [TopologicalSpace M] : Prop :=
  CompactSpace M ∧ IsTopologicalNManifold 2 M

/-- A separable metrizable space `X` is a *matchbox manifold* (Aarts–Oversteegen) if every point
has an open neighborhood homeomorphic to `S × ℝ` for some zero-dimensional space `S`. -/
abbrev IsMatchboxManifold (X : Type) [TopologicalSpace X] : Prop :=
  SeparableSpace X ∧ MetrizableSpace X ∧
    ∀ x : X, ∃ (U : Set X) (S : Type) (_ : TopologicalSpace S),
      IsOpen U ∧ x ∈ U ∧ SmallInductiveDimLe 0 S ∧ Nonempty (↥U ≃ₜ S × ℝ)

/-- A continuous function `f : [0, 1] → Y` is *finitely linear* (Lelek) if there is `m : ℕ` such
that for every `ε > 0`, `[0, 1]` decomposes into finitely many closed subintervals of length `< ε`
whose images each meet at most `m` of the images. -/
abbrev IsFinitelyLinear {Y : Type} [TopologicalSpace Y] (f : unitInterval → Y) : Prop :=
  Continuous f ∧ ∃ m : ℕ, 0 < m ∧ ∀ ε : ℝ, 0 < ε →
    ∃ (k : ℕ) (a b : Fin k → unitInterval),
      (∀ i, a i ≤ b i ∧ (b i : ℝ) - (a i : ℝ) < ε) ∧
      (⋃ i : Fin k, Set.Icc (a i) (b i) = univ) ∧
      ∀ i : Fin k,
        {j : Fin k | (f '' Set.Icc (a i) (b i) ∩ f '' Set.Icc (a j) (b j)).Nonempty}.ncard ≤ m

/-- A continuum `M` is *continuously ray extendable* (Proctor) if every continuous surjection
`f : X → M` from a continuum and every metric compactification `Y` of `[0, ∞)` with remainder `M`
lifts to a metric compactification `Z` of `[0, ∞)` with remainder `X` extending `f`. -/
abbrev IsContinuouslyRayExtendable (M : Type) [TopologicalSpace M] : Prop :=
  IsMetricContinuum M ∧
    ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
      (f : X → M) (eM : M → Y) (rY : ↥(Set.Ici (0 : ℝ)) → Y),
      IsMetricContinuum X → Continuous f → Surjective f →
      IsMetricContinuum Y → IsEmbedding eM → IsEmbedding rY →
      Dense (range rY) → Disjoint (range rY) (range eM) → range rY ∪ range eM = univ →
      ∃ (Z : Type) (_ : TopologicalSpace Z) (eX : X → Z) (rZ : ↥(Set.Ici (0 : ℝ)) → Z)
        (F : Z → Y),
        IsMetricContinuum Z ∧ IsEmbedding eX ∧ IsEmbedding rZ ∧
        Dense (range rZ) ∧ Disjoint (range rZ) (range eX) ∧ range rZ ∪ range eX = univ ∧
        Continuous F ∧ Surjective F ∧ ∀ x : X, F (eX x) = eM (f x)

/-- The *composant* of a point `x` in a continuum `X`: union of all proper subcontinua containing
`x`. -/
abbrev ComposantOf {X : Type u} [TopologicalSpace X] (x : X) : Set X :=
  {y : X | ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K ≠ univ ∧ x ∈ K ∧ y ∈ K}

/-- A *finite `n`-dimensional polyhedron* is a compact subset of some `ℝ^m` obtained as a finite
union of convex hulls of affinely independent sets of at most `n + 1` points whose pairwise
intersections are common sub-simplices, with covering dimension `n`. -/
abbrev IsFiniteNPolyhedron (n : ℕ) (P : Type) [TopologicalSpace P] : Prop :=
  CompactSpace P ∧ MetrizableSpace P ∧ CoveringDimLe n P ∧
    (0 < n → ¬ CoveringDimLe (n - 1) P) ∧
    ∃ (m k : ℕ) (v : Fin k → Fin (n + 1) → (Fin m → ℝ)) (S : Set (Fin m → ℝ)),
      Nonempty (P ≃ₜ ↥S) ∧
      S = ⋃ i : Fin k, {x : Fin m → ℝ | ∃ w : Fin (n + 1) → ℝ,
        (∀ r, 0 ≤ w r) ∧ (Finset.univ.sum w = 1) ∧
        ∀ c : Fin m, x c = Finset.univ.sum (fun r => w r * v i r c)}

/-- A continuum `X` is *continuum-wise expansive* under a homeomorphism `h : X ≃ₜ X` (Kato) if there
is `c > 0` such that every nondegenerate subcontinuum achieves diameter `≥ c` under some integer
iterate of `h`. -/
abbrev IsContinuumWiseExpansive {X : Type} [MetricSpace X] (h : X ≃ₜ X) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ A : Set X, IsCompact A → IsConnected A → A.Nontrivial →
    ∃ n : ℕ, c ≤ Metric.diam ((h : X → X)^[n] '' A) ∨
      c ≤ Metric.diam ((h.symm : X → X)^[n] '' A)

/-- The lower-set closure `T₀` topology on a partially ordered set `(X, ≤)`, whose open sets are
upward-closed subsets and whose continuous self-maps are order-preserving maps. -/
abbrev posetUpperSetTopology (X : Type u) [PartialOrder X] : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∀ y : X, x ≤ y → y ∈ U
  isOpen_univ := fun _ _ _ _ => trivial
  isOpen_inter _ _ hU hV x hx y hxy := ⟨hU x hx.1 y hxy, hV x hx.2 y hxy⟩
  isOpen_sUnion _ hS x hx y hxy := let ⟨U, hU, hxU⟩ := hx; ⟨U, hU, hS U hU x hxU y hxy⟩

/-- A nonempty closed subset `M ⊆ X` is a *minimal set* for a homeomorphism `h : X ≃ₜ X` if it is
`h`-invariant and contains no proper nonempty closed `h`-invariant subset. -/
abbrev IsMinimalSetForHomeo {X : Type u} [TopologicalSpace X] (h : X ≃ₜ X) (M : Set X) : Prop :=
  IsClosed M ∧ M.Nonempty ∧ h '' M = M ∧
    ∀ K : Set X, IsClosed K → K.Nonempty → K ⊆ M → h '' K = K → K = M

/-! ## Section 1: Curves, Local Connectedness, Homotopy Stability, and Arcs (Houston P2–P59) -/

/-- Tymchatyn's Problem 2 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 2, p.
367; Type A (ZFC)]. If a metric continuum `X` has no infinite pairwise disjoint family of connected
subsets of diameter `> ε` and every monotone Hausdorff image of `X` embeds into a continuum that is
a countable union of arcs, must every connected subset of `X` be path-connected? -/
def TymchatynFinitelyDisjointConnectedSetsPathConnected : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X →
    (∀ ε : ℝ, 0 < ε → ∀ C : ℕ → Set X,
      (∀ n, IsConnected (C n) ∧ ε < Metric.diam (C n)) →
      ¬ Pairwise (fun m n => Disjoint (C m) (C n))) →
    (∀ (Y : Type) [TopologicalSpace Y] (f : X → Y),
      T2Space Y → IsMonotoneMap f →
      ∃ (Z : Type) (_ : TopologicalSpace Z) (e : Y → Z) (A : ℕ → Set Z),
        IsMetricContinuum Z ∧ IsEmbedding e ∧
        (∀ n, Nonempty (↥(A n) ≃ₜ unitInterval)) ∧ ⋃ n, A n = univ) →
    ∀ S : Set X, IsConnected S → PathConnectedSpace ↥S

/-- Lelek's Problem 9 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 9,
p. 369; Type A (ZFC)]. Does there exist a real curve that maps continuously onto every weakly
chainable real curve? -/
def LelekRealCurveMappingOntoWeaklyChainableRealCurves : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsRealCurve X ∧
    ∀ (Y : Type) [TopologicalSpace Y],
      IsRealCurve Y → IsWeaklyChainableContinuum Y →
      ∃ f : X → Y, Continuous f ∧ Surjective f

/-- Lelek's Problem 9 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 9,
p. 369; Type A (ZFC)]. Does there exist a rational curve that maps continuously onto every weakly
chainable real curve? -/
def LelekRationalCurveMappingOntoWeaklyChainableRealCurves : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsRationalCurve X ∧
    ∀ (Y : Type) [TopologicalSpace Y],
      IsRealCurve Y → IsWeaklyChainableContinuum Y →
      ∃ f : X → Y, Continuous f ∧ Surjective f

/-- Curtis's Problem 14 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 14, p.
369; Type A (ZFC)]. Is every regular `T₁` Lindelöf totally paracompact space a Menger space? -/
def CurtisLindelofTotallyParacompactIsMenger : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X → IsTotallyParacompact X →
    IsMengerSpace X

/-- Cook's Problem 17 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 17, p. 370;
Type A (ZFC)]. Does there exist a metric continuum `X` whose identity map is strongly homotopically
stable at every point, yet admitting an open continuous surjection from a metric continuum onto `X`
that fails to be strongly homotopically stable at some point? -/
def CookStronglyHomotopicallyStableOpenMap : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMetricContinuum X ∧
    (∀ x : X, IsStronglyHomotopicallyStableAt (id : X → X) x) ∧
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X),
      IsMetricContinuum Y ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
      ∃ y : Y, ¬ IsStronglyHomotopicallyStableAt f y

/-- Cook's Problem 19 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 19, p. 371;
Type A (ZFC)]. Does every strictly non-mutually aposyndetic metric continuum with no weak cut point
contain uncountably many pairwise disjoint triods? -/
def CookStrictlyNonMutuallyAposyndeticUncountableTriods : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsStrictlyNonMutuallyAposyndetic X →
    (∀ x : X, ¬ IsWeakCutPoint x) →
    ∃ (ι : Type) (T : ι → Set X), ¬ Countable ι ∧
      Pairwise (fun i j => Disjoint (T i) (T j)) ∧ ∀ i : ι, IsTriod ↥(T i)

/-- Lelek's Problem 20 (Hilbert cube part) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 20, p. 371; Type A (ZFC)]. Does every open continuous surjection `f : X → Y` between metric
continua extend to an open continuous map from the Hilbert cube `Q` into a metric continuum `Y*`
carrying `Q \ X` disjointly from `Y`? -/
def LelekOpenMapExtensionToHilbertCube : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsMetricContinuum X → IsMetricContinuum Y → Continuous f → IsOpenMap f → Surjective f →
    ∃ (eX : X → HilbertCubeSpace) (Z : Type) (_ : TopologicalSpace Z) (eY : Y → Z)
      (F : HilbertCubeSpace → Z),
      IsMetricContinuum Z ∧ IsEmbedding eX ∧ IsEmbedding eY ∧
      Continuous F ∧ IsOpenMap F ∧ (∀ x : X, F (eX x) = eY (f x)) ∧
      Disjoint (F '' range eX) (F '' (range eX)ᶜ)

/-- Grace's Problem 22 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 22, p. 371;
Type A (ZFC)]. Does every totally non-semi-locally connected metric continuum contain a dense `G_δ`
subset of weak cut points? -/
def GraceTotallyNonSemiLocallyConnectedDenseGDeltaWeakCutPoints : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsTotallyNonSemiLocallyConnected X →
    ∃ G : Set X, IsGδ G ∧ Dense G ∧ ∀ x ∈ G, IsWeakCutPoint x

/-- Grace's Problem 23 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 23, p. 372;
Type A (ZFC)]. Does every totally non-semi-locally connected compact Hausdorff continuum contain a
weak cut point? -/
def GraceTotallyNonSemiLocallyConnectedHausdorffWeakCutPoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsTotallyNonSemiLocallyConnected X → ∃ x : X, IsWeakCutPoint x

/-- Lelek's Problem 25 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 25, p. 372;
Type A (ZFC)]. If `X` is a tree-like metric continuum with width `w(X) > 0`, `Y` is a chainable
continuum, and `f : X → Y` is continuous, must every `0 < a < w(X)` be realized as `dist x y = a`
for some `x, y` with `f x = f y`? -/
def LelekTreeLikePositiveWidthPrescribedDistanceFiber : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    IsTreeLikeContinuum X → IsChainableContinuum Y → Continuous f →
    ∀ a : ℝ, 0 < a → (∃ b : ℝ, a < b ∧ HasWidthGe X b) →
      ∃ x y : X, dist x y = a ∧ f x = f y

/-- Kuperberg's Problem 26 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 26, p. 372; Type A (ZFC)]. In every metric space `M`, is a point `a` homotopically unstable
if and only if some homotopy starting at the identity moves the whole space off `a` at every
positive time `t > 0`? -/
def KuperbergHomotopicallyUnstableHomotopyCharacterizationMetric : Prop :=
  ∀ (M : Type) [MetricSpace M] (a : M),
    IsHomotopicallyUnstableAt (id : M → M) a ↔
      ∃ H : M × unitInterval → M, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
        ∀ (x : M) (t : unitInterval), 0 < (t : ℝ) → H (x, t) ≠ a

/-- Kuperberg's Problem 26 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 26, p. 372; Type A (ZFC)]. In every metric space `M`, is a point `a` homotopically unstable
if and only if there is a continuous retraction `r : M × [0, 1] → M` (fixing `M × {0}`) with
`r⁻¹({a}) = {(a, 0)}`? -/
def KuperbergHomotopicallyUnstableRetractionCharacterizationMetric : Prop :=
  ∀ (M : Type) [MetricSpace M] (a : M),
    IsHomotopicallyUnstableAt (id : M → M) a ↔
      ∃ r : M × unitInterval → M, Continuous r ∧ (∀ x : M, r (x, 0) = x) ∧
        ∀ p : M × unitInterval, r p = a ↔ p = (a, 0)

/-- Kuperberg's Problem 29 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 29, p.
373; Type A (ZFC)]. Does there exist a 1-dimensional metric continuum that is pseudo-contractible
yet not contractible? -/
def KuperbergOneDimPseudoContractibleNotContractible : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsCurve X ∧ IsPseudoContractible X ∧ ¬ IsContractible X

/-- Kuperberg's Problem 30 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 30, p.
373; Type A (ZFC)]. Is pseudo-unstability of a point a local topological invariant among metric
continua? -/
def KuperbergPseudoUnstabilityLocalInvariant : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (x : X) (y : Y),
    IsMetricContinuum X → IsMetricContinuum Y →
    (∃ (U : Set X) (V : Set Y) (h : ↥U ≃ₜ ↥V) (hx : x ∈ U),
      IsOpen U ∧ IsOpen V ∧ (h ⟨x, hx⟩).val = y) →
    IsPseudoUnstablePoint x → IsPseudoUnstablePoint y

/-- Kuperberg's Problem 31 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 31, p.
373; Type A (ZFC)]. Is the pseudo-arc not pseudo-contractible? -/
def KuperbergPseudoArcNotPseudoContractible : Prop :=
  ¬ IsPseudoContractible TopologyByExample.PseudoArcConstruction.Space

/-- Ingram's Problem 35 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 35, p.
373; Type A (ZFC)]. If `f : X → Y` is a continuous surjection of metric continua, `Y = H ∪ K` for
subcontinua `H, K` with `f` confluent over both `H` and `K`, and `H ∩ K` is a non-cutting end
continuum of both `H` and `K`, must `f` be confluent? Here `H ∩ K` does not cut `H` or `K`:
both `H \ K` and `K \ H` are connected. -/
def IngramConfluentMapGluingEndContinuum : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (H K : Set Y),
    IsMetricContinuum X → IsMetricContinuum Y → Continuous f → Surjective f →
    IsCompact H → IsConnected H → IsCompact K → IsConnected K → H ∪ K = univ →
    IsCompact (H ∩ K) → IsConnected (H ∩ K) → (H ∩ K).Nonempty →
    IsConnected (H \ K) → IsConnected (K \ H) →
    (∀ A B : Set Y, IsCompact A → IsConnected A → A ⊆ H → H ∩ K ⊆ A →
      IsCompact B → IsConnected B → B ⊆ H → H ∩ K ⊆ B → A ⊆ B ∨ B ⊆ A) →
    (∀ A B : Set Y, IsCompact A → IsConnected A → A ⊆ K → H ∩ K ⊆ A →
      IsCompact B → IsConnected B → B ⊆ K → H ∩ K ⊆ B → A ⊆ B ∨ B ⊆ A) →
    IsConfluentMap (fun x : ↥(f ⁻¹' H) => (⟨f x.val, x.property⟩ : ↥H)) →
    IsConfluentMap (fun x : ↥(f ⁻¹' K) => (⟨f x.val, x.property⟩ : ↥K)) →
    IsConfluentMap f

/-- Ward's Problem 37 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 37, p. 374;
Type A (ZFC)]. Does every nonempty finite partially ordered set admit a unique minimal relating
retract up to order isomorphism? -/
def WardFinitePosetUniqueMinimalRelatingRetract : Prop :=
  ∀ (X : Type) [PartialOrder X], Finite X → Nonempty X →
    let IsRelRetr (Y : Set X) : Prop :=
      ∃ r : X → X, Monotone r ∧ (∀ y ∈ Y, r y = y) ∧ (∀ x, r x ∈ Y) ∧
        ∀ x, x ∉ Y → x ≤ r x ∨ r x ≤ x
    let IsMinRelRetr (Y : Set X) : Prop :=
      IsRelRetr Y ∧ ∀ Z ⊆ Y, IsRelRetr Z → Z = Y
    ∀ Y₁ Y₂ : Set X, IsMinRelRetr Y₁ → IsMinRelRetr Y₂ → Nonempty (↥Y₁ ≃o ↥Y₂)

/-- Ward's Problem 38 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 38, p. 374;
Type A (ZFC)]. If a finite partially ordered set `X` is the union of two downward-closed subsets
`A` and `B` such that `A`, `B`, and `A ∩ B` each have the fixed-point property for order-preserving
self-maps, must `X` have the fixed-point property? -/
def WardFinitePosetClosedUnionFpp : Prop :=
  ∀ (X : Type) [PartialOrder X] (A B : Set X), Finite X →
    (∀ x ∈ A, ∀ y : X, y ≤ x → y ∈ A) → (∀ x ∈ B, ∀ y : X, y ≤ x → y ∈ B) →
    A ∪ B = univ →
    (∀ f : ↥A → ↥A, Monotone f → ∃ x : ↥A, f x = x) →
    (∀ f : ↥B → ↥B, Monotone f → ∃ x : ↥B, f x = x) →
    (∀ f : ↥(A ∩ B) → ↥(A ∩ B), Monotone f → ∃ x : ↥(A ∩ B), f x = x) →
    ∀ f : X → X, Monotone f → ∃ x : X, f x = x

/-- Ward's Problem 39 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 39, p. 374;
Type A (ZFC)]. If a finite partially ordered set equipped with its upper-set `T₀` topology has the
fixed-point property, must it be unicoherent? -/
def WardFinitePosetFppImpliesUnicoherent : Prop :=
  ∀ (X : Type) [PartialOrder X], Finite X →
    @HasFixedPointProperty X (posetUpperSetTopology X) →
      ∀ A B : Set X,
        @IsClosed X (posetUpperSetTopology X) A →
        @IsConnected X (posetUpperSetTopology X) A →
        @IsClosed X (posetUpperSetTopology X) B →
        @IsConnected X (posetUpperSetTopology X) B →
        A ∪ B = univ → @IsConnected X (posetUpperSetTopology X) (A ∩ B)

/-- Lelek's Problem 40 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
40, p. 374; Type A (ZFC)]. Does there exist a nonseparating subset `X ⊆ ℝ²` that is neither compact
nor open in `ℝ²` such that every continuous bijection from `X` onto a subset of `ℝ²` is a
homeomorphism? -/
def LelekNonseparatingPlanarContinuousBijectionHomeo : Prop :=
  ∃ X : Set (ℝ × ℝ), IsConnected Xᶜ ∧ ¬ IsCompact X ∧ ¬ IsOpen X ∧
    ∀ (Y : Set (ℝ × ℝ)) (f : ↥X → ↥Y), Continuous f → Bijective f →
      ∃ h : ↥X ≃ₜ ↥Y, ∀ x : ↥X, h x = f x

/-- Lelek's Problem 40 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
40, p. 374; Type A (ZFC)]. Does there exist a locally compact nonseparating subset `X ⊆ ℝ²` that is
neither compact nor open in `ℝ²` such that every continuous bijection from `X` onto a subset of
`ℝ²` is a homeomorphism? -/
def LelekLocallyCompactNonseparatingPlanarContinuousBijectionHomeo : Prop :=
  ∃ X : Set (ℝ × ℝ), LocallyCompactSpace ↥X ∧ IsConnected Xᶜ ∧ ¬ IsCompact X ∧ ¬ IsOpen X ∧
    ∀ (Y : Set (ℝ × ℝ)) (f : ↥X → ↥Y), Continuous f → Bijective f →
      ∃ h : ↥X ≃ₜ ↥Y, ∀ x : ↥X, h x = f x

/-- Kuperberg's Problem 43 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 43, p. 374; Type A (ZFC)]. Does every contractible curve contain an unstable point? -/
def KuperbergContractibleCurveHasUnstablePoint : Prop :=
  ∀ (X : Type) [MetricSpace X], IsCurve X → IsContractible X →
    ∃ x : X, IsUnstableMapAt (id : X → X) x

/-- Kuperberg's Problem 43 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 43, p. 374; Type A (ZFC)]. Does every pseudo-contractible curve contain a pseudo-unstable
point? -/
def KuperbergPseudoContractibleCurveHasPseudoUnstablePoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsCurve X → IsPseudoContractible X →
    ∃ x : X, IsPseudoUnstablePoint x

/-- Kuperberg's Problem 43 (part 3) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 43, p. 374; Type A (ZFC)]. Does every curve pseudo-deformable into a proper subset contain
a pseudo-unstable point? -/
def KuperbergPseudoDeformableCurveHasPseudoUnstablePoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsCurve X → IsPseudoDeformableToProper X →
    ∃ x : X, IsPseudoUnstablePoint x

/-- Kuperberg's Problem 44 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 44, p.
374; Type A (ZFC)]. In every metric space `X`, does every superstable (non-pseudo-unstable) point
fail to be unstable? -/
def KuperbergSuperstableImpliesStableMetric : Prop :=
  ∀ (X : Type) [MetricSpace X] (p : X),
    ¬ IsPseudoUnstablePoint p → ¬ IsUnstableMapAt (id : X → X) p

/-- Gibson–Maćkowiak Problem 48 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
48, p. 375; Type A (ZFC)]. Is every 1-dimensional unicoherent mutually aposyndetic metric continuum
locally connected? -/
def GibsonMackowiakOneDimUnicoherentMutuallyAposyndeticLocallyConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsCurve X → IsUnicoherent X → IsMutuallyAposyndetic X → LocallyConnectedSpace X

/-- Epps's Problem 54 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 54, p. 376;
Type A (ZFC)]. Is a metric continuum `X` an inverse limit of finite graphs with monotone retraction
bonding maps if and only if `X` is locally connected and every true cyclic element of `X` is a
finite graph? -/
def EppsInverseLimitGraphsMonotoneRetractionsCharacterization : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    ((∃ (G : ℕ → Type) (_ : ∀ n, TopologicalSpace (G n))
        (f : ∀ n, G (n + 1) → G n) (i : ∀ n, G n → G (n + 1)),
        (∀ n, IsFiniteGraph (G n) ∧ IsMonotoneMap (f n) ∧
          IsEmbedding (i n) ∧ ∀ y : G n, f n (i n y) = y) ∧
        Nonempty (X ≃ₜ {x : ∀ n, G n // ∀ n, f n (x (n + 1)) = x n})) ↔
      (LocallyConnectedSpace X ∧
        ∀ C : Set X, IsTrueCyclicElement C → IsFiniteGraph ↥C))

/-- Kuperberg's Problem 57 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 57, p.
376; Type A (ZFC)]. Is every uniformly pathwise connected metric continuum uniformly arcwise
connected? -/
def KuperbergUniformlyPathwiseImpliesUniformlyArcwiseConnected : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsMetricContinuum X → IsUniformlyPathwiseConnected X → IsUniformlyArcwiseConnected X

/-- Lelek's Problem 59 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 59, p. 376;
Type A (ZFC)]. Does every metric continuum with zero surjective span (`σ*(X) = 0`) have zero span
(`σ(X) = 0`)? -/
def LelekZeroSurjectiveSpanImpliesZeroSpan : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsMetricContinuum X → HasSurjSpanZero X → HasSpanZero X


/-! ## Section 2: Mappings, Span, Delta/Lambda-Connectedness & Structure (Houston P60–P137) -/

/-- Lelek's Problem 60 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 60, p. 377;
Type A (ZFC)]. If `f : X → Y` is a continuous surjection between compact metric spaces and `Y = G₁
∪ G₂` is an open cover on each piece of which `f` restricts to an MO-mapping (composition of a
monotone map after an open map), must `f` be an MO-mapping? -/
def LelekLocalMoMappingIsMoMapping : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (G₁ G₂ : Set Y),
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    Continuous f → Surjective f → IsOpen G₁ → IsOpen G₂ → G₁ ∪ G₂ = univ →
    (∃ (Z : Type) (_ : TopologicalSpace Z) (h : ↥(f ⁻¹' G₁) → Z) (g : Z → ↥G₁),
      MetrizableSpace Z ∧ Continuous h ∧ IsOpenMap h ∧ Surjective h ∧
      IsMonotoneMap g ∧ ∀ x : ↥(f ⁻¹' G₁), g (h x) = ⟨f x.val, x.property⟩) →
    (∃ (Z : Type) (_ : TopologicalSpace Z) (h : ↥(f ⁻¹' G₂) → Z) (g : Z → ↥G₂),
      MetrizableSpace Z ∧ Continuous h ∧ IsOpenMap h ∧ Surjective h ∧
      IsMonotoneMap g ∧ ∀ x : ↥(f ⁻¹' G₂), g (h x) = ⟨f x.val, x.property⟩) →
    IsMoMap f

/-- Bellamy's Problem 64 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 64, p.
377; Type A (ZFC)]. Is every uniformly pathwise connected metric continuum `g`-contractible? -/
def BellamyUniformlyPathConnectedIsGContractible : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsMetricContinuum X → IsUniformlyPathwiseConnected X → IsGContractible X

/-- Tymchatyn's Problem 66 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 66, p.
378; Type A (ZFC)]. Must every connected Borel subset of a finitely Suslinean metric continuum be
arcwise connected? -/
def TymchatynFinitelySuslineanConnectedBorelArcwiseConnected : Prop :=
  ∀ (X : Type) [MetricSpace X], IsFinitelySuslinean X →
    ∀ C : Set X, C ∈ BorelSets X → IsConnected C → ArcConnectedSpace ↥C

/-- Tymchatyn's Problem 67 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 67, p.
378; Type A (ZFC)]. If for every subcontinuum `C` of a metric continuum `X` the set of local
separating points of `C` cannot be partitioned into countably many closed proper subsets of `C`,
must every connected subset of `X` be arcwise connected? -/
def TymchatynLocalSeparatingPointsNotCountableClosedUnion : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ C : Set X, IsCompact C → IsConnected C → Nontrivial ↥C →
      let L : Set ↥C := {p : ↥C | IsLocalSeparatingPoint p}
      ∀ F : ℕ → Set ↥C, (∀ n, IsClosed (F n) ∧ (F n).Nonempty ∧ F n ≠ L) →
        Pairwise (fun m n => Disjoint (F m) (F n)) → ⋃ n, F n ≠ L) →
    ∀ S : Set X, IsConnected S → ArcConnectedSpace ↥S

/-- Tymchatyn's Problem 68 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 68, p.
378; Type A (ZFC)]. If for every subcontinuum `C` of a metric continuum `X` the set of local
separating points of `C` is connected, must every connected subset of `X` be arcwise connected? -/
def TymchatynConnectedLocalSeparatingPointsArcwiseConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ C : Set X, IsCompact C → IsConnected C → Nontrivial ↥C →
      IsConnected {p : ↥C | IsLocalSeparatingPoint p}) →
    ∀ S : Set X, IsConnected S → ArcConnectedSpace ↥S

/-- Lelek's Problem 70 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
70, p. 378; Type A (ZFC)]. Does every uniquely lambda-connected metric continuum have the
fixed-point property for homeomorphisms? -/
def LelekUniquelyLambdaConnectedHomeoFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsUniquelyLambdaConnected X → HasFixedPointPropertyForHomeos X

/-- Lelek's Problem 70 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
70, p. 378; Type A (ZFC)]. Does every uniquely `δ`-connected metric continuum have the fixed-point
property for homeomorphisms? -/
def LelekUniquelyDeltaConnectedHomeoFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsUniquelyDeltaConnected X → HasFixedPointPropertyForHomeos X

/-- Tymchatyn's Problem 71 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 71, p.
378; Type A (ZFC)]. If in a metric continuum `X`, every connected union of pairwise mutually
separated connected sets `C_n` of diameter `> ε` admits a subsequence containing pairwise disjoint
arcs of diameter `> ε`, must `X` be locally connected? -/
def TymchatynMutuallySeparatedArcExtractionLocallyConnected : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X →
    (∀ (ε : ℝ) (C : ℕ → Set X), 0 < ε →
      (∀ n, IsConnected (C n) ∧ ε < Metric.diam (C n)) →
      (∀ m n, m ≠ n → AreMutuallySeparated (C m) (C n)) →
      IsConnected (⋃ n, C n) →
      ∃ (φ : ℕ → ℕ) (A : ℕ → Set X), StrictMono φ ∧
        Pairwise (fun m n => Disjoint (A m) (A n)) ∧
        ∀ i, A i ⊆ C (φ i) ∧ Nonempty (↥(A i) ≃ₜ unitInterval) ∧ ε < Metric.diam (A i)) →
    LocallyConnectedSpace X

/-- Grispolakis's Problem 72 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 72,
p. 379; Type A (ZFC)]. If every `σ`-connected subset of a metric continuum `X` is a semi-continuum,
must `X` be locally connected? -/
def GrispolakisSigmaConnectedSemiContinuumLocallyConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ S : Set X, IsSigmaConnected ↥S → IsSemiContinuum ↥S) →
    LocallyConnectedSpace X

/-- Grispolakis's Problem 73 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 73,
p. 379; Type A (ZFC)]. If every `σ`-connected `F_σ` subset of a metric continuum `X` is a
semi-continuum, must `X` be semi-aposyndetic? -/
def GrispolakisSigmaConnectedFSigmaSemiContinuumSemiAposyndetic : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ S : Set X, IsFSigma S → IsSigmaConnected ↥S → IsSemiContinuum ↥S) →
    IsSemiAposyndetic X

/-- Grispolakis's Problem 74 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 74,
p. 379; Type A (ZFC)]. Is the image of a hereditarily normal, hereditarily locally connected,
hereditarily `σ`-connected space under a perfect pseudo-confluent map onto a complete metric space
necessarily hereditarily `σ`-connected? -/
def GrispolakisPerfectPseudoConfluentHereditarilySigmaConnected : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y] (f : X → Y),
    T5Space X → IsHereditarilyLocallyConnected X → IsHereditarilySigmaConnected X →
    CompleteSpace Y → IsPerfectMap f → IsPseudoConfluentMap f →
    IsHereditarilySigmaConnected Y

/-- Ward's Problem 76 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 76, p. 379;
Type A (ZFC)]. If `X` is a connected separable metrizable space in which the intersection of any
two connected subsets is connected, and `C` consists of non-cut points of `X`, must `X \ C` be
connected? -/
def WardConnectedIntersectionsRemoveNonCutPointsConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ConnectedSpace X → SeparableSpace X → MetrizableSpace X →
    (∀ A B : Set X, IsConnected A → IsConnected B → IsPreconnected (A ∩ B)) →
    ∀ C : Set X, (∀ p ∈ C, IsConnected ({p}ᶜ : Set X)) → IsPreconnected Cᶜ

/-- Tymchatyn's Problem 77 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 77, p.
379; Type A (ZFC)]. Is a metric continuum `X` a regular curve if and only if every sequence of
pairwise disjoint connected subsets of `X` has diameters tending to `0`? -/
def TymchatynRegularContinuumNullSequenceDisjointConnected : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X →
    (IsRegularCurve X ↔
      ∀ C : ℕ → Set X, (∀ n, IsConnected (C n)) →
        Pairwise (fun m n => Disjoint (C m) (C n)) →
        Tendsto (fun n => Metric.diam (C n)) atTop (𝓝 0))

/-- Grispolakis's Problem 79 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 79,
p. 379; Type A (ZFC)]. Does no biconnected space with a dispersion point embed into a rational
metric continuum? -/
def GrispolakisNoBiconnectedDispersionInRationalContinuum : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsBiconnected X → (∃ p : X, IsDispersionPoint p) → IsRationalCurve Y →
    ¬ ∃ e : X → Y, IsEmbedding e

/-- Lelek's Problem 83 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
83(2), p. 380; Type A (ZFC)]. Does every connected metric space `X` satisfy `σ₀(X) ≤ 2 σ₀*(X)`? -/
def LelekSemiSpanAtMostTwiceSurjectiveSemiSpan : Prop :=
  ∀ (X : Type) [MetricSpace X], ConnectedSpace X →
    ∀ ε : ℝ, 0 < ε → HasSemiSpanGe X ε →
      ∀ δ : ℝ, 0 < δ → δ < ε / 2 → HasSurjSemiSpanGe X δ

/-- Lelek's Problem 83 (part 3) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
83(3), p. 380; Type A (ZFC)]. Does every connected metric space `X` satisfy `σ₀*(X) ≤ 2 σ*(X)`? -/
def LelekSurjectiveSemiSpanAtMostTwiceSurjectiveSpan : Prop :=
  ∀ (X : Type) [MetricSpace X], ConnectedSpace X →
    ∀ ε : ℝ, 0 < ε → HasSurjSemiSpanGe X ε →
      ∀ δ : ℝ, 0 < δ → δ < ε / 2 → HasSurjSpanGe X δ

/-- Lelek's Problem 83 (part 4) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
83(4), p. 380; Type A (ZFC)]. Does every metric simple triod `T` satisfy `σ*(T) = σ₀*(T)`? -/
def LelekSimpleTriodSurjectiveSpanEqualsSurjectiveSemiSpan : Prop :=
  ∀ (T : Type) [MetricSpace T], Nonempty (T ≃ₜ ↥simpleTriodSet) →
    ∀ ε : ℝ, 0 < ε → HasSurjSemiSpanGe T ε →
      ∀ δ : ℝ, 0 < δ → δ < ε → HasSurjSpanGe T δ

/-- Lelek's Problem 85 (arc-like case) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 85, p. 380; Type A (ZFC)]. If `f : X → Y` is a confluent map from a chainable metric
continuum onto a metric continuum, must `f × f` be confluent? -/
def LelekConfluentMapSquareArcLike : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [TopologicalSpace Y] (f : X → Y),
    IsChainableContinuum X → IsMetricContinuum Y → IsConfluentMap f →
    IsConfluentMap (fun p : X × X => (f p.1, f p.2))

/-- Lelek's Problem 85 (tree-like case) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 85, p. 380; Type A (ZFC)]. If `f : X → Y` is a confluent map from a tree-like metric
continuum onto a metric continuum, must `f × f` be confluent? -/
def LelekConfluentMapSquareTreeLike : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsTreeLikeContinuum X → IsMetricContinuum Y → IsConfluentMap f →
    IsConfluentMap (fun p : X × X => (f p.1, f p.2))

/-- Cook–Lelek Problem 86 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 86, p.
380; Type A (ZFC)]. Do confluent surjections between metric continua preserve span zero? -/
def CookLelekConfluentMapPreservesSpanZero : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    IsMetricContinuum X → IsMetricContinuum Y → HasSpanZero X → IsConfluentMap f →
    HasSpanZero Y

/-- Cook's Problem 87 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 87, p. 380;
Type A (ZFC)]. Is every regularly submetrizable Moore space completely regular? -/
def CookRegularlySubmetrizableMooreCompletelyRegular : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → IsRegularlySubmetrizable X → T35Space X

/-- Hagopian's Problem 95 comment [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
95, p. 381; Type A (ZFC)]. Is the Cartesian product `X × Y` of any two metric continua necessarily
lambda-connected? -/
def HagopianProductTwoContinuaLambdaConnected : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsMetricContinuum X → IsMetricContinuum Y → IsLambdaConnected (X × Y)

/-- Hagopian's Problem 96 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 96, p.
381; Type A (ZFC)]. Does every surjective local homeomorphism from a `δ`-connected metric continuum
onto a metric continuum preserve `δ`-connectedness? -/
def HagopianLocalHomeoPreservesDeltaConnected : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsDeltaConnected X → IsMetricContinuum Y → IsLocalHomeo f → Surjective f →
    IsDeltaConnected Y

/-- Cook's Problem 97 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 97, p. 381;
Type C (Consistency)]. Does ZFC rule out partitioning `ℝ²` into fewer than `𝔠` pairwise disjoint
nondegenerate continua? -/
def CookPlanePartitionFewerThanContinuumContinua : Prop :=
  ∀ (ι : Type) (K : ι → Set (ℝ × ℝ)),
    #ι < Cardinal.continuum.{0} →
    Pairwise (fun i j => Disjoint (K i) (K j)) →
    (∀ i, IsCompact (K i) ∧ IsConnected (K i) ∧ (K i).Nontrivial) →
    ⋃ i, K i ≠ univ

/-- Lelek's Problem 98 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 98, p. 381;
Type A (ZFC)]. If `(X, τ₁)` is a zero-dimensional normal `T₁` space refining a positive-dimensional
compact Hausdorff topology `(X, τ₂)`, must `(X, τ₁)` fail to be a Menger space? -/
def LelekNormalZeroDimRefiningCompactPosDimNotMenger : Prop :=
  ∀ (X : Type) (t₁ t₂ : TopologicalSpace X),
    t₁ ≤ t₂ → @NormalSpace X t₁ → @T1Space X t₁ → @SmallInductiveDimLe 0 X t₁ →
    @CompactSpace X t₂ → @T2Space X t₂ → ¬ @SmallInductiveDimLe 0 X t₂ →
    ¬ @IsMengerSpace X t₁

/-- Mohler–Ward Problem 101 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 101,
p. 382; Type A (ZFC)]. If `f : M → [0, 1]` is a monotone surjection of a metric continuum such that
no proper closed subset maps monotonically onto `[0, 1]`, must `M` be irreducible? -/
def MohlerWardMinimalMonotoneToIntervalIrreducible : Prop :=
  ∀ (M : Type) [TopologicalSpace M] (f : M → unitInterval),
    IsMetricContinuum M → IsMonotoneMap f →
    (∀ D : Set M, IsClosed D → D ≠ univ → f '' D = univ →
      ¬ IsMonotoneMap (fun x : ↥D => f x.val)) →
    IsIrreducibleContinuum M

/-- Fugate's Problem 103 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 103, p.
382; Type A (ZFC)]. Does every continuous multifunction `f : M → 2^M` on a lambda-dendroid have a
fixed point `x ∈ f(x)`? -/
def FugateLambdaDendroidMultifunctionFpp : Prop :=
  ∀ (M : Type) [TopologicalSpace M],
    IsMetricContinuum M → IsHereditarilyUnicoherent M → IsHereditarilyDecomposable M →
    ∀ f : M → VietorisHyperspace M, Continuous f → ∃ x : M, x ∈ (f x).val

/-- Fugate's Problem 104 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 104, p.
382; Type A (ZFC)]. Is every nondegenerate open continuous image of a circle-like metric continuum
either circle-like or chainable? -/
def FugateOpenImageCircleLikeIsCircleOrArcLike : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    IsCircleLikeContinuum X → IsMetricContinuum Y →
    Continuous f → IsOpenMap f → Surjective f →
    IsCircleLikeContinuum Y ∨ IsChainableContinuum Y

/-- Fugate's Problem 106 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 106, p.
383; Type A (ZFC)]. If every proper nondegenerate subcontinuum of a tree-like metric continuum `M`
is chainable, must `M` be almost chainable? -/
def FugateTreeLikeChainableProperSubcontinuaAlmostChainable : Prop :=
  ∀ (M : Type) [MetricSpace M], IsTreeLikeContinuum M →
    (∀ K : Set M, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ →
      IsChainableContinuum ↥K) →
    IsAlmostChainable M

/-- Fugate's Problem 107 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 107, p.
383; Type A (ZFC)]. If a planar continuum `M ⊆ ℝ²` is the homeomorphic limit of a sequence of
pairwise disjoint continua in `ℝ²`, must `M` be circle-like or chainable? -/
def FugatePlanarHomeomorphicLimitCircleOrChainable : Prop :=
  ∀ (M : Set (ℝ × ℝ)) (K : ℕ → Set (ℝ × ℝ)) (h : ∀ n, ↥(K n) ≃ₜ ↥M),
    IsMetricContinuum ↥M →
    Pairwise (fun m n => Disjoint (K m) (K n)) →
    (∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ x : ↥(K n), dist (h n x).val x.val < ε) →
    IsCircleLikeContinuum ↥M ∨ IsChainableContinuum ↥M

/-- Fugate–McLean Problem 110 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 110,
p. 383; Type A (ZFC)]. Does every periodic self-homeomorphism of a disk-like metric continuum have
a fixed point? -/
def FugateMcLeanDiskLikePeriodicHomeoFpp : Prop :=
  ∀ (M : Type) [MetricSpace M], IsDiskLikeContinuum M →
    ∀ (h : M ≃ₜ M) (n : ℕ), 0 < n → (∀ x : M, (h : M → M)^[n] x = x) → ∃ x : M, h x = x

/-- Fugate's Problem 112 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 112, p.
383; Type A (ZFC)]. Does every periodic self-homeomorphism of a contractible metric continuum have
a fixed point? -/
def FugateContractiblePeriodicHomeoFpp : Prop :=
  ∀ (M : Type) [TopologicalSpace M], IsMetricContinuum M → IsContractible M →
    ∀ (h : M ≃ₜ M) (n : ℕ), 0 < n → (∀ x : M, (h : M → M)^[n] x = x) → ∃ x : M, h x = x

/-- Fugate's Problem 113 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 113, p.
383; Type A (ZFC)]. If a metric continuum `M` is not the union of a countable increasing chain of
proper subcontinua, must `M` be irreducible about a finite subset? -/
def FugateNotCountableIncreasingUnionIrreducibleFiniteSet : Prop :=
  ∀ (M : Type) [TopologicalSpace M], IsMetricContinuum M →
    (¬ ∃ K : ℕ → Set M, Monotone K ∧
      (∀ n, IsCompact (K n) ∧ IsConnected (K n) ∧ K n ≠ univ) ∧ ⋃ n, K n = univ) →
    ∃ F : Finset M, IsIrreducibleAbout (F : Set M)

/-- Cook's Problem 115 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 115, p.
384; Type A (ZFC)]. Does every atriodic 2-dimensional metric continuum contain a 2-dimensional
indecomposable subcontinuum? -/
def CookAtriodicTwoDimContainsTwoDimIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsAtriodicContinuum X →
    CoveringDimLe 2 X → ¬ CoveringDimLe 1 X →
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ IsIndecomposableContinuum ↥K ∧
      CoveringDimLe 2 ↥K ∧ ¬ CoveringDimLe 1 ↥K

/-- Brown's Problem 116 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 116, p.
384; Type A (ZFC)]. Must every compact Hausdorff uniquely divisible topological semigroup with `0`,
`1`, and no other idempotents have nonzero cancellation? -/
def BrownCompactUniquelyDivisibleSemigroupCancellation : Prop :=
  ∀ (S : Type) [MonoidWithZero S] [TopologicalSpace S],
    CompactSpace S → T2Space S → Continuous (fun p : S × S => p.1 * p.2) →
    (∀ e : S, e * e = e → e = 0 ∨ e = 1) →
    (∀ (x : S) (n : ℕ), 0 < n → ∃! y : S, y ^ n = x) →
    (∀ a b c : S, a ≠ 0 → a * b = a * c → b = c) ∧
    (∀ a b c : S, a ≠ 0 → b * a = c * a → b = c)

/-- Cook's Problem 117 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 117, p.
384; Type A (ZFC)]. If `M` is a tree-like metric continuum in which every subcontinuum of `M × M`
joining `(a, b)` and `(b, a)` meets the diagonal (zero symmetric span), must `M` have span zero? -/
def CookTreeLikeSymmetricSpanZeroImpliesSpanZero : Prop :=
  ∀ (M : Type) [MetricSpace M], IsTreeLikeContinuum M →
    (∀ a b : M, ∀ K : Set (M × M), IsCompact K → IsConnected K →
      (a, b) ∈ K → (b, a) ∈ K → ∃ x : M, (x, x) ∈ K) →
    HasSpanZero M

/-- Duda's Problem 118 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 118, p.
384; Type A (ZFC)]. If an atriodic metric continuum `X` is the union of two span-zero subcontinua
with connected intersection, must `X` have span zero? -/
def DudaAtriodicUnionSpanZeroConnectedIntersection : Prop :=
  ∀ (X : Type) [MetricSpace X] (H K : Set X),
    IsMetricContinuum X → IsAtriodicContinuum X →
    IsCompact H → IsConnected H → HasSpanZero ↥H →
    IsCompact K → IsConnected K → HasSpanZero ↥K →
    IsConnected (H ∩ K) → H ∪ K = univ → HasSpanZero X

/-- Krasinkiewicz's Problem 119 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
119, p. 384; Type A (ZFC)]. If `Y` is a Peano continuum whose every true cyclic element is
completely regular, must `Y` be the image of a planar continuum under a monotone open map with
nondegenerate decomposable fibers? -/
def KrasinkiewiczCompletelyRegularCyclicElementsMonotoneOpenPlanar : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsPeanoContinuum Y →
    (∀ C : Set Y, IsTrueCyclicElement C → IsCompletelyRegularContinuum ↥C) →
    ∃ (X : Set (ℝ × ℝ)) (f : ↥X → Y),
      IsMetricContinuum ↥X ∧ IsMonotoneMap f ∧ IsOpenMap f ∧
      ∀ y : Y, IsDecomposableContinuum ↥(f ⁻¹' {y})

/-- Cook's Problem 122 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 122, p.
384; Type A (ZFC)]. For `n ≥ 3`, must every metric continuum admitting arbitrarily fine weakly
confluent `ε`-maps onto `[0, 1]^n` have the fixed-point property? -/
def CookWeaklyConfluentEpsilonMapsOntoNCellFpp : Prop :=
  ∀ (n : ℕ), 3 ≤ n → ∀ (M : Type) [MetricSpace M], IsMetricContinuum M →
    (∀ ε : ℝ, 0 < ε → ∃ f : M → (Fin n → unitInterval),
      IsWeaklyConfluentMap f ∧
      ∀ y : Fin n → unitInterval, ∀ x₁ x₂ : M, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε) →
    HasFixedPointProperty M

/-- Cook's Problem 123 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 123, p.
384; Type A (ZFC)]. Does there exist a widely connected complete metric space? -/
def CookWidelyConnectedCompleteMetricSpace : Prop :=
  ∃ (X : Type) (_ : MetricSpace X), CompleteSpace X ∧ IsWidelyConnected X

/-- Bing's Problem 129 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 129, p.
385; Type A (ZFC)]. Does there exist a chainable continuum `M ⊆ ℝ²` such that every chainable
continuum `K ⊆ ℝ²` is carried into `M` by a self-homeomorphism of `ℝ²`? -/
def BingAmbientUniversalPlanarChainableContinuum : Prop :=
  ∃ M : Set (ℝ × ℝ), IsChainableContinuum ↥M ∧
    ∀ K : Set (ℝ × ℝ), IsChainableContinuum ↥K →
      ∃ h : (ℝ × ℝ) ≃ₜ (ℝ × ℝ), h '' K ⊆ M

/-- Cook's Problem 131 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 131, p.
385; Type A (ZFC)]. If every uncountable family of nondegenerate subcontinua of a metric continuum
`M` has two members sharing a nondegenerate subcontinuum, must `M` have a countable set meeting
every nondegenerate subcontinuum? -/
def CookUncountableNonDegenIntersectionCountableDense : Prop :=
  ∀ (M : Type) [TopologicalSpace M], IsMetricContinuum M →
    (∀ (ι : Type) (K : ι → Set M), ¬ Countable ι → Injective K →
      (∀ i, IsCompact (K i) ∧ IsConnected (K i) ∧ (K i).Nontrivial) →
      ∃ i j : ι, i ≠ j ∧ ∃ L : Set M,
        IsCompact L ∧ IsConnected L ∧ L.Nontrivial ∧ L ⊆ K i ∩ K j) →
    ∃ C : Set M, C.Countable ∧
      ∀ K : Set M, IsCompact K → IsConnected K → K.Nontrivial → (C ∩ K).Nonempty

/-- Ingram's Problem 134 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 134, p.
386; Type A (ZFC)]. Does there exist an atriodic tree-like metric continuum `M` of positive span
admitting uncountably many pairwise disjoint topological copies in `ℝ²`? -/
def IngramAtriodicTreeLikePositiveSpanUncountablePlaneCopies : Prop :=
  ∃ (M : Type) (_ : MetricSpace M),
    IsAtriodicContinuum M ∧ IsTreeLikeContinuum M ∧ ¬ HasSpanZero M ∧
    ∃ (ι : Type) (F : ι → Set (ℝ × ℝ)), ¬ Countable ι ∧
      Pairwise (fun i j => Disjoint (F i) (F j)) ∧
      ∀ i : ι, Nonempty (↥(F i) ≃ₜ M)

/-- Burgess's Problem 135 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 135, p.
386; Type A (ZFC)]. Does every hereditarily indecomposable simple-triod-like continuum whose every
proper nondegenerate subcontinuum is homeomorphic to the pseudo-arc embed in `ℝ²`? -/
def BurgessHiSimpleTriodLikeProperPseudoArcsPlanar : Prop :=
  ∀ (M : Type) [MetricSpace M],
    IsHereditarilyIndecomposable M → IsSimpleTriodLike M →
    (∀ K : Set M, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ →
      Nonempty (↥K ≃ₜ TopologyByExample.PseudoArcConstruction.Space)) →
    IsPlanarSpace M

/-- Grace's Problem 137 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 137, p.
386; Type A (ZFC)]. Does there exist a monotonely refinable map from a regular curve of finite
order onto a non-homeomorphic regular curve of finite order? -/
def GraceMonotonelyRefinableMapBetweenDistinctRegularCurves : Prop :=
  ∃ (X Y : Type) (_ : MetricSpace X) (_ : MetricSpace Y) (r : X → Y),
    IsRegularCurveFiniteOrder X ∧ IsRegularCurveFiniteOrder Y ∧
    IsMonotonelyRefinable r ∧ IsEmpty (X ≃ₜ Y)


/-! ## Section 3: Generalized Metric, Homogeneity, Jones's `T` & Dimension (Houston P138–P218) -/

/-- Przymusiński's Problem 138 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
138, p. 386; Type A (ZFC)]. For every `1 ≤ k ≤ m`, does there exist a Tychonoff space `X` such that
`X^n` is paracompact iff `n ≤ m` and Lindelöf iff `n ≤ k`? -/
def PrzymusinskiExactParacompactAndLindelofPowers : Prop :=
  ∀ k m : ℕ, 1 ≤ k → k ≤ m →
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧
      (∀ n : ℕ, 1 ≤ n → (ParacompactSpace (Fin n → X) ↔ n ≤ m)) ∧
      (∀ n : ℕ, 1 ≤ n → (LindelofSpace (Fin n → X) ↔ n ≤ k))

/-- Fleissner–Reed Problem 142 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
142, p. 387; Type A (ZFC)]. Is every regular `T₁`, `sL`-collectionwise Hausdorff, metacompact space
para-Lindelöf? -/
def FleissnerReedSlCwhMetacompactIsParaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsSlCollectionwiseHausdorff X → MetacompactSpace X →
    IsParaLindelof X

/-- Fleissner–Reed Problem 143 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
143, p. 387; Type A (ZFC)]. Does every regular `T₁` para-Lindelöf space with a base of countable
order have a `σ`-locally countable base? -/
def FleissnerReedParaLindelofBcoHasSigmaLocallyCountableBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsParaLindelof X → HasBaseOfCountableOrder X →
    HasSigmaLocallyCountableBase X

/-- Fleissner–Reed Problem 144 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 144, p. 387; Type C (Consistency)]. Does there exist a regular `T₁` space of cardinality
`ℵ₁` with a `σ`-locally countable base that is not perfect? -/
def FleissnerReedSizeAlephOneSigmaLocallyCountableNotPerfect : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ #X = Cardinal.aleph 1 ∧
    HasSigmaLocallyCountableBase X ∧ ∃ F : Set X, IsClosed F ∧ ¬ IsGδ F

/-- Fleissner–Reed Problem 144 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 144, p. 387; Type C (Consistency)]. Does there exist a regular `T₁` space of cardinality
`ℵ₁` with a `σ`-locally countable base that is not metacompact? -/
def FleissnerReedSizeAlephOneSigmaLocallyCountableNotMetacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ #X = Cardinal.aleph 1 ∧
    HasSigmaLocallyCountableBase X ∧ ¬ MetacompactSpace X

/-- Fleissner–Reed Problem 145 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
145, p. 387; Type A (ZFC)]. If a regular `T₁` space has both a `σ`-disjoint base and a `σ`-locally
countable base, must it admit a base that is simultaneously `σ`-disjoint and `σ`-locally countable?
-/
def FleissnerReedSigmaDisjointAndSigmaLocallyCountableBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → HasSigmaDisjointBase X → HasSigmaLocallyCountableBase X →
    ∃ B : ℕ → Set (Set X),
      (∀ n, (B n).PairwiseDisjoint id ∧ IsLocallyCountable (fun U : ↥(B n) => U.val)) ∧
      IsTopologicalBasis (⋃ n, B n)

/-- Cook's Problem 150 (monotone case) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 150, p. 388; Type A (ZFC)]. Is every metric continuum homogeneous with respect to monotone
surjections monotonically equivalent to a homogeneous continuum? -/
def CookMonotoneHomogeneousMonotoneEquivalentHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ a b : X, ∃ f : X → X, IsMonotoneMap f ∧ f a = b) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y) (g : Y → X),
      IsMetricContinuum Y ∧ IsHomogeneousSpace Y ∧ IsMonotoneMap f ∧ IsMonotoneMap g

/-- Cook's Problem 150 (open case) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
150, p. 388; Type A (ZFC)]. Is every metric continuum homogeneous with respect to open surjections
open-equivalent to a homogeneous continuum? -/
def CookOpenHomogeneousOpenEquivalentHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ a b : X, ∃ f : X → X, Continuous f ∧ IsOpenMap f ∧ Surjective f ∧ f a = b) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y) (g : Y → X),
      IsMetricContinuum Y ∧ IsHomogeneousSpace Y ∧
      Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
      Continuous g ∧ IsOpenMap g ∧ Surjective g

/-- Cook's Problem 150 (finite-to-one case) [cook-ingram-kuperberg-lelek-minc-1995-continua,
Houston Problem 150, p. 388; Type A (ZFC)]. Is every metric continuum homogeneous with respect to
finite-to-one surjections finite-to-one-equivalent to a homogeneous continuum? -/
def CookFiniteToOneHomogeneousFiniteToOneEquivalentHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ a b : X, ∃ f : X → X, Continuous f ∧ Surjective f ∧
      (∀ y : X, (f ⁻¹' {y}).Finite) ∧ f a = b) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y) (g : Y → X),
      IsMetricContinuum Y ∧ IsHomogeneousSpace Y ∧
      Continuous f ∧ Surjective f ∧ (∀ y : Y, (f ⁻¹' {y}).Finite) ∧
      Continuous g ∧ Surjective g ∧ (∀ x : X, (g ⁻¹' {x}).Finite)

/-- Cook's Problem 151 (monotone case) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 151, p. 388; Type A (ZFC)]. Does every metric continuum monotonically equivalent to a
homogeneous continuum satisfy the monotone Effros property? -/
def CookMonotoneEffrosForMonotoneEquivalentToHomogeneous : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y] (p : X → Y) (q : Y → X),
    IsMetricContinuum X → IsHomogeneousSpace X → IsMetricContinuum Y →
    IsMonotoneMap p → IsMonotoneMap q →
    ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ a b : Y, dist a b < δ →
      ∃ f : Y → Y, IsMonotoneMap f ∧ f a = b ∧ ∀ y : Y, dist (f y) y ≤ ε

/-- Cook's Problem 151 (open case) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
151, p. 388; Type A (ZFC)]. Does every metric continuum open-equivalent to a homogeneous continuum
satisfy the open-map Effros property? -/
def CookOpenEffrosForOpenEquivalentToHomogeneous : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y] (p : X → Y) (q : Y → X),
    IsMetricContinuum X → IsHomogeneousSpace X → IsMetricContinuum Y →
    Continuous p → IsOpenMap p → Surjective p →
    Continuous q → IsOpenMap q → Surjective q →
    ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ a b : Y, dist a b < δ →
      ∃ f : Y → Y, Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
        f a = b ∧ ∀ y : Y, dist (f y) y ≤ ε

/-- Cook's Problem 153 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 153, p.
389; Type A (ZFC)]. If a metric continuum `M` admits a continuous surjection `f : M → M` such that
`M` is irreducible between `x` and `f(x)` for every `x`, must `M` admit an essential continuous map
onto `S¹`? -/
def CookIrreducibleBetweenPointAndImageEssentialCircleMap : Prop :=
  ∀ (M : Type) [TopologicalSpace M] (f : M → M),
    IsMetricContinuum M → Continuous f → Surjective f →
    (∀ x : M, IsIrreducibleBetween x (f x)) →
    ∃ g : M → Circle, IsEssentialCircleMap g

/-- Krasinkiewicz's Problem 155 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 155, p. 389; Type A (ZFC)]. Is every planar dendroid weakly chainable? -/
def KrasinkiewiczPlanarDendroidsWeaklyChainable : Prop :=
  ∀ X : Set (ℝ × ℝ), IsDendroid ↥X → IsWeaklyChainableContinuum ↥X

/-- Krasinkiewicz's Problem 155 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 155, p. 389; Type A (ZFC)]. Is every arcwise connected planar metric continuum weakly
chainable? -/
def KrasinkiewiczPlanarArcwiseConnectedWeaklyChainable : Prop :=
  ∀ X : Set (ℝ × ℝ), IsMetricContinuum ↥X → ArcConnectedSpace ↥X →
    IsWeaklyChainableContinuum ↥X

/-- Krasinkiewicz's Problem 158 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
158, p. 389; Type A (ZFC)]. If `ℝ²` admits a continuous decomposition whose fibers are all
homeomorphic to a nondegenerate continuum `X`, must `X` be homeomorphic to the pseudo-arc? -/
def KrasinkiewiczContinuousPlaneDecompositionMustBePseudoArc : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (π : ℝ × ℝ → Y),
    IsMetricContinuum X → IsContinuousDecomposition π →
    (∀ y : Y, Nonempty (↥(π ⁻¹' {y}) ≃ₜ X)) →
    Nonempty (X ≃ₜ TopologyByExample.PseudoArcConstruction.Space)

/-- Krasinkiewicz's Problem 160 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
160, p. 389; Type A (ZFC)]. If the cone over a metric continuum `X` embeds into `ℝ³`, must `X`
embed into `S²`? -/
def KrasinkiewiczConeInRThreeImpliesEmbedsSTwo : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∃ e : ConeSpace X → (Fin 3 → ℝ), IsEmbedding e) →
    ∃ e : X → ↥twoSphereSet, IsEmbedding e

/-- Bellamy's Problem 162 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 162, p.
390; Type A (ZFC)]. If Jones's set function `T` is continuous on a compact Hausdorff continuum `S`,
must `{T({p}) | p ∈ S}` be a continuous decomposition with locally connected quotient? -/
def BellamyContinuousJonesTContinuousDecompositionLocallyConnected : Prop :=
  ∀ (S : Type) [TopologicalSpace S], IsContinuum S → IsJonesTContinuous S →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (π : S → Y),
      IsContinuousDecomposition π ∧ LocallyConnectedSpace Y ∧
      ∀ p : S, π ⁻¹' {π p} = JonesT ({p} : Set S)

/-- Bellamy's Problem 163 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 163, p.
390; Type A (ZFC)]. If Jones's set function `T` is continuous on a compact Hausdorff continuum `S`
and `T({p})` has nonempty interior for some `p ∈ S`, must `S` be indecomposable? -/
def BellamyContinuousJonesTNonemptyInteriorIndecomposable : Prop :=
  ∀ (S : Type) [TopologicalSpace S], IsContinuum S → IsJonesTContinuous S →
    (∃ p : S, (interior (JonesT ({p} : Set S))).Nonempty) →
    IsIndecomposableContinuum S

/-- Jones's Problem 165 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 165, p.
390; Type A (ZFC)]. If `X` and `Y` are indecomposable continua and `W ⊆ X × Y` is a subcontinuum
with nonempty interior, must `T(W) = X × Y`? -/
def JonesProductIndecomposableSubcontinuumNonemptyInteriorFullT : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsIndecomposableContinuum X → IsIndecomposableContinuum Y →
    ∀ W : Set (X × Y), IsCompact W → IsConnected W → (interior W).Nonempty →
      JonesT W = univ

/-- Bellamy's Problem 166 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
166, p. 390; Type A (ZFC)]. If `X` is a metric continuum, `p ∈ X`, and `β(X \ {p}) \ (X \ {p})` is
an indecomposable continuum, must `X` be connected im kleinen at `p`? -/
def BellamyPuncturedStoneCechIndecomposableLocallyConnectedAtPoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X), IsMetricContinuum X →
    IsIndecomposableContinuum ↥((range (stoneCechUnit : ↥(({p} : Set X)ᶜ) →
      StoneCech ↥(({p} : Set X)ᶜ)))ᶜ) →
    IsConnectedImKleinenAt p

/-- Bellamy's Problem 166 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
166, p. 390; Type A (ZFC)]. If `X` is a metric continuum, `p ∈ X`, and `β(X \ {p}) \ (X \ {p})` is
an indecomposable continuum, must `X = M ∪ K` where `M` is compact missing `p` and `K` is a
subcontinuum irreducible between some `q` and `p`? -/
def BellamyPuncturedStoneCechIndecomposableIrreducibleDecomposition : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X), IsMetricContinuum X →
    IsIndecomposableContinuum ↥((range (stoneCechUnit : ↥(({p} : Set X)ᶜ) →
      StoneCech ↥(({p} : Set X)ᶜ)))ᶜ) →
    ∃ (M K : Set X) (q : X) (hq : q ∈ K) (hp : p ∈ K),
      IsCompact M ∧ p ∉ M ∧ IsCompact K ∧ IsConnected K ∧ M ∪ K = univ ∧
      IsIrreducibleBetween (⟨q, hq⟩ : ↥K) ⟨p, hp⟩

/-- Bellamy's Problem 167 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 167, p.
390; Type A (ZFC)]. If `M` is a noncompact `n`-manifold (`n ≥ 2`) admitting no Hausdorff two-point
compactification, must `βM \ M` be an aposyndetic continuum? -/
def BellamyNoncompactManifoldNoTwoPointCompactificationAposyndeticRemainder : Prop :=
  ∀ (n : ℕ), 2 ≤ n → ∀ (M : Type) [TopologicalSpace M],
    IsTopologicalNManifold n M → ¬ CompactSpace M →
    (¬ ∃ (K : Type) (_ : TopologicalSpace K) (e : M → K),
      CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ Dense (range e) ∧
      ((range e)ᶜ).Finite ∧ ((range e)ᶜ).ncard = 2) →
    IsAposyndeticContinuum ↥((range (stoneCechUnit : M → StoneCech M))ᶜ)

/-- Cook's Problem 172 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 172, p.
391; Type A (ZFC)]. Does there exist a metric continuum `M` such that no monotone continuous image
of `M` contains a nondegenerate chainable subcontinuum? -/
def CookNoMonotoneImageContainsChainableContinuum : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M), IsMetricContinuum M ∧
    ∀ (Y : Type) [MetricSpace Y] (f : M → Y), IsMonotoneMap f →
      ∀ K : Set Y, IsCompact K → IsConnected K → K.Nontrivial → ¬ IsChainableContinuum ↥K

/-- Minc's Problem 179 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 179, p.
392; Type A (ZFC)]. Does there exist a weakly chainable planar tree-like continuum having a
subcontinuum that is not weakly chainable? -/
def MincPlanarWeaklyChainableTreeLikeNonWeaklyChainableSubcontinuum : Prop :=
  ∃ X : Set (ℝ × ℝ), IsTreeLikeContinuum ↥X ∧ IsWeaklyChainableContinuum ↥X ∧
    ∃ K : Set ↥X, IsCompact K ∧ IsConnected K ∧ K.Nontrivial ∧
      ¬ IsWeaklyChainableContinuum ↥K

/-- Ohsuda's Problem 181 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 181, p.
392; Type A (ZFC)]. If an arcwise connected metric continuum `X` has a free arc and every nonempty
closed subset is the fixed-point set of a monotone surjection `X → X`, must `X` be homeomorphic to
`S¹`? -/
def OhsudaArcwiseConnectedFreeArcMonotoneFixedSetIsCircle : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → ArcConnectedSpace X →
    (∃ e : unitInterval → X, IsEmbedding e ∧
      IsOpen (e '' {t : unitInterval | 0 < (t : ℝ) ∧ (t : ℝ) < 1})) →
    (∀ A : Set X, IsClosed A → A.Nonempty →
      ∃ f : X → X, IsMonotoneMap f ∧ {x : X | f x = x} = A) →
    Nonempty (X ≃ₜ Circle)

/-- Lelek's Problem 182 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
182, p. 392; Type A (ZFC)]. If `T' ⊆ T` is a subtree of a metric finite tree `T`, must `σ*(T) ≥
w(T') / 2`? -/
def LelekTreeSurjectiveSpanAtLeastHalfSubtreeWidth : Prop :=
  ∀ (T : Type) [MetricSpace T] (T' : Set T),
    IsFiniteTree T → IsFiniteTree ↥T' →
    ∀ a : ℝ, 0 < a → HasWidthGe ↥T' a →
      ∀ δ : ℝ, 0 < δ → δ < a / 2 → HasSurjSpanGe T δ

/-- Lelek's Problem 182 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
182, p. 392; Type A (ZFC)]. If `T' ⊆ T` is a subcontinuum of a metric continuum `T`, must `σ*(T) ≥
w(T') / 2`? -/
def LelekContinuumSurjectiveSpanAtLeastHalfSubcontinuumWidth : Prop :=
  ∀ (T : Type) [MetricSpace T] (T' : Set T),
    IsMetricContinuum T → IsCompact T' → IsConnected T' → T'.Nonempty →
    ∀ a : ℝ, 0 < a → HasWidthGe ↥T' a →
      ∀ δ : ℝ, 0 < δ → δ < a / 2 → HasSurjSpanGe T δ

/-- Iliadis's Problem 183 (countable case) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 183, p. 392; Type A (ZFC)]. For every countable Hausdorff space `R`, does there exist a
nondegenerate countable Hausdorff space `X` such that every continuous map `X → R` is constant? -/
def IliadisCountableHausdorffRMonolithicSpace : Prop :=
  ∀ (R : Type) [TopologicalSpace R], Countable R → T2Space R →
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ Countable X ∧ T2Space X ∧
      ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y

/-- Iliadis's Problem 183 (second-countable case) [cook-ingram-kuperberg-lelek-minc-1995-continua,
Houston Problem 183, p. 392; Type A (ZFC)]. For every second-countable Hausdorff space `R`, does
there exist a nondegenerate second-countable Hausdorff space `X` such that every continuous map `X
→ R` is constant? -/
def IliadisSecondCountableHausdorffRMonolithicSpace : Prop :=
  ∀ (R : Type) [TopologicalSpace R], SecondCountableTopology R → T2Space R →
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ SecondCountableTopology X ∧ T2Space X ∧
      ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y

/-- Iliadis's Problem 183 (Moore case) [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston
Problem 183, p. 392; Type A (ZFC)]. For every Moore space `R`, does there exist a nondegenerate
Moore space `X` such that every continuous map `X → R` is constant? -/
def IliadisMooreRMonolithicSpace : Prop :=
  ∀ (R : Type) [TopologicalSpace R], IsMooreSpace R →
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ IsMooreSpace X ∧
      ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y

/-- Dębski's Problem 187 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 187, p.
392; Type A (ZFC)]. Between inverse limits `P, Q` of `[0, 1]` with open surjective bonding maps,
does a continuous surjection `f : P → Q` satisfy Dębski's approximability condition if and only if
`f` is confluent? -/
def DebskiApproximableCoincidesWithConfluentOpenIntervalLimits : Prop :=
  ∀ (a b : ℕ → unitInterval → unitInterval),
    (∀ n, Continuous (a n) ∧ IsOpenMap (a n) ∧ Surjective (a n)) →
    (∀ n, Continuous (b n) ∧ IsOpenMap (b n) ∧ Surjective (b n)) →
    let P := {x : ℕ → unitInterval // ∀ n, a n (x (n + 1)) = x n}
    let Q := {y : ℕ → unitInterval // ∀ n, b n (y (n + 1)) = y n}
    ∀ f : P → Q, Continuous f → Surjective f →
      ((∀ j : ℕ, ∃ g : ℕ → unitInterval → unitInterval,
        (∀ i, Continuous (g i) ∧ IsOpenMap (g i)) ∧
        ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ i ≥ N, ∀ x : P,
          dist (g i (x.val i)) ((f x).val j) < ε) ↔ IsConfluentMap f)

/-- Ingram's Problem 188 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 188, p.
393; Type A (ZFC)]. Is every metric continuum of span zero continuously ray extendable? -/
def IngramSpanZeroContinuouslyRayExtendable : Prop :=
  ∀ (M : Type) [MetricSpace M],
    IsMetricContinuum M → HasSpanZero M → IsContinuouslyRayExtendable M

/-- Lelek's Problem 189 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 189, p.
393; Type A (ZFC)]. Does every strongly infinite-dimensional Polish space contain a totally
disconnected, hereditarily strongly infinite-dimensional `G_δ` subspace? -/
def LelekStronglyInfDimPolishContainsTotallyDisconnectedHsidGDelta : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    PolishSpace X → ¬ IsWeaklyInfiniteDimensional X →
    ∃ G : Set X, G.Nonempty ∧ IsGδ G ∧ TotallyDisconnectedSpace ↥G ∧ IsHereditarilyStronglyInfDim ↥G

/-- Krasinkiewicz's Problem 190 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
190, p. 393; Type A (ZFC)]. If `A ⊆ ℝ^n` (`n ≥ 3`) has `dim(A) ≤ n - 2`, can any two points of `ℝ^n
\ A` be joined by a 1-dimensional continuum inside `ℝ^n \ A`? -/
def KrasinkiewiczCodimensionTwoComplementOneDimContinuum : Prop :=
  ∀ (n : ℕ), 3 ≤ n → ∀ A : Set (Fin n → ℝ), CoveringDimLe (n - 2) ↥A →
    ∀ x y : Fin n → ℝ, x ∉ A → y ∉ A →
      ∃ K : Set (Fin n → ℝ), K ⊆ Aᶜ ∧ IsCompact K ∧ IsConnected K ∧
        x ∈ K ∧ y ∈ K ∧ CoveringDimLe 1 ↥K

/-- Krasinkiewicz's Problem 191 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem
191, p. 393; Type A (ZFC)]. For every `A ⊆ ℝ^n` of dimension `k < n`, does there exist `B ⊇ A` in
`ℝ^n` with `dim(B) = k` and `dim(ℝ^n \ B) = n - k - 1`? -/
def KrasinkiewiczEuclideanDimensionComplementTightEnlargement : Prop :=
  ∀ (n k : ℕ), k < n → ∀ A : Set (Fin n → ℝ),
    CoveringDimLe k ↥A → (0 < k → ¬ CoveringDimLe (k - 1) ↥A) →
    ∃ B : Set (Fin n → ℝ), A ⊆ B ∧ CoveringDimLe k ↥B ∧
      (0 < k → ¬ CoveringDimLe (k - 1) ↥B) ∧
      CoveringDimLe (n - k - 1) ↥Bᶜ ∧
      (0 < n - k - 1 → ¬ CoveringDimLe (n - k - 2) ↥Bᶜ)

/-- Kato's Problem 198 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 198, p.
394; Type A (ZFC)]. Is weak chainability a Whitney property? -/
def KatoWeakChainabilityIsWhitneyProperty : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (μ : SubcontinuumHyperspace X → ℝ),
    IsWeaklyChainableContinuum X → IsWhitneyMap μ →
    ∀ t : ℝ, 0 < t →
      (∃ K : SubcontinuumHyperspace X, K.val.val = univ ∧ t < μ K) →
      IsWeaklyChainableContinuum ↥(μ ⁻¹' {t})

/-- Lelek's Problem 201 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 201, p.
394; Type A (ZFC)]. Does every metric simple closed curve `C` satisfy `σ(C) = σ₀(C)`? -/
def LelekSimpleClosedCurveSpanEqualsSemiSpan : Prop :=
  ∀ (C : Type) [MetricSpace C], Nonempty (C ≃ₜ Circle) →
    ∀ ε : ℝ, 0 < ε → HasSemiSpanGe C ε →
      ∀ δ : ℝ, 0 < δ → δ < ε → HasSpanGe C δ

/-- Tymchatyn's Problem 202 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 202,
p. 395; Type A (ZFC)]. Does every connected separable metrizable hereditarily locally connected
space satisfy `dim(X) ≤ 1`? -/
def TymchatynSeparableMetricHlcDimAtMostOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    SeparableSpace X → MetrizableSpace X → ConnectedSpace X →
    IsHereditarilyLocallyConnected X → CoveringDimLe 1 X

/-- Tymchatyn's Problem 205 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 205,
p. 395; Type A (ZFC)]. If a separable metrizable space `X` satisfies condition `(R₂)` after
deleting some countable subset `C`, must `dim(X) ≤ 1`? -/
def TymchatynConditionRTwoModuloCountableDimAtMostOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (C : Set X),
    SeparableSpace X → MetrizableSpace X → C.Countable → SatisfiesConditionR2 ↥Cᶜ →
    CoveringDimLe 1 X

/-- Nikiel's Problem 207 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 207, p.
395; Type A (ZFC)]. For `n ≥ 2`, is every `n`-dimensional Peano continuum an inverse limit of
`n`-dimensional finite polyhedra with monotone surjective bonding maps? -/
def NikielNDimPeanoInverseLimitMonotonePolyhedra : Prop :=
  ∀ (n : ℕ), 2 ≤ n → ∀ (X : Type) [TopologicalSpace X],
    IsPeanoContinuum X → CoveringDimLe n X → ¬ CoveringDimLe (n - 1) X →
    ∃ (P : ℕ → Type) (_ : ∀ k, TopologicalSpace (P k)) (f : ∀ k, P (k + 1) → P k),
      (∀ k, IsFiniteNPolyhedron n (P k) ∧ IsMonotoneMap (f k)) ∧
      Nonempty (X ≃ₜ {x : ∀ k, P k // ∀ k, f k (x (k + 1)) = x k})

/-- Nikiel's Problem 212 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 212, p.
396; Type A (ZFC)]. In a separable, zero-dimensional, compact monotonically normal space, must
every null family of pairwise disjoint closed sets contain at most countably many sets of size at
least `3`? -/
def NikielSeparableZeroDimCompactMnNullFamilyCountableTriples : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    SeparableSpace X → SmallInductiveDimLe 0 X → CompactSpace X → T2Space X →
    IsMonotonicallyNormal X →
    ∀ C : Set (Set X), (∀ F ∈ C, IsClosed F) → C.PairwiseDisjoint id → IsNullFamily C →
      {F ∈ C | (3 : Cardinal.{0}) ≤ #F}.Countable

/-- Nikiel's Problem 213 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 213, p.
396; Type A (ZFC)]. Does every dendron `X` embed into the subcontinuum hyperspace `C(Y)` of some
hereditarily indecomposable Hausdorff continuum `Y`? -/
def NikielDendronEmbedsInHyperspaceOfHiHausdorffContinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendron X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → SubcontinuumHyperspace Y),
      IsHereditarilyIndecomposable Y ∧ IsEmbedding e

/-- Lelek's Problem 215 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 215, p.
397; Type A (ZFC)]. Does there exist a positive integer `n` and a continuous at-most-`n`-to-1 map
from `[0, 1]` into a metric space that is not finitely linear? -/
def LelekAtMostNToOneIntervalMapNotFinitelyLinear : Prop :=
  ∃ (n : ℕ) (Y : Type) (_ : TopologicalSpace Y) (f : unitInterval → Y),
    0 < n ∧ MetrizableSpace Y ∧ Continuous f ∧
    (∀ y : Y, (f ⁻¹' {y}).Finite ∧ (f ⁻¹' {y}).ncard ≤ n) ∧
    ¬ IsFinitelyLinear f

/-- Lelek's Problem 216 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 216, p.
397; Type A (ZFC)]. Does there exist a (not necessarily continuous) monotone retraction `r : D² →
S¹` for which all but finitely many points of `S¹` are values of continuity? -/
def LelekMonotoneRetractionDiskToCircleAlmostEverywhereValueContinuous : Prop :=
  ∃ r : ↥closedTwoDiskSet → ↥unitCirclePlaneSet,
    (∀ y : ↥unitCirclePlaneSet, r ⟨y.val, le_of_eq y.property⟩ = y) ∧
    (∀ y : ↥unitCirclePlaneSet, IsConnected (r ⁻¹' {y})) ∧
    {y : ↥unitCirclePlaneSet | ¬ ∀ (ys : ℕ → ↥unitCirclePlaneSet) (xs : ℕ → ↥closedTwoDiskSet)
      (x : ↥closedTwoDiskSet),
      Tendsto ys atTop (𝓝 y) → (∀ n, r (xs n) = ys n) →
      MapClusterPt x atTop xs → r x = y}.Finite

/-- Lelek's Problem 216 with continuum fibres (follow-up to
`LelekMonotoneRetractionDiskToCircleAlmostEverywhereValueContinuous`)
[cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 216, p. 397; Type A (ZFC)].
Does there exist a (not necessarily continuous) monotone retraction `r : D² → S¹`, each of whose
fibres `r⁻¹(y)` is a continuum (closed and connected), for which all but finitely many points of
`S¹` are values of continuity? -/
def LelekMonotoneRetractionDiskToCircleContinuumFibresAlmostEverywhereValueContinuous : Prop :=
  ∃ r : ↥closedTwoDiskSet → ↥unitCirclePlaneSet,
    (∀ y : ↥unitCirclePlaneSet, r ⟨y.val, le_of_eq y.property⟩ = y) ∧
    (∀ y : ↥unitCirclePlaneSet, IsClosed (r ⁻¹' {y}) ∧ IsConnected (r ⁻¹' {y})) ∧
    {y : ↥unitCirclePlaneSet | ¬ ∀ (ys : ℕ → ↥unitCirclePlaneSet) (xs : ℕ → ↥closedTwoDiskSet)
      (x : ↥closedTwoDiskSet),
      Tendsto ys atTop (𝓝 y) → (∀ n, r (xs n) = ys n) →
      MapClusterPt x atTop xs → r x = y}.Finite

/-- Lelek's Problem 217 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 217, p.
397; Type A (ZFC)]. For every `n ≥ 3`, do there exist a finite-dimensional separable metric space
`X` and a finite-dimensional metric compactification `cX` such that every metric compactification
`dX` followed by `cX` satisfies `dim(dX) ≥ n + dim(X)`? -/
def LelekCompactificationDimensionJumpAtLeastN : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    ∃ (X cX : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace cX)
      (c : X → cX) (k m : ℕ),
      SeparableSpace X ∧ MetrizableSpace X ∧ CoveringDimLe k X ∧
      (0 < k → ¬ CoveringDimLe (k - 1) X) ∧
      CompactSpace cX ∧ MetrizableSpace cX ∧ CoveringDimLe m cX ∧
      IsEmbedding c ∧ Dense (range c) ∧
      ∀ (dX : Type) [TopologicalSpace dX] (d : X → dX),
        CompactSpace dX → MetrizableSpace dX → IsEmbedding d → Dense (range d) →
        (∃ f : cX → dX, Continuous f ∧ ∀ x : X, f (c x) = d x) →
        ¬ CoveringDimLe (n + k - 1) dX

/-- Lelek's Problem 218 [cook-ingram-kuperberg-lelek-minc-1995-continua, Houston Problem 218, p.
397; Type A (ZFC)]. If a continuous map `f : [0, 1]³ → Y` into a metric space has all of its
nondegenerate fibers contained in a countable union of affine planes in `ℝ³`, must `dim(f([0, 1]³))
≥ 3`? -/
def LelekThreeCubeMapNondegenerateFibersInCountablePlanes : Prop :=
  ∀ (a b c d : ℕ → ℝ) (Y : Type) [TopologicalSpace Y] (f : (Fin 3 → unitInterval) → Y),
    MetrizableSpace Y → (∀ n, a n ≠ 0 ∨ b n ≠ 0 ∨ c n ≠ 0) → Continuous f →
    (∀ y : Y, (f ⁻¹' {y}).Nontrivial → ∀ x ∈ f ⁻¹' {y},
      ∃ n : ℕ, a n * (x 0 : ℝ) + b n * (x 1 : ℝ) + c n * (x 2 : ℝ) = d n) →
    ¬ CoveringDimLe 2 ↥(range f)


/-! ## Section 4: Survey Chapters of *Continua* (1995) and Nadler's *Continuum Theory* (1992) -/

/-- Aarts–Oversteegen Question 20 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 1, Question
20, p. 10; Type A (ZFC)]. For any two irrational slopes `α, β ∈ ℝ \ ℚ`, are the corresponding
irrational flow orbits on the 2-torus `S¹ × S¹` homeomorphic? -/
def AartsOversteegenIrrationalTorusFlowOrbitsHomeomorphic : Prop :=
  ∀ α β : ℝ, (∀ q : ℚ, (q : ℝ) ≠ α) → (∀ q : ℚ, (q : ℝ) ≠ β) →
    Nonempty (↥(range (fun t : ℝ => (Circle.exp t, Circle.exp (α * t)))) ≃ₜ
      ↥(range (fun t : ℝ => (Circle.exp t, Circle.exp (β * t)))))

/-- Aarts–Oversteegen Question 28 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 1, Question
28, p. 12; Type A (ZFC)]. Does there exist a homogeneous separable metrizable continuous bijective
image of `ℝ` that is not a matchbox manifold? -/
def AartsOversteegenHomogeneousRealCurveNotMatchboxManifold : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (f : ℝ → X),
    SeparableSpace X ∧ MetrizableSpace X ∧ IsHomogeneousSpace X ∧
    Continuous f ∧ Bijective f ∧ ¬ IsMatchboxManifold X

/-- Bellamy's Question [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 3, p. 34; Type A
(ZFC)]. If a uniquely arcwise connected metric continuum `X` admits a fixed-point-free continuous
self-map `f`, must `X` contain an `f`-invariant pathwise indecomposable subcontinuum? -/
def BellamyUniquelyArcwiseConnectedInvariantPathwiseIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (f : X → X),
    IsUniquelyArcwiseConnected X → Continuous f → (∀ x : X, f x ≠ x) →
    ∃ M : Set X, IsCompact M ∧ IsConnected M ∧ M.Nontrivial ∧
      IsPathwiseIndecomposable ↥M ∧ f '' M ⊆ M

/-- Bellamy's Question [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 3, p. 34; Type A
(ZFC)]. Does every weakly chainable uniquely arcwise connected metric continuum have the
fixed-point property? -/
def BellamyWeaklyChainableUniquelyArcwiseConnectedFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsWeaklyChainableContinuum X → IsUniquelyArcwiseConnected X → HasFixedPointProperty X

/-- Bellamy's Question (general maps) [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 3, p.
34; Type A (ZFC)]. Does every nonseparating plane continuum with nonempty interior in `ℝ²` have the
fixed-point property? -/
def BellamyNonseparatingPlaneWithInteriorFpp : Prop :=
  ∀ K : Set (ℝ × ℝ), IsNonseparatingPlaneContinuum K → (interior K).Nonempty →
    HasFixedPointProperty ↥K

/-- Bellamy's Question (homeomorphisms) [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 3, p.
34; Type A (ZFC)]. Does every nonseparating plane continuum with nonempty interior in `ℝ²` have the
fixed-point property for homeomorphisms? -/
def BellamyNonseparatingPlaneWithInteriorHomeoFpp : Prop :=
  ∀ K : Set (ℝ × ℝ), IsNonseparatingPlaneContinuum K → (interior K).Nonempty →
    HasFixedPointPropertyForHomeos ↥K

/-- Bellamy's Question (open maps) [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 3, p. 34;
Type A (ZFC)]. Does every open continuous self-map of a nonseparating plane continuum with nonempty
interior in `ℝ²` have a fixed point? -/
def BellamyNonseparatingPlaneWithInteriorOpenMapFpp : Prop :=
  ∀ K : Set (ℝ × ℝ), IsNonseparatingPlaneContinuum K → (interior K).Nonempty →
    ∀ f : ↥K → ↥K, Continuous f → IsOpenMap f → ∃ x : ↥K, f x = x

/-- Martin's Problem [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 4, §6.4, p. 78; Type A
(ZFC)]. Does every compact metrizable ANR have the complete invariance property (CIP)? -/
def MartinCompactMetrizableAnrHasCip : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsCompactMetrizableAnr X → HasCompleteInvarianceProperty X

/-- Chigogidze–Kawamura–Tymchatyn Problem 6.4.3 [cook-ingram-kuperberg-lelek-minc-1995-continua,
Ch. 4, Problem 6.4.3, p. 78; Type A (ZFC)]. Does the Menger universal curve `μ¹` have CIPH (every
nonempty closed subset is the fixed-point set of a self-homeomorphism)? -/
def ChigogidzeKawamuraTymchatynMengerUniversalCurveHasCiph : Prop :=
  HasCiph ↥mengerCurveSet

/-- Nadler–Ward Question 1 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath), Question
1, p. 90; Type A (ZFC)]. Is no tree-like metric continuum the continuous image of a metric
continuum under an exactly 2-to-1 map? -/
def NadlerWardNoTreeLikeExactlyTwoToOneImage : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsMetricContinuum X → IsTreeLikeContinuum Y → Continuous f → ¬ IsExactlyKToOne 2 f

/-- Heath's Question 2 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath),
Question 2, p. 90; Type A (ZFC)]. Is every non-tree-like metric continuum the continuous image of
some metric continuum under an exactly 2-to-1 map? -/
def HeathEveryNonTreeLikeIsExactlyTwoToOneImage : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsMetricContinuum Y → ¬ IsTreeLikeContinuum Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      IsMetricContinuum X ∧ Continuous f ∧ IsExactlyKToOne 2 f

/-- Heath's Question 2 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath),
Question 2, p. 90; Type A (ZFC)]. Does every non-tree-like metric continuum admit either a 2-fold
covering map from a metric continuum or an exactly 2-to-1 continuous retraction from a metric
continuum? -/
def HeathEveryNonTreeLikeTwoToOneRetractionOrDoubleCover : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsMetricContinuum Y → ¬ IsTreeLikeContinuum Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      IsMetricContinuum X ∧ Continuous f ∧ IsExactlyKToOne 2 f ∧
      (IsKFoldCoveringMap 2 f ∨ ∃ s : Y → X, Continuous s ∧ ∀ y : Y, f (s y) = y)

/-- Heath's Question 5 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath), Question 5,
p. 91; Type A (ZFC)]. For `k ≥ 2`, if two subcontinua `Y₁, Y₂` meeting at a single point are each
exactly `k`-to-1 continuous images of dendrites, must `Y₁ ∪ Y₂` be an exactly `k`-to-1 continuous
image of a dendrite? -/
def HeathWedgeOfKToOneDendriteImagesIsKToOneDendriteImage : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ (Y : Type) [TopologicalSpace Y] (Y₁ Y₂ : Set Y) (p : Y),
    IsMetricContinuum Y → IsCompact Y₁ → IsConnected Y₁ →
    IsCompact Y₂ → IsConnected Y₂ → Y₁ ∪ Y₂ = univ → Y₁ ∩ Y₂ = {p} →
    (∃ (D₁ : Type) (_ : TopologicalSpace D₁) (f₁ : D₁ → ↥Y₁),
      DendriteSpace D₁ ∧ Continuous f₁ ∧ IsExactlyKToOne k f₁) →
    (∃ (D₂ : Type) (_ : TopologicalSpace D₂) (f₂ : D₂ → ↥Y₂),
      DendriteSpace D₂ ∧ Continuous f₂ ∧ IsExactlyKToOne k f₂) →
    ∃ (D : Type) (_ : TopologicalSpace D) (f : D → Y),
      DendriteSpace D ∧ Continuous f ∧ IsExactlyKToOne k f

/-- Heath's Question 6 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath), Question 6,
p. 91; Type A (ZFC)]. Do there exist a metric continuum `Y` and integers `k, m ≥ 2` such that `Y`
is an exactly `k`-to-1 continuous image of a dendrite but not an exactly `m`-to-1 continuous image
of any dendrite? -/
def HeathKToOneDendriteImagesDependOnK : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (k m : ℕ),
    IsMetricContinuum Y ∧ 2 ≤ k ∧ 2 ≤ m ∧
    (∃ (D : Type) (_ : TopologicalSpace D) (f : D → Y),
      DendriteSpace D ∧ Continuous f ∧ IsExactlyKToOne k f) ∧
    ¬ ∃ (D : Type) (_ : TopologicalSpace D) (f : D → Y),
      DendriteSpace D ∧ Continuous f ∧ IsExactlyKToOne m f

/-- Heath's Question 7 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath), Question 7,
p. 92; Type A (ZFC)]. Does there exist an indecomposable chainable metric continuum admitting an
exactly 2-to-1 continuous map onto a metric continuum? -/
def HeathIndecomposableArcLikeAdmitsExactlyTwoToOneMap : Prop :=
  ∃ (X Y : Type) (_ : MetricSpace X) (_ : TopologicalSpace Y) (f : X → Y),
    IsChainableContinuum X ∧ IsIndecomposableContinuum X ∧ IsMetricContinuum Y ∧
    Continuous f ∧ IsExactlyKToOne 2 f

/-- Mioduszewski–Heath Question 8 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath),
Question 8, p. 92; Type A (ZFC)]. Does the pseudo-arc admit an exactly 2-to-1 continuous map onto
some metric continuum? -/
def MioduszewskiPseudoArcAdmitsExactlyTwoToOneMap : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y)
      (f : TopologyByExample.PseudoArcConstruction.Space → Y),
    IsMetricContinuum Y ∧ Continuous f ∧ IsExactlyKToOne 2 f

/-- Heath's Question 9 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath), Question 9,
p. 92; Type A (ZFC)]. Do there exist a metric continuum `X` and an integer `k ≥ 3` such that `X`
admits no exactly `k`-to-1 continuous map onto any metric continuum? -/
def HeathContinuumWithoutExactlyKToOneMap : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (k : ℕ),
    IsMetricContinuum X ∧ 3 ≤ k ∧
    ∀ (Y : Type) [TopologicalSpace Y] (f : X → Y),
      IsMetricContinuum Y → Continuous f → ¬ IsExactlyKToOne k f

/-- Heath's Question 11 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath), Question
11, p. 95; Type A (ZFC)]. Does there exist an exactly 2-to-1 function with only finitely many
points of discontinuity from the Knaster buckethandle continuum onto a metric continuum? -/
def HeathKnasterBuckethandleFinitelyDiscontinuousTwoToOne : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : TopologyByExample.BucketHandle.Space → Y),
    IsMetricContinuum Y ∧ IsExactlyKToOne 2 f ∧
    {x : TopologyByExample.BucketHandle.Space | ¬ ContinuousAt f x}.Finite

/-- Heath's Question 12 (part 1) [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath),
Question 12, p. 97; Type A (ZFC)]. For `k ≥ 3`, is every `k`-crisp map between metric continua a
`k`-fold covering map? -/
def HeathKCrispMapIsKFoldCoveringMap : Prop :=
  ∀ (k : ℕ), 3 ≤ k →
    ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      IsMetricContinuum X → IsMetricContinuum Y → IsKCrispMap k f → IsKFoldCoveringMap k f

/-- Heath's Question 12 (part 2) [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 5 (Heath),
Question 12, p. 97; Type A (ZFC)]. For `k ≥ 3`, does every `k`-fold covering map between metric
continua restrict to a `k`-crisp map over some nondegenerate subcontinuum of the target? -/
def HeathKFoldCoveringMapHasKCrispRestriction : Prop :=
  ∀ (k : ℕ), 3 ≤ k →
    ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      IsMetricContinuum X → IsMetricContinuum Y → IsKFoldCoveringMap k f →
      ∃ K : Set Y, IsCompact K ∧ IsConnected K ∧ K.Nontrivial ∧
        IsConnected (f ⁻¹' K) ∧
        IsKCrispMap k (fun x : ↥(f ⁻¹' K) => (⟨f x.val, x.property⟩ : ↥K))

/-- Mayer's Problem 22 conjecture [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 8 (Mayer),
Problem 22, pp. 151–152; Type A (ZFC)]. Are any two continuous decompositions of Lelek's fan
obtained by pairing two disjoint countably infinite dense subsets of endpoints homeomorphic? -/
def MayerLelekFanContinuousEndpointPairIdentificationUnique : Prop :=
  ∀ (L Y₁ Y₂ : Type) [TopologicalSpace L] [TopologicalSpace Y₁] [TopologicalSpace Y₂]
      (π₁ : L → Y₁) (π₂ : L → Y₂) (a₁ b₁ a₂ b₂ : ℕ → L),
    IsLelekFan L → IsContinuousDecomposition π₁ → IsContinuousDecomposition π₂ →
    Injective a₁ → Injective b₁ → Disjoint (range a₁) (range b₁) →
    Dense (range a₁) → Dense (range b₁) →
    (∀ n, IsArcEndpoint (a₁ n) ∧ IsArcEndpoint (b₁ n)) →
    (∀ x y : L, π₁ x = π₁ y ↔
      x = y ∨ ∃ n, (x = a₁ n ∧ y = b₁ n) ∨ (x = b₁ n ∧ y = a₁ n)) →
    Injective a₂ → Injective b₂ → Disjoint (range a₂) (range b₂) →
    Dense (range a₂) → Dense (range b₂) →
    (∀ n, IsArcEndpoint (a₂ n) ∧ IsArcEndpoint (b₂ n)) →
    (∀ x y : L, π₂ x = π₂ y ↔
      x = y ∨ ∃ n, (x = a₂ n ∧ y = b₂ n) ∨ (x = b₂ n ∧ y = a₂ n)) →
    Nonempty (Y₁ ≃ₜ Y₂)

/-- Mayer's Problem 22 conjecture for upper semicontinuous identifications (follow-up to
`MayerLelekFanContinuousEndpointPairIdentificationUnique`)
[cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 8 (Mayer), Problem 22, pp. 151–152; Type A
(ZFC)]. A decomposition of Lelek's fan that pairs the points of two disjoint countable dense sets
of endpoints is never continuous in the sense of an open quotient map: the saturation of a small
open neighbourhood of `a n` would be open, and would meet a small neighbourhood of `b n` in a
nonempty countable open set, which a nondegenerate continuum does not have. Here the quotient maps
are only required to be closed, that is, the
decompositions are upper semicontinuous with Hausdorff quotients: are any two such quotients
homeomorphic? -/
def MayerLelekFanUscEndpointPairIdentificationUnique : Prop :=
  ∀ (L Y₁ Y₂ : Type) [TopologicalSpace L] [TopologicalSpace Y₁] [TopologicalSpace Y₂]
      (π₁ : L → Y₁) (π₂ : L → Y₂) (a₁ b₁ a₂ b₂ : ℕ → L),
    IsLelekFan L →
    T2Space Y₁ → Continuous π₁ → IsClosedMap π₁ → Surjective π₁ →
    T2Space Y₂ → Continuous π₂ → IsClosedMap π₂ → Surjective π₂ →
    Injective a₁ → Injective b₁ → Disjoint (range a₁) (range b₁) →
    Dense (range a₁) → Dense (range b₁) →
    (∀ n, IsArcEndpoint (a₁ n) ∧ IsArcEndpoint (b₁ n)) →
    (∀ x y : L, π₁ x = π₁ y ↔
      x = y ∨ ∃ n, (x = a₁ n ∧ y = b₁ n) ∨ (x = b₁ n ∧ y = a₁ n)) →
    Injective a₂ → Injective b₂ → Disjoint (range a₂) (range b₂) →
    Dense (range a₂) → Dense (range b₂) →
    (∀ n, IsArcEndpoint (a₂ n) ∧ IsArcEndpoint (b₂ n)) →
    (∀ x y : L, π₂ x = π₂ y ↔
      x = y ∨ ∃ n, (x = a₂ n ∧ y = b₂ n) ∨ (x = b₂ n ∧ y = a₂ n)) →
    Nonempty (Y₁ ≃ₜ Y₂)

/-- Barge–Swanson Span Problem [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 11
(Barge–Swanson), p. 192; Type A (ZFC)]. Does every simple closed curve `Γ` in the Euclidean plane
have span equal to symmetric span (`σ(Γ) = s(Γ)`)? Span is measured in the Euclidean metric. -/
def BargeSwansonPlanarSimpleClosedCurveSpanEqualsSymmetricSpan : Prop :=
  ∀ Γ : Set (EuclideanSpace ℝ (Fin 2)), Nonempty (↥Γ ≃ₜ Circle) →
    ∀ ε : ℝ, 0 < ε → HasSpanGe ↥Γ ε →
      ∀ δ : ℝ, 0 < δ → δ < ε → HasSymSpanGe ↥Γ δ

/-- Bellamy's Question 1 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 12 (Bellamy), p. 194;
Type A (ZFC)]. Is the pseudo-circle invertible? -/
def BellamyPseudoCircleIsInvertible : Prop :=
  ∀ (X : Type) [MetricSpace X], IsPseudoCircle X → IsInvertibleSpace X

/-- Bellamy's Question 2 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 12 (Bellamy), p. 194;
Type A (ZFC)]. Does there exist an invertible hereditarily indecomposable metric continuum not
homeomorphic to the pseudo-arc? -/
def BellamyInvertibleHereditarilyIndecomposableNotPseudoArc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsHereditarilyIndecomposable X ∧ IsInvertibleSpace X ∧
    IsEmpty (X ≃ₜ TopologyByExample.PseudoArcConstruction.Space)

/-- Bellamy's Question 3 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 12 (Bellamy), p. 194;
Type A (ZFC)]. Is every invertible tree-like indecomposable metric continuum homeomorphic to the
pseudo-arc? -/
def BellamyPseudoArcOnlyInvertibleTreeLikeIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsTreeLikeContinuum X → IsIndecomposableContinuum X → IsInvertibleSpace X →
    Nonempty (X ≃ₜ TopologyByExample.PseudoArcConstruction.Space)

/-- Karno's Problem [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 18 (Karno), p. 263; Type A
(ZFC)]. For every indecomposable subcontinuum `X` of a closed surface `M`, do there exist an
indecomposable subcontinuum `Y ⊆ M` whose external composants are all strongly external and a
continuous surjection `f : Y → X` mapping the weakly internal composants of `Y` homeomorphically
onto the internal composants of `X`? -/
def KarnoSurfaceIndecomposableStronglyExternalModel : Prop :=
  ∀ (M : Type) [TopologicalSpace M] (X : Set M),
    IsClosedSurface M → IsCompact X → IsConnected X → IsIndecomposableContinuum ↥X →
    let IsExt (Z : Set M) (z : ↥Z) : Prop :=
      ∃ L : Set M, IsCompact L ∧ IsConnected L ∧
        (L ∩ ((Subtype.val : ↥Z → M) '' ComposantOf z)).Nonempty ∧
        (L \ Z).Nonempty ∧ ∃ w : ↥Z, Disjoint L ((Subtype.val : ↥Z → M) '' ComposantOf w)
    let IsStrExt (Z : Set M) (z : ↥Z) : Prop :=
      ∃ L : Set M, IsCompact L ∧ IsConnected L ∧
        (L ∩ ((Subtype.val : ↥Z → M) '' ComposantOf z)).Nonempty ∧
        (L \ Z).Nonempty ∧ IsConnected (L ∩ Z) ∧ L ∩ Z ≠ Z
    ∃ (Y : Set M) (f : ↥Y → ↥X),
      IsCompact Y ∧ IsConnected Y ∧ IsIndecomposableContinuum ↥Y ∧
      Continuous f ∧ Surjective f ∧
      (∀ y : ↥Y, IsExt Y y → IsStrExt Y y) ∧
      ∃ h : ↥{y : ↥Y | ¬ IsStrExt Y y} ≃ₜ ↥{x : ↥X | ¬ IsExt X x},
        ∀ y : ↥{y : ↥Y | ¬ IsStrExt Y y}, (h y).val = f y.val

/-- Kato's Question 3.6 [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 19 (Kato), Question
3.6, p. 273; Type A (ZFC)]. Does every continuum-wise expansive homeomorphism of a
positive-dimensional metric compactum admit a minimal set homeomorphic to the Cantor set? -/
def KatoContinuumWiseExpansiveCantorMinimalSet : Prop :=
  ∀ (X : Type) [MetricSpace X] (h : X ≃ₜ X),
    CompactSpace X → ¬ CoveringDimLe 0 X → IsContinuumWiseExpansive h →
    ∃ C : Set X, IsMinimalSetForHomeo h C ∧ Nonempty (↥C ≃ₜ (ℕ → Bool))

/-- Prajs's Question [cook-ingram-kuperberg-lelek-minc-1995-continua, Ch. 23 (Prajs), p. 305; Type
A (ZFC)]. Must every planar metric continuum containing an arc that is homogeneous with respect to
light confluent surjections be homeomorphic to `S¹`? -/
def PrajsPlanarArcLightConfluentHomogeneousIsCircle : Prop :=
  ∀ X : Set (ℝ × ℝ), IsMetricContinuum ↥X →
    (∃ e : unitInterval → ↥X, IsEmbedding e) →
    (∀ a b : ↥X, ∃ f : ↥X → ↥X, IsLightMap f ∧ IsConfluentMap f ∧ f a = b) →
    Nonempty (↥X ≃ₜ Circle)

/-- Nadler's Surjective Semi-Span Zero Problem [nadler-continuum-theory, Ch. XII, §4, p. 255; Type
A (ZFC)]. Does every metric continuum with zero surjective semi-span (`σ₀*(X) = 0`) have zero span
(`σ(X) = 0`)? -/
def NadlerZeroSurjectiveSemiSpanImpliesZeroSpan : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsMetricContinuum X → HasSurjSemiSpanZero X → HasSpanZero X

end TopologyByExample.OpenProblems.HoustonAndNadlerContinua
