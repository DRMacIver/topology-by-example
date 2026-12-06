/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic

/-!
# Halbeisen glossary, Chapter 4: Ramsey's theorem and homogeneous sets

This file gives the glossary of the chapter "Overture: Ramsey's Theorem". It defines the notions
that the chapter's results are stated with: monochromatic and homogeneous sets, almost homogeneous
sets, the colour relation on finite sets, the Wieferich primes, large sets, the colouring `π_𝒜` and
the Ramsey property, the doughnuts and the doughnut property, the almost equality relation on
infinite subsets of `ω`, monochromatic products, and sets of points in convex position in the plane. Notions that Mathlib already has (the interval `[n, m]`, the symmetric
difference) are named here and not redefined.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A colouring `π : [S]^n → r` is a total function `π : Finset α → Fin r`; only its values
  on `[S]^n` matter. Colours are `Fin r`, and a colouring with infinitely many colours uses any type `κ`.
* `[S]^n` is `finSubsets S n` (members are `Finset`s). `[ω]^ω` is `infSubsets (Set.univ)` (members are
  `Set ℕ`; over `ω` these are exactly the infinite subsets of `ω`). A number `N` used as a set, as in
  `[N]^n` or `[ω \ n]^k`, is `Set.Iio N` (inside `finSubsets`) or `Finset.range N`.
* `[n, m]` is `Set.Icc n m` inside `finSubsets` (so `[[n, m]]^k` is `finSubsets (Set.Icc n m) k`), and
  `Finset.Icc n m` where a `Finset` is wanted; `Finset.coe_Icc` relates the two.
* `[H]^n` is *monochromatic* for `π` when `π` is constant on it. A set `H` is *homogeneous* for `π`
  exactly when `[H]^n` is monochromatic, with no size condition: the chapter speaks of homogeneous sets
  that are finite (the finite Ramsey theorem, large homogeneous sets) as well as infinite ones, and where
  the book wants an infinite homogeneous set the statement says so (`H ∈ [S]^ω`, `H.Infinite`). For
  `n = 0`, `[H]^0 = {∅}` and every `H` is homogeneous.
* A set `H` is *almost homogeneous* when it is infinite and `H \ K` is homogeneous for some finite `K`.
* Colourings of products `[M₁]^{n₁} × ⋯ × [M_l]^{n_l}` are total functions on `Fin l → Finset α`.
* `x ∼ y` for `x, y ∈ [ω]^ω` means that the symmetric difference `x △ y` is finite.
* Ramsey's theorem over an arbitrary infinite set `A` is universe-polymorphic; the glossary
  definitions are stated for sets in any type `α : Type u`, except where the book restricts to `ω`.
* "Large" is applied to finite sets; the definition counts elements with `encard`, which agrees with
  the book's wording on finite sets.
* The doughnut `[a, b]^ω` is taken for `a ⊆ b` with `b \ a` infinite. The book does not write `a ⊆ b`
  explicitly, but the notion is void without it; see `IsDoughnutPair`.
* The Euclidean plane is `EuclideanSpace ℝ (Fin 2)`; "the points of `Q` are the vertices of a convex
  polygon" is Mathlib's convex independence of `Q`.
* Filters and the forcing order are not used in this chapter.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-! ### Monochromatic and homogeneous sets -/

/-- Halbeisen 4.D.homogeneous. `[H]^n` is monochromatic for the colouring `π` when all the `n`-element
subsets of `H` receive one colour. For `n = 0` the family `[H]^0 = {∅}` is always monochromatic. new. -/
def IsMonochromatic {α : Type u} {κ : Type*} (π : Finset α → κ) (n : ℕ) (H : Set α) : Prop :=
  ∃ c, ∀ x ∈ finSubsets H n, π x = c

/-- Halbeisen 4.D.homogeneous. A set `H` is homogeneous for `π` when `[H]^n` is monochromatic. The
book introduces the word for infinite sets but also applies it to finite ones (the finite Ramsey
theorem, large homogeneous sets), so no size condition is built in: a statement about an infinite
homogeneous set says that the set is infinite. new. -/
def IsHomogeneous {α : Type u} {κ : Type*} (π : Finset α → κ) (n : ℕ) (H : Set α) : Prop :=
  IsMonochromatic π n H

