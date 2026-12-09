/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# An obstruction to `ℝ`-factorizability of products of groups

A real function `f` on a product `X × Y` is *separately factorizable through spaces with a
countable network* if `f (x, y) = h (g₁ x) (g₂ y)` for continuous maps `g₁ : X → X'`,
`g₂ : Y → Y'` into spaces with a countable network and a separately continuous
`h : X' → Y' → ℝ` (`IsSepCnwFactorizable`). This file proves Reznichenko's obstruction:

* If `f` is separately factorizable in this sense, the set of sections `x ↦ f (x, ·)`, as a
  subspace of `Y → ℝ` with the topology of pointwise convergence, has a countable network
  (`hasCountableNetwork_range_curry`).
* A *half graph* has no such image: if `f (a i, b j)` is `1` when `j < i` and `0` otherwise, for
  an uncountable linearly ordered index set, then the sections have no countable network
  (`not_hasCountableNetwork_range_curry_of_halfGraph`), so `f` is not separately factorizable
  (`not_isSepCnwFactorizable_of_halfGraph`).
* If a product `G × H` of groups is `ℝ`-factorizable (or `ℝ₃`-factorizable as a paratopological
  group), every continuous real function on the product of spaces `G × H` is separately
  factorizable (`isSepCnwFactorizable_of_isRFactorizableGroup`,
  `isSepCnwFactorizable_of_isRThreeFactorizableParatop`): factor through `π : G × H → K` and put
  `g₁ x = π (x, 1)`, `g₂ y = π (1, y)`, `h u v = k (u * v)`.
* Separate factorizability passes to retracts (`IsSepCnwFactorizable.of_retract`).

Consequently a product of groups that carries a continuous half graph of uncountable length is
not `ℝ`-factorizable (`not_isRFactorizableGroup_prod_of_halfGraph`,
`not_isRThreeFactorizableParatop_prod_of_halfGraph`), and the same holds when the half graph
lives on continuous surjective images of the factors, for instance on retracts
(`not_isRFactorizableGroup_prod_of_surjective`,
`not_isRThreeFactorizableParatop_prod_of_surjective`).

The source proves the half-graph step by embedding the sections into the Sorgenfrey line; here
it is proved directly: a network element witnessing that the section at `a i` is small at
`b i` recovers `i`, so the network is at least as large as the index set.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369
  (Lemma 1, Propositions 2–4, Corollaries 1–3).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeBoolean

universe u v w

/-! ### Countable networks -/

