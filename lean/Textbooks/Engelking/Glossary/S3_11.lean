module

public import Mathlib
public import Engelking.Glossary.S1_5
public import Engelking.Glossary.S3_1
public import Engelking.Glossary.S3_8

@[expose] public section

/-!
# Glossary for Engelking, Section 3.11 (Realcompact spaces)

Conventions (book pp. 220–225):

* A *realcompact space* is a Tychonoff space (`IsTychonoff`, S1_5, which includes `T₁`) with no Tychonoff
  extension `X̃` satisfying (RC1) and (RC2) (3.11.D.realcompact). The witness `X̃` lives in the universe of `X`
  (D6), as in S3_3.
* Realcompactness is *not* the same as Mathlib's notions; it is `Engelking.IsRealcompactSpace` (new).
* The Hewitt realcompactification `υX` (3.11.16) is packaged as the structure `Engelking.HewittRealcompactification`:
  its carrier is `Y`, its embedding is `c`, so `υX` is `H.Y` and the embedding `υ` is `H.c`, for `H` a
  `HewittRealcompactification X`. Uniqueness and property (iii) are theorems, not part of the glossary.
* `ℝ` is Mathlib's `ℝ`; `R^m` (Engelking's power of the real line, 3.11.3) is `RealPower m` with Mathlib's
  product topology. `D(𝔪)` is S3_1's `DiscreteSpace 𝔪`. `I` is `unitInterval`.