/-- Halbeisen 4.D.homogeneous (basic API). Homogeneity is monochromaticity of `[H]^n`. new. -/
theorem isHomogeneous_iff_isMonochromatic {α : Type u} {κ : Type*} (π : Finset α → κ) (n : ℕ)
    (H : Set α) : IsHomogeneous π n H ↔ IsMonochromatic π n H :=
  Iff.rfl

/-- Halbeisen 4.D.homogeneous (basic API). Monochromatic means that any two `n`-element subsets of
`H` have the same colour. variant: the pairwise form, for a nonempty colour type. -/
theorem isMonochromatic_iff_pairwise {α : Type u} {κ : Type*} [Nonempty κ] (π : Finset α → κ)
    (n : ℕ) (H : Set α) :
    IsMonochromatic π n H ↔ ∀ x ∈ finSubsets H n, ∀ y ∈ finSubsets H n, π x = π y := by
  constructor
  · rintro ⟨c, hc⟩ x hx y hy
    rw [hc x hx, hc y hy]
  · intro h
    by_cases hne : (finSubsets H n).Nonempty
    · obtain ⟨x, hx⟩ := hne
      exact ⟨π x, fun y hy => h y hy x hx⟩
    · exact ⟨Classical.arbitrary κ, fun y hy => absurd ⟨y, hy⟩ hne⟩

/-- Halbeisen 4.D.almost_homogeneous. An infinite `H ⊆ ω` is almost homogeneous for a colouring `π`
of the `n`-element subsets of `ω` when some finite `K ⊆ ω` makes `H \ K` homogeneous for `π` (the set
`H \ K` is then infinite as well). new. -/
def IsAlmostHomogeneous {κ : Type*} (π : Finset ℕ → κ) (n : ℕ) (H : Set ℕ) : Prop :=
  H.Infinite ∧ ∃ K : Set ℕ, K.Finite ∧ IsHomogeneous π n (H \ K)

/-- Halbeisen 4.D.almost_homogeneous (basic API). Every infinite homogeneous set is almost homogeneous,
with the finite set `K` empty. new. -/
theorem IsHomogeneous.isAlmostHomogeneous {κ : Type*} {π : Finset ℕ → κ} {n : ℕ} {H : Set ℕ}
    (hH : H.Infinite) (h : IsHomogeneous π n H) : IsAlmostHomogeneous π n H :=
  ⟨hH, ∅, Set.finite_empty, by rw [Set.sdiff_empty]; exact h⟩

/-! ### The colour relation on finite sets -/

/-- Halbeisen 4.D.colour_equivalence. The relation `x ∼ y` on finite sets, given by `π x = π y`. The
book states it on `[ω]^n`; here it is a relation on all of `Finset ℕ`, and only its restriction to
`[ω]^n` matters. variant: bridged to Mathlib's kernel setoid `Setoid.ker π` by
`mem_colourRel_iff_setoid_ker`; the book's claim that it is an equivalence relation on `[ω]^n` is
`colourRel_isEquivalenceOn`. -/
def colourRel {κ : Type*} (π : Finset ℕ → κ) : Set (Finset ℕ × Finset ℕ) :=
  {p | π p.1 = π p.2}

/-- Halbeisen 4.D.colour_equivalence (basic API). A pair of finite sets lies in `colourRel π` exactly
when they have the same colour. variant: membership unfolds to equality of colours. -/
theorem mem_colourRel_iff {κ : Type*} (π : Finset ℕ → κ) (x y : Finset ℕ) :
    (x, y) ∈ colourRel π ↔ π x = π y :=
  Iff.rfl

/-- Halbeisen 4.D.colour_equivalence (bridge to Mathlib). The colour relation is Mathlib's kernel
relation `Setoid.ker π`. variant: bridge lemma for `colourRel`. -/
theorem mem_colourRel_iff_setoid_ker {κ : Type*} (π : Finset ℕ → κ) (x y : Finset ℕ) :
    (x, y) ∈ colourRel π ↔ Setoid.ker π x y := by
  rw [mem_colourRel_iff, Setoid.ker_def]

