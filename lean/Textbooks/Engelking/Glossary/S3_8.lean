module

public import Mathlib
public import Engelking.Glossary.Ch2
public import Engelking.Glossary.S3_1

@[expose] public section

/-!
# Glossary for Engelking, Section 3.8 (Lindelöf spaces)

Conventions (book p. 198 and the section's opening):
* A *Lindelöf space* is a *regular* space (Engelking's regular spaces include `T₁`, Section 1.5) in
  which every open cover has a countable subcover. Mathlib's `LindelofSpace` lacks the regularity clause:
  the bridge is `isLindelofSpace_iff_mathlib`.
* Covers are indexed families (D1): an indexed family `U : S → Set X` is a cover when `⋃ s, U s = univ`,
  and an unindexed family `𝒰 : Set (Set X)` is handled as the indexed family in which each member is its own
  index. Refinements and the cardinalities of families are counted in this sense.
* A σ-compact space is a Hausdorff space which is a countable union of compact subspaces (Mathlib:
  `T2Space` together with `SigmaCompactSpace`).
* Cardinal invariants use `Cardinal`. The Lindelöf number `l(X)` is `lindelofNumber`.
* "Hereditarily Lindelöf" is the hereditary notion of Section 2.1 applied to `IsLindelofSpace`.
* The space `A(𝔪)` (Example 1.4.20, used in 3.8.13) is `ASpace 𝔪`, built with the topology of Example 1.1.8.

Item ids refer to `items/3.8.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Covers by open sets: countable subcovers versus countable refinements -/

section CountableCovers

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 3.8.D.lindelof-space (helper): every open indexed cover of `X` has a countable subcover. -/
def HasCountableOpenSubcovers (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ {S : Type u} (U : S → Set X), IsOpenCover U → ∃ T : Set S, T.Countable ∧ ⋃ s ∈ T, U s = univ

/-- Engelking 3.8.D.countable-refinement-compact (bridge): the indexed countable-subcover property is
equivalent to the unindexed countable-refinement property: every open cover `𝒰` of `X` (a set of open sets
covering `X`) has an open refinement `𝒱` (every member of `𝒱` lies in a member of `𝒰`) which is a
countable family. -/
theorem countable_subcover_iff_countable_refinement :
    HasCountableOpenSubcovers X ↔
      ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
        ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ 𝒱.Countable := by
  constructor
  · intro h 𝒰 h𝒰
    have hU : IsOpenCover (fun s : 𝒰 => (s : Set X)) := by
      refine ⟨?_, fun s => h𝒰.2 _ s.2⟩
      show ⋃ s : 𝒰, (s : Set X) = univ
      rw [← h𝒰.1]
      ext x
      simp
    obtain ⟨T, hTc, hTcov⟩ := h _ hU
    refine ⟨(fun s : 𝒰 => (s : Set X)) '' T, ⟨?_, ?_⟩, ?_, hTc.image _⟩
    · refine eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ s ∈ T, (fun s : 𝒰 => (s : Set X)) s := by
        rw [hTcov]
        trivial
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
      exact mem_sUnion.2 ⟨(s : Set X), ⟨s, hs, rfl⟩, hxs⟩
    · rintro _ ⟨s, -, rfl⟩
      exact h𝒰.2 _ s.2
    · rintro _ ⟨s, -, rfl⟩
      exact ⟨s, s.2, subset_rfl⟩
  · intro h S U hU
    obtain ⟨𝒱, ⟨h𝒱cov, h𝒱open⟩, href, hc⟩ := h (range U)
      ⟨by show ⋃₀ range U = univ; rw [sUnion_range]; exact hU.1,
        by rintro _ ⟨s, rfl⟩; exact hU.2 s⟩
    have href' : ∀ V ∈ 𝒱, ∃ s : S, V ⊆ U s := fun V hV => by
      obtain ⟨_, ⟨s, rfl⟩, hV'⟩ := href V hV
      exact ⟨s, hV'⟩
    rcases isEmpty_or_nonempty S with hS | hS
    · refine ⟨∅, countable_empty, eq_univ_of_forall fun x => ?_⟩
      have hx : x ∈ ⋃ s, U s := by
        rw [hU.1]
        trivial
      obtain ⟨s, -⟩ := mem_iUnion.1 hx
      exact isEmptyElim s
    · choose! g hg using href'
      refine ⟨g '' 𝒱, hc.image g, eq_univ_of_forall fun x => ?_⟩
      have hx : x ∈ ⋃₀ 𝒱 := by
        rw [h𝒱cov]
        trivial
      obtain ⟨V, hV, hxV⟩ := hx
      exact mem_iUnion₂.2 ⟨g V, mem_image_of_mem g hV, hg V hV hxV⟩

end CountableCovers

/-! ## Lindelöf spaces (3.8.D.lindelof-space) -/

section Lindelof

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 3.8.D.lindelof-space: `X` is a *Lindelöf space* (has the *Lindelöf property*) if `X` is
regular (in the book's sense, so `T₁` included) and every open cover of `X` has a countable subcover.
Covers are indexed families (D1). -/
def IsLindelofSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsRegularSpace X ∧ HasCountableOpenSubcovers X

/-- Engelking 3.8.D.lindelof-space (bridge): a Lindelöf space is a regular space whose open covers have
countable subcovers, in the form of Mathlib's `IsLindelof univ`. Hence Engelking's Lindelöf property is
Mathlib's `T3Space` together with Mathlib's `LindelofSpace`. -/
theorem isLindelofSpace_iff_mathlib : IsLindelofSpace X ↔ T3Space X ∧ LindelofSpace X := by
  rw [IsLindelofSpace, ← isRegularSpace_iff_t3Space, ← isLindelof_univ_iff,
    isLindelof_iff_countable_subcover]
  refine and_congr_right fun _ => ⟨fun h ι U hU hcov => ?_, fun h S U hU => ?_⟩
  · obtain ⟨T, hTc, hT⟩ := h U ⟨eq_univ_of_univ_subset hcov, hU⟩
    exact ⟨T, hTc, hT.symm.subset⟩
  · obtain ⟨t, ht, hsub⟩ := h U hU.2 hU.1.symm.subset
    exact ⟨t, ht, eq_univ_of_univ_subset hsub⟩

/-- Engelking 3.8.D.countable-refinement-compact (bridge): a regular space is Lindelöf iff every open
cover has a countable open refinement. -/
theorem isLindelofSpace_iff_countable_refinement :
    IsLindelofSpace X ↔ IsRegularSpace X ∧
      ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
        ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ 𝒱.Countable := by
  rw [IsLindelofSpace, countable_subcover_iff_countable_refinement]

/-- Engelking 3.8.D.lindelof-space: the hereditary notion (Section 2.1) for the Lindelöf property:
`X` is *hereditarily Lindelöf* if every subspace of `X` is a Lindelöf space. Used in 3.8.A and 3.8.D. -/
def IsHereditarilyLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  IsHereditarily IsLindelofSpace X

/-- Engelking 3.8.A(b) (bridge): `X` is hereditarily Lindelöf iff every subset of `X` (viewed as a
subspace) is a Lindelöf space. -/
theorem isHereditarilyLindelof_iff :
    IsHereditarilyLindelof X ↔ ∀ M : Set X, IsLindelofSpace M :=
  Iff.rfl

end Lindelof

/-! ## The countable intersection property (3.8.D.countable-intersection-property) -/

section CountableIntersection

variable {X : Type u}

/-- Engelking 3.8.D.countable-intersection-property: a family `{F_s}_{s ∈ S}` of subsets of `X` has the
*countable intersection property* if the family is nonempty (`S` is nonempty) and
`⋂_{s ∈ S₀} F_s ≠ ∅` for every countable `S₀ ⊆ S`. For `S₀ = ∅` the intersection is `X`, following the book's
convention. -/
def HasCountableIntersectionProperty {S : Type*} (F : S → Set X) : Prop :=
  Nonempty S ∧ ∀ S₀ : Set S, S₀.Countable → (⋂ s ∈ S₀, F s).Nonempty

/-- Engelking 3.8.D.countable-intersection-property (basic consequence): the countable intersection property
implies the finite intersection property of Section 3.1 (3.1.D.fip). -/
theorem HasCountableIntersectionProperty.finiteIntersectionProperty {S : Type*} {F : S → Set X}
    (h : HasCountableIntersectionProperty F) : FiniteIntersectionProperty F :=
  ⟨h.1, fun T _ => h.2 (T : Set S) T.countable_toSet⟩

end CountableIntersection

/-! ## σ-compact spaces (3.8.D.sigma-compact) -/

section SigmaCompact

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 3.8.D.sigma-compact: a *σ-compact space* is a Hausdorff space which is a countable union of
compact subspaces. -/
def IsSigmaCompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ SigmaCompactSpace X

/-- Engelking 3.8.D.sigma-compact (bridge): σ-compact in Engelking's sense is Hausdorff together with
Mathlib's `IsSigmaCompact univ` (a sequence of compact sets covering `X`). -/
theorem isSigmaCompactSpace_iff :
    IsSigmaCompactSpace X ↔ T2Space X ∧ IsSigmaCompact (univ : Set X) := by
  rw [IsSigmaCompactSpace, ← isSigmaCompact_univ_iff]

end SigmaCompact

/-! ## The Lindelöf number (3.8.D.lindelof-number) -/

section LindelofNumber

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 3.8.D.lindelof-number: the *Lindelöf number* `l(X)` is the least cardinal `𝔪` such that
every open cover of `X` has an open refinement of cardinality `≤ 𝔪`. Here a cover or refinement is an
unindexed family `Set (Set X)` (D1), and its cardinality is the number of its members. -/
noncomputable def lindelofNumber (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {m : Cardinal.{u} | ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
    ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ Cardinal.mk 𝒱 ≤ m}

/-- Engelking 3.8.D.lindelof-number (bridge): `l(X) ≤ ℵ₀` iff every open cover of `X` has a countable open
refinement. -/
theorem lindelofNumber_le_aleph0_iff :
    lindelofNumber X ≤ Cardinal.aleph0 ↔
      ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
        ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ 𝒱.Countable := by
  constructor
  · intro h 𝒰 h𝒰
    have hne : {m : Cardinal.{u} | ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
        ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧
          Cardinal.mk 𝒱 ≤ m}.Nonempty :=
      ⟨Cardinal.mk (Set X), fun 𝒰 _ => ⟨𝒰, ‹_›, fun V hV => ⟨V, hV, subset_rfl⟩,
        (Cardinal.mk_le_mk_of_subset (subset_univ 𝒰)).trans
          (le_of_eq (Cardinal.mk_univ (α := Set X)))⟩⟩
    unfold lindelofNumber at h
    obtain ⟨𝒱, h1, h2, h3⟩ := (csInf_mem hne) 𝒰 h𝒰
    exact ⟨𝒱, h1, h2, Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 (h3.trans h))⟩
  · intro h
    unfold lindelofNumber
    refine csInf_le' ?_
    intro 𝒰 h𝒰
    obtain ⟨𝒱, h1, h2, h3⟩ := h 𝒰 h𝒰
    exact ⟨𝒱, h1, h2, Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 h3)⟩

/-- Engelking 3.8.D.lindelof-number-characterisation (bridge): a regular space has the Lindelöf property iff
`l(X) ≤ ℵ₀`. -/
theorem isLindelofSpace_iff_lindelofNumber_le (hreg : IsRegularSpace X) :
    IsLindelofSpace X ↔ lindelofNumber X ≤ Cardinal.aleph0 := by
  rw [lindelofNumber_le_aleph0_iff, IsLindelofSpace, countable_subcover_iff_countable_refinement]
  exact ⟨fun h => h.2, fun h => ⟨hreg, h⟩⟩

end LindelofNumber

/-! ## Setup for the theorem on locally finite closed unions (3.8.H.P-setup) -/

section SetupH

/-- Engelking 3.8.H.P-setup: a topological property `P` of spaces is a *locally finite closed sum property*
(the standing hypotheses of Section 3.8.H) when `P` is a topological property, is hereditary with respect to
closed subsets, and whenever a space `X` is the union of a locally finite family `{X_s}_{s ∈ S}` of closed
subspaces each having `P`, then `X` has `P`. The family is indexed (D1). -/
def IsLocallyFiniteClosedSumProperty (P : SpaceProperty.{u}) : Prop :=
  IsTopologicalProperty P ∧ IsHereditaryWrtClosed P ∧
    ∀ (X : Type u) [TopologicalSpace X] {S : Type u} (F : S → Set X),
      (∀ s, IsClosed (F s)) → LocallyFiniteFamily F → IsCover F → (∀ s, P (F s)) → P X

end SetupH

/-! ## The space `A(𝔪)` (Example 1.4.20, used in 3.8.13) -/

section ASpaceSection

/-- Engelking 1.4.20 (used in 3.8.13): the set `A(𝔪)` underlying the space `A(𝔪)`, for `𝔪 ≥ ℵ₀`: the discrete
space `D(𝔪)` together with one further point, which is `none`, the accumulation point `x₀`.
(The space of cardinality `𝔪 + 1`, which has the cardinality of `𝔪` when `𝔪` is infinite.) -/
def ASpace (m : Cardinal.{u}) : Type u := Option (DiscreteSpace m)

/-- Engelking 1.4.20 (used in 3.8.13): the topology of `A(𝔪)` is the one of Example 1.1.8 at the point
`x₀ = none`: the open sets are the sets not containing `x₀` together with the sets of finite complement.
This makes `A(𝔪)` the Alexandroff compactification of `D(𝔪)`. -/
instance (m : Cardinal.{u}) : TopologicalSpace (ASpace m) :=
  cofiniteAtPoint (none : ASpace m)

/-- Engelking 1.4.20 (bridge): an open set of `A(𝔪)` is a set not containing `x₀` or a set with finite
complement. -/
theorem isOpen_aSpace_iff (m : Cardinal.{u}) (U : Set (ASpace m)) :
    IsOpen U ↔ ((none : ASpace m) ∉ U ∨ Uᶜ.Finite) :=
  Iff.rfl

end ASpaceSection

end Engelking
