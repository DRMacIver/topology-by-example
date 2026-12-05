module

public import Mathlib
public import Engelking.Glossary.Ch2

@[expose] public section

/-!
# Glossary for Engelking, Section 3.1 (Compact spaces)

Conventions (book p. 129):
* A *compact space* is a Hausdorff space in which every open cover has a finite subcover:
  `Engelking.IsCompactSpace`. A *quasi-compact space* drops the Hausdorff clause and is Mathlib's
  `CompactSpace`.
* A *compact set* `F ⊆ X` is compact as a subspace: Mathlib's `IsCompact F`.
* Covers, refinements and the finite intersection property are indexed families (D1). Engelking's
  unindexed families are `Set (Set X)`.
* A neighbourhood of `x` is an open set containing `x` (`Engelking.IsNbhd`, §1.1).
* Characterisations of compactness by nets use `Net.{u, max u v}` (D5).

Item ids refer to `items/3.1.json`. Items that are Mathlib notions with no glossary definition here:
`CompactSpace` (quasi-compact), `IsCompact` (compact set), `OrderTopology` and `Preorder.topology`
(linearly ordered spaces).
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Covers and refinements (3.1.D.cover) -/

/-- Engelking 3.1.D.cover: an indexed family `B = {B_t}_{t∈T}` *refines* `A = {A_s}_{s∈S}` if for
every `t` there is an `s` with `B_t ⊆ A_s`. -/
def IsRefinement {X : Type*} {S T : Type*} (B : T → Set X) (A : S → Set X) : Prop :=
  ∀ t : T, ∃ s : S, B t ⊆ A s

/-- Engelking 3.1.D.cover: for `T ⊆ S`, the subfamily `{A_s}_{s∈T}` of `A = {A_s}_{s∈S}` is a
*subcover* of `A` when it is itself a cover of `X`. -/
def IsSubcover {X : Type*} {S : Type*} (A : S → Set X) (T : Set S) : Prop :=
  IsCover (fun s : T => A s)

/-- Engelking 3.1.D.cover (bridge): the subfamily indexed by `T` is a subcover iff the union of its
members is the whole space. -/
theorem isSubcover_iff {X : Type*} {S : Type*} {A : S → Set X} {T : Set S} :
    IsSubcover A T ↔ ⋃ s ∈ T, A s = univ := by
  unfold IsSubcover IsCover
  rw [Set.iUnion_subtype]

/-! ## Compact spaces (3.1.D.compact-space, 3.1.D.quasi-compact) -/

/-- Engelking 3.1.D.compact-space: `X` is a *compact space* if it is Hausdorff and every open cover
has a finite subcover. (Engelking's "quasi-compact" is Mathlib's `CompactSpace`, see
`isCompactSpace_iff`.) -/
def IsCompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ CompactSpace X

/-- Engelking 3.1.D.compact-space (bridge): Engelking's compact space is Mathlib's `T2Space` together
with Mathlib's `CompactSpace`. -/
theorem isCompactSpace_iff {X : Type u} [TopologicalSpace X] :
    IsCompactSpace X ↔ T2Space X ∧ CompactSpace X :=
  Iff.rfl

/-- Engelking 3.1.D.compact-space (bridge): the same, stated with `IsCompact univ`. -/
theorem isCompactSpace_iff_isCompact_univ {X : Type u} [TopologicalSpace X] :
    IsCompactSpace X ↔ T2Space X ∧ IsCompact (univ : Set X) := by
  rw [isCompactSpace_iff, isCompact_univ_iff]

