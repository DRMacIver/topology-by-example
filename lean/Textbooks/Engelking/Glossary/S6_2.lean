module

public import Engelking.Glossary.S6_1

@[expose] public section

/-!
# Glossary for Engelking, Section 6.2 (Zero-dimensional spaces. Hereditarily disconnected spaces. Light mappings.)

Conventions (see `docs/glossary/6.2.md` for the plain-English version):
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6). A mapping `f : X → Y` has `Y : Type v`.
* *Hereditarily disconnected* (6.2.D.hereditarily-disconnected) is Mathlib's `TotallyDisconnectedSpace`: every
  connected subset is a subsingleton. No new definition; bridge `hereditarilyDisconnected_iff`.
* *Totally disconnected* in the book's sense (6.2.D.totally-disconnected) is defined through quasi-components. It is
  **not** Mathlib's `TotallyDisconnectedSpace`; it is `Engelking.IsTotallyDisconnectedQC`.
* *Zero-dimensional* (6.2.D.zero-dimensional) requires non-emptiness and `T₁`, so it is a variant of Mathlib's
  `ZeroDimensionalSpace` (which allows `∅` and imposes no separation condition). Bridge `isZeroDimensional_iff`.
* *Extremally disconnected* (6.2.D.extremally-disconnected) adds `T₂` to Mathlib's `ExtremallyDisconnected`. Bridge
  `isExtremallyDisconnected_iff`.
* *Strongly zero-dimensional* (6.2.D.strongly-zero-dimensional) is new.
* *Punctiform* (6.2.D.punctiform) is new: no continuum (`Engelking.IsContinuum`, 6.1) with more than one point.
* *Light* and *zero-dimensional mappings* (6.2.D.light-mapping) are new, as are functionally open/closed covers.
* The *monotone quotient mapping* of 6.1.28 and 6.2.23 is `Engelking.IsMonotoneQuotientMapping`.
* The equivalence relation of 6.2.21 (fibre components) is `Engelking.fiberComponentSetoid f`, and its quotient
  space `Z` of 6.2.22 is `Engelking.FiberComponentSpace f`.
