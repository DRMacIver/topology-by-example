module

public import Mathlib
public import Engelking.Glossary.S5_3

@[expose] public section

/-!
# Glossary for Engelking, Section 5.4 (Metrization theorems II)

Conventions, as in `S5_1`, `S5_2` and `S5_3`.
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6).
* Neighbourhoods are Engelking's: `IsNbhd x U` means `U` is open and `x ∈ U` (`S1_1`). "Neighbourhood `V ⊂ U`"
  uses `⊆`, which is Engelking's `⊂`.
* Covers are families of sets, and the sequences `𝒲₀, 𝒲₁, …` of §5.4 are `W : ℕ → Set (Set X)` (unindexed
  covers, decision D1). Indexing follows `IsNormalCover` in `S5_1`: the book's `𝒲₀` (§5.4.H) is `W 0`, and
  the book's `𝒲₁, 𝒲₂, …` of the development definitions are also `W 0, W 1, …`. Definitions quantify over all
  indices, so the shift does not change their truth, but a statement such as "`𝒲_{i+1}` star refines `𝒲_i`
  for `i = 1, 2, …`" becomes "`W (i+1)` star refines `W i` for all `i : ℕ`" in Lean.
* Stars are `starOfPoint` and `starOfSet` (`S5_1`) applied to the subtype of `𝒲`; the `…Set` versions below
  fix that coercion.
* The book's `T₀`, `T₁`, Hausdorff and normal notions are Mathlib's `T0Space`, `T1Space`, `T2Space`, and
  `IsRegularSpace` / `IsNormalSpace` / `IsCollectionwiseNormal` (`S1_5`, `S5_1`) when stated for spaces. Metrizable
  is `IsMetrizable` (`S4_1`).
