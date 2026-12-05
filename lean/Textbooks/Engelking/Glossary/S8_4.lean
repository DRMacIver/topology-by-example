module

public import Mathlib
public import Engelking.Glossary.S8_3
public import Engelking.Glossary.S3_5

@[expose] public section

/-!
# Glossary for Engelking, Section 8.4 (Proximity spaces)

Conventions (see `docs/glossary/8.4.md`):

* A proximity on a set `X` is a relation `δ : Set X → Set X → Prop`. `δ A B` reads "`A` is close to `B`";
  `¬ δ A B` reads "`A` and `B` are remote" (the book's `A δ̄ B`).
* The book's axioms (P4) and (P5) are stated with the remote relation `δ̄` (the transcription lost the overlines; corrected against the scan, D4).
* The topology induced by a proximity is `proxTopology hδ`, a `TopologicalSpace` that is **not** an instance.
  Always write `@IsOpen X (proxTopology hδ) G`, `@IsClosed X (proxTopology hδ) F`, and so on.
* The closure operator (4) of the book is `proxClosure δ`.
* Strong inclusion `A ≪ B` (`A` strongly contained in `B`) is `StronglyContained δ A B`.

Item ids refer to `items/8.4.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ### Proximities -/

/-- Engelking 8.4.D.proximity: a *proximity* on a set `X` is a relation `δ` between subsets of `X` satisfying
(P1)–(P5). The clauses are as follows.
* (P1) `A δ B` iff `B δ A`;
* (P2) `A δ (B ∪ C)` iff `A δ B` or `A δ C`;
* (P3) `{x} δ {y}` iff `x = y`;
* (P4) `∅` is remote from `X`, that is `¬ δ ∅ X`;
* (P5) if `A` and `B` are remote, then there exist `C`, `D` with `A` remote from `C`, `B` remote from `D`, and `C ∪ D = X` -/
structure IsProximity {X : Type u} (δ : Set X → Set X → Prop) : Prop where
  /-- (P1) symmetry. -/
  symm : ∀ A B : Set X, δ A B → δ B A
  /-- (P2) `A δ (B ∪ C)` iff `A δ B` or `A δ C`. -/
  union_right : ∀ A B C : Set X, δ A (B ∪ C) ↔ δ A B ∨ δ A C
  /-- (P3) `{x} δ {y}` iff `x = y`. -/
  singleton : ∀ x y : X, δ {x} {y} ↔ x = y
  /-- (P4) `∅` is remote from `X`: `¬ δ ∅ X`. -/
  empty_remote : ¬ δ ∅ univ
  /-- (P5) if `A` and `B` are remote, there are `C`, `D` with `A` remote from `C`, `B` remote from `D`, `C ∪ D = X`. -/
  remote_split : ∀ A B : Set X, ¬ δ A B → ∃ C D : Set X, ¬ δ A C ∧ ¬ δ B D ∧ C ∪ D = univ

section Basic

variable {X : Type u} {δ : Set X → Set X → Prop}

/-- Engelking 8.4.D.strong-inclusion: `A` is *strongly contained* in `B`, written `A ≪ B`, if `A` is remote
from `X ∖ B`, i.e. `¬ δ A (Bᶜ)`. -/
def StronglyContained (δ : Set X → Set X → Prop) (A B : Set X) : Prop := ¬ δ A Bᶜ

/-- Engelking 8.4.D.prop1 (1): if `A δ B` and `B ⊆ C`, then `A δ C`. -/
theorem IsProximity.mono_right (hδ : IsProximity δ) {A B C : Set X} (h : δ A B) (hBC : B ⊆ C) :
    δ A C := by
  have h2 : B ∪ C = C := Set.union_eq_right.2 hBC
  have h3 := (hδ.union_right A B C).2 (Or.inl h)
  rwa [h2] at h3

/-- Engelking 8.4.D.prop1 (1), on the left: if `A δ B` and `A ⊆ A'`, then `A' δ B`. -/
theorem IsProximity.mono_left (hδ : IsProximity δ) {A A' B : Set X} (h : δ A B) (hAA : A ⊆ A') :
    δ A' B :=
  hδ.symm _ _ (hδ.mono_right (hδ.symm _ _ h) hAA)

/-- Engelking 8.4.D.prop2 (2): if `A ∩ B ≠ ∅`, then `A δ B`. -/
theorem IsProximity.of_inter_nonempty (hδ : IsProximity δ) {A B : Set X} (h : (A ∩ B).Nonempty) :
    δ A B := by
  obtain ⟨x, hxA, hxB⟩ := h
  have h1 : δ {x} {x} := (hδ.singleton x x).2 rfl
  have h2 : δ {x} A := hδ.mono_right h1 (by simpa using hxA)
  have h3 : δ A {x} := hδ.symm _ _ h2
  exact hδ.mono_right h3 (by simpa using hxB)

/-- Engelking 8.4.D.prop3 (3): `∅ δ̄ A` for every `A ⊆ X`, i.e. `¬ δ ∅ A`. -/
theorem IsProximity.empty_remote_left (hδ : IsProximity δ) (A : Set X) : ¬ δ ∅ A := by
  intro h
  exact hδ.empty_remote (hδ.mono_right h (Set.subset_univ A))

/-- Engelking 8.4.D.P5prime: (P5) rewritten with strong inclusion, `A ≪ A₁`, `B ≪ B₁`, `A₁ ∩ B₁ = ∅`. -/
theorem IsProximity.remote_split_iff_strong (hδ : IsProximity δ) (A B : Set X) :
    (¬ δ A B) ↔ ∃ A₁ B₁ : Set X, StronglyContained δ A A₁ ∧ StronglyContained δ B B₁ ∧ A₁ ∩ B₁ = ∅ := by
  constructor
  · intro h
    obtain ⟨C, D, hAC, hBD, hCD⟩ := hδ.remote_split A B h
    refine ⟨Cᶜ, Dᶜ, ?_, ?_, ?_⟩
    · unfold StronglyContained
      rwa [compl_compl]
    · unfold StronglyContained
      rwa [compl_compl]
    · rw [← Set.compl_union, hCD, compl_univ]
  · rintro ⟨A₁, B₁, hA, hB, hAB⟩ hδAB
    have hBB : B ⊆ B₁ := fun y hy => by_contra fun hyB => hB (hδ.of_inter_nonempty ⟨y, hy, hyB⟩)
    have hsub : B ⊆ A₁ᶜ := fun y hy hyA₁ =>
      (Set.eq_empty_iff_forall_notMem.1 hAB) y ⟨hyA₁, hBB hy⟩
    exact hA (hδ.mono_right hδAB hsub)

end Basic

/-! ### The closure operator (4) and the induced topology -/

section Closure

variable {X : Type u} {δ : Set X → Set X → Prop}

/-- Engelking 8.4.2, formula (4): the closure `A̅` of `A` for a proximity `δ` is `{x : {x} δ A}`. -/
def proxClosure (δ : Set X → Set X → Prop) (A : Set X) : Set X := {x | δ {x} A}

/-- Engelking 8.4.2 (C02): `A ⊆ A̅`. -/
theorem subset_proxClosure (hδ : IsProximity δ) (A : Set X) : A ⊆ proxClosure δ A := by
  intro x hx
  exact hδ.of_inter_nonempty ⟨x, Set.mem_singleton x, hx⟩

/-- Engelking 8.4.2 (C01): `∅̅ = ∅`. -/
theorem proxClosure_empty (hδ : IsProximity δ) : proxClosure δ (∅ : Set X) = ∅ := by
  ext x
  constructor
  · intro hx
    exact absurd (hδ.symm _ _ hx) (hδ.empty_remote_left _)
  · intro hx
    exact absurd hx (Set.notMem_empty x)

/-- Engelking 8.4.2 (C03): `(A ∪ B)̅ = Ā ∪ B̄`. -/
theorem proxClosure_union (hδ : IsProximity δ) (A B : Set X) :
    proxClosure δ (A ∪ B) = proxClosure δ A ∪ proxClosure δ B := by
  ext x
  exact hδ.union_right {x} A B

/-- Engelking 8.4.2 (monotonicity of (4), a consequence of (1)): `A ⊆ B` gives `Ā ⊆ B̄`. -/
theorem proxClosure_mono (hδ : IsProximity δ) {A B : Set X} (h : A ⊆ B) :
    proxClosure δ A ⊆ proxClosure δ B :=
  fun _ hx => hδ.mono_right hx h

/-- Engelking 8.4.D.P3 consequence: the closure of a singleton is the singleton. -/
theorem proxClosure_singleton (hδ : IsProximity δ) (x : X) : proxClosure δ {x} = {x} := by
  ext y
  show δ {y} {x} ↔ y ∈ ({x} : Set X)
  rw [Set.mem_singleton_iff]
  exact hδ.singleton y x

end Closure

section Topology

variable {X : Type u} {δ : Set X → Set X → Prop}

/-- The open sets for the topology of a proximity: `G` is open iff its complement is closed under (4). -/
def proxOpen (δ : Set X → Set X → Prop) (G : Set X) : Prop := proxClosure δ Gᶜ = Gᶜ

/-- Engelking 8.4.2 (the induced topology `𝒪`): the topology generated by the closure operator (4), that is the
topology whose closed sets are the sets `F` with `F̅ = F`. Defined only for a proximity `hδ`.
Use with `@`, e.g. `@IsOpen X (proxTopology hδ) G`; it is not an instance. -/
@[instance_reducible]
def proxTopology (hδ : IsProximity δ) : TopologicalSpace X where
  IsOpen := proxOpen δ
  isOpen_univ := by
    show proxClosure δ univᶜ = univᶜ
    rw [compl_univ]
    exact proxClosure_empty hδ
  isOpen_inter := by
    intro G H hG hH
    have hG' : proxClosure δ Gᶜ = Gᶜ := hG
    have hH' : proxClosure δ Hᶜ = Hᶜ := hH
    show proxClosure δ (G ∩ H)ᶜ = (G ∩ H)ᶜ
    rw [compl_inter, proxClosure_union hδ, hG', hH']
  isOpen_sUnion := by
    intro S hS
    show proxClosure δ (⋃₀ S)ᶜ = (⋃₀ S)ᶜ
    refine Set.Subset.antisymm ?_ (subset_proxClosure hδ _)
    intro x hx
    by_contra hxS
    have hxU : x ∈ ⋃₀ S := not_not.mp hxS
    obtain ⟨G, hGS, hxG⟩ := Set.mem_sUnion.1 hxU
    have hG' : proxClosure δ Gᶜ = Gᶜ := hS G hGS
    have hsub : (⋃₀ S)ᶜ ⊆ Gᶜ := fun y hy hyG => hy (Set.mem_sUnion_of_mem hyG hGS)
    have h1 : δ {x} Gᶜ := hδ.mono_right hx hsub
    have h2 : x ∈ proxClosure δ Gᶜ := h1
    rw [hG'] at h2
    exact h2 hxG

/-- Engelking 8.4.D.induced-topology (membership): `G` is open in the induced topology iff `(X ∖ G)̅ = X ∖ G`. -/
theorem isOpen_proxTopology_iff (hδ : IsProximity δ) {G : Set X} :
    @IsOpen X (proxTopology hδ) G ↔ proxClosure δ Gᶜ = Gᶜ :=
  Iff.rfl

/-- Engelking 8.4.2 (closed sets): `F` is closed in the induced topology iff `F̅ = F`. -/
theorem isClosed_proxTopology_iff (hδ : IsProximity δ) {F : Set X} :
    @IsClosed X (proxTopology hδ) F ↔ proxClosure δ F = F := by
  rw [← @isOpen_compl_iff X F (proxTopology hδ)]
  change proxClosure δ Fᶜᶜ = Fᶜᶜ ↔ proxClosure δ F = F
  rw [compl_compl]

/-- Engelking 8.4.2: the topology induced by a proximity is a `T₁`-topology. -/
theorem proxTopology_t1 (hδ : IsProximity δ) : @T1Space X (proxTopology hδ) :=
  @T1Space.mk X (proxTopology hδ) fun x => (isClosed_proxTopology_iff hδ).2 (proxClosure_singleton hδ x)

/-- Engelking 8.4.D.proximity-on-space: `δ` is a proximity on the topological space `X` when it induces the
given topology of `X`. -/
def IsProximityOnSpace (X : Type u) [TopologicalSpace X] (δ : Set X → Set X → Prop) : Prop :=
  ∃ hδ : IsProximity δ, ∀ G : Set X, @IsOpen X (proxTopology hδ) G ↔ IsOpen G

end Topology

/-! ### Strong inclusion `A ≪ B` -/

section Strong

variable {X : Type u} {δ : Set X → Set X → Prop}

/-- Engelking 8.4.D.SI1: if `A ≪ B`, then `X ∖ B ≪ X ∖ A`. -/
theorem StronglyContained.compl (hδ : IsProximity δ) {A B : Set X} (h : StronglyContained δ A B) :
    StronglyContained δ Bᶜ Aᶜ := by
  unfold StronglyContained at h ⊢
  rw [compl_compl]
  exact fun h' => h (hδ.symm _ _ h')

/-- Engelking 8.4.D.SI2: if `A ≪ B`, then `A ⊆ B`. -/
theorem StronglyContained.subset (hδ : IsProximity δ) {A B : Set X} (h : StronglyContained δ A B) :
    A ⊆ B := by
  intro x hxA
  by_contra hxB
  exact h (hδ.of_inter_nonempty ⟨x, hxA, hxB⟩)

/-- Engelking 8.4.D.SI3: if `A₁ ⊆ A ≪ B ⊆ B₁`, then `A₁ ≪ B₁`. -/
theorem StronglyContained.mono (hδ : IsProximity δ) {A A₁ B B₁ : Set X} (h : StronglyContained δ A B)
    (hA : A₁ ⊆ A) (hB : B ⊆ B₁) : StronglyContained δ A₁ B₁ := by
  intro h1
  apply h
  have hsub : B₁ᶜ ⊆ Bᶜ := Set.compl_subset_compl.2 hB
  exact hδ.mono_left (hδ.mono_right h1 hsub) hA

/-- Engelking 8.4.D.SI4: if `A₁ ≪ B₁` and `A₂ ≪ B₂`, then `A₁ ∪ A₂ ≪ B₁ ∪ B₂`. -/
theorem StronglyContained.union (hδ : IsProximity δ) {A₁ A₂ B₁ B₂ : Set X}
    (h₁ : StronglyContained δ A₁ B₁) (h₂ : StronglyContained δ A₂ B₂) :
    StronglyContained δ (A₁ ∪ A₂) (B₁ ∪ B₂) := by
  intro h
  have hE : (B₁ ∪ B₂)ᶜ ⊆ B₁ᶜ := Set.compl_subset_compl.2 Set.subset_union_left
  have hE' : (B₁ ∪ B₂)ᶜ ⊆ B₂ᶜ := Set.compl_subset_compl.2 Set.subset_union_right
  have h' := hδ.symm _ _ h
  rcases (hδ.union_right _ A₁ A₂).1 h' with h1 | h2
  · exact h₁ (hδ.mono_right (hδ.symm _ _ h1) hE)
  · exact h₂ (hδ.mono_right (hδ.symm _ _ h2) hE')

/-- Engelking 8.4.D.SI6: `∅ ≪ ∅`. -/
theorem StronglyContained.empty (hδ : IsProximity δ) : StronglyContained δ (∅ : Set X) ∅ := by
  unfold StronglyContained
  rw [compl_empty]
  exact hδ.empty_remote

/-- Engelking 8.4.D.SI7: for a point `x` and a neighbourhood `A` of `x` in the induced topology, `{x} ≪ A`. -/
theorem StronglyContained.singleton_of_isOpen (hδ : IsProximity δ) {x : X} {A : Set X}
    (hA : @IsOpen X (proxTopology hδ) A) (hx : x ∈ A) : StronglyContained δ {x} A := by
  intro h
  have hA' : proxClosure δ Aᶜ = Aᶜ := hA
  have h2 : x ∈ proxClosure δ Aᶜ := h
  rw [hA'] at h2
  exact h2 hx

end Strong

/-! ### Proximally continuous mappings and proximal isomorphisms -/

section Mappings

variable {X Y Z : Type u}

/-- Engelking 8.4.D.proximally-continuous: `f : X → Y` is proximally continuous with respect to `δ` and `δ'` if
`A δ B` implies `f(A) δ' f(B)`. -/
def IsProximallyContinuous (δ : Set X → Set X → Prop) (δ' : Set Y → Set Y → Prop) (f : X → Y) : Prop :=
  ∀ A B : Set X, δ A B → δ' (f '' A) (f '' B)

/-- Engelking 8.4.D.prox-cont-continuous: a proximally continuous mapping is continuous for the induced topologies. -/
theorem IsProximallyContinuous.continuous {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop}
    {f : X → Y} (hδ : IsProximity δ) (hδ' : IsProximity δ') (hf : IsProximallyContinuous δ δ' f) :
    @Continuous X Y (proxTopology hδ) (proxTopology hδ') f := by
  rw [@continuous_def X Y (proxTopology hδ) (proxTopology hδ')]
  intro G hG
  have hG' : proxClosure δ' Gᶜ = Gᶜ := hG
  show proxClosure δ (f ⁻¹' G)ᶜ = (f ⁻¹' G)ᶜ
  rw [← Set.preimage_compl]
  refine Set.Subset.antisymm ?_ (subset_proxClosure hδ _)
  intro x hx
  have h1 : δ' (f '' {x}) (f '' (f ⁻¹' Gᶜ)) := hf {x} _ hx
  rw [Set.image_singleton] at h1
  have h2 : f '' (f ⁻¹' Gᶜ) ⊆ Gᶜ := Set.image_preimage_subset f Gᶜ
  have h3 : δ' {f x} Gᶜ := hδ'.mono_right h1 h2
  have h4 : f x ∈ proxClosure δ' Gᶜ := h3
  rw [hG'] at h4
  exact h4

/-- Engelking 8.4.D.prox-cont-composition: composition of proximally continuous mappings is proximally continuous. -/
theorem IsProximallyContinuous.comp {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop}
    {δ'' : Set Z → Set Z → Prop} {f : X → Y} {g : Y → Z}
    (hf : IsProximallyContinuous δ δ' f) (hg : IsProximallyContinuous δ' δ'' g) :
    IsProximallyContinuous δ δ'' (g ∘ f) := by
  intro A B h
  have := hg _ _ (hf A B h)
  rwa [Set.image_comp, Set.image_comp]

/-- Engelking 8.4.D.proximal-isomorphism: a one-to-one mapping `f` of `X` onto `Y` is a proximal isomorphism if
`f` is proximally continuous and `f⁻¹` is proximally continuous, i.e. sets `A', B'` close in `δ'` have
close preimages in `δ`. -/
def IsProximalIsomorphism (δ : Set X → Set X → Prop) (δ' : Set Y → Set Y → Prop) (f : X → Y) : Prop :=
  Function.Bijective f ∧ IsProximallyContinuous δ δ' f ∧
    ∀ A' B' : Set Y, δ' A' B' → δ (f ⁻¹' A') (f ⁻¹' B')

/-- Engelking 8.4.D.proximally-isomorphic: two proximity spaces are proximally isomorphic if some
proximal isomorphism maps one onto the other. -/
def ProximallyIsomorphic (δ : Set X → Set X → Prop) (δ' : Set Y → Set Y → Prop) : Prop :=
  ∃ f : X → Y, IsProximalIsomorphism δ δ' f

end Mappings

/-! ### Proximities from uniformities, metrics, Tychonoff spaces and compactifications -/

section Examples

variable {X : Type u}

/-- Engelking 8.4.5 (the proximity induced by a uniformity): `A δ B` iff `V ∩ (A × B) ≠ ∅` for every `V ∈ 𝒰`. -/
def proxOfUniformity (U : Set (Set (X × X))) (A B : Set X) : Prop :=
  ∀ V ∈ U, (V ∩ (A ×ˢ B)).Nonempty

/-- Engelking 8.4.6 (a proximity from a metric): `A δ B` iff `ρ(A, B) = 0`, where `ρ(A, B)` is the infimum of
distances; `ρ(A, B) = 0` means that for every `ε > 0` there are `a ∈ A`, `b ∈ B` with `ρ a b < ε`. -/
def proxOfMetric (ρ : X → X → ℝ) (A B : Set X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a ∈ A, ∃ b ∈ B, ρ a b < ε

/-- Engelking 8.4.4 (the proximity of a Tychonoff space): `A δ B` iff `A ≠ ∅ ≠ B` and `A`, `B` are not completely
separated. -/
def proxNotCompletelySeparated [TopologicalSpace X] (A B : Set X) : Prop :=
  A.Nonempty ∧ B.Nonempty ∧ ¬ CompletelySeparated A B

/-- Engelking 8.4.11 (the proximity `δ(c)` of a compactification `c`): `A δ(c) B` iff the closures of `c(A)` and
`c(B)` in `cX` meet. -/
def proxOfCompactification [TopologicalSpace X] (K : Compactification X) (A B : Set X) : Prop :=
  (closure (K.c '' A) ∩ closure (K.c '' B)).Nonempty

end Examples

/-! ### Uniform covers and the uniformity induced by a proximity -/

section UniformCovers

variable {X : Type u} {δ : Set X → Set X → Prop}

/-- Engelking 8.4.D.delta-uniform-cover: a finite cover `{A_i}_{i=1}^k` of `X` is `δ`-uniform if there is a cover
`{B_i}_{i=1}^k` of `X` with `B_i ≪ A_i` for each `i`. -/
def IsDeltaUniformCover (δ : Set X → Set X → Prop) {k : ℕ} (A : Fin k → Set X) : Prop :=
  (⋃ i, A i) = univ ∧ ∃ B : Fin k → Set X, (⋃ i, B i) = univ ∧ ∀ i, StronglyContained δ (B i) (A i)

/-- Engelking 8.4.D.delta-uniform-cover (for an unindexed finite cover `𝒜 : Set (Set X)`): `𝒜` is `δ`-uniform if it
is the range of some `δ`-uniform indexed cover. Members are counted by index, as in decision D1. -/
def IsDeltaUniformSetCover (δ : Set X → Set X → Prop) (𝒜 : Set (Set X)) : Prop :=
  ∃ (k : ℕ) (A : Fin k → Set X), Set.range A = 𝒜 ∧ IsDeltaUniformCover δ A

/-- Engelking 8.4.8 (the collection `𝒞`): the covers of `X` that have a `δ`-uniform refinement. -/
def deltaRefinableCovers (δ : Set X → Set X → Prop) : Set (Set (Set X)) :=
  {𝒜 | IsCoverSet 𝒜 ∧ ∃ ℬ : Set (Set X), IsDeltaUniformSetCover δ ℬ ∧ IsRefinementSet ℬ 𝒜}

/-- Engelking 8.4.D.proximity-induced-uniformity: the uniformity induced by a proximity `δ` is the uniformity
generated by the covers in `deltaRefinableCovers δ` (as in 8.1.16). -/
def proximityUniformity (δ : Set X → Set X → Prop) : Set (Set (X × X)) :=
  uniformityOfCovers (deltaRefinableCovers δ)

end UniformCovers

/-! ### Finer and coarser proximities -/

section Order

/-- Engelking 8.4.D.finer-coarser: `δ₁` is *finer* than `δ₂` if `A δ₁ B` implies `A δ₂ B` for all `A`, `B`
(as written in the item text). -/
def IsFinerProximity {X : Type u} (δ₁ δ₂ : Set X → Set X → Prop) : Prop :=
  ∀ A B : Set X, δ₁ A B → δ₂ A B

end Order

end Engelking
