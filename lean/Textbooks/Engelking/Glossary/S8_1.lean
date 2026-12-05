module

public import Mathlib
public import Engelking.Glossary.Ch7

@[expose] public section

/-!
# Glossary for Engelking, Section 8.1 (Uniform spaces)

Conventions (see `docs/glossary/8.1.md`):

* A space is a type `X` with `[TopologicalSpace X]`. Relations on `X` are sets `A ⊆ X × X`.
  Engelking's composition `A + B` is Mathlib's `SetRel.comp A B` (`(x,z)` lies in it iff
  `∃ y, (x,y) ∈ A ∧ (y,z) ∈ B`), his inverse `-A` is `SetRel.inv A`, and his diagonal `Δ` is `SetRel.id`.
* An *entourage of the diagonal* is `V ⊆ X × X` with `Δ ⊆ V` and `V = -V` (`IsDiagEntourage`). The family
  of all of them is `diagEntourages X` (the book's `𝒟_X`).
* A *uniformity* on `X` is a family `𝒰 ⊆ 𝒟_X` (`IsUniformity 𝒰`). Following D7 we also require `𝒰 ≠ ∅`,
  because `∅` satisfies (U1)–(U4) on a one-point set and then the topology of Theorem 8.1.1 is not defined.
* A uniformity `𝒰` *induces* a topology `T` on `X` (`InducedBy 𝒰 T`) when a set `G` is `T`-open exactly
  when every `x ∈ G` has some `V ∈ 𝒰` with `B(x,V) ⊆ G`, where `B(x,V) = {y : (x,y) ∈ V}` (`ballOf x V`).
  The topology is `topOfUniformity 𝒰 h` for a proof `h : IsUniformity 𝒰`. Statements about "a uniform
  space `(X,𝒰)` whose topology is induced by `𝒰`" take the topology as an ambient `[TopologicalSpace X]`
  together with `InducedBy 𝒰 _`.
* A *base* of a uniformity is `IsBaseForUniformity 𝒰 ℬ`. A family `ℬ ⊆ 𝒟_X` with (BU1)–(BU3) is `IsBUBase`.
* Covers are indexed by the book's families (`ballCover V : X → Set X` is `{B(x,V)}_{x∈X}`). Collections of
  covers are `Set (Set (Set X))`, with unindexed covers as `Set (Set X)` (decision D1).
* Names reused from earlier glossary files: `IsCoverSet`, `IsStarRefinementSet`, `IsBaseAt`,
  `IsPseudometric`, `IsMetric`, `IsBoundedFunction`, `IsTychonoff`.

Item ids refer to `items/8.1.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ### Relations: inverse, composition, powers -/

section Relations

/-- Engelking 8.1.D.nA: the power `nA` of a relation `A`, given by `1A = A` and `nA = (n-1)A + A`,
where `+` is `SetRel.comp`. The value at `0` is a junk value (`∅`) that the book never uses. -/
def relPow {X : Type u} (A : Set (X × X)) : ℕ → Set (X × X)
  | 0 => ∅
  | 1 => A
  | n + 2 => SetRel.comp (relPow A (n + 1)) A

/-- Engelking 8.1.D.assoc (bridge): composition of relations is associative. -/
theorem relComp_assoc {X : Type u} (A B C : Set (X × X)) :
    SetRel.comp (SetRel.comp A B) C = SetRel.comp A (SetRel.comp B C) :=
  SetRel.comp_assoc A B C

end Relations

/-! ### Entourages of the diagonal, balls, diameters -/

section Entourages

/-- Engelking 8.1.D.entourage: an *entourage of the diagonal* `Δ` is a set `V ⊆ X × X` with `Δ ⊆ V`
and `V = -V` (`-V = SetRel.inv V`). -/
def IsDiagEntourage {X : Type u} (V : Set (X × X)) : Prop :=
  SetRel.id ⊆ V ∧ SetRel.inv V = V

/-- Engelking 8.1.D.entourage: `𝒟_X`, the family of all entourages of the diagonal of `X`. -/
def diagEntourages (X : Type u) : Set (Set (X × X)) := {V | IsDiagEntourage V}

/-- Engelking 8.1.D.entourage (auxiliary): `Δ` is an entourage of the diagonal. -/
theorem isDiagEntourage_id (X : Type u) : IsDiagEntourage (SetRel.id : Set (X × X)) :=
  ⟨subset_rfl, Set.ext fun p => by simp [SetRel.inv, SetRel.id, eq_comm]⟩

/-- Engelking 8.1.D.entourage (auxiliary): the intersection of two entourages of the diagonal is one. -/
theorem IsDiagEntourage.inter {X : Type u} {V W : Set (X × X)} (hV : IsDiagEntourage V)
    (hW : IsDiagEntourage W) : IsDiagEntourage (V ∩ W) := by
  refine ⟨subset_inter hV.1 hW.1, ?_⟩
  have h1 := hV.2
  have h2 := hW.2
  simp only [SetRel.inv] at h1 h2 ⊢
  rw [preimage_inter, h1, h2]

/-- Engelking 8.1.D.distance: `|x - y| < V` means `(x, y) ∈ V`. -/
def DistLT {X : Type u} (V : Set (X × X)) (x y : X) : Prop := (x, y) ∈ V

/-- Engelking 8.1.D.distance: `δ(A) < V` (the diameter of `A` is less than `V`) means `A × A ⊆ V`. -/
def DiamLT {X : Type u} (A : Set X) (V : Set (X × X)) : Prop := A ×ˢ A ⊆ V

/-- Engelking 8.1.D.ball: the ball `B(x₀, V) = {x ∈ X : |x₀ - x| < V}`, with centre `x₀` and radius `V`. -/
def ballOf {X : Type u} (x : X) (V : Set (X × X)) : Set X := {y | (x, y) ∈ V}

/-- Engelking 8.1.D.ball (membership): `y ∈ B(x, V)` iff `(x, y) ∈ V`. -/
theorem mem_ballOf {X : Type u} {x y : X} {V : Set (X × X)} : y ∈ ballOf x V ↔ (x, y) ∈ V :=
  Iff.rfl

/-- Engelking 8.1.D.ball-about-A: the `V`-ball about a set, `B(A, V) = ⋃_{x ∈ A} B(x, V)`. -/
def ballOfSet {X : Type u} (A : Set X) (V : Set (X × X)) : Set X := ⋃ x ∈ A, ballOf x V

end Entourages

/-! ### Uniformities and the topology they induce -/

section Uniformities

/-- Engelking 8.1.D.U1-U4: a *uniformity* on `X` is a family `𝒰 ⊆ 𝒟_X` such that
(U1) `V ∈ 𝒰` and `V ⊆ W ∈ 𝒟_X` imply `W ∈ 𝒰`; (U2) `V₁, V₂ ∈ 𝒰` imply `V₁ ∩ V₂ ∈ 𝒰`;
(U3) for each `V ∈ 𝒰` there is `W ∈ 𝒰` with `2W ⊆ V`, where `2W = W + W`; (U4) `⋂𝒰 = Δ`.
We also require `𝒰` to be nonempty (decision D7, see the module docstring). -/
structure IsUniformity {X : Type u} (U : Set (Set (X × X))) : Prop where
  /-- Nonemptiness (D7). -/
  nonempty : U.Nonempty
  /-- A uniformity is a subfamily of `𝒟_X`. -/
  diag : ∀ V ∈ U, IsDiagEntourage V
  /-- (U1): upward closure inside `𝒟_X`. -/
  up : ∀ V ∈ U, ∀ W : Set (X × X), IsDiagEntourage W → V ⊆ W → W ∈ U
  /-- (U2): closure under finite intersections. -/
  inter : ∀ V₁ ∈ U, ∀ V₂ ∈ U, V₁ ∩ V₂ ∈ U
  /-- (U3): every member contains `2W = W + W` for some member `W`. -/
  comp : ∀ V ∈ U, ∃ W ∈ U, SetRel.comp W W ⊆ V
  /-- (U4): the intersection of all members is the diagonal. -/
  sInter_eq : ⋂₀ U = SetRel.id

/-- Engelking 8.1.1 / 8.1.D.induced-topology: the topology `𝒪` induced by a uniformity `𝒰`: a set `G`
is open iff for every `x ∈ G` there is `V ∈ 𝒰` with `B(x,V) ⊆ G`. (Needs `𝒰` nonempty to contain `X`.) -/
@[instance_reducible]
def topOfUniformity {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    TopologicalSpace X where
  IsOpen G := ∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G
  isOpen_univ := by
    obtain ⟨V, hV⟩ := hU.nonempty
    exact fun x _ => ⟨V, hV, subset_univ _⟩
  isOpen_inter := by
    intro G H hG hH x hx
    obtain ⟨V, hV, hGV⟩ := hG x hx.1
    obtain ⟨W, hW, hHW⟩ := hH x hx.2
    refine ⟨V ∩ W, hU.inter V hV W hW, fun y hy => ?_⟩
    have h : (x, y) ∈ V ∩ W := mem_ballOf.1 hy
    exact ⟨hGV (mem_ballOf.2 h.1), hHW (mem_ballOf.2 h.2)⟩
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨G, hG, hxG⟩ := hx
    obtain ⟨V, hV, hGV⟩ := hS G hG x hxG
    exact ⟨V, hV, hGV.trans (subset_sUnion_of_mem hG)⟩

/-- Engelking 8.1.D.induced-topology (membership): the topology induced by `𝒰` in terms of balls. -/
theorem isOpen_topOfUniformity_iff {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {G : Set X} : IsOpen[topOfUniformity U hU] G ↔ ∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G :=
  Iff.rfl

/-- Engelking 8.1.1 (the topology is `T₁`): the topology induced by a uniformity is a `T₁`-topology. -/
theorem topOfUniformity_t1 {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    @T1Space X (topOfUniformity U hU) := by
  let _ : TopologicalSpace X := topOfUniformity U hU
  refine ⟨fun x => ?_⟩
  rw [← isOpen_compl_iff, isOpen_topOfUniformity_iff]
  intro y hy
  have hyx : y ≠ x := fun h => hy (mem_singleton_iff.2 h)
  have hnot : (y, x) ∉ (SetRel.id : Set (X × X)) := fun h => hyx h
  have hmem : (y, x) ∉ ⋂₀ U := by
    rw [hU.sInter_eq]
    exact hnot
  rw [mem_sInter] at hmem
  push Not at hmem
  obtain ⟨V, hV, hn⟩ := hmem
  refine ⟨V, hV, fun z hz hzx => hn ?_⟩
  rw [mem_singleton_iff.1 hzx] at hz
  exact hz

/-- Engelking 8.1.D.induced-topology (definition of "induced"): the uniformity `𝒰` induces the
topology `T` on `X` when `T`-open sets are exactly the sets that are `𝒰`-open by balls. -/
def InducedBy {X : Type u} (U : Set (Set (X × X))) (T : TopologicalSpace X) : Prop :=
  ∀ G : Set X, IsOpen[T] G ↔ ∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G

/-- Engelking 8.1.D.induced-topology (the topology induces itself): `𝒰` induces the topology it defines. -/
theorem inducedBy_topOfUniformity {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    InducedBy U (topOfUniformity U hU) :=
  fun _ => Iff.rfl

/-- Engelking 8.1.D.uniformity-on-space: a *uniformity on the space `X`* is a uniformity that induces
the given topology of `X`. -/
def IsUniformityOnSpace (X : Type u) [TopologicalSpace X] (U : Set (Set (X × X))) : Prop :=
  IsUniformity U ∧ InducedBy U inferInstance

/-- Engelking 8.1.D.uniform-space and 8.1.D.base-weight: a *base* for the uniformity `𝒰` is a subfamily
`ℬ ⊆ 𝒰` such that every `V ∈ 𝒰` contains some `W ∈ ℬ`. -/
def IsBaseForUniformity {X : Type u} (U B : Set (Set (X × X))) : Prop :=
  B ⊆ U ∧ ∀ V ∈ U, ∃ W ∈ B, W ⊆ V

/-- Engelking 8.1.D.base-weight: the weight `w(𝒰)` of a uniformity, the least cardinality of a base. -/
noncomputable def uniformityWeight {X : Type u} (U : Set (Set (X × X))) : Cardinal.{u} :=
  sInf {κ | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧ κ = Cardinal.mk B}

/-- Engelking 8.1.D.uniform-space: the weight of a uniform space `(X,𝒰)` is `w(𝒰)`. -/
noncomputable abbrev uniformSpaceWeight {X : Type u} (U : Set (Set (X × X))) : Cardinal.{u} :=
  uniformityWeight U

/-- Engelking 8.1.D.BU1-BU3: a base `ℬ` for a uniformity has the properties (BU1) `V₁, V₂ ∈ ℬ`
implies `∃ V ∈ ℬ, V ⊆ V₁ ∩ V₂`; (BU2) `V ∈ ℬ` implies `∃ W ∈ ℬ, 2W ⊆ V`; (BU3) `⋂ℬ = Δ`.
Here we also include `ℬ ⊆ 𝒟_X` and `ℬ ≠ ∅` (D7), which the book's generation proposition needs. -/
def IsBUBase {X : Type u} (B : Set (Set (X × X))) : Prop :=
  B.Nonempty ∧ B ⊆ diagEntourages X ∧
    (∀ V₁ ∈ B, ∀ V₂ ∈ B, ∃ V ∈ B, V ⊆ V₁ ∩ V₂) ∧
    (∀ V ∈ B, ∃ W ∈ B, SetRel.comp W W ⊆ V) ∧
    ⋂₀ B = SetRel.id

/-- Engelking 8.1.14: the uniformity generated by a family `ℬ ⊆ 𝒟_X` is the family of all members of
`𝒟_X` containing a member of `ℬ`. -/
def uniformityOfBase {X : Type u} (B : Set (Set (X × X))) : Set (Set (X × X)) :=
  {V | IsDiagEntourage V ∧ ∃ W ∈ B, W ⊆ V}

/-- Engelking 8.1.14 (first part): if `ℬ` has (BU1)–(BU3), the family generated by `ℬ` is a uniformity. -/
theorem isUniformity_uniformityOfBase {X : Type u} {B : Set (Set (X × X))} (hB : IsBUBase B) :
    IsUniformity (uniformityOfBase B) := by
  obtain ⟨hne, hdiag, hBU1, hBU2, hBU3⟩ := hB
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨W, hW⟩ := hne
    exact ⟨W, (hdiag hW : IsDiagEntourage W), W, hW, subset_rfl⟩
  · rintro V ⟨hd, -⟩
    exact hd
  · rintro V ⟨-, W, hW, hWV⟩ W' hW' hVW'
    exact ⟨hW', W, hW, hWV.trans hVW'⟩
  · rintro V₁ ⟨hd₁, W₁, hW₁, hW₁V⟩ V₂ ⟨hd₂, W₂, hW₂, hW₂V⟩
    obtain ⟨W, hW, hWW⟩ := hBU1 W₁ hW₁ W₂ hW₂
    refine ⟨hd₁.inter hd₂, W, hW, fun p hp => ⟨hW₁V (hWW hp).1, hW₂V (hWW hp).2⟩⟩
  · rintro V ⟨-, W, hW, hWV⟩
    obtain ⟨W', hW', hW'W⟩ := hBU2 W hW
    exact ⟨W', ⟨(hdiag hW' : IsDiagEntourage W'), W', hW', subset_rfl⟩, hW'W.trans hWV⟩
  · apply Subset.antisymm
    · intro p hp
      rw [← hBU3]
      intro W hW
      exact hp W ⟨(hdiag hW : IsDiagEntourage W), W, hW, subset_rfl⟩
    · intro p hp V hV
      exact hV.1.1 hp

/-- Engelking 8.1.6: the discrete uniformity `𝒟_X` on any set `X`. -/
def discreteUniformity (X : Type u) : Set (Set (X × X)) := diagEntourages X

/-- Engelking 8.1.6 (bridge): the discrete uniformity is a uniformity. -/
theorem isUniformity_discreteUniformity (X : Type u) : IsUniformity (discreteUniformity X) := by
  refine ⟨⟨SetRel.id, isDiagEntourage_id X⟩, fun V hV => hV, fun V hV W hW _ => hW, ?_, ?_, ?_⟩
  · intro V₁ hV₁ V₂ hV₂
    exact hV₁.inter hV₂
  · intro V hV
    refine ⟨SetRel.id, isDiagEntourage_id X, ?_⟩
    intro p hp
    obtain ⟨b, h1, h2⟩ := hp
    have h1' : p.1 = b := h1
    have h2' : b = p.2 := h2
    exact hV.1 (show p.1 = p.2 from h1'.trans h2')
  · apply Subset.antisymm
    · intro p hp
      exact hp SetRel.id (isDiagEntourage_id X)
    · intro p hp V hV
      exact hV.1 hp

end Uniformities

/-! ### Uniform covers -/

section Covers

/-- Engelking 8.1.D.C-V-cover: `C(V) = {B(x,V)}_{x ∈ X}`, an indexed family of sets indexed by `X`. -/
def ballCover {X : Type u} (V : Set (X × X)) : X → Set X := fun x => ballOf x V

/-- Engelking 3.1.D.cover (refinement of indexed families, used in 8.1.D.uniform-cover): the family
`C = {C_i}` refines the family `𝒜` if every member `C_i` lies in some member of `𝒜`. -/
def RefinesCover {ι X : Type*} (C : ι → Set X) (𝒜 : Set (Set X)) : Prop :=
  ∀ i, ∃ A ∈ 𝒜, C i ⊆ A

/-- Engelking 8.1.D.UC1-UC4 (refinement of unindexed covers): `𝒜` is a refinement of `ℬ` if every
member of `𝒜` lies in some member of `ℬ`. -/
def IsRefinementSet {X : Type*} (𝒜 ℬ : Set (Set X)) : Prop :=
  ∀ A ∈ 𝒜, ∃ B ∈ ℬ, A ⊆ B

/-- Engelking 8.1.D.uniform-cover: a cover `𝒜` of `X` is *uniform with respect to* the uniformity `𝒰`
if it has a refinement of the form `C(V)`, `V ∈ 𝒰`. -/
def IsUniformCover {X : Type u} (U : Set (Set (X × X))) (𝒜 : Set (Set X)) : Prop :=
  IsCoverSet 𝒜 ∧ ∃ V ∈ U, RefinesCover (ballCover V) 𝒜

/-- Engelking 8.1.D.uniform-cover (the collection): the covers of `X` uniform with respect to `𝒰`. -/
def uniformCovers {X : Type u} (U : Set (Set (X × X))) : Set (Set (Set X)) :=
  {𝒜 | IsUniformCover U 𝒜}

/-- Engelking 8.1.D.UC1-UC4: a collection `𝒞` of covers has properties (UC1) closure under coarsening;
(UC2) common refinements; (UC3) star refinements (`IsStarRefinementSet` from §5.1); (UC4) separation. -/
structure IsUniformCoverCollection {X : Type u} (𝒞 : Set (Set (Set X))) : Prop where
  /-- (UC1): if `𝒜 ∈ 𝒞` refines a cover `ℬ`, then `ℬ ∈ 𝒞`. -/
  uc1 : ∀ 𝒜 ∈ 𝒞, ∀ ℬ : Set (Set X), IsCoverSet ℬ → IsRefinementSet 𝒜 ℬ → ℬ ∈ 𝒞
  /-- (UC2): any two members have a common refinement in `𝒞`. -/
  uc2 : ∀ 𝒜₁ ∈ 𝒞, ∀ 𝒜₂ ∈ 𝒞, ∃ 𝒜 ∈ 𝒞, IsRefinementSet 𝒜 𝒜₁ ∧ IsRefinementSet 𝒜 𝒜₂
  /-- (UC3): every member has a star refinement in `𝒞`. -/
  uc3 : ∀ 𝒜 ∈ 𝒞, ∃ ℬ ∈ 𝒞, IsStarRefinementSet ℬ 𝒜
  /-- (UC4): distinct points are separated by some member. -/
  uc4 : ∀ x y : X, x ≠ y → ∃ 𝒜 ∈ 𝒞, ∀ A ∈ 𝒜, ¬ (x ∈ A ∧ y ∈ A)

/-- Engelking 8.1.16 (auxiliary): the entourage `⋃{H × H : H ∈ 𝒜}` attached to a cover `𝒜`. -/
def coverEntourage {X : Type u} (𝒜 : Set (Set X)) : Set (X × X) := ⋃ H ∈ 𝒜, H ×ˢ H

/-- Engelking 8.1.16: the uniformity generated by a collection `𝒞` of covers: the members of `𝒟_X`
containing some entourage `⋃{H × H : H ∈ 𝒜}` (in `𝒟_X`) with `𝒜 ∈ 𝒞`. -/
def uniformityOfCovers {X : Type u} (𝒞 : Set (Set (Set X))) : Set (Set (X × X)) :=
  {V | IsDiagEntourage V ∧ ∃ 𝒜 ∈ 𝒞, IsDiagEntourage (coverEntourage 𝒜) ∧ coverEntourage 𝒜 ⊆ V}

end Covers

/-! ### Uniform pseudometrics and metrizability -/

section Pseudometrics

/-- Engelking 8.1.18 (auxiliary): the entourage `{(x,y) : ρ(x,y) < 1/2^i}`. -/
def pseudoEntourage {X : Type u} (ρ : X → X → ℝ) (i : ℕ) : Set (X × X) :=
  {p | ρ p.1 p.2 < 1 / (2 : ℝ) ^ i}

/-- Engelking 8.1.18: the uniformity generated by a family `𝒫` of pseudometrics: the members of `𝒟_X`
containing some `{(x,y) : ρ(x,y) < 1/2^i}` with `ρ ∈ 𝒫` and `i ≥ 1`. -/
def uniformityOfPseudometrics {X : Type u} (P : Set (X → X → ℝ)) : Set (Set (X × X)) :=
  {V | IsDiagEntourage V ∧ ∃ ρ ∈ P, ∃ i : ℕ, 1 ≤ i ∧ IsDiagEntourage (pseudoEntourage ρ i) ∧
    pseudoEntourage ρ i ⊆ V}

/-- Engelking 8.1.D.UP1-UP2: a family `𝒫` of pseudometrics has (UP1) closure under `max`
and (UP2) separation of distinct points by a member with positive value. -/
structure IsUniformPseudometricFamily {X : Type u} (P : Set (X → X → ℝ)) : Prop where
  /-- (UP1): `max (ρ₁, ρ₂) ∈ 𝒫`. -/
  up1 : ∀ ρ₁ ∈ P, ∀ ρ₂ ∈ P, (fun x y => max (ρ₁ x y) (ρ₂ x y)) ∈ P
  /-- (UP2): for distinct `x, y` some `ρ ∈ 𝒫` has `ρ(x,y) > 0`. -/
  up2 : ∀ x y : X, x ≠ y → ∃ ρ ∈ P, 0 < ρ x y

/-- Engelking 8.1.D.uniform-pseudometric: a pseudometric `ρ` on `X` is *uniform with respect to* `𝒰`
if for every `ε > 0` there is `V ∈ 𝒰` with `ρ(x,y) < ε` whenever `|x - y| < V`. -/
def IsUniformPseudometric {X : Type u} (U : Set (Set (X × X))) (ρ : X → X → ℝ) : Prop :=
  IsPseudometric ρ ∧ ∀ ε : ℝ, 0 < ε → ∃ V ∈ U, ∀ x y : X, (x, y) ∈ V → ρ x y < ε

/-- Engelking 8.1.D.induced-by-metric: the uniformity induced by a metric `ρ`, generated by `{ρ}`. -/
def metricUniformity {X : Type u} (ρ : X → X → ℝ) : Set (Set (X × X)) :=
  uniformityOfPseudometrics ({ρ} : Set (X → X → ℝ))

/-- Engelking 8.1.D.metrizable: a uniform space `(X,𝒰)` is *metrizable* if some metric `ρ` on `X`
induces exactly `𝒰`. -/
def IsMetrizableUniformity {X : Type u} (U : Set (Set (X × X))) : Prop :=
  ∃ ρ : X → X → ℝ, IsMetric ρ ∧ metricUniformity ρ = U

end Pseudometrics

/-! ### Uniform continuity, uniform isomorphism, comparison of uniformities -/

section UniformMaps

/-- Engelking 8.1.D.uniformly-continuous: a map `f : X → Y` is *uniformly continuous with respect to*
`𝒰` and `𝒱` if for every `W ∈ 𝒱` there is `W' ∈ 𝒰` with `|f x - f x'| < W` whenever `|x - x'| < W'`.
Arrow notation `f : (X,𝒰) → (Y,𝒱)` (8.1.D.arrow) is this predicate. -/
def IsUniformlyContinuous {X Y : Type*} (U : Set (Set (X × X))) (V : Set (Set (Y × Y)))
    (f : X → Y) : Prop :=
  ∀ W ∈ V, ∃ W' ∈ U, ∀ x x' : X, (x, x') ∈ W' → (f x, f x') ∈ W

/-- Engelking 8.1.D.continuity-uc: a uniformly continuous map is continuous for the induced topologies. -/
theorem IsUniformlyContinuous.continuous {X Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} {f : X → Y} (hf : IsUniformlyContinuous U V f)
    {T : TopologicalSpace X} {S : TopologicalSpace Y}
    (hT : InducedBy U T) (hS : InducedBy V S) : @Continuous X Y T S f := by
  refine continuous_def.2 fun G hG => ?_
  have hG' := (hS G).1 hG
  refine (hT _).2 fun x hx => ?_
  obtain ⟨W, hW, hWG⟩ := hG' (f x) hx
  obtain ⟨W', hW', hW'f⟩ := hf W hW
  exact ⟨W', hW', fun x' hx' => hWG (hW'f x x' hx')⟩

/-- Engelking 8.1.D.composition-uc: the composition of uniformly continuous maps is uniformly continuous. -/
theorem IsUniformlyContinuous.comp {X Y Z : Type*} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} {W : Set (Set (Z × Z))} {f : X → Y} {g : Y → Z}
    (hf : IsUniformlyContinuous U V f) (hg : IsUniformlyContinuous V W g) :
    IsUniformlyContinuous U W (g ∘ f) := by
  intro W₀ hW₀
  obtain ⟨V₀, hV₀, hgV⟩ := hg W₀ hW₀
  obtain ⟨U₀, hU₀, hfU⟩ := hf V₀ hV₀
  exact ⟨U₀, hU₀, fun x x' h => hgV _ _ (hfU x x' h)⟩

/-- Engelking 8.1.D.uniform-iso: a one-to-one map `f` of `X` onto `Y` is a *uniform isomorphism*
with respect to `𝒰` and `𝒱` if `f` and its inverse are uniformly continuous. Here the inverse is given
as a function `g` with `g ∘ f = id` and `f ∘ g = id`. -/
def IsUniformIsomorphism {X Y : Type*} (U : Set (Set (X × X))) (V : Set (Set (Y × Y)))
    (f : X → Y) : Prop :=
  ∃ g : Y → X, Function.LeftInverse g f ∧ Function.RightInverse g f ∧
    IsUniformlyContinuous U V f ∧ IsUniformlyContinuous V U g

/-- Engelking 8.1.D.uniformly-isomorphic: two uniform spaces are *uniformly isomorphic* if some
uniform isomorphism maps one onto the other. -/
def UniformlyIsomorphic {X Y : Type*} (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) : Prop :=
  ∃ f : X → Y, IsUniformIsomorphism U V f

/-- Engelking 8.1.D.finer-coarser: `𝒰₁` is *finer* than `𝒰₂` (equivalently `𝒰₂` is coarser) if `𝒰₂ ⊆ 𝒰₁`.
This is the reverse of Mathlib's order on uniformities. -/
def FinerUniformity {X : Type u} (U₁ U₂ : Set (Set (X × X))) : Prop := U₂ ⊆ U₁

/-- Engelking 8.1.D.universal-uniformity: `𝒰` is the *universal uniformity on the space* `(X, T)`: it is a
uniformity inducing `T`, and every uniformity inducing `T` is coarser than `𝒰` (so `𝒰` is the finest one). -/
def IsUniversalUniformity {X : Type u} (T : TopologicalSpace X) (U : Set (Set (X × X))) : Prop :=
  IsUniformity U ∧ InducedBy U T ∧ ∀ U' : Set (Set (X × X)), IsUniformity U' → InducedBy U' T → U' ⊆ U

/-- Engelking 8.1.D.universal-uniformity (fine uniform spaces): `(X, 𝒰)` is *fine* if `𝒰` is the universal
uniformity on the space `X` with the topology induced by `𝒰`. -/
def IsFineUniformSpace {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) : Prop :=
  IsUniversalUniformity (topOfUniformity U hU) U

/-- Engelking 8.1.D.generated-by-mappings (base): the preimages `{(x,x') : (f_s x, f_s x') ∈ W_s for s ∈ F}`
of finitely many entourages `W_s ∈ 𝒱_s` under the mappings `f_s`. -/
def preimageBase {X : Type u} {S : Type*} {Y : S → Type*} (f : ∀ s, X → Y s)
    (𝒱 : ∀ s, Set (Set (Y s × Y s))) : Set (Set (X × X)) :=
  {B | ∃ (F : Finset S) (W : ∀ s, Set (Y s × Y s)), (∀ s, W s ∈ 𝒱 s) ∧
    B = {p : X × X | ∀ s ∈ F, (f s p.1, f s p.2) ∈ W s}}

/-- Engelking 8.1.D.generated-by-mappings: the uniformity generated by a family of mappings `{f_s}` into
uniform spaces `(Y_s, 𝒱_s)`: the members of `𝒟_X` containing a member of `preimageBase f 𝒱`. -/
def uniformityOfMappings {X : Type u} {S : Type*} {Y : S → Type*} (f : ∀ s, X → Y s)
    (𝒱 : ∀ s, Set (Set (Y s × Y s))) : Set (Set (X × X)) :=
  {V | IsDiagEntourage V ∧ ∃ B ∈ preimageBase f 𝒱, B ⊆ V}

end UniformMaps

/-! ### Topological groups and the covers of §8.1.D.covers-lr -/

section Groups

/-- Engelking 8.1.D.TG1-TG2: a *topological group* is a group `G` which is a `T₁`-space such that
multiplication `(x,y) ↦ xy` and inversion `x ↦ x⁻¹` are continuous. -/
def IsTopologicalGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  T1Space G ∧ _root_.IsTopologicalGroup G

/-- Engelking 8.1.D.covers-lr: `C_l(H) = {xH}_{x ∈ G}`, indexed by `G`. -/
def leftCoverOf {G : Type u} [Group G] (H : Set G) : G → Set G := fun x => (fun h => x * h) '' H

/-- Engelking 8.1.D.covers-lr: `C_r(H) = {Hx}_{x ∈ G}`, indexed by `G`. -/
def rightCoverOf {G : Type u} [Group G] (H : Set G) : G → Set G := fun x => (fun h => h * x) '' H

/-- Engelking 8.1.D.covers-lr: `C(H) = {xHy}_{x, y ∈ G}`, indexed by `G × G`. -/
def doubleCoverOf {G : Type u} [Group G] (H : Set G) : G × G → Set G :=
  fun p => (fun h => p.1 * h * p.2) '' H

/-- Engelking 8.1.D.collections: `𝒞_l` is the collection of all covers of `G` having a refinement of the
form `C_l(H)`, `H ∈ ℬ`. -/
def collectionCl {G : Type u} [Group G] (B : Set (Set G)) : Set (Set (Set G)) :=
  {𝒜 | IsCoverSet 𝒜 ∧ ∃ H ∈ B, RefinesCover (leftCoverOf H) 𝒜}

/-- Engelking 8.1.D.collections: `𝒞_r`, the same with the covers `C_r(H)`. -/
def collectionCr {G : Type u} [Group G] (B : Set (Set G)) : Set (Set (Set G)) :=
  {𝒜 | IsCoverSet 𝒜 ∧ ∃ H ∈ B, RefinesCover (rightCoverOf H) 𝒜}

/-- Engelking 8.1.D.collections: `𝒞`, the same with the covers `C(H)`. -/
def collectionC {G : Type u} [Group G] (B : Set (Set G)) : Set (Set (Set G)) :=
  {𝒜 | IsCoverSet 𝒜 ∧ ∃ H ∈ B, RefinesCover (doubleCoverOf H) 𝒜}

end Groups

/-! ### Continuous functions, uniformities of Tychonoff spaces, and examples -/

section Examples

/-- Engelking 8.1.D.C-X-notation: `C(X)`, the continuous real-valued functions on `X`. -/
def contRealFuns (X : Type u) [TopologicalSpace X] : Set (X → ℝ) := {f | Continuous f}

/-- Engelking 8.1.D.C-X-notation: `C*(X)`, the bounded continuous real-valued functions on `X`. -/
def contBoundedRealFuns (X : Type u) [TopologicalSpace X] : Set (X → ℝ) :=
  {f | Continuous f ∧ IsBoundedFunction f}

/-- Engelking 8.1.19, formula (9): `ρ_{f₁,…,f_k}(x,y) = max_i |f_i(x) - f_i(y)|`. -/
noncomputable def fnPseudometric {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) : X → X → ℝ :=
  fun x y => ⨆ i : Fin k, |fs i x - fs i y|

/-- Engelking 8.1.19: the family `𝒫` of all pseudometrics `ρ_{f₁,…,f_k}` with all `f_i ∈ F`. -/
def fnPseudometricFamily {X : Type u} (F : Set (X → ℝ)) : Set (X → X → ℝ) :=
  {ρ | ∃ k : ℕ, ∃ fs : Fin k → X → ℝ, (∀ i, fs i ∈ F) ∧ ρ = fnPseudometric fs}

/-- Engelking 8.1.19: the uniformity `𝒞` generated by the family `𝒫` for `F = C(X)`. -/
noncomputable def uniformityC (X : Type u) [TopologicalSpace X] : Set (Set (X × X)) :=
  uniformityOfPseudometrics (fnPseudometricFamily (contRealFuns X))

/-- Engelking 8.1.19: the uniformity `𝒞*` generated by `𝒫*`, the family for `F = C*(X)`. -/
noncomputable def uniformityCStar (X : Type u) [TopologicalSpace X] : Set (Set (X × X)) :=
  uniformityOfPseudometrics (fnPseudometricFamily (contBoundedRealFuns X))

/-- Engelking 8.1.7, formula: `V(x₁,…,x_k) = (X × X) ∖ ⋃_i [((X × {x_i}) ∪ ({x_i} × X)) ∖ Δ]`. -/
def seqEntourage {X : Type u} {k : ℕ} (xs : Fin k → X) : Set (X × X) :=
  univ \ ⋃ i, (((univ ×ˢ {xs i}) ∪ ({xs i} ×ˢ univ)) \ SetRel.id)

/-- Engelking 8.1.7: the family of all sets `V(x₁,…,x_k)`, the base of the uniformity of finite sequences. -/
def seqBase (X : Type u) : Set (Set (X × X)) :=
  {B | ∃ (k : ℕ) (xs : Fin k → X), B = seqEntourage xs}

/-- Engelking 8.1.7: the uniformity generated by the base `{V(x₁,…,x_k)}`. -/
def seqUniformity (X : Type u) : Set (Set (X × X)) := uniformityOfBase (seqBase X)

/-- Engelking 8.1.8: the uniformity on `I = [0,1]`: entourages of the diagonal containing an open set
`W ⊇ Δ` of `I × I`. -/
def unitIntervalUniformity : Set (Set (unitInterval × unitInterval)) :=
  {V | IsDiagEntourage V ∧
    ∃ W : Set (unitInterval × unitInterval), IsOpen W ∧ SetRel.id ⊆ W ∧ W ⊆ V}

/-- Engelking 8.1.D.induced-topology-product: the topology induced by `𝒰` on `X × X`: the Tychonoff product
topology of `X` with the topology induced by `𝒰`. -/
@[instance_reducible]
def uniformProductTopology {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    TopologicalSpace (X × X) :=
  let _ : TopologicalSpace X := topOfUniformity U hU
  inferInstance

/-- Engelking 8.1.D.uniformizable: `X` is *uniformizable* if its topology is induced by some uniformity on
`X` (by Theorem 8.1.20 this holds exactly for Tychonoff spaces). -/
def IsUniformizable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ U : Set (Set (X × X)), IsUniformity U ∧ InducedBy U inferInstance

end Examples

/-! ### Bridge to Mathlib's uniform spaces

A uniformity `𝒰` is a filter basis on `X × X` (`IsUniformity.filterBasis`), and Mathlib's
`UniformSpace` built from it has the topology induced by `𝒰` (`IsUniformity.topOfUniformity_eq`).
So Engelking's uniform continuity is Mathlib's `UniformContinuous` (`isUniformlyContinuous_iff`). -/

section Bridge

/-- Engelking 8.1.D.induced-topology (bridge): the filter basis `𝒰` on `X × X`. -/
def IsUniformity.filterBasis {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    FilterBasis (X × X) where
  sets := U
  nonempty := hU.nonempty
  inter_sets := fun {x y} hx hy => ⟨x ∩ y, hU.inter x hx y hy, subset_rfl⟩

/-- Engelking 8.1.D.induced-topology (bridge): a set is in the filter generated by `𝒰` iff it contains a member of `𝒰`. -/
theorem IsUniformity.mem_filter_iff {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {t : Set (X × X)} : t ∈ hU.filterBasis.filter ↔ ∃ V ∈ U, V ⊆ t :=
  FilterBasis.mem_filter_iff _

/-- Engelking 8.1.D.induced-topology (bridge): the Mathlib uniformity core with uniformity filter generated by `𝒰`. -/
noncomputable def IsUniformity.core {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    UniformSpace.Core X :=
  UniformSpace.Core.mkOfBasis hU.filterBasis
    (fun r hr x => (hU.diag r hr).1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl))
    (fun r hr => ⟨r, hr, fun p hp => by
      show p ∈ Prod.swap ⁻¹' r
      rw [show Prod.swap ⁻¹' r = r from (hU.diag r hr).2]
      exact hp⟩)
    (fun r hr => by
      obtain ⟨W, hW, hWr⟩ := hU.comp r hr
      exact ⟨W, hW, hWr⟩)

/-- Engelking 8.1.1 (bridge): the topology induced by `𝒰` is the topology of Mathlib's uniformity core. -/
theorem IsUniformity.topOfUniformity_eq {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    topOfUniformity U hU = hU.core.toTopologicalSpace := by
  refine TopologicalSpace.ext_iff.2 fun G => ?_
  show (∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G) ↔ IsOpen[hU.core.toTopologicalSpace] G
  rw [@isOpen_iff_mem_nhds X hU.core.toTopologicalSpace]
  refine forall₂_congr fun x _ => ?_
  rw [UniformSpace.Core.nhds_toTopologicalSpace, mem_comap]
  constructor
  · rintro ⟨V, hV, hVG⟩
    exact ⟨V, (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩, hVG⟩
  · rintro ⟨t, ht, hsub⟩
    obtain ⟨V, hV, hVt⟩ := (hU.mem_filter_iff).1 ht
    exact ⟨V, hV, fun y hy => hsub (hVt hy)⟩

/-- Engelking 8.1.D.induced-topology (bridge): the Mathlib uniform space `(X, 𝒰)`: uniformity generated by `𝒰`, topology
induced by `𝒰`. -/
@[instance_reducible]
noncomputable def IsUniformity.uniformSpace {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) : UniformSpace X :=
  UniformSpace.ofCoreEq hU.core (topOfUniformity U hU) hU.topOfUniformity_eq

/-- Engelking 8.1.D.induced-topology (bridge): the uniformity of `(X, 𝒰)` in Mathlib is the filter generated by `𝒰`. -/
theorem IsUniformity.uniformity_eq {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    @uniformity X hU.uniformSpace = hU.filterBasis.filter :=
  rfl

/-- Engelking 8.1.D.uniformly-continuous (bridge): `f` is uniformly continuous with respect to `𝒰` and `𝒱`
exactly when it is `UniformContinuous` for the Mathlib uniform spaces of `𝒰` and `𝒱`. -/
theorem isUniformlyContinuous_iff {X Y : Type u} {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y} :
    IsUniformlyContinuous U V f ↔ @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f := by
  rw [@uniformContinuous_def X Y hU.uniformSpace hV.uniformSpace, hU.uniformity_eq, hV.uniformity_eq]
  constructor
  · intro h r hr
    obtain ⟨W, hW, hWr⟩ := (hV.mem_filter_iff).1 hr
    obtain ⟨W', hW', hW'f⟩ := h W hW
    exact mem_of_superset ((hU.mem_filter_iff).2 ⟨W', hW', subset_rfl⟩)
      fun p hp => hWr (hW'f p.1 p.2 hp)
  · intro h W hW
    obtain ⟨W', hW', hW'f⟩ := (hU.mem_filter_iff).1 (h W ((hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩))
    exact ⟨W', hW', fun x x' hx => hW'f hx⟩

end Bridge

end Engelking

end
