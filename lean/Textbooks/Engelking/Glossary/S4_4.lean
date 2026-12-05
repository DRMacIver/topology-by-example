module

public import Mathlib
public import Engelking.Glossary.S4_3

@[expose] public section

/-!
# Glossary for Engelking, Section 4.4 (Metrizability and mappings)

Conventions.
* Families. The book's σ-locally finite and σ-discrete notions are stated for families of subsets
  (4.4.D.sigma-locally-finite). An unindexed family is `𝓐 : Set (Set X)` and gets the `…Set` names
  (decision D1: each member is its own index). An indexed family `A : S → Set X` gets the `…Family`
  names. A σ-notion is a countable union of locally finite (or discrete) subfamilies, with `ℕ` as the
  countable index set.
* Neighbourhoods are open sets containing the point (the Chapter 1 convention, `IsNbhd` in S1_1).
  This is used for the separable neighbourhoods and for the local homeomorphisms.
* Local homeomorphisms. The book's definition is stated with an explicit continuity requirement. The Lean
  definition keeps that requirement. Mathlib's `IsLocalHomeomorph` (root namespace) does not require it, so
  the bridge adds it back.
* Hilbert spaces. Mathlib's `lp (fun _ : S => ℝ) 2` is the book's Hilbert space on an index set `S`
  (4.4.D.hilbert-space). The book's metric is the norm metric of this space, and its ℓ²-sum formula is
  proved below. `HilbertSpaceOfWeight m` takes the index set `m.out` of cardinality `m`.
  The book's claim that the result does not depend on `S` up to isometry is not formalized.
