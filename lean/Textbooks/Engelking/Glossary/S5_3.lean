module

public import Mathlib
public import Engelking.Glossary.S5_2

@[expose] public section

/-!
# Glossary for Engelking, Section 5.3 (Weakly and strongly paracompact spaces)

Conventions, as in `S5_1` and `S5_2`.
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6: one universe for the space
  and for the index sets of families and covers quantified over it).
* Families. Covers and refinements are indexed families `A : S → Set X` (decision D1: indices are
  counted, and an unindexed family `𝓐 : Set (Set X)` is the indexed family in which each member is its
  own index). Notions stated for unindexed covers have a `…Set` version.
* Weak paracompactness (5.3.D.weakly-paracompact) and strong paracompactness (5.3.D.strongly-paracompact)
  both include the Hausdorff property, as the book's definitions do. Mathlib has neither notion.
* Engelking's footnotes give alternative names: weakly paracompact spaces are also called *metacompact*
  or *pointwise paracompact*; strongly paracompact spaces are also called *hypocompact*.
* Chains and connected families (5.3.D.chain, 5.3.D.connected) are defined for unindexed families
  `𝒜 : Set (Set X)`. A chain is a finite sequence of members of `𝒜`; the book's indices are replaced by the sets
  themselves, which gives the same notion of connectedness.
* Item ids refer to `items/5.3.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ### Weakly paracompact spaces -/

section WeaklyParacompact

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 5.3.D.weakly-paracompact: `X` is a *weakly paracompact space* if it is Hausdorff and every
open cover of `X` has a point-finite open refinement. The cover and refinement are indexed families (decision
D1); the refinement is indexed by a type in `Type u` (decision D6). The book's alternative names are
*metacompact* and *pointwise paracompact*. -/
def IsWeaklyParacompact (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ PointFinite B

/-- Engelking 5.3.D.remark-paracompact-implies-weakly (helper): a locally finite indexed family is
point-finite. -/
theorem pointFinite_of_locallyFiniteFamily {S : Type*} {A : S → Set X}
    (h : LocallyFiniteFamily A) : PointFinite A := by
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  exact hfin.subset fun s hs => ⟨x, hU.2, hs⟩

/-- Engelking 5.3.D.remark-paracompact-implies-weakly (bridge): every paracompact space (§5.1) is weakly
paracompact. The refinement is locally finite, hence point-finite. -/
theorem IsParacompact.isWeaklyParacompact {X : Type u} [TopologicalSpace X] (h : IsParacompact X) :
    IsWeaklyParacompact X := by
  obtain ⟨h2, hp⟩ := h
  refine ⟨h2, fun S A hA => ?_⟩
  obtain ⟨T, B, hB, hR, hlf⟩ := hp S A hA
  exact ⟨T, B, hB, hR, pointFinite_of_locallyFiniteFamily hlf⟩

end WeaklyParacompact

/-! ### Irreducible covers -/

section Irreducible

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 5.3.D.irreducible: a cover `{A_s}_{s ∈ S}` of `X` is *irreducible* if it is a cover and, for every
proper subset `S₀ ⊊ S` (i.e. `S₀ ≠ univ`), the union `⋃_{s ∈ S₀} A_s` is not all of `X`. -/
def IsIrreducibleCover {S : Type*} (A : S → Set X) : Prop :=
  IsCover A ∧ ∀ S₀ : Set S, S₀ ≠ univ → ⋃ s ∈ S₀, A s ≠ univ

/-- Engelking 5.3.D.irreducible, for an unindexed cover `𝓐 : Set (Set X)` (each member its own index). -/
def IsIrreducibleCoverSet (𝓐 : Set (Set X)) : Prop :=
  IsIrreducibleCover (fun A : 𝓐 => (A : Set X))

end Irreducible

/-! ### Strongly paracompact spaces -/

section StronglyParacompact

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 5.3.D.strongly-paracompact: `X` is a *strongly paracompact space* if it is Hausdorff and every
open cover of `X` has a star-finite open refinement. The cover and refinement are indexed families (decision D1),
and the refinement is indexed by a type in `Type u` (decision D6). The book's alternative name is *hypocompact*. -/
def IsStronglyParacompact (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarFinite B

/-- Engelking 5.3.D.strongly-paracompact (bridge): a strongly paracompact space is weakly paracompact, since a
star-finite family is point-finite (§5.2). -/
theorem IsStronglyParacompact.isWeaklyParacompact {X : Type u} [TopologicalSpace X]
    (h : IsStronglyParacompact X) : IsWeaklyParacompact X := by
  obtain ⟨h2, hs⟩ := h
  refine ⟨h2, fun S A hA => ?_⟩
  obtain ⟨T, B, hB, hR, hsf⟩ := hs S A hA
  exact ⟨T, B, hB, hR, hsf.pointFinite⟩

end StronglyParacompact

/-! ### Chains, connected families, components -/

section Connected

variable {X : Type u}

/-- Engelking 5.3.D.chain: for an unindexed family `𝒜 : Set (Set X)` there is a *chain in `𝒜` from `A` to `B`*
if there is a finite nonempty sequence `A₁, …, A_k` of members of `𝒜` with `A₁ = A`, `A_k = B`, and
`A_i ∩ A_{i+1} ≠ ∅` for consecutive terms. The sequence is a Lean `List (Set X)`. -/
def IsChainFromTo (𝒜 : Set (Set X)) (A B : Set X) : Prop :=
  ∃ l : List (Set X), (∀ C ∈ l, C ∈ 𝒜) ∧ l.head? = some A ∧ l.getLast? = some B ∧
    List.IsChain (fun C D : Set X => (C ∩ D).Nonempty) l

/-- Engelking 5.3.D.chain (bridge): the one-term chain `A` shows that every member of `𝒜` is linked to itself. -/
theorem isChainFromTo_self {𝒜 : Set (Set X)} {A : Set X} (hA : A ∈ 𝒜) : IsChainFromTo 𝒜 A A :=
  ⟨[A], by simpa using hA, by simp, by simp, List.isChain_singleton _⟩

/-- Engelking 5.3.D.connected: a family `𝒜` of sets is *connected* if for every pair of members
`A, B ∈ 𝒜` there is a chain in `𝒜` from `A` to `B`. -/
def IsConnectedFamily (𝒜 : Set (Set X)) : Prop :=
  ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, IsChainFromTo 𝒜 A B

/-- Engelking 5.3.D.components: `𝒞` is a *component* of the family `𝒜` if `𝒞` is a connected subfamily of `𝒜`
that is not a proper subset of any connected subfamily of `𝒜` (a maximal connected subfamily). -/
def IsComponentOf (𝒜 𝒞 : Set (Set X)) : Prop :=
  𝒞 ⊆ 𝒜 ∧ IsConnectedFamily 𝒞 ∧
    ∀ 𝒟 : Set (Set X), 𝒟 ⊆ 𝒜 → IsConnectedFamily 𝒟 → 𝒞 ⊆ 𝒟 → 𝒟 = 𝒞

end Connected

end Engelking
