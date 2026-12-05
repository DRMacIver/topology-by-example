module

public import Mathlib
public import Engelking.Glossary.S5_1

@[expose] public section

/-!
# Glossary for Engelking, Section 5.2 (Countably paracompact spaces)

Conventions, as in `S5_1`.
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6: one universe for the space
  and for the index sets of families and covers quantified over it).
* Families. Covers and refinements are indexed families `A : S → Set X` (decision D1: indices are
  counted). Unindexed families `𝓐 : Set (Set X)` have `…Set` versions.
* Countable paracompactness (5.2.D.countably-paracompact) includes the Hausdorff property, as the book's
  definition does. So `IsCountablyParacompact X` is `T2Space X ∧ …`, and it is implied by Engelking's
  paracompactness (`IsParacompact`, §5.1).
* Normal spaces (`IsNormalSpace`, §1.5) include `T₁`, as in the book. So a Dowker space is `T₁`.
* Item ids refer to `items/5.2.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ### Countably paracompact spaces -/

/-- Engelking 5.2.D.countably-paracompact: `X` is a *countably paracompact space* if `X` is a Hausdorff
space and every countable open cover of `X` has a locally finite open refinement. The countable cover is an
indexed family `A : S → Set X` with `S` countable (decision D1); the refinement is an indexed open cover
`B : T → Set X` with `T` in `Type u` (decision D6). -/
def IsCountablyParacompact (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ (S : Type u), Countable S → ∀ A : S → Set X, IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B

/-- Engelking 5.2.D.paracompact-implies-countably-paracompact (bridge): every paracompact space
(in Engelking's sense, §5.1) is countably paracompact. -/
theorem IsParacompact.isCountablyParacompact {X : Type u} [TopologicalSpace X] (h : IsParacompact X) :
    IsCountablyParacompact X := by
  obtain ⟨h2, hp⟩ := h
  exact ⟨h2, fun S _ A hA => hp S A hA⟩

/-- Engelking 5.2.D.paracompact-implies-countably-paracompact (bridge, Mathlib form): a Hausdorff space
that is Mathlib-paracompact is countably paracompact. -/
theorem isCountablyParacompact_of_paracompactSpace {X : Type u} [TopologicalSpace X]
    [T2Space X] [ParacompactSpace X] : IsCountablyParacompact X :=
  (isParacompact_iff.2 ⟨inferInstance, inferInstance⟩).isCountablyParacompact

/-! ### Dowker spaces -/

/-- Engelking 5.2.D.dowker-space: a *Dowker space* is a normal space which is not countably paracompact.
(Engelking's normal spaces include `T₁`, so a Dowker space is `T₁`.) -/
def IsDowkerSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsNormalSpace X ∧ ¬ IsCountablyParacompact X

/-- Engelking 5.2.D.dowker-space (bridge): a Dowker space is a `T₁`, normal (Mathlib `NormalSpace`), and not
countably paracompact space. -/
theorem isDowkerSpace_iff {X : Type u} [TopologicalSpace X] :
    IsDowkerSpace X ↔ T1Space X ∧ NormalSpace X ∧ ¬ IsCountablyParacompact X := by
  simp only [IsDowkerSpace, isNormalSpace_iff, and_assoc]

/-! ### Star-finite and star-countable families -/

section StarFinite

variable {X : Type u}

/-- Engelking 5.2.D.star-finite: an indexed family `{A_s}_{s ∈ S}` of subsets of `X` is *star-finite* if for
every `s₀ ∈ S` the set `{s ∈ S : A_s ∩ A_{s₀} ≠ ∅}` is finite. -/
def IsStarFinite {S : Type*} (A : S → Set X) : Prop :=
  ∀ s₀ : S, {s : S | (A s ∩ A s₀).Nonempty}.Finite

/-- Engelking 5.2.D.star-finite: the same with "countable" in place of "finite", i.e. *star-countable*. -/
def IsStarCountable {S : Type*} (A : S → Set X) : Prop :=
  ∀ s₀ : S, {s : S | (A s ∩ A s₀).Nonempty}.Countable

/-- Engelking 5.2.D.star-finite, for an unindexed family `𝓐 : Set (Set X)` (each member its own index). -/
def IsStarFiniteSet (𝓐 : Set (Set X)) : Prop :=
  IsStarFinite (fun A : 𝓐 => (A : Set X))

/-- Engelking 5.2.D.star-finite, for an unindexed family `𝓐 : Set (Set X)` (star-countable version). -/
def IsStarCountableSet (𝓐 : Set (Set X)) : Prop :=
  IsStarCountable (fun A : 𝓐 => (A : Set X))

/-- Engelking 5.2.D.star-finite-remarks (bridge): a star-finite family is point-finite. -/
theorem IsStarFinite.pointFinite {S : Type*} {A : S → Set X} (h : IsStarFinite A) :
    PointFinite A := by
  intro x
  by_cases hex : ∃ s₀, x ∈ A s₀
  · obtain ⟨s₀, hs₀⟩ := hex
    refine Set.Finite.subset (h s₀) ?_
    intro s hs
    exact ⟨x, hs, hs₀⟩
  · simp only [not_exists] at hex
    refine Set.Finite.subset Set.finite_empty ?_
    intro s hs
    exact absurd hs (hex s)

/-- Engelking 5.2.D.star-finite (bridge): a star-countable family is point-countable. -/
theorem IsStarCountable.pointCountable {S : Type*} {A : S → Set X} (h : IsStarCountable A) :
    PointCountable A := by
  intro x
  by_cases hex : ∃ s₀, x ∈ A s₀
  · obtain ⟨s₀, hs₀⟩ := hex
    refine Set.Countable.mono ?_ (h s₀)
    intro s hs
    exact ⟨x, hs, hs₀⟩
  · simp only [not_exists] at hex
    refine Set.Countable.mono ?_ Set.countable_empty
    intro s hs
    exact absurd hs (hex s)

/-- Engelking 5.2.D.star-finite-remarks (bridge): a star-finite open cover is locally finite. -/
theorem IsStarFinite.locallyFiniteFamily_of_isOpenCover {S : Type*} [TopologicalSpace X] {A : S → Set X}
    (hA : IsOpenCover A) (h : IsStarFinite A) : LocallyFiniteFamily A := by
  intro x
  have hcov : ⋃ s, A s = univ := hA.1
  have hx : x ∈ ⋃ s, A s := by
    rw [hcov]
    exact mem_univ x
  obtain ⟨s₀, hs₀⟩ := mem_iUnion.1 hx
  refine ⟨A s₀, ⟨hA.2 s₀, hs₀⟩, (h s₀).subset fun s hs => ?_⟩
  obtain ⟨y, hy1, hy2⟩ := hs
  exact ⟨y, hy2, hy1⟩

end StarFinite

end Engelking
