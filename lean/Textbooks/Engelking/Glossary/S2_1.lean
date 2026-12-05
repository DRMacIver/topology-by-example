module

public import Mathlib
public import Engelking.Glossary.S1_1
public import Engelking.Glossary.S1_2
public import Engelking.Glossary.S1_3
public import Engelking.Glossary.S1_4
public import Engelking.Glossary.S1_5
public import Engelking.Glossary.S1_6

@[expose] public section

/-!
# Glossary for Engelking, Section 2.1 (Subspaces, embeddings, hereditary properties, extensions)

Conventions as in `S1_1`. Item ids refer to `items/2.1.json`.

Summary of choices:
* A subspace `M` of `X` is the type `↥M` (`Set X` coerced to a type) with Mathlib's subtype
  topology, which is Engelking's induced topology (`isOpen_subspace_iff` checks the book's
  description `{M ∩ U : U open in X}`).
* Closure in the subspace `M` (Engelking's `Ã`) is `closure A` for `A : Set ↥M`, and closure in `X`
  (Engelking's `Ā`) is `closure (Subtype.val '' A)`; `closure_subspace_eq_preimage` gives `Ã = Ā ∩ M`.
* Closed / open / dense subspaces are `IsClosed M`, `IsOpen M`, `Dense M`.
* Embeddings are Mathlib's `Topology.IsEmbedding` (a homeomorphic embedding in Engelking's sense).
* "Hereditary" properties are predicates on `SpaceProperty` (see `S1_4`), so that
  `IsHereditary IsNormalSpace` etc. are meaningful.
* `T5`-spaces are the hereditarily normal spaces (bridge to Mathlib's `T5Space`), and `T6`-spaces
  are the perfectly normal ones (`IsPerfectlyNormal`).
* Families `{A_s}` and mappings `f_s : A_s → Y` are indexed; the combination `∇ f_s` is given as a
  relation `IsCombination A f g` (the mapping `g : X → Y` restricts to `f_s` on each `A_s`), since
  Lean functions cannot be defined from a compatible family without a proof of covering.
* The character of a set `A` in `X` is `charSet X A`; `charSet X {x} = charAt x` (bridge).
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace Engelking

universe u

/-! ### Subspaces -/

section Subspace

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.subspace (bridge): a set `A ⊆ M` (viewed as `A : Set ↥M`) is open in the
subspace `M` iff `A` is the trace `M ∩ U` of an open set `U` of `X`. Here `Subtype.val '' A` is
`A` regarded as a subset of `X`. This is Engelking's description `{M ∩ U : U open in X}` of the
open sets of `M`. -/
theorem isOpen_subspace_iff {M : Set X} (A : Set M) :
    IsOpen A ↔ ∃ U : Set X, IsOpen U ∧ Subtype.val '' A = M ∩ U := by
  constructor
  · intro h
    obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 h
    exact ⟨U, hU, Subtype.image_preimage_coe M U⟩
  · rintro ⟨U, hU, hA⟩
    refine isOpen_induced_iff.2 ⟨U, hU, ?_⟩
    ext x
    constructor
    · intro hx
      have h2 : (x : X) ∈ M ∩ U := ⟨x.2, hx⟩
      rw [← hA] at h2
      obtain ⟨y, hy, hyx⟩ := h2
      rwa [Subtype.ext hyx] at hy
    · intro hx
      have h2 : (x : X) ∈ Subtype.val '' A := ⟨x, hx, rfl⟩
      rw [hA] at h2
      exact h2.2

/-- Engelking 2.1.1 (notation bridge): for `A ⊆ M`, the closure `Ã` of `A` in the subspace `M`
(Lean: `closure A`, with `A : Set ↥M`) equals `Ā ∩ M`, where `Ā` is the closure in `X` of
`Subtype.val '' A`. -/
theorem closure_subspace_eq_preimage {M : Set X} (A : Set M) :
    closure A = Subtype.val ⁻¹' closure (Subtype.val '' A) :=
  Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image A

/-- Engelking 2.1.D.embedding-closed-open-iff (bridge): the embedding `i_M` is a closed embedding
iff `M` is a closed subset of `X`. -/
theorem isClosedEmbedding_subtypeVal_iff {M : Set X} :
    Topology.IsClosedEmbedding (Subtype.val : M → X) ↔ IsClosed M := by
  constructor
  · intro h
    simpa using h.isClosed_range
  · exact fun h => h.isClosedEmbedding_subtypeVal

/-- Engelking 2.1.D.embedding-closed-open-iff (bridge): the embedding `i_M` is an open embedding
iff `M` is an open subset of `X`. -/
theorem isOpenEmbedding_subtypeVal_iff {M : Set X} :
    Topology.IsOpenEmbedding (Subtype.val : M → X) ↔ IsOpen M := by
  constructor
  · intro h
    simpa using h.isOpen_range
  · exact fun h => h.isOpenEmbedding_subtypeVal

end Subspace

/-! ### Hereditary properties and separation-type classes -/

section Hereditary

/-- Engelking 2.1.D.hereditary: a topological property `P` is *hereditary* if every subspace of a
space with `P` also has `P`. -/
def IsHereditary (P : SpaceProperty.{u}) : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], P X → ∀ M : Set X, P M

/-- Engelking 2.1.D.hereditary (with respect to closed subsets): every closed subspace of a space
with `P` has `P`. -/
def IsHereditaryWrtClosed (P : SpaceProperty.{u}) : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], P X → ∀ M : Set X, IsClosed M → P M