section Network

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A subspace of a space with a countable network has a countable network. -/
theorem hasCountableNetwork_subtype (h : HasCountableNetwork X) (s : Set X) :
    HasCountableNetwork s := by
  obtain ⟨N, hN, hnet⟩ := h
  refine ⟨(fun A => Subtype.val ⁻¹' A) '' N, hN.image _, ?_⟩
  intro U hU x hx
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨A, hA, hxA, hAV⟩ := hnet V hV x hx
  exact ⟨_, mem_image_of_mem _ hA, hxA, fun y hy => hAV hy⟩

/-- A continuous surjective image of a space with a countable network has a countable network. -/
theorem hasCountableNetwork_of_surjective (h : HasCountableNetwork X) {f : X → Y}
    (hf : Continuous f) (hs : Surjective f) : HasCountableNetwork Y := by
  obtain ⟨N, hN, hnet⟩ := h
  refine ⟨image f '' N, hN.image _, ?_⟩
  intro U hU y hy
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨A, hA, hxA, hAU⟩ := hnet (f ⁻¹' U) (hU.preimage hf) x hy
  exact ⟨f '' A, mem_image_of_mem _ hA, mem_image_of_mem _ hxA, image_subset_iff.mpr hAU⟩

/-- The image of a subset of a space with a countable network under a continuous map has a
countable network. -/
theorem hasCountableNetwork_image (h : HasCountableNetwork X) {f : X → Y} (hf : Continuous f)
    (s : Set X) : HasCountableNetwork (f '' s) :=
  hasCountableNetwork_of_surjective (hasCountableNetwork_subtype h s)
    (f := fun x => (⟨f x, mem_image_of_mem f x.property⟩ : f '' s))
    ((hf.comp continuous_subtypeVal).subtype_mk _)
    (by rintro ⟨_, x, hx, rfl⟩; exact ⟨⟨x, hx⟩, rfl⟩)

/-- A second-countable space has a countable network. -/
theorem hasCountableNetwork_of_secondCountable [SecondCountableTopology X] :
    HasCountableNetwork X := by
  refine ⟨countableBasis X, countable_countableBasis X, ?_⟩
  intro U hU x hx
  obtain ⟨A, hA, hxA, hAU⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hx hU
  exact ⟨A, hA, hxA, hAU⟩

end Network

/-! ### Separate factorization through spaces with a countable network -/

section Separate

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A function `f : X × Y → ℝ` is *separately factorizable through spaces with a countable
network* (in universe `w`) if `f (x, y) = h (g₁ x) (g₂ y)` for continuous maps `g₁ : X → X'`,
`g₂ : Y → Y'` into spaces with a countable network and a separately continuous
`h : X' → Y' → ℝ`. -/
def IsSepCnwFactorizable (f : X × Y → ℝ) : Prop :=
  ∃ (X' : Type w) (Y' : Type w) (_ : TopologicalSpace X') (_ : TopologicalSpace Y')
    (g₁ : X → X') (g₂ : Y → Y') (h : X' → Y' → ℝ),
    HasCountableNetwork X' ∧ HasCountableNetwork Y' ∧ Continuous g₁ ∧ Continuous g₂ ∧
    (∀ y', Continuous fun x' => h x' y') ∧ (∀ x', Continuous (h x')) ∧
    ∀ x y, f (x, y) = h (g₁ x) (g₂ y)

/-- **Reznichenko's Lemma 1.** If `f : X × Y → ℝ` is separately factorizable through spaces with
a countable network, then the set of its sections `x ↦ f (x, ·)`, a subspace of `Y → ℝ` with the
topology of pointwise convergence, has a countable network. -/
theorem hasCountableNetwork_range_curry {f : X × Y → ℝ} (hf : IsSepCnwFactorizable.{u, v, w} f) :
    HasCountableNetwork (range fun x y => f (x, y)) := by
  obtain ⟨X', Y', _, _, g₁, g₂, h, hX', -, -, -, hcont, -, hfac⟩ := hf
  let ψ : X' → (Y → ℝ) := fun x' y => h x' (g₂ y)
  have hψ : Continuous ψ := continuous_pi fun y => hcont (g₂ y)
  have hrange : (range fun x y => f (x, y)) = ψ '' range g₁ := by
    rw [← range_comp]
    congr 1
    funext x y
    simp [ψ, hfac]
  rw [hrange]
  exact hasCountableNetwork_image hX' hψ _

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- **The half graph has too many sections.** Let `I` be an uncountable linearly ordered type and
`a : I → X`, `b : I → Y` be such that `f (a i, b j)` is `1` if `j < i` and `0` otherwise. Then
the set of sections `x ↦ f (x, ·)` has no countable network. -/
theorem not_hasCountableNetwork_range_curry_of_halfGraph {I : Type*} [LinearOrder I]
    [Uncountable I] (a : I → X) (b : I → Y) (f : X × Y → ℝ)
    (hf : ∀ i j, f (a i, b j) = if j < i then 1 else 0) :
    ¬ HasCountableNetwork (range fun x y => f (x, y)) := by
  rintro ⟨N, hN, hnet⟩
  have key : ∀ i, ∃ A ∈ N,
      (⟨fun y => f (a i, y), mem_range_self (f := fun x y => f (x, y)) (a i)⟩ :
        range fun x y => f (x, y)) ∈ A ∧ A ⊆ {φ | φ.val (b i) < 1 / 2} := by
    intro i
    refine hnet _ ?_ _ ?_
    · exact isOpen_lt ((continuous_apply (b i)).comp continuous_subtypeVal) continuous_const
    · change f (a i, b i) < 1 / 2
      rw [hf]
      norm_num
  choose A hAN hiA hAU using key
  have hinj : Injective fun i => (⟨A i, hAN i⟩ : N) := by
    intro i j hij
    simp only [Subtype.mk.injEq] at hij
    have h1 : f (a i, b j) < 1 / 2 := hAU j (hij ▸ hiA i)
    have h2 : f (a j, b i) < 1 / 2 := hAU i (hij.symm ▸ hiA j)
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · rw [hf, ite_eq_left h] at h2
      norm_num at h2
    · rw [hf, ite_eq_left h] at h1
      norm_num at h1
  have : Countable N := hN.to_subtype
  exact not_uncountable_iff.mpr hinj.countable ‹_›

/-- **Reznichenko's Proposition 2 (core).** A half graph of uncountable length is not separately
factorizable through spaces with a countable network. -/
theorem not_isSepCnwFactorizable_of_halfGraph {I : Type*} [LinearOrder I] [Uncountable I]
    (a : I → X) (b : I → Y) (f : X × Y → ℝ)
    (hf : ∀ i j, f (a i, b j) = if j < i then 1 else 0) :
    ¬ IsSepCnwFactorizable.{u, v, w} f := fun h =>
  not_hasCountableNetwork_range_curry_of_halfGraph a b f hf (hasCountableNetwork_range_curry h)

/-- **Reznichenko's Proposition 4** (separate case). Separate factorizability passes to retracts:
if `r₁ : X → X₀` and `r₂ : Y → Y₀` are continuous with continuous right inverses `i₁`, `i₂`, and
`f ∘ (r₁ × r₂)` is separately factorizable, then so is `f`. -/
theorem IsSepCnwFactorizable.of_retract {X₀ Y₀ : Type*} [TopologicalSpace X₀]
    [TopologicalSpace Y₀] {r₁ : X → X₀} {r₂ : Y → Y₀} {i₁ : X₀ → X} {i₂ : Y₀ → Y}
    (hi₁ : Continuous i₁) (hi₂ : Continuous i₂) (h₁ : ∀ x, r₁ (i₁ x) = x)
    (h₂ : ∀ y, r₂ (i₂ y) = y) {f : X₀ × Y₀ → ℝ}
    (hf : IsSepCnwFactorizable.{u, v, w} fun p : X × Y => f (r₁ p.1, r₂ p.2)) :
    IsSepCnwFactorizable.{_, _, w} f := by
  obtain ⟨X', Y', t₁, t₂, g₁, g₂, h, hX', hY', hg₁, hg₂, hc₁, hc₂, hfac⟩ := hf
  refine ⟨X', Y', t₁, t₂, g₁ ∘ i₁, g₂ ∘ i₂, h, hX', hY', hg₁.comp hi₁, hg₂.comp hi₂, hc₁, hc₂,
    fun x y => ?_⟩
  have := hfac (i₁ x) (i₂ y)
  simp only [h₁, h₂] at this
  exact this

end Separate

/-! ### Products of groups -/

section Groups

variable {G : Type u} {H : Type u} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]

