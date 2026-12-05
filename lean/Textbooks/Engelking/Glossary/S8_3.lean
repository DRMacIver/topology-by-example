module

public import Mathlib
public import Engelking.Glossary.S8_2

@[expose] public section

/-!
# Glossary for Engelking, Section 8.3 (Totally bounded and complete uniform spaces)

Conventions (see `docs/glossary/8.3.md`):

* A uniform space is a set `X` with a uniformity `U : Set (Set (X × X))` satisfying `IsUniformity U` (S8_1).
  Entourages `V` are sets `V ⊆ X × X`; `|x - x'| < V` is `DistLT V x x'`, `δ(A) < V` is `DiamLT A V`, and the ball
  `B(x, V)` is `ballOf x V` (all S8_1).
* "Open", "closed" and "dense" refer to the topology induced by `U`. To keep the definitions free of the proof
  `hU : IsUniformity U`, they are stated through balls: `IsUniformOpen U G`, `IsUniformClosed U F`, `IsUniformDense U A`.
  The bridge lemmas identify them with `IsOpen`, `IsClosed` and `Dense` for the Mathlib topology `topOfUniformity U hU`.
* Families of subsets of `X` that Engelking leaves unindexed are `Set (Set X)` (decision D1). A filter in the family of
  all subsets of `X` is `IsEFilter` (S1_6), since Engelking's filters exclude `∅`.
* The finite intersection property of an unindexed family is `FiniteIntersectionPropertySet` (S3_1).
* Engelking's compact space (S3_1) is Hausdorff and quasi-compact. The topology induced by a uniformity is always
  Hausdorff, so `IsCompactUniform` states only the quasi-compactness part; see its docstring.
* A net is `Engelking.Net X` (S1_6).