/-- Engelking 3.1.D.quasi-compact / 3.1.D.compact-space, the "i.e." form of the definition (bridge):
`X` is quasi-compact iff for every indexed open cover `{U_s}_{s∈S}` of `X` some finite set `T ⊆ S`
of indices already covers `X`. -/
theorem compactSpace_iff_finite_subcover {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ {S : Type u} (U : S → Set X), (∀ s, IsOpen (U s)) → IsCover U →
      ∃ T : Finset S, ⋃ s ∈ T, U s = univ := by
  constructor
  · intro h S U hU hcov
    obtain ⟨T, hT⟩ := (isCompact_univ_iff.2 h).elim_finite_subcover U hU (by rw [hcov])
    exact ⟨T, eq_univ_of_univ_subset hT⟩
  · intro h
    rw [← isCompact_univ_iff]
    refine isCompact_of_finite_subcover fun U hU hcov => ?_
    obtain ⟨T, hT⟩ := h U hU (eq_univ_of_univ_subset hcov)
    exact ⟨T, by rw [hT]⟩

/-! ## The finite intersection property (3.1.D.fip) -/

/-- Engelking 3.1.D.fip: an indexed family `F = {F_s}_{s∈S}` of subsets of `X` has the *finite
intersection property* if the family is nonempty (`S` is nonempty) and `F_{s_1} ∩ … ∩ F_{s_k} ≠ ∅`
for every nonempty finite set `{s_1, …, s_k} ⊆ S`. -/
def FiniteIntersectionProperty {X : Type u} {S : Type*} (F : S → Set X) : Prop :=
  Nonempty S ∧ ∀ T : Finset S, T.Nonempty → (⋂ s ∈ T, F s).Nonempty

/-- Engelking 3.1.D.fip, for an unindexed family `𝓕 ⊆ Set X` (each member is its own index, D1). -/
def FiniteIntersectionPropertySet {X : Type u} (𝓕 : Set (Set X)) : Prop :=
  FiniteIntersectionProperty (fun A : 𝓕 => (A : Set X))

/-- Engelking 3.1.D.fip, used in 3.1.1 (bridge): `X` is quasi-compact iff every family of closed sets
with the finite intersection property has nonempty intersection. -/
theorem compactSpace_iff_closed_fip {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ {S : Type u} (F : S → Set X), (∀ s, IsClosed (F s)) →
      FiniteIntersectionProperty F → (⋂ s, F s).Nonempty := by
  constructor
  · intro hC S F hF hfip
    obtain ⟨⟨s0⟩, hfip'⟩ := hfip
    refine CompactSpace.iInter_nonempty hF fun T => ?_
    rcases T.eq_empty_or_nonempty with rfl | hT
    · obtain ⟨x, hx⟩ := hfip' {s0} (Finset.singleton_nonempty s0)
      exact ⟨x, by simp⟩
    · exact hfip' T hT
  · intro h
    rw [← isCompact_univ_iff]
    refine isCompact_of_finite_subcover fun U hU hcov => ?_
    by_contra hne
    simp only [not_exists] at hne
    have hcl : ∀ i, IsClosed (U i)ᶜ := fun i => (hU i).isClosed_compl
    have hfip : FiniteIntersectionProperty (fun i => (U i)ᶜ) := by
      refine ⟨?_, fun T hT => ?_⟩
      · obtain ⟨x, -, -⟩ := Set.not_subset.1 (hne ∅)
        obtain ⟨i, -⟩ := mem_iUnion.1 (hcov (mem_univ x))
        exact ⟨i⟩
      · obtain ⟨x, -, hx⟩ := Set.not_subset.1 (hne T)
        refine ⟨x, ?_⟩
        rw [mem_iInter₂]
        intro i hi hxi
        exact hx (mem_biUnion hi hxi)
    obtain ⟨y, hy⟩ := h (fun i => (U i)ᶜ) hcl hfip
    simp only [mem_iInter] at hy
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ y))
    exact hy i hi

/-! ## Networks and network weight (3.1.D.network, 3.1.D.network-weight) -/

/-- Engelking 3.1.D.network: a family `𝒩` of subsets of `X` is a *network* for `X` if for every
point `x` and every neighbourhood `U` of `x` there is `M ∈ 𝒩` with `x ∈ M ⊆ U`. -/
def IsNetwork {X : Type u} [TopologicalSpace X] (𝒩 : Set (Set X)) : Prop :=
  ∀ (x : X) (U : Set X), IsNbhd x U → ∃ M ∈ 𝒩, x ∈ M ∧ M ⊆ U

/-- Engelking 3.1.D.network (bridge): every base is a network. -/
theorem IsBase.isNetwork {X : Type u} [TopologicalSpace X] {B : Set (Set X)} (hB : IsBase B) :
    IsNetwork B := fun x U hU => by
  obtain ⟨V, hV, hxV, hVU⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x U hU
  exact ⟨V, hV, hxV, hVU⟩

/-- Engelking 3.1.D.network-weight: the *network weight* `nw(X)`, the least cardinality of a network
for `X`. -/
noncomputable def networkWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ | ∃ 𝒩 : Set (Set X), IsNetwork 𝒩 ∧ κ = Cardinal.mk 𝒩}

/-- Engelking 3.1.D.network-weight: the network weight is attained by some network. -/
theorem exists_isNetwork_mk_eq_networkWeight {X : Type u} [TopologicalSpace X] :
    ∃ 𝒩 : Set (Set X), IsNetwork 𝒩 ∧ Cardinal.mk 𝒩 = networkWeight X := by
  have hne : {κ : Cardinal.{u} | ∃ 𝒩 : Set (Set X), IsNetwork 𝒩 ∧ κ = Cardinal.mk 𝒩}.Nonempty :=
    ⟨_, _, (isBase_isOpen (X := X)).isNetwork, rfl⟩
  obtain ⟨𝒩, h1, h2⟩ := csInf_mem hne
  exact ⟨𝒩, h1, h2.symm⟩

