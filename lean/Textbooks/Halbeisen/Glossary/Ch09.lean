/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen glossary, Chapter 9: Thirteen cardinals and their relations

This file gives the glossary of Chapter 9. It defines the relations on subsets of `ω` and on
functions `ω → ω` from which the cardinal characteristics of the chapter are built: almost inclusion,
eventual domination, splitting, almost disjointness, ultrafilter bases, independence, shattering and
refinement. It then defines the cardinal characteristics themselves, each as the least cardinality of a
family with its property. Notions that Mathlib already has (cardinals, ultrafilters, the cofinite filter)
are used directly; the relations of the chapter have no Mathlib counterpart and are defined here, with
bridge lemmas where Mathlib gives a description.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A subset of `ω` is a `Set ℕ`. `[ω]^ω` is `infSubsets (Set.univ : Set ℕ)` (Basic), whose
  members are the infinite subsets of `ω`. A family `F ⊆ [ω]^ω` is a `Set (Set ℕ)` contained in it.
  A family of functions `ω → ω` is a `Set (ℕ → ℕ)`.
* Each cardinal characteristic has type `Cardinal.{0}` and is defined as `sInf` of the cardinalities of
  the families with its property, so it would be the junk value `0` if no such family existed. Each
  comes with a lemma bounding it by the cardinality of any witness. For `𝔭`, `𝔡`, `𝔟`, `𝔰`, `𝔯`, `𝔲`
  and `𝔭𝔞𝔯` this file also proves that a witness exists (the value is attained) and that the value is
  at most `𝔠`. For `𝔞`, `𝔦`, `𝔥𝔬𝔪` and `𝔥` the existence of a witness is a result of the chapter
  (mad families, maximal independent families, Ramsey's theorem, shattering families), not proved here.
  `𝔠` is `Cardinal.continuum`, `ℵ₁` is `Cardinal.aleph 1`, and `CH` is Basic's `CH`, reused unchanged.
* `x ⊆* y` (almost contained) is `AlmostSubset x y`: `x \ y` is finite. `f <* g`, read "`g` dominates `f`",
  is `EventuallyLT f g`. The set `x` splits `y` is `Splits x y`: both `y ∩ x` and `y \ x` are infinite.
* A mad family is an infinite almost disjoint family that no almost disjoint family properly contains:
  infiniteness is part of the book's definition and is kept. A maximal independent family is an
  independent family that no independent family properly contains (no size clause, as in the book).
* A shattering family `{𝒜_ξ : ξ ∈ κ}` is a set `H : Set (Set (Set ℕ))` of mad families; its cardinality
  is `#H`, the number of distinct members, as in the book's `|ℋ|`.
* The chapter's ultrafilter `U ⊆ [ω]^ω` is `Ultrafilter ℕ`, non-principal in the sense that
  `(U : Filter ℕ) ≤ Filter.cofinite`. Mathlib orders filters so that `F ≤ G` means `F` has more sets, so
  this says that `U` contains every cofinite set. A filter `F ⊆ [ω]^ω` is a `Filter ℕ` with
  `IsFilterInInfSubsets F` (all members infinite). When the book treats a filter or ultrafilter as a
  family of sets (for instance, to ask whether it has the sfip), the family is `F.sets`, respectively
  `(U : Filter ℕ).sets`.
* Colourings of `[ω]^2` are total functions `Finset ℕ → Fin 2`; only their values on two-element sets
  are used. Homogeneity is Ch04's `IsHomogeneous`, which carries no size condition: `[H]^n` is
  monochromatic. Almost homogeneity is Ch04's `IsAlmostHomogeneous`.
* The independence condition is stated for finite subfamilies `I₀, J₀` of `I` given as `Finset`s, with
  `⋂ ∅ = ω`, and `ω \ y` written `yᶜ`.
* A family `{A_ξ : ξ ∈ κ}` indexed by the cardinal `κ` is a function `A : Ordinal → Set (Set ℕ)` with
  the indices `ξ < κ.ord`, because the refinement condition depends on the order of the indices.
* `A' ≼ A`, the refinement relation, is `Refines A' A`: every member of `A'` is almost contained in some
  member of `A`.
* Some relations are defined without the book's standing restriction on their arguments: `AlmostDisjoint`
  for any two sets (the book: members of `[ω]^ω`), `IsPseudoIntersection` for any family (the book: a
  family in `[ω]^ω`), `Shatters` for any family (the book: a mad family), and `Refines` for any two
  families (the book: mad families of cardinality `𝔠`). A statement about the book's objects states the
  restriction as a hypothesis.
* Forcing conventions (Chapter 14 on) are not used in this chapter.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Almost inclusion, eventual domination and splitting -/

/-- Halbeisen 9.D.almost_contained. `x` is almost contained in `y` when `x \ y` is finite, that is, all
but finitely many elements of `x` lie in `y`. variant: Mathlib has no such relation; the bridge to the
cofinite filter is `almostSubset_iff_eventually`. -/
def AlmostSubset (x y : Set ℕ) : Prop :=
  (x \ y).Finite

/-- Halbeisen 9.D.almost_contained (bridge to Mathlib). `x` is almost contained in `y` exactly when
`n ∈ x → n ∈ y` holds for cofinitely many `n`. variant: bridge to `Filter.cofinite`. -/
theorem almostSubset_iff_eventually (x y : Set ℕ) :
    AlmostSubset x y ↔ ∀ᶠ n in Filter.cofinite, n ∈ x → n ∈ y := by
  have h : {n : ℕ | ¬(n ∈ x → n ∈ y)} = x \ y := by
    ext n
    simp
  unfold AlmostSubset
  rw [Filter.eventually_cofinite, h]

/-- Halbeisen 9.D.dominates. `f <* g` ("`g` dominates `f`") means that `f k < g k` for all but finitely
many `k`: for some `n₀` we have `f k < g k` for every `k ≥ n₀`. variant: the eventual strict order of the
book; the bridge is to `Filter.atTop`, `eventuallyLT_iff_eventually`. -/
def EventuallyLT (f g : ℕ → ℕ) : Prop :=
  ∃ n₀ : ℕ, ∀ k : ℕ, n₀ ≤ k → f k < g k

/-- Halbeisen 9.D.dominates (bridge to Mathlib). `f <* g` exactly when `f k < g k` holds eventually along
`Filter.atTop`. variant. -/
theorem eventuallyLT_iff_eventually (f g : ℕ → ℕ) :
    EventuallyLT f g ↔ ∀ᶠ k in Filter.atTop, f k < g k := by
  unfold EventuallyLT
  exact Filter.eventually_atTop.symm

/-- Halbeisen 9.D.splits. The set `x` splits `y` when both `y ∩ x` and `y \ x` are infinite. new. -/
def Splits (x y : Set ℕ) : Prop :=
  (y ∩ x).Infinite ∧ (y \ x).Infinite

/-- Halbeisen 9.D.splits (basic API). A set that splits `y` forces `y` to be infinite, so the book's
phrase "splits an infinite set" needs no separate clause. new. -/
theorem Splits.infinite {x y : Set ℕ} (h : Splits x y) : y.Infinite :=
  Set.Infinite.mono Set.inter_subset_left h.1

/-- Halbeisen 9.D.splits (basic API). Every infinite `y ⊆ ω` is split by one of its own subsets: cut
`y` into two disjoint pieces of the same cardinality. new. -/
theorem exists_subset_splits_of_infinite {y : Set ℕ} (hy : y.Infinite) : ∃ x ⊆ y, Splits x y := by
  obtain ⟨t, u, htu, hd, hc⟩ := hy.exists_union_disjoint_cardinal_eq_of_infinite
  have ht : t ⊆ y := htu ▸ Set.subset_union_left
  have hyt : y \ t = u := by
    rw [← htu, Set.union_sdiff_left]
    exact hd.symm.sdiff_eq_left
  have htinf : t.Infinite := by
    intro htf
    have hufin : u.Finite := by
      rw [← Cardinal.lt_aleph0_iff_set_finite] at htf ⊢
      rwa [← hc]
    exact hy (htu ▸ htf.union hufin)
  refine ⟨t, ht, ?_, ?_⟩
  · rwa [Set.inter_eq_right.mpr ht]
  · rw [hyt]
    intro hufin
    apply htinf
    rw [← Cardinal.lt_aleph0_iff_set_finite] at hufin ⊢
    rwa [hc]

/-! ### Pseudo-intersections and the sfip -/

/-- Halbeisen 9.D.pseudo_intersection. `y` is a pseudo-intersection of `F` when `y` is infinite and
almost contained in every member of `F`. The book speaks of families `F ⊆ [ω]^ω`; that restriction is not
part of the definition. new. -/
def IsPseudoIntersection (F : Set (Set ℕ)) (y : Set ℕ) : Prop :=
  y.Infinite ∧ ∀ x ∈ F, AlmostSubset y x

/-- Halbeisen 9.D.pseudo_intersection. `F` has a pseudo-intersection when some set is one. new. -/
def HasPseudoIntersection (F : Set (Set ℕ)) : Prop :=
  ∃ y : Set ℕ, IsPseudoIntersection F y

/-- Halbeisen 9.D.sfip. `F` has the strong finite intersection property when every finite subfamily has
infinite intersection (the empty subfamily has intersection `ω`). new. -/
def HasSFIP (F : Set (Set ℕ)) : Prop :=
  ∀ G : Finset (Set ℕ), (G : Set (Set ℕ)) ⊆ F → (⋂ x ∈ G, x).Infinite

/-- Halbeisen 9.D.sfip (basic API). A family with the sfip lies in `[ω]^ω`: each member is the
intersection of a one-element subfamily. So the book's standing requirement `F ⊆ [ω]^ω` is implied. new. -/
theorem HasSFIP.subset_infSubsets {F : Set (Set ℕ)} (h : HasSFIP F) :
    F ⊆ infSubsets (Set.univ : Set ℕ) := by
  intro x hx
  rw [mem_infSubsets_nat]
  refine ⟨Set.subset_univ _, ?_⟩
  have hG := h {x} (by simpa using hx)
  simpa using hG

/-- Halbeisen 9.D.sfip (filters in `[ω]^ω`). The book's "filter `F ⊆ [ω]^ω`" is a Mathlib filter on `ℕ`
all of whose members are infinite; its family of members is `F.sets`. new; the bridge to Mathlib is
`isFilterInInfSubsets_iff_neBot_inf_cofinite`. -/
def IsFilterInInfSubsets (F : Filter ℕ) : Prop :=
  ∀ x ∈ F, x.Infinite

/-- Halbeisen 9.D.sfip (bridge to Mathlib). A filter on `ℕ` has only infinite members exactly when it is
compatible with the cofinite filter, that is `F ⊓ cofinite` is a proper filter. -/
theorem isFilterInInfSubsets_iff_neBot_inf_cofinite (F : Filter ℕ) :
    IsFilterInInfSubsets F ↔ (F ⊓ Filter.cofinite).NeBot := by
  rw [Filter.inf_neBot_iff]
  constructor
  · intro h s hs s' hs'
    rw [Filter.mem_cofinite] at hs'
    have hinf : (s ∩ s').Infinite := by
      intro hfin
      apply h s hs
      refine (hfin.union hs').subset ?_
      intro n hn
      by_cases hn' : n ∈ s'
      · exact Or.inl ⟨hn, hn'⟩
      · exact Or.inr hn'
    exact hinf.nonempty
  · intro h x hx hfin
    obtain ⟨n, hn1, hn2⟩ := h hx (Filter.mem_cofinite.2 (by rwa [compl_compl]))
    exact hn2 hn1

/-- Halbeisen 9.D.pseudo_intersection_number. The pseudo-intersection number `𝔭` is the least cardinality
of a family `F ⊆ [ω]^ω` which has the sfip and no pseudo-intersection. new (a `sInf`; its value is
meaningful once such a family exists). -/
noncomputable def pseudoIntersectionNumber : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧ HasSFIP F ∧
    ¬ HasPseudoIntersection F ∧ #F = κ}

/-- Halbeisen 9.D.pseudo_intersection_number (basic API). A family with the sfip, no pseudo-intersection
and inside `[ω]^ω` has cardinality at least `𝔭`. new. -/
theorem pseudoIntersectionNumber_le_of_witness {F : Set (Set ℕ)}
    (hF : F ⊆ infSubsets (Set.univ : Set ℕ)) (hs : HasSFIP F) (hn : ¬ HasPseudoIntersection F) :
    pseudoIntersectionNumber ≤ #F := by
  unfold pseudoIntersectionNumber
  exact csInf_le' ⟨F, hF, hs, hn, rfl⟩

/-! ### Dominating and unbounded families -/

/-- Halbeisen 9.D.dominating_family. A family `D ⊆ ω^ω` is dominating when every `f ∈ ω^ω` is dominated by
some `g ∈ D`. new. -/
def IsDominatingFamily (D : Set (ℕ → ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ g ∈ D, EventuallyLT f g

/-- Halbeisen 9.D.dominating_number. The dominating number `𝔡` is the least cardinality of a dominating
family. new (a `sInf`). -/
noncomputable def dominatingNumber : Cardinal.{0} :=
  sInf {κ | ∃ D : Set (ℕ → ℕ), IsDominatingFamily D ∧ #D = κ}

/-- Halbeisen 9.D.dominating_family (basic API). The whole space `ω^ω` is dominating: `g = f + 1`
dominates `f`. new. -/
theorem isDominatingFamily_univ : IsDominatingFamily (Set.univ : Set (ℕ → ℕ)) := by
  intro f
  refine ⟨fun k => f k + 1, Set.mem_univ _, ?_⟩
  unfold EventuallyLT
  exact ⟨0, fun k _ => Nat.lt_add_one _⟩

/-- Halbeisen 9.D.dominating_number (basic API). Every dominating family has cardinality at least `𝔡`.
new. -/
theorem dominatingNumber_le_of_witness {D : Set (ℕ → ℕ)} (hD : IsDominatingFamily D) :
    dominatingNumber ≤ #D := by
  unfold dominatingNumber
  exact csInf_le' ⟨D, hD, rfl⟩

/-- Halbeisen 9.D.dominating_number (basic API). The value `𝔡` is attained by a dominating family. new. -/
theorem dominatingNumber_exists_witness :
    ∃ D : Set (ℕ → ℕ), IsDominatingFamily D ∧ #D = dominatingNumber := by
  unfold dominatingNumber
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ D : Set (ℕ → ℕ), IsDominatingFamily D ∧ #D = κ} :=
    ⟨#(Set.univ : Set (ℕ → ℕ)), Set.univ, isDominatingFamily_univ, rfl⟩
  exact csInf_mem hne

/-- Halbeisen 9.D.dominating_number (basic API). The cardinality of `ω^ω` is `𝔠`. new. -/
theorem mk_baire_space : #(ℕ → ℕ) = Cardinal.continuum := by
  rw [← Cardinal.power_def, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0]

/-- Halbeisen 9.D.dominating_number (basic API). `𝔡 ≤ 𝔠`, witnessed by `ω^ω` itself. new. -/
theorem dominatingNumber_le_continuum : dominatingNumber ≤ Cardinal.continuum :=
  (dominatingNumber_le_of_witness isDominatingFamily_univ).trans
    (le_of_eq (by rw [Cardinal.mk_univ, mk_baire_space]))

/-- Halbeisen 9.D.unbounded_family. A family `B ⊆ ω^ω` is unbounded when no single `f` dominates all its
members: for every `f` some `g ∈ B` satisfies `¬ (g <* f)`. new. -/
def IsUnboundedFamily (B : Set (ℕ → ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ g ∈ B, ¬ EventuallyLT g f

/-- Halbeisen 9.D.bounding_number. The bounding number `𝔟` is the least cardinality of an unbounded
family. new (a `sInf`). -/
noncomputable def boundingNumber : Cardinal.{0} :=
  sInf {κ | ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ #B = κ}

/-- Halbeisen 9.D.unbounded_family (basic API). The whole space `ω^ω` is unbounded, since no `f` satisfies
`f <* f`. new. -/
theorem isUnboundedFamily_univ : IsUnboundedFamily (Set.univ : Set (ℕ → ℕ)) := by
  intro f
  refine ⟨f, Set.mem_univ _, ?_⟩
  intro h
  unfold EventuallyLT at h
  obtain ⟨n₀, hn⟩ := h
  exact lt_irrefl _ (hn n₀ le_rfl)

/-- Halbeisen 9.D.bounding_number (basic API). Every unbounded family has cardinality at least `𝔟`. new. -/
theorem boundingNumber_le_of_witness {B : Set (ℕ → ℕ)} (hB : IsUnboundedFamily B) :
    boundingNumber ≤ #B := by
  unfold boundingNumber
  exact csInf_le' ⟨B, hB, rfl⟩

/-- Halbeisen 9.D.bounding_number (basic API). The value `𝔟` is attained by an unbounded family. new. -/
theorem boundingNumber_exists_witness :
    ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ #B = boundingNumber := by
  unfold boundingNumber
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ #B = κ} :=
    ⟨#(Set.univ : Set (ℕ → ℕ)), Set.univ, isUnboundedFamily_univ, rfl⟩
  exact csInf_mem hne

/-- Halbeisen 9.D.bounding_number (basic API). `𝔟 ≤ 𝔠`, witnessed by `ω^ω` itself. new. -/
theorem boundingNumber_le_continuum : boundingNumber ≤ Cardinal.continuum :=
  (boundingNumber_le_of_witness isUnboundedFamily_univ).trans
    (le_of_eq (by rw [Cardinal.mk_univ, mk_baire_space]))

/-! ### Splitting and reaping families -/

/-- Halbeisen 9.D.splitting_family. A splitting family is a subfamily `S` of `[ω]^ω` in which each
infinite `y` has a member `x` that splits it. new. -/
def IsSplittingFamily (S : Set (Set ℕ)) : Prop :=
  S ⊆ infSubsets (Set.univ : Set ℕ) ∧ ∀ y ∈ infSubsets (Set.univ : Set ℕ), ∃ x ∈ S, Splits x y

/-- Halbeisen 9.D.splitting_number. The splitting number `𝔰` is the least cardinality of a splitting
family. new (a `sInf`). -/
noncomputable def splittingNumber : Cardinal.{0} :=
  sInf {κ | ∃ S : Set (Set ℕ), IsSplittingFamily S ∧ #S = κ}

/-- Halbeisen 9.D.splitting_number (basic API). Every splitting family has cardinality at least `𝔰`.
new. -/
theorem splittingNumber_le_of_witness {S : Set (Set ℕ)} (hS : IsSplittingFamily S) :
    splittingNumber ≤ #S := by
  unfold splittingNumber
  exact csInf_le' ⟨S, hS, rfl⟩

/-- Halbeisen 9.D.splitting_family (basic API). The whole family `[ω]^ω` is splitting. new. -/
theorem isSplittingFamily_infSubsets : IsSplittingFamily (infSubsets (Set.univ : Set ℕ)) := by
  refine ⟨subset_rfl, fun y hy => ?_⟩
  obtain ⟨x, -, hs⟩ := exists_subset_splits_of_infinite ((mem_infSubsets_nat _ _).1 hy).2
  exact ⟨x, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hs.1.mono Set.inter_subset_right⟩, hs⟩

/-- Halbeisen 9.D.splitting_number (basic API). The value `𝔰` is attained by a splitting family. new. -/
theorem splittingNumber_exists_witness :
    ∃ S : Set (Set ℕ), IsSplittingFamily S ∧ #S = splittingNumber := by
  unfold splittingNumber
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ S : Set (Set ℕ), IsSplittingFamily S ∧ #S = κ} :=
    ⟨_, infSubsets (Set.univ : Set ℕ), isSplittingFamily_infSubsets, rfl⟩
  exact csInf_mem hne

/-- Halbeisen 9.D.reaping_family. A reaping family is a subfamily `R` of `[ω]^ω` that no one infinite set
splits entirely. The book also calls it refining or unsplittable. new. -/
def IsReapingFamily (R : Set (Set ℕ)) : Prop :=
  R ⊆ infSubsets (Set.univ : Set ℕ) ∧ ¬ ∃ x ∈ infSubsets (Set.univ : Set ℕ), ∀ y ∈ R, Splits x y

/-- Halbeisen 9.D.reaping_family (basic API). The whole family `[ω]^ω` is reaping, since no set splits
itself. new. -/
theorem isReapingFamily_infSubsets : IsReapingFamily (infSubsets (Set.univ : Set ℕ)) := by
  refine ⟨subset_rfl, ?_⟩
  rintro ⟨x, hx, h⟩
  have hxx := (h x hx).2
  rw [Set.sdiff_self] at hxx
  exact hxx Set.finite_empty

/-- Halbeisen 9.D.reaping_number. The reaping number `𝔯` is the least cardinality of a reaping family.
new (a `sInf`). -/
noncomputable def reapingNumber : Cardinal.{0} :=
  sInf {κ | ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = κ}

/-- Halbeisen 9.D.reaping_number (basic API). Every reaping family has cardinality at least `𝔯`. new. -/
theorem reapingNumber_le_of_witness {R : Set (Set ℕ)} (hR : IsReapingFamily R) :
    reapingNumber ≤ #R := by
  unfold reapingNumber
  exact csInf_le' ⟨R, hR, rfl⟩

/-- Halbeisen 9.D.reaping_number (basic API). The value `𝔯` is attained by a reaping family. new. -/
theorem reapingNumber_exists_witness :
    ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = reapingNumber := by
  unfold reapingNumber
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = κ} :=
    ⟨_, infSubsets (Set.univ : Set ℕ), isReapingFamily_infSubsets, rfl⟩
  exact csInf_mem hne

/-- Halbeisen 9.D.reaping_number (basic API). The family `[ω]^ω` has cardinality at most `𝔠`. new. -/
theorem mk_infSubsets_le_continuum :
    #(infSubsets (Set.univ : Set ℕ)) ≤ Cardinal.continuum := by
  calc #(infSubsets (Set.univ : Set ℕ))
      ≤ #(Set.univ : Set (Set ℕ)) := Cardinal.mk_le_mk_of_subset (Set.subset_univ _)
    _ = Cardinal.continuum := by rw [Cardinal.mk_univ, Cardinal.mk_set_nat]

/-- Halbeisen 9.D.reaping_number (basic API). `𝔯 ≤ 𝔠`, witnessed by `[ω]^ω`. new. -/
theorem reapingNumber_le_continuum : reapingNumber ≤ Cardinal.continuum :=
  (reapingNumber_le_of_witness isReapingFamily_infSubsets).trans mk_infSubsets_le_continuum

/-- Halbeisen 9.D.splitting_number (basic API). `𝔰 ≤ 𝔠`, witnessed by `[ω]^ω`. new. -/
theorem splittingNumber_le_continuum : splittingNumber ≤ Cardinal.continuum :=
  (splittingNumber_le_of_witness isSplittingFamily_infSubsets).trans mk_infSubsets_le_continuum

/-! ### Almost disjoint and mad families -/

/-- Halbeisen 9.D.almost_disjoint. Two sets are almost disjoint when their intersection is finite. The book
uses the word for members of `[ω]^ω`; the relation is defined for all sets. new. -/
def AlmostDisjoint (x y : Set ℕ) : Prop :=
  (x ∩ y).Finite

/-- Halbeisen 9.D.mad_family. An almost disjoint family is a subfamily `A` of `[ω]^ω` whose distinct members
meet in finite sets. new. -/
def IsAlmostDisjointFamily (A : Set (Set ℕ)) : Prop :=
  A ⊆ infSubsets (Set.univ : Set ℕ) ∧ ∀ x ∈ A, ∀ y ∈ A, x ≠ y → AlmostDisjoint x y

/-- Halbeisen 9.D.mad_family. A mad family is an infinite almost disjoint family that no almost disjoint
family properly extends. new. -/
def IsMADFamily (A : Set (Set ℕ)) : Prop :=
  A.Infinite ∧ IsAlmostDisjointFamily A ∧
    ∀ A' : Set (Set ℕ), IsAlmostDisjointFamily A' → A ⊆ A' → A' = A

/-- Halbeisen 9.D.almost_disjoint_number. The almost disjoint number `𝔞` is the least cardinality of a mad
family. new (a `sInf`). -/
noncomputable def almostDisjointNumber : Cardinal.{0} :=
  sInf {κ | ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = κ}

/-- Halbeisen 9.D.almost_disjoint_number (basic API). Every mad family has cardinality at least `𝔞`. new. -/
theorem almostDisjointNumber_le_of_witness {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    almostDisjointNumber ≤ #A := by
  unfold almostDisjointNumber
  exact csInf_le' ⟨A, hA, rfl⟩

/-! ### Ultrafilter bases -/

/-- Halbeisen 9.D.ultrafilter_base. A family `F ⊆ [ω]^ω` generates the non-principal ultrafilter `U` as a
base when the infinite sets above some member of `F` are exactly the members of `U`.
variant: `U` is Mathlib's `Ultrafilter ℕ`, non-principal in the sense `(U : Filter ℕ) ≤ Filter.cofinite`;
the bridge is `nonprincipal_iff_members_infinite`. -/
def IsBaseForNonprincipalUltrafilter (F : Set (Set ℕ)) (U : Ultrafilter ℕ) : Prop :=
  F ⊆ infSubsets (Set.univ : Set ℕ) ∧ (U : Filter ℕ) ≤ Filter.cofinite ∧
    {y : Set ℕ | y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∃ x ∈ F, x ⊆ y} = {y : Set ℕ | y ∈ U}

/-- Halbeisen 9.D.ultrafilter_base (bridge to Mathlib). An ultrafilter on `ℕ` is non-principal, that is
`(U : Filter ℕ) ≤ Filter.cofinite`, exactly when all its members are infinite. variant: bridge between
the book's non-principal ultrafilter on `[ω]^ω` and Mathlib's `Ultrafilter ℕ`. -/
theorem nonprincipal_iff_members_infinite (U : Ultrafilter ℕ) :
    (U : Filter ℕ) ≤ Filter.cofinite ↔ ∀ s ∈ U, s.Infinite := by
  constructor
  · intro h s hs hfin
    have hc : sᶜ ∈ (U : Filter ℕ) :=
      Filter.le_def.mp h sᶜ (Filter.mem_cofinite.2 (by rwa [compl_compl]))
    have h0 : (∅ : Set ℕ) ∈ (U : Filter ℕ) := by
      have := Filter.inter_mem (show s ∈ (U : Filter ℕ) from hs) hc
      rwa [Set.inter_compl_self] at this
    exact (inferInstance : (U : Filter ℕ).NeBot).ne (Filter.empty_mem_iff_bot.mp h0)
  · intro h
    rw [Filter.le_def]
    intro x hx
    rw [Filter.mem_cofinite] at hx
    by_contra hxU
    have hcU : xᶜ ∈ U := (U.compl_mem_iff_notMem).2 hxU
    exact (h xᶜ hcU) hx

/-- Halbeisen 9.D.ultrafilter_number. The ultrafilter number `𝔲` is the least cardinality of a base for a
non-principal ultrafilter. new (a `sInf`). -/
noncomputable def ultrafilterNumber : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (Set ℕ), ∃ U : Ultrafilter ℕ, IsBaseForNonprincipalUltrafilter F U ∧ #F = κ}

/-- Halbeisen 9.D.ultrafilter_number (basic API). Every base for a non-principal ultrafilter has cardinality
at least `𝔲`. new. -/
theorem ultrafilterNumber_le_of_witness {F : Set (Set ℕ)} {U : Ultrafilter ℕ}
    (hF : IsBaseForNonprincipalUltrafilter F U) : ultrafilterNumber ≤ #F := by
  unfold ultrafilterNumber
  exact csInf_le' ⟨F, U, hF, rfl⟩

/-- Halbeisen 9.D.ultrafilter_base (basic API). A non-principal ultrafilter is a base for itself. new. -/
theorem isBaseForNonprincipalUltrafilter_sets {U : Ultrafilter ℕ}
    (hU : (U : Filter ℕ) ≤ Filter.cofinite) :
    IsBaseForNonprincipalUltrafilter (U : Filter ℕ).sets U := by
  have hinf := (nonprincipal_iff_members_infinite U).1 hU
  refine ⟨fun x hx => (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hinf x hx⟩, hU, ?_⟩
  ext y
  simp only [Set.mem_ofPred_eq, mem_infSubsets_nat]
  constructor
  · rintro ⟨-, x, hx, hxy⟩
    exact Filter.mem_of_superset (f := (U : Filter ℕ)) hx hxy
  · intro hy
    exact ⟨⟨Set.subset_univ _, hinf y hy⟩, y, hy, subset_rfl⟩

/-- Halbeisen 9.D.ultrafilter_number (basic API). The value `𝔲` is attained by a base for a non-principal
ultrafilter (Mathlib's `Filter.hyperfilter` shows that one exists). new. -/
theorem ultrafilterNumber_exists_witness :
    ∃ F : Set (Set ℕ), ∃ U : Ultrafilter ℕ, IsBaseForNonprincipalUltrafilter F U ∧
      #F = ultrafilterNumber := by
  unfold ultrafilterNumber
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ F : Set (Set ℕ), ∃ U : Ultrafilter ℕ,
      IsBaseForNonprincipalUltrafilter F U ∧ #F = κ} :=
    ⟨_, _, _, isBaseForNonprincipalUltrafilter_sets (Filter.hyperfilter_le_cofinite), rfl⟩
  exact csInf_mem hne

/-- Halbeisen 9.D.ultrafilter_number (basic API). `𝔲 ≤ 𝔠`. new. -/
theorem ultrafilterNumber_le_continuum : ultrafilterNumber ≤ Cardinal.continuum :=
  (ultrafilterNumber_le_of_witness
    (isBaseForNonprincipalUltrafilter_sets (Filter.hyperfilter_le_cofinite (α := ℕ)))).trans
    ((Cardinal.mk_set_le _).trans (le_of_eq Cardinal.mk_set_nat))

/-- Halbeisen 9.D.pseudo_intersection_number (basic API). The members of a non-principal ultrafilter form a
family with the sfip. new. -/
theorem hasSFIP_sets_of_nonprincipal {U : Ultrafilter ℕ} (hU : (U : Filter ℕ) ≤ Filter.cofinite) :
    HasSFIP (U : Filter ℕ).sets := by
  intro G hG
  have hmem : (⋂ x ∈ G, x) ∈ (U : Filter ℕ) :=
    (Filter.biInter_finset_mem (s := fun x : Set ℕ => x) G).2 (fun x hx => hG hx)
  exact (nonprincipal_iff_members_infinite U).1 hU _ hmem

/-- Halbeisen 9.D.pseudo_intersection_number (basic API). The members of a non-principal ultrafilter have
no pseudo-intersection: an infinite `y` is cut by one of its subsets `t`, and whichever of `t` and
its complement lies in the ultrafilter fails to almost contain `y`. new. -/
theorem not_hasPseudoIntersection_sets_of_nonprincipal (U : Ultrafilter ℕ) :
    ¬ HasPseudoIntersection (U : Filter ℕ).sets := by
  rintro ⟨y, hy, hsub⟩
  obtain ⟨t, -, hs⟩ := exists_subset_splits_of_infinite hy
  rcases U.mem_or_compl_mem t with ht | ht
  · exact hs.2 (hsub t ht)
  · have h := hsub tᶜ ht
    unfold AlmostSubset at h
    rw [Set.sdiff_compl] at h
    exact hs.1 h

/-- Halbeisen 9.D.pseudo_intersection_number (basic API). The value `𝔭` is attained by a family in
`[ω]^ω` with the sfip and no pseudo-intersection. new. -/
theorem pseudoIntersectionNumber_exists_witness :
    ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧ HasSFIP F ∧ ¬ HasPseudoIntersection F ∧
      #F = pseudoIntersectionNumber := by
  unfold pseudoIntersectionNumber
  have hU := Filter.hyperfilter_le_cofinite (α := ℕ)
  have hs := hasSFIP_sets_of_nonprincipal hU
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧
      HasSFIP F ∧ ¬ HasPseudoIntersection F ∧ #F = κ} :=
    ⟨_, _, hs.subset_infSubsets, hs, not_hasPseudoIntersection_sets_of_nonprincipal _, rfl⟩
  exact csInf_mem hne

/-- Halbeisen 9.D.pseudo_intersection_number (basic API). `𝔭 ≤ 𝔠`. new. -/
theorem pseudoIntersectionNumber_le_continuum : pseudoIntersectionNumber ≤ Cardinal.continuum := by
  have hU := Filter.hyperfilter_le_cofinite (α := ℕ)
  have hs := hasSFIP_sets_of_nonprincipal hU
  exact (pseudoIntersectionNumber_le_of_witness hs.subset_infSubsets hs
    (not_hasPseudoIntersection_sets_of_nonprincipal _)).trans
    ((Cardinal.mk_set_le _).trans (le_of_eq Cardinal.mk_set_nat))

/-! ### Independent families -/

/-- Halbeisen 9.D.independent_family. A family `I ⊆ [ω]^ω` is independent when, for any two disjoint
finite subfamilies `I₀` and `J₀`, the intersection of `I₀` with the complements of the members of `J₀`
is infinite. The empty intersection is `ω`. new. -/
def IsIndependentFamily (I : Set (Set ℕ)) : Prop :=
  I ⊆ infSubsets (Set.univ : Set ℕ) ∧
    ∀ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I → (J₀ : Set (Set ℕ)) ⊆ I → Disjoint I₀ J₀ →
      ((⋂ x ∈ I₀, x) ∩ ⋂ y ∈ J₀, yᶜ).Infinite

/-- Halbeisen 9.D.maximal_independent. A maximal independent family is an independent family that is not
properly contained in another independent family. new. -/
def IsMaximalIndependentFamily (I : Set (Set ℕ)) : Prop :=
  IsIndependentFamily I ∧ ∀ I' : Set (Set ℕ), IsIndependentFamily I' → I ⊆ I' → I' = I

/-- Halbeisen 9.D.independence_number. The independence number `𝔦` is the least cardinality of a maximal
independent family. new (a `sInf`). -/
noncomputable def independenceNumber : Cardinal.{0} :=
  sInf {κ | ∃ I : Set (Set ℕ), IsMaximalIndependentFamily I ∧ #I = κ}

/-- Halbeisen 9.D.independence_number (basic API). Every maximal independent family has cardinality at least
`𝔦`. new. -/
theorem independenceNumber_le_of_witness {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) :
    independenceNumber ≤ #I := by
  unfold independenceNumber
  exact csInf_le' ⟨I, hI, rfl⟩

/-! ### Homogeneity and partitions -/

/-- Halbeisen 9.D.homogeneity_number. The homogeneity number `𝔥𝔬𝔪` is the least cardinality of a family
`F ⊆ [ω]^ω` such that every colouring `π : [ω]^2 → 2` has a member of `F` homogeneous for it. new, built on
Ch04's `IsHomogeneous`. -/
noncomputable def homogeneityNumber : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧
    (∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) ∧ #F = κ}

/-- Halbeisen 9.D.homogeneity_number (basic API). Every family with the homogeneity property has cardinality
at least `𝔥𝔬𝔪`. new. -/
theorem homogeneityNumber_le_of_witness {F : Set (Set ℕ)}
    (hF : F ⊆ infSubsets (Set.univ : Set ℕ)) (hH : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) :
    homogeneityNumber ≤ #F := by
  unfold homogeneityNumber
  exact csInf_le' ⟨F, hF, hH, rfl⟩

/-- Halbeisen 9.D.partition_number. The partition number `𝔭𝔞𝔯` is the least cardinality of a family `𝒫` of
two-colourings of `[ω]^2` such that no infinite `H` is almost homogeneous for all of them. new, built on
Ch04's `IsAlmostHomogeneous`. -/
noncomputable def partitionNumber : Cardinal.{0} :=
  sInf {κ | ∃ P : Set (Finset ℕ → Fin 2), (∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ P,
    ¬ IsAlmostHomogeneous π 2 H) ∧ #P = κ}

/-- Halbeisen 9.D.partition_number (basic API). Every family of colourings with the partition property has
cardinality at least `𝔭𝔞𝔯`. new. -/
theorem partitionNumber_le_of_witness {P : Set (Finset ℕ → Fin 2)}
    (hP : ∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ P, ¬ IsAlmostHomogeneous π 2 H) :
    partitionNumber ≤ #P := by
  unfold partitionNumber
  exact csInf_le' ⟨P, hP, rfl⟩

/-- The colouring of finite sets that gives colour `0` to the sets contained in `t` and colour `1` to
the others (used to bound `𝔭𝔞𝔯`). -/
private noncomputable def splitColouring (t : Set ℕ) : Finset ℕ → Fin 2 := by
  classical
  exact fun s => if (s : Set ℕ) ⊆ t then 0 else 1

/-- If `t` splits `H`, then `H` is not almost homogeneous for the colouring of pairs by "inside `t`". -/
private theorem not_isAlmostHomogeneous_splitColouring {H t : Set ℕ} (h : Splits t H) :
    ¬ IsAlmostHomogeneous (splitColouring t) 2 H := by
  classical
  rintro ⟨-, K, hK, c, hc⟩
  obtain ⟨a, ha, b, hb, hab⟩ := (h.1.sdiff hK).nontrivial
  obtain ⟨d, hd⟩ := (h.2.sdiff hK).nonempty
  have had : a ≠ d := by
    rintro rfl
    exact hd.1.2 ha.1.2
  have h1 : splitColouring t {a, b} = c := by
    refine hc _ ⟨?_, Finset.card_pair hab⟩
    intro n hn
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
      Set.mem_singleton_iff] at hn
    rcases hn with rfl | rfl
    · exact ⟨ha.1.1, ha.2⟩
    · exact ⟨hb.1.1, hb.2⟩
  have h2 : splitColouring t {a, d} = c := by
    refine hc _ ⟨?_, Finset.card_pair had⟩
    intro n hn
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
      Set.mem_singleton_iff] at hn
    rcases hn with rfl | rfl
    · exact ⟨ha.1.1, ha.2⟩
    · exact ⟨hd.1.1, hd.2⟩
  have h0 : splitColouring t {a, b} = 0 := by
    unfold splitColouring
    refine ite_eq_left ?_
    intro n hn
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
      Set.mem_singleton_iff] at hn
    rcases hn with rfl | rfl
    · exact ha.1.2
    · exact hb.1.2
  have h1' : splitColouring t {a, d} = 1 := by
    unfold splitColouring
    refine ite_eq_right ?_
    intro hsub
    exact hd.1.2 (hsub (by simp))
  rw [← h1, h0] at h2
  rw [h2] at h1'
  exact absurd h1' (by decide)

/-- For every infinite `H` some colouring "inside `t`" fails to be almost homogeneous on `H`. -/
private theorem exists_splitColouring_not_isAlmostHomogeneous :
    ∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ Set.range splitColouring,
      ¬ IsAlmostHomogeneous π 2 H := by
  intro H hH
  obtain ⟨t, -, hs⟩ := exists_subset_splits_of_infinite ((mem_infSubsets_nat _ _).1 hH).2
  exact ⟨_, Set.mem_range_self t, not_isAlmostHomogeneous_splitColouring hs⟩

/-- Halbeisen 9.D.partition_number (basic API). The value `𝔭𝔞𝔯` is attained by a family of colourings
with the partition property. new. -/
theorem partitionNumber_exists_witness :
    ∃ P : Set (Finset ℕ → Fin 2), (∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ P,
      ¬ IsAlmostHomogeneous π 2 H) ∧ #P = partitionNumber := by
  unfold partitionNumber
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ P : Set (Finset ℕ → Fin 2),
      (∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ P, ¬ IsAlmostHomogeneous π 2 H) ∧ #P = κ} :=
    ⟨_, _, exists_splitColouring_not_isAlmostHomogeneous, rfl⟩
  exact csInf_mem hne

/-- Halbeisen 9.D.partition_number (basic API). `𝔭𝔞𝔯 ≤ 𝔠`, witnessed by the colourings "inside `t`"
for `t ⊆ ω`. new. -/
theorem partitionNumber_le_continuum : partitionNumber ≤ Cardinal.continuum :=
  (partitionNumber_le_of_witness exists_splitColouring_not_isAlmostHomogeneous).trans
    (Cardinal.mk_range_le.trans (le_of_eq Cardinal.mk_set_nat))

/-! ### Shattering and refining families -/

/-- Halbeisen 9.D.shatters. A family `𝒜` shatters `x` when at least two distinct members of `𝒜` meet `x`
in infinite sets (so `x` is infinite). The book uses the word only for mad families `𝒜`; that hypothesis
is not part of the definition (see the conventions). new. -/
def Shatters (A : Set (Set ℕ)) (x : Set ℕ) : Prop :=
  ∃ a ∈ A, ∃ a' ∈ A, a ≠ a' ∧ (x ∩ a).Infinite ∧ (x ∩ a').Infinite

/-- Halbeisen 9.D.shattering_family. A shattering family is a family `ℋ` of mad families, each of cardinality
`𝔠`, such that every `x ∈ [ω]^ω` is shattered by some member of `ℋ`. new. -/
def IsShatteringFamily (H : Set (Set (Set ℕ))) : Prop :=
  (∀ A ∈ H, IsMADFamily A ∧ #A = Cardinal.continuum) ∧
    ∀ x ∈ infSubsets (Set.univ : Set ℕ), ∃ A ∈ H, Shatters A x

/-- Halbeisen 9.D.shattering_number. The shattering number `𝔥` is the least cardinality of a shattering
family. new (a `sInf`). -/
noncomputable def shatteringNumber : Cardinal.{0} :=
  sInf {κ | ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = κ}

/-- Halbeisen 9.D.shattering_number (basic API). Every shattering family has cardinality at least `𝔥`. new. -/
theorem shatteringNumber_le_of_witness {H : Set (Set (Set ℕ))} (hH : IsShatteringFamily H) :
    shatteringNumber ≤ #H := by
  unfold shatteringNumber
  exact csInf_le' ⟨H, hH, rfl⟩

/-- Halbeisen 9.D.refines. `A'` refines `A`, written `A' ≼ A`, when every member of `A'` is almost contained
in some member of `A`. The book states it for mad families of cardinality `𝔠`; the relation is defined for
all families, and the book's use is with such families. new. -/
def Refines (A' A : Set (Set ℕ)) : Prop :=
  ∀ a' ∈ A', ∃ a ∈ A, AlmostSubset a' a

/-- Halbeisen 9.D.refining_shattering_family. An indexed shattering family `{A_ξ : ξ ∈ κ}` of mad families of
cardinality `𝔠` is refining when `A_{ξ'} ≼ A_ξ` whenever `ξ < ξ'`. Indices range over the ordinals below
`κ.ord`. new. -/
def IsRefiningShatteringFamily (κ : Cardinal.{0}) (A : Ordinal.{0} → Set (Set ℕ)) : Prop :=
  (∀ ξ < κ.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum) ∧
    (∀ x ∈ infSubsets (Set.univ : Set ℕ), ∃ ξ < κ.ord, Shatters (A ξ) x) ∧
    ∀ ξ < κ.ord, ∀ ξ' < κ.ord, ξ < ξ' → Refines (A ξ') (A ξ)

/-- Halbeisen 9.D.refining_shattering_family (basic API). The members `A ξ`, `ξ < κ.ord`, of a refining
shattering family form a shattering family. Its cardinality is at most `κ`; it equals `κ` when the
indexing is injective. new. -/
theorem IsRefiningShatteringFamily.isShatteringFamily {κ : Cardinal.{0}} {A : Ordinal.{0} → Set (Set ℕ)}
    (h : IsRefiningShatteringFamily κ A) : IsShatteringFamily (A '' Set.Iio κ.ord) := by
  refine ⟨?_, fun x hx => ?_⟩
  · rintro B ⟨ξ, hξ, rfl⟩
    exact h.1 ξ hξ
  · obtain ⟨ξ, hξ, hs⟩ := h.2.1 x hx
    exact ⟨A ξ, ⟨ξ, hξ, rfl⟩, hs⟩

/-! ### The Continuum Hypothesis -/

/-- Halbeisen 9.D.continuum_hypothesis. The Continuum Hypothesis is `CH`, Basic's `ℵ₁ = 𝔠`, reused here
without redefinition. The bridge says that it holds exactly when `𝔠` is the least uncountable cardinal.
new (the definition is in Basic). -/
theorem ch_iff_continuum_le_of_aleph0_lt :
    CH ↔ ∀ κ : Cardinal.{0}, Cardinal.aleph0 < κ → Cardinal.continuum ≤ κ := by
  constructor
  · intro h κ hκ
    unfold CH at h
    have h1 : Order.succ Cardinal.aleph0 ≤ κ := Order.succ_le_of_lt hκ
    rw [Cardinal.succ_aleph0] at h1
    rw [← h]
    exact h1
  · intro h
    unfold CH
    exact le_antisymm Cardinal.aleph_one_le_continuum (h _ Cardinal.aleph0_lt_aleph_one)

end Halbeisen