Item ids refer to `items/8.3.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u v

/-! ### Totally bounded uniform spaces -/

section TotallyBounded

/-- Engelking 8.3.D.V-dense: a subset `A` of `X` is *`V`-dense* in `(X, 𝒰)` (for an entourage `V`) if for every
`x ∈ X` there is `x' ∈ A` with `|x - x'| < V`. -/
def IsVDense {X : Type u} (V : Set (X × X)) (A : Set X) : Prop :=
  ∀ x : X, ∃ x' ∈ A, DistLT V x x'

/-- Engelking 8.3.D.V-dense (auxiliary): a `V`-dense set is `W`-dense whenever `V ⊆ W`. -/
theorem IsVDense.mono {X : Type u} {V W : Set (X × X)} {A : Set X} (h : IsVDense V A) (hVW : V ⊆ W) :
    IsVDense W A := fun x => by
  obtain ⟨x', hx', hx⟩ := h x
  exact ⟨x', hx', hVW hx⟩

/-- Engelking 8.3.D.totally-bounded: a uniform space `(X, 𝒰)` is *totally bounded* if for every `V ∈ 𝒰` there is a
finite set `A ⊆ X` which is `V`-dense. A uniformity `𝒰` on a set `X` is totally bounded when `(X, 𝒰)` is. -/
def IsTotallyBoundedUniform {X : Type u} (U : Set (Set (X × X))) : Prop :=
  ∀ V ∈ U, ∃ A : Set X, A.Finite ∧ IsVDense V A

/-- Engelking 8.3.D.totally-bounded (bridge): a uniformity `𝒰` is totally bounded exactly when Mathlib's
`TotallyBounded` holds for the whole space, with the Mathlib uniform space `hU.uniformSpace` of `(X, 𝒰)`. -/
theorem isTotallyBoundedUniform_iff {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsTotallyBoundedUniform U ↔ @TotallyBounded X hU.uniformSpace univ := by
  have hmem : ∀ d : Set (X × X), d ∈ @uniformity X hU.uniformSpace ↔ ∃ V ∈ U, V ⊆ d := by
    intro d
    rw [hU.uniformity_eq]
    exact hU.mem_filter_iff
  constructor
  · intro h d hd
    obtain ⟨V, hV, hVd⟩ := (hmem d).1 hd
    obtain ⟨A, hAf, hA⟩ := h V hV
    refine ⟨A, hAf, fun x _ => ?_⟩
    obtain ⟨x', hx', hxV⟩ := hA x
    exact mem_iUnion₂.2 ⟨x', hx', hVd hxV⟩
  · intro h V hV
    obtain ⟨t, htf, hcov⟩ := h V ((hmem V).2 ⟨V, hV, subset_rfl⟩)
    refine ⟨t, htf, fun x => ?_⟩
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hcov (mem_univ x))
    exact ⟨y, hy, hxy⟩

end TotallyBounded

/-! ### Open, closed and dense sets of the topology induced by a uniformity -/

section Topology

/-- Engelking 8.3 (topology induced by `𝒰`, ball form, auxiliary): `G` is open in the topology induced by `𝒰`:
every `x ∈ G` has some `V ∈ 𝒰` with `B(x, V) ⊆ G`. -/
def IsUniformOpen {X : Type u} (U : Set (Set (X × X))) (G : Set X) : Prop :=
  ∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G

/-- Engelking 8.3.D.complete (closed sets): `F` is closed in the topology induced by `𝒰`, i.e. its complement is
uniformly open. -/
def IsUniformClosed {X : Type u} (U : Set (Set (X × X))) (F : Set X) : Prop :=
  IsUniformOpen U Fᶜ

/-- Engelking 8.3.10 (dense subset with respect to the topology induced by `𝒰`): every ball `B(x, V)`, `V ∈ 𝒰`,
meets `A`. -/
def IsUniformDense {X : Type u} (U : Set (Set (X × X))) (A : Set X) : Prop :=
  ∀ x : X, ∀ V ∈ U, (ballOf x V ∩ A).Nonempty

/-- Engelking 8.3.D.complete (bridge): uniformly open sets are exactly the open sets of the topology
`topOfUniformity U hU` induced by `𝒰`. -/
theorem isUniformOpen_iff_isOpen {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) {G : Set X} :
    IsUniformOpen U G ↔ @IsOpen X (topOfUniformity U hU) G :=
  Iff.rfl

/-- Engelking 8.3.D.complete (bridge): uniformly closed sets are exactly the closed sets of the topology
`topOfUniformity U hU` induced by `𝒰`. -/
theorem isUniformClosed_iff_isClosed {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) {F : Set X} :
    IsUniformClosed U F ↔ @IsClosed X (topOfUniformity U hU) F := by
  rw [← @isOpen_compl_iff X F (topOfUniformity U hU)]
  exact Iff.rfl

/-- Engelking 8.3.10 (bridge): `A` is dense in `(X, 𝒰)` in the sense of the induced topology exactly when every ball
`B(x, V)`, `V ∈ 𝒰`, meets `A`. -/
theorem isUniformDense_iff_dense {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) {A : Set X} :
    IsUniformDense U A ↔ @Dense X (topOfUniformity U hU) A := by
  let : TopologicalSpace X := topOfUniformity U hU
  have hnhds : ∀ x : X, ∀ V ∈ U, ballOf x V ∈ 𝓝 x := by
    intro x V hV
    have hinv : (SetRel.inv V : Set (X × X)) = V := (hU.diag V hV).2
    have hV' : SetRel.inv V ∈ @uniformity X hU.uniformSpace := by
      rw [hinv, hU.uniformity_eq]
      exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
    exact @SetRel.ball_mem_nhds X hU.uniformSpace x (SetRel.inv V) hV'
  constructor
  · intro h x
    rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨s, hst, hs, hxs⟩ := mem_nhds_iff.1 ht
    have hs' : IsUniformOpen U s := hs
    obtain ⟨V, hV, hVs⟩ := hs' x hxs
    obtain ⟨y, hyB, hyA⟩ := h x V hV
    exact ⟨y, hst (hVs hyB), hyA⟩
  · intro h x V hV
    exact (mem_closure_iff_nhds.1 (h x)) (ballOf x V) (hnhds x V hV)

end Topology

/-! ### Compact uniform spaces -/

section Compact

/-- Engelking 8.3.D.compact-uniform: a uniform space `(X, 𝒰)` is *compact* if the set `X` with the topology induced by
`𝒰` is a compact space. Here we state the quasi-compactness part: every cover of `X` by uniformly open sets
(indexed by any `ι : Type u`) has a finite subcover. Engelking's compact space also requires the Hausdorff property,
which holds for every uniform topology because (U4) makes `⋂𝒰 = Δ`; that clause is therefore not stated. -/
def IsCompactUniform {X : Type u} (U : Set (Set (X × X))) : Prop :=
  ∀ {ι : Type u} (W : ι → Set X), (∀ i, IsUniformOpen U (W i)) → (∀ x, ∃ i, x ∈ W i) →
    ∃ t : Finset ι, ∀ x, ∃ i ∈ t, x ∈ W i

/-- Engelking 8.3.D.compact-uniform (bridge): `(X, 𝒰)` is quasi-compact exactly when Mathlib's `CompactSpace` holds for
the topology `topOfUniformity U hU` induced by `𝒰`. -/
theorem isCompactUniform_iff_compactSpace {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsCompactUniform U ↔ @CompactSpace X (topOfUniformity U hU) := by
  let : TopologicalSpace X := topOfUniformity U hU
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  constructor
  · intro h ι W hW hcov
    obtain ⟨t, ht⟩ := h W (fun i => hW i) (fun x => by
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ x))
      exact ⟨i, hi⟩)
    refine ⟨t, fun x _ => ?_⟩
    obtain ⟨i, hi, hx⟩ := ht x
    exact mem_iUnion₂.2 ⟨i, hi, hx⟩
  · intro h ι W hW hcov
    obtain ⟨t, ht⟩ := h W (fun i => hW i) (fun x _ => mem_iUnion.2 (by
      obtain ⟨i, hi⟩ := hcov x
      exact ⟨i, hi⟩))
    refine ⟨t, fun x => ?_⟩
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 (ht (mem_univ x))
    exact ⟨i, hi, hx⟩

end Compact

/-! ### Cauchy nets and Cauchy filters -/

section Cauchy

/-- Engelking 8.3.D.cauchy-net: a net `{x_σ}` in `(X, 𝒰)` is a *Cauchy net* if for every `V ∈ 𝒰` there is `σ₀` with
`|x_σ - x_σ₀| < V` whenever `σ ≥ σ₀`. -/
def IsCauchyNet {X : Type u} (U : Set (Set (X × X))) (S : Net.{u, v} X) : Prop :=
  ∀ V ∈ U, ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → DistLT V (S.pt σ) (S.pt σ₀)

/-- Engelking 8.3.D.cauchy-filter: a filter `𝓕` in the family of all subsets of `X` (`IsEFilter`, S1_6) is a
*Cauchy filter in `(X, 𝒰)`* if for every `V ∈ 𝒰` there is `F ∈ 𝓕` with `δ(F) < V`. -/
def IsCauchyFilter {X : Type u} (U : Set (Set (X × X))) (F : Set (Set X)) : Prop :=
  IsEFilter F ∧ ∀ V ∈ U, ∃ A ∈ F, DiamLT A V

end Cauchy

/-! ### Complete uniform spaces -/

section Complete

/-- Engelking 8.3.D.arbitrarily-small: a family `𝓕` of subsets of `X` *contains arbitrarily small sets* if for every
`V ∈ 𝒰` there is `F ∈ 𝓕` with `δ(F) < V`. -/
def ContainsArbitrarilySmallSets {X : Type u} (U : Set (Set (X × X))) (𝓕 : Set (Set X)) : Prop :=
  ∀ V ∈ U, ∃ F ∈ 𝓕, DiamLT F V

/-- Engelking 8.3.D.complete: a uniform space `(X, 𝒰)` is *complete* if every family `𝓕` of closed subsets (for the
topology induced by `𝒰`) which has the finite intersection property and contains arbitrarily small sets has non-empty
intersection. A uniformity `𝒰` on `X` is complete when `(X, 𝒰)` is. -/
def IsCompleteUniform {X : Type u} (U : Set (Set (X × X))) : Prop :=
  ∀ 𝓕 : Set (Set X), (∀ F ∈ 𝓕, IsUniformClosed U F) → FiniteIntersectionPropertySet 𝓕 →
    ContainsArbitrarilySmallSets U 𝓕 → (⋂₀ 𝓕).Nonempty

/-- Engelking 8.3.D.completion (Theorem 8.3.12): `(Y, 𝒱)` is the *completion* of `(X, 𝒰)` if `(Y, 𝒱)` is a complete uniform
space and, for some subset `A` of `Y` dense with respect to the topology induced by `𝒱`, the space `(X, 𝒰)` is
uniformly isomorphic to the subspace `(A, 𝒱_A)` (S8_2). Theorem 8.3.12 asserts that such `(Y, 𝒱)` exists and is unique
up to uniform isomorphism. -/
def IsUniformCompletion {X : Type u} {Y : Type v} (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) : Prop :=
  IsUniformity U ∧ IsUniformity V ∧ IsCompleteUniform V ∧
    ∃ A : Set Y, IsUniformDense V A ∧ UniformlyIsomorphic U (subspaceUniformity V A)

end Complete

end Engelking

end