* Named spaces: 6.2.19 is `Engelking.example619Set`, and 6.2.31 is `Engelking.betaNMinusN`. The
  Čech–Stone compactification `βX` is Mathlib's `StoneCech X`, and the ordinal spaces `W`, `W₀` of 6.2.18 are
  `OrdinalW` and `ordinalW0` from §3.1. Example 6.2.20 (Dowker's space `Y`) is left to the translators.
* Item ids refer to `items/6.2.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u v

/-! ## Hereditarily disconnected spaces (6.2.D.hereditarily-disconnected, 6.2.D.hd-components, 6.2.D.hd-T1) -/

/-- Engelking 6.2.D.hereditarily-disconnected (bridge): a space `X` is hereditarily disconnected iff every connected
subset of `X` has at most one point. This is Mathlib's `TotallyDisconnectedSpace X`. Mathlib's component
characterisation is `totallyDisconnectedSpace_iff_connectedComponent_singleton`, which is 6.2.D.hd-components. -/
theorem hereditarilyDisconnected_iff {X : Type u} [TopologicalSpace X] :
    TotallyDisconnectedSpace X ↔ ∀ A : Set X, IsPreconnected A → A.Subsingleton := by
  rw [totallyDisconnectedSpace_iff]
  unfold IsTotallyDisconnected
  constructor
  · intro h A hA
    exact h A (subset_univ A) hA
  · intro h
    exact fun t _ ht => h t ht

/-! ## Zero-dimensional spaces (6.2.D.zero-dimensional, 6.2.D.zd-tychonoff) -/

/-- Engelking 6.2.D.zero-dimensional: `X` is *zero-dimensional* if it is a non-empty `T₁`-space and has a base
consisting of open-and-closed sets. -/
def IsZeroDimensional (X : Type u) [TopologicalSpace X] : Prop :=
  Nonempty X ∧ T1Space X ∧ ∃ B : Set (Set X), IsBase B ∧ ∀ U ∈ B, IsClopen U

/-- Engelking 6.2.D.zero-dimensional (bridge): zero-dimensional in the book's sense is Mathlib's `ZeroDimensionalSpace`
(a base of clopen sets) together with non-emptiness and `T₁`. -/
theorem isZeroDimensional_iff {X : Type u} [TopologicalSpace X] :
    IsZeroDimensional X ↔ Nonempty X ∧ T1Space X ∧ ZeroDimensionalSpace X := by
  constructor
  · rintro ⟨hne, ht1, B, hB, hcl⟩
    exact ⟨hne, ht1, ZeroDimensionalSpace.of_isTopologicalBasis hcl (isBase_iff_isTopologicalBasis.1 hB)⟩
  · rintro ⟨hne, ht1, hZ⟩
    have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ
    exact ⟨hne, ht1, {s : Set X | IsClopen s}, isBase_iff_isTopologicalBasis.2 hb, fun U hU => hU⟩

/-! ## Covers by functionally open or functionally closed sets (6.2.D.functionally-open-cover) -/

section FunctionallyCovers

variable {X : Type u} {S : Type*}

/-- Engelking 6.2.D.functionally-open-cover: an indexed cover of `X` by functionally open sets (1.5.D.functionally-open).
This is the book's *functionally open cover*. -/
def IsFunctionallyOpenCover [TopologicalSpace X] (A : S → Set X) : Prop :=
  IsCover A ∧ ∀ s, IsFunctionallyOpen (A s)

/-- Engelking 6.2.D.functionally-open-cover: an indexed cover of `X` by functionally closed sets (1.5.D.functionally-closed).
This is the book's *functionally closed cover*. -/
def IsFunctionallyClosedCover [TopologicalSpace X] (A : S → Set X) : Prop :=
  IsCover A ∧ ∀ s, IsFunctionallyClosed (A s)

end FunctionallyCovers

/-! ## Strongly zero-dimensional spaces (6.2.D.strongly-zero-dimensional) -/

/-- Engelking 6.2.D.strongly-zero-dimensional: `X` is *strongly zero-dimensional* if it is a non-empty Tychonoff space
and every finite functionally open cover `{U_i}_{i=1}^k` of `X` has a finite open refinement `{V_i}_{i=1}^m`
with `V_i ∩ V_j = ∅` whenever `i ≠ j`. Here the indices are `Fin k` and `Fin m`. -/
def IsStronglyZeroDimensional (X : Type u) [TopologicalSpace X] : Prop :=
  Nonempty X ∧ IsTychonoff X ∧
    ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
      ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧
        ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅

/-! ## Extremally disconnected spaces (6.2.D.extremally-disconnected) -/

/-- Engelking 6.2.D.extremally-disconnected: `X` is *extremally disconnected* if it is a Hausdorff space and the closure
of every open set is open. Mathlib's `ExtremallyDisconnected` is the second clause alone. -/
def IsExtremallyDisconnected (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ExtremallyDisconnected X

/-- Engelking 6.2.D.extremally-disconnected (bridge): unfolding of the definition into Mathlib's `T2Space` and the
closure condition. -/
theorem isExtremallyDisconnected_iff {X : Type u} [TopologicalSpace X] :
    IsExtremallyDisconnected X ↔ T2Space X ∧ ∀ U : Set X, IsOpen U → IsOpen (closure U) := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h1, h2.open_closure⟩
  · rintro ⟨h1, h2⟩
    exact ⟨h1, ⟨h2⟩⟩

/-! ## Totally disconnected spaces, in the book's sense (6.2.D.totally-disconnected) -/

/-- Engelking 6.2.D.totally-disconnected: `X` is *totally disconnected* (in the sense of Sierpiński, as the book uses
the term) if the quasi-component of every point is that point alone (6.1.D.quasi-component).
This is **not** Mathlib's `TotallyDisconnectedSpace`, which is the book's hereditarily disconnected. -/
def IsTotallyDisconnectedQC (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, quasiComponent x = {x}

/-- Engelking 6.2.D.totally-disconnected (bridge): `X` is totally disconnected in the book's sense iff any `y` that
lies in every clopen set containing `x` equals `x`. -/
theorem isTotallyDisconnectedQC_iff {X : Type u} [TopologicalSpace X] :
    IsTotallyDisconnectedQC X ↔ ∀ x y : X, (∀ F : Set X, IsClopen F → x ∈ F → y ∈ F) → y = x := by
  unfold IsTotallyDisconnectedQC
  constructor
  · intro h x y hy
    have hmem : y ∈ quasiComponent x := mem_quasiComponent.2 hy
    rw [h x] at hmem
    exact Set.mem_singleton_iff.1 hmem
  · intro h x
    ext y
    rw [Set.mem_singleton_iff]
    constructor
    · intro hy
      exact h x y (fun F hF hxF => mem_quasiComponent.1 hy F hF hxF)
    · rintro rfl
      exact mem_quasiComponent_self y

/-! ## Punctiform (discontinuous) spaces (6.2.D.punctiform) -/

/-- Engelking 6.2.D.punctiform: `X` is *punctiform*, or *discontinuous*, if it contains no continuum (6.1.D.continuum,
`IsContinuum`, applied to the subspace) of cardinality larger than one. Every subset `C` that is a continuum as a
subspace is a subsingleton. -/
def IsPunctiform (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, IsContinuum ↥C → C.Subsingleton

/-! ## Light and zero-dimensional mappings (6.2.D.light-mapping) -/

/-- Engelking 6.2.D.light-mapping: a continuous mapping `f : X → Y` is *light* if every fibre `f⁻¹(y)`, as a subspace of
`X`, is hereditarily disconnected (Mathlib's `TotallyDisconnectedSpace`). -/
def IsLightMapping {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ ∀ y : Y, TotallyDisconnectedSpace ↥(f ⁻¹' {y})

/-- Engelking 6.2.D.light-mapping: a continuous mapping `f : X → Y` is *zero-dimensional* if every fibre `f⁻¹(y)` is
either empty or zero-dimensional as a subspace (`IsZeroDimensional`). -/
def IsZeroDimensionalMapping {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ ∀ y : Y, f ⁻¹' {y} = ∅ ∨ IsZeroDimensional ↥(f ⁻¹' {y})

/-! ## Monotone quotient mappings (6.1.28, 6.2.23) -/

/-- Engelking 6.1.28 and 6.2.23: a *monotone quotient mapping* is a mapping that is both monotone (6.1.D.monotone,
`IsMonotoneMapping`) and a quotient mapping (2.4.D.quotient-mapping, `IsQuotientMapping`). The book does not define the
term in an item of its own, so this is a judgement call. -/
def IsMonotoneQuotientMapping {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  IsMonotoneMapping f ∧ IsQuotientMapping f

/-! ## The decomposition of the fibres into components (6.2.21, 6.2.22) -/

section FiberComponents

variable {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y)

/-- Engelking 6.2.21: the relation `x E y` of the decomposition of the fibres of `f` into components: `y` lies in the
connected component of `x` inside the fibre `f⁻¹(f x)`. Any such `y` has `f y = f x` (see `fiberComponentRel_fiber`). -/
def fiberComponentRel (x y : X) : Prop :=
  y ∈ connectedComponentIn (f ⁻¹' {f x}) x

/-- Engelking 6.2.21 (bridge): related points lie in the same fibre. -/
theorem fiberComponentRel_fiber {x y : X} (h : fiberComponentRel f x y) : f y = f x := by
  unfold fiberComponentRel at h
  have hy : y ∈ f ⁻¹' {f x} := connectedComponentIn_subset (f ⁻¹' {f x}) x h
  exact Set.mem_singleton_iff.1 (show f y ∈ ({f x} : Set Y) from hy)

/-- Engelking 6.2.21 (bridge): `E` is reflexive. -/
theorem fiberComponentRel_refl (x : X) : fiberComponentRel f x x :=
  mem_connectedComponentIn (show x ∈ f ⁻¹' {f x} from Set.mem_singleton (f x))

/-- Engelking 6.2.21 (bridge): `E` is symmetric. -/
theorem fiberComponentRel_symm {x y : X} (h : fiberComponentRel f x y) : fiberComponentRel f y x := by
  have hfy : f y = f x := fiberComponentRel_fiber f h
  have hF : f ⁻¹' {f y} = f ⁻¹' {f x} := by rw [hfy]
  unfold fiberComponentRel at h ⊢
  rw [hF, ← connectedComponentIn_eq h]
  exact mem_connectedComponentIn (show x ∈ f ⁻¹' {f x} from Set.mem_singleton (f x))

/-- Engelking 6.2.21 (bridge): `E` is transitive. -/
theorem fiberComponentRel_trans {x y z : X} (h1 : fiberComponentRel f x y) (h2 : fiberComponentRel f y z) :
    fiberComponentRel f x z := by
  have hfy : f y = f x := fiberComponentRel_fiber f h1
  have hF : f ⁻¹' {f y} = f ⁻¹' {f x} := by rw [hfy]
  unfold fiberComponentRel at h1 h2 ⊢
  rw [hF] at h2
  rw [connectedComponentIn_eq h1]
  exact h2

/-- Engelking 6.2.21: the equivalence relation `E` on `X` determined by the decomposition of the fibres of `f` into
components, as a `Setoid`. -/
def fiberComponentSetoid : Setoid X :=
  ⟨fiberComponentRel f, ⟨fiberComponentRel_refl f, fun h => fiberComponentRel_symm f h,
    fun h1 h2 => fiberComponentRel_trans f h1 h2⟩⟩

/-- Engelking 6.2.22: the space `Z = X/E` of the factorisation `f = h ∘ g`, the quotient of `X` by the fibre-component
relation. It carries the quotient topology (Mathlib's `instTopologicalSpaceQuotient`). -/
abbrev FiberComponentSpace : Type u := Quotient (fiberComponentSetoid f)

/-- Engelking 6.2.22: the natural quotient mapping `g : X → Z = X/E` of the factorisation. -/
def fiberComponentMap (x : X) : FiberComponentSpace f :=
  Quotient.mk (fiberComponentSetoid f) x

end FiberComponents

/-! ## Named spaces (6.2.19, 6.2.31) -/

/-- Engelking 6.2.19: the subspace of the Hilbert space `H` (4.1.7, `HilbertSpace`) consisting of all sequences of rational
numbers. Use it as `↥example619Set`, so that the subspace topology of `H` is the one used. -/
def example619Set : Set HilbertSpace := {x | ∀ i : ℕ, ∃ q : ℚ, x i = (q : ℝ)}

/-- Engelking 6.2.31: the remainder `βN ∖ N` of the Čech–Stone compactification of the discrete space `N`, with
`βN = StoneCech ℕ` and `N` embedded by `stoneCechUnit`. Use it as `↥betaNMinusN`, so that the topology of `StoneCech ℕ`
is the one used. -/
def betaNMinusN : Set (StoneCech ℕ) :=
  {p | p ∉ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)}

end Engelking