/-- Halbeisen 4.D.colour_equivalence (basic API). The colour relation is an equivalence relation on
`[ω]^n`, as the book asserts when it introduces `∼`. variant: stated with `IsEquivalenceOn`. -/
theorem colourRel_isEquivalenceOn {κ : Type*} (π : Finset ℕ → κ) (n : ℕ) :
    IsEquivalenceOn (finSubsets (univ : Set ℕ) n) (colourRel π) := by
  refine ⟨fun x _ => rfl, fun x _ y _ => ?_, fun x _ y _ z _ hxy hyz => ?_⟩
  · exact eq_comm
  · exact (hxy : π x = π y).trans (hyz : π y = π z)

/-- Halbeisen 4.D.colour_equivalence (basic API). The book's alternative formulation: `[H]^n` is
monochromatic exactly when it lies inside one equivalence class of `∼`. variant: stated with
`colourRel` and an element of `Finset ℕ` as the representative of the class. -/
theorem isMonochromatic_iff_exists_colourRel {κ : Type*} (π : Finset ℕ → κ) (n : ℕ) (H : Set ℕ) :
    IsMonochromatic π n H ↔ ∃ x : Finset ℕ, ∀ y ∈ finSubsets H n, (y, x) ∈ colourRel π := by
  constructor
  · rintro ⟨c, hc⟩
    by_cases hne : (finSubsets H n).Nonempty
    · obtain ⟨x, hx⟩ := hne
      exact ⟨x, fun y hy => (hc y hy).trans (hc x hx).symm⟩
    · exact ⟨∅, fun y hy => absurd ⟨y, hy⟩ hne⟩
  · rintro ⟨x, hx⟩
    exact ⟨π x, fun y hy => hx y hy⟩

/-! ### Wieferich primes -/

/-- Halbeisen 4.D.wieferich_prime. A Wieferich prime is a prime `p` with `p ^ 2 ∣ 2 ^ (p - 1) - 1`.
Natural subtraction is harmless here, since `2 ^ (p - 1) ≥ 1`. new. -/
def IsWieferichPrime (p : ℕ) : Prop :=
  p.Prime ∧ p ^ 2 ∣ 2 ^ (p - 1) - 1

/-! ### Large sets -/

/-- Halbeisen 4.D.large. A non-empty `S ⊆ ω` is large when it has more than `min S` elements. The
definition asks for a least element `m` of `S` with `m < |S|`, counting with `encard`, so an infinite
`S` is large, which matches the wording; the book applies the notion to finite sets. new. -/
def IsLarge (S : Set ℕ) : Prop :=
  ∃ m, IsLeast S m ∧ (m : ℕ∞) < S.encard

/-- Halbeisen 4.D.large (bridge for finite sets). For a finite set `s`, `s` is large exactly when its
least element `m` satisfies `m < s.card`. variant: a finite-set form of `IsLarge`. -/
theorem isLarge_coe_finset_iff (s : Finset ℕ) :
    IsLarge (s : Set ℕ) ↔ ∃ m ∈ s, (∀ x ∈ s, m ≤ x) ∧ m < s.card := by
  unfold IsLarge
  constructor
  · rintro ⟨m, ⟨hm, hlb⟩, hlt⟩
    refine ⟨m, hm, fun x hx => hlb hx, ?_⟩
    rw [Set.encard_coe_eq_coe_finsetCard] at hlt
    exact_mod_cast hlt
  · rintro ⟨m, hm, hlb, hlt⟩
    refine ⟨m, ⟨hm, fun x hx => hlb x hx⟩, ?_⟩
    rw [Set.encard_coe_eq_coe_finsetCard]
    exact_mod_cast hlt

/-! ### The Ramsey property -/