* Universe convention (D6): spaces live in `Type u`.
* Item ids refer to `items/4.4.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## σ-locally finite and σ-discrete families -/

section SigmaFamilies

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 4.4.D.sigma-locally-finite: an indexed family `A : S → Set X` is *σ-locally finite* if it is a
countable union of locally finite subfamilies. That is, there are index sets `C n ⊆ S` (for `n : ℕ`) which
cover `S` and whose subfamilies `(A s)_{s ∈ C n}` are locally finite. -/
def IsSigmaLocallyFiniteFamily {S : Type*} (A : S → Set X) : Prop :=
  ∃ C : ℕ → Set S, (∀ n, LocallyFiniteFamily (fun s : C n => A s)) ∧ ∀ s, ∃ n, s ∈ C n

/-- Engelking 4.4.D.sigma-discrete: an indexed family `A : S → Set X` is *σ-discrete* if it is a countable union
of discrete subfamilies. That is, there are index sets `C n ⊆ S` (for `n : ℕ`) which cover `S` and whose
subfamilies `(A s)_{s ∈ C n}` are discrete. -/
def IsSigmaDiscreteFamily {S : Type*} (A : S → Set X) : Prop :=
  ∃ C : ℕ → Set S, (∀ n, DiscreteFamily (fun s : C n => A s)) ∧ ∀ s, ∃ n, s ∈ C n

/-- Engelking 4.4.D.sigma-locally-finite, for an unindexed family `𝓐 : Set (Set X)`: `𝓐` is *σ-locally finite*
if it is a countable union `⋃ₙ 𝓕ₙ` of locally finite families `𝓕ₙ` (`LocallyFiniteSet`). -/
def IsSigmaLocallyFiniteSet (𝓐 : Set (Set X)) : Prop :=
  ∃ F : ℕ → Set (Set X), (∀ n, LocallyFiniteSet (F n)) ∧ 𝓐 = ⋃ n, F n

/-- Engelking 4.4.D.sigma-discrete, for an unindexed family `𝓐 : Set (Set X)`: `𝓐` is *σ-discrete* if it is a
countable union `⋃ₙ 𝓕ₙ` of discrete families `𝓕ₙ` (`DiscreteSet`). -/
def IsSigmaDiscreteSet (𝓐 : Set (Set X)) : Prop :=
  ∃ F : ℕ → Set (Set X), (∀ n, DiscreteSet (F n)) ∧ 𝓐 = ⋃ n, F n

/-- Engelking 4.4.D.sigma-discrete (bridge): a σ-discrete family is σ-locally finite, since discrete families
are locally finite (Engelking 1.1.D). -/
theorem isSigmaLocallyFiniteSet_of_isSigmaDiscreteSet {𝓐 : Set (Set X)}
    (h : IsSigmaDiscreteSet 𝓐) : IsSigmaLocallyFiniteSet 𝓐 := by
  obtain ⟨F, hF, rfl⟩ := h
  exact ⟨F, fun n => DiscreteFamily.locallyFinite (hF n), rfl⟩

/-- Engelking 4.4.D.sigma-discrete (bridge, indexed): an indexed σ-discrete family is σ-locally finite. -/
theorem isSigmaLocallyFiniteFamily_of_isSigmaDiscreteFamily {S : Type*} {A : S → Set X}
    (h : IsSigmaDiscreteFamily A) : IsSigmaLocallyFiniteFamily A := by
  obtain ⟨C, hC, hcover⟩ := h
  exact ⟨C, fun n => DiscreteFamily.locallyFinite (hC n), hcover⟩

end SigmaFamilies

/-! ## Local homeomorphisms -/

section LocalHomeomorphism

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Engelking 4.4.D.local-homeomorphism: a mapping `f : X → Y` is a *local homeomorphism* if it is continuous and
every point `x` has a neighbourhood `U` such that `f` restricted to `U` is a homeomorphism of `U` onto an open
subspace of `Y`. Here `U` is an open set containing `x` (`IsNbhd`), and "homeomorphism onto an open subspace"
is `IsOpenEmbedding` of the restriction `U.domRestrict f`. -/
def IsLocalHomeomorphism (f : X → Y) : Prop :=
  Continuous f ∧ ∀ x : X, ∃ U : Set X, IsNbhd x U ∧ IsOpenEmbedding (U.domRestrict f)

/-- Engelking 4.4.D.local-homeomorphism (bridge): Engelking's local homeomorphism is exactly Mathlib's
`IsLocalHomeomorph`, together with continuity. Mathlib's `IsLocalHomeomorph` does not include continuity. -/
theorem isLocalHomeomorphism_iff (f : X → Y) :
    IsLocalHomeomorphism f ↔ Continuous f ∧ _root_.IsLocalHomeomorph f := by
  constructor
  · rintro ⟨hc, h⟩
    refine ⟨hc, isLocalHomeomorph_iff_isOpenEmbedding_restrict.2 fun x => ?_⟩
    obtain ⟨U, hU, he⟩ := h x
    exact ⟨U, hU.mem_nhds, he⟩
  · rintro ⟨hc, h⟩
    refine ⟨hc, fun x => ?_⟩
    obtain ⟨e, hxe, rfl⟩ := h x
    exact ⟨e.source, ⟨e.open_source, hxe⟩, e.isOpenEmbedding_restrict⟩

end LocalHomeomorphism

/-! ## Local separability -/

section LocallySeparable

/-- Engelking 4.4.D.locally-separable: `X` is *locally separable at a point* `x` if `x` has a separable
neighbourhood, i.e. an open set `U ∋ x` whose subspace `U` is separable (`Separable`, S1_3). -/
def IsLocallySeparableAt {X : Type u} [TopologicalSpace X] (x : X) : Prop :=
  ∃ U : Set X, IsNbhd x U ∧ Separable ↥U

/-- Engelking 4.4.D.locally-separable: `X` is *locally separable* if it is locally separable at every point. -/
def IsLocallySeparable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, IsLocallySeparableAt x

/-- Engelking 4.4.D.locally-separable (bridge): `X` is locally separable at `x` iff some open `U ∋ x` has
Mathlib's `SeparableSpace ↥U`. -/
theorem isLocallySeparableAt_iff {X : Type u} [TopologicalSpace X] (x : X) :
    IsLocallySeparableAt x ↔ ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SeparableSpace ↥U := by
  simp only [IsLocallySeparableAt, IsNbhd, Engelking.separable_iff, and_assoc]

/-- Engelking 4.4.D.locally-separable (bridge): `X` is locally separable iff for each point there is an open
neighbourhood whose subspace is `SeparableSpace` in Mathlib's sense. -/
theorem isLocallySeparable_iff {X : Type u} [TopologicalSpace X] :
    IsLocallySeparable X ↔ ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SeparableSpace ↥U := by
  unfold IsLocallySeparable
  exact forall_congr' fun x => isLocallySeparableAt_iff x

/-- Engelking 4.4.D.locally-separable (consequence): a separable space is locally separable (take `U = X`). -/
theorem isLocallySeparable_of_separable {X : Type u} [TopologicalSpace X] (h : Separable X) :
    IsLocallySeparable X := by
  intro x
  refine ⟨Set.univ, ⟨isOpen_univ, Set.mem_univ x⟩, ?_⟩
  have : SeparableSpace X := Engelking.separable_iff.1 h
  exact Engelking.separable_iff.2 inferInstance

end LocallySeparable

/-! ## Hilbert spaces -/

section Hilbert

/-- Engelking 4.4.D.hilbert-space: the Hilbert space on an index set `S`: real-valued square-summable functions
on `S`, with metric `ρ(x, y) = (∑ₛ (xₛ - yₛ)²)^{1/2}`. This is Mathlib's `lp (fun _ : S => ℝ) 2`. -/
abbrev HilbertSpaceOn (S : Type u) : Type u := lp (fun _ : S => ℝ) 2

/-- Engelking 4.4.D.hilbert-space: the Hilbert space `H(m)` of weight `m`, realised on the index set `m.out`
of cardinality `m`. The book takes `m` infinite. The book's independence of the choice of `S` (up to isometry)
is not formalized. -/
abbrev HilbertSpaceOfWeight (m : Cardinal.{u}) : Type u := HilbertSpaceOn m.out

/-- Engelking 4.4.D.hilbert-space (bridge): `H(ℵ₀)` on the index set `ℕ` is the Hilbert space `HilbertSpace` of
S4_1. -/
theorem hilbertSpaceOn_nat_eq : HilbertSpaceOn ℕ = HilbertSpace := rfl

/-- Engelking 4.4.D.hilbert-space (bridge): the distance in `HilbertSpaceOn S` is the ℓ²-formula
`(∑ₛ (xₛ - yₛ)²)^{1/2}`. -/
theorem dist_hilbertSpaceOn (S : Type u) (x y : HilbertSpaceOn S) :
    dist x y = Real.sqrt (∑' s, (x s - y s) ^ 2) := by
  rw [dist_eq_norm, lp.norm_eq_tsum_rpow (by norm_num), Real.sqrt_eq_rpow]
  simp [sq_abs]

end Hilbert

end Engelking