/-- Engelking 2.1.D.hereditary (with respect to open subsets): every open subspace of a space
with `P` has `P`. -/
def IsHereditaryWrtOpen (P : SpaceProperty.{u}) : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], P X → ∀ M : Set X, IsOpen M → P M

/-- Engelking 2.1.D.hereditary (bridge): a hereditary property is hereditary with respect to
closed subsets. -/
theorem IsHereditary.wrtClosed {P : SpaceProperty.{u}} (h : IsHereditary P) :
    IsHereditaryWrtClosed P :=
  fun X _ hX M _ => h X hX M

/-- Engelking 2.1.D.hereditary (bridge): a hereditary property is hereditary with respect to
open subsets. -/
theorem IsHereditary.wrtOpen {P : SpaceProperty.{u}} (h : IsHereditary P) :
    IsHereditaryWrtOpen P :=
  fun X _ hX M _ => h X hX M

/-- Engelking 2.1.D.hereditarily: `X` has the property `P` *hereditarily* if every subspace of `X`
has `P`. -/
def IsHereditarily (P : SpaceProperty.{u}) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ M : Set X, P M

/-- Engelking 2.1.D.hereditarily-normal: `X` is *hereditarily normal* if every subspace of `X` is
normal (in the book's sense, including `T₁`). -/
def IsHereditarilyNormal (X : Type u) [TopologicalSpace X] : Prop :=
  IsHereditarily IsNormalSpace X

/-- Engelking 2.1.D.hereditarily-normal (bridge): unfolding the definition. -/
theorem isHereditarilyNormal_iff {X : Type u} [TopologicalSpace X] :
    IsHereditarilyNormal X ↔ ∀ M : Set X, IsNormalSpace M :=
  Iff.rfl

/-- Engelking 2.1.D.hereditarily-separable: `X` is *hereditarily separable* if every subspace of
`X` is separable. -/
def IsHereditarilySeparable (X : Type u) [TopologicalSpace X] : Prop :=
  IsHereditarily Separable X

/-- Engelking 2.1.D.hereditarily-separable (bridge): every subspace is a separable space in
Mathlib's sense. -/
theorem isHereditarilySeparable_iff {X : Type u} [TopologicalSpace X] :
    IsHereditarilySeparable X ↔ ∀ M : Set X, SeparableSpace M :=
  forall_congr' fun _ => separable_iff

/-- Engelking 2.1.D.T5-T6: a *T₅-space* is a hereditarily normal space. -/
abbrev IsT5Space (X : Type u) [TopologicalSpace X] : Prop := IsHereditarilyNormal X

/-- Engelking 2.1.D.T5-T6: a *T₆-space* is a perfectly normal space (in the book's sense). -/
abbrev IsT6Space (X : Type u) [TopologicalSpace X] : Prop := IsPerfectlyNormal X

/-- Engelking 2.1.D.T5-T6 (bridge): `X` is a T₅-space (hereditarily normal) iff Mathlib's
`T5Space X`, which is `T₁` plus complete normality. Engelking's (iii) in Theorem 2.1.7 is the
characterization of this notion. -/
theorem isT5Space_iff_t5Space {X : Type u} [TopologicalSpace X] :
    IsT5Space X ↔ T5Space X := by
  constructor
  · intro h
    have : T1Space (Set.univ : Set X) := (isNormalSpace_iff.1 (h Set.univ)).1
    have hT1 : T1Space X :=
      Topology.IsEmbedding.t1Space (Homeomorph.Set.univ X).symm.isEmbedding
    exact { toT1Space := hT1
            toCompletelyNormalSpace :=
              completelyNormalSpace_iff_forall_normalSpace.2 fun M => (isNormalSpace_iff.1 (h M)).2 }
  · intro h M
    exact isNormalSpace_iff.2
      ⟨inferInstance, completelyNormalSpace_iff_forall_normalSpace.1 inferInstance M⟩

end Hereditary

/-! ### Separated sets -/

section Separated

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.separated-sets: `A` and `B` are *separated* if `A ∩ B̄ = ∅ = Ā ∩ B`. -/
def AreSeparated (A B : Set X) : Prop :=
  A ∩ closure B = ∅ ∧ closure A ∩ B = ∅

/-- Engelking 2.1.D.separated-sets (bridge): separation is disjointness from the other set's
closure, in both directions. -/
theorem areSeparated_iff_disjoint {A B : Set X} :
    AreSeparated A B ↔ Disjoint A (closure B) ∧ Disjoint (closure A) B := by
  simp only [AreSeparated, Set.disjoint_iff_inter_eq_empty]

end Separated

/-! ### Extensions of mappings -/

section Extension

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.extendable: a mapping `f : M → Y` defined on a subspace `M` of `X` is
*continuously extendable over `X`* if there is a continuous `F : X → Y` with `F|M = f`. -/
def IsContinuouslyExtendable {Y : Type*} [TopologicalSpace Y] (M : Set X) (f : M → Y) : Prop :=
  ∃ F : X → Y, Continuous F ∧ M.domRestrict F = f

/-- Engelking 2.1.D.extendable (bridge): a continuously extendable mapping is continuous. -/
theorem IsContinuouslyExtendable.continuous {Y : Type*} [TopologicalSpace Y] {M : Set X}
    {f : M → Y} (h : IsContinuouslyExtendable M f) : Continuous f := by
  obtain ⟨F, hF, rfl⟩ := h
  exact hF.comp continuous_subtype_val

end Extension

/-! ### Compatible mappings and their combination -/

section Combination

variable {S : Type*} {X : Type*} {Y : Type*}

/-- Engelking 2.1.D.compatible-mappings-and-combination: the mappings `f_s : A_s → Y` are
*compatible* if any two of them agree on the intersection of their domains,
`f_{s₁}|A_{s₁} ∩ A_{s₂} = f_{s₂}|A_{s₁} ∩ A_{s₂}`. -/
def AreCompatible (A : S → Set X) (f : ∀ s, A s → Y) : Prop :=
  ∀ s₁ s₂ (x : X) (h₁ : x ∈ A s₁) (h₂ : x ∈ A s₂), f s₁ ⟨x, h₁⟩ = f s₂ ⟨x, h₂⟩

/-- Engelking 2.1.D.compatible-mappings-and-combination: `g : X → Y` is the *combination*
`∇_{s∈S} f_s` of the family `{f_s}` (over the sets `A_s`) iff `g` restricts to `f_s` on each `A_s`,
i.e. `f(x) = f_s(x)` for `x ∈ A_s`. -/
def IsCombination (A : S → Set X) (f : ∀ s, A s → Y) (g : X → Y) : Prop :=
  ∀ s (x : A s), g x = f s x

/-- Engelking 2.1.D.compatible-mappings-and-combination (bridge): if `{A_s}` covers `X` and the
`f_s` are compatible, a combination exists. -/
theorem exists_isCombination {A : S → Set X} (hA : IsCover A) (f : ∀ s, A s → Y)
    (hf : AreCompatible A f) : ∃ g : X → Y, IsCombination A f g := by
  classical
  have hx : ∀ x : X, ∃ s, x ∈ A s := isCover_iff_forall_exists.1 hA
  refine ⟨fun x => f (hx x).choose ⟨x, (hx x).choose_spec⟩, fun s x => ?_⟩
  exact hf _ _ _ (hx x).choose_spec x.2

/-- Engelking 2.1.D.compatible-mappings-and-combination (bridge): a combination of compatible
mappings over a cover is unique. -/
theorem IsCombination.eq {A : S → Set X} (hA : IsCover A) {f : ∀ s, A s → Y} {g g' : X → Y}
    (hg : IsCombination A f g) (hg' : IsCombination A f g') : g = g' := by
  funext x
  obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA x
  exact (hg s ⟨x, hs⟩).trans (hg' s ⟨x, hs⟩).symm

end Combination

/-! ### Character of a set -/

section BaseAtSet

universe w

variable {X : Type w} [TopologicalSpace X]

/-- Engelking 2.1.D.base-at-set-and-character: `B` is a *base for the space `X` at the set `A`*
if all members of `B` are open and contain `A`, and every open `V ⊇ A` contains some `U ∈ B`
with `A ⊆ U`. -/
def IsBaseAtSet (A : Set X) (B : Set (Set X)) : Prop :=
  (∀ U ∈ B, IsOpen U ∧ A ⊆ U) ∧ ∀ V : Set X, IsOpen V → A ⊆ V → ∃ U ∈ B, A ⊆ U ∧ U ⊆ V

/-- Engelking 2.1.D.base-at-set-and-character (auxiliary): the family of all open sets containing
`A` is a base at `A`. -/
theorem isBaseAtSet_isOpen (A : Set X) : IsBaseAtSet A {U : Set X | IsOpen U ∧ A ⊆ U} :=
  ⟨fun _ hU => hU, fun V hV hAV => ⟨V, ⟨hV, hAV⟩, hAV, subset_rfl⟩⟩

/-- Engelking 2.1.D.base-at-set-and-character: the *character* `χ(A, X)` of a set `A` in `X`, the
least cardinality of a base for `X` at `A`. -/
noncomputable def charSet (X : Type w) [TopologicalSpace X] (A : Set X) : Cardinal.{w} :=
  sInf {κ | ∃ B : Set (Set X), IsBaseAtSet A B ∧ κ = Cardinal.mk B}

/-- Engelking 2.1.D.base-at-set-and-character: the character of a set is attained by some base. -/
theorem exists_isBaseAtSet_mk_eq_charSet (A : Set X) :
    ∃ B : Set (Set X), IsBaseAtSet A B ∧ Cardinal.mk B = charSet X A := by
  have h : charSet X A ∈ {κ | ∃ B : Set (Set X), IsBaseAtSet A B ∧ κ = Cardinal.mk B} :=
    csInf_mem ⟨_, _, isBaseAtSet_isOpen A, rfl⟩
  obtain ⟨B, hB, e⟩ := h
  exact ⟨B, hB, e.symm⟩

/-- Engelking 2.1.D.base-at-set-and-character: `χ(A,X) ≤ |B|` for every base `B` at `A`. -/
theorem charSet_le_mk {A : Set X} {B : Set (Set X)} (hB : IsBaseAtSet A B) :
    charSet X A ≤ Cardinal.mk B :=
  csInf_le' ⟨B, hB, rfl⟩

/-- Engelking 2.1.D.base-at-set-and-character: `χ(A,X) ≤ m` iff some base at `A` has cardinality
at most `m`. -/
theorem charSet_le_iff {A : Set X} {m : Cardinal.{w}} :
    charSet X A ≤ m ↔ ∃ B : Set (Set X), IsBaseAtSet A B ∧ Cardinal.mk B ≤ m := by
  constructor
  · intro h
    obtain ⟨B, hB, e⟩ := exists_isBaseAtSet_mk_eq_charSet A
    exact ⟨B, hB, e ▸ h⟩
  · rintro ⟨B, hB, h⟩
    exact (charSet_le_mk hB).trans h

/-- Engelking 2.1.D.base-at-set-and-character (bridge): a base at the singleton `{x}` is exactly a
base at the point `x` (Engelking 1.1.D.base-at-point). -/
theorem isBaseAtSet_singleton_iff {x : X} {B : Set (Set X)} :
    IsBaseAtSet {x} B ↔ IsBaseAt x B := by
  simp only [IsBaseAtSet, IsBaseAt, IsNbhd, singleton_subset_iff, and_imp]

/-- Engelking 2.1.D.base-at-set-and-character (bridge): `χ({x}, X) = χ(x, X)`. -/
theorem charSet_singleton (x : X) : charSet X {x} = charAt x := by
  unfold charSet charAt
  simp only [isBaseAtSet_singleton_iff]

end BaseAtSet

/-! ### Embeddability -/

section Embeddable

/-- Engelking 2.1.D.homeomorphic-embedding: `X` is *embeddable* in `Y` if there is a homeomorphic
embedding `X → Y`, i.e. a mapping that is an embedding in Mathlib's sense
(`Topology.IsEmbedding`). -/
def IsEmbeddableIn (X : Type*) (Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ f : X → Y, Topology.IsEmbedding f

end Embeddable

end Engelking

end