/-- If a continuous `F : G × H → ℝ` factors as `k ∘ π` through a homomorphism `π` into a group
`K` with a countable network in which translations on the right and on the left are continuous,
and `π` is continuous, then `F` is separately factorizable through spaces with a countable
network. -/
theorem isSepCnwFactorizable_of_factor {K : Type w} [Group K] [TopologicalSpace K]
    (hK : HasCountableNetwork K) (hr : ∀ v : K, Continuous fun u : K => u * v)
    (hl : ∀ u : K, Continuous fun v : K => u * v) (π : G × H →* K) (hπ : Continuous π)
    (k : K → ℝ) (hk : Continuous k) (F : G × H → ℝ) (hF : ∀ p, F p = k (π p)) :
    IsSepCnwFactorizable.{u, u, w} F := by
  refine ⟨K, K, inferInstance, inferInstance, fun x => π (x, 1), fun y => π (1, y),
    fun u v => k (u * v), hK, hK, hπ.comp (continuous_id.prodMk continuous_const),
    hπ.comp (continuous_const.prodMk continuous_id), fun v => hk.comp (hr v),
    fun u => hk.comp (hl u), fun x y => ?_⟩
  rw [hF]
  change k (π (x, y)) = k (π (x, 1) * π (1, y))
  rw [← map_mul, Prod.mk_mul_mk, mul_one, one_mul]

/-- **Reznichenko's Proposition 3 / Corollary 1** for topological groups. If the group `G × H`
is `ℝ`-factorizable, every continuous real function on the product of spaces `G × H` is
separately factorizable through spaces with a countable network. -/
theorem isSepCnwFactorizable_of_isRFactorizableGroup (hGH : IsRFactorizableGroup (G × H))
    {F : G × H → ℝ} (hF : Continuous F) : IsSepCnwFactorizable.{u, u, u} F := by
  obtain ⟨K, _, _, π, k, hK, -, _, hπ, -, hk, hfac⟩ := hGH F hF
  exact isSepCnwFactorizable_of_factor hasCountableNetwork_of_secondCountable
    (fun v => continuous_id.mul continuous_const) (fun u => continuous_const.mul continuous_id)
    π hπ k hk F hfac

end Groups

section Paratop

variable {G H : Type} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]

/-- **Reznichenko's Proposition 3 / Corollary 1** for paratopological groups. If the
paratopological group `G × H` is `ℝ₃`-factorizable, every continuous real function on the product
of spaces `G × H` is separately factorizable through spaces with a countable network. -/
theorem isSepCnwFactorizable_of_isRThreeFactorizableParatop
    (hGH : IsRThreeFactorizableParatop (G × H)) {F : G × H → ℝ} (hF : Continuous F) :
    IsSepCnwFactorizable.{0, 0, 0} F := by
  obtain ⟨K, _, _, π, k, hK, -, -, _, hπ, -, hk, hfac⟩ := hGH F hF
  have hmul : Continuous fun p : K × K => p.1 * p.2 := hK
  exact isSepCnwFactorizable_of_factor hasCountableNetwork_of_secondCountable
    (fun v => hmul.comp (continuous_id.prodMk continuous_const))
    (fun u => hmul.comp (continuous_const.prodMk continuous_id)) π hπ k hk F hfac

