module

public import Mathlib
public import Engelking.Glossary.S1_1
public import Engelking.Glossary.S1_2
public import Engelking.Glossary.S1_3
public import Engelking.Glossary.S1_4
public import Engelking.Glossary.S1_5
public import Engelking.Glossary.S1_6
public import Engelking.Glossary.S2_1

@[expose] public section

/-!
# Glossary for Engelking, Section 2.2 (Sums of spaces)

Conventions as in `S1_1`. Item ids refer to `items/2.2.json`.

Summary of choices:
* The sum `⊕_{s∈S} X_s` of a family of topological spaces is Mathlib's `Sigma` type `Σ s, X s`
  with its sum topology (`isOpen_sigma_iff` is Engelking's description of the open sets). Because
  the summands are indexed, the family need not be pairwise disjoint, which covers the book's
  "non-disjoint sum" (2.2.D.non-disjoint-sum) with no extra construction.
* The embedding `i_s : X_s → ⊕ X_s` is `Sigma.mk s`, and the sum of mappings `⊕ f_s` is `Sigma.map`.
* A sum of pairwise disjoint open subsets of a space `X` (the situation of 2.2.4) is identified with
  `X` by a homeomorphism (`exists_sum_homeomorph_of_isOpenPartition`).
* The additive properties (2.2.D.additive) are predicates on `SpaceProperty`, quantified over
  families of spaces in the universe `u` of the spaces, with the index type also in `Type u`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ### The sum of spaces -/

section Sum

/-- Engelking 2.2.D.sum (bridge): a set `U` of the sum `⊕_{s∈S} X_s` is open iff its trace on each
summand, `i_s⁻¹(U) = U ∩ X_s`, is open in `X_s`. This is the defining condition of the family
`𝒪` in the book. The sum itself is Mathlib's `Sigma` type. -/
theorem isOpen_sum_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (U : Set (Σ s, X s)) :
    IsOpen U ↔ ∀ s, IsOpen (Sigma.mk s ⁻¹' U : Set (X s)) :=
  isOpen_sigma_iff

/-- Engelking 2.2.D.i_s (bridge): each summand `X_s` is embedded in the sum `⊕ X_s` by `i_s`
(here `Sigma.mk s`). -/
theorem isEmbedding_i_s {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] (s : S) :
    Topology.IsEmbedding (Sigma.mk s : X s → Σ s, X s) :=
  Topology.IsEmbedding.sigmaMk

/-- Engelking 2.2.D.i_s (bridge): each summand is an open subspace of the sum, and
`i_s` is an open embedding. -/
theorem isOpenEmbedding_i_s {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] (s : S) :
    Topology.IsOpenEmbedding (Sigma.mk s : X s → Σ s, X s) :=
  Topology.IsOpenEmbedding.sigmaMk

/-- Engelking 2.2.E (sum of mappings, bridge): the sum `⊕ f_s` of the mappings is continuous iff
every `f_s` is continuous (the direction "if" is what is needed for 2.2.6 and 2.2.E(a)). -/
theorem continuous_sum_map_iff {S : Type u} {X Y : S → Type u}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X s → Y s) :
    Continuous (Sigma.map id f) ↔ ∀ s, Continuous (f s) :=
  continuous_sigma_map

/-- Engelking 2.2.E(a) (bridge): the sum `⊕ f_s` of mappings is open iff every `f_s` is open. -/
theorem isOpenMap_sum_map_iff {S : Type u} {X Y : S → Type u}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X s → Y s) :
    IsOpenMap (Sigma.map id f) ↔ ∀ s, IsOpenMap (f s) :=
  isOpenMap_sigma_map

/-- Engelking 2.2.E(a) (bridge): the sum `⊕ f_s` of mappings is an embedding iff every `f_s` is an
embedding (Mathlib's `IsEmbedding` is Engelking's homeomorphic embedding). -/
theorem isEmbedding_sum_map_iff {S : Type u} {X Y : S → Type u}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X s → Y s) :
    Topology.IsEmbedding (Sigma.map id f) ↔ ∀ s, Topology.IsEmbedding (f s) :=
  Topology.isEmbedding_sigmaMap Function.injective_id

