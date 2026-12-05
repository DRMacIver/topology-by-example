module

public import Mathlib
public import Engelking.Glossary.S1_1
public import Engelking.Glossary.S1_3
public import Engelking.Glossary.S1_5
public import Engelking.Glossary.S3_1
public import Engelking.Glossary.S3_5

@[expose] public section

/-!
# Glossary for Engelking, Section 3.9 (Čech-complete spaces)

Conventions (book pp. 202–206):

* Engelking's `A ⊂ B` means `A ⊆ B` (not necessarily proper); this is used in the definition of `δ(A) < 𝒜`.
* A *Čech-complete space* is defined externally (3.9.D.Cech-complete): a Tychonoff space (`IsTychonoff`, S1_5, which
  includes `T₁`) such that for every compactification `cX` the remainder `cX \ c(X)` is an `F_σ`-set in `cX`.
  Compactifications are the glossary's `Compactification X` (S3_5); as there, their spaces live in the universe of `X`.
* The Baire category theorem definition (3.9.D.Baire-space) uses Engelking's `NowhereDense` and `CoDense` (S1_3).
  The book's equivalent formulation with open dense sets is Mathlib's `BaireSpace`; the bridge is
  `isBaireSpace_iff_baireSpace`.
* A cover `𝒜 = {A_s}_{s ∈ S}` is an indexed family (D1); `δ(A) < 𝒜` depends only on the members, so the unindexed
  form is covered by the bridge `diamLessThanCover_iff_mem`.
* The cardinal `g(X)` (3.9.D.g-X) is the least element of `gCardSet X`, i.e. `sInf`. Engelking's definition presupposes
  that this set is non-empty for Tychonoff `X` (take `βX`); that is not proved here, and `gCard` is `0` on the empty set.
  The lemma `aleph0_le_gCard` requires non-emptiness as a hypothesis.
* An external base (3.9.D.external-base) is a family of open subsets of `Y` whose members are open, and neighbourhoods
  are Engelking's neighbourhoods (open sets containing the point, S1_1, `IsNbhd`).