* Item ids refer to `items/5.4.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ### Stars with respect to unindexed families -/

section StarSet

variable {X : Type u}

/-- Star of a point with respect to an unindexed family `𝓦 : Set (Set X)` (each member is its own index,
decision D1): `St(x, 𝓦)` is the union of the members of `𝓦` that contain `x`. Engelking 5.4.D.development. -/
def starOfPointSet (𝓦 : Set (Set X)) (x : X) : Set X :=
  starOfPoint (fun A : 𝓦 => (A : Set X)) x

/-- Star of a set `M` with respect to an unindexed family `𝓦 : Set (Set X)`: `St(M, 𝓦)` is the union of the
members of `𝓦` that meet `M`. Engelking 5.4.D.strong-development. -/
def starOfSetSet (𝓦 : Set (Set X)) (M : Set X) : Set X :=
  starOfSet (fun A : 𝓦 => (A : Set X)) M

/-- Engelking 5.4.D.development (bridge): `y ∈ St(x, 𝓦)` iff some member of `𝓦` contains both `x` and `y`. -/
theorem mem_starOfPointSet_iff {𝓦 : Set (Set X)} {x y : X} :
    y ∈ starOfPointSet 𝓦 x ↔ ∃ A ∈ 𝓦, x ∈ A ∧ y ∈ A := by
  simp only [starOfPointSet, mem_starOfPoint_iff, Subtype.exists, exists_prop]

/-- Engelking 5.4.D.strong-development (bridge): `y ∈ St(M, 𝓦)` iff some member of `𝓦` meets `M` and contains `y`. -/
theorem mem_starOfSetSet_iff {𝓦 : Set (Set X)} {M : Set X} {y : X} :
    y ∈ starOfSetSet 𝓦 M ↔ ∃ A ∈ 𝓦, (M ∩ A).Nonempty ∧ y ∈ A := by
  simp only [starOfSetSet, mem_starOfSet_iff, Subtype.exists, exists_prop]

/-- Engelking 5.4.D.strong-development (helper): if `x ∈ V`, then `St(x, 𝓦) ⊆ St(V, 𝓦)`. -/
theorem starOfPointSet_subset_starOfSetSet {𝓦 : Set (Set X)} {x : X} {V : Set X} (hx : x ∈ V) :
    starOfPointSet 𝓦 x ⊆ starOfSetSet 𝓦 V := by
  intro y hy
  obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
  exact mem_starOfSetSet_iff.2 ⟨A, hA, ⟨x, hx, hxA⟩, hyA⟩

end StarSet

/-! ### Developments -/

section Development

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 5.4.D.development: a sequence `W 0, W 1, …` of covers of `X` is a *development for the space `X`*
if all covers are open, and for every point `x` and every neighbourhood `U` of `x` there is an index `i` with
`St(x, W i) ⊆ U`. -/
def IsDevelopment (W : ℕ → Set (Set X)) : Prop :=
  (∀ i, IsOpenCoverSet (W i)) ∧ ∀ (x : X) (U : Set X), IsNbhd x U → ∃ i, starOfPointSet (W i) x ⊆ U

/-- Engelking 5.4.D.strong-development: a sequence `W 0, W 1, …` of covers of `X` is a *strong development for
the space `X`* if all covers are open, and for every point `x` and every neighbourhood `U` of `x` there exist a
neighbourhood `V` of `x` and an index `i` with `St(V, W i) ⊆ U`. -/
def IsStrongDevelopment (W : ℕ → Set (Set X)) : Prop :=
  (∀ i, IsOpenCoverSet (W i)) ∧
    ∀ (x : X) (U : Set X), IsNbhd x U → ∃ V : Set X, IsNbhd x V ∧ ∃ i, starOfSetSet (W i) V ⊆ U

/-- Engelking 5.4.D.strong-is-development (bridge): every strong development is a development. -/
theorem IsStrongDevelopment.isDevelopment {W : ℕ → Set (Set X)} (h : IsStrongDevelopment W) :
    IsDevelopment W := by
  obtain ⟨hW, h⟩ := h
  refine ⟨hW, fun x U hU => ?_⟩
  obtain ⟨V, hV, i, hi⟩ := h x U hU
  exact ⟨i, (starOfPointSet_subset_starOfSetSet hV.2).trans hi⟩

/-- Engelking 5.4.D.moore-space: a *Moore space* is a regular space which has a development. -/
def IsMooreSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsRegularSpace X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W

end Development

/-! ### Point-regular, uniform and regular bases -/

section Bases

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 5.4.D.point-regular-base: a base `𝓑` for `X` is *point-regular* if for every point `x` and every
neighbourhood `U` of `x`, the set of members of `𝓑` that contain `x` and meet `X \ U` is finite. -/
def IsPointRegularBase (𝓑 : Set (Set X)) : Prop :=
  IsBase 𝓑 ∧ ∀ (x : X) (U : Set X), IsNbhd x U → {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}.Finite

/-- Engelking 5.4.D.uniform-base: "uniform base" is a second name for a point-regular base. -/
abbrev IsUniformBase (𝓑 : Set (Set X)) : Prop := IsPointRegularBase 𝓑

/-- Engelking 5.4.D.regular-base: a base `𝓑` for `X` is *regular* if for every point `x` and every neighbourhood
`U` of `x` there is a neighbourhood `V ⊆ U` of `x` such that the set of members of `𝓑` that meet both `V` and
`X \ U` is finite. -/
def IsRegularBase (𝓑 : Set (Set X)) : Prop :=
  IsBase 𝓑 ∧ ∀ (x : X) (U : Set X), IsNbhd x U →
    ∃ V : Set X, IsNbhd x V ∧ V ⊆ U ∧ {A ∈ 𝓑 | (A ∩ V).Nonempty ∧ (A ∩ Uᶜ).Nonempty}.Finite

/-- Engelking 5.4.D.regular-is-point-regular (bridge): every regular base is point-regular. -/
theorem IsRegularBase.isPointRegularBase {𝓑 : Set (Set X)} (h : IsRegularBase 𝓑) :
    IsPointRegularBase 𝓑 := by
  obtain ⟨hB, h⟩ := h
  refine ⟨hB, fun x U hU => ?_⟩
  obtain ⟨V, hV, hVU, hfin⟩ := h x U hU
  refine hfin.subset ?_
  intro A hA
  exact ⟨hA.1, ⟨x, hA.2.1, hV.2⟩, hA.2.2⟩

end Bases

/-! ### Maximal members and open singletons -/

section Notation

variable {X : Type u}

/-- Engelking 5.4.D.notation, `𝒜^m`: the subfamily of `𝒜` consisting of the maximal elements, i.e. the sets
`A ∈ 𝒜` such that `A ⊆ A' ∈ 𝒜` forces `A' = A`. -/
def maximalMembers (𝒜 : Set (Set X)) : Set (Set X) :=
  {A | A ∈ 𝒜 ∧ ∀ A' ∈ 𝒜, A ⊆ A' → A' = A}

/-- Engelking 5.4.D.notation (bridge): the maximal members are members. -/
theorem maximalMembers_subset (𝒜 : Set (Set X)) : maximalMembers 𝒜 ⊆ 𝒜 :=
  fun _ hA => hA.1

/-- Engelking 5.4.D.notation, `𝓘(X)`: the family of all open one-point subsets of `X`. -/
def openSingletons (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {U | IsOpen U ∧ ∃ x : X, U = {x}}

/-- Engelking 5.4.D.notation (bridge): membership in `𝓘(X)`. -/
theorem mem_openSingletons_iff {X : Type u} [TopologicalSpace X] {U : Set X} :
    U ∈ openSingletons X ↔ IsOpen U ∧ ∃ x : X, U = {x} :=
  Iff.rfl

end Notation

end Engelking