open Classical in
/-- Halbeisen 4.D.ramsey_property. For `𝒜 ⊆ [ω]^ω`, the colouring `π_𝒜 : [ω]^ω → {0, 1}` gives `1` to
the members of `𝒜` and `0` to the others. The values outside `[ω]^ω` are irrelevant. new. -/
noncomputable def ramseyColouring (𝒜 : Set (Set ℕ)) : Set ℕ → Fin 2 :=
  fun x => if x ∈ 𝒜 then 1 else 0

/-- Halbeisen 4.D.ramsey_property (basic API). The colouring `π_𝒜` takes the value `1` exactly on
the members of `𝒜`. new. -/
theorem ramseyColouring_eq_one_iff (𝒜 : Set (Set ℕ)) (x : Set ℕ) :
    ramseyColouring 𝒜 x = 1 ↔ x ∈ 𝒜 := by
  unfold ramseyColouring
  by_cases h : x ∈ 𝒜 <;> simp [h]

/-- Halbeisen 4.D.ramsey_property (basic API). The colouring `π_𝒜` takes the value `0` exactly off
`𝒜`. new. -/
theorem ramseyColouring_eq_zero_iff (𝒜 : Set (Set ℕ)) (x : Set ℕ) :
    ramseyColouring 𝒜 x = 0 ↔ x ∉ 𝒜 := by
  unfold ramseyColouring
  by_cases h : x ∈ 𝒜 <;> simp [h]

/-- Halbeisen 4.D.ramsey_property. A family `𝒜 ⊆ [ω]^ω` has the Ramsey property when some infinite
`x_h ⊆ ω` makes `π_𝒜` constant on `[x_h]^ω`. new. -/
def HasRamseyProperty (𝒜 : Set (Set ℕ)) : Prop :=
  ∃ h ∈ infSubsets (univ : Set ℕ), ∃ c : Fin 2, ∀ x ∈ infSubsets h, ramseyColouring 𝒜 x = c

/-- Halbeisen 4.D.ramsey_property (bridge to the membership form). `𝒜` has the Ramsey property exactly
when some `x_h ∈ [ω]^ω` has `[x_h]^ω ⊆ 𝒜` or `[x_h]^ω ∩ 𝒜 = ∅`. new. -/
theorem hasRamseyProperty_iff (𝒜 : Set (Set ℕ)) :
    HasRamseyProperty 𝒜 ↔
      ∃ h ∈ infSubsets (univ : Set ℕ), (infSubsets h ⊆ 𝒜 ∨ infSubsets h ∩ 𝒜 = ∅) := by
  constructor
  · rintro ⟨h, hh, c, hc⟩
    refine ⟨h, hh, ?_⟩
    by_cases hc1 : c = 1
    · left
      intro x hx
      have := hc x hx
      rw [hc1] at this
      exact (ramseyColouring_eq_one_iff 𝒜 x).1 this
    · right
      have hc0 : c = 0 := by
        revert hc1
        fin_cases c <;> simp
      ext x
      simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro hx hxA
      have := hc x hx
      rw [hc0] at this
      exact (ramseyColouring_eq_zero_iff 𝒜 x).1 this hxA
  · rintro ⟨h, hh, hcase⟩
    rcases hcase with hsub | hdisj
    · exact ⟨h, hh, 1, fun x hx => (ramseyColouring_eq_one_iff 𝒜 x).2 (hsub hx)⟩
    · refine ⟨h, hh, 0, fun x hx => (ramseyColouring_eq_zero_iff 𝒜 x).2 ?_⟩
      intro hxA
      have hmem : x ∈ infSubsets h ∩ 𝒜 := ⟨hx, hxA⟩
      rw [hdisj] at hmem
      exact hmem

/-! ### Doughnuts and the doughnut property -/

/-- Halbeisen 4.D.doughnut. For `a, b ⊆ ω`, the doughnut `[a, b]^ω` is the family of infinite `x ⊆ ω`
with `a ⊆ x ⊆ b`. The book's `x ∈ [ω]^ω` is the membership condition `x ∈ infSubsets univ`. new. -/
def doughnut (a b : Set ℕ) : Set (Set ℕ) :=
  {x | x ∈ infSubsets (univ : Set ℕ) ∧ a ⊆ x ∧ x ⊆ b}