/-- Engelking 2.2.4 (bridge): if a space `X` is the union of a family `{U_s}` of pairwise disjoint
open subsets, then `X` is homeomorphic to the sum `⊕ U_s` of the subspaces `U_s`, by a homeomorphism
that is the identity on each summand. This is the set-theoretic form of the sum: the translators
should use it to pass from "X = ⋃ X_s with X_s open and pairwise disjoint" to `⊕ X_s`. -/
theorem exists_sum_homeomorph_of_isOpenPartition {X : Type u} [TopologicalSpace X] {S : Type u}
    (U : S → Set X) (hopen : ∀ s, IsOpen (U s)) (hdisj : Pairwise fun s t => Disjoint (U s) (U t))
    (hcover : ⋃ s, U s = univ) :
    ∃ h : (Σ s, ↥(U s)) ≃ₜ X, ∀ (s : S) (x : ↥(U s)), h ⟨s, x⟩ = (x : X) := by
  classical
  let f : (Σ s, ↥(U s)) → X := fun p => p.2.1
  have hinj : Function.Injective f := by
    rintro ⟨s, x⟩ ⟨t, y⟩ h
    have hxy : (x : X) = y := h
    by_cases hst : s = t
    · subst hst
      have : x = y := Subtype.ext hxy
      rw [this]
    · exfalso
      have hx : (y : X) ∈ U s := hxy ▸ x.2
      exact Set.disjoint_left.1 (hdisj hst) hx y.2
  have hsurj : Function.Surjective f := by
    intro x
    have hx : x ∈ ⋃ s, U s := hcover ▸ mem_univ x
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  have hcont : Continuous (Equiv.ofBijective f ⟨hinj, hsurj⟩) :=
    continuous_sigma fun s => continuous_subtype_val
  have hopenMap : IsOpenMap (Equiv.ofBijective f ⟨hinj, hsurj⟩) := by
    intro W hW
    have himage : (Equiv.ofBijective f ⟨hinj, hsurj⟩) '' W =
        ⋃ s, Subtype.val '' ((fun y : ↥(U s) => (⟨s, y⟩ : Σ s, ↥(U s))) ⁻¹' W) := by
      ext x
      constructor
      · rintro ⟨⟨s, y⟩, hy, rfl⟩
        exact mem_iUnion.2 ⟨s, ⟨y, hy, rfl⟩⟩
      · intro hx
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        obtain ⟨y, hy, rfl⟩ := hs
        exact ⟨⟨s, y⟩, hy, rfl⟩
    rw [himage]
    exact isOpen_iUnion fun s => (hopen s).isOpenMap_subtype_val _ (isOpen_sigma_iff.1 hW s)
  exact ⟨(Equiv.ofBijective f ⟨hinj, hsurj⟩).toHomeomorphOfContinuousOpen hcont hopenMap,
    fun _ _ => rfl⟩

end Sum

/-! ### Additive properties -/

section Additive

/-- Engelking 2.2.D.additive: `P` is *`m`-additive* if for every family `{X_s}_{s∈S}` of spaces with
property `P`, where `|S| ≤ m`, the sum `⊕_{s∈S} X_s` has `P`. The index set `S` and the spaces
live in the universe `u`. -/
def IsMAdditive (m : Cardinal.{u}) (P : SpaceProperty.{u}) : Prop :=
  ∀ (S : Type u) (X : S → Type u) [∀ s, TopologicalSpace (X s)],
    Cardinal.mk S ≤ m → (∀ s, P (X s)) → P (Σ s, X s)

/-- Engelking 2.2.D.additive: `P` is *finitely additive* if for every finite family
`{X_s}_{s∈S}` of spaces with property `P`, the sum `⊕_{s∈S} X_s` has `P`. -/
def IsFinitelyAdditive (P : SpaceProperty.{u}) : Prop :=
  ∀ (S : Type u) (X : S → Type u) [∀ s, TopologicalSpace (X s)],
    Finite S → (∀ s, P (X s)) → P (Σ s, X s)

/-- Engelking 2.2.D.additive: `P` is *additive* if for every family `{X_s}_{s∈S}` of spaces with
property `P`, the sum `⊕_{s∈S} X_s` has `P`, with no restriction on the size of `S`. -/
def IsAdditive (P : SpaceProperty.{u}) : Prop :=
  ∀ (S : Type u) (X : S → Type u) [∀ s, TopologicalSpace (X s)],
    (∀ s, P (X s)) → P (Σ s, X s)

/-- Engelking 2.2.D.additive (bridge): a property is additive iff it is `m`-additive for every
cardinal `m` (take `m` to be the cardinality of the index set). -/
theorem isAdditive_iff_forall_isMAdditive {P : SpaceProperty.{u}} :
    IsAdditive P ↔ ∀ m : Cardinal.{u}, IsMAdditive m P := by
  constructor
  · intro h m S X _ _ hX
    exact h S X hX
  · intro h S X _ hX
    exact h (Cardinal.mk S) S X le_rfl hX

/-- Engelking 2.2.D.additive (bridge): an additive property is `m`-additive for every `m`. -/
theorem IsAdditive.isMAdditive {P : SpaceProperty.{u}} (h : IsAdditive P) (m : Cardinal.{u}) :
    IsMAdditive m P :=
  isAdditive_iff_forall_isMAdditive.1 h m

/-- Engelking 2.2.D.additive (bridge): `m`-additivity implies `m'`-additivity for `m' ≤ m`. -/
theorem IsMAdditive.mono {m m' : Cardinal.{u}} {P : SpaceProperty.{u}} (h : IsMAdditive m P)
    (hm : m' ≤ m) : IsMAdditive m' P :=
  fun S X _ hS hX => h S X (hS.trans hm) hX

/-- Engelking 2.2.D.additive (bridge): a finite sum of spaces is a sum over a family of
cardinality below `ℵ₀`; so `ℵ₀`-additivity (in particular `m`-additivity for `m ≥ ℵ₀`) implies
finite additivity. -/
theorem IsMAdditive.isFinitelyAdditive {m : Cardinal.{u}} {P : SpaceProperty.{u}}
    (h : IsMAdditive m P) (hm : Cardinal.aleph0 ≤ m) : IsFinitelyAdditive P :=
  fun S X _ _ hX => h S X ((Cardinal.lt_aleph0_of_finite S).le.trans hm) hX

/-- Engelking 2.2.D.additive (bridge): additivity implies finite additivity. -/
theorem IsAdditive.isFinitelyAdditive {P : SpaceProperty.{u}} (h : IsAdditive P) :
    IsFinitelyAdditive P :=
  fun S X _ _ hX => h S X hX

end Additive

end Engelking

end