* The Čech–Stone compactification `βX` is not defined in this glossary; see the note on `βX` in the
  docs (use Mathlib's `StoneCech X` with `stoneCechUnit`).
* Covers, families and "countable subfamily" are unindexed `Set (Set X)` where the book leaves them unindexed (D1).
* Item ids refer to `items/3.11.json`.
-/

open Set Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Conditions (RC1), (RC2) and realcompact spaces (3.11.D.RC1-RC2, 3.11.D.realcompact) -/

/-- Engelking 3.11.D.RC1-RC2, (RC1): for a map `r : X → Y`, `r` is a homeomorphic embedding of `X` into `Y`
such that `r(X) ≠ cl r(X) = Y`; that is, `r(X)` is dense in `Y` and not closed in `Y`. -/
def IsRC1 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (r : X → Y) : Prop :=
  IsEmbedding r ∧ range r ≠ closure (range r) ∧ closure (range r) = univ

/-- Engelking 3.11.D.RC1-RC2, (RC2): for every continuous `f : X → ℝ` there is a continuous `f̃ : Y → ℝ` with
`f̃ ∘ r = f`. -/
def IsRC2 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (r : X → Y) : Prop :=
  ∀ f : X → ℝ, Continuous f → ∃ g : Y → ℝ, Continuous g ∧ g ∘ r = f

/-- Engelking 3.11.D.realcompact: `X` is a *realcompact space* if `X` is a Tychonoff space and there is no
Tychonoff space `X̃` (in the universe of `X`) together with a map `r : X → X̃` satisfying (RC1) and (RC2). -/
def IsRealcompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsTychonoff X ∧
    ¬ ∃ (Y : Type u) (τ : TopologicalSpace Y) (r : X → Y),
      @IsTychonoff Y τ ∧ @IsRC1 X Y _ τ r ∧ @IsRC2 X Y _ τ r

/-- Engelking 3.11.D.realcompact (bridge): a realcompact space is Tychonoff. -/
theorem IsRealcompactSpace.isTychonoff {X : Type u} [TopologicalSpace X] (h : IsRealcompactSpace X) :
    IsTychonoff X :=
  h.1

/-! ## The Hewitt realcompactification (3.11.D.i-ii, 3.11.16, 3.11.D.Hewitt-realcompactification) -/

/-- Engelking 3.11.D.Hewitt-realcompactification, with the conditions of 3.11.D.i-ii: a *Hewitt
realcompactification* of `X` is a realcompact space `Y` (the book's `υX`) together with a map `c : X → Y`
such that
* (i) `c` is a homeomorphic embedding with `cl (c(X)) = Y`;
* (ii) for every continuous `f : X → ℝ` there is a continuous `f̃ : Y → ℝ` with `f̃ ∘ c = f`.

The book's theorem 3.11.16 (existence and uniqueness up to homeomorphism for Tychonoff `X`) is not part of
this glossary. Given `H : HewittRealcompactification X`, the space `υX` is `H.Y` and the embedding `υ` is `H.c`. -/
structure HewittRealcompactification (X : Type u) [TopologicalSpace X] where
  /-- the space `υX` -/
  Y : Type u
  [top : TopologicalSpace Y]
  /-- `υX` is realcompact -/
  realcompact : IsRealcompactSpace Y
  /-- the map `υ : X → υX` -/
  c : X → Y
  /-- condition (i): `υ` is a homeomorphic embedding -/
  isEmbedding : IsEmbedding c
  /-- condition (i): `cl (υ(X)) = υX` -/
  dense : closure (range c) = univ
  /-- condition (ii): every continuous real-valued function on `X` extends over `υX` through `υ` -/
  extendsReal : ∀ f : X → ℝ, Continuous f → ∃ g : Y → ℝ, Continuous g ∧ g ∘ c = f

attribute [instance] HewittRealcompactification.top

/-! ## The family `𝒟₀(X)` of functionally closed sets (3.11.D.D0) -/

/-- Engelking 3.11.D.D0: `functionallyClosedFamily X` is the family `𝒟₀(X)` of all functionally closed
subsets of `X` (1.5.D.functionally-closed, `IsFunctionallyClosed`, S1_5). -/
def functionallyClosedFamily (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {A | IsFunctionallyClosed A}

/-- Engelking 3.8.D.countable-intersection-property, for an unindexed family `𝓕 : Set (Set X)` (D1): the family
`𝓕` is nonempty and every countable subfamily of `𝓕` has nonempty intersection. This is
`HasCountableIntersectionProperty` (S3_8) applied to the indexed family of members of `𝓕`. -/
def HasCountableIntersectionPropertySet {X : Type u} (𝓕 : Set (Set X)) : Prop :=
  HasCountableIntersectionProperty (fun A : 𝓕 => (A : Set X))

/-! ## Countably additive two-valued measures and non-measurable cardinals (3.11.D.two-valued-measure,
3.11.D.non-measurable) -/

/-- Engelking 3.11.D.two-valued-measure: a *countably additive two-valued measure* on a family `𝒜 : Set (Set X)`
is a function `μ : Set X → ℝ≥0∞` with `μ A ∈ {0, 1}` for each `A ∈ 𝒜`, and
`μ (⋃ i, A i) = ∑' i, μ (A i)` whenever all `A i ∈ 𝒜` are pairwise disjoint (indexed by `ℕ`, as the book's
`i = 1, 2, …`). The sum is taken in `ℝ≥0∞`, so a sum of infinitely many `1`s is `⊤` and is not mistaken for `0`.
The book assumes `𝒜` is closed under countable unions; that is a hypothesis of the book's sentence and is
not built into this predicate (see `IsCountableUnionClosed`). -/
def IsCountablyAdditiveTwoValuedMeasure {X : Type*} (𝒜 : Set (Set X)) (μ : Set X → ENNReal) : Prop :=
  (∀ A ∈ 𝒜, μ A = 0 ∨ μ A = 1) ∧
    ∀ A : ℕ → Set X, (∀ i, A i ∈ 𝒜) → (∀ i j, i ≠ j → A i ∩ A j = ∅) →
      μ (⋃ i, A i) = ∑' i, μ (A i)

/-- Engelking 3.11.D.two-valued-measure (side hypothesis of the book's sentence "let `𝒜` be a family of sets closed
with respect to countable unions"): `𝒜` is closed under countable unions. -/
def IsCountableUnionClosed {X : Type*} (𝒜 : Set (Set X)) : Prop :=
  ∀ A : ℕ → Set X, (∀ i, A i ∈ 𝒜) → (⋃ i, A i) ∈ 𝒜

/-- Engelking 3.11.D.non-measurable: a cardinal `𝔪` is *non-measurable* if the only countably additive two-valued
measure on the family of all subsets of a set `X` of cardinality `𝔪`, which vanishes on all one-point sets, is the
trivial measure (identically `0`). Here `X` ranges over `Type u`, so `𝔪 : Cardinal.{u}`. -/
def IsNonMeasurableCardinal (m : Cardinal.{u}) : Prop :=
  ∀ X : Type u, Cardinal.mk X = m →
    ∀ μ : Set X → ENNReal, IsCountablyAdditiveTwoValuedMeasure (univ : Set (Set X)) μ →
      (∀ x : X, μ {x} = 0) → ∀ A : Set X, μ A = 0

/-- Engelking 3.11.D.aleph0-in-N: the class `𝒩` of all non-measurable cardinal numbers. -/
def nonMeasurableCardinals : Set Cardinal.{u} :=
  {m | IsNonMeasurableCardinal m}

/-! ## Strongly inaccessible cardinals (3.11.D.strongly-inaccessible) -/

/-- Engelking 3.11.D.strongly-inaccessible: the cardinal `ℵ_α` (Mathlib's `Cardinal.aleph α`) is *strongly
inaccessible* if it is weakly inaccessible (`IsWeaklyInaccessibleAleph`, S3_1) and `2^𝔪 < ℵ_α` for every
`𝔪 < ℵ_α`. -/
def IsStronglyInaccessibleAleph (α : Ordinal.{u}) : Prop :=
  IsWeaklyInaccessibleAleph α ∧ ∀ m : Cardinal.{u}, m < Cardinal.aleph α → 2 ^ m < Cardinal.aleph α

/-- Engelking 3.11.D.strongly-inaccessible (bridge): `ℵ_α` is strongly inaccessible iff it is weakly inaccessible
and is a Mathlib strong limit cardinal (`Cardinal.IsStrongLimit`). -/
theorem isStronglyInaccessibleAleph_iff (α : Ordinal.{u}) :
    IsStronglyInaccessibleAleph α ↔
      IsWeaklyInaccessibleAleph α ∧ (Cardinal.aleph α).IsStrongLimit := by
  constructor
  · rintro ⟨hw, hs⟩
    exact ⟨hw, ⟨(Cardinal.aleph_pos α).ne', fun {x} hx => hs x hx⟩⟩
  · rintro ⟨hw, hs⟩
    exact ⟨hw, fun m hm => hs.isStrongPrelimit hm⟩

/-! ## The real power `R^m` (3.11.3, 3.11.15) -/

/-- Engelking 3.11.3 (notation): the power `R^𝔪` of the real line, realised on `𝔪.out → ℝ` with the product
topology (Mathlib's `Pi` instance). Used for "closed subspace of a power `R^m`". -/
abbrev RealPower (m : Cardinal.{u}) : Type u := m.out → ℝ

end Engelking