/-- Halbeisen 4.D.doughnut (bridge to the membership form). `x` lies in `[a, b]^ω` exactly when `x` is
infinite and `a ⊆ x ⊆ b`. new. -/
theorem mem_doughnut_iff (a b x : Set ℕ) :
    x ∈ doughnut a b ↔ x.Infinite ∧ a ⊆ x ∧ x ⊆ b := by
  simp only [doughnut, mem_ofPred_eq, mem_infSubsets_nat, subset_univ, true_and]

/-- Halbeisen 4.D.doughnut. A pair `a, b ⊆ ω` is a doughnut pair when `b \ a` is infinite. The book
does not write `a ⊆ b`, but `[a, b]^ω` is empty without it, so the doughnut property would then hold
for every family; `a ⊆ b` is added here as the intended reading. new. -/
def IsDoughnutPair (a b : Set ℕ) : Prop :=
  a ⊆ b ∧ (b \ a).Infinite

/-- Halbeisen 4.D.doughnut_property. A family `𝒜 ⊆ [ω]^ω` has the doughnut property when some doughnut
`[a, b]^ω` lies inside `𝒜` or is disjoint from it. new. -/
def HasDoughnutProperty (𝒜 : Set (Set ℕ)) : Prop :=
  ∃ a b : Set ℕ, IsDoughnutPair a b ∧ (doughnut a b ⊆ 𝒜 ∨ doughnut a b ∩ 𝒜 = ∅)

/-- Halbeisen 4.D.doughnut (basic API). The doughnut with empty lower bound is the family of all
infinite subsets of `b`, i.e. `[b]^ω`. new. -/
theorem doughnut_empty_left (b : Set ℕ) : doughnut ∅ b = infSubsets b := by
  ext x
  rw [mem_doughnut_iff, mem_infSubsets_nat]
  exact ⟨fun ⟨hinf, _, hb⟩ => ⟨hb, hinf⟩, fun ⟨hb, hinf⟩ => ⟨hinf, Set.empty_subset _, hb⟩⟩

/-- Halbeisen 4.D.doughnut_property (basic API). Every family with the Ramsey property has the doughnut
property, using the doughnuts of the form `[∅, b]^ω`, as the book notes when it introduces doughnuts. new. -/
theorem HasRamseyProperty.hasDoughnutProperty {𝒜 : Set (Set ℕ)} (h : HasRamseyProperty 𝒜) :
    HasDoughnutProperty 𝒜 := by
  obtain ⟨b, hb, hcase⟩ := (hasRamseyProperty_iff 𝒜).1 h
  have hbinf : b.Infinite := ((mem_infSubsets_nat univ b).1 hb).2
  refine ⟨∅, b, ⟨Set.empty_subset _, ?_⟩, ?_⟩
  · rw [Set.sdiff_empty]
    exact hbinf
  · rw [doughnut_empty_left]
    exact hcase

/-! ### Symmetric difference and almost equality -/

/-- Halbeisen 4.D.symmetric_difference. The symmetric difference `x △ y` of sets is Mathlib's
`symmDiff x y`. mathlib. -/
theorem symmDiff_eq_diff_union {α : Type u} (x y : Set α) :
    symmDiff x y = (x \ y) ∪ (y \ x) := by
  rw [symmDiff_def]

/-- Halbeisen 4.D.almost_equal. For `x, y ⊆ ω` we write `x ∼ y` when `x △ y` is finite. The book
restricts this to `[ω]^ω`; the predicate is stated on all of `Set ℕ`. variant: bridged to Mathlib's
`x =ᶠ[Filter.cofinite] y` by `almostEqual_iff_eventuallyEq`. -/
def AlmostEqual (x y : Set ℕ) : Prop :=
  (symmDiff x y).Finite

