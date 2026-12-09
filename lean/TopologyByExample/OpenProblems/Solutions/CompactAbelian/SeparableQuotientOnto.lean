/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.Defs
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.ProductChars
public import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Onto maps into products from independent families of characters

Throughout, continuous characters are assumed to separate the points of compact Hausdorff
abelian groups (`CompactAbelianCharsSeparate`).

* `eq_top_of_forall_char_eq_one`: a closed subgroup `S` of a compact Hausdorff abelian group `K`
  is all of `K` as soon as every continuous character of `K` which is trivial on `S` is trivial:
  otherwise a character of the compact Hausdorff group `K ⧸ S` separating a point from `1`
  pulls back to a nontrivial character of `K` vanishing on `S`.
* `surjective_of_independent`: let `H` be a compact Hausdorff abelian group whose continuous
  characters are all powers of one character `ι`, and let `χ a : G → H` (`a ∈ A`) be continuous
  homomorphisms on a compact group `G` which are independent in the sense that a relation
  `∏ a ∈ s, ι (χ a g) ^ n a = 1` (for all `g`) forces each `ι ^ n a` to be trivial. Then
  `g ↦ (χ a g)_a` maps `G` onto `A → H`. Its image is a closed subgroup, and a continuous
  character of `A → H` trivial on it has the form `x ↦ ∏ a ∈ F, ι (x a) ^ n a`, which is
  trivial by independence.
* `not_countable_char_pi`: if `ι` is not trivial and `A` is uncountable, then `A → H` has
  uncountably many continuous characters (the characters `ι ∘ eval a` are distinct).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