/-- Engelking 3.1.D.network-weight: `nw(X) ≤ |𝒩|` for every network `𝒩`. -/
theorem networkWeight_le_mk {X : Type u} [TopologicalSpace X] {𝒩 : Set (Set X)}
    (h : IsNetwork 𝒩) : networkWeight X ≤ Cardinal.mk 𝒩 :=
  csInf_le' ⟨𝒩, h, rfl⟩

/-- Engelking 3.1.D.network-weight (bridge): the network weight is at most the weight, since a base
is a network. -/
theorem networkWeight_le_weight {X : Type u} [TopologicalSpace X] :
    networkWeight X ≤ weight X := by
  obtain ⟨B, hB, e⟩ := exists_isBase_mk_eq_weight (X := X)
  rw [← e]
  exact networkWeight_le_mk hB.isNetwork

/-! ## Pseudocharacter (3.1.F(a)-def) and the number h(X) (3.1.F(b)-def, 3.1.E(b)-def) -/

/-- Engelking 3.1.F(a)-def: `ψ(x, X)`, the least cardinality of a family `𝒰` of open sets whose
intersection is `{x}` (the book defines it in `T₁`-spaces; the definition makes sense in general). -/
noncomputable def pseudocharAt {X : Type u} [TopologicalSpace X] (x : X) : Cardinal.{u} :=
  sInf {κ | ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ κ = Cardinal.mk 𝒰}

/-- Engelking 3.1.F(a)-def: `ψ(X)`, the supremum of `ψ(x, X)` over the points `x` of `X`. -/
noncomputable def pseudocharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, pseudocharAt x

/-- Engelking 3.1.F(a)-def (bridge): in a `T₁`-space, `ψ(x, X)` is attained by a family of open sets
whose intersection is `{x}`. -/
theorem exists_mk_eq_pseudocharAt {X : Type u} [TopologicalSpace X] [T1Space X] (x : X) :
    ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ Cardinal.mk 𝒰 = pseudocharAt x := by
  have hne : {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧
      κ = Cardinal.mk 𝒰}.Nonempty := by
    refine ⟨Cardinal.mk {U : Set X | IsOpen U ∧ x ∈ U}, {U : Set X | IsOpen U ∧ x ∈ U},
      fun U hU => hU.1, ?_, rfl⟩
    apply Set.Subset.antisymm
    · intro y hy
      by_contra hyx
      have hxy : y ≠ x := by simpa using hyx
      exact hy {z : X | z ≠ y} ⟨isOpen_ne, fun h => hxy h.symm⟩ rfl
    · intro y hy
      rw [mem_singleton_iff.1 hy]
      intro U hU
      exact hU.2
  obtain ⟨𝒰, h1, h2, h3⟩ := csInf_mem hne
  exact ⟨𝒰, h1, h2, h3.symm⟩