/-- Halbeisen 4.D.almost_equal (bridge to Mathlib). `x ∼ y` holds exactly when `x` and `y` agree
eventually along the cofinite filter. variant: bridge lemma for `AlmostEqual`. -/
theorem almostEqual_iff_eventuallyEq (x y : Set ℕ) :
    AlmostEqual x y ↔ x =ᶠ[Filter.cofinite] y := by
  rw [Filter.eventuallyEqSet_iff, Filter.eventually_cofinite]
  have h : {a : ℕ | ¬(a ∈ x ↔ a ∈ y)} = symmDiff x y := by
    ext a
    simp only [mem_ofPred_eq, symmDiff_eq_diff_union, mem_union, mem_sdiff]
    tauto
  rw [h]
  rfl

/-- Halbeisen 4.D.almost_equal. The relation `∼` on sets, as a set of pairs. new. -/
def almostEqRel : Set (Set ℕ × Set ℕ) :=
  {p | AlmostEqual p.1 p.2}

/-- Halbeisen 4.D.almost_equal (basic API). The relation `∼` is an equivalence relation on `[ω]^ω`,
as the book asserts when it introduces `∼`. new. -/
theorem almostEqRel_isEquivalenceOn :
    IsEquivalenceOn (infSubsets (univ : Set ℕ)) almostEqRel := by
  refine ⟨fun x _ => ?_, fun x _ y _ => ?_, fun x _ y _ z _ hxy hyz => ?_⟩
  · show (symmDiff x x).Finite
    simp
  · show (symmDiff x y).Finite ↔ (symmDiff y x).Finite
    rw [symmDiff_comm]
  · have h1 : (symmDiff x y).Finite := hxy
    have h2 : (symmDiff y z).Finite := hyz
    show (symmDiff x z).Finite
    exact (h1.union h2).subset (symmDiff_triangle x y z)

/-! ### Colourings of products -/

/-- Halbeisen 4.6 (glossary for the product form of the finite Ramsey theorem). For `l` sets
`M₀, …, M_{l-1}` and sizes `n₀, …, n_{l-1}`, the product `[M₀]^{n₀} × ⋯ × [M_{l-1}]^{n_{l-1}}` is
monochromatic for a colouring `π` of `l`-tuples of finite sets when all tuples whose `i`-th entry is an
`nᵢ`-element subset of `Mᵢ` receive one colour. new. -/
def IsMonochromaticProduct {α : Type u} {κ : Type*} {l : ℕ} (π : (Fin l → Finset α) → κ)
    (n : Fin l → ℕ) (M : Fin l → Set α) : Prop :=
  ∃ c, ∀ x : Fin l → Finset α, (∀ i, x i ∈ finSubsets (M i) (n i)) → π x = c

/-! ### Convex polygons in the plane -/

/-- Halbeisen 4.3 (glossary). A set `P` of points of the Euclidean plane has no three collinear
points when no three distinct points of `P` lie on a line. variant: stated with Mathlib's
`Collinear`. -/
def NoThreeCollinear (P : Set (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ a ∈ P, ∀ b ∈ P, ∀ c ∈ P, a ≠ b → a ≠ c → b ≠ c → ¬ Collinear ℝ ({a, b, c} : Set _)

/-- Halbeisen 4.3 (glossary). The points of a finite set `Q` in the plane form the vertices of a convex
polygon when they are in convex position: no point of `Q` lies in the convex hull of the others. This
is the reading of "the vertices of a convex `n`-gon" for an `n`-element `Q`. variant: Mathlib's
`ConvexIndependent` of the inclusion of `Q`, bridged by `isConvexPolygonVertices_iff`. -/
def IsConvexPolygonVertices (Q : Set (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ConvexIndependent ℝ ((↑) : Q → EuclideanSpace ℝ (Fin 2))

/-- Halbeisen 4.3 (bridge). The points of `Q` are in convex position exactly when no point of `Q` lies
in the convex hull of the remaining points. variant: bridge lemma for `IsConvexPolygonVertices`. -/
theorem isConvexPolygonVertices_iff (Q : Set (EuclideanSpace ℝ (Fin 2))) :
    IsConvexPolygonVertices Q ↔ ∀ x ∈ Q, x ∉ convexHull ℝ (Q \ {x}) :=
  convexIndependent_set_iff_notMem_convexHull_sdiff

end Halbeisen
