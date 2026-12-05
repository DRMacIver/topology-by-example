module

public import Mathlib
public import Engelking.Glossary.S3_1
public import Engelking.Glossary.S3_2

@[expose] public section

/-!
# Glossary for Engelking, Section 3.3 (Locally compact spaces. k-spaces)

Conventions (book pp. 154–162):
* "Compact space" is Engelking's `IsCompactSpace` (Hausdorff and quasi-compact, §3.1). A *compact
  subspace* `Z ⊆ X` is a subset that is a compact space in the subspace topology, so we write
  `IsCompactSpace ↥Z`; this includes the Hausdorff clause for `Z`.
* A neighbourhood of `x` is an open set containing `x` (`Engelking.IsNbhd`, §1.1).
* `IsQuotientMapping` (§2.4) is Engelking's quotient mapping: a continuous map onto.
* Families of subsets that the book leaves unindexed are `Set (Set X)` (D1).
* Universes: the witness space `Y` in the definition of a k-space, and the spaces `KX X` and
  `Xtilde X`, live in the universe of `X` (D6).

Item ids refer to `items/3.3.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Locally compact spaces (3.3.D.locally-compact) -/

/-- Engelking 3.3.D.locally-compact: `X` is a *locally compact space* if for every `x ∈ X` there is a
neighbourhood `U` of `x` (an open set containing `x`) such that the closure `Ū` is a compact
subspace of `X`. "Compact subspace" is `IsCompactSpace ↥(closure U)`: Hausdorff and quasi-compact,
as in §3.1. -/
def IsLocallyCompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsNbhd x U ∧ IsCompactSpace ↥(closure U)

/-- Engelking 3.3.D.locally-compact (bridge): for Hausdorff `X`, Engelking's locally compact space is
exactly Mathlib's `LocallyCompactSpace`. -/
theorem isLocallyCompactSpace_iff_locallyCompactSpace {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsLocallyCompactSpace X ↔ LocallyCompactSpace X := by
  constructor
  · intro h
    have : WeaklyLocallyCompactSpace X :=
      ⟨fun x => by
        obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := h x
        exact ⟨closure U, isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2,
          mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩⟩
    exact WeaklyLocallyCompactSpace.locallyCompactSpace
  · intro h x
    obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds x
    have hKc : IsClosed K := hK.isClosed
    have hcl : IsCompact (closure (interior K)) :=
      hK.of_isClosed_subset isClosed_closure (closure_minimal interior_subset hKc)
    exact ⟨interior K, ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hKn⟩,
      isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcl⟩⟩

/-! ## k-spaces (3.3.D.k-space, 3.3.D.lc-is-k) -/

/-- Engelking 3.3.D.k-space: `X` is a *k-space* if `X` is Hausdorff and `X` is the image of a
locally compact space under a quotient mapping.

The witness `Y` is required to live in the universe of `X` (D6). The book quantifies over all
spaces `Y`; for statements about a given `X` this is the standard one-universe reading. -/
def IsKSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
    IsLocallyCompactSpace Y ∧ IsQuotientMapping f

/-- Engelking 3.3.D.lc-is-k: every Hausdorff locally compact space is a k-space (the identity is a
quotient mapping). -/
theorem isKSpace_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : IsLocallyCompactSpace X) : IsKSpace X :=
  ⟨inferInstance, X, inferInstance, id, h, isQuotientMapping_iff.2 ⟨continuous_id, IsQuotientMap.id⟩⟩

/-! ## The family 𝒵(X) and the space X̃ (3.3.D.Z-X-notation) -/

/-- Engelking 3.3.D.Z-X-notation: `𝒵(X)`, the family of all non-empty compact subspaces of `X`
(an unindexed family, so a `Set (Set X)`, D1). -/
def nonemptyCompactFamily (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {Z | Z.Nonempty ∧ IsCompactSpace ↥Z}

/-- Engelking 3.3.D.Z-X-notation: `X̃ = ⊕_{Z ∈ 𝒵(X)} Z`, the topological sum (Mathlib's `Sigma`
type with its sum topology) of the spaces `Z` over the family `𝒵(X)`. Each summand carries the
subspace topology from `X`. Declared with `abbrev` so that instances on `Sigma` apply to it. -/
abbrev Xtilde (X : Type u) [TopologicalSpace X] : Type u :=
  Σ Z : ↥(nonemptyCompactFamily X), ↥(Z.1)

/-- Engelking 3.3.D.Z-X-notation: the mapping `f = ▽_{Z ∈ 𝒵(X)} i_Z : X̃ → X`, which on the summand
indexed by `Z` is the inclusion of `Z` into `X`. -/
def Xtilde.fold (X : Type u) [TopologicalSpace X] : Xtilde X → X :=
  fun p => p.2.1

/-- Engelking 3.3.D.Z-X-notation (bridge): the fold mapping `▽ i_Z` is continuous. -/
theorem Xtilde.continuous_fold (X : Type u) [TopologicalSpace X] :
    Continuous (Xtilde.fold X) :=
  continuous_sigma fun _ => continuous_subtype_val

/-! ## The space kX (3.3.D.kX) -/

/-- Engelking 3.3.D.kX: the family 𝒞 of subsets `A ⊆ X` whose intersection with every compact
subspace `Z` of `X` is closed in `Z`. -/
def kClosedFamily (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {A | ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)}

/-- Engelking 3.3.D.kX (membership in 𝒞). -/
theorem mem_kClosedFamily {X : Type u} [TopologicalSpace X] {A : Set X} :
    A ∈ kClosedFamily X ↔ ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z) :=
  Iff.rfl

/-- Engelking 3.3.D.kX: the space `kX`. It is the set `X` carrying the topology whose closed sets are
the members of 𝒞 (`kClosedFamily X`). Declared as a type synonym, so `KX X` never silently uses the
topology of `X`. Use `KX.mk : X → KX X` and `KX.toX : KX X → X` to move between the two (both are
the identity on the underlying set). -/
def KX (X : Type u) : Type u := X

namespace KX

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 3.3.D.kX: the identity `X → kX` on points. -/
def mk (x : X) : KX X := x

/-- Engelking 3.3.D.kX: the identity `kX → X` on points. -/
def toX (x : KX X) : X := x

/-- Engelking 3.3.D.kX: 𝒞 contains `∅` (the closed sets of `kX` include `∅`). -/
theorem empty_mem_kClosedFamily : (∅ : Set X) ∈ kClosedFamily X :=
  mem_kClosedFamily.2 fun Z _ => by
    rw [Set.preimage_empty]
    exact isClosed_empty

/-- Engelking 3.3.D.kX: 𝒞 is closed under arbitrary intersections. -/
theorem sInter_mem_kClosedFamily (A : Set (Set X)) (hA : A ⊆ kClosedFamily X) :
    ⋂₀ A ∈ kClosedFamily X :=
  mem_kClosedFamily.2 fun Z hZ => by
    rw [Set.preimage_sInter]
    exact isClosed_biInter fun B hB => (mem_kClosedFamily.1 (hA hB)) Z hZ

/-- Engelking 3.3.D.kX: 𝒞 is closed under finite unions. -/
theorem union_mem_kClosedFamily {A B : Set X} (hA : A ∈ kClosedFamily X)
    (hB : B ∈ kClosedFamily X) : A ∪ B ∈ kClosedFamily X :=
  mem_kClosedFamily.2 fun Z hZ => by
    rw [Set.preimage_union]
    exact ((mem_kClosedFamily.1 hA) Z hZ).union ((mem_kClosedFamily.1 hB) Z hZ)

/-- Engelking 3.3.D.kX: the topology of `kX`, with 𝒞 as its family of closed sets. -/
instance instTopologicalSpace : TopologicalSpace (KX X) :=
  @TopologicalSpace.ofClosed (KX X) (kClosedFamily X) (empty_mem_kClosedFamily (X := X))
    (fun A hA => sInter_mem_kClosedFamily (X := X) A hA)
    (fun _ hA _ hB => union_mem_kClosedFamily (X := X) hA hB)

/-- Engelking 3.3.D.kX (bridge): a subset of `kX` is closed iff it meets every compact subspace of
`X` in a set closed in that subspace. -/
theorem isClosed_iff {A : Set (KX X)} :
    IsClosed A ↔ ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z) := by
  rw [← isOpen_compl_iff]
  change Aᶜᶜ ∈ kClosedFamily X ↔ _
  rw [compl_compl]
  exact mem_kClosedFamily

/-- Engelking 3.3.D.kX (bridge): the identity `kX → X` is continuous, since every closed set of `X`
belongs to 𝒞. -/
theorem continuous_toX : Continuous (KX.toX : KX X → X) := by
  refine continuous_iff_isClosed.2 fun s hs => isClosed_iff.2 fun Z _ => ?_
  exact hs.preimage continuous_subtype_val

end KX

end Engelking