/-- A closed subgroup of a compact abelian group on which only the trivial continuous character
vanishes is the whole group. -/
theorem eq_top_of_forall_char_eq_one (hsep : CompactAbelianCharsSeparate) {K : Type}
    [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    (S : Subgroup K) (hS : IsClosed (S : Set K))
    (h : ∀ ψ : ContinuousMonoidHom K Circle, (∀ s ∈ S, ψ s = 1) → ∀ k, ψ k = 1) : S = ⊤ := by
  have : IsClosed (S : Set K) := hS
  rw [eq_top_iff]
  intro k _
  by_contra hk
  have hne : (QuotientGroup.mk k : K ⧸ S) ≠ 1 := by
    rwa [Ne, QuotientGroup.eq_one_iff]
  obtain ⟨χ, hχ⟩ := hsep (K ⧸ S) inferInstance inferInstance inferInstance _ hne
  let π : ContinuousMonoidHom K (K ⧸ S) := ⟨QuotientGroup.mk' S, continuous_quot_mk⟩
  apply hχ
  have hπ : ∀ x, π x = (QuotientGroup.mk x : K ⧸ S) := fun _ => rfl
  have := h (χ.comp π) (fun s hs => by
    rw [ContinuousMonoidHom.comp_toFun, hπ, (QuotientGroup.eq_one_iff s).mpr hs, map_one]) k
  rwa [ContinuousMonoidHom.comp_toFun, hπ] at this

/-- Evaluation at a point, as a homomorphism on the group of continuous homomorphisms. -/
def evalHom {G H : Type*} [Monoid G] [TopologicalSpace G] [CommGroup H] [TopologicalSpace H]
    [IsTopologicalGroup H] (g : G) : ContinuousMonoidHom G H →* H where
  toFun χ := χ g
  map_one' := rfl
  map_mul' _ _ := rfl

/-- `evalHom g χ = χ g`. -/
@[simp]
theorem evalHom_apply {G H : Type*} [Monoid G] [TopologicalSpace G] [CommGroup H]
    [TopologicalSpace H] [IsTopologicalGroup H] (g : G) (χ : ContinuousMonoidHom G H) :
    evalHom g χ = χ g :=
  rfl

/-- The continuous homomorphism `g ↦ (χ a g)_a` into a product. -/
def piHom {G H A : Type*} [Monoid G] [TopologicalSpace G] [Monoid H] [TopologicalSpace H]
    (χ : A → ContinuousMonoidHom G H) : ContinuousMonoidHom G (A → H) :=
  ⟨MonoidHom.pi fun a => (χ a : G →* H), continuous_pi fun a => (χ a).continuous⟩

/-- `piHom χ g a = χ a g`. -/
@[simp]
theorem piHom_apply {G H A : Type*} [Monoid G] [TopologicalSpace G] [Monoid H]
    [TopologicalSpace H] (χ : A → ContinuousMonoidHom G H) (g : G) (a : A) :
    piHom χ g a = χ a g :=
  rfl

/-- An independent family `χ` of continuous homomorphisms from a compact group `G` to a compact
Hausdorff abelian group `H`, all of whose continuous characters are powers of `ι`, maps `G` onto
the product `A → H`. -/
theorem surjective_of_independent (hsep : CompactAbelianCharsSeparate) {G H A : Type}
    [CommGroup G] [TopologicalSpace G] [CompactSpace G]
    [CommGroup H] [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H] [T2Space H]
    (ι : ContinuousMonoidHom H Circle)
    (hpow : ∀ φ : ContinuousMonoidHom H Circle, ∃ n : ℤ, ∀ h, φ h = ι h ^ n)
    (χ : A → ContinuousMonoidHom G H)
    (hind : ∀ (s : Finset A) (n : A → ℤ), (∀ g, ∏ a ∈ s, ι (χ a g) ^ n a = 1) →
      ∀ a ∈ s, ∀ h, ι h ^ n a = 1) :
    Function.Surjective (piHom χ) := by
  let S : Subgroup (A → H) := (piHom χ : G →* (A → H)).range
  have hS : IsClosed (S : Set (A → H)) := by
    have : (S : Set (A → H)) = Set.range (piHom χ) := MonoidHom.coe_range _
    rw [this]
    exact (isCompact_range (piHom χ).continuous).isClosed
  have htop : S = ⊤ := by
    refine eq_top_of_forall_char_eq_one hsep S hS fun ψ hψ k => ?_
    obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi ι hpow ψ
    have hrel : ∀ g, ∏ a ∈ F, ι (χ a g) ^ n a = 1 := fun g => by
      have := hψ (piHom χ g) ⟨g, rfl⟩
      rwa [hF] at this
    rw [hF]
    exact Finset.prod_eq_one fun a ha => hind F n hrel a ha (k a)
  intro y
  have hy : y ∈ S := htop ▸ Subgroup.mem_top y
  obtain ⟨g, hg⟩ := hy
  exact ⟨g, hg⟩

/-- If `ι` is a nontrivial continuous character of `H` and `A` is uncountable, the product
`A → H` has uncountably many continuous characters. -/
theorem not_countable_char_pi {A H : Type*} [Uncountable A] [CommGroup H] [TopologicalSpace H]
    (ι : ContinuousMonoidHom H Circle) {h₀ : H} (hh₀ : ι h₀ ≠ 1) :
    ¬ Countable (ContinuousMonoidHom (A → H) Circle) := by
  classical
  intro hc
  let c : A → ContinuousMonoidHom (A → H) Circle := fun a =>
    ι.comp ⟨Pi.evalMonoidHom (fun _ => H) a, continuous_apply a⟩
  have hinj : Function.Injective c := by
    intro a b hab
    by_contra hne
    have := congrArg (fun ψ : ContinuousMonoidHom (A → H) Circle => ψ (Pi.mulSingle a h₀)) hab
    change ι ((Pi.mulSingle a h₀ : A → H) a) = ι ((Pi.mulSingle a h₀ : A → H) b) at this
    apply hh₀
    simpa [Pi.mulSingle_apply, Ne.symm hne] using this
  exact not_countable (hinj.countable)

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