end Paratop

/-! ### The obstruction -/

section Obstruction

/-- **Reznichenko's obstruction** for topological groups. If a continuous `F : G × H → ℝ`
restricts to a half graph `F (a i, b j) = [j < i]` along an uncountable linearly ordered index
set, then the group `G × H` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_prod_of_halfGraph {G H : Type u} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {I : Type*} [LinearOrder I] [Uncountable I]
    {F : G × H → ℝ} (hF : Continuous F) (a : I → G) (b : I → H)
    (hab : ∀ i j, F (a i, b j) = if j < i then 1 else 0) : ¬ IsRFactorizableGroup (G × H) :=
  fun hGH => not_isSepCnwFactorizable_of_halfGraph a b F hab
    (isSepCnwFactorizable_of_isRFactorizableGroup hGH hF)

/-- **Reznichenko's obstruction** for paratopological groups. If a continuous `F : G × H → ℝ`
restricts to a half graph `F (a i, b j) = [j < i]` along an uncountable linearly ordered index
set, then the paratopological group `G × H` is not `ℝ₃`-factorizable. -/
theorem not_isRThreeFactorizableParatop_prod_of_halfGraph {G H : Type} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {I : Type*} [LinearOrder I] [Uncountable I]
    {F : G × H → ℝ} (hF : Continuous F) (a : I → G) (b : I → H)
    (hab : ∀ i j, F (a i, b j) = if j < i then 1 else 0) :
    ¬ IsRThreeFactorizableParatop (G × H) :=
  fun hGH => not_isSepCnwFactorizable_of_halfGraph a b F hab
    (isSepCnwFactorizable_of_isRThreeFactorizableParatop hGH hF)

/-- **Reznichenko's obstruction, retract form** (topological groups). Let `r₁ : G → X` and
`r₂ : H → Y` be continuous surjections (for instance retractions), and let `f : X × Y → ℝ` be
continuous and restrict to a half graph `f (a i, b j) = [j < i]` along an uncountable linearly
ordered index set. Then the group `G × H` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_prod_of_surjective {G H : Type u} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {r₁ : G → X} {r₂ : H → Y} (hr₁ : Continuous r₁) (hr₂ : Continuous r₂)
    (hs₁ : Surjective r₁) (hs₂ : Surjective r₂) {I : Type*} [LinearOrder I] [Uncountable I]
    {f : X × Y → ℝ} (hf : Continuous f) (a : I → X) (b : I → Y)
    (hab : ∀ i j, f (a i, b j) = if j < i then 1 else 0) : ¬ IsRFactorizableGroup (G × H) := by
  refine not_isRFactorizableGroup_prod_of_halfGraph
    (F := fun p => f (r₁ p.1, r₂ p.2)) (hf.comp (hr₁.prodMap hr₂))
    (fun i => surjInv hs₁ (a i)) (fun i => surjInv hs₂ (b i)) fun i j => ?_
  simp only [surjInv_eq hs₁, surjInv_eq hs₂, hab]

/-- **Reznichenko's obstruction, retract form** (paratopological groups). Let `r₁ : G → X` and
`r₂ : H → Y` be continuous surjections (for instance retractions), and let `f : X × Y → ℝ` be
continuous and restrict to a half graph `f (a i, b j) = [j < i]` along an uncountable linearly
ordered index set. Then the paratopological group `G × H` is not `ℝ₃`-factorizable. -/
theorem not_isRThreeFactorizableParatop_prod_of_surjective {G H : Type} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {r₁ : G → X} {r₂ : H → Y} (hr₁ : Continuous r₁) (hr₂ : Continuous r₂)
    (hs₁ : Surjective r₁) (hs₂ : Surjective r₂) {I : Type*} [LinearOrder I] [Uncountable I]
    {f : X × Y → ℝ} (hf : Continuous f) (a : I → X) (b : I → Y)
    (hab : ∀ i j, f (a i, b j) = if j < i then 1 else 0) :
    ¬ IsRThreeFactorizableParatop (G × H) := by
  refine not_isRThreeFactorizableParatop_prod_of_halfGraph
    (F := fun p => f (r₁ p.1, r₂ p.2)) (hf.comp (hr₁.prodMap hr₂))
    (fun i => surjInv hs₁ (a i)) (fun i => surjInv hs₂ (b i)) fun i j => ?_
  simp only [surjInv_eq hs₁, surjInv_eq hs₂, hab]

end Obstruction

end TopologyByExample.FreeBoolean