/-- Engelking 3.1.F(b)-def: `χ(F, X)` for a set `F` is `charSet X F` (1.1 / 2.1). Auxiliary:
the character of any set is at most the cardinality of `Set X`. -/
theorem charSet_le_mk_set {X : Type u} [TopologicalSpace X] (A : Set X) :
    charSet X A ≤ Cardinal.mk (Set X) := by
  have hmem : Cardinal.mk {U : Set X | IsOpen U ∧ A ⊆ U} ∈
      {κ : Cardinal.{u} | ∃ B : Set (Set X), IsBaseAtSet A B ∧ κ = Cardinal.mk B} :=
    ⟨_, isBaseAtSet_isOpen A, rfl⟩
  exact (csInf_le' hmem).trans (Cardinal.mk_set_le _)

/-- Engelking 3.1.E(b)-def: a Hausdorff space `X` is of *pointwise countable type* if every point lies
in a compact set `F` with `χ(F, X) ≤ ℵ₀`. -/
def IsPointwiseCountableType (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ x : X, ∃ F : Set X, IsCompact F ∧ x ∈ F ∧ charSet X F ≤ Cardinal.aleph0

/-- Engelking 3.1.F(b)-def: the set of cardinals `m` such that every point of `X` lies in a compact
set `F` with `χ(F, X) ≤ m`. -/
def hSet (X : Type u) [TopologicalSpace X] : Set Cardinal.{u} :=
  {m | ∀ x : X, ∃ F : Set X, IsCompact F ∧ x ∈ F ∧ charSet X F ≤ m}

/-- Engelking 3.1.F(b)-def: `h(X)`, the smallest cardinal `m` such that every point of `X` lies in a
compact set `F` with `χ(F, X) ≤ m`. -/
noncomputable def hInvariant (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf (hSet X)

/-- Engelking 3.1.F(b)-def (bridge, the "hence" clause): for a Hausdorff space, `X` is of pointwise
countable type iff `h(X) ≤ ℵ₀`. -/
theorem isPointwiseCountableType_iff_hInvariant_le {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsPointwiseCountableType X ↔ hInvariant X ≤ Cardinal.aleph0 := by
  unfold IsPointwiseCountableType hInvariant
  constructor
  · rintro ⟨-, h⟩
    exact csInf_le' (show Cardinal.aleph0 ∈ hSet X from h)
  · intro h
    have hne : (hSet X).Nonempty :=
      ⟨Cardinal.mk (Set X), fun x => ⟨{x}, isCompact_singleton, mem_singleton x, charSet_le_mk_set _⟩⟩
    have hmem : ∀ x : X, ∃ F : Set X, IsCompact F ∧ x ∈ F ∧ charSet X F ≤ sInf (hSet X) :=
      csInf_mem hne
    refine ⟨inferInstance, fun x => ?_⟩
    obtain ⟨F, hFc, hxF, hle⟩ := hmem x
    exact ⟨F, hFc, hxF, hle.trans h⟩

/-! ## Weakly inaccessible cardinals (3.1.H.D.weakly-inaccessible) -/

/-- Engelking 3.1.H.D.weakly-inaccessible: the cardinal `N_α`, read as Mathlib's `ℵ_α`, is *weakly
inaccessible* if it is regular and `α` is a limit ordinal larger than `0`. -/
def IsWeaklyInaccessibleAleph (α : Ordinal.{u}) : Prop :=
  (Cardinal.aleph α).IsRegular ∧ Order.IsSuccLimit α ∧ 0 < α

/-! ## Irreducible mappings (3.1.C(def)) -/

/-- Engelking 3.1.C(def): a continuous mapping `f : X → Y` of `X` onto `Y` is *irreducible* if
`f(A) ≠ Y` for every proper closed subset `A ⊊ X`. -/
def IsIrreducibleMap {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ Function.Surjective f ∧ ∀ A : Set X, IsClosed A → A ≠ univ → f '' A ≠ univ

/-! ## Named spaces -/

/-- Engelking 1.4.20 (used in 3.1.25.a and 3.1.H): the discrete space `D(𝔪)` of cardinality `𝔪`,
realised on the type `𝔪.out` with the discrete topology. -/
def DiscreteSpace (m : Cardinal.{u}) : Type u := m.out

instance (m : Cardinal.{u}) : TopologicalSpace (DiscreteSpace m) := ⊥

instance (m : Cardinal.{u}) : DiscreteTopology (DiscreteSpace m) := ⟨rfl⟩

/-- Engelking 1.4.20 (bridge): `D(𝔪)` has cardinality `𝔪`. -/
theorem mk_discreteSpace (m : Cardinal.{u}) : Cardinal.mk (DiscreteSpace m) = m :=
  Cardinal.mk_out m

/-- Engelking 1.2.6 (used in 3.1.25.d): for a set `X`, the space `X` whose closed sets are the finite
subsets of `X` together with `X` itself. Its topology is `topologyOfClosedSets (finiteClosedFamily X)`. -/
def Example126Space (X : Type u) : Type u := X

instance (X : Type u) : TopologicalSpace (Example126Space X) :=
  topologyOfClosedSets (finiteClosedFamily X)

/-- Engelking 1.2.6 (bridge, used in 3.2.12): the identity of the underlying set, viewed as a map from `X`
into `Example126Space X`. Use it instead of a type ascription, which would not change the type. -/
def toExample126Space (X : Type u) : X → Example126Space X := id

/-- Engelking 3.1.26: the concentric circles `C₁ = {x² + y² = 1}` in the plane. -/
def circleC1 : Set (ℝ × ℝ) := {p | p.1 ^ 2 + p.2 ^ 2 = 1}

/-- Engelking 3.1.26: the concentric circle `C₂ = {x² + y² = 2}` in the plane. -/
def circleC2 : Set (ℝ × ℝ) := {p | p.1 ^ 2 + p.2 ^ 2 = 2}

/-- Engelking 3.1.D.alexandroff-double-circle: the underlying set `X = C₁ ∪ C₂` of the Alexandroff
double circle. -/
def AlexandroffDoubleCircle : Type := ↥(circleC1 ∪ circleC2)

/-- Engelking 3.1.26: rotation of the plane about the origin through the angle `t`. -/
noncomputable def rotPlane (t : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (Real.cos t * p.1 - Real.sin t * p.2, Real.sin t * p.1 + Real.cos t * p.2)

/-- Engelking 3.1.26: the *open* arc of `C₁` with centre `z` and length `1/j`, i.e. the points
`rotPlane t z` with `|t| < 1/(2j)` (the circle has radius 1, so arc length equals angle). The endpoints
are excluded: with the closed arc, (BP2) fails at the endpoints, so the book's neighbourhood system
(BP1)-(BP4) needs the open arc. -/
def arcOfC1 (z : ℝ × ℝ) (j : ℕ+) : Set (ℝ × ℝ) :=
  {w | ∃ t : ℝ, |t| < 1 / (2 * (j : ℝ)) ∧ w = rotPlane t z}

/-- Engelking 3.1.26: the projection of `C₁` onto `C₂` from the origin, `w ↦ √2 · w`. -/
noncomputable def projC1ToC2 (w : ℝ × ℝ) : ℝ × ℝ := Real.sqrt 2 • w

/-- Engelking 3.1.26: the set `U_j(z) = V_j ∪ p(V_j \ {z})` (for `z ∈ C₁`), as a subset of the double
circle, where `V_j` is the arc of `C₁` with centre `z` and length `1/j`. -/
def doubleCircleU (z : AlexandroffDoubleCircle) (j : ℕ+) : Set AlexandroffDoubleCircle :=
  {q | q.1 ∈ arcOfC1 z.1 j ∪ projC1ToC2 '' (arcOfC1 z.1 j \ {z.1})}

/-- Engelking 3.1.26: the neighbourhood system `𝓑(z)` of the Alexandroff double circle: for `z ∈ C₂`
it is `{{z}}`; for `z ∈ C₁` it is `{U_j(z)}_{j ≥ 1}`. -/
def doubleCircleNbhd (z : AlexandroffDoubleCircle) : Set (Set AlexandroffDoubleCircle) :=
  {U | (z.1 ∈ circleC1 ∧ ∃ j : ℕ+, U = doubleCircleU z j) ∨ (z.1 ∈ circleC2 ∧ U = {z})}

/-- Engelking 3.1.D.alexandroff-double-circle: the *Alexandroff double circle*, the set `C₁ ∪ C₂`
with the topology generated by the neighbourhood system `doubleCircleNbhd`.
Caution: the book's (BP1)-(BP4) are not verified in this file; translators must not rely on
`topologyOfNbhdSystem` unfolding to the book's open sets without proving them. -/
instance : TopologicalSpace AlexandroffDoubleCircle := topologyOfNbhdSystem doubleCircleNbhd

/-- Engelking 3.1.27: the ordinal space `W` of all ordinals `≤ ω₁` (Mathlib's `ω_ 1`). -/
def OrdinalW : Type 1 := ↥(Set.Iic (Ordinal.omega 1))

/-- Engelking 3.1.27: the ordinal `0` as a point of `W`. -/
def ordinalWZero : OrdinalW := ⟨0, Set.mem_Iic.2 zero_le⟩

/-- The linear order on `W` is that of the ordinals (as a subtype of `Set.Iic ω₁`). -/
noncomputable instance : LinearOrder OrdinalW := inferInstanceAs (LinearOrder (Set.Iic (Ordinal.omega 1)))

/-- Engelking 3.1.27: the base of `W`: all segments `{y, x] = {z : y < z ≤ x}` (`y < x`) together
with the one-point set `{0}`. -/
def ordinalWBase : Set (Set OrdinalW) :=
  {S | ∃ y x : OrdinalW, y < x ∧ S = {z | y < z ∧ z ≤ x}} ∪ {{ordinalWZero}}

/-- Engelking 3.1.27: `W` carries the topology generated by the base `ordinalWBase`. -/
noncomputable instance : TopologicalSpace OrdinalW := topologyOfBase ordinalWBase

/-- Engelking 3.1.27: `W₀ = W ∖ {ω₁}`. -/
def ordinalW0 : Set OrdinalW := {x | x.1 ≠ Ordinal.omega 1}

/-- Engelking 3.1.27 (named-space check): the one-point set `{0}` is open in `W`, so the instance on
`OrdinalW` really is the book's topology and not the topology of the underlying subtype. -/
theorem isOpen_ordinalWZero : IsOpen ({ordinalWZero} : Set OrdinalW) :=
  isOpen_generateFrom_of_mem (Or.inr rfl)

end Engelking