* Item ids refer to `items/3.9.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Diameter less than a cover (3.9.D.diameter-less-than-cover) -/

section DiamLessThanCover

variable {X : Type u}

/-- Engelking 3.9.D.diameter-less-than-cover: the diameter of a subset `A` of `X` is less than the cover
`𝒜 = {A_s}_{s ∈ S}`, written `δ(A) < 𝒜`, provided that some `s ∈ S` satisfies `A ⊆ A_s`. -/
def DiamLessThanCover {X : Type u} {S : Type*} (A : Set X) (𝒜 : S → Set X) : Prop :=
  ∃ s : S, A ⊆ 𝒜 s

/-- Engelking 3.9.D.diameter-less-than-cover (bridge): for an unindexed cover `𝒜 : Set (Set X)`, `δ(A) < 𝒜`
means that some member of `𝒜` contains `A`. The unindexed family is regarded as the indexed family in which each
member is its own index (D1). -/
theorem diamLessThanCover_iff_mem {X : Type u} (A : Set X) (𝒜 : Set (Set X)) :
    DiamLessThanCover A (fun U : 𝒜 => (U : Set X)) ↔ ∃ U ∈ 𝒜, A ⊆ U :=
  ⟨fun ⟨s, hs⟩ => ⟨(s : Set X), s.2, hs⟩, fun ⟨U, hU, hA⟩ => ⟨⟨U, hU⟩, hA⟩⟩

end DiamLessThanCover

/-! ## Čech-complete spaces (3.9.D.Cech-complete) -/

section CechComplete

/-- Engelking 3.9.D.Cech-complete: a topological space `X` is *Čech-complete* if `X` is a Tychonoff space and, for every
compactification `cX` of `X`, the remainder `cX \ c(X)` is an `F_σ`-set in `cX`. This is condition (i) of
Theorem 3.9.1, which the book takes as the definition; the equivalent conditions (ii), (iii) are theorems of 3.9
and are not part of this definition. -/
def IsCechComplete (X : Type u) [TopologicalSpace X] : Prop :=
  IsTychonoff X ∧ ∀ K : Compactification X, IsFsigma K.remainder

/-- Engelking 3.9.D.Cech-complete (bridge): unfolding of the definition, with each remainder written as a
union of a sequence of closed subsets of the compactification `cX`. -/
theorem isCechComplete_iff {X : Type u} [TopologicalSpace X] :
    IsCechComplete X ↔ IsTychonoff X ∧ ∀ K : Compactification X,
      ∃ F : ℕ → Set K.Y, (∀ n, IsClosed (F n)) ∧ K.remainder = ⋃ n, F n :=
  Iff.rfl

/-- Engelking 3.9.D.Cech-complete (bridge): a Čech-complete space is Tychonoff. -/
theorem IsCechComplete.isTychonoff {X : Type u} [TopologicalSpace X] (h : IsCechComplete X) :
    IsTychonoff X :=
  h.1

end CechComplete

/-! ## Baire spaces (3.9.D.Baire-space) -/

section Baire

/-- Engelking 3.9.D.Baire-space: `X` is a *Baire space* if the Baire category theorem holds in `X`: for every sequence
`A_1, A_2, …` of nowhere dense subsets of `X`, the union `⋃ A_i` is co-dense (its complement is dense). Uses
Engelking's `NowhereDense` and `CoDense` (S1_3). -/
def IsBaireSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : ℕ → Set X, (∀ n, NowhereDense (A n)) → CoDense (⋃ n, A n)

/-- Engelking 3.9.D.Baire-space (bridge): Engelking's Baire spaces are exactly Mathlib's `BaireSpace`s. The book's
equivalent formulation (every sequence of open dense sets has dense intersection) is Mathlib's `BaireSpace`
field `baire_property`; the two directions pass to complements, using that the complement of an open dense set
is nowhere dense. -/
theorem isBaireSpace_iff_baireSpace {X : Type u} [TopologicalSpace X] :
    IsBaireSpace X ↔ BaireSpace X := by
  constructor
  · intro h
    constructor
    intro f hf hd
    have hA : ∀ n, NowhereDense ((f n)ᶜ) := by
      intro n
      show Dense (univ \ closure ((f n)ᶜ))
      rw [(hf n).isClosed_compl.closure_eq, sdiff_compl, univ_inter]
      exact hd n
    have hco : Dense (univ \ ⋃ n, (f n)ᶜ) := h _ hA
    have heq : (univ \ ⋃ n, (f n)ᶜ) = ⋂ n, f n := by
      ext x
      simp
    rw [heq] at hco
    exact hco
  · intro _inst A hA
    show Dense (univ \ ⋃ n, A n)
    refine Dense.mono ?_
      (dense_iInter_of_isOpen_nat (f := fun n => (closure (A n))ᶜ)
        (fun n => isClosed_closure.isOpen_compl) (fun n => ?_))
    · intro x hx
      simp only [mem_iInter, mem_compl_iff] at hx
      simp only [Set.mem_sdiff, mem_univ, true_and, mem_iUnion, not_exists]
      intro n hxn
      exact hx n (subset_closure hxn)
    · simpa only [NowhereDense, CoDense, compl_eq_univ_sdiff] using hA n

end Baire

/-! ## The invariant g(X) (3.9.D.g-X) -/

section GInvariant

/-- Engelking 3.9.D.g-X (helper): the set of cardinals `m ≥ ℵ₀` for which there exist a compact space `Y`
(Engelking's compact space: Hausdorff and quasi-compact, S3_1), an embedding `e : X → Y` (so that `Y` contains `X`
as a subspace), and a family `𝒰` of open subsets of `Y` with `|𝒰| = m` such that for every `x ∈ X` and every
`y ∈ Y \ X` there is `U ∈ 𝒰` with `x ∈ U` and `y ∉ U`. The space `Y` lives in the universe of `X`. -/
def gCardSet (X : Type u) [TopologicalSpace X] : Set Cardinal.{u} :=
  {m | Cardinal.aleph0 ≤ m ∧ ∃ (Y : Type u) (_ : TopologicalSpace Y) (e : X → Y), IsEmbedding e ∧
    IsCompactSpace Y ∧ ∃ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) ∧ Cardinal.mk 𝒰 = m ∧
      ∀ x : X, ∀ y : Y, y ∉ Set.range e → ∃ U ∈ 𝒰, e x ∈ U ∧ y ∉ U}

/-- Engelking 3.9.D.g-X: `g(X)` is the smallest cardinal in `gCardSet X`, i.e. the infimum of that set.
For Tychonoff `X` the set is non-empty (Engelking's definition presupposes this); see the module docstring. -/
noncomputable def gCard (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf (gCardSet X)

/-- Engelking 3.9.D.g-X (bridge): every admissible cardinal is at least `g(X)`. -/
theorem gCard_le_of_mem {X : Type u} [TopologicalSpace X] {m : Cardinal.{u}} (h : m ∈ gCardSet X) :
    gCard X ≤ m :=
  csInf_le' h

/-- Engelking 3.9.D.g-X (bridge): if the admissible cardinals form a non-empty set, then `g(X) ≥ ℵ₀`. -/
theorem aleph0_le_gCard {X : Type u} [TopologicalSpace X] (h : (gCardSet X).Nonempty) :
    Cardinal.aleph0 ≤ gCard X :=
  le_csInf h fun _ hm => hm.1

end GInvariant

/-! ## External bases (3.9.D.external-base) -/

section ExternalBase

/-- Engelking 3.9.D.external-base: an *external base* for a subspace `X` of a space `Y` is a family `ℬ` of open subsets
of `Y` such that for every `x ∈ X` and every neighbourhood `U` of `x` in `Y` (an open set containing `x`, `IsNbhd`, S1_1)
there is `V ∈ ℬ` with `x ∈ V ⊆ U`. The family `ℬ` is unindexed (D1). -/
def IsExternalBase {Y : Type u} [TopologicalSpace Y] (X : Set Y) (ℬ : Set (Set Y)) : Prop :=
  (∀ V ∈ ℬ, IsOpen V) ∧ ∀ x ∈ X, ∀ U : Set Y, IsNbhd x U → ∃ V ∈ ℬ, x ∈ V ∧ V ⊆ U

/-- Engelking 3.9.D.external-base (bridge): an external base may equivalently be tested against Mathlib's
neighbourhood filter `𝓝 x`, since every neighbourhood filter element contains an open set containing `x`. -/
theorem isExternalBase_iff_nhds {Y : Type u} [TopologicalSpace Y] (X : Set Y) (ℬ : Set (Set Y)) :
    IsExternalBase X ℬ ↔ (∀ V ∈ ℬ, IsOpen V) ∧ ∀ x ∈ X, ∀ U ∈ 𝓝 x, ∃ V ∈ ℬ, x ∈ V ∧ V ⊆ U := by
  constructor
  · rintro ⟨hop, h⟩
    refine ⟨hop, fun x hx U hU => ?_⟩
    obtain ⟨t, htU, ht, hxt⟩ := mem_nhds_iff.1 hU
    obtain ⟨V, hV, hxV, hVt⟩ := h x hx t ⟨ht, hxt⟩
    exact ⟨V, hV, hxV, hVt.trans htU⟩
  · rintro ⟨hop, h⟩
    exact ⟨hop, fun x hx U hU => h x hx U (hU.1.mem_nhds hU.2)⟩

end ExternalBase

end Engelking
