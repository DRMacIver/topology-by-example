module

public import Mathlib
public import Engelking.Glossary.Ch4

@[expose] public section

/-!
# Glossary for Engelking, Section 5.1 (Paracompact spaces)

Conventions, as in `S1_1` and `S4_4`.
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6: one universe for the space
  and for the index sets of families and covers quantified over it).
* Families. Covers and refinements are indexed families `A : S → Set X` (decision D1: indices are
  counted, and an unindexed family `𝓐 : Set (Set X)` is the indexed family in which each member is its
  own index). Notions stated for unindexed covers in the book have a `…Set` version.
* Paracompactness (5.1.D.paracompact) includes the Hausdorff property (Engelking's convention). Mathlib's
  `ParacompactSpace` does not, so `IsParacompact` is `T2Space ∧ ParacompactSpace`.
* Partitions of unity take values in the closed unit interval `unitInterval` (Mathlib's `I`).
  The book's "sum equals 1" is `HasSum _ 1` for nonnegative real terms.
* Item ids refer to `items/5.1.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ### Paracompact spaces -/

section Paracompact

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 5.1.D.paracompact: `X` is a *paracompact space* if it is Hausdorff and every open cover
of `X` has a locally finite open refinement. The cover and refinement are indexed families (decision
D1); refinements are indexed by a type in `Type u`. -/
def IsParacompact (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B

/-- Engelking 5.1.D.paracompact (bridge): Engelking's paracompactness is Mathlib's `ParacompactSpace`
together with the Hausdorff property. -/
theorem isParacompact_iff : IsParacompact X ↔ T2Space X ∧ ParacompactSpace X := by
  constructor
  · rintro ⟨h2, h⟩
    refine ⟨h2, ⟨fun α s hs hcov => ?_⟩⟩
    obtain ⟨T, B, hBc, hR, hlf⟩ := h α s ⟨hcov, hs⟩
    exact ⟨T, B, fun t => hBc.2 t, hBc.1, locallyFiniteFamily_iff.1 hlf, hR⟩
  · rintro ⟨h2, h⟩
    refine ⟨h2, fun S A hA => ?_⟩
    obtain ⟨T, B, hBo, hBc, hlf, hR⟩ := h.locallyFinite_refinement S A hA.2 hA.1
    exact ⟨T, B, ⟨hBc, hBo⟩, hR, locallyFiniteFamily_iff.2 hlf⟩

/-- Engelking 5.1.D.hereditarily-paracompact: `X` is *hereditarily paracompact* if every subspace of
`X` is paracompact. -/
def IsHereditarilyParacompact (X : Type u) [TopologicalSpace X] : Prop :=
  IsHereditarily IsParacompact X

/-- Engelking 5.1.D.hereditarily-paracompact (bridge): unfolding the definition. -/
theorem isHereditarilyParacompact_iff :
    IsHereditarilyParacompact X ↔ ∀ M : Set X, IsParacompact M :=
  Iff.rfl

end Paracompact

/-! ### Partitions of unity -/

section PartitionOfUnity

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 5.1.D.partition-of-unity: a family `{f_s}_{s ∈ S}` of continuous maps `X → I` is a
*partition of unity* on `X` if `∑ f_s(x) = 1` for every `x`, where the sum is understood as in the book
(a sum of nonnegative terms, which converges to `1`; this includes that only countably many terms are
nonzero). -/
def IsPartitionOfUnity {S : Type*} (f : S → X → unitInterval) : Prop :=
  (∀ s, Continuous (f s)) ∧ ∀ x : X, HasSum (fun s => (f s x : ℝ)) 1

/-- Engelking 5.1.D.partition-of-unity (bridge): at each point of a partition of unity only countably many
functions are nonzero. -/
theorem IsPartitionOfUnity.countable_support {S : Type*} {f : S → X → unitInterval}
    (h : IsPartitionOfUnity f) (x : X) :
    (Function.support fun s => (f s x : ℝ)).Countable :=
  (h.2 x).summable.countable_support

/-- Engelking 5.1.D.locally-finite-partition-of-unity: a partition of unity `{f_s}` is *locally finite*
if the cover `{f_s⁻¹((0,1])}_{s ∈ S}` is locally finite. -/
def IsLocallyFinitePartitionOfUnity {S : Type*} (f : S → X → unitInterval) : Prop :=
  IsPartitionOfUnity f ∧ LocallyFiniteFamily (fun s => {x : X | 0 < (f s x : ℝ)})

/-- Engelking 5.1.D.subordinated-partition: a partition of unity `{f_s}` is *subordinated to* a cover
`𝒜` if the cover `{f_s⁻¹((0,1])}_{s ∈ S}` is a refinement of `𝒜`. -/
def IsSubordinatedPartitionOfUnity {S : Type*} (f : S → X → unitInterval) (𝒜 : Set (Set X)) : Prop :=
  IsPartitionOfUnity f ∧ IsRefinement (fun s => {x : X | 0 < (f s x : ℝ)}) (fun A : 𝒜 => (A : Set X))

end PartitionOfUnity

/-! ### Stars and star refinements -/

section Star

variable {X : Type u}

/-- Engelking 5.1.D.star-of-set: the *star of a set `M` with respect to a cover `{A_s}`* is the union of
those members `A_s` that meet `M`. -/
def starOfSet {S : Type*} (A : S → Set X) (M : Set X) : Set X :=
  ⋃ (s : S) (_ : (M ∩ A s).Nonempty), A s

/-- Engelking 5.1.D.star-of-set (bridge): a point lies in the star of `M` iff it lies in some member
`A_s` meeting `M`. -/
theorem mem_starOfSet_iff {S : Type*} {A : S → Set X} {M : Set X} {y : X} :
    y ∈ starOfSet A M ↔ ∃ s, (M ∩ A s).Nonempty ∧ y ∈ A s := by
  simp only [starOfSet, mem_iUnion, exists_prop]

/-- Engelking 5.1.D.star-of-point: the *star of the point `x`* is the star of the one-point set `{x}`. -/
def starOfPoint {S : Type*} (A : S → Set X) (x : X) : Set X :=
  starOfSet A {x}

/-- Engelking 5.1.D.star-of-point (bridge): `y` lies in the star of `x` iff `y` and `x` lie in a common
member of the cover. -/
theorem mem_starOfPoint_iff {S : Type*} {A : S → Set X} {x y : X} :
    y ∈ starOfPoint A x ↔ ∃ s, x ∈ A s ∧ y ∈ A s := by
  simp only [starOfPoint, mem_starOfSet_iff, singleton_inter_nonempty]

/-- Engelking 5.1.D.star-refinement: the cover `{B_t}_{t ∈ T}` is a *star refinement* of `{A_s}_{s ∈ S}`
if for every `t` the star of `B_t` with respect to `{B_t}` lies in some `A_s`. -/
def IsStarRefinement {S T : Type*} (B : T → Set X) (A : S → Set X) : Prop :=
  ∀ t : T, ∃ s : S, starOfSet B (B t) ⊆ A s

/-- Engelking 5.1.D.star-refinement: the *barycentric refinement* condition: for every point `x`, the star
of `x` with respect to `{B_t}` lies in some `A_s`. Every star refinement is barycentric. -/
def IsBarycentricRefinement {S T : Type*} (B : T → Set X) (A : S → Set X) : Prop :=
  ∀ x : X, ∃ s : S, starOfPoint B x ⊆ A s

/-- Engelking 5.1.D.star-refinement, for unindexed covers `𝓑`, `𝓐 : Set (Set X)` (each member its own index). -/
def IsStarRefinementSet (𝓑 𝓐 : Set (Set X)) : Prop :=
  IsStarRefinement (fun B : 𝓑 => (B : Set X)) (fun A : 𝓐 => (A : Set X))

end Star

/-! ### Normal covers, collectionwise normality, full normality -/

section NormalCovers

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 5.1.D.normal-cover: an open cover `𝒲` is *normal* if there is a sequence `𝒲_1, 𝒲_2, …` of
open covers with `𝒲_1 = 𝒲` and each `𝒲_{i+1}` a star refinement of `𝒲_i`. Here the sequence is indexed
from `0` (so `W 0 = 𝒲`, and `W (i+1)` star-refines `W i`). -/
def IsNormalCover (𝒲 : Set (Set X)) : Prop :=
  ∃ W : ℕ → Set (Set X), W 0 = 𝒲 ∧
    ∀ i : ℕ, IsOpenCoverSet (W i) ∧ IsStarRefinementSet (W (i + 1)) (W i)

/-- Engelking 5.1.D.collectionwise-normal: `X` is *collectionwise normal* if it is `T₁` and for every
discrete family `{F_s}_{s ∈ S}` of closed sets there is a discrete family `{V_s}_{s ∈ S}` of open sets
with `F_s ⊆ V_s` for all `s`. The index type lies in `Type u` (decision D6). -/
def IsCollectionwiseNormal (X : Type u) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∀ (S : Type u) (F : S → Set X), (∀ s, IsClosed (F s)) → DiscreteFamily F →
    ∃ V : S → Set X, (∀ s, IsOpen (V s)) ∧ (∀ s, F s ⊆ V s) ∧ DiscreteFamily V

/-- Engelking 5.1.D.fully-normal: `X` is *fully normal* if every open cover has an open star refinement
(condition (iii) of Theorem 5.1.12, taken as the definition). -/
def IsFullyNormal (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 → ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ IsStarRefinementSet 𝒱 𝒰

/-- Engelking 5.1.D.closure-preserving: a family `{A_s}_{s ∈ S}` is *closure-preserving* if the closure of
the union over any `S₀ ⊆ S` equals the union of the closures. -/
def IsClosurePreserving {S : Type*} (A : S → Set X) : Prop :=
  ∀ S₀ : Set S, closure (⋃ s ∈ S₀, A s) = ⋃ s ∈ S₀, closure (A s)

end NormalCovers

/-! ### The modified topology `X_M` and the Michael line -/

section Modified

variable {X : Type u}

/-- Engelking 5.1.22 (`X_M`): the topology on `X` whose open sets are the sets `U ∪ K` with `U` open in
`X` and `K ⊆ X ∖ M`. -/
abbrev modifiedTopology [TopologicalSpace X] (M : Set X) : TopologicalSpace X where
  IsOpen W := ∃ U : Set X, IsOpen U ∧ ∃ K : Set X, K ⊆ Mᶜ ∧ W = U ∪ K
  isOpen_univ := ⟨univ, isOpen_univ, ∅, empty_subset _, by simp⟩
  isOpen_inter := by
    rintro _ _ ⟨U1, hU1, K1, hK1, rfl⟩ ⟨U2, hU2, K2, hK2, rfl⟩
    refine ⟨U1 ∩ U2, hU1.inter hU2, ((U1 ∪ K1) ∩ (U2 ∪ K2)) \ (U1 ∩ U2), ?_, ?_⟩
    · rintro x ⟨⟨h1 | h1, h2 | h2⟩, hn⟩ hM
      · exact hn ⟨h1, h2⟩
      · exact hK2 h2 hM
      · exact hK1 h1 hM
      · exact hK1 h1 hM
    · ext x
      simp only [Set.mem_union, Set.mem_inter_iff, Set.mem_sdiff]
      tauto
  isOpen_sUnion := by
    intro S hS
    have h : ∀ s ∈ S, ∃ U : Set X, IsOpen U ∧ ∃ K : Set X, K ⊆ Mᶜ ∧ s = U ∪ K := hS
    choose! U hU K hK hsUK using h
    refine ⟨⋃ s ∈ S, U s, isOpen_biUnion fun s hs => hU s hs, ⋃ s ∈ S, K s,
      Set.iUnion₂_subset fun s hs => hK s hs, ?_⟩
    ext x
    simp only [mem_sUnion, mem_union, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨s, hs, hx⟩
      rw [hsUK s hs] at hx
      rcases hx with h' | h'
      · exact Or.inl ⟨s, hs, h'⟩
      · exact Or.inr ⟨s, hs, h'⟩
    · rintro (⟨s, hs, hx⟩ | ⟨s, hs, hx⟩)
      · exact ⟨s, hs, by rw [hsUK s hs]; exact Or.inl hx⟩
      · exact ⟨s, hs, by rw [hsUK s hs]; exact Or.inr hx⟩

/-- Engelking 5.1.22 (`X_M`): the underlying set of `X_M`, i.e. `X` carrying the modified topology of `M`.
Use this type, not `X`, when a statement concerns `X_M`. -/
def ModifiedSpace (X : Type u) (_M : Set X) : Type u := X

/-- Engelking 5.1.22 (`X_M`): the topology of `X_M` is `modifiedTopology M`. -/
instance modifiedSpaceTopology [TopologicalSpace X] (M : Set X) :
    TopologicalSpace (ModifiedSpace X M) :=
  modifiedTopology (X := X) M

/-- Engelking 5.1.22 (`X_M`, bridge): a set open in `X` is open in `X_M`. This is the sense in which the
topology of `X_M` is finer than that of `X`. -/
theorem isOpen_modified_of_isOpen [TopologicalSpace X] {M : Set X} {U : Set X} (h : IsOpen U) :
    IsOpen[modifiedTopology M] U :=
  ⟨U, h, ∅, empty_subset _, (union_empty U).symm⟩

/-- Engelking 5.1.22: the identity of the underlying set, typed as a map `X → X_M`. Use it for points and sets of
`X_M`; a type ascription to `ModifiedSpace X M` would not change the type, and so not the topology. -/
def toModifiedSpace {X : Type u} (M : Set X) : X → ModifiedSpace X M := id

/-- Engelking 5.1.32 (Michael line): the Michael line `ℝ_ℚ` is the real line in which the rational numbers
`M = ℚ ⊂ ℝ` are kept as the subspace, and the irrationals (the complement of `M`) are open and discrete
(`X_M` with `M = ℚ`). -/
abbrev MichaelLine : Type := ModifiedSpace ℝ (Set.range (Rat.cast : ℚ → ℝ))

/-- Engelking 5.1.32: the identity `ℝ → Michael line`, typed. Use it instead of a type ascription. -/
def toMichaelLine : ℝ → MichaelLine := toModifiedSpace _

/-- Engelking 5.1.32 (Michael line, bridge): the open sets of the Michael line are the sets `U ∪ K` with `U`
open in `ℝ` and `K` a set of irrationals. -/
theorem isOpen_michaelLine_iff (A : Set MichaelLine) :
    IsOpen A ↔ ∃ U : Set ℝ, IsOpen U ∧ ∃ K : Set ℝ, K ⊆ (Set.range (Rat.cast : ℚ → ℝ))ᶜ ∧ A = U ∪ K :=
  Iff.rfl

end Modified

end Engelking
