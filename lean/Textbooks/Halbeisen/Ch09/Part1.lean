/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# `Halbeisen.Ch09.Part1` (part 1 of 2)

This module consolidates 28 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch09.S_omega1_and_c_recalled`: Halbeisen 9.S.omega1_and_c_recalled: the continuum and ω₁ recalled
* `Halbeisen.Ch09.S_almost_contained_examples`: Halbeisen 9.S.almost_contained_examples: two examples of almost containment
* `Halbeisen.Ch09.S_cofinite_pseudo_intersection`: Halbeisen 9.S.cofinite_pseudo_intersection: the whole of ω as a pseudo-intersection of the cofinite sets
* `Halbeisen.Ch09.S_sfip_vs_pseudo_intersection`: Halbeisen 9.S.sfip_vs_pseudo_intersection: the sfip compared with pseudo-intersections
* `Halbeisen.Ch09.S_ch_subsets_of_reals`: Halbeisen 9.S.ch_subsets_of_reals: subsets of the reals under the Continuum Hypothesis
* `Halbeisen.Ch09.S_p_well_defined_leq_c`: Halbeisen 9.S.p_well_defined_leq_c: the pseudo-intersection number is well defined and at most `𝔠`
* `Halbeisen.Ch09.I9_0`: Halbeisen 9.0: the pseudo-intersection number is at least `ω₁`
* `Halbeisen.Ch09.S_dominance_transitive_not_linear`: Halbeisen 9.S.dominance_transitive_not_linear: eventual domination is transitive but not linear
* `Halbeisen.Ch09.S_unbounded_vs_dominating`: Halbeisen 9.S.unbounded_vs_dominating: unbounded and dominating families
* `Halbeisen.Ch09.S_dominating_well_defined`: Halbeisen 9.S.dominating_well_defined: the whole space of functions is dominating and unbounded
* `Halbeisen.Ch09.I9_1`: Halbeisen 9.1: the bounding number is at most the dominating number
* `Halbeisen.Ch09.I9_2`: Halbeisen 9.2: the bounding number is at least `ω₁`
* `Halbeisen.Ch09.S_pointwise_order_variant`: Halbeisen 9.S.pointwise_order_variant: the pointwise variant of dominating and unbounded families
* `Halbeisen.Ch09.S_splitting_sets_infinite`: Halbeisen 9.S.splitting_sets_infinite: a set that splits an infinite set is infinite
* `Halbeisen.Ch09.S_splitting_uncountable`: Halbeisen 9.S.splitting_uncountable: the splitting number is uncountable
* `Halbeisen.Ch09.I9_3`: Halbeisen 9.3: the splitting number is at most the dominating number
* `Halbeisen.Ch09.S_reaping_well_defined`: Halbeisen 9.S.reaping_well_defined: the reaping number is well defined, at most the continuum, and uncountable
* `Halbeisen.Ch09.I9_4`: Halbeisen 9.4: the bounding number is at most the reaping number
* `Halbeisen.Ch09.I9_5`: Halbeisen 9.5: a mad family of size the continuum exists
* `Halbeisen.Ch09.I9_6`: Halbeisen 9.6: the bounding number is at most the almost disjoint number
* `Halbeisen.Ch09.I9_7`: Halbeisen 9.7: the reaping number is at most the ultrafilter number
* `Halbeisen.Ch09.S_independence_nonempty_criterion`: Halbeisen 9.S.independence_nonempty_criterion: independence through non-emptiness
* `Halbeisen.Ch09.I9_8`: Halbeisen 9.8: a maximal independent family of size the continuum
* `Halbeisen.Ch09.I9_9`: Halbeisen 9.9: many non-principal ultrafilters on `ω`
* `Halbeisen.Ch09.I9_10`: Halbeisen 9.10: the maximum of the reaping and dominating numbers is at most the independence number
* `Halbeisen.Ch09.I9_12`: Halbeisen 9.12: the partition number is the minimum of the splitting and bounding numbers
* `Halbeisen.Ch09.S_shattering_families_of_size_c_exist`: Halbeisen 9.S.shattering_families_of_size_c_exist: shattering families of size the continuum
* `Halbeisen.Ch09.I9_13`: Halbeisen 9.13: when a mad family fails to shatter a set

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_omega1_and_c_recalled

/-!
## Halbeisen 9.S.omega1_and_c_recalled: the continuum and ω₁ recalled

This item recalls that four familiar sets have the cardinality of the continuum and that ω₁ can be identified
with a set of order types of well-orderings of the rationals. The book omits the proofs as obvious; each claim
is proved here directly. The continuum is
`Cardinal.continuum`, which is `2 ^ ℵ₀`; ω₁ is `Cardinal.aleph 1`, and its ordinal form is
`(Cardinal.aleph 1).ord`. The four sets are the closed unit interval, the Cantor space `ℕ → Fin 2`, the Baire
space `ℕ → ℕ`, and the irrational numbers in the unit interval. Each claim is stated directly, with no
hypothesis; the results of the book that it refers back to are not used.

The book's order-type claim speaks of well-orderings of the rationals, which read literally is false: a
well-ordering of the whole of the rationals has infinite order type, while `0` lies below ω₁. The lemma the book
refers to embeds each countable ordinal, finite ones included, into the rationals with their usual order, so we
read the claim as: the ordinals below ω₁ are exactly the order types of the subsets of the rationals that the
usual order well-orders.

The background definitions in the opening sentence of the item are not restated here.
-/

namespace Halbeisen

/-- The order type of the carrier of a well-order is the cardinality of that carrier, read as an ordinal's
cardinal. Private helper used by the last result. -/
private theorem mk_toType_eq_card (o : Ordinal.{0}) : Cardinal.mk o.ToType = o.card := by
  conv_rhs => rw [← o.type_toType]
  exact (Ordinal.card_type _).symm

/-- Halbeisen 9.S.omega1_and_c_recalled. The continuum equals `2 ^ ℵ₀`. -/
theorem continuum_eq_two_pow_aleph0 :
    Cardinal.continuum.{0} = (2 : Cardinal.{0}) ^ Cardinal.aleph0.{0} :=
  Cardinal.two_power_aleph0.symm

/-- Halbeisen 9.S.omega1_and_c_recalled. The closed unit interval of the reals has the cardinality of the
continuum. -/
theorem mk_unit_interval_eq_continuum :
    Cardinal.mk ↥(Set.Icc (0 : ℝ) 1) = Cardinal.continuum.{0} :=
  Cardinal.mk_Icc_real zero_lt_one

/-- Halbeisen 9.S.omega1_and_c_recalled. The space of all functions from the naturals to a two-element set has
the cardinality of the continuum. -/
theorem mk_cantor_space_eq_continuum :
    Cardinal.mk (ℕ → Fin 2) = Cardinal.continuum.{0} := by
  rw [← Cardinal.power_def, Cardinal.mk_fin, Cardinal.mk_nat]
  simp [Cardinal.two_power_aleph0]

/-- Halbeisen 9.S.omega1_and_c_recalled. The space of all functions from the naturals to the naturals has the
cardinality of the continuum. -/
theorem mk_baire_space_eq_continuum :
    Cardinal.mk (ℕ → ℕ) = Cardinal.continuum.{0} := by
  rw [← Cardinal.power_def, Cardinal.mk_nat]
  exact Cardinal.aleph0_power_aleph0

/-- Halbeisen 9.S.omega1_and_c_recalled. The irrational numbers in the closed unit interval have the cardinality
of the continuum. -/
theorem mk_irrational_unit_interval_eq_continuum :
    Cardinal.mk ↥(Set.Icc (0 : ℝ) 1 \ Set.range (Rat.cast : ℚ → ℝ)) = Cardinal.continuum.{0} := by
  set S : Set ℝ := Set.Icc (0 : ℝ) 1 with hS
  set R : Set ℝ := Set.range (Rat.cast : ℚ → ℝ) with hR
  have hSc : Cardinal.mk S = Cardinal.continuum.{0} := Cardinal.mk_Icc_real zero_lt_one
  have hC : Cardinal.mk ↥(S ∩ R) ≤ Cardinal.aleph0.{0} :=
    Cardinal.le_aleph0_iff_set_countable.2 ((Set.countable_range _).mono Set.inter_subset_right)
  have hU : Cardinal.mk ↥(S \ R ∪ S ∩ R) ≤ Cardinal.mk ↥(S \ R) + Cardinal.mk ↥(S ∩ R) :=
    Cardinal.mk_union_le _ _
  rw [Set.sdiff_union_inter, hSc] at hU
  have hle : Cardinal.mk ↥(S \ R) ≤ Cardinal.continuum.{0} := by
    rw [← hSc]
    exact Cardinal.mk_le_mk_of_subset Set.sdiff_subset
  refine le_antisymm hle ?_
  by_contra hlt
  have hlt' := not_le.1 hlt
  have hC' : Cardinal.mk ↥(S ∩ R) < Cardinal.continuum.{0} :=
    lt_of_le_of_lt hC Cardinal.aleph0_lt_continuum
  exact absurd (lt_of_le_of_lt hU (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hlt' hC'))
    (lt_irrefl _)

/-- Halbeisen 9.S.omega1_and_c_recalled. The ordinals below ω₁ are exactly the order types of the sets of
rationals that the usual order well-orders. The book's statement says well-orderings of the rationals; we assume
subsets of the rationals in their usual order, as in the lemma it refers to (see the module docstring). -/
theorem omega1_eq_set_of_rat_order_types :
    Set.Iio (Cardinal.aleph.{0} 1).ord =
      {o : Ordinal.{0} | ∃ (Q : Set ℚ) (h : IsWellOrder Q (· < ·)), @Ordinal.type Q (· < ·) h = o} := by
  ext o
  simp only [Set.mem_Iio, Set.mem_ofPred_eq]
  constructor
  · intro ho
    have hcount : Countable o.ToType := by
      rw [← Cardinal.mk_le_aleph0_iff, mk_toType_eq_card]
      exact Cardinal.lt_aleph_one_iff.1 (Cardinal.lt_ord.1 ho)
    obtain ⟨f⟩ := Order.embedding_from_countable_to_dense (α := o.ToType) (β := ℚ)
    let f' : o.ToType ↪o Set.range f :=
      OrderEmbedding.ofStrictMono (fun a => ⟨f a, a, rfl⟩) (fun a b h => Subtype.mk_lt_mk.2 (f.strictMono h))
    have hsurj : Function.Surjective f' := by
      rintro ⟨y, a, ha⟩
      exact ⟨a, Subtype.ext ha⟩
    let e : o.ToType ≃o Set.range f := OrderIso.ofSurjective f' hsurj
    have : IsWellOrder (Set.range f) (· < ·) := e.symm.toRelIsoLT.toRelEmbedding.isWellOrder
    exact ⟨Set.range f, this, (Ordinal.type_eq.2 ⟨e.symm.toRelIsoLT⟩).trans o.type_toType⟩
  · rintro ⟨Q, h, rfl⟩
    have hcard := @Ordinal.card_type Q (· < ·) h
    rw [Cardinal.lt_ord, hcard]
    exact Cardinal.lt_aleph_one_iff.2 Cardinal.mk_le_aleph0

end Halbeisen

end S_omega1_and_c_recalled

section S_almost_contained_examples

/-!
## Halbeisen 9.S.almost_contained_examples: two examples of almost containment

This item gives two illustrative facts about almost containment `x ⊆* y` on subsets of `ω`, both stated for
arbitrary sets of the stated shape rather than for particular ones. First, every finite subset of `ω` is almost
contained in the empty set. Second, `ω` itself is almost contained in every co-finite subset `y` of `ω`, that is,
in every `y` whose complement in `ω` is finite. Both are stated with the glossary's `AlmostSubset` on `Set ℕ`,
with `ω` as `Set.univ`. Neither claim is deferred, and the item adds no hypothesis.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.almost_contained_examples. Every finite set of natural numbers is almost contained in the
empty set, since the difference between it and the empty set is the set itself. -/
theorem finite_almostSubset_empty : ∀ x : Set ℕ, x.Finite → AlmostSubset x ∅ := by
  intro x hx
  unfold AlmostSubset
  rw [sdiff_empty]
  exact hx

/-- Halbeisen 9.S.almost_contained_examples. The whole set of natural numbers is almost contained in every
co-finite set of natural numbers: whenever the complement of `y` is finite, the difference between `univ` and `y`
is finite. -/
theorem univ_almostSubset_of_cofinite : ∀ y : Set ℕ, (univ \ y).Finite → AlmostSubset univ y := by
  intro y hy
  unfold AlmostSubset
  exact hy

end Halbeisen

end S_almost_contained_examples

section S_cofinite_pseudo_intersection

/-!
## Halbeisen 9.S.cofinite_pseudo_intersection: the whole of ω as a pseudo-intersection of the cofinite sets

The example concerns the family of cofinite subsets of ω, that is, the sets `y ⊆ ω` whose complement in
ω is finite. In Lean the family `cofiniteFamily` is a `Set (Set ℕ)` and ω is `Set.univ`. The claims are
three: the family consists of infinite subsets of ω (the book's `[ω]^ω`); the whole of ω is a
pseudo-intersection of the family; and the intersection of all members of the family is empty. The
second claim is stated together with the first, because the glossary's pseudo-intersection does not itself
require the family to lie in `[ω]^ω`, while the book's definition does.

`cofiniteFamily` is a construction used only by this example and is marked `LOCAL DEF`. No claim of the
item is deferred, and no degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 9.S.cofinite_pseudo_intersection. The family of cofinite subsets of ω: the sets `y ⊆ ω`
whose complement `ω \ y` is finite. -/
def cofiniteFamily : Set (Set ℕ) :=
  {y : Set ℕ | (Set.univ \ y).Finite}

/-- Halbeisen 9.S.cofinite_pseudo_intersection. The family of cofinite subsets of ω consists of infinite
subsets of ω, and ω itself is a pseudo-intersection of it: ω is infinite and almost contained in every
cofinite set. -/
theorem univ_isPseudoIntersection_cofiniteFamily :
    cofiniteFamily ⊆ infSubsets (Set.univ : Set ℕ) ∧
      IsPseudoIntersection cofiniteFamily Set.univ := by
  refine ⟨fun x hx => ?_, Set.infinite_univ, fun x hx => hx⟩
  have hcofin : (Set.univ \ x).Finite := hx
  have hinf : x.Infinite := by
    intro hfin
    have h : x ∪ (Set.univ \ x) = Set.univ := Set.union_sdiff_cancel (Set.subset_univ x)
    exact Set.infinite_univ (h ▸ hfin.union hcofin)
  exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ x, hinf⟩

/-- Halbeisen 9.S.cofinite_pseudo_intersection. The intersection of all cofinite subsets of ω is empty:
every natural number is excluded by some cofinite set. -/
theorem sInter_cofiniteFamily : ⋂₀ cofiniteFamily = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  intro n hn
  have hmem : Set.univ \ {n} ∈ cofiniteFamily := by
    show (Set.univ \ (Set.univ \ {n})).Finite
    simp
  exact (Set.mem_sInter.1 hn _ hmem).2 rfl

end Halbeisen

end S_cofinite_pseudo_intersection

section S_sfip_vs_pseudo_intersection

/-!
## Halbeisen 9.S.sfip_vs_pseudo_intersection: the sfip compared with pseudo-intersections

The item compares the strong finite intersection property (`HasSFIP`) with the existence of a
pseudo-intersection (`HasPseudoIntersection`). It makes four claims. A family of infinite sets that has a
pseudo-intersection has the sfip. Every filter on `ω` whose members are all infinite has the sfip, its
family of members being `F.sets`. No ultrafilter on `ω` whose members are all infinite has a
pseudo-intersection. Consequently the converse of the first claim fails: some family has the sfip and no
pseudo-intersection. The book gives these as general claims about arbitrary filters and ultrafilters, and
names no particular object, so each is a universal statement, and the last one is an existential statement
with no witness named.

The glossary's `IsPseudoIntersection` does not require its family to lie in `[ω]^ω`, but the book's
definition does. The first claim therefore keeps the hypothesis `F ⊆ [ω]^ω` (in Lean `infSubsets univ`),
which is the restored condition of the glossary entry. This reading is the book's, and it is flagged. The
claim holds without the restriction as well. A filter `F ⊆ [ω]^ω` is written as `IsFilterInInfSubsets F`,
and an ultrafilter `U ⊆ [ω]^ω` as `IsFilterInInfSubsets (U : Filter ℕ)`. For an ultrafilter this is
equivalent to the chapter's non-principality convention, `(U : Filter ℕ) ≤ Filter.cofinite`.

The item contains no deferred parts, and no degenerate-case hypothesis is added. Each proof follows the
book's short argument: the sfip from finitely many intersections of members of a filter, and the
non-existence of a pseudo-intersection for an ultrafilter from the splitting of an infinite set.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. A family of infinite subsets of `ω` that has a
pseudo-intersection has the strong finite intersection property. -/
theorem hasSFIP_of_hasPseudoIntersection {F : Set (Set ℕ)}
    (hF : F ⊆ infSubsets (Set.univ : Set ℕ)) (h : HasPseudoIntersection F) : HasSFIP F := by
  -- Let `y` be a pseudo-intersection and `G` a finite subfamily of `F`. Each `y \ x` (`x ∈ G`) is finite,
  -- so `y \ ⋂ G` is a finite union of finite sets. If `⋂ G` were finite, `y` would be too. The claim
  -- needs no restriction to `[ω]^ω` (`hF` is not used).
  have _unused := hF
  intro G hG
  obtain ⟨y, hyinf, hyA⟩ := h
  by_contra hfin
  rw [Set.not_infinite] at hfin
  apply hyinf
  refine Set.Finite.subset (hfin.union (Set.Finite.biUnion G.finite_toSet
    (t := fun x => y \ x) (fun x hx => hyA x (hG hx)))) ?_
  intro n hn
  by_cases hm : n ∈ ⋂ x ∈ G, x
  · exact Or.inl hm
  · right
    simp only [Set.mem_iInter₂, not_forall] at hm
    obtain ⟨x, hx, hnx⟩ := hm
    exact Set.mem_biUnion (show x ∈ (G : Set (Set ℕ)) from hx) ⟨hn, hnx⟩

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. Every filter on `ω` all of whose members are infinite
has the strong finite intersection property, its family of members being `F.sets`. -/
theorem hasSFIP_sets_of_filter {F : Filter ℕ} (hF : IsFilterInInfSubsets F) : HasSFIP F.sets := by
  -- The intersection of finitely many members of `F` is a member of `F`, hence infinite.
  intro G hG
  have hmem : (⋂ x ∈ G, x) ∈ F :=
    (Filter.biInter_finset_mem (s := fun x : Set ℕ => x) G).2 (fun x hx => hG hx)
  exact hF _ hmem

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. No ultrafilter on `ω` all of whose members are infinite
has a pseudo-intersection. -/
theorem not_hasPseudoIntersection_sets_of_ultrafilter (U : Ultrafilter ℕ)
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    ¬ HasPseudoIntersection (U : Filter ℕ).sets := by
  -- Suppose `y` is a pseudo-intersection of the members of `U`. Split the infinite set `y` by some `t`
  -- (`t` and `y \ t` infinite). One of `t` and its complement lies in `U`; the one in `U` would make
  -- `y \ t` or `y ∩ t` finite, a contradiction.
  have _unused := hU
  rintro ⟨y, hy, hsub⟩
  obtain ⟨t, -, hs⟩ := exists_subset_splits_of_infinite hy
  rcases U.mem_or_compl_mem t with ht | ht
  · exact hs.2 (hsub t ht)
  · have h := hsub tᶜ ht
    unfold AlmostSubset at h
    rw [Set.sdiff_compl] at h
    exact hs.1 h

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. The converse of the first claim fails: some family of
subsets of `ω` has the strong finite intersection property and no pseudo-intersection. -/
theorem exists_hasSFIP_not_hasPseudoIntersection :
    ∃ F : Set (Set ℕ), HasSFIP F ∧ ¬ HasPseudoIntersection F := by
  -- The hyperfilter is a non-principal ultrafilter, so its members have the sfip and no
  -- pseudo-intersection (the two results above, specialised to it).
  refine ⟨(Filter.hyperfilter ℕ : Filter ℕ).sets,
    hasSFIP_sets_of_nonprincipal (Filter.hyperfilter_le_cofinite (α := ℕ)), ?_⟩
  exact not_hasPseudoIntersection_sets_of_nonprincipal (Filter.hyperfilter ℕ)

end Halbeisen

end S_sfip_vs_pseudo_intersection

section S_ch_subsets_of_reals

/-!
## Halbeisen 9.S.ch_subsets_of_reals: subsets of the reals under the Continuum Hypothesis

The item is a remark in the opening section of Chapter 9, on the cardinals `ω₁` and `𝔠`. It says that the
Continuum Hypothesis is equivalent to the statement that every set of reals is either countable or
equinumerous with the reals. The statement is formalized as one equivalence: `CH` (Basic's `ℵ₁ = 𝔠`) holds
exactly when every subset `A` of `ℝ` satisfies that `A` is countable (`Set.Countable`, that is finite or
countably infinite, as the book uses the word) or `Cardinal.mk A = Cardinal.mk ℝ`. No hypothesis is added and no
degenerate case arises. The statement is about all subsets of `ℝ`, not only Borel sets.

The item has no deferred parts. The book omits the proof as obvious; here the equivalence is proved from
Mathlib's cardinal arithmetic. The forward direction uses that a set of reals is either countable or
strictly above `ℵ₀`, and so at least `ℵ₁`, and that `ℵ₁` is the continuum under CH. The reverse direction
takes a set of reals of size `ℵ₁`, which exists whenever `ℵ₁ ≤ 𝔠`, and shows that it cannot be countable and
cannot have size `𝔠` unless `ℵ₁ = 𝔠`.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.ch_subsets_of_reals. The Continuum Hypothesis holds exactly when every set of reals is
either countable or has the same cardinality as the reals. -/
theorem continuum_hypothesis_iff_subsets_of_reals :
    CH ↔ ∀ A : Set ℝ, A.Countable ∨ Cardinal.mk A = Cardinal.mk ℝ := by
  constructor
  · intro h A
    by_cases hA : A.Countable
    · exact Or.inl hA
    · right
      have hnc : Uncountable A := not_countable_iff.1 (fun c => hA (Set.countable_coe_iff.1 c))
      have hunc : Cardinal.aleph0 < Cardinal.mk A := Cardinal.aleph0_lt_mk_iff.2 hnc
      have hle : Cardinal.aleph 1 ≤ Cardinal.mk A := Cardinal.aleph_one_le_iff.2 hunc
      have hup : Cardinal.mk A ≤ Cardinal.continuum := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_set_le A
      unfold CH at h
      rw [h] at hle
      rw [Cardinal.mk_real]
      exact le_antisymm hup hle
  · intro h
    unfold CH
    refine le_antisymm Cardinal.aleph_one_le_continuum ?_
    by_contra hlt
    rw [not_le] at hlt
    have hwit : Cardinal.aleph 1 ≤ Cardinal.mk (Set.univ : Set ℝ) := by
      rw [Cardinal.mk_univ, Cardinal.mk_real]
      exact Cardinal.aleph_one_le_continuum
    obtain ⟨p, -, hp⟩ := Cardinal.le_mk_iff_exists_subset.1 hwit
    rcases h p with hc | hc
    · have h1 : Cardinal.mk p ≤ Cardinal.aleph0 := Cardinal.le_aleph0_iff_set_countable.2 hc
      rw [hp] at h1
      exact absurd h1 (not_le.2 Cardinal.aleph0_lt_aleph_one)
    · rw [hp, Cardinal.mk_real] at hc
      exact hlt.ne hc

end Halbeisen

end S_ch_subsets_of_reals

section S_p_well_defined_leq_c

/-!
## Halbeisen 9.S.p_well_defined_leq_c: the pseudo-intersection number is well defined and at most `𝔠`

The item justifies, in a single sentence, that the pseudo-intersection number `𝔭` is well defined and
satisfies `𝔭 ≤ 𝔠`. Its justification uses three facts about ultrafilters on `ω` viewed as families of
infinite sets: such a family has the strong finite intersection property, it has no pseudo-intersection,
and it has cardinality `𝔠`. The item is stated as a remark, so each of these facts, the existence of such an
ultrafilter, and the two conclusions are formalized as separate theorems. The first three are claims about
an arbitrary ultrafilter on `ω` whose members are all infinite (the glossary's `IsFilterInInfSubsets`, which
is the book's ultrafilter on `[ω]^ω`); the existence claim is the presupposition that makes `𝔭` well defined.
The conclusions are stated for the glossary's `pseudoIntersectionNumber`, with no hypothesis.

The family of members of such an ultrafilter is `(U : Filter ℕ).sets`, and the restriction of the family
to `[ω]^ω` is stated explicitly, as the glossary's restored condition for the pseudo-intersection notion
requires. The item contains no deferred parts. No degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! Helpers for the cardinality claim. A set `J ⊆ ω` is spread out as the set `pieceSet J` of naturals whose
first pairing coordinate lies in `J`. For an ultrafilter `U`, `sel U A` picks whichever of `A` and its
complement lies in `U`. Different index sets give different pieces, so the choices are pairwise distinct. -/

/-- The naturals whose first unpairing coordinate lies in `J`. -/
private def pieceSet_S_p_well_defined_leq_c (J : Set ℕ) : Set ℕ :=
  {m | (Nat.unpair m).1 ∈ J}

/-- The index set of a subset of `ω`: `0` together with the successors of the elements of `S`. Its
value at `0` is always `0`, which keeps the chosen pieces containing `0`. -/
private def indexSet (S : Set ℕ) : Set ℕ :=
  insert 0 (Nat.succ '' S)

open Classical in
/-- Whichever of `A` and `Aᶜ` belongs to `U`. -/
private noncomputable def sel_S_p_well_defined_leq_c (U : Ultrafilter ℕ) (A : Set ℕ) : Set ℕ :=
  if A ∈ U then A else Aᶜ

private theorem sel_mem (U : Ultrafilter ℕ) (A : Set ℕ) : sel_S_p_well_defined_leq_c U A ∈ U := by
  unfold sel_S_p_well_defined_leq_c
  split_ifs with h
  · exact h
  · exact (U.compl_mem_iff_notMem).2 h

private theorem sel_eq_or (U : Ultrafilter ℕ) (A : Set ℕ) : sel_S_p_well_defined_leq_c U A = A ∨ sel_S_p_well_defined_leq_c U A = Aᶜ := by
  unfold sel_S_p_well_defined_leq_c
  split_ifs with h
  · exact Or.inl rfl
  · exact Or.inr rfl

private theorem zero_mem_pieceSet {J : Set ℕ} : (0 : ℕ) ∈ pieceSet_S_p_well_defined_leq_c J ↔ (0 : ℕ) ∈ J := by
  simp [pieceSet_S_p_well_defined_leq_c, Nat.unpair_zero]

private theorem pieceSet_injective {J K : Set ℕ} (h : pieceSet_S_p_well_defined_leq_c J = pieceSet_S_p_well_defined_leq_c K) : J = K := by
  ext n
  have key : ∀ L : Set ℕ, Nat.pair n 0 ∈ pieceSet_S_p_well_defined_leq_c L ↔ n ∈ L := fun L => by
    simp [pieceSet_S_p_well_defined_leq_c, Nat.unpair_pair]
  rw [← key J, ← key K, h]

private theorem mem_indexSet_succ (S : Set ℕ) (n : ℕ) : n ∈ S ↔ n.succ ∈ indexSet S := by
  simp [indexSet]

private theorem indexSet_injective {S T : Set ℕ} (h : indexSet S = indexSet T) : S = T := by
  ext n
  rw [mem_indexSet_succ S n, mem_indexSet_succ T n, h]

private theorem eq_of_sel_eq {A B Z : Set ℕ} (hA : (0 : ℕ) ∈ A) (hB : (0 : ℕ) ∈ B)
    (h1 : Z = A ∨ Z = Aᶜ) (h2 : Z = B ∨ Z = Bᶜ) : A = B := by
  rcases h1 with rfl | rfl <;> rcases h2 with h2 | h2
  · exact h2
  · exact absurd hA (by rw [h2]; exact fun h => h hB)
  · exact absurd hB (by rw [← h2]; exact fun h => h hA)
  · exact compl_injective h2

/-- Halbeisen 9.S.p_well_defined_leq_c. Ultrafilters on `ω` whose members are all infinite exist. -/
theorem exists_ultrafilter_isFilterInInfSubsets :
    ∃ U : Ultrafilter ℕ, IsFilterInInfSubsets (U : Filter ℕ) := by
  have h := Filter.hyperfilter_le_cofinite (α := ℕ)
  exact ⟨_, (nonprincipal_iff_members_infinite _).1 h⟩

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of an ultrafilter on `ω` whose members are all
infinite is a family of infinite subsets of `ω`. -/
theorem ultrafilter_sets_subset_infSubsets {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    (U : Filter ℕ).sets ⊆ infSubsets (Set.univ : Set ℕ) := by
  intro x hx
  exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hU x hx⟩

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of such an ultrafilter has the strong finite
intersection property. -/
theorem ultrafilter_sets_hasSFIP {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    HasSFIP (U : Filter ℕ).sets :=
  hasSFIP_sets_of_nonprincipal ((nonprincipal_iff_members_infinite U).2 hU)

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of such an ultrafilter has no
pseudo-intersection. -/
theorem ultrafilter_sets_not_hasPseudoIntersection {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    ¬ HasPseudoIntersection (U : Filter ℕ).sets := by
  -- The argument below works for every ultrafilter; the hypothesis is kept as stated in the item.
  have _ := hU
  exact not_hasPseudoIntersection_sets_of_nonprincipal U

/-- Halbeisen 9.S.p_well_defined_leq_c. Every ultrafilter on `ω` whose members are all infinite, viewed as
its family of members, has cardinality `𝔠`. The argument: the members are subsets of `ω`, so there are at
most `𝔠` of them; conversely, distinct index sets `S ⊆ ω` (containing `0`) are sent to distinct members of `U`,
namely whichever of the two sets `{m | first coordinate of m ∈ indexSet S}` and its complement lies in `U`. -/
theorem ultrafilter_sets_card_eq_continuum {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    #((U : Filter ℕ).sets) = Cardinal.continuum := by
  -- The counting argument below works for every ultrafilter; the hypothesis is kept as stated in the item.
  have _ := hU
  apply le_antisymm
  · exact (Cardinal.mk_set_le _).trans (le_of_eq Cardinal.mk_set_nat)
  · -- Map each `S ⊆ ω` to the member of `U` among `pieceSet (indexSet S)` and its complement.
    let ψ : Set ℕ → (U : Filter ℕ).sets := fun S =>
      ⟨sel_S_p_well_defined_leq_c U (pieceSet_S_p_well_defined_leq_c (indexSet S)), sel_mem U _⟩
    have hψ : Function.Injective ψ := by
      intro S T h
      have hv : sel_S_p_well_defined_leq_c U (pieceSet_S_p_well_defined_leq_c (indexSet S)) = sel_S_p_well_defined_leq_c U (pieceSet_S_p_well_defined_leq_c (indexSet T)) :=
        congrArg Subtype.val h
      have hA : (0 : ℕ) ∈ pieceSet_S_p_well_defined_leq_c (indexSet S) :=
        zero_mem_pieceSet.2 (Or.inl rfl)
      have hB : (0 : ℕ) ∈ pieceSet_S_p_well_defined_leq_c (indexSet T) :=
        zero_mem_pieceSet.2 (Or.inl rfl)
      have hAB := eq_of_sel_eq hA hB (sel_eq_or U _) (hv ▸ sel_eq_or U _)
      exact indexSet_injective (pieceSet_injective hAB)
    have hle := Cardinal.mk_le_of_injective hψ
    rw [Cardinal.mk_set_nat] at hle
    exact hle

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number is well defined: some family of
infinite subsets of `ω` has the strong finite intersection property, has no pseudo-intersection, and has
cardinality exactly `𝔭`. -/
theorem pseudoIntersectionNumber_attained :
    ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧ HasSFIP F ∧ ¬ HasPseudoIntersection F ∧
      #F = pseudoIntersectionNumber :=
  pseudoIntersectionNumber_exists_witness

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number is at most the cardinality of the
family of members of any ultrafilter on `ω` whose members are all infinite. This is the argument that
the item gives. -/
theorem pseudoIntersectionNumber_le_of_ultrafilter {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    pseudoIntersectionNumber ≤ #((U : Filter ℕ).sets) :=
  pseudoIntersectionNumber_le_of_witness
    ((ultrafilter_sets_hasSFIP hU).subset_infSubsets) (ultrafilter_sets_hasSFIP hU)
    (ultrafilter_sets_not_hasPseudoIntersection hU)

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number satisfies `𝔭 ≤ 𝔠`. -/
theorem pseudoIntersectionNumber_le_continuum_of_item :
    pseudoIntersectionNumber ≤ Cardinal.continuum :=
  pseudoIntersectionNumber_le_continuum

end Halbeisen

end S_p_well_defined_leq_c

section I9_0

/-!
## Halbeisen 9.0: the pseudo-intersection number is at least `ω₁`

The item states that the first uncountable cardinal `ω₁` is at most the pseudo-intersection number `𝔭`. Here `ω₁`
is `Cardinal.aleph 1` and `𝔭` is the glossary definition `pseudoIntersectionNumber`, the least cardinality of a
family of infinite sets with the strong finite intersection property and no pseudo-intersection. The restriction of
that family to infinite sets is built into the definition, so it needs no separate clause here. Because the glossary
proves that a witnessing family exists, the minimum is not a junk value and the inequality has its intended meaning.
No degenerate-case hypothesis is added and no hypothesis about the continuum is needed.

The item's proof shows that every countable family with the strong finite intersection property has a
pseudo-intersection; that argument belongs to the proof stage and is not stated as a separate claim. The book gives
no other claim in this item, and nothing in it is deferred.
-/

namespace Halbeisen

/-- A countable family with the sfip has a pseudo-intersection. Enumerate the family as `range X`
(the empty family is handled separately, since every infinite set is then a pseudo-intersection).
Let `G m` be the first `m + 1` members of the enumeration; its intersection `T m` is infinite by the
sfip. A strictly increasing sequence `φ` with `φ m ∈ T m` exists, because each `T m` is infinite.
The range of `φ` is infinite, and for each `n` it lies in `X n` except possibly at the finitely many
values `φ m` with `m < n`. -/
private theorem hasPseudoIntersection_of_countable {F : Set (Set ℕ)} (hs : HasSFIP F) (hc : F.Countable) :
    HasPseudoIntersection F := by
  rcases F.eq_empty_or_nonempty with rfl | hne
  · exact ⟨Set.univ, Set.infinite_univ, by simp⟩
  obtain ⟨X, hX⟩ := hc.exists_eq_range hne
  let G : ℕ → Finset (Set ℕ) := fun m => (Finset.range (m + 1)).image X
  have hG : ∀ m, (G m : Set (Set ℕ)) ⊆ F := by
    intro m x hx
    rw [Finset.mem_coe] at hx
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.1 hx
    rw [hX]
    exact ⟨i, rfl⟩
  have hT : ∀ m, (⋂ x ∈ G m, x).Infinite := fun m => hs (G m) (hG m)
  obtain ⟨φ, hφ, hφT⟩ := Filter.extraction_forall_of_frequently
    (P := fun m k => k ∈ ⋂ x ∈ G m, x)
    (fun m => Filter.frequently_atTop.2 fun a => by
      obtain ⟨b, hb, hab⟩ := (hT m).exists_gt a
      exact ⟨b, le_of_lt hab, hb⟩)
  refine ⟨Set.range φ, Set.infinite_range_of_injective hφ.injective, ?_⟩
  intro x hx
  obtain ⟨n, rfl⟩ : x ∈ Set.range X := by rw [← hX]; exact hx
  apply ((Set.finite_Iio n).image φ).subset
  rintro y ⟨⟨m, rfl⟩, hm⟩
  refine ⟨m, ?_, rfl⟩
  rw [Set.mem_Iio]
  by_contra hnm
  have hnm' : n ≤ m := not_lt.1 hnm
  apply hm
  have hmem : X n ∈ G m := by
    refine Finset.mem_image.2 ⟨n, ?_, rfl⟩
    rw [Finset.mem_range]
    omega
  exact Set.mem_iInter₂.1 (hφT m) (X n) (Finset.mem_coe.2 hmem)

/-- Halbeisen 9.0. The cardinal `ω₁` is at most the pseudo-intersection number `𝔭`. -/
theorem aleph_one_le_pseudoIntersectionNumber :
    Cardinal.aleph 1 ≤ pseudoIntersectionNumber := by
  obtain ⟨F, -, hs, hn, hF⟩ := pseudoIntersectionNumber_exists_witness
  rw [← hF]
  by_contra hlt
  rw [not_le, Cardinal.lt_aleph_one_iff] at hlt
  exact hn (hasPseudoIntersection_of_countable hs (Cardinal.mk_le_aleph0_iff.1 hlt))

end Halbeisen

end I9_0

section S_dominance_transitive_not_linear

/-!
## Halbeisen 9.S.dominance_transitive_not_linear: eventual domination is transitive but not linear

This item remarks that eventual domination on functions from `ω` to `ω` is transitive but is not a linear
ordering, and leaves the witnesses to the reader. The Lean states the transitivity as a theorem about
`EventuallyLT`, and states the failure of linearity twice: once as the existence of two distinct functions that are
comparable in neither direction (the content the exercise asks for), and once as the negation of
`IsLinearOrderingOn` on the whole of `ℕ → ℕ`. The glossary's `IsLinearOrderingOn` includes transitivity, so the
second statement fails because of the trichotomy clause, not transitivity. The witnesses are the functions that
are the identity on the even numbers and vanish on the odd ones, and the reverse; the first is never eventually
below the second, nor the second below the first, because each has infinitely many values exceeding the other.
Nothing in this item is deferred.
-/

namespace Halbeisen

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination of functions from `ω` to `ω` is
transitive: if `f` is eventually below `g` and `g` is eventually below `h`, then `f` is eventually below `h`. -/
theorem eventuallyLT_trans (f g h : ℕ → ℕ) (hfg : EventuallyLT f g) (hgh : EventuallyLT g h) :
    EventuallyLT f h := by
  obtain ⟨n₀, hn₀⟩ := hfg
  obtain ⟨n₁, hn₁⟩ := hgh
  refine ⟨max n₀ n₁, fun k hk => ?_⟩
  exact lt_trans (hn₀ k (le_of_max_le_left hk)) (hn₁ k (le_of_max_le_right hk))

/-- The pair witnessing incomparability: `f` is the identity on the even numbers and `0` on the odd ones,
and `g` is the reverse. -/
private def incompF : ℕ → ℕ := fun k => if Even k then k else 0

/-- The second member of the incomparable pair. -/
private def incompG : ℕ → ℕ := fun k => if Even k then 0 else k

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination on functions from `ω` to `ω` is not
total: there are two distinct functions such that neither is eventually below the other. -/
theorem exists_not_eventuallyLT_incomparable :
    ∃ f g : ℕ → ℕ, f ≠ g ∧ ¬ EventuallyLT f g ∧ ¬ EventuallyLT g f := by
  refine ⟨incompF, incompG, ?_, ?_, ?_⟩
  · intro h
    have h1 := congrFun h 1
    simp [incompF, incompG] at h1
  · rintro ⟨n₀, hn₀⟩
    have hk : Even (2 * n₀) := ⟨n₀, by ring⟩
    have := hn₀ (2 * n₀) (by omega)
    simp [incompF, incompG, hk] at this
  · rintro ⟨n₀, hn₀⟩
    have hk : ¬ Even (2 * n₀ + 1) := by
      rw [Nat.not_even_iff_odd]
      exact ⟨n₀, rfl⟩
    have := hn₀ (2 * n₀ + 1) (by omega)
    simp [incompF, incompG, hk] at this

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination on functions from `ω` to `ω` is not a
linear ordering of that set, in the sense of `IsLinearOrderingOn`. -/
theorem not_isLinearOrderingOn_eventuallyLT :
    ¬ IsLinearOrderingOn (Set.univ : Set (ℕ → ℕ)) {p : (ℕ → ℕ) × (ℕ → ℕ) | EventuallyLT p.1 p.2} := by
  intro h
  obtain ⟨htri, -, -, -⟩ := h
  obtain ⟨f, g, hne, hfg, hgf⟩ := exists_not_eventuallyLT_incomparable
  rcases htri f (Set.mem_univ f) g (Set.mem_univ g) with h1 | h1 | h1
  · exact hfg h1
  · exact hne h1
  · exact hgf h1

end Halbeisen

end S_dominance_transitive_not_linear

section S_unbounded_vs_dominating

/-!
## Halbeisen 9.S.unbounded_vs_dominating: unbounded and dominating families

The remark compares the two kinds of family of functions `ω → ω` introduced in the chapter. An unbounded family
need not be dominating, because eventual domination is not a linear ordering; conversely, every dominating family
is unbounded. The first part is stated as an existence claim, since the item gives no particular witness. The
second part holds for an arbitrary family. Both use `IsUnboundedFamily` and `IsDominatingFamily` from the chapter
glossary, which in turn use the eventual strict domination `EventuallyLT`. No degenerate-case hypothesis is added,
and no claim of the item is deferred.
-/

namespace Halbeisen

/-- Halbeisen 9.S.unbounded_vs_dominating. There is a family of functions `ω → ω` that is unbounded but not
dominating. -/
theorem exists_unbounded_family_not_dominating :
    ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ ¬ IsDominatingFamily B := by
  -- The witness is the set of functions that vanish infinitely often. The zero function is not
  -- eventually dominated by any of them, so the family is not dominating. Given `f`, the function that
  -- agrees with `f` on even inputs and vanishes on odd inputs is in the family and is not eventually
  -- below `f`.
  refine ⟨{g | ∀ n : ℕ, ∃ k, n ≤ k ∧ g k = 0}, ?_, ?_⟩
  · intro f
    refine ⟨fun k => if Even k then f k else 0, ?_, ?_⟩
    · intro n
      have hodd : ¬ Even (2 * n + 1) := by
        rw [Nat.even_add_one, not_not]
        exact even_two_mul n
      refine ⟨2 * n + 1, by omega, ?_⟩
      simp [hodd]
    · unfold EventuallyLT
      rintro ⟨n1, h1⟩
      have h2 : Even (2 * n1) := even_two_mul n1
      have h3 := h1 (2 * n1) (by omega)
      simp [h2] at h3
  · intro hD
    obtain ⟨g, hg, hfg⟩ := hD (fun _ => 0)
    have hg' : ∀ n : ℕ, ∃ k, n ≤ k ∧ g k = 0 := hg
    unfold EventuallyLT at hfg
    obtain ⟨n0, h0⟩ := hfg
    obtain ⟨k, hk, hgk⟩ := hg' n0
    have h4 := h0 k hk
    dsimp only at h4
    rw [hgk] at h4
    exact lt_irrefl _ h4

/-- Halbeisen 9.S.unbounded_vs_dominating. Every dominating family of functions `ω → ω` is unbounded. -/
theorem isUnboundedFamily_of_isDominatingFamily {D : Set (ℕ → ℕ)} (hD : IsDominatingFamily D) :
    IsUnboundedFamily D := by
  -- Apply domination to `f`: some `g ∈ D` eventually exceeds `f`. Then `g` is not eventually below `f`,
  -- since both relations at a large enough index would force `f k < g k < f k`.
  intro f
  obtain ⟨g, hg, hfg⟩ := hD f
  refine ⟨g, hg, ?_⟩
  unfold EventuallyLT at hfg ⊢
  rintro ⟨n1, h1⟩
  obtain ⟨n0, h0⟩ := hfg
  have hk := h0 (max n0 n1) (le_max_left _ _)
  have hk' := h1 (max n0 n1) (le_max_right _ _)
  exact lt_asymm hk hk'

end Halbeisen

end S_unbounded_vs_dominating

section S_dominating_well_defined

/-!
## Halbeisen 9.S.dominating_well_defined: the whole space of functions is dominating and unbounded

The remark observes that the space of all functions `ω → ω` is dominating and unbounded. This makes the dominating
number `𝔡` and the bounding number `𝔟` well-defined, and both are at most the continuum `𝔠`. The whole space is
`Set.univ` in `ℕ → ℕ`, and the claims use the chapter glossary notions `IsDominatingFamily`, `IsUnboundedFamily`,
`dominatingNumber`, `boundingNumber` and `Cardinal.continuum`. Well-definedness is read as the existence of a
witnessing family of exactly the defining cardinality, so that the least-cardinality definition is attained. The
book derives unboundedness from dominance by its Fact 9.1; here the unboundedness of the whole space is stated
directly, as the item's conclusion. No degenerate-case hypothesis is added, and no claim of the item is deferred.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.dominating_well_defined. The whole space of functions `ω → ω` is a dominating family. -/
theorem univ_isDominatingFamily : IsDominatingFamily (Set.univ : Set (ℕ → ℕ)) :=
  isDominatingFamily_univ

/-- Halbeisen 9.S.dominating_well_defined. The whole space of functions `ω → ω` is unbounded. -/
theorem univ_isUnboundedFamily : IsUnboundedFamily (Set.univ : Set (ℕ → ℕ)) :=
  isUnboundedFamily_univ

/-- Halbeisen 9.S.dominating_well_defined. The dominating number is well-defined: some dominating family has
cardinality `𝔡`. -/
theorem dominatingNumber_well_defined :
    ∃ D : Set (ℕ → ℕ), IsDominatingFamily D ∧ #D = dominatingNumber :=
  dominatingNumber_exists_witness

/-- Halbeisen 9.S.dominating_well_defined. The bounding number is well-defined: some unbounded family has
cardinality `𝔟`. -/
theorem boundingNumber_well_defined :
    ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ #B = boundingNumber :=
  boundingNumber_exists_witness

/-- Halbeisen 9.S.dominating_well_defined. The dominating number is at most the continuum. -/
theorem dominating_number_le_continuum : dominatingNumber ≤ Cardinal.continuum :=
  dominatingNumber_le_continuum

/-- Halbeisen 9.S.dominating_well_defined. The bounding number is at most the continuum. -/
theorem bounding_number_le_continuum : boundingNumber ≤ Cardinal.continuum :=
  boundingNumber_le_continuum

end Halbeisen

end S_dominating_well_defined

section I9_1

/-!
## Halbeisen 9.1: the bounding number is at most the dominating number

The item states that the bounding number `𝔟` is at most the dominating number `𝔡`. Both are glossary
definitions on the Baire space `ℕ → ℕ`: `boundingNumber` is the least cardinality of an unbounded family and
`dominatingNumber` the least cardinality of a dominating family, where domination is the eventual strict order
`EventuallyLT`. The statement is about these two named cardinals and needs no hypothesis. The proof
shows that every dominating family is unbounded, which gives the inequality: a dominating family is unbounded
because a function that dominates `f` cannot itself be dominated by `f`.

Nothing in this item is deferred, and no degenerate-case hypothesis or reading choice is needed.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Every dominating family is unbounded. Given `f`, a member `g` of the family dominates `f`; the function
`g` cannot in turn be dominated by `f`, since both eventual inequalities would clash at a large enough index. -/
private theorem isUnboundedFamily_of_isDominatingFamily_I9_1 {D : Set (ℕ → ℕ)} (hD : IsDominatingFamily D) :
    IsUnboundedFamily D := by
  intro f
  obtain ⟨g, hgD, hfg⟩ := hD f
  refine ⟨g, hgD, ?_⟩
  intro hgf
  obtain ⟨n, hn⟩ := hfg
  obtain ⟨m, hm⟩ := hgf
  exact lt_asymm (hn (max n m) (le_max_left _ _)) (hm (max n m) (le_max_right _ _))

/-- Halbeisen 9.1. The least cardinality of an unbounded family of functions `ω → ω` is at most the least
cardinality of a dominating family of such functions. -/
theorem boundingNumber_le_dominatingNumber : boundingNumber ≤ dominatingNumber := by
  obtain ⟨D, hD, hcard⟩ := dominatingNumber_exists_witness
  exact (boundingNumber_le_of_witness (isUnboundedFamily_of_isDominatingFamily_I9_1 hD)).trans hcard.le

end Halbeisen

end I9_1

section I9_2

/-!
## Halbeisen 9.2: the bounding number is at least `ω₁`

The item states that the first uncountable cardinal `ω₁` is at most the bounding number `𝔟`. Here `ω₁` is
`Cardinal.aleph 1` and `𝔟` is the glossary definition `boundingNumber`, the least cardinality of an unbounded
family of functions `ω → ω`. The glossary proves that an unbounded family exists (`ω^ω` itself), so the minimum is
not a junk value and the inequality has its intended meaning. No degenerate-case hypothesis is added and no
hypothesis about the continuum is needed.

The proof shows that a countable family of functions is dominated by a single function, which makes the family
bounded; that argument is carried out inside the proof of the main theorem and is not stated as a separate claim. The item has no
other claim, and nothing in it is deferred.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.2. The first uncountable cardinal `ω₁` is at most the bounding number `𝔟`. -/
theorem aleph_one_le_boundingNumber : Cardinal.aleph 1 ≤ boundingNumber := by
  unfold boundingNumber
  refine le_csInf ⟨_, Set.univ, isUnboundedFamily_univ, rfl⟩ ?_
  rintro κ ⟨B, hB, rfl⟩
  rw [Cardinal.aleph_one_le_iff, ← not_le]
  intro hle
  have hc : B.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle
  have hne : B.Nonempty := by
    obtain ⟨g, hg, _⟩ := hB 0
    exact ⟨g, hg⟩
  obtain ⟨g, rfl⟩ := hc.exists_eq_range hne
  -- the dominating candidate: beyond index `k`, bounded by the maximum of the first `k + 1` enumerated functions
  obtain ⟨g', hg', hnot⟩ := hB (fun k => (Finset.range (k + 1)).sup (fun i => g i k) + 1)
  obtain ⟨n, rfl⟩ := Set.mem_range.mp hg'
  exact hnot ⟨n, fun k hk => Nat.lt_succ_of_le
    (Finset.le_sup (f := fun i => g i k) (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)))⟩

end Halbeisen

end I9_2

section S_pointwise_order_variant

/-!
## Halbeisen 9.S.pointwise_order_variant: the pointwise variant of dominating and unbounded families

The remark considers the strict order on functions `ω → ω` that compares values coordinatewise: `f < g` holds
when `f k < g k` for every `k`. Dominating and unbounded families are defined as in the chapter, with this order in
place of eventual domination. Two claims are stated: the least cardinality of a pointwise dominating family is
`𝔡`, and the least cardinality of a pointwise unbounded family is `ℵ₀`, witnessed by the family of constant
functions. The order and both families are defined here as local notions, because the glossary records the
variant only as a statement. The remark's own justifications are not formalized as separate claims; the two
theorems below are the content of the remark. No degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise strict order on `ω → ω`: `f` is below `g` when
`f k < g k` for every `k`. -/
def PointwiseLT (f g : ℕ → ℕ) : Prop :=
  ∀ k : ℕ, f k < g k

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. A family `D ⊆ ω^ω` is pointwise dominating when every `f` lies
pointwise below some member of `D`. -/
def IsPointwiseDominatingFamily (D : Set (ℕ → ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ g ∈ D, PointwiseLT f g

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. A family `B ⊆ ω^ω` is pointwise unbounded when for every `f` some
member `g` of `B` is not pointwise below `f`. -/
def IsPointwiseUnboundedFamily (B : Set (ℕ → ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ g ∈ B, ¬ PointwiseLT g f

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise dominating number is the least cardinality of a
pointwise dominating family. -/
noncomputable def pointwiseDominatingNumber : Cardinal.{0} :=
  sInf {κ | ∃ D : Set (ℕ → ℕ), IsPointwiseDominatingFamily D ∧ #D = κ}

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise bounding number is the least cardinality of a
pointwise unbounded family. -/
noncomputable def pointwiseBoundingNumber : Cardinal.{0} :=
  sInf {κ | ∃ B : Set (ℕ → ℕ), IsPointwiseUnboundedFamily B ∧ #B = κ}

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The family of all constant functions `ω → ω`. -/
def constantFunctions : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ k : ℕ, f k = n}

-- Proof helpers. The pointwise dominating family is built from a dominating family by adding, for
-- each member, all finite prefix modifications; a finite prefix is a list of values.

/-- The function that agrees with `l` on its first `l.length` places and with `g` everywhere after. -/
private def modifyPrefix (g : ℕ → ℕ) (l : List ℕ) : ℕ → ℕ :=
  fun k => if k < l.length then l.getD k 0 else g k

/-- A pointwise dominating family is dominating: a pointwise bound is an eventual bound with `n₀ = 0`. -/
private lemma isDominatingFamily_of_pointwise {D : Set (ℕ → ℕ)} (hD : IsPointwiseDominatingFamily D) :
    IsDominatingFamily D := by
  intro f
  obtain ⟨g, hg, hfg⟩ := hD f
  exact ⟨g, hg, 0, fun k _ => hfg k⟩

/-- The whole space is pointwise dominating: `f + 1` lies pointwise above `f`. -/
private lemma isPointwiseDominatingFamily_univ :
    IsPointwiseDominatingFamily (Set.univ : Set (ℕ → ℕ)) := by
  intro f
  exact ⟨fun k => f k + 1, Set.mem_univ _, fun k => Nat.lt_add_one _⟩

/-- A finite family of functions is never dominating: the pointwise sum of its members is not eventually
dominated by any of them. -/
private lemma not_isDominatingFamily_of_finite {D : Set (ℕ → ℕ)} (hD : D.Finite) :
    ¬ IsDominatingFamily D := by
  intro hdom
  obtain ⟨g, hg, n₀, hn⟩ := hdom (fun k => ∑ h ∈ hD.toFinset, h k)
  have hle : g n₀ ≤ ∑ h ∈ hD.toFinset, h n₀ :=
    Finset.single_le_sum (f := fun h : ℕ → ℕ => h n₀) (fun _ _ => Nat.zero_le _)
      (hD.mem_toFinset.2 hg)
  exact (not_lt.2 hle) (hn n₀ le_rfl)

/-- A dominating family is infinite. -/
private lemma aleph0_le_mk_of_isDominatingFamily {D : Set (ℕ → ℕ)} (hdom : IsDominatingFamily D) :
    ℵ₀ ≤ #D := by
  by_contra hlt
  exact not_isDominatingFamily_of_finite (Cardinal.lt_aleph0_iff_set_finite.1 (not_le.1 hlt)) hdom

/-- A pointwise unbounded family is infinite: the pointwise sum of a finite family is a bound for all its
members, and an upper bound is not pointwise unbounded. -/
private lemma aleph0_le_mk_of_isPointwiseUnboundedFamily {B : Set (ℕ → ℕ)}
    (hB : IsPointwiseUnboundedFamily B) : ℵ₀ ≤ #B := by
  by_contra hlt
  have hfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (not_le.1 hlt)
  obtain ⟨g, hg, hnot⟩ := hB (fun k => ∑ h ∈ hfin.toFinset, h k + 1)
  apply hnot
  intro k
  have hle : g k ≤ ∑ h ∈ hfin.toFinset, h k :=
    Finset.single_le_sum (f := fun h : ℕ → ℕ => h k) (fun _ _ => Nat.zero_le _)
      (hfin.mem_toFinset.2 hg)
  show g k < (∑ h ∈ hfin.toFinset, h k) + 1
  omega

/-- Every function is pointwise below some modification of a member of a dominating family, the
modification being given by a finite prefix. -/
private lemma exists_modifyPrefix_above {D : Set (ℕ → ℕ)} (hdom : IsDominatingFamily D) (f : ℕ → ℕ) :
    ∃ g ∈ D, ∃ l : List ℕ, PointwiseLT f (modifyPrefix g l) := by
  obtain ⟨g, hg, n₀, hn⟩ := hdom f
  have hlen : ((List.range n₀).map (fun i => f i + 1)).length = n₀ := by simp
  refine ⟨g, hg, (List.range n₀).map (fun i => f i + 1), fun k => ?_⟩
  unfold modifyPrefix
  by_cases hk : k < n₀
  · have hk' : k < ((List.range n₀).map (fun i => f i + 1)).length := by rw [hlen]; exact hk
    simp only [hk', ↓reduceIte, List.getD_eq_getElem _ _ hk', List.getElem_map, List.getElem_range]
    exact Nat.lt_add_one _
  · have hk' : ¬ k < ((List.range n₀).map (fun i => f i + 1)).length := by rw [hlen]; exact hk
    simp only [hk', ↓reduceIte]
    exact hn k (by omega)

/-- The pointwise dominating family obtained from a dominating family `D`: all finite prefix modifications
of its members. -/
private lemma isPointwiseDominatingFamily_modifications {D : Set (ℕ → ℕ)} (hdom : IsDominatingFamily D) :
    IsPointwiseDominatingFamily
      (Set.range (fun p : ↥D × List ℕ => modifyPrefix (p.1 : ℕ → ℕ) p.2)) := by
  intro f
  obtain ⟨g, hg, l, hl⟩ := exists_modifyPrefix_above hdom f
  exact ⟨modifyPrefix g l, ⟨(⟨g, hg⟩, l), rfl⟩, hl⟩

/-- The family of modifications has cardinality at most that of the dominating family, since the
parameters form a countable set. -/
private lemma mk_modifications_le {D : Set (ℕ → ℕ)} (hdom : IsDominatingFamily D) :
    #(Set.range (fun p : ↥D × List ℕ => modifyPrefix (p.1 : ℕ → ℕ) p.2)) ≤ #D := by
  refine le_trans Cardinal.mk_range_le ?_
  have hL : #(List ℕ) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have hprod : #(↥D × List ℕ) ≤ #D * ℵ₀ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id]
    exact mul_le_mul' le_rfl hL
  refine le_trans hprod (le_of_eq ?_)
  exact Cardinal.mul_eq_left (aleph0_le_mk_of_isDominatingFamily hdom) (aleph0_le_mk_of_isDominatingFamily hdom)
    Cardinal.aleph0_ne_zero

/-- The constant functions as the range of the constant maps. -/
private lemma constantFunctions_eq_range :
    constantFunctions = Set.range (fun n : ℕ => fun _ : ℕ => n) := by
  ext f
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨n, funext fun k => (hn k).symm⟩
  · rintro ⟨n, rfl⟩
    exact ⟨n, fun _ => rfl⟩

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise dominating number equals the dominating number `𝔡`. -/
theorem pointwiseDominatingNumber_eq_dominatingNumber :
    pointwiseDominatingNumber = dominatingNumber := by
  apply le_antisymm
  · obtain ⟨D, hdom, hcard⟩ := dominatingNumber_exists_witness
    unfold pointwiseDominatingNumber
    have hmem : #(Set.range (fun p : ↥D × List ℕ => modifyPrefix (p.1 : ℕ → ℕ) p.2)) ∈
        {κ | ∃ D' : Set (ℕ → ℕ), IsPointwiseDominatingFamily D' ∧ #D' = κ} :=
      ⟨_, isPointwiseDominatingFamily_modifications hdom, rfl⟩
    exact (csInf_le' hmem).trans ((mk_modifications_le hdom).trans hcard.le)
  · unfold pointwiseDominatingNumber
    apply le_csInf
    · exact ⟨#(Set.univ : Set (ℕ → ℕ)), Set.univ, isPointwiseDominatingFamily_univ, rfl⟩
    · rintro κ ⟨D, hD, rfl⟩
      exact dominatingNumber_le_of_witness (isDominatingFamily_of_pointwise hD)

/-- Halbeisen 9.S.pointwise_order_variant. The family of all constant functions `ω → ω` is pointwise unbounded. -/
theorem constantFunctions_isPointwiseUnboundedFamily :
    IsPointwiseUnboundedFamily constantFunctions := by
  intro f
  refine ⟨fun _ => f 0, ⟨f 0, fun _ => rfl⟩, fun h => ?_⟩
  exact lt_irrefl (f 0) (h 0)

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise bounding number is `ℵ₀`. -/
theorem pointwiseBoundingNumber_eq_aleph0 :
    pointwiseBoundingNumber = Cardinal.aleph0 := by
  apply le_antisymm
  · unfold pointwiseBoundingNumber
    have hmem : #constantFunctions ∈
        {κ | ∃ B : Set (ℕ → ℕ), IsPointwiseUnboundedFamily B ∧ #B = κ} :=
      ⟨constantFunctions, constantFunctions_isPointwiseUnboundedFamily, rfl⟩
    refine (csInf_le' hmem).trans ?_
    rw [constantFunctions_eq_range]
    exact Cardinal.mk_range_le.trans Cardinal.mk_nat.le
  · unfold pointwiseBoundingNumber
    apply le_csInf
    · exact ⟨#constantFunctions, constantFunctions, constantFunctions_isPointwiseUnboundedFamily, rfl⟩
    · rintro κ ⟨B, hB, rfl⟩
      exact aleph0_le_mk_of_isPointwiseUnboundedFamily hB

end Halbeisen

end S_pointwise_order_variant

section S_splitting_sets_infinite

/-!
## Halbeisen 9.S.splitting_sets_infinite: a set that splits an infinite set is infinite

This item is a remark about the splitting relation. Whenever a subset `x` of `ω` splits an infinite set
`y ∈ [ω]^ω`, the set `x` must itself be infinite, since it contains the infinite set `y ∩ x`. The Lean
statement uses the glossary's `Splits` on `Set ℕ` with `ω` as `Set.univ` and `[ω]^ω` as `infSubsets univ`.
Because every `x : Set ℕ` is a subset of `ω`, the book's phrase "`x ⊆ ω`" needs no separate hypothesis. The
hypothesis that `y` is infinite is kept as the book states it, although the splitting relation already forces
it. The item has no deferred parts and adds no hypothesis.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.splitting_sets_infinite. If a set of natural numbers splits an infinite set of natural
numbers, then the splitting set is itself infinite. -/
theorem infinite_of_splits (x : Set ℕ) (y : Set ℕ) (hy : y ∈ infSubsets (Set.univ : Set ℕ))
    (hs : Splits x y) : x.Infinite := by
  exact (fun _ => Set.Infinite.mono Set.inter_subset_right hs.1) hy

end Halbeisen

end S_splitting_sets_infinite

section S_splitting_uncountable

/-!
## Halbeisen 9.S.splitting_uncountable: the splitting number is uncountable

The item states that the first uncountable cardinal `ω₁` is at most the splitting number `𝔰`, which is the
glossary definition `splittingNumber`, the least cardinality of a splitting family of infinite subsets of `ω`.
The book derives this from the chain of inequalities `ω₁ ≤ 𝔭 ≤ 𝔥 ≤ 𝔭𝔞𝔯 ≤ 𝔰` established later in the chapter
(Theorems 9.0, 9.12, 9.15 and 9.18). Those results are not available at this point of the book, so the proof here
is the direct diagonal argument that the item leaves to the reader. No countable family of sets can split every
infinite set: given such a family, a decreasing sequence of infinite sets is built so that each member of the
family fails to split the limit, which is a pseudo-intersection of the sequence. No hypothesis is added and no
hypothesis about the continuum is needed. The statement is about `ℕ` and `Cardinal.{0}`, so the universe is the
one of the glossary.
-/

namespace Halbeisen

/-- Among the two pieces `Z ∩ x` and `Z \ x` of an arbitrary set `Z`, one piece is almost disjoint from `x`
on the appropriate side, and the piece may be chosen infinite whenever `Z` is. -/
private lemma exists_split_piece (Z x : Set ℕ) :
    ∃ W : Set ℕ, W ⊆ Z ∧ (Z.Infinite → W.Infinite) ∧ ((W ∩ x).Finite ∨ (W \ x).Finite) := by
  by_cases h : (Z ∩ x).Infinite
  · refine ⟨Z ∩ x, Set.inter_subset_left, fun _ => h, Or.inr ?_⟩
    rw [Set.sdiff_eq_empty.2 Set.inter_subset_right]
    exact Set.finite_empty
  · refine ⟨Z \ x, Set.sdiff_subset, ?_, Or.inl ?_⟩
    · intro hZ hfin
      have hu := (Set.not_infinite.1 h).union hfin
      rw [Set.inter_union_sdiff] at hu
      exact hZ hu
    · exact Set.finite_empty.subset (fun e he => (he.1.2 he.2).elim)

/-- A set `y` that is not split by `x` when one of its two pieces relative to `x` is finite. -/
private lemma not_splits_of_finite {x y : Set ℕ} (h : (y ∩ x).Finite ∨ (y \ x).Finite) :
    ¬ Splits x y := by
  rintro ⟨h1, h2⟩
  rcases h with h | h
  · exact h1 h
  · exact h2 h

/-- No countable family of sets splits every infinite set. -/
private lemma countable_not_splitting {S : Set (Set ℕ)} (hS : IsSplittingFamily S) (hc : S.Countable) :
    False := by
  obtain ⟨x0, hx0, -⟩ := hS.2 Set.univ ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_univ⟩)
  obtain ⟨f, hf⟩ := hc.exists_eq_range ⟨x0, hx0⟩
  choose W hWsub hWinf hWfin using exists_split_piece
  obtain ⟨Y, hY0, hYs⟩ : ∃ Y : ℕ → Set ℕ, Y 0 = Set.univ ∧ ∀ k, Y (k + 1) = W (Y k) (f k) :=
    ⟨fun n => Nat.rec Set.univ (fun k Yk => W Yk (f k)) n, rfl, fun k => rfl⟩
  have hYinf : ∀ n, (Y n).Infinite := by
    intro n
    induction n with
    | zero => rw [hY0]; exact Set.infinite_univ
    | succ k ih => rw [hYs k]; exact hWinf _ _ ih
  have hYsub : ∀ n, Y (n + 1) ⊆ Y n := fun n => by
    rw [hYs n]
    exact hWsub _ _
  have hanti : Antitone Y := antitone_nat_of_succ_le (fun n => hYsub n)
  choose g hgY hgm using fun (n m : ℕ) => (hYinf n).exists_gt m
  obtain ⟨a, ha0, has⟩ : ∃ a : ℕ → ℕ, a 0 = g 0 0 ∧ ∀ k, a (k + 1) = g (k + 1) (a k) :=
    ⟨fun n => Nat.rec (g 0 0) (fun k ak => g (k + 1) ak) n, rfl, fun k => rfl⟩
  have hamem : ∀ n, a n ∈ Y n := by
    intro n
    cases n with
    | zero => rw [ha0]; exact hgY 0 0
    | succ k => rw [has k]; exact hgY (k + 1) (a k)
  have hamono : StrictMono a :=
    strictMono_nat_of_lt_succ (fun k => by rw [has k]; exact hgm (k + 1) (a k))
  have hyinf : (Set.range a).Infinite := Set.infinite_range_of_injective hamono.injective
  have hcof : ∀ k, (Set.range a \ Y k).Finite := by
    intro k
    refine ((Set.finite_lt_nat k).image a).subset ?_
    rintro e ⟨⟨m, rfl⟩, hnot⟩
    refine ⟨m, ?_, rfl⟩
    show m < k
    by_contra hmk
    exact hnot (hanti (not_lt.1 hmk) (hamem m))
  have hns : ∀ n, ¬ Splits (f n) (Set.range a) := by
    intro n
    apply not_splits_of_finite
    have hfin : (Y (n + 1) ∩ f n).Finite ∨ (Y (n + 1) \ f n).Finite := by
      rw [hYs n]
      exact hWfin _ _
    rcases hfin with h | h
    · left
      refine (h.union (hcof (n + 1))).subset ?_
      intro e he
      by_cases hY : e ∈ Y (n + 1)
      · exact Or.inl ⟨hY, he.2⟩
      · exact Or.inr ⟨he.1, hY⟩
    · right
      refine (h.union (hcof (n + 1))).subset ?_
      intro e he
      by_cases hY : e ∈ Y (n + 1)
      · exact Or.inl ⟨hY, he.2⟩
      · exact Or.inr ⟨he.1, hY⟩
  obtain ⟨x, hx, hs⟩ := hS.2 (Set.range a) ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyinf⟩)
  rw [hf] at hx
  obtain ⟨n, rfl⟩ := hx
  exact hns n hs

/-- Halbeisen 9.S.splitting_uncountable. The first uncountable cardinal is at most the splitting number `𝔰`. -/
theorem aleph_one_le_splittingNumber :
    Cardinal.aleph 1 ≤ splittingNumber := by
  unfold splittingNumber
  refine le_csInf ⟨Cardinal.mk (infSubsets (Set.univ : Set ℕ)), infSubsets (Set.univ : Set ℕ),
    isSplittingFamily_infSubsets, rfl⟩ ?_
  rintro κ ⟨S, hS, rfl⟩
  rw [Cardinal.aleph_one_le_iff]
  by_contra hle
  rw [not_lt] at hle
  have hcount : Countable S := Cardinal.mk_le_aleph0_iff.1 hle
  exact countable_not_splitting hS (Set.to_countable S)

end Halbeisen

end S_splitting_uncountable

section I9_3

/-!
## Halbeisen 9.3: the splitting number is at most the dominating number

The item states that the splitting number `𝔰` is at most the dominating number `𝔡`. Both are glossary definitions
of type `Cardinal.{0}`: `splittingNumber` is the least cardinality of a splitting family of infinite subsets of
the naturals, and `dominatingNumber` is the least cardinality of a dominating family of functions `ℕ → ℕ`. The
statement is therefore about those two named objects, and it needs no hypothesis: the glossary already supplies
the witnesses that make both minima meaningful.

The proof follows the book's construction. From a function `g : ℕ → ℕ` we build a set `σ_g` of naturals as the
union of the blocks `[a (2n), a (2n+1))`, where `a k` is the `k`-th iterate of `g` applied to `0`. A dominating
family `D` is first replaced, function by function, by strictly increasing functions with positive value at `0`
that still dominate; the sets `σ` of these functions form a splitting family of size at most `#D`. For an infinite
set `y`, the increasing enumeration of `y` is eventually dominated by some member of `D`, and then the block
structure makes `σ_g` split `y`: the enumeration sends each block index `k` to a point of `y` lying in the `k`-th
block, so the points of `y` in `σ_g` are those with an even index and the others have an odd index.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### Helper definitions and lemmas -/

/-- Partial sums of `g + 1`, the strictly increasing majorant used to make a dominating function increasing. -/
private def blk_I9_3 (g : ℕ → ℕ) (n : ℕ) : ℕ :=
  ∑ i ∈ Finset.range (n + 1), (g i + 1)

/-- The block set `σ_g`: the union of the intervals `[g^[2n] 0, g^[2n+1] 0)`. -/
private def sigmaSet_I9_3 (g : ℕ → ℕ) : Set ℕ :=
  {m | ∃ n, g^[2 * n] 0 ≤ m ∧ m < g^[2 * n + 1] 0}

private lemma blk_ge (g : ℕ → ℕ) (k : ℕ) : g k < blk_I9_3 g k := by
  unfold blk_I9_3
  have h : g k + 1 ≤ ∑ i ∈ Finset.range (k + 1), (g i + 1) :=
    Finset.single_le_sum (f := fun i => g i + 1) (fun i _ => Nat.zero_le _)
      (Finset.self_mem_range_succ k)
  omega

private lemma blk_pos (g : ℕ → ℕ) : 0 < blk_I9_3 g 0 :=
  lt_of_le_of_lt (Nat.zero_le _) (blk_ge g 0)

private lemma blk_strictMono_I9_3 (g : ℕ → ℕ) : StrictMono (blk_I9_3 g) := by
  apply strictMono_nat_of_lt_succ
  intro n
  have h : blk_I9_3 g (n + 1) = blk_I9_3 g n + (g (n + 1) + 1) :=
    Finset.sum_range_succ (fun i => g i + 1) (n + 1)
  omega

private lemma lt_self_of_strictMono {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) (m : ℕ) :
    m < g m := by
  induction m with
  | zero => exact h0
  | succ m ih => exact lt_of_le_of_lt (Nat.succ_le_of_lt ih) (hg (Nat.lt_succ_self m))

private lemma iter_strictMono {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) :
    StrictMono (fun k => g^[k] 0) := by
  apply strictMono_nat_of_lt_succ
  intro k
  rw [Function.iterate_succ_apply']
  exact lt_self_of_strictMono hg h0 _

private lemma self_le_iter {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) (k : ℕ) :
    k ≤ g^[k] 0 :=
  (iter_strictMono hg h0).id_le k

/-- For `a k ≤ m < a (k+1)`, the point `m` lies in `σ_g` exactly when `k` is even. -/
private lemma mem_sigmaSet_iff {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) {m k : ℕ}
    (hk : g^[k] 0 ≤ m) (hm : m < g^[k + 1] 0) : m ∈ sigmaSet_I9_3 g ↔ Even k := by
  have ha := iter_strictMono hg h0
  simp only [sigmaSet_I9_3, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨n, h1, h2⟩
    have hA : 2 * n = k := by
      rcases lt_trichotomy (2 * n) k with h | h | h
      · have : g^[2 * n + 1] 0 ≤ g^[k] 0 := ha.monotone (by omega)
        omega
      · exact h
      · have : g^[k + 1] 0 ≤ g^[2 * n] 0 := ha.monotone (by omega)
        omega
    exact ⟨n, by omega⟩
  · rintro ⟨r, hr⟩
    refine ⟨r, ?_, ?_⟩
    · have e : 2 * r = k := by omega
      rw [e]
      exact hk
    · have e : 2 * r + 1 = k + 1 := by omega
      rw [e]
      exact hm

private lemma sigmaSet_infinite {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) :
    (sigmaSet_I9_3 g).Infinite := by
  have ha := iter_strictMono hg h0
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => g^[2 * n] 0) ?_ ?_
  · intro i j hij
    have h1 : 2 * i = 2 * j := ha.injective hij
    omega
  · intro n
    exact ⟨n, le_rfl, ha (Nat.lt_succ_self _)⟩

/-- The block set of `f` splits every infinite set `y` admitting a strictly increasing enumeration `f`
of its points that is eventually below `g`. -/
private lemma splits_sigmaSet {g : ℕ → ℕ} (hg : StrictMono g) (h0 : 0 < g 0) {y : Set ℕ}
    {f : ℕ → ℕ} (hf : StrictMono f) (hfy : ∀ k, f k ∈ y) {n0 : ℕ}
    (hdom : ∀ k, n0 ≤ k → f k < g k) : Splits (sigmaSet_I9_3 g) y := by
  have ha := iter_strictMono hg h0
  have key : ∀ k, n0 ≤ k → (f (g^[k] 0) ∈ sigmaSet_I9_3 g ↔ Even k) := by
    intro k hk
    apply mem_sigmaSet_iff hg h0
    · exact (hf.id_le (g^[k] 0))
    · rw [Function.iterate_succ_apply']
      exact hdom _ (le_trans hk (self_le_iter hg h0 k))
  constructor
  · refine Set.infinite_of_injective_forall_mem
      (f := fun j : ℕ => f (g^[2 * (j + n0)] 0)) ?_ ?_
    · intro i j hij
      have h1 : g^[2 * (i + n0)] 0 = g^[2 * (j + n0)] 0 := hf.injective hij
      have h2 : 2 * (i + n0) = 2 * (j + n0) := ha.injective h1
      omega
    · intro j
      refine ⟨hfy _, (key _ ?_).2 ⟨j + n0, by omega⟩⟩
      omega
  · refine Set.infinite_of_injective_forall_mem
      (f := fun j : ℕ => f (g^[2 * (j + n0) + 1] 0)) ?_ ?_
    · intro i j hij
      have h1 : g^[2 * (i + n0) + 1] 0 = g^[2 * (j + n0) + 1] 0 := hf.injective hij
      have h2 : 2 * (i + n0) + 1 = 2 * (j + n0) + 1 := ha.injective h1
      omega
    · intro j
      refine ⟨hfy _, fun hmem => ?_⟩
      have hev := (key _ ?_).1 hmem
      · obtain ⟨r, hr⟩ := hev
        omega
      · omega

/-! ### The theorem -/

/-- Halbeisen 9.3. The splitting number `𝔰` is at most the dominating number `𝔡`. -/
theorem splittingNumber_le_dominatingNumber : splittingNumber ≤ dominatingNumber := by
  obtain ⟨D, hD, hcard⟩ := dominatingNumber_exists_witness
  have hS : IsSplittingFamily ((fun g => sigmaSet_I9_3 (blk_I9_3 g)) '' D) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨g, -, rfl⟩
      exact (mem_infSubsets_nat _ _).2
        ⟨Set.subset_univ _, sigmaSet_infinite (blk_strictMono_I9_3 g) (blk_pos g)⟩
    · intro y hy
      obtain ⟨-, hyinf⟩ := (mem_infSubsets_nat _ _).1 hy
      have hfy : ∀ k, Nat.nth (fun n => n ∈ y) k ∈ y := fun k => Nat.nth_mem_of_infinite hyinf k
      have hf : StrictMono (Nat.nth (fun n => n ∈ y)) := Nat.nth_strictMono hyinf
      obtain ⟨g, hgD, hfg⟩ := hD (Nat.nth (fun n => n ∈ y))
      unfold EventuallyLT at hfg
      obtain ⟨n0, hn0⟩ := hfg
      refine ⟨sigmaSet_I9_3 (blk_I9_3 g), ⟨g, hgD, rfl⟩, ?_⟩
      exact splits_sigmaSet (blk_strictMono_I9_3 g) (blk_pos g) hf hfy
        (fun k hk => (hn0 k hk).trans (blk_ge g k))
  calc splittingNumber ≤ #((fun g => sigmaSet_I9_3 (blk_I9_3 g)) '' D) := splittingNumber_le_of_witness hS
    _ ≤ #D := Cardinal.mk_image_le
    _ = dominatingNumber := hcard

end Halbeisen

end I9_3

section S_reaping_well_defined

/-!
## Halbeisen 9.S.reaping_well_defined: the reaping number is well defined, at most the continuum, and uncountable

The item makes three claims about the reaping number `𝔯` of the glossary. First, the whole family of infinite
subsets of `ω` is reaping, so the least cardinality defining `𝔯` is taken over a nonempty set and `𝔯` is well
defined; the value is attained by a reaping family. Second, `𝔯 ≤ 𝔠`, witnessed by that family. Third, every
reaping family is uncountable. The book derives this from its Theorem 9.2 and Theorem 9.4; here it is proved
directly. A countable family is enumerated, and an infinite set is built by a diagonal recursion that splits every
member of the enumeration, so the family cannot be reaping.

The reaping property and the reaping number are the glossary's `IsReapingFamily` and `reapingNumber`. Uncountable
means not countable, in the book's sense of finite or countably infinite. No degenerate-case hypothesis is added,
and the item has no deferred parts.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Auxiliary constructions -/

/-- A strictly increasing sequence of points. Step `k + 1` picks a point of the infinite set
`F (Nat.unpair k).1` lying above the previous point. -/
private noncomputable def diagPoint (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) : ℕ → ℕ
  | 0 => 0
  | k + 1 => Classical.choose ((hF (Nat.unpair k).1).exists_gt (diagPoint F hF k))

private theorem diagPoint_spec (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) (k : ℕ) :
    diagPoint F hF (k + 1) ∈ F (Nat.unpair k).1 ∧ diagPoint F hF k < diagPoint F hF (k + 1) :=
  Classical.choose_spec ((hF (Nat.unpair k).1).exists_gt (diagPoint F hF k))

private theorem diagPoint_strictMono (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) :
    StrictMono (diagPoint F hF) :=
  strictMono_nat_of_lt_succ fun k => (diagPoint_spec F hF k).2

/-- The points selected at the stages `k` whose second coordinate is odd. -/
private def diagSet_S_reaping_well_defined (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) : Set ℕ :=
  {r | ∃ k, (Nat.unpair k).2 % 2 = 1 ∧ diagPoint F hF (k + 1) = r}

private theorem mem_diagSet_iff (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) (k : ℕ) :
    diagPoint F hF (k + 1) ∈ diagSet_S_reaping_well_defined F hF ↔ (Nat.unpair k).2 % 2 = 1 := by
  constructor
  · rintro ⟨k', hk', heq⟩
    have h1 : k' + 1 = k + 1 := (diagPoint_strictMono F hF).injective heq
    have h2 : k' = k := by omega
    rwa [h2] at hk'
  · intro h
    exact ⟨k, h, rfl⟩

private theorem exists_stage (j b a : ℕ) (hb : b < 2) :
    ∃ k, a < k ∧ (Nat.unpair k).1 = j ∧ (Nat.unpair k).2 % 2 = b := by
  refine ⟨Nat.pair j (2 * (a + 1) + b), ?_, ?_⟩
  · have := Nat.right_le_pair j (2 * (a + 1) + b)
    omega
  · rw [Nat.unpair_pair]
    exact ⟨rfl, by omega⟩

private theorem splits_diagSet (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) (j : ℕ) :
    Splits (diagSet_S_reaping_well_defined F hF) (F j) := by
  refine ⟨?_, ?_⟩
  · apply Set.infinite_of_forall_exists_gt
    intro a
    obtain ⟨k, hak, hj, hb⟩ := exists_stage j 1 a (by norm_num)
    have hmem : diagPoint F hF (k + 1) ∈ F j := by
      have := (diagPoint_spec F hF k).1
      rw [hj] at this
      exact this
    refine ⟨diagPoint F hF (k + 1), ⟨hmem, (mem_diagSet_iff F hF k).2 hb⟩, ?_⟩
    exact lt_of_lt_of_le (by omega : a < k + 1) ((diagPoint_strictMono F hF).id_le (k + 1))
  · apply Set.infinite_of_forall_exists_gt
    intro a
    obtain ⟨k, hak, hj, hb⟩ := exists_stage j 0 a (by norm_num)
    have hmem : diagPoint F hF (k + 1) ∈ F j := by
      have := (diagPoint_spec F hF k).1
      rw [hj] at this
      exact this
    have hnot : diagPoint F hF (k + 1) ∉ diagSet_S_reaping_well_defined F hF := fun h => by
      have := (mem_diagSet_iff F hF k).1 h
      omega
    refine ⟨diagPoint F hF (k + 1), ⟨hmem, hnot⟩, ?_⟩
    exact lt_of_lt_of_le (by omega : a < k + 1) ((diagPoint_strictMono F hF).id_le (k + 1))

private theorem exists_splitter (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) :
    ∃ x : Set ℕ, x.Infinite ∧ ∀ j, Splits x (F j) :=
  ⟨diagSet_S_reaping_well_defined F hF, ((splits_diagSet F hF 0).1).mono Set.inter_subset_right,
    fun j => splits_diagSet F hF j⟩

/-- Halbeisen 9.S.reaping_well_defined. The family of all infinite subsets of `ω` is reaping. -/
theorem infSubsets_isReapingFamily_of_item :
    IsReapingFamily (infSubsets (Set.univ : Set ℕ)) :=
  isReapingFamily_infSubsets

/-- Halbeisen 9.S.reaping_well_defined. The defining set of the reaping number is nonempty, so the reaping number
is well defined. -/
theorem reapingNumber_set_nonempty :
    Set.Nonempty {κ : Cardinal.{0} | ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = κ} :=
  ⟨_, infSubsets (Set.univ : Set ℕ), isReapingFamily_infSubsets, rfl⟩

/-- Halbeisen 9.S.reaping_well_defined. The minimum defining the reaping number is attained: some reaping family
has cardinality exactly the reaping number. -/
theorem exists_reaping_family_card_eq_reapingNumber :
    ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = reapingNumber :=
  reapingNumber_exists_witness

/-- Halbeisen 9.S.reaping_well_defined. The reaping number is at most the continuum. -/
theorem reapingNumber_le_continuum_of_item : reapingNumber ≤ Cardinal.continuum :=
  reapingNumber_le_continuum

/-- Halbeisen 9.S.reaping_well_defined. Every reaping family is uncountable. The book obtains this from
Theorem 9.2 and Theorem 9.4; the proof here is a direct diagonal construction of a set splitting a countable
family. -/
theorem reaping_family_not_countable {R : Set (Set ℕ)} (hR : IsReapingFamily R) :
    ¬ R.Countable := by
  classical
  intro hc
  obtain ⟨hsub, hnot⟩ := hR
  have hinf : ∀ y ∈ R, y.Infinite := fun y hy => ((mem_infSubsets_nat _ _).1 (hsub hy)).2
  obtain ⟨f, hf⟩ := Set.countable_iff_exists_subset_range.1 hc
  have hF : ∀ j, (if (f j).Infinite then f j else (Set.univ : Set ℕ)).Infinite := fun j => by
    split_ifs with h
    · exact h
    · exact Set.infinite_univ
  obtain ⟨x, hxinf, hx⟩ := exists_splitter (fun j => if (f j).Infinite then f j else Set.univ) hF
  apply hnot
  refine ⟨x, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hxinf⟩, ?_⟩
  intro y hy
  obtain ⟨j, hj⟩ := hf hy
  have hyi : (f j).Infinite := hj ▸ hinf y hy
  have hFj : (if (f j).Infinite then f j else (Set.univ : Set ℕ)) = y := by
    simp only [hyi, ↓reduceIte]
    exact hj
  rw [← hFj]
  exact hx j

end Halbeisen

end S_reaping_well_defined

section I9_4

/-!
## Halbeisen 9.4: the bounding number is at most the reaping number

The item states that the bounding number `𝔟` is at most the reaping number `𝔯`. Both are glossary definitions of
type `Cardinal.{0}`: `boundingNumber` is the least cardinality of an unbounded family of functions `ℕ → ℕ`, and
`reapingNumber` is the least cardinality of a reaping family of infinite subsets of the naturals. The statement is
about those two named objects and needs no hypothesis, since the glossary already supplies the witnesses that make
both minima meaningful.

The proof argues by contradiction. Suppose a reaping family `R` had fewer than `𝔟` members. Sending each member to
its increasing enumeration gives a family of functions with fewer than `𝔟` members, which is therefore bounded by
some `f`. From `f` we build a set, the union of the stair intervals `[a_{2j}, a_{2j+1})` for a strictly increasing
sequence `a` determined by `f`. Every member of `R` meets every late interval of the sequence, so the set splits
every member of `R`, contradicting reapingness. The item has a single claim, and no part of it is deferred.
-/

namespace Halbeisen

open scoped Cardinal

/-- The stair sequence of `f`: it starts at `0` and each step jumps past `f` and past the current value. -/
private def stairSeq (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => f (stairSeq f k) + stairSeq f k + 1

private lemma stairSeq_succ (f : ℕ → ℕ) (k : ℕ) :
    stairSeq f (k + 1) = f (stairSeq f k) + stairSeq f k + 1 := rfl

private lemma stairSeq_strictMono (f : ℕ → ℕ) : StrictMono (stairSeq f) := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  rw [stairSeq_succ]
  omega

private lemma le_stairSeq (f : ℕ → ℕ) (k : ℕ) : k ≤ stairSeq f k :=
  (stairSeq_strictMono f).id_le k

/-- The union of the even-indexed stair intervals `[a_{2j}, a_{2j+1})`. -/
private def stairSet (f : ℕ → ℕ) : Set ℕ :=
  {m | ∃ j, stairSeq f (2 * j) ≤ m ∧ m < stairSeq f (2 * j + 1)}

private lemma stairSet_infinite (f : ℕ → ℕ) : (stairSet f).Infinite := by
  refine Set.infinite_of_forall_exists_gt fun M => ?_
  have hlt : stairSeq f (2 * (M + 1)) < stairSeq f (2 * (M + 1) + 1) :=
    stairSeq_strictMono f (by omega)
  refine ⟨stairSeq f (2 * (M + 1)), ⟨M + 1, le_rfl, hlt⟩, ?_⟩
  have := le_stairSeq f (2 * (M + 1))
  omega

/-- Every infinite `y` that is dominated by `f` on its enumeration meets each late stair interval. -/
private lemma meets_stairSeq (f : ℕ → ℕ) {y : Set ℕ} (hy : y.Infinite) {N : ℕ}
    (hN : ∀ n, N ≤ n → Nat.nth (fun n => n ∈ y) n < f n) (k : ℕ) (hk : N ≤ k) :
    ∃ m ∈ y, stairSeq f k ≤ m ∧ m < stairSeq f (k + 1) := by
  have hy' : (Set.ofPred fun n => n ∈ y).Infinite := hy
  refine ⟨Nat.nth (fun n => n ∈ y) (stairSeq f k), Nat.nth_mem_of_infinite hy' _, ?_, ?_⟩
  · exact (Nat.nth_strictMono hy').id_le _
  · have h1 := hN (stairSeq f k) (le_trans hk (le_stairSeq f k))
    rw [stairSeq_succ]
    omega

/-- The stair set splits every infinite `y` whose enumeration is eventually below `f`. -/
private lemma stairSet_splits {f : ℕ → ℕ} {y : Set ℕ} (hy : y ∈ infSubsets (Set.univ : Set ℕ))
    (hf : EventuallyLT (Nat.nth (fun n => n ∈ y)) f) : Splits (stairSet f) y := by
  obtain ⟨N, hN⟩ := hf
  have hyi : y.Infinite := ((mem_infSubsets_nat _ _).1 hy).2
  have hmeet := meets_stairSeq f hyi hN
  constructor
  · refine Set.infinite_of_forall_exists_gt fun M => ?_
    obtain ⟨m, hmy, hlo, hhi⟩ := hmeet (2 * (M + N + 1)) (by omega)
    have hle := le_stairSeq f (2 * (M + N + 1))
    exact ⟨m, ⟨hmy, M + N + 1, hlo, hhi⟩, by omega⟩
  · refine Set.infinite_of_forall_exists_gt fun M => ?_
    obtain ⟨m, hmy, hlo, hhi⟩ := hmeet (2 * (M + N + 1) + 1) (by omega)
    have hle := le_stairSeq f (2 * (M + N + 1) + 1)
    refine ⟨m, ⟨hmy, ?_⟩, by omega⟩
    rintro ⟨j, hj1, hj2⟩
    rcases le_or_gt (2 * j + 1) (2 * (M + N + 1) + 1) with h | h
    · have hmono := (stairSeq_strictMono f).monotone h
      omega
    · have hmono := (stairSeq_strictMono f).monotone (show 2 * (M + N + 1) + 1 + 1 ≤ 2 * j by omega)
      omega

/-- Halbeisen 9.4. The bounding number `𝔟` is at most the reaping number `𝔯`. -/
theorem bounding_le_reaping : boundingNumber ≤ reapingNumber := by
  obtain ⟨R, hR, hcard⟩ := reapingNumber_exists_witness
  rw [← hcard]
  by_contra hlt
  push Not at hlt
  have hGcard : #((fun y : Set ℕ => Nat.nth (fun n => n ∈ y)) '' R) ≤ #R := Cardinal.mk_image_le
  have hnot : ¬ IsUnboundedFamily ((fun y : Set ℕ => Nat.nth (fun n => n ∈ y)) '' R) := fun hU =>
    absurd ((boundingNumber_le_of_witness hU).trans hGcard) (not_le.2 hlt)
  unfold IsUnboundedFamily at hnot
  push Not at hnot
  obtain ⟨f, hf⟩ := hnot
  exact hR.2 ⟨stairSet f, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, stairSet_infinite f⟩,
    fun y hy => stairSet_splits (hR.1 hy) (hf _ (Set.mem_image_of_mem _ hy))⟩

end Halbeisen

end I9_4

section I9_5

/-!
## Halbeisen 9.5: a mad family of size the continuum exists

The item states that there is a maximal almost disjoint family of cardinality `𝔠`. In the glossary, a mad family
is `IsMADFamily`: an infinite family of infinite subsets of the naturals whose distinct members meet in finite sets,
and which no almost disjoint family properly extends. The statement is existential and uses the glossary notion
directly, with `Cardinal.continuum` for `𝔠`. The book's infiniteness convention for mad families is part of
`IsMADFamily`, and it is not an added hypothesis.

The argument has two stages. First, each function from `ω` to `ω` is sent to the set of codes of its initial
segments; distinct functions give almost disjoint sets, and the map is injective, so the family of these sets has
cardinality `𝔠`. Second, Zorn's lemma extends that family to a maximal almost disjoint family, which is still
infinite and still has cardinality `𝔠`, since it is squeezed between the family and `[ω]^ω`.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The list of the first `n` values of `f`. -/
private def prefixList (f : ℕ → ℕ) (n : ℕ) : List ℕ :=
  (List.range n).map f

/-- The code of the list of the first `n` values of `f`. -/
private def prefixCode (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  Encodable.encode (prefixList f n)

/-- The set of codes of all initial segments of `f`. -/
private def prefixSet (f : ℕ → ℕ) : Set ℕ :=
  Set.range (prefixCode f)

/-- The family of all the sets `prefixSet f`. -/
private def prefixFamily : Set (Set ℕ) :=
  Set.range prefixSet

private lemma prefixList_length (f : ℕ → ℕ) (n : ℕ) : (prefixList f n).length = n := by
  simp [prefixList]

private lemma prefixList_getElem? {f : ℕ → ℕ} {n j : ℕ} (hj : j < n) :
    (prefixList f n)[j]? = some (f j) := by
  simp [prefixList, hj]

private lemma prefixCode_injective (f : ℕ → ℕ) : Function.Injective (prefixCode f) := by
  intro n m h
  have hl : prefixList f n = prefixList f m := Encodable.encode_injective h
  have hlen := congrArg List.length hl
  simpa [prefixList_length] using hlen

/-- Equal codes of initial segments come from equal lengths, and the two functions agree below that length. -/
private lemma prefixCode_eq_imp {f g : ℕ → ℕ} {k m : ℕ} (h : prefixCode f k = prefixCode g m) :
    k = m ∧ ∀ j < m, g j = f j := by
  have hl : prefixList f k = prefixList g m := Encodable.encode_injective h
  have hkm : k = m := by
    have hlen := congrArg List.length hl
    simpa [prefixList_length] using hlen
  refine ⟨hkm, fun j hj => ?_⟩
  have hjk : j < k := lt_of_lt_of_eq hj hkm.symm
  have h2 : (prefixList f k)[j]? = (prefixList g m)[j]? := by rw [hl]
  rw [prefixList_getElem? hjk, prefixList_getElem? hj] at h2
  exact (Option.some_injective _ h2).symm

private lemma prefixSet_infinite (f : ℕ → ℕ) : (prefixSet f).Infinite :=
  Set.infinite_range_of_injective (prefixCode_injective f)

/-- Two different functions have finitely many codes of initial segments in common. -/
private lemma prefixSet_inter_subset {f g : ℕ → ℕ} {n0 : ℕ} (hn0 : f n0 ≠ g n0) :
    prefixSet f ∩ prefixSet g ⊆ prefixCode f '' Set.Iic n0 := by
  rintro i ⟨⟨k, rfl⟩, ⟨m, hm⟩⟩
  obtain ⟨hmk, hagree⟩ := prefixCode_eq_imp hm
  refine ⟨k, ?_, rfl⟩
  show k ≤ n0
  by_contra hlt
  exact hn0 (hagree n0 (by omega))

private lemma prefixSet_inter_finite {f g : ℕ → ℕ} (hfg : f ≠ g) :
    (prefixSet f ∩ prefixSet g).Finite := by
  obtain ⟨n0, hn0⟩ : ∃ n0, f n0 ≠ g n0 := by
    by_contra h
    exact hfg (funext fun n => by_contra fun hn => h ⟨n, hn⟩)
  exact ((Set.finite_Iic n0).image (prefixCode f)).subset (prefixSet_inter_subset hn0)

private lemma prefixSet_injective : Function.Injective prefixSet := by
  intro f g h
  by_contra hfg
  have hfin := prefixSet_inter_finite hfg
  rw [h, Set.inter_self] at hfin
  exact prefixSet_infinite g hfin

private lemma prefixFamily_subset : prefixFamily ⊆ infSubsets (Set.univ : Set ℕ) := by
  rintro _ ⟨f, rfl⟩
  rw [mem_infSubsets_nat]
  exact ⟨Set.subset_univ _, prefixSet_infinite f⟩

private lemma prefixFamily_almostDisjoint : IsAlmostDisjointFamily prefixFamily := by
  refine ⟨prefixFamily_subset, ?_⟩
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne
  have hfg : f ≠ g := fun h => hne (by rw [h])
  exact prefixSet_inter_finite hfg

private lemma prefixFamily_card : #prefixFamily = Cardinal.continuum := by
  have h := Cardinal.mk_range_eq_of_injective prefixSet_injective
  rw [Cardinal.lift_id, Cardinal.lift_id] at h
  change #(Set.range prefixSet) = _
  rw [h, ← Cardinal.power_def ℕ ℕ, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0]

private lemma prefixFamily_infinite : prefixFamily.Infinite := by
  have h : Cardinal.aleph0 ≤ #prefixFamily := by
    rw [prefixFamily_card]
    exact Cardinal.aleph0_le_continuum
  have : Infinite prefixFamily := Cardinal.infinite_iff.mpr h
  exact Set.infinite_coe_iff.mp this

/-- A union of a chain of almost disjoint families is almost disjoint. -/
private lemma isAlmostDisjointFamily_sUnion {c : Set (Set (Set ℕ))} (hchain : IsChain (· ⊆ ·) c)
    (hc : ∀ s ∈ c, IsAlmostDisjointFamily s) : IsAlmostDisjointFamily (⋃₀ c) := by
  refine ⟨?_, ?_⟩
  · intro x hx
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨hsub, -⟩ := hc s hs
    exact hsub hxs
  · rintro x ⟨s, hs, hxs⟩ y ⟨t, ht, hyt⟩ hne
    obtain ⟨-, hs'⟩ := hc s hs
    obtain ⟨-, ht'⟩ := hc t ht
    rcases hchain.total hs ht with hst | hst
    · exact ht' x (hst hxs) y hyt hne
    · exact hs' x hxs y (hst hyt) hne

/-- Halbeisen 9.5. There is a mad family `A` of subsets of `ω` whose cardinality is `𝔠`. -/
theorem exists_mad_family_card_continuum :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum := by
  have H : ∀ c ⊆ {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ prefixFamily ⊆ A},
      IsChain (· ⊆ ·) c → c.Nonempty →
        ∃ ub ∈ {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ prefixFamily ⊆ A},
          ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    have hs0' : IsAlmostDisjointFamily s0 ∧ prefixFamily ⊆ s0 := hcS hs0
    refine ⟨⋃₀ c, ⟨isAlmostDisjointFamily_sUnion hchain (fun s hs => (hcS hs).1), ?_⟩,
      fun s hs => Set.subset_sUnion_of_mem hs⟩
    exact hs0'.2.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨M, hMsub, hmax⟩ := zorn_subset_nonempty
    {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ prefixFamily ⊆ A} H prefixFamily
    ⟨prefixFamily_almostDisjoint, subset_rfl⟩
  obtain ⟨hMAD, -⟩ : IsAlmostDisjointFamily M ∧ prefixFamily ⊆ M := hmax.1
  obtain ⟨hMsubInf, -⟩ := id hMAD
  have hMad : IsMADFamily M := by
    refine ⟨Set.Infinite.mono hMsub prefixFamily_infinite, hMAD, ?_⟩
    intro A' hA' hsub
    have hA'S : A' ∈ {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ prefixFamily ⊆ A} :=
      ⟨hA', hMsub.trans hsub⟩
    exact Set.Subset.antisymm (hmax.2 hA'S hsub) hsub
  refine ⟨M, hMad, le_antisymm ?_ ?_⟩
  · calc #M ≤ #(infSubsets (Set.univ : Set ℕ)) := Cardinal.mk_le_mk_of_subset hMsubInf
      _ ≤ Cardinal.continuum := mk_infSubsets_le_continuum
  · rw [← prefixFamily_card]
    exact Cardinal.mk_le_mk_of_subset hMsub

end Halbeisen

end I9_5

section I9_6

/-!
## Halbeisen 9.6: the bounding number is at most the almost disjoint number

The item states that the bounding number `𝔟` is at most the almost disjoint number `𝔞`. Both are glossary
definitions of type `Cardinal.{0}`: `boundingNumber` is the least cardinality of an unbounded family of
functions `ℕ → ℕ`, and `almostDisjointNumber` is the least cardinality of a mad family of infinite subsets of
the naturals. The statement is therefore about those two named objects and needs no extra hypothesis.

The proof has two parts. First, a mad family exists: an infinite almost disjoint family is extended, by Zorn's
lemma, to a maximal one, and the extension stays infinite. Second, from any mad family `A` we build an
unbounded family of functions `ℕ → ℕ` with at most `|A|` members. Fix a countable sub-family `(E n)` of `A`.
The naturals are cut into pairwise disjoint infinite columns, each almost contained in one `E n`, and the
members of `A` outside the countable sub-family meet every column finitely. Each such member `x` is encoded by
the function recording, for every column, the largest position where `x` occurs. If a function dominates all
these encodings, a set picking one point from each column is almost disjoint from all of `A` and is infinite,
which contradicts maximality.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### An infinite mad family exists -/

/-- The naturals whose first Cantor coordinate is `k`. -/
private def fiberSet (k : ℕ) : Set ℕ := {m | (Nat.unpair m).1 = k}

private theorem fiberSet_infinite (k : ℕ) : (fiberSet k).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => Nat.pair k n) ?_ ?_
  · intro a b hab
    exact (Nat.pair_eq_pair.mp hab).2
  · intro n
    simp [fiberSet, Nat.unpair_pair]

private theorem fiberSet_injective : Function.Injective fiberSet := by
  intro k j h
  have hm : Nat.pair k 0 ∈ fiberSet k := by
    simp [fiberSet, Nat.unpair_pair]
  rw [h] at hm
  simpa [fiberSet, Nat.unpair_pair] using hm

private theorem fiberSet_ad {k j : ℕ} (hkj : k ≠ j) : (fiberSet k ∩ fiberSet j).Finite := by
  have h : fiberSet k ∩ fiberSet j = ∅ := by
    ext m
    constructor
    · rintro ⟨h1, h2⟩
      have e1 : (Nat.unpair m).1 = k := h1
      have e2 : (Nat.unpair m).1 = j := h2
      exact absurd (e1.symm.trans e2) hkj
    · intro h
      simp at h
  rw [h]
  exact Set.finite_empty

/-- The almost disjoint families that contain the countable family `Set.range fiberSet`. -/
private def madCands : Set (Set (Set ℕ)) :=
  {A | IsAlmostDisjointFamily A ∧ Set.range fiberSet ⊆ A}

private theorem mem_madCands {A : Set (Set ℕ)} :
    A ∈ madCands ↔ IsAlmostDisjointFamily A ∧ Set.range fiberSet ⊆ A := Iff.rfl

private theorem exists_madFamily : ∃ A : Set (Set ℕ), IsMADFamily A := by
  have hB0sub : Set.range fiberSet ⊆ infSubsets (Set.univ : Set ℕ) := by
    rintro _ ⟨k, rfl⟩
    exact (mem_infSubsets_nat _ _).mpr ⟨Set.subset_univ _, fiberSet_infinite k⟩
  have hB0AD : IsAlmostDisjointFamily (Set.range fiberSet) := by
    refine And.intro hB0sub ?_
    rintro _ ⟨k, rfl⟩ _ ⟨j, rfl⟩ hne
    exact fiberSet_ad (fun h => hne (congrArg fiberSet h))
  have hB0inf : (Set.range fiberSet).Infinite := Set.infinite_range_of_injective fiberSet_injective
  have hZ : ∀ c ⊆ madCands, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ madCands, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    refine ⟨⋃₀ c, mem_madCands.mpr ⟨And.intro ?_ ?_, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · rintro x ⟨s, hs, hxs⟩
      exact (mem_madCands.mp (hcS hs)).1.1 hxs
    · rintro x ⟨s, hs, hxs⟩ y ⟨t, ht, hyt⟩ hxy
      rcases hchain.total hs ht with h | h
      · exact (mem_madCands.mp (hcS ht)).1.2 x (h hxs) y hyt hxy
      · exact (mem_madCands.mp (hcS hs)).1.2 x hxs y (h hyt) hxy
    · exact (mem_madCands.mp (hcS hs0)).2.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨m, hBm, hmax⟩ := zorn_subset_nonempty madCands hZ (Set.range fiberSet)
    (mem_madCands.mpr ⟨hB0AD, subset_rfl⟩)
  have hmC : IsAlmostDisjointFamily m ∧ Set.range fiberSet ⊆ m := mem_madCands.mp hmax.1
  refine ⟨m, And.intro (Set.Infinite.mono hBm hB0inf) (And.intro hmC.1 ?_)⟩
  intro A' hA' hmA'
  have hA'C : A' ∈ madCands := mem_madCands.mpr ⟨hA', hBm.trans hmA'⟩
  exact Set.Subset.antisymm (hmax.2 hA'C hmA') hmA'

/-! ### Columns, cumulative unions and the encoding functions -/

/-- The union of the first `n` columns of the construction. -/
private def cumCols (z : Set ℕ) (E : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => ∅
  | n + 1 => cumCols z E n ∪ ((E n ∪ (z ∪ {n})) \ cumCols z E n)

/-- Column `n`: the part of `E n` (with the finite set `z` and the point `n` added) not used by earlier columns. -/
private def column (z : Set ℕ) (E : ℕ → Set ℕ) (n : ℕ) : Set ℕ :=
  (E n ∪ (z ∪ {n})) \ cumCols z E n

private theorem cumCols_succ (z : Set ℕ) (E : ℕ → Set ℕ) (n : ℕ) :
    cumCols z E (n + 1) = cumCols z E n ∪ column z E n := rfl

private theorem cumCols_mono (z : Set ℕ) (E : ℕ → Set ℕ) : Monotone (cumCols z E) := by
  refine monotone_nat_of_le_succ fun n => ?_
  rw [cumCols_succ]
  exact Set.subset_union_left

private theorem mem_column (z : Set ℕ) (E : ℕ → Set ℕ) (n x : ℕ) :
    x ∈ column z E n ↔ (x ∈ E n ∨ x ∈ z ∨ x = n) ∧ x ∉ cumCols z E n := by
  unfold column
  simp only [Set.mem_sdiff, Set.mem_union, Set.mem_singleton_iff]

private theorem column_subset_succ (z : Set ℕ) (E : ℕ → Set ℕ) (n : ℕ) :
    column z E n ⊆ cumCols z E (n + 1) := by
  rw [cumCols_succ]
  exact Set.subset_union_right

/-- For `j ≥ n`, the set `E j` meets the cumulative union of the first `n` columns finitely. -/
private theorem cumCols_inter_finite (z : Set ℕ) (E : ℕ → Set ℕ) (hz : z.Finite)
    (hE : ∀ j k, j ≠ k → (E j ∩ E k).Finite) (n : ℕ) :
    ∀ j, n ≤ j → (E j ∩ cumCols z E n).Finite := by
  induction n with
  | zero =>
    intro j _
    simp [cumCols]
  | succ n ih =>
    intro j hj
    have hsub : E j ∩ cumCols z E (n + 1) ⊆
        (((E j ∩ cumCols z E n) ∪ (E j ∩ E n)) ∪ z) ∪ {n} := by
      rintro x ⟨hxj, hx⟩
      rw [cumCols_succ] at hx
      rcases hx with hx | hx
      · exact Or.inl (Or.inl (Or.inl ⟨hxj, hx⟩))
      · obtain ⟨h1, -⟩ := (mem_column z E n x).mp hx
        rcases h1 with h | h | h
        · exact Or.inl (Or.inl (Or.inr ⟨hxj, h⟩))
        · exact Or.inl (Or.inr h)
        · exact Or.inr (Set.mem_singleton_iff.mpr h)
    refine Set.Finite.subset ?_ hsub
    exact (((ih j (by omega)).union (hE j n (by omega))).union hz).union (Set.finite_singleton n)

/-- The encoding function of a set `x`: in column `n`, the largest position of a point of `x`. -/
private noncomputable def gfun (z : Set ℕ) (E : ℕ → Set ℕ) (x : Set ℕ) (n : ℕ) : ℕ :=
  sSup {k | Nat.nth (fun m => m ∈ column z E n) k ∈ x}

/-- The set of picks `nth` of column `n` lying in `x`, as positions, is finite when `x` meets the column finitely. -/
private theorem pick_preimage_finite (z : Set ℕ) (E : ℕ → Set ℕ) (hinf : ∀ n, (column z E n).Infinite)
    (x : Set ℕ) (n : ℕ) (hfin : (x ∩ column z E n).Finite) :
    {k | Nat.nth (fun m => m ∈ column z E n) k ∈ x}.Finite := by
  refine (Set.Finite.preimage
    (Nat.nth_injective (p := fun m => m ∈ column z E n) (hinf n)).injOn hfin).subset ?_
  intro k hk
  exact ⟨hk, Nat.nth_mem_of_infinite (p := fun m => m ∈ column z E n) (hinf n) k⟩

private theorem le_gfun (z : Set ℕ) (E : ℕ → Set ℕ) (hinf : ∀ n, (column z E n).Infinite)
    (x : Set ℕ) (n k : ℕ) (hfin : (x ∩ column z E n).Finite)
    (hk : Nat.nth (fun m => m ∈ column z E n) k ∈ x) : k ≤ gfun z E x n :=
  le_csSup (pick_preimage_finite z E hinf x n hfin).bddAbove
    (show k ∈ {k | Nat.nth (fun m => m ∈ column z E n) k ∈ x} from hk)

/-- The set of one picked point from each column, at the height prescribed by `f`. -/
private noncomputable def yset (z : Set ℕ) (E : ℕ → Set ℕ) (f : ℕ → ℕ) : Set ℕ :=
  Set.range fun n => Nat.nth (fun m => m ∈ column z E n) (f n)

/-! ### The unbounded family -/

private theorem exists_unbounded_of_mad (A : Set (Set ℕ)) (hA : IsMADFamily A) :
    ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ #B ≤ #A := by
  obtain ⟨hAinf, hAAD, hmax⟩ := hA
  have hADA : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → (x ∩ y).Finite := fun x hx y hy hxy =>
    hAAD.2 x hx y hy hxy
  have hAsub : ∀ x ∈ A, x.Infinite := fun x hx =>
    ((mem_infSubsets_nat _ _).mp (hAAD.1 hx)).2
  obtain ⟨E, hEmem, hEinj⟩ : ∃ E : ℕ → Set ℕ, (∀ n, E n ∈ A) ∧ ∀ n k, E n = E k → n = k := by
    let e := Set.Infinite.natEmbedding A hAinf
    exact ⟨fun n => (e n).1, fun n => (e n).2, fun n k h => e.injective (Subtype.ext h)⟩
  have hE_AD : ∀ j k, j ≠ k → (E j ∩ E k).Finite := fun j k hjk =>
    hADA _ (hEmem j) _ (hEmem k) (fun h => hjk (hEinj j k h))
  obtain ⟨z, hzdef⟩ : ∃ z : Set ℕ, z = (⋃₀ A)ᶜ := ⟨_, rfl⟩
  have hzdisj : ∀ x ∈ A, z ∩ x = ∅ := by
    intro x hx
    ext m
    constructor
    · rintro ⟨hm1, hm2⟩
      rw [hzdef] at hm1
      exact (hm1 ⟨x, hx, hm2⟩).elim
    · intro h
      simp at h
  have hzfin : z.Finite := by
    by_contra hzinf
    have hzsub : z ∈ infSubsets (Set.univ : Set ℕ) :=
      (mem_infSubsets_nat _ _).mpr ⟨Set.subset_univ _, hzinf⟩
    have hAD' : IsAlmostDisjointFamily (insert z A) := by
      refine And.intro ?_ ?_
      · exact Set.insert_subset_iff.mpr ⟨hzsub, hAAD.1⟩
      · intro x hx y hy hxy
        unfold AlmostDisjoint
        rcases hx with rfl | hx <;> rcases hy with rfl | hy
        · exact absurd rfl hxy
        · rw [hzdisj y hy]
          exact Set.finite_empty
        · rw [Set.inter_comm, hzdisj x hx]
          exact Set.finite_empty
        · exact hADA x hx y hy hxy
    have hsup := hmax (insert z A) hAD' (Set.subset_insert z A)
    have hzA : z ∈ A := by
      have hmem : z ∈ insert z A := Set.mem_insert z A
      rwa [hsup] at hmem
    have hzz := hzdisj z hzA
    rw [Set.inter_self] at hzz
    exact hzinf (by rw [hzz]; exact Set.finite_empty)
  have hcol_inf : ∀ n, (column z E n).Infinite := by
    intro n hfin
    have hEfin : (E n).Finite := by
      refine Set.Finite.subset (hfin.union (cumCols_inter_finite z E hzfin hE_AD n n le_rfl)) ?_
      intro x hx
      by_cases hxc : x ∈ cumCols z E n
      · exact Or.inr ⟨hx, hxc⟩
      · exact Or.inl ((mem_column z E n x).mpr ⟨Or.inl hx, hxc⟩)
    exact hAsub (E n) (hEmem n) hEfin
  have hcol_sep : ∀ n k, n < k → ∀ x ∈ column z E n, x ∉ column z E k := by
    intro n k hnk x hx hxk
    have h1 : x ∈ cumCols z E k :=
      cumCols_mono z E (Nat.succ_le_of_lt hnk) (column_subset_succ z E n hx)
    exact ((mem_column z E k x).mp hxk).2 h1
  have hcol_ne : ∀ n k, n ≠ k → ∀ x, x ∈ column z E n → x ∈ column z E k → False := by
    intro n k hnk x hxn hxk
    rcases Nat.lt_or_gt_of_ne hnk with h | h
    · exact hcol_sep n k h x hxn hxk
    · exact hcol_sep k n h x hxk hxn
  have hEcum : ∀ k, E k ⊆ cumCols z E (k + 1) := by
    intro k x hx
    by_cases hxc : x ∈ cumCols z E k
    · exact cumCols_mono z E (Nat.le_succ k) hxc
    · rw [cumCols_succ]
      exact Or.inr ((mem_column z E k x).mpr ⟨Or.inl hx, hxc⟩)
  have hxcol : ∀ x ∈ A, (∀ k, x ≠ E k) → ∀ n, (x ∩ column z E n).Finite := by
    intro x hx hxne n
    refine Set.Finite.subset
      (((hADA x hx (E n) (hEmem n) (hxne n)).union hzfin).union (Set.finite_singleton n)) ?_
    rintro m ⟨hmx, hmc⟩
    obtain ⟨h1, -⟩ := (mem_column z E n m).mp hmc
    rcases h1 with h | h | h
    · exact Or.inl (Or.inl ⟨hmx, h⟩)
    · exact Or.inl (Or.inr h)
    · exact Or.inr (Set.mem_singleton_iff.mpr h)
  refine ⟨gfun z E '' {x | x ∈ A ∧ ∀ k, x ≠ E k}, ?_, ?_⟩
  · intro f
    by_contra hcon
    have hdom : ∀ x ∈ A, (∀ k, x ≠ E k) → EventuallyLT (gfun z E x) f := fun x hx hxne =>
      not_not.mp (fun h => hcon ⟨gfun z E x, ⟨x, ⟨hx, hxne⟩, rfl⟩, h⟩)
    have hg : Function.Injective (fun n => Nat.nth (fun m => m ∈ column z E n) (f n)) := by
      intro a b hab
      by_contra hne
      have hab' : Nat.nth (fun m => m ∈ column z E a) (f a)
          = Nat.nth (fun m => m ∈ column z E b) (f b) := hab
      exact hcol_ne a b hne _
        (Nat.nth_mem_of_infinite (p := fun m => m ∈ column z E a) (hcol_inf a) (f a))
        (by
          rw [hab']
          exact Nat.nth_mem_of_infinite (p := fun m => m ∈ column z E b) (hcol_inf b) (f b))
    have hY_inf : (yset z E f).Infinite := Set.infinite_range_of_injective hg
    have hfin_Y : ∀ x ∈ A, (yset z E f ∩ x).Finite := by
      intro x hx
      by_cases hxE : ∃ k, x = E k
      · obtain ⟨k, rfl⟩ := hxE
        refine Set.Finite.subset
          ((Set.finite_Iic k).image (fun n => Nat.nth (fun m => m ∈ column z E n) (f n))) ?_
        rintro m ⟨⟨n, rfl⟩, hm⟩
        refine ⟨n, ?_, rfl⟩
        rw [Set.mem_Iic]
        by_contra hlt
        exact ((mem_column z E n _).mp
          (Nat.nth_mem_of_infinite (p := fun m => m ∈ column z E n) (hcol_inf n) (f n))).2
          (cumCols_mono z E (Nat.succ_le_of_lt (not_le.mp hlt)) (hEcum k hm))
      · have hxE' : ∀ k, x ≠ E k := fun k h => hxE ⟨k, h⟩
        obtain ⟨N, hN⟩ := hdom x hx hxE'
        refine Set.Finite.subset
          ((Set.finite_Iio N).image (fun n => Nat.nth (fun m => m ∈ column z E n) (f n))) ?_
        rintro m ⟨⟨n, rfl⟩, hm⟩
        refine ⟨n, ?_, rfl⟩
        rw [Set.mem_Iio]
        by_contra hge
        have hmx : Nat.nth (fun m => m ∈ column z E n) (f n) ∈ x := hm
        have h1 : f n ≤ gfun z E x n := le_gfun z E hcol_inf x n (f n) (hxcol x hx hxE' n) hmx
        have h2 := hN n (not_lt.mp hge)
        omega
    have hYAD : IsAlmostDisjointFamily (insert (yset z E f) A) := by
      refine And.intro ?_ ?_
      · exact Set.insert_subset_iff.mpr
          ⟨(mem_infSubsets_nat _ _).mpr ⟨Set.subset_univ _, hY_inf⟩, hAAD.1⟩
      · intro x hx y hy hxy
        unfold AlmostDisjoint
        rcases hx with rfl | hx <;> rcases hy with rfl | hy
        · exact absurd rfl hxy
        · exact hfin_Y y hy
        · rw [Set.inter_comm]
          exact hfin_Y x hx
        · exact hADA x hx y hy hxy
    have hsup := hmax (insert (yset z E f) A) hYAD (Set.subset_insert _ A)
    have hyA : yset z E f ∈ A := by
      have hmem : yset z E f ∈ insert (yset z E f) A := Set.mem_insert _ _
      rwa [hsup] at hmem
    have hyy := hfin_Y _ hyA
    rw [Set.inter_self] at hyy
    exact hY_inf hyy
  · exact (Cardinal.mk_image_le (f := gfun z E) (s := {x | x ∈ A ∧ ∀ k, x ≠ E k})).trans
      (Cardinal.mk_le_mk_of_subset fun x hx => hx.1)

/-- Halbeisen 9.6. The bounding number `𝔟` is at most the almost disjoint number `𝔞`. -/
theorem boundingNumber_le_almostDisjointNumber : boundingNumber ≤ almostDisjointNumber := by
  obtain ⟨A₀, hA₀⟩ := exists_madFamily
  unfold almostDisjointNumber
  refine le_csInf ⟨#A₀, A₀, hA₀, rfl⟩ ?_
  rintro κ ⟨A, hA, rfl⟩
  obtain ⟨B, hB, hcard⟩ := exists_unbounded_of_mad A hA
  exact (boundingNumber_le_of_witness hB).trans hcard

end Halbeisen

end I9_6

section I9_7

/-!
## Halbeisen 9.7: the reaping number is at most the ultrafilter number

The item states that the reaping number `𝔯` is at most the ultrafilter number `𝔲`. Both cardinal
characteristics are the least cardinalities of families with their property, as given by the chapter
glossary (`reapingNumber` and `ultrafilterNumber`), so the claim is that a base for a non-principal
ultrafilter of least cardinality is a reaping family, which yields the inequality.

The proof follows the book. A base `F` of a non-principal ultrafilter `U` is a reaping family: suppose an
infinite set `x` splits every member of `F`. Either `x` or its complement belongs to `U`. If `x ∈ U`, some
member of `F` lies inside `x`, so it cannot be split by `x`, since its difference with `x` is empty. If
`ω \ x ∈ U`, some member of `F` lies inside `ω \ x`, so it is disjoint from `x` and cannot be split either.
Both cases are contradictions. The inequality then follows from a witness of minimal cardinality.

No degenerate-case hypothesis is added, and no claim of the item is deferred.
-/

namespace Halbeisen

/-- A base `F` for a non-principal ultrafilter is a reaping family: no infinite set splits all of its
members. The argument is the book's, read through the base property of `F`. -/
private theorem isReapingFamily_of_isBase {F : Set (Set ℕ)} {U : Ultrafilter ℕ}
    (hF : IsBaseForNonprincipalUltrafilter F U) : IsReapingFamily F := by
  obtain ⟨hFsub, -, hbase⟩ := hF
  refine ⟨hFsub, ?_⟩
  rintro ⟨x, hx, hsplit⟩
  rcases U.mem_or_compl_mem x with hxU | hxcU
  · -- `x ∈ U`: the base has a member `y ⊆ x`, which `x` cannot split.
    have hmem : x ∈ {y : Set ℕ | y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∃ z ∈ F, z ⊆ y} := by
      rw [hbase]
      exact hxU
    obtain ⟨-, y, hyF, hyx⟩ := hmem
    have hdiff : (y \ x).Infinite := (hsplit y hyF).2
    rw [Set.sdiff_eq_empty.2 hyx] at hdiff
    exact hdiff Set.finite_empty
  · -- `ω \ x ∈ U`: the base has a member `y ⊆ ω \ x`, which is disjoint from `x`.
    have hmem : xᶜ ∈ {y : Set ℕ | y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∃ z ∈ F, z ⊆ y} := by
      rw [hbase]
      exact hxcU
    obtain ⟨-, y, hyF, hyx⟩ := hmem
    have hinter : (y ∩ x).Infinite := (hsplit y hyF).1
    have hdisj : Disjoint y x := Set.disjoint_left.2 fun n hny hnx => hyx hny hnx
    rw [Set.disjoint_iff_inter_eq_empty.1 hdisj] at hinter
    exact hinter Set.finite_empty

/-- Halbeisen 9.7. The reaping number is at most the ultrafilter number. -/
theorem reapingNumber_le_ultrafilterNumber : reapingNumber ≤ ultrafilterNumber := by
  obtain ⟨F, U, hF, hcard⟩ := ultrafilterNumber_exists_witness
  calc reapingNumber ≤ Cardinal.mk F := reapingNumber_le_of_witness (isReapingFamily_of_isBase hF)
    _ = ultrafilterNumber := hcard

end Halbeisen

end I9_7

section S_independence_nonempty_criterion

/-!
## Halbeisen 9.S.independence_nonempty_criterion: independence through non-emptiness

The item is an exercise left to the reader. For an infinite family `I` of subsets of ω, the family is
independent exactly when, for any two disjoint finite subfamilies `I₀` and `J₀` of `I`, the set `⋂ I₀ \ ⋃ J₀`
is non-empty. The statement is the book's equivalence: the glossary's `IsIndependentFamily` on the left, the
non-emptiness condition on the right, with `finSets I` for the finite subfamilies `fin(I)` and the empty
intersection read as ω (glossary convention).

The book's exercise does not assume that `I` lies in `[ω]^ω`. The membership condition is part of the left-hand
notion, and the right-hand condition already forces it: if a member were finite, a minimal trace on it of a
finite intersection of other members would be contained in every remaining member, and that member together
with the minimal intersection refutes the condition. So no hypothesis beyond the infiniteness of `I` is added.

The proof of the exercise is the argument sketched in the previous paragraph, made precise. Starting from a
finite, non-empty Boolean combination of minimal size, a further member of `I` either cuts it strictly, giving a
smaller finite non-empty combination, or contains it, in which case the complementary combination is empty. The
forward direction is then immediate, and the backward direction follows because every combination is non-empty
and so, by the same argument, infinite.
-/

namespace Halbeisen

open Set

/-- The set difference `⋂ I₀ \ ⋃ J₀` written with complements, as in the glossary's `IsIndependentFamily`. -/
private lemma diff_eq_inter_compl (I₀ J₀ : Finset (Set ℕ)) :
    (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) = (⋂ x ∈ I₀, x) ∩ ⋂ y ∈ J₀, yᶜ := by
  ext x
  simp

/-- Under the non-emptiness condition, every finite subfamily combination is infinite. Minimal size argument:
a finite, non-empty combination of least size is either cut strictly by a further member of `I`, which yields a
smaller such combination, or contained in that member, which makes the complementary combination empty. -/
private lemma infinite_of_nonempty {I : Set (Set ℕ)} (hI : I.Infinite)
    (H : ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ → (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) ≠ ∅) :
    ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ → ((⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y)).Infinite := by
  classical
  have key : ∀ n : ℕ, ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ →
      ((⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y)).Finite → ((⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y)).ncard = n → False := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro I₀ hI₀ J₀ hJ₀ hdisj hfin hcard
      have hI₀' : (I₀ : Set (Set ℕ)) ⊆ I := hI₀
      have hJ₀' : (J₀ : Set (Set ℕ)) ⊆ I := hJ₀
      obtain ⟨A, hAI, hAn⟩ := (hI.sdiff (I₀.finite_toSet.union J₀.finite_toSet)).nonempty
      have hAI₀ : A ∉ I₀ := fun h => hAn (Or.inl h)
      have hAJ₀ : A ∉ J₀ := fun h => hAn (Or.inr h)
      have hA1 : ((insert A I₀ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
        rw [Finset.coe_insert]
        exact Set.insert_subset hAI hI₀'
      have hA2 : ((insert A J₀ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
        rw [Finset.coe_insert]
        exact Set.insert_subset hAI hJ₀'
      have hdisj1 : Disjoint (insert A I₀) J₀ := Finset.disjoint_insert_left.2 ⟨hAJ₀, hdisj⟩
      have hdisj2 : Disjoint I₀ (insert A J₀) := Finset.disjoint_insert_right.2 ⟨hAI₀, hdisj⟩
      have hD1 : (⋂ x ∈ insert A I₀, x) \ (⋃ y ∈ J₀, y)
          = ((⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y)) ∩ A := by
        ext x
        simp only [Finset.set_biInter_insert, Set.mem_sdiff, Set.mem_inter_iff, Set.mem_iInter,
          Set.mem_iUnion, exists_prop, not_exists, not_and]
        tauto
      by_cases hDA : (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) ⊆ A
      · have hempty : (⋂ x ∈ I₀, x) \ (⋃ y ∈ insert A J₀, y) = ∅ := by
          rw [Set.eq_empty_iff_forall_notMem]
          intro x hx
          have hxD : x ∈ (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) :=
            ⟨hx.1, fun h => hx.2 (by rw [Finset.set_biUnion_insert]; exact Or.inr h)⟩
          exact hx.2 (by rw [Finset.set_biUnion_insert]; exact Or.inl (hDA hxD))
        exact H I₀ hI₀ (insert A J₀) hA2 hdisj2 hempty
      · have hss : (⋂ x ∈ insert A I₀, x) \ (⋃ y ∈ J₀, y) ⊂ (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) := by
          rw [hD1]
          exact ⟨Set.inter_subset_left, fun h => hDA fun x hx => (h hx).2⟩
        have hfin1 : ((⋂ x ∈ insert A I₀, x) \ (⋃ y ∈ J₀, y)).Finite := hfin.subset hss.1
        have hlt : ((⋂ x ∈ insert A I₀, x) \ (⋃ y ∈ J₀, y)).ncard < n := hcard ▸ Set.ncard_lt_ncard hss hfin
        exact ih _ hlt (insert A I₀) hA1 J₀ hJ₀ hdisj1 hfin1 rfl
  intro I₀ hI₀ J₀ hJ₀ hdisj
  by_contra hfin
  rw [Set.not_infinite] at hfin
  exact key _ I₀ hI₀ J₀ hJ₀ hdisj hfin rfl

/-- Halbeisen 9.S.independence_nonempty_criterion. For an infinite family `I` of subsets of ω, the family
is independent if and only if, for any two disjoint finite subfamilies `I₀` and `J₀` of `I`, the set
`⋂ I₀ \ ⋃ J₀` is non-empty. -/
theorem independent_iff_inter_sdiff_sUnion_ne_empty {I : Set (Set ℕ)} (hI : I.Infinite) :
    IsIndependentFamily I ↔
      ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ →
        (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) ≠ ∅ := by
  classical
  constructor
  · rintro ⟨-, hcomb⟩ I₀ hI₀ J₀ hJ₀ hdisj
    have h := hcomb I₀ J₀ hI₀ hJ₀ hdisj
    rw [← diff_eq_inter_compl] at h
    exact h.nonempty.ne_empty
  · intro H
    have hinf := infinite_of_nonempty hI H
    refine ⟨fun A hA => ?_, fun I₀ J₀ hI₀ hJ₀ hdisj => ?_⟩
    · have hAinf : A.Infinite := by
        have h := hinf {A} (show (({A} : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I by simpa using hA)
          ∅ (show ((∅ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I by simp) (by simp)
        simpa using h
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hAinf⟩
    · have h := hinf I₀ hI₀ J₀ hJ₀ hdisj
      rw [diff_eq_inter_compl] at h
      exact h

end Halbeisen

end S_independence_nonempty_criterion

section I9_8

/-!
## Halbeisen 9.8: a maximal independent family of size the continuum

The item asserts that some maximal independent family has cardinality `𝔠`. Independent families are glossary
notions on `ω`: a family of infinite subsets of `ℕ` is independent in the glossary sense, and it is maximal when no
independent family properly contains it. The statement is therefore an existential claim about families of subsets
of `ℕ`, with `#I = Cardinal.continuum` as the size condition. The book's proof works on an auxiliary countably
infinite set, which is a route to the family rather than part of the statement, so the statement is over `ℕ`.

The proof has three stages. First, an independent family of size `𝔠` is built directly on `ℕ`, by coding the
pairs `(s, A)` of a finite set of naturals `s` and a finite family `A` of finite sets as naturals (this coding is
the countable index set of the book's argument; the book's side condition `A ⊆ 𝒫(s)` is not needed, so it is
dropped). Second, Zorn's lemma extends that family to a maximal independent family. Third, the size is pinned to
`𝔠` from both sides: the family lies inside the infinite subsets of `ℕ`, which have cardinality at most `𝔠`, and it
contains a copy of `𝒫(ℕ)`, which has cardinality `𝔠`.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### The coding of the index set -/

/-- A countable coding of the pairs `(s, A)` of a finite set of naturals `s` and a finite family `A` of finite sets
of naturals; these pairs form the index set of the independent family. -/
private noncomputable def enc_I9_8 : Finset ℕ × Finset (Finset ℕ) → ℕ :=
  (Countable.exists_injective_nat (Finset ℕ × Finset (Finset ℕ))).choose

private theorem enc_injective : Function.Injective enc_I9_8 :=
  (Countable.exists_injective_nat (Finset ℕ × Finset (Finset ℕ))).choose_spec

/-- The trace of `x` on the finite set `s`, as a finite set. -/
private noncomputable def trace (x : Set ℕ) (s : Finset ℕ) : Finset ℕ := by
  classical
  exact s.filter (· ∈ x)

private theorem coe_trace (x : Set ℕ) (s : Finset ℕ) : (trace x s : Set ℕ) = x ∩ (s : Set ℕ) := by
  classical
  unfold trace
  ext m
  simp [and_comm]

/-- The pairs `(s, A)` with `x ∩ s ∈ A`. -/
private def W_I9_8 (x : Set ℕ) : Set (Finset ℕ × Finset (Finset ℕ)) :=
  {p | ∃ t ∈ p.2, (t : Set ℕ) = x ∩ (p.1 : Set ℕ)}

private theorem mem_W {x : Set ℕ} {p : Finset ℕ × Finset (Finset ℕ)} :
    p ∈ W_I9_8 x ↔ ∃ t ∈ p.2, (t : Set ℕ) = x ∩ (p.1 : Set ℕ) :=
  Iff.rfl

/-- The independent family member attached to `x`: the codes of the pairs in `W x`. -/
private noncomputable def piece (x : Set ℕ) : Set ℕ := enc_I9_8 '' W_I9_8 x

/-- Every trace is determined by the set it is taken from and the set it lives on, so two different sets are
separated by a single point. -/
private theorem piece_injective {x y : Set ℕ} (h : piece x = piece y) : x = y := by
  ext m
  have hm : enc_I9_8 (({m} : Finset ℕ), ({trace x {m}} : Finset (Finset ℕ))) ∈ piece y := by
    rw [← h]
    exact ⟨(({m} : Finset ℕ), ({trace x {m}} : Finset (Finset ℕ))),
      ⟨trace x {m}, Finset.mem_singleton_self _, coe_trace x {m}⟩, rfl⟩
  obtain ⟨q, ⟨t, ht, hte⟩, hq⟩ := hm
  have hq' := enc_injective hq
  subst hq'
  have ht' : t = trace x {m} := by simpa using ht
  subst ht'
  have hte' : x ∩ ((({m} : Finset ℕ)) : Set ℕ) = y ∩ ((({m} : Finset ℕ)) : Set ℕ) := by
    rw [← coe_trace]
    exact hte
  have := Set.ext_iff.mp hte' m
  simpa using this

/-! ### Separation and the key infinite set -/

private theorem mem_infSubsets_nat' (x : Set ℕ) : x ∈ infSubsets (Set.univ : Set ℕ) ↔ x.Infinite :=
  ⟨fun h => ((mem_infSubsets_nat _ _).mp h).2, fun h => (mem_infSubsets_nat _ _).mpr ⟨Set.subset_univ _, h⟩⟩

/-- For finitely many sets on each side of a disjoint pair of finite families, there are infinitely many pairs
lying in the `W`-sets of the first family and outside the `W`-sets of the second. The pairs are
`(insert k s₀, A₀ ∪ insert k [A₀])` for `k` outside a finite set `s₀` that separates the two families. -/
private theorem key_infinite (F G : Finset (Set ℕ)) (hFG : Disjoint F G) :
    {p : Finset ℕ × Finset (Finset ℕ) | (∀ x ∈ F, p ∈ W_I9_8 x) ∧ ∀ y ∈ G, p ∉ W_I9_8 y}.Infinite := by
  classical
  have hsep : ∀ q : Set ℕ × Set ℕ, ∃ m : ℕ, q.1 ≠ q.2 → ¬ (m ∈ q.1 ↔ m ∈ q.2) := by
    intro q
    by_cases h : q.1 = q.2
    · exact ⟨0, fun h' => absurd h h'⟩
    · obtain ⟨m, hm⟩ : ∃ m, ¬ (m ∈ q.1 ↔ m ∈ q.2) := by
        by_contra hc
        push Not at hc
        exact h (Set.ext hc)
      exact ⟨m, fun _ => hm⟩
  choose sep hsep' using hsep
  obtain ⟨s0, hs0⟩ : ∃ s0 : Finset ℕ, ∀ x ∈ F, ∀ y ∈ G, x ∩ (s0 : Set ℕ) ≠ y ∩ (s0 : Set ℕ) := by
    refine ⟨(F ×ˢ G).image sep, fun x hx y hy hxy => ?_⟩
    have hne : x ≠ y := by
      rintro rfl
      exact Finset.disjoint_left.mp hFG hx hy
    have hmem : sep (x, y) ∈ (F ×ˢ G).image sep :=
      Finset.mem_image.mpr ⟨(x, y), Finset.mem_product.mpr ⟨hx, hy⟩, rfl⟩
    have hmS : sep (x, y) ∈ (((F ×ˢ G).image sep : Finset ℕ) : Set ℕ) := Finset.mem_coe.mpr hmem
    have h2 := Set.ext_iff.mp hxy (sep (x, y))
    simp only [Set.mem_inter_iff] at h2
    apply hsep' (x, y) hne
    exact ⟨fun h => (h2.mp ⟨h, hmS⟩).1, fun h => (h2.mpr ⟨h, hmS⟩).1⟩
  -- the pairs indexed by `k`
  set A0 : Finset (Finset ℕ) := F.image (fun x => trace x s0) with hA0
  have hW : ∀ k : ℕ, ∀ x ∈ F, (insert k s0, A0 ∪ A0.image (insert k)) ∈ W_I9_8 x := by
    intro k x hx
    have hT : trace x s0 ∈ A0 := Finset.mem_image.mpr ⟨x, hx, rfl⟩
    by_cases hk : k ∈ x
    · refine mem_W.mpr ⟨insert k (trace x s0), ?_, ?_⟩
      · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨trace x s0, hT, rfl⟩)
      · ext m
        simp only [Finset.coe_insert, Set.mem_insert_iff, coe_trace, Set.mem_inter_iff]
        constructor
        · rintro (rfl | ⟨h1, h2⟩)
          · exact ⟨hk, Or.inl rfl⟩
          · exact ⟨h1, Or.inr h2⟩
        · rintro ⟨h1, rfl | h2⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨h1, h2⟩
    · refine mem_W.mpr ⟨trace x s0, Finset.mem_union_left _ hT, ?_⟩
      ext m
      simp only [Finset.coe_insert, Set.mem_insert_iff, coe_trace, Set.mem_inter_iff]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨h1, Or.inr h2⟩
      · rintro ⟨h1, rfl | h2⟩
        · exact absurd h1 hk
        · exact ⟨h1, h2⟩
  have hnot : ∀ k : ℕ, k ∉ s0 → ∀ y ∈ G, (insert k s0, A0 ∪ A0.image (insert k)) ∉ W_I9_8 y := by
    intro k hk y hy hmem
    obtain ⟨t, ht, hte⟩ := mem_W.mp hmem
    obtain ⟨x, hx, hxs⟩ : ∃ x ∈ F, (t : Set ℕ) ∩ (s0 : Set ℕ) = x ∩ (s0 : Set ℕ) := by
      rcases Finset.mem_union.mp ht with h | h
      · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp h
        exact ⟨x, hx, by rw [coe_trace, Set.inter_assoc, Set.inter_self]⟩
      · obtain ⟨a, ha, hat⟩ := Finset.mem_image.mp h
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ha
        subst hat
        refine ⟨x, hx, ?_⟩
        ext m
        simp only [Finset.coe_insert, Set.mem_insert_iff, coe_trace, Set.mem_inter_iff]
        constructor
        · rintro ⟨(rfl | ⟨h1, -⟩), h3⟩
          · exact absurd h3 hk
          · exact ⟨h1, h3⟩
        · rintro ⟨h1, h2⟩
          exact ⟨Or.inr ⟨h1, h2⟩, h2⟩
    have hyt : (t : Set ℕ) ∩ (s0 : Set ℕ) = y ∩ (s0 : Set ℕ) := by
      rw [hte]
      ext m
      simp only [Set.mem_inter_iff, Finset.coe_insert, Set.mem_insert_iff]
      constructor
      · rintro ⟨⟨h1, -⟩, h3⟩
        exact ⟨h1, h3⟩
      · rintro ⟨h1, h3⟩
        exact ⟨⟨h1, Or.inr h3⟩, h3⟩
    exact hs0 x hx y hy (hxs.symm.trans hyt)
  have hK : ((s0 : Finset ℕ) : Set ℕ)ᶜ.Infinite := (Finset.finite_toSet s0).infinite_compl
  have hinj : Set.InjOn (fun k : ℕ => (insert k s0, A0 ∪ A0.image (insert k))) (((s0 : Finset ℕ) : Set ℕ)ᶜ) := by
    intro k hk k' hk' h
    have h1 : insert k s0 = insert k' s0 := congrArg Prod.fst h
    have hmem : k ∈ insert k' s0 := h1 ▸ Finset.mem_insert_self k s0
    rcases Finset.mem_insert.mp hmem with h2 | h2
    · exact h2
    · exact absurd h2 hk
  have himg := (Set.infinite_image_iff hinj).mpr hK
  refine himg.mono ?_
  rintro _ ⟨k, hk, rfl⟩
  exact ⟨fun x hx => hW k x hx, fun y hy => hnot k hk y hy⟩

/-- The pieces are infinite. -/
private theorem piece_infinite (x : Set ℕ) : (piece x).Infinite := by
  have h := key_infinite {x} ∅ (Finset.disjoint_empty_right _)
  have hWx : (W_I9_8 x).Infinite := by
    refine h.mono ?_
    intro p hp
    exact hp.1 x (Finset.mem_singleton_self x)
  unfold piece
  exact (Set.infinite_image_iff (fun _ _ _ _ h => enc_injective h)).mpr hWx

/-! ### The independent family -/

/-- The family `{piece x : x ∈ [ω]^ω}` is independent. -/
private theorem indep_piece : IsIndependentFamily (piece '' infSubsets (Set.univ : Set ℕ)) := by
  classical
  unfold IsIndependentFamily
  refine ⟨?_, ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    exact (mem_infSubsets_nat' _).mpr (piece_infinite x)
  · intro I₀ J₀ hI hJ hdisj
    have hall : ∀ z ∈ ((I₀ : Set (Set ℕ)) ∪ (J₀ : Set (Set ℕ))), ∃ x, x ∈ infSubsets (Set.univ : Set ℕ) ∧ piece x = z := by
      intro z hz
      rcases hz with h | h
      · exact hI h
      · exact hJ h
    choose! f _ hfz using hall
    have hFG : Disjoint (I₀.image f) (J₀.image f) := by
      rw [Finset.disjoint_left]
      intro x hxF hxG
      obtain ⟨z1, hz1, rfl⟩ := Finset.mem_image.mp hxF
      obtain ⟨z2, hz2, hz2e⟩ := Finset.mem_image.mp hxG
      have hz : z1 = z2 := by
        calc z1 = piece (f z1) := (hfz z1 (Or.inl (Finset.mem_coe.mpr hz1))).symm
          _ = piece (f z2) := by rw [hz2e]
          _ = z2 := hfz z2 (Or.inr (Finset.mem_coe.mpr hz2))
      subst hz
      exact Finset.disjoint_left.mp hdisj hz1 hz2
    have key := key_infinite (I₀.image f) (J₀.image f) hFG
    refine Set.Infinite.mono ?_ ((Set.infinite_image_iff (fun _ _ _ _ h => enc_injective h)).mpr key)
    rintro _ ⟨p, hp, rfl⟩
    refine ⟨Set.mem_iInter₂.mpr fun z hz => ?_, Set.mem_iInter₂.mpr fun y hy => ?_⟩
    · have hmem : enc_I9_8 p ∈ piece (f z) := ⟨p, hp.1 (f z) (Finset.mem_image_of_mem f hz), rfl⟩
      rwa [hfz z (Or.inl (Finset.mem_coe.mpr hz))] at hmem
    · intro hmem
      have hmem' : enc_I9_8 p ∈ piece (f y) := by
        rw [hfz y (Or.inr (Finset.mem_coe.mpr hy))]
        exact hmem
      obtain ⟨q, hq, hqe⟩ := hmem'
      have hqp := enc_injective hqe
      exact hp.2 (f y) (Finset.mem_image_of_mem f hy) (by rw [← hqp]; exact hq)

/-! ### Extending to a maximal family -/

/-- The union of a nonempty chain of independent families is independent: a finite part of the union lies in one
member of the chain. -/
private theorem sUnion_indep (c : Set (Set (Set ℕ))) (hc : c ⊆ {J | IsIndependentFamily J})
    (hch : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : IsIndependentFamily (⋃₀ c) := by
  classical
  unfold IsIndependentFamily
  refine ⟨fun z hz => ?_, fun I₀ J₀ hI hJ hdisj => ?_⟩
  · obtain ⟨M, hM, hzM⟩ := Set.mem_sUnion.mp hz
    have hMi : IsIndependentFamily M := hc hM
    unfold IsIndependentFamily at hMi
    exact hMi.1 hzM
  · have hdir : DirectedOn (· ⊆ ·) c := hch.directedOn
    have hsub : ((I₀ ∪ J₀ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ ⋃ i ∈ c, i := by
      rw [← Set.sUnion_eq_biUnion]
      intro z hz
      rcases Finset.mem_union.mp (Finset.mem_coe.mp hz) with h | h
      · exact hI (Finset.mem_coe.mpr h)
      · exact hJ (Finset.mem_coe.mpr h)
    obtain ⟨M, hM, hsM⟩ :=
      DirectedOn.exists_mem_subset_of_finset_subset_biUnion (f := fun i : Set (Set ℕ) => i) hne hdir hsub
    have hMi : IsIndependentFamily M := hc hM
    unfold IsIndependentFamily at hMi
    refine hMi.2 I₀ J₀ ?_ ?_ hdisj
    · intro z hz
      exact hsM (Finset.mem_coe.mpr (Finset.mem_union_left _ (Finset.mem_coe.mp hz)))
    · intro z hz
      exact hsM (Finset.mem_coe.mpr (Finset.mem_union_right _ (Finset.mem_coe.mp hz)))

/-- Every independent family extends to a maximal independent family, by Zorn's lemma. -/
private theorem exists_maximal_extension (I0 : Set (Set ℕ)) (h0 : IsIndependentFamily I0) :
    ∃ M, I0 ⊆ M ∧ IsMaximalIndependentFamily M := by
  obtain ⟨M, hM, hmax⟩ := zorn_subset_nonempty {J : Set (Set ℕ) | IsIndependentFamily J}
    (fun c hc hch hne => ⟨⋃₀ c, sUnion_indep c hc hch hne, fun s hs => Set.subset_sUnion_of_mem hs⟩) I0 h0
  refine ⟨M, hM, ?_⟩
  unfold IsMaximalIndependentFamily
  exact ⟨hmax.prop, fun I' hI' hMI' => le_antisymm (hmax.2 hI' hMI') hMI'⟩

/-! ### The size -/

/-- The set of odd naturals together with the doubles of the elements of `S`. -/
private def oddPlus (S : Set ℕ) : Set ℕ := {m | m % 2 = 1} ∪ (fun n => 2 * n) '' S

private theorem oddPlus_mem (S : Set ℕ) : oddPlus S ∈ infSubsets (Set.univ : Set ℕ) := by
  refine (mem_infSubsets_nat' _).mpr ?_
  refine Set.Infinite.mono (fun m hm => Or.inl hm) ?_
  exact Set.infinite_of_injective_forall_mem (f := fun n : ℕ => 2 * n + 1)
    (fun a b h => by
      have h' : 2 * a + 1 = 2 * b + 1 := h
      omega)
    (fun n => by
      show (2 * n + 1) % 2 = 1
      omega)

private theorem two_mul_mem_oddPlus (S : Set ℕ) (n : ℕ) : 2 * n ∈ oddPlus S ↔ n ∈ S := by
  unfold oddPlus
  constructor
  · rintro (h | ⟨x, hx, hxn⟩)
    · have h' : (2 * n) % 2 = 1 := h
      exact absurd h' (by omega)
    · have h' : 2 * x = 2 * n := hxn
      rwa [show x = n by omega] at hx
  · intro h
    exact Or.inr ⟨n, h, rfl⟩

/-- Halbeisen 9.8. Some maximal independent family of subsets of `ℕ` has cardinality `𝔠`. -/
theorem exists_maximal_independent_family_card_continuum :
    ∃ I : Set (Set ℕ), IsMaximalIndependentFamily I ∧ #I = Cardinal.continuum := by
  obtain ⟨M, hM0, hmax⟩ := exists_maximal_extension _ indep_piece
  refine ⟨M, hmax, le_antisymm ?_ ?_⟩
  · obtain ⟨⟨hMsub, -⟩, -⟩ := hmax
    exact (Cardinal.mk_le_mk_of_subset hMsub).trans mk_infSubsets_le_continuum
  · have hg : Function.Injective (fun S : Set ℕ => (⟨piece (oddPlus S), hM0 ⟨oddPlus S, oddPlus_mem S, rfl⟩⟩ : M)) := by
      intro S T h
      have h1 : piece (oddPlus S) = piece (oddPlus T) := congrArg Subtype.val h
      have h2 : oddPlus S = oddPlus T := piece_injective h1
      ext n
      rw [← two_mul_mem_oddPlus S n, ← two_mul_mem_oddPlus T n, h2]
    calc Cardinal.continuum = #(Set ℕ) := Cardinal.mk_set_nat.symm
      _ ≤ #M := Cardinal.mk_le_of_injective hg

end Halbeisen

end I9_8

section I9_9

/-!
## Halbeisen 9.9: many non-principal ultrafilters on `ω`

The item asserts a lower bound of `2 ^ 𝔠` on the number of free ultrafilters over the naturals. The Lean statement
says that the set of non-principal ultrafilters on `ℕ`, that is the `Ultrafilter ℕ` whose filter lies below
`Filter.cofinite`, has cardinality at least `2 ^ 𝔠` in `Cardinal.{0}`. The claim is unconditional, since the book
asserts it without a hypothesis. The book's argument runs through an independent family of infinite subsets of `ω` of cardinality `𝔠`, which the
preceding item supplies. The proof here does not go through that family. It counts the ultrafilters on `ℕ` with
Mathlib's theorem that an infinite type carries `2 ^ 2 ^ #α` ultrafilters, and then discards the countably many
principal (pure) ultrafilters, leaving the non-principal count. The item has a single claim, and no part of it is
deferred.

Reading choice: "there are `2 ^ 𝔠` pairwise distinct" is taken in its literal form, a family of that many
distinct members, so the statement is the inequality `2 ^ 𝔠 ≤ #(non-principal ultrafilters)`. The reverse
inequality, that there are at most `2 ^ 𝔠` ultrafilters on `ℕ`, is not part of the item and is not stated.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.9. The cardinality of the set of free ultrafilters on the naturals, those whose filter is below
the cofinite filter, is at least `2 ^ 𝔠`. -/
theorem two_pow_continuum_le_card_nonprincipal_ultrafilters :
    (2 : Cardinal.{0}) ^ Cardinal.continuum ≤
      #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} := by
  -- Mathlib counts all ultrafilters on `ℕ` as `2 ^ 2 ^ ℵ₀ = 2 ^ 𝔠`.
  have hU : #(Ultrafilter ℕ) = (2 : Cardinal.{0}) ^ Cardinal.continuum := by
    rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
  -- Every ultrafilter is either non-principal (below the cofinite filter) or pure, so the
  -- non-principal ones together with the countably many pure ones cover all ultrafilters.
  have hsurj : Function.Surjective
      (Sum.elim (fun U : {U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} => U.1)
        (fun n : ℕ => (pure n : Ultrafilter ℕ))) := by
    intro U
    rcases U.le_cofinite_or_eq_pure with h | ⟨a, ha⟩
    · exact ⟨Sum.inl ⟨U, h⟩, rfl⟩
    · exact ⟨Sum.inr a, ha.symm⟩
  have hle : #(Ultrafilter ℕ) ≤
      #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} + Cardinal.aleph0 := by
    calc #(Ultrafilter ℕ)
        ≤ #({U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} ⊕ ℕ) :=
          Cardinal.mk_le_of_surjective hsurj
      _ = #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} + Cardinal.aleph0 := by
          rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  by_contra hlt
  have hlt' : #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} < (2 : Cardinal.{0}) ^ Cardinal.continuum :=
    not_le.mp hlt
  have hc : Cardinal.aleph0 ≤ (2 : Cardinal.{0}) ^ Cardinal.continuum :=
    Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le
  have hsum := Cardinal.add_lt_of_lt hc hlt'
    (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _))
  rw [hU] at hle
  exact absurd (lt_of_le_of_lt hle hsum) (lt_irrefl _)

end Halbeisen

end I9_9

section I9_10

/-!
## Halbeisen 9.10: the maximum of the reaping and dominating numbers is at most the independence number

The item states that the larger of the reaping number `𝔯` and the dominating number `𝔡` is at most the
independence number `𝔦`. All three are glossary definitions of type `Cardinal.{0}`: `reapingNumber`,
`dominatingNumber` and `independenceNumber` are the least cardinalities of, respectively, a reaping family of
infinite subsets of the naturals, a dominating family of functions `ℕ → ℕ`, and a maximal independent family of
infinite subsets of the naturals. The main theorem is stated as the single maximum inequality of the book. The
book's proof establishes two separate inequalities, `𝔯 ≤ 𝔦` and `𝔡 ≤ 𝔦`, and these are also stated here as
theorems, since the maximum inequality follows from them.

No hypothesis is added. The existence of a maximal independent family is a theorem of ZFC, and it is proved
here by Zorn's lemma, so the value `𝔦` is attained by some maximal independent family.

The first inequality is proved from a maximal independent family `𝓘` by taking the family of all sets
`⋂I₀ \ ⋃J₀` for disjoint finite `I₀, J₀ ⊆ 𝓘`; it has cardinality at most that of `𝓘` and no infinite set splits
all of its members. The second is proved by showing that a family of fewer than `𝔡` infinite sets is never
maximal independent: such a family can be extended by a set that splits each of its finite Boolean
combinations, and the splitting set is built from a family of functions that is not dominating. The
preliminary fact that every maximal independent family is infinite is proved by splitting the finitely many
atoms of a finite family.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Independent families: preliminaries -/

/-- The points lying in every member of the finite family `I₀` and in no member of `J₀`. -/
private def indSet_I9_10 (I₀ J₀ : Finset (Set ℕ)) : Set ℕ :=
  (⋂ x ∈ I₀, x) ∩ ⋂ y ∈ J₀, yᶜ

private lemma isIndependent_empty_I9_10 : IsIndependentFamily (∅ : Set (Set ℕ)) := by
  refine ⟨Set.empty_subset _, fun I₀ J₀ h1 h2 _ => ?_⟩
  have e1 : I₀ = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 h1)
  have e2 : J₀ = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 h2)
  subst e1 e2
  simp
  exact Set.infinite_univ

private lemma isIndependent_sUnion_I9_10 {c : Set (Set (Set ℕ))} (hc : ∀ I ∈ c, IsIndependentFamily I)
    (hch : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : IsIndependentFamily (⋃₀ c) := by
  refine ⟨fun x hx => ?_, fun I₀ J₀ h1 h2 hd => ?_⟩
  · obtain ⟨I, hI, hxI⟩ := Set.mem_sUnion.1 hx
    exact (hc I hI).1 hxI
  · classical
    have hU : ((I₀ ∪ J₀ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ ⋃ i ∈ c, i := by
      intro x hx
      rw [Finset.coe_union, Set.mem_union] at hx
      rcases hx with hx | hx
      · obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 (h1 hx)
        exact Set.mem_iUnion₂.2 ⟨s, hs, hxs⟩
      · obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 (h2 hx)
        exact Set.mem_iUnion₂.2 ⟨s, hs, hxs⟩
    obtain ⟨M, hM, hsub⟩ :=
      DirectedOn.exists_mem_subset_of_finset_subset_biUnion (f := fun i : Set (Set ℕ) => i) hne
        hch.directedOn hU
    have h1M : (I₀ : Set (Set ℕ)) ⊆ M := fun x hx =>
      hsub (Finset.mem_coe.2 (Finset.mem_union_left _ (Finset.mem_coe.1 hx)))
    have h2M : (J₀ : Set (Set ℕ)) ⊆ M := fun x hx =>
      hsub (Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 hx)))
    exact (hc M hM).2 I₀ J₀ h1M h2M hd

/-- Zorn's lemma: some maximal independent family exists. -/
private lemma exists_maximalIndependent_I9_10 : ∃ I : Set (Set ℕ), IsMaximalIndependentFamily I := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {I : Set (Set ℕ) | IsIndependentFamily I}
    (fun c hc hch hne => ⟨⋃₀ c, isIndependent_sUnion_I9_10 (fun I hI => hc hI) hch hne,
      fun s hs => Set.subset_sUnion_of_mem hs⟩)
    ∅ isIndependent_empty_I9_10
  exact ⟨m, hm.prop, fun I' hI' hsub => Set.Subset.antisymm (hm.2 hI' hsub) hsub⟩

/-- Membership in `indSet`: a point lies in every member of `I₀` and in no member of `J₀`. -/
private lemma mem_indSet_I9_10 {I₀ J₀ : Finset (Set ℕ)} {x : ℕ} :
    x ∈ indSet_I9_10 I₀ J₀ ↔ (∀ y ∈ I₀, x ∈ y) ∧ ∀ y ∈ J₀, x ∉ y := by
  simp [indSet_I9_10]

/-- A finite independent family is extended by a new set, which is then not in the family. The points of each
atom (a Boolean combination of the finitely many members) are split by one infinite set. -/
private lemma exists_insert_of_finite_I9_10 {I : Set (Set ℕ)} (hI : IsIndependentFamily I) (hfin : I.Finite) :
    ∃ Y : Set ℕ, Y ∉ I ∧ IsIndependentFamily (insert Y I) := by
  classical
  set Ifin : Finset (Set ℕ) := hfin.toFinset with hIfin_def
  have hmem : ∀ y, y ∈ Ifin ↔ y ∈ I := fun y => by simp [Ifin]
  set A : Finset (Set ℕ) → Set ℕ := fun S => indSet_I9_10 S (Ifin \ S) with hA_def
  have hAinf : ∀ S ⊆ Ifin, (A S).Infinite := by
    intro S hS
    exact hI.2 S (Ifin \ S) (fun x hx => (hmem x).1 (hS (Finset.mem_coe.1 hx)))
      (fun x hx => (hmem x).1 (Finset.sdiff_subset (Finset.mem_coe.1 hx)))
      Finset.disjoint_sdiff
  have hsplit : ∀ S : Finset (Set ℕ), S ⊆ Ifin → ∃ x : Set ℕ, x ⊆ A S ∧ Splits x (A S) :=
    fun S hS => exists_subset_splits_of_infinite (hAinf S hS)
  choose! P hPA hPs using hsplit
  set Y : Set ℕ := ⋃ S ∈ Ifin.powerset, P S with hY_def
  -- a point of an atom lies in exactly the members of the atom's index set
  have hatom_mem : ∀ S ⊆ Ifin, ∀ x ∈ A S, ∀ y ∈ S, x ∈ y := by
    intro S _ x hx y hy
    exact (mem_indSet_I9_10.1 hx).1 y hy
  have hatom_not : ∀ S ⊆ Ifin, ∀ x ∈ A S, ∀ y ∈ Ifin, y ∉ S → x ∉ y := by
    intro S _ x hx y hy hyS
    exact (mem_indSet_I9_10.1 hx).2 y (Finset.mem_sdiff.2 ⟨hy, hyS⟩)
  have hatom_eq : ∀ S ⊆ Ifin, ∀ T ⊆ Ifin, ∀ x ∈ A S, x ∈ A T → S = T := by
    intro S hS T hT x hxS hxT
    ext y
    constructor
    · intro hy
      by_contra hyT
      exact hatom_not T hT x hxT y (hS hy) hyT (hatom_mem S hS x hxS y hy)
    · intro hy
      by_contra hyS
      exact hatom_not S hS x hxS y (hT hy) hyS (hatom_mem T hT x hxT y hy)
  have hPsub : ∀ S ⊆ Ifin, P S ⊆ Y := by
    intro S hS z hz
    exact Set.mem_iUnion₂.2 ⟨S, Finset.mem_powerset.2 hS, hz⟩
  have hYatom : ∀ S ⊆ Ifin, Y ∩ A S = P S := by
    intro S hS
    ext z
    constructor
    · rintro ⟨hzY, hzA⟩
      obtain ⟨T, hT, hzT⟩ := Set.mem_iUnion₂.1 hzY
      have hTS : T ⊆ Ifin := Finset.mem_powerset.1 hT
      have hzAT : z ∈ A T := hPA T hTS hzT
      have : T = S := hatom_eq T hTS S hS z hzAT hzA
      exact this ▸ hzT
    · intro hz
      exact ⟨hPsub S hS hz, hPA S hS hz⟩
  have hPinf : ∀ S ⊆ Ifin, (P S).Infinite := by
    intro S hS
    have h := (hPs S hS).1
    rwa [Set.inter_comm, Set.inter_eq_left.2 (hPA S hS)] at h
  have hYinf : Y.Infinite :=
    (hPinf ∅ (Finset.empty_subset _)).mono (hPsub ∅ (Finset.empty_subset _))
  -- the atom of a point
  have hxatom : ∀ x : ℕ, x ∈ A (Ifin.filter (fun y => x ∈ y)) := by
    intro x
    refine mem_indSet_I9_10.2 ⟨fun y hy => ?_, fun y hy hxy => ?_⟩
    · exact (Finset.mem_filter.1 hy).2
    · exact (Finset.mem_sdiff.1 hy).2 (Finset.mem_filter.2 ⟨(Finset.mem_sdiff.1 hy).1, hxy⟩)
  have hYnot : Y ∉ I := by
    intro hYI
    have hS : ({Y} : Finset (Set ℕ)) ⊆ Ifin :=
      Finset.singleton_subset_iff.2 ((hmem Y).2 hYI)
    have h2 : A {Y} ⊆ Y := fun z hz => (mem_indSet_I9_10.1 hz).1 Y (Finset.mem_singleton_self Y)
    have hPeq : P {Y} = A {Y} := (hYatom {Y} hS).symm.trans (Set.inter_eq_right.2 h2)
    have hd := (hPs {Y} hS).2
    rw [hPeq, Set.sdiff_self] at hd
    exact hd Set.finite_empty
  refine ⟨Y, hYnot, ?_, ?_⟩
  · intro z hz
    rcases Set.mem_insert_iff.1 hz with rfl | hz
    · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hYinf⟩
    · exact hI.1 hz
  · intro I₀ J₀ h1 h2 hd
    by_cases hYI₀ : Y ∈ I₀
    · -- the new set occurs positively
      have hYJ₀ : Y ∉ J₀ := fun h => Finset.disjoint_left.1 hd hYI₀ h
      have hE : ∀ y ∈ I₀.erase Y, y ∈ I := by
        intro y hy
        obtain ⟨hyY, hyI₀⟩ := Finset.mem_erase.1 hy
        rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hyI₀)) with h | h
        · exact absurd h hyY
        · exact h
      have hJ : ∀ y ∈ J₀, y ∈ I := by
        intro y hy
        rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
        · exact absurd (h ▸ hy) hYJ₀
        · exact h
      have hWinf : (indSet_I9_10 (I₀.erase Y) J₀).Infinite :=
        hI.2 (I₀.erase Y) J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJ y (Finset.mem_coe.1 hy))
          (Finset.disjoint_of_subset_left (Finset.erase_subset _ _) hd)
      obtain ⟨x, hx⟩ := hWinf.nonempty
      have hx' := mem_indSet_I9_10.1 hx
      have hAS : A (Ifin.filter (fun y => x ∈ y)) ⊆ indSet_I9_10 (I₀.erase Y) J₀ := by
        intro z hz
        rw [mem_indSet_I9_10]
        constructor
        · intro y hy
          exact hatom_mem (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) z hz y
            (Finset.mem_filter.2 ⟨(hmem y).2 (hE y hy), hx'.1 y hy⟩)
        · intro y hy hzy
          exact hatom_not (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) z hz y ((hmem y).2 (hJ y hy))
            (fun hyS => hx'.2 y hy (Finset.mem_filter.1 hyS).2) hzy
      refine Set.Infinite.mono ?_ (hPinf (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _))
      intro z hz
      have hzA := hPA (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) hz
      have hzW := mem_indSet_I9_10.1 (hAS hzA)
      apply mem_indSet_I9_10.2
      refine ⟨fun y hy => ?_, fun y hy => ?_⟩
      · by_cases hyY : y = Y
        · subst hyY
          exact hPsub (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) hz
        · exact hzW.1 y (Finset.mem_erase.2 ⟨hyY, hy⟩)
      · exact hzW.2 y hy
    · by_cases hYJ₀ : Y ∈ J₀
      · -- the new set occurs negatively
        have hE : ∀ y ∈ I₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hYI₀
          · exact h
        have hJE : ∀ y ∈ J₀.erase Y, y ∈ I := by
          intro y hy
          obtain ⟨hyY, hyJ₀⟩ := Finset.mem_erase.1 hy
          rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hyJ₀)) with h | h
          · exact absurd h hyY
          · exact h
        have hWinf : (indSet_I9_10 I₀ (J₀.erase Y)).Infinite :=
          hI.2 I₀ (J₀.erase Y) (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy))
            (Finset.disjoint_of_subset_right (Finset.erase_subset _ _) hd)
        obtain ⟨x, hx⟩ := hWinf.nonempty
        have hx' := mem_indSet_I9_10.1 hx
        have hAS : A (Ifin.filter (fun y => x ∈ y)) ⊆ indSet_I9_10 I₀ (J₀.erase Y) := by
          intro z hz
          rw [mem_indSet_I9_10]
          constructor
          · intro y hy
            exact hatom_mem (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) z hz y
              (Finset.mem_filter.2 ⟨(hmem y).2 (hE y hy), hx'.1 y hy⟩)
          · intro y hy hzy
            exact hatom_not (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) z hz y ((hmem y).2 (hJE y hy))
              (fun hyS => hx'.2 y hy (Finset.mem_filter.1 hyS).2) hzy
        refine Set.Infinite.mono ?_ (hPs (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _)).2
        intro z hz
        have hzA := hz.1
        have hzP : z ∉ P _ := hz.2
        have hzW := mem_indSet_I9_10.1 (hAS hzA)
        apply mem_indSet_I9_10.2
        refine ⟨fun y hy => hzW.1 y hy, fun y hy hzy => ?_⟩
        by_cases hyY : y = Y
        · subst hyY
          exact hzP (by rw [← hYatom (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _)]; exact ⟨hzy, hzA⟩)
        · exact hzW.2 y (Finset.mem_erase.2 ⟨hyY, hy⟩) hzy
      · -- the new set does not occur
        have hE : ∀ y ∈ I₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hYI₀
          · exact h
        have hJE : ∀ y ∈ J₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hYJ₀
          · exact h
        exact hI.2 I₀ J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJE y (Finset.mem_coe.1 hy)) hd

/-- A maximal independent family is infinite. -/
private lemma maximal_infinite_I9_10 {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) : I.Infinite := by
  intro hfin
  obtain ⟨Y, hYnot, hind⟩ := exists_insert_of_finite_I9_10 hI.1 hfin
  have heq := hI.2 (insert Y I) hind (Set.subset_insert Y I)
  exact hYnot (by rw [← heq]; exact Set.mem_insert Y I)

/-- Lifting a finite subfamily of `I` to a finset of sets. -/
private def finLift_I9_10 (I : Set (Set ℕ)) (t : Finset I) : Finset (Set ℕ) :=
  t.map (Function.Embedding.subtype _)

private lemma finLift_subset_I9_10 (I : Set (Set ℕ)) (t : Finset I) : (finLift_I9_10 I t : Set (Set ℕ)) ⊆ I := by
  intro y hy
  obtain ⟨a, _, rfl⟩ := Finset.mem_map.1 (Finset.mem_coe.1 hy)
  exact a.2

private lemma finset_lift_I9_10 {I : Set (Set ℕ)} (s : Finset (Set ℕ)) (hs : (s : Set (Set ℕ)) ⊆ I) :
    ∃ t : Finset I, finLift_I9_10 I t = s := by
  classical
  refine ⟨s.subtype (· ∈ I), ?_⟩
  unfold finLift_I9_10
  rw [Finset.subtype_map]
  exact Finset.filter_true_of_mem (fun y hy => hs (Finset.mem_coe.2 hy))

private lemma card_finset_pairs_I9_10 {I : Set (Set ℕ)} (hinf : I.Infinite) :
    #(Finset I × Finset I) ≤ #I := by
  have : Infinite I := hinf.to_subtype
  rw [Cardinal.mk_prod, Cardinal.mk_finset_of_infinite]
  simp only [Cardinal.lift_id]
  exact le_of_eq (Cardinal.mul_eq_self (Cardinal.aleph0_le_mk I))

/-- The reaping inequality for a maximal independent family: the sets `⋂I₀ \ ⋃J₀` for disjoint finite
subfamilies of `I` form a reaping family of cardinality at most that of `I`. -/
private lemma reaping_le_of_maximal_I9_10 {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) :
    reapingNumber ≤ #I := by
  classical
  have hinf := maximal_infinite_I9_10 hI
  set R : Set (Set ℕ) := {y | ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I ∧
    (J₀ : Set (Set ℕ)) ⊆ I ∧ Disjoint I₀ J₀ ∧ y = indSet_I9_10 I₀ J₀} with hR_def
  have hRsub : ∀ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I → (J₀ : Set (Set ℕ)) ⊆ I →
      Disjoint I₀ J₀ → indSet_I9_10 I₀ J₀ ∈ R := fun I₀ J₀ h1 h2 hd => ⟨I₀, J₀, h1, h2, hd, rfl⟩
  have hRinf : ∀ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I → (J₀ : Set (Set ℕ)) ⊆ I →
      Disjoint I₀ J₀ → (indSet_I9_10 I₀ J₀).Infinite :=
    fun I₀ J₀ h1 h2 hd => hI.1.2 I₀ J₀ h1 h2 hd
  -- cardinality
  let D := {p : Finset I × Finset I // Disjoint (finLift_I9_10 I p.1) (finLift_I9_10 I p.2)}
  let g : D → Set ℕ := fun p => indSet_I9_10 (finLift_I9_10 I p.1.1) (finLift_I9_10 I p.1.2)
  have hsub : R ⊆ Set.range g := by
    rintro y ⟨I₀, J₀, h1, h2, hd, rfl⟩
    obtain ⟨t1, ht1⟩ := finset_lift_I9_10 I₀ h1
    obtain ⟨t2, ht2⟩ := finset_lift_I9_10 J₀ h2
    refine ⟨⟨(t1, t2), ?_⟩, ?_⟩
    · show Disjoint (finLift_I9_10 I t1) (finLift_I9_10 I t2)
      rw [ht1, ht2]
      exact hd
    · show indSet_I9_10 (finLift_I9_10 I t1) (finLift_I9_10 I t2) = indSet_I9_10 I₀ J₀
      rw [ht1, ht2]
  have hRcard : #R ≤ #I :=
    calc #R ≤ #(Set.range g) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #D := Cardinal.mk_range_le
      _ ≤ #(Finset I × Finset I) := Cardinal.mk_subtype_le _
      _ ≤ #I := card_finset_pairs_I9_10 hinf
  refine le_trans (reapingNumber_le_of_witness ⟨?_, ?_⟩) hRcard
  · intro y hy
    obtain ⟨I₀, J₀, h1, h2, hd, rfl⟩ := hy
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hRinf I₀ J₀ h1 h2 hd⟩
  · rintro ⟨x, hx, hspl⟩
    have hxinf : x.Infinite := ((mem_infSubsets_nat _ _).1 hx).2
    by_cases hxI : x ∈ I
    · have hy := hRsub {x} ∅ (by rw [Finset.coe_singleton]; exact Set.singleton_subset_iff.2 hxI)
        (by simp) (Finset.disjoint_empty_right _)
      obtain ⟨z, hz1, hz2⟩ := (hspl _ hy).2.nonempty
      exact hz2 ((mem_indSet_I9_10.1 hz1).1 x (Finset.mem_singleton_self x))
    · have hnot : ¬ IsIndependentFamily (insert x I) := by
        intro hind
        have heq := hI.2 (insert x I) hind (Set.subset_insert x I)
        exact hxI (by rw [← heq]; exact Set.mem_insert x I)
      have hfail : ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ insert x I ∧
          (J₀ : Set (Set ℕ)) ⊆ insert x I ∧ Disjoint I₀ J₀ ∧ ¬ (indSet_I9_10 I₀ J₀).Infinite := by
        by_contra hcon
        refine hnot ⟨fun z hz => ?_, fun I₀ J₀ h1 h2 hd => ?_⟩
        · rcases Set.mem_insert_iff.1 hz with rfl | hz
          · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hxinf⟩
          · exact hI.1.1 hz
        · by_contra hinf
          exact hcon ⟨I₀, J₀, h1, h2, hd, hinf⟩
      obtain ⟨I₀, J₀, h1, h2, hd, hni⟩ := hfail
      by_cases hxI₀ : x ∈ I₀
      · have hE : ∀ y ∈ I₀.erase x, y ∈ I := by
          intro y hy
          obtain ⟨hyx, hyI₀⟩ := Finset.mem_erase.1 hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hyI₀)) with h | h
          · exact absurd h hyx
          · exact h
        have hJ : ∀ y ∈ J₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) (Finset.disjoint_left.1 hd hxI₀)
          · exact h
        have hW := hRsub (I₀.erase x) J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJ y (Finset.mem_coe.1 hy))
          (Finset.disjoint_of_subset_left (Finset.erase_subset _ _) hd)
        apply hni
        refine Set.Infinite.mono ?_ ((hspl _ hW).1)
        intro z hz
        obtain ⟨hzW, hzx⟩ := hz
        have hzW' := mem_indSet_I9_10.1 hzW
        rw [mem_indSet_I9_10]
        refine ⟨fun y hy => ?_, fun y hy => hzW'.2 y hy⟩
        by_cases hyx : y = x
        · subst hyx
          exact hzx
        · exact hzW'.1 y (Finset.mem_erase.2 ⟨hyx, hy⟩)
      · have hE : ∀ y ∈ I₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hxI₀
          · exact h
        by_cases hxJ₀ : x ∈ J₀
        · have hJE : ∀ y ∈ J₀.erase x, y ∈ I := by
            intro y hy
            obtain ⟨hyx, hyJ₀⟩ := Finset.mem_erase.1 hy
            rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hyJ₀)) with h | h
            · exact absurd h hyx
            · exact h
          have hW := hRsub I₀ (J₀.erase x) (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy))
            (Finset.disjoint_of_subset_right (Finset.erase_subset _ _) hd)
          apply hni
          refine Set.Infinite.mono ?_ ((hspl _ hW).2)
          intro z hz
          obtain ⟨hzW, hzx⟩ := hz
          have hzW' := mem_indSet_I9_10.1 hzW
          rw [mem_indSet_I9_10]
          refine ⟨fun y hy => hzW'.1 y hy, fun y hy hzy => ?_⟩
          by_cases hyx : y = x
          · subst hyx
            exact hzx hzy
          · exact hzW'.2 y (Finset.mem_erase.2 ⟨hyx, hy⟩) hzy
        · have hJ : ∀ y ∈ J₀, y ∈ I := by
            intro y hy
            rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
            · exact absurd (h ▸ hy) hxJ₀
            · exact h
          exact hni (hI.1.2 I₀ J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJ y (Finset.mem_coe.1 hy)) hd)

/-- Some maximal independent family attains the independence number. -/
private lemma exists_maximal_card_eq_independenceNumber_I9_10 :
    ∃ J : Set (Set ℕ), IsMaximalIndependentFamily J ∧ #J = independenceNumber := by
  obtain ⟨I, hI⟩ := exists_maximalIndependent_I9_10
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ J : Set (Set ℕ), IsMaximalIndependentFamily J ∧ #J = κ} :=
    ⟨#I, I, hI, rfl⟩
  obtain ⟨J, hJ, hJeq⟩ := csInf_mem hne
  exact ⟨J, hJ, hJeq⟩

/-! ### Splitting by a dominating argument -/

/-- The set `S` or its complement, selected by the bit `b`. -/
private def side (S : Set ℕ) (b : Bool) : Set ℕ := if b then Sᶜ else S

private lemma mem_side_false {S : Set ℕ} {x : ℕ} (h : x ∈ side S false) : x ∈ S := by
  simpa [side] using h

private lemma mem_side_true {S : Set ℕ} {x : ℕ} (h : x ∈ side S true) : x ∉ S := by
  simpa [side] using h

/-- The first `n` cylinder sets of the pattern `g` along the sequence `X`. -/
private def Cset (X : ℕ → Set ℕ) (g : ℕ → Bool) (n : ℕ) : Set ℕ :=
  ⋂ k ∈ Finset.range n, side (X k) (g k)

private lemma Cset_anti (X : ℕ → Set ℕ) (g : ℕ → Bool) {n m : ℕ} (h : n ≤ m) :
    Cset X g m ⊆ Cset X g n := by
  intro x hx
  refine Set.mem_iInter₂.2 fun k hk => ?_
  exact Set.mem_iInter₂.1 hx k (Finset.mem_range.2 (lt_of_lt_of_le (Finset.mem_range.1 hk) h))

/-- A point of the cylinder of length `M` lies in the atom-combination prescribed by the pattern. -/
private lemma mem_indSet_of_Cset {I₁ J₁ : Finset (Set ℕ)} {X : ℕ → Set ℕ} {M : ℕ} {g : ℕ → Bool}
    {z : ℕ} (hdis : Disjoint I₁ J₁)
    (hM : ∀ k, (X k ∈ I₁ ∨ X k ∈ J₁) → k < M)
    (hg : ∀ k < M, (g k = true ↔ X k ∈ J₁))
    (hz1 : ∀ y ∈ I₁, y ∉ Set.range X → z ∈ y) (hz2 : ∀ y ∈ J₁, y ∉ Set.range X → z ∉ y)
    (hzC : z ∈ Cset X g M) : z ∈ indSet_I9_10 I₁ J₁ := by
  have key : ∀ k < M, (g k = false → z ∈ X k) ∧ (g k = true → z ∉ X k) := by
    intro k hk
    have h := Set.mem_iInter₂.1 hzC k (Finset.mem_range.2 hk)
    unfold side at h
    constructor
    · intro hgk
      rw [hgk] at h
      simpa using h
    · intro hgk
      rw [hgk] at h
      simpa using h
  rw [mem_indSet_I9_10]
  constructor
  · intro y hy
    by_cases hr : y ∈ Set.range X
    · obtain ⟨k, rfl⟩ := hr
      have hk := hM k (Or.inl hy)
      have hgk : g k = false := by
        cases h : g k
        · rfl
        · exact absurd ((hg k hk).1 h) (Finset.disjoint_left.1 hdis hy)
      exact (key k hk).1 hgk
    · exact hz1 y hy hr
  · intro y hy hzy
    by_cases hr : y ∈ Set.range X
    · obtain ⟨k, rfl⟩ := hr
      have hk := hM k (Or.inr hy)
      exact (key k hk).2 ((hg k hk).2 hy) hzy
    · exact hz2 y hy hr hzy

/-- The family of finite Boolean combinations of the members of `I` other than the `X n`. -/
private def famSet (I : Set (Set ℕ)) (X : ℕ → Set ℕ) : Set (Set ℕ) :=
  {A | ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I \ Set.range X ∧
    (J₀ : Set (Set ℕ)) ⊆ I \ Set.range X ∧ Disjoint I₀ J₀ ∧ A = indSet_I9_10 I₀ J₀}

/-- A family of Boolean combinations of the members of `I` has cardinality at most `#I`. -/
private lemma card_indSet_le {I : Set (Set ℕ)} (hinf : I.Infinite) {S : Set (Set ℕ)}
    (hS : ∀ A ∈ S, ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I ∧ (J₀ : Set (Set ℕ)) ⊆ I ∧
      A = indSet_I9_10 I₀ J₀) :
    #S ≤ #I := by
  classical
  let g : Finset I × Finset I → Set ℕ := fun p => indSet_I9_10 (finLift_I9_10 I p.1) (finLift_I9_10 I p.2)
  have hsub : S ⊆ Set.range g := by
    intro A hA
    obtain ⟨I₀, J₀, h1, h2, rfl⟩ := hS A hA
    obtain ⟨t1, ht1⟩ := finset_lift_I9_10 I₀ h1
    obtain ⟨t2, ht2⟩ := finset_lift_I9_10 J₀ h2
    refine ⟨(t1, t2), ?_⟩
    show indSet_I9_10 (finLift_I9_10 I t1) (finLift_I9_10 I t2) = indSet_I9_10 I₀ J₀
    rw [ht1, ht2]
  calc #S ≤ #(Set.range g) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #(Finset I × Finset I) := Cardinal.mk_range_le
    _ ≤ #I := card_finset_pairs_I9_10 hinf

private lemma card_famSet_lt {I : Set (Set ℕ)} (hinf : I.Infinite) (X : ℕ → Set ℕ)
    {κ : Cardinal.{0}} (hκ : #I < κ) : #(famSet I X) < κ := by
  refine lt_of_le_of_lt (card_indSet_le hinf ?_) hκ
  intro A hA
  obtain ⟨I₀, J₀, h1, h2, _, rfl⟩ := hA
  exact ⟨I₀, J₀, h1.trans Set.sdiff_subset, h2.trans Set.sdiff_subset, rfl⟩

/-- Every member of `famSet I X` meets every cylinder infinitely. -/
private lemma fam_inter_infinite {I : Set (Set ℕ)} (hI : IsIndependentFamily I) {X : ℕ → Set ℕ}
    (hXinj : Function.Injective X) (hXI : ∀ n, X n ∈ I) {A : Set ℕ} (hA : A ∈ famSet I X)
    (g : ℕ → Bool) (n : ℕ) : (A ∩ Cset X g n).Infinite := by
  classical
  obtain ⟨I₀, J₀, h1, h2, hd, rfl⟩ := hA
  have hI₀ : ∀ y ∈ I₀, y ∈ I ∧ y ∉ Set.range X := fun y hy => h1 (Finset.mem_coe.2 hy)
  have hJ₀ : ∀ y ∈ J₀, y ∈ I ∧ y ∉ Set.range X := fun y hy => h2 (Finset.mem_coe.2 hy)
  set P := (Finset.range n).filter (fun k => g k = false) with hP
  set Q := (Finset.range n).filter (fun k => g k = true) with hQ
  have hdis : Disjoint (I₀ ∪ P.image X) (J₀ ∪ Q.image X) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    rcases Finset.mem_union.1 ha with ha | ha <;> rcases Finset.mem_union.1 hb with hb | hb
    · exact Finset.disjoint_left.1 hd ha hb
    · obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hb
      exact (hI₀ _ ha).2 ⟨j, rfl⟩
    · obtain ⟨k, _, rfl⟩ := Finset.mem_image.1 ha
      exact (hJ₀ _ hb).2 ⟨k, rfl⟩
    · obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 ha
      obtain ⟨j, hj, hjk⟩ := Finset.mem_image.1 hb
      have hjk' : j = k := hXinj hjk
      subst hjk'
      have e1 : g j = false := (Finset.mem_filter.1 hk).2
      have e2 : g j = true := (Finset.mem_filter.1 hj).2
      rw [e1] at e2
      exact absurd e2 (by decide)
  have hsubI : ((I₀ ∪ P.image X : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
    intro y hy
    rcases Finset.mem_union.1 (Finset.mem_coe.1 hy) with hy | hy
    · exact (hI₀ y hy).1
    · obtain ⟨k, _, rfl⟩ := Finset.mem_image.1 hy
      exact hXI k
  have hsubJ : ((J₀ ∪ Q.image X : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
    intro y hy
    rcases Finset.mem_union.1 (Finset.mem_coe.1 hy) with hy | hy
    · exact (hJ₀ y hy).1
    · obtain ⟨k, _, rfl⟩ := Finset.mem_image.1 hy
      exact hXI k
  have hfin := hI.2 (I₀ ∪ P.image X) (J₀ ∪ Q.image X) hsubI hsubJ hdis
  refine Set.Infinite.mono ?_ hfin
  intro x hx
  have hx' := mem_indSet_I9_10.1 hx
  refine ⟨mem_indSet_I9_10.2 ⟨fun y hy => hx'.1 y (Finset.mem_union_left _ hy),
    fun y hy => hx'.2 y (Finset.mem_union_left _ hy)⟩, ?_⟩
  refine Set.mem_iInter₂.2 fun k hk => ?_
  cases hgk : g k with
  | false =>
    have hmem : X k ∈ I₀ ∪ P.image X :=
      Finset.mem_union_right _ (Finset.mem_image.2 ⟨k, Finset.mem_filter.2 ⟨hk, hgk⟩, rfl⟩)
    simpa [side] using hx'.1 (X k) hmem
  | true =>
    have hmem : X k ∈ J₀ ∪ Q.image X :=
      Finset.mem_union_right _ (Finset.mem_image.2 ⟨k, Finset.mem_filter.2 ⟨hk, hgk⟩, rfl⟩)
    simpa [side] using hx'.2 (X k) hmem

/-- The claim of the book: a family of fewer than `𝔡` sets, each meeting every cylinder infinitely, is met
infinitely often by a single set `Y` that is almost contained in every cylinder. -/
private lemma claim_aux {C : ℕ → Set ℕ} {F : Set (Set ℕ)} (hF : #F < dominatingNumber)
    (hdec : ∀ n m, n ≤ m → C m ⊆ C n) (hC : ∀ A ∈ F, ∀ n, (A ∩ C n).Infinite) :
    ∃ Y : Set ℕ, (∀ n, AlmostSubset Y (C n)) ∧ ∀ A ∈ F, (A ∩ Y).Infinite := by
  classical
  have hex : ∀ A ∈ F, ∀ n : ℕ, ∃ x : ℕ, x ∈ A ∩ C n ∧ n ≤ x := by
    intro A hA n
    obtain ⟨x, hx, hnx⟩ := (hC A hA n).exists_gt n
    exact ⟨x, hx, hnx.le⟩
  choose! f hf1 hf2 using hex
  have hnd : ¬ IsDominatingFamily (Set.range (fun A : F => f (A : Set ℕ))) := by
    intro hD
    have h1 := dominatingNumber_le_of_witness hD
    have h2 : #(Set.range (fun A : F => f (A : Set ℕ))) ≤ #F := Cardinal.mk_range_le
    exact absurd (h1.trans h2) (not_le.2 hF)
  have hh : ∃ h : ℕ → ℕ, ∀ A ∈ F, ∀ n0 : ℕ, ∃ k, n0 ≤ k ∧ f A k ≤ h k := by
    unfold IsDominatingFamily at hnd
    simp only [not_forall, not_exists, not_and] at hnd
    obtain ⟨h, hh⟩ := hnd
    refine ⟨h, fun A hA n0 => ?_⟩
    by_contra hcon
    refine hh (f A) ⟨⟨A, hA⟩, rfl⟩ ⟨n0, fun k hk => ?_⟩
    by_contra hlt
    exact hcon ⟨k, hk, not_lt.1 hlt⟩
  obtain ⟨h, hh⟩ := hh
  refine ⟨{x | ∃ n, x ∈ C n ∧ x < h n + 1}, fun m => ?_, fun A hA => ?_⟩
  · unfold AlmostSubset
    apply (Set.finite_Iio (∑ n ∈ Finset.range m, (h n + 1))).subset
    rintro x ⟨⟨n, hxn, hxlt⟩, hxC⟩
    show x < ∑ n ∈ Finset.range m, (h n + 1)
    have hnm : n < m := by
      by_contra hcon
      exact hxC (hdec m n (not_lt.1 hcon) hxn)
    calc x < h n + 1 := hxlt
      _ ≤ ∑ j ∈ Finset.range m, (h j + 1) :=
        Finset.single_le_sum (f := fun j => h j + 1) (fun _ _ => Nat.zero_le _)
          (Finset.mem_range.2 hnm)
  · refine Set.infinite_of_forall_exists_gt fun a => ?_
    obtain ⟨k, hk, hfk⟩ := hh A hA (a + 1)
    have hmem := hf1 A hA k
    have hk' := hf2 A hA k
    exact ⟨f A k, ⟨hmem.1, k, hmem.2, by omega⟩, by omega⟩

/-- For each bit pattern, a set almost contained in all cylinders and meeting every member of `famSet`. -/
private lemma exists_Y {I : Set (Set ℕ)} (hI : IsIndependentFamily I) (hinf : I.Infinite)
    {X : ℕ → Set ℕ} (hXinj : Function.Injective X) (hXI : ∀ n, X n ∈ I)
    (hd : #I < dominatingNumber) (g : ℕ → Bool) :
    ∃ Y : Set ℕ, (∀ n, AlmostSubset Y (Cset X g n)) ∧ ∀ A ∈ famSet I X, (A ∩ Y).Infinite :=
  claim_aux (card_famSet_lt hinf X hd) (fun _ _ h => Cset_anti X g h)
    (fun _ hA n => fam_inter_infinite hI hXinj hXI hA g n)

/-- Cylinders of two different patterns are disjoint from some level on. -/
private lemma Cset_disjoint {X : ℕ → Set ℕ} {g g' : ℕ → Bool} {k : ℕ} (hk : g k ≠ g' k) :
    Disjoint (Cset X g (k + 1)) (Cset X g' (k + 1)) := by
  have h1 : Cset X g (k + 1) ⊆ side (X k) (g k) := fun x hx =>
    Set.mem_iInter₂.1 hx k (Finset.mem_range.2 (Nat.lt_succ_self k))
  have h2 : Cset X g' (k + 1) ⊆ side (X k) (g' k) := fun x hx =>
    Set.mem_iInter₂.1 hx k (Finset.mem_range.2 (Nat.lt_succ_self k))
  have hdis : Disjoint (side (X k) (g k)) (side (X k) (g' k)) := by
    cases hb : g k <;> cases hc : g' k <;> simp_all [side, disjoint_compl_right, disjoint_compl_left]
  exact Disjoint.mono h1 h2 hdis

/-- Almost disjointness of the sets attached to distinct patterns. -/
private lemma Y_inter_finite {X : ℕ → Set ℕ} {Y : (ℕ → Bool) → Set ℕ}
    (hY1 : ∀ g n, AlmostSubset (Y g) (Cset X g n)) {g g' : ℕ → Bool} (hne : g ≠ g') :
    (Y g ∩ Y g').Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hne
  have hA : (Y g \ Cset X g (k + 1)).Finite := hY1 g (k + 1)
  have hB : (Y g' \ Cset X g' (k + 1)).Finite := hY1 g' (k + 1)
  have hD := Cset_disjoint (X := X) hk
  refine (hA.union hB).subset fun x hx => ?_
  by_cases hC : x ∈ Cset X g (k + 1)
  · by_cases hC' : x ∈ Cset X g' (k + 1)
    · exact absurd hC' (Set.disjoint_left.1 hD hC)
    · exact Or.inr ⟨hx.2, hC'⟩
  · exact Or.inl ⟨hx.1, hC⟩

/-- The pattern of a finite set and a bit: the indicator of the set, flipped by the bit. -/
private def pat_I9_10 (σ : Finset ℕ × Bool) : ℕ → Bool := fun k => xor (decide (k ∈ σ.1)) σ.2

private lemma pat_injective : Function.Injective pat_I9_10 := by
  classical
  rintro ⟨S, b⟩ ⟨T, c⟩ h
  obtain ⟨k0, hk0⟩ := Infinite.exists_notMem_finset (S ∪ T)
  have hS0 : k0 ∉ S := fun hh => hk0 (Finset.mem_union_left _ hh)
  have hT0 : k0 ∉ T := fun hh => hk0 (Finset.mem_union_right _ hh)
  have h0 := congrFun h k0
  simp only [pat_I9_10, hS0, hT0, decide_false] at h0
  have hbc : b = c := by simpa using h0
  subst hbc
  have hST : S = T := by
    ext k
    have hk := congrFun h k
    simp only [pat_I9_10] at hk
    have hbool : ∀ u v : Bool, Bool.xor u b = Bool.xor v b → u = v := by
      intro u v huv
      revert huv
      cases u <;> cases v <;> cases b <;> decide
    have hdec := hbool _ _ hk
    simpa using hdec
  rw [hST]

/-- The set attached to the pattern `σ`, with the sets of patterns earlier in the enumeration removed. -/
private def Yp (Y : (ℕ → Bool) → Set ℕ) (enc : Finset ℕ × Bool → ℕ) (σ : Finset ℕ × Bool) : Set ℕ :=
  Y (pat_I9_10 σ) \ ⋃ τ ∈ {τ : Finset ℕ × Bool | enc τ < enc σ}, Y (pat_I9_10 τ)

private lemma Yp_subset (Y : (ℕ → Bool) → Set ℕ) (enc : Finset ℕ × Bool → ℕ) (σ : Finset ℕ × Bool) :
    Yp Y enc σ ⊆ Y (pat_I9_10 σ) :=
  Set.sdiff_subset

private lemma Yp_not_mem {Y : (ℕ → Bool) → Set ℕ} {enc : Finset ℕ × Bool → ℕ} {σ τ : Finset ℕ × Bool}
    (h : enc τ < enc σ) {x : ℕ} (hx : x ∈ Yp Y enc σ) : x ∉ Y (pat_I9_10 τ) :=
  fun hxτ => hx.2 (Set.mem_iUnion₂.2 ⟨τ, h, hxτ⟩)

private lemma Yp_disjoint {Y : (ℕ → Bool) → Set ℕ} {enc : Finset ℕ × Bool → ℕ}
    (henc : Function.Injective enc) {σ τ : Finset ℕ × Bool} (hne : σ ≠ τ) :
    Disjoint (Yp Y enc σ) (Yp Y enc τ) := by
  rcases lt_or_gt_of_ne (fun h => hne (henc h)) with h | h
  · exact Set.disjoint_left.2 fun x hxσ hxτ => Yp_not_mem h hxτ (Yp_subset Y enc σ hxσ)
  · exact Set.disjoint_left.2 fun x hxσ hxτ => Yp_not_mem h hxσ (Yp_subset Y enc τ hxτ)

/-- Only finitely many earlier patterns, so the set attached to a pattern differs from its own set only by a finite
set. -/
private lemma Yp_fin {Y : (ℕ → Bool) → Set ℕ} {X : ℕ → Set ℕ}
    (hY1 : ∀ g n, AlmostSubset (Y g) (Cset X g n)) {enc : Finset ℕ × Bool → ℕ}
    (henc : Function.Injective enc) (σ : Finset ℕ × Bool) :
    (Y (pat_I9_10 σ) \ Yp Y enc σ).Finite := by
  have hS : {τ : Finset ℕ × Bool | enc τ < enc σ}.Finite :=
    (Set.finite_Iio (enc σ)).preimage henc.injOn
  have hsub : Y (pat_I9_10 σ) \ Yp Y enc σ ⊆
      ⋃ τ ∈ {τ : Finset ℕ × Bool | enc τ < enc σ}, (Y (pat_I9_10 σ) ∩ Y (pat_I9_10 τ)) := by
    intro x hx
    obtain ⟨hxY, hxn⟩ := hx
    have hxU : x ∈ ⋃ τ ∈ {τ : Finset ℕ × Bool | enc τ < enc σ}, Y (pat_I9_10 τ) := by
      by_contra hc
      exact hxn ⟨hxY, hc⟩
    obtain ⟨τ, hτ, hxτ⟩ := Set.mem_iUnion₂.1 hxU
    exact Set.mem_iUnion₂.2 ⟨τ, hτ, ⟨hxY, hxτ⟩⟩
  refine (hS.biUnion fun τ hτ => ?_).subset hsub
  have hne : pat_I9_10 σ ≠ pat_I9_10 τ := fun h => by
    have hστ := pat_injective h
    subst hστ
    exact lt_irrefl (enc σ) hτ
  exact Y_inter_finite hY1 hne

/-- The dominating inequality for a maximal independent family. A family of fewer than `𝔡` sets cannot be
maximal, because a set `Z` can be added: it splits every finite Boolean combination of the members. -/
private lemma dominating_le_of_maximal {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) :
    dominatingNumber ≤ #I := by
  classical
  by_contra hlt
  have hd : #I < dominatingNumber := not_le.1 hlt
  have hinf := maximal_infinite_I9_10 hI
  have hind : IsIndependentFamily I := hI.1
  -- a sequence of distinct members of `I`
  let e : ℕ ↪ I := Set.Infinite.natEmbedding I hinf
  let X : ℕ → Set ℕ := fun n => (e n : Set ℕ)
  have hXinj : Function.Injective X := fun a b h => e.injective (Subtype.ext h)
  have hXI : ∀ n, X n ∈ I := fun n => (e n).2
  choose Y hY using fun g : ℕ → Bool => exists_Y hind hinf hXinj hXI hd g
  have hY1 : ∀ g n, AlmostSubset (Y g) (Cset X g n) := fun g => (hY g).1
  have hY2 : ∀ g A, A ∈ famSet I X → (A ∩ Y g).Infinite := fun g => (hY g).2
  obtain ⟨enc, henc⟩ := Countable.exists_injective_nat (Finset ℕ × Bool)
  set Z : Set ℕ := ⋃ S : Finset ℕ, Yp Y enc (S, false) with hZ
  have hZsub : ∀ S' : Finset ℕ, Yp Y enc (S', false) ⊆ Z := fun S' =>
    Set.subset_iUnion (fun S : Finset ℕ => Yp Y enc (S, false)) S'
  -- the key claim: the set `Z` meets and misses every finite Boolean combination of `I` infinitely
  have hW : ∀ I₁ J₁ : Finset (Set ℕ), (I₁ : Set (Set ℕ)) ⊆ I → (J₁ : Set (Set ℕ)) ⊆ I →
      Disjoint I₁ J₁ → (indSet_I9_10 I₁ J₁ ∩ Z).Infinite ∧ (indSet_I9_10 I₁ J₁ \ Z).Infinite := by
    intro I₁ J₁ h1 h2 hdis
    have hfinS : (X ⁻¹' ((I₁ ∪ J₁ : Finset (Set ℕ)) : Set (Set ℕ))).Finite :=
      (Finset.finite_toSet (I₁ ∪ J₁)).preimage hXinj.injOn
    obtain ⟨B, hB⟩ := hfinS.bddAbove
    have hM : ∀ k, (X k ∈ I₁ ∨ X k ∈ J₁) → k < B + 1 := by
      intro k hk
      have hkmem : k ∈ X ⁻¹' ((I₁ ∪ J₁ : Finset (Set ℕ)) : Set (Set ℕ)) := by
        show X k ∈ ((I₁ ∪ J₁ : Finset (Set ℕ)) : Set (Set ℕ))
        rw [Finset.mem_coe]
        rcases hk with hk | hk
        · exact Finset.mem_union_left _ hk
        · exact Finset.mem_union_right _ hk
      have := hB hkmem
      omega
    -- the members of `I₁` and `J₁` outside the range of `X`
    have hI1' : ((I₁.filter (fun y => y ∉ Set.range X) : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I \ Set.range X := by
      intro y hy
      obtain ⟨hy1, hyr⟩ := Finset.mem_filter.1 (Finset.mem_coe.1 hy)
      exact ⟨h1 (Finset.mem_coe.2 hy1), hyr⟩
    have hJ1' : ((J₁.filter (fun y => y ∉ Set.range X) : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I \ Set.range X := by
      intro y hy
      obtain ⟨hy1, hyr⟩ := Finset.mem_filter.1 (Finset.mem_coe.1 hy)
      exact ⟨h2 (Finset.mem_coe.2 hy1), hyr⟩
    have hA : indSet_I9_10 (I₁.filter (fun y => y ∉ Set.range X)) (J₁.filter (fun y => y ∉ Set.range X)) ∈
        famSet I X :=
      ⟨_, _, hI1', hJ1', Finset.disjoint_of_subset_left (Finset.filter_subset _ _)
        (Finset.disjoint_of_subset_right (Finset.filter_subset _ _) hdis), rfl⟩
    -- the pattern that agrees with the membership of the cylinder's indices in `J₁`
    set S : Bool → Finset ℕ := fun b =>
      (Finset.range (B + 1)).filter (fun k => Bool.xor (decide (X k ∈ J₁)) b = true) with hS
    have hgpat : ∀ b : Bool, ∀ k < B + 1, (pat_I9_10 (S b, b) k = true ↔ X k ∈ J₁) := by
      intro b k hk
      by_cases hJ : X k ∈ J₁
      · cases b <;> simp [pat_I9_10, hS, hk, hJ]
      · cases b <;> simp [pat_I9_10, hS, hk, hJ]
    -- the cylinder together with the atom sets is inside the combination
    have hAC : ∀ b : Bool, indSet_I9_10 (I₁.filter (fun y => y ∉ Set.range X))
        (J₁.filter (fun y => y ∉ Set.range X)) ∩ Cset X (pat_I9_10 (S b, b)) (B + 1) ⊆ indSet_I9_10 I₁ J₁ := by
      intro b z hz
      obtain ⟨hzA, hzC⟩ := hz
      have hzA' := mem_indSet_I9_10.1 hzA
      refine mem_indSet_of_Cset hdis hM (hgpat b) (fun y hy hyr => hzA'.1 y ?_)
        (fun y hy hyr => hzA'.2 y ?_) hzC
      · exact Finset.mem_filter.2 ⟨hy, hyr⟩
      · exact Finset.mem_filter.2 ⟨hy, hyr⟩
    -- an infinite set of the cylinder meeting the pattern's set
    have hL : ∀ b : Bool, (indSet_I9_10 I₁ J₁ ∩ Yp Y enc (S b, b)).Infinite := by
      intro b
      have h1' : (indSet_I9_10 (I₁.filter (fun y => y ∉ Set.range X))
          (J₁.filter (fun y => y ∉ Set.range X)) ∩ Y (pat_I9_10 (S b, b))).Infinite :=
        hY2 _ _ hA
      have h2' : (Y (pat_I9_10 (S b, b)) \ Cset X (pat_I9_10 (S b, b)) (B + 1)).Finite := hY1 _ _
      have h3' := h1'.sdiff h2'
      have h4' := h3'.sdiff (Yp_fin hY1 henc (S b, b))
      refine Set.Infinite.mono ?_ h4'
      intro z hz
      obtain ⟨⟨⟨hzA, hzY⟩, hzn1⟩, hzn2⟩ := hz
      have hzC : z ∈ Cset X (pat_I9_10 (S b, b)) (B + 1) := by
        by_contra hc
        exact hzn1 ⟨hzY, hc⟩
      have hzYp : z ∈ Yp Y enc (S b, b) := by
        by_contra hc
        exact hzn2 ⟨hzY, hc⟩
      exact ⟨hAC b ⟨hzA, hzC⟩, hzYp⟩
    have hpos : (indSet_I9_10 I₁ J₁ ∩ Z).Infinite :=
      Set.Infinite.mono (Set.inter_subset_inter_right _ (hZsub (S false))) (hL false)
    have hneg : (indSet_I9_10 I₁ J₁ \ Z).Infinite := by
      refine Set.Infinite.mono ?_ (hL true)
      intro z hz
      refine ⟨hz.1, fun hzZ => ?_⟩
      obtain ⟨S', hS'⟩ := Set.mem_iUnion.1 hzZ
      have hne : (S true, true) ≠ (S', false) := fun h => by
        have := congrArg Prod.snd h
        simp at this
      exact Set.disjoint_left.1 (Yp_disjoint henc hne) hz.2 hS'
    exact ⟨hpos, hneg⟩
  have hZinf : Z.Infinite :=
    Set.Infinite.mono Set.inter_subset_right
      (hW ∅ ∅ (by simp) (by simp) (Finset.disjoint_empty_left _)).1
  -- the extended family is independent
  have hind2 : IsIndependentFamily (insert Z I) := by
    refine ⟨fun z hz => ?_, fun I₀ J₀ h1 h2 hd => ?_⟩
    · rcases Set.mem_insert_iff.1 hz with rfl | hz
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hZinf⟩
      · exact hind.1 hz
    · by_cases hZI₀ : Z ∈ I₀
      · have hZJ₀ : Z ∉ J₀ := fun h => Finset.disjoint_left.1 hd hZI₀ h
        have hE : ∀ y ∈ I₀.erase Z, y ∈ I := by
          intro y hy
          obtain ⟨hyZ, hyI₀⟩ := Finset.mem_erase.1 hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hyI₀)) with h | h
          · exact absurd h hyZ
          · exact h
        have hJ : ∀ y ∈ J₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hZJ₀
          · exact h
        have hWz := hW (I₀.erase Z) J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJ y (Finset.mem_coe.1 hy))
          (Finset.disjoint_of_subset_left (Finset.erase_subset _ _) hd)
        refine Set.Infinite.mono ?_ hWz.1
        intro z hz
        obtain ⟨hzW, hzZ⟩ := hz
        have hzW' := mem_indSet_I9_10.1 hzW
        apply mem_indSet_I9_10.2
        refine ⟨fun y hy => ?_, fun y hy => hzW'.2 y hy⟩
        by_cases hyZ : y = Z
        · subst hyZ
          exact hzZ
        · exact hzW'.1 y (Finset.mem_erase.2 ⟨hyZ, hy⟩)
      · by_cases hZJ₀ : Z ∈ J₀
        · have hE : ∀ y ∈ I₀, y ∈ I := by
            intro y hy
            rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
            · exact absurd (h ▸ hy) hZI₀
            · exact h
          have hJE : ∀ y ∈ J₀.erase Z, y ∈ I := by
            intro y hy
            obtain ⟨hyZ, hyJ₀⟩ := Finset.mem_erase.1 hy
            rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hyJ₀)) with h | h
            · exact absurd h hyZ
            · exact h
          have hWz := hW I₀ (J₀.erase Z) (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy))
            (Finset.disjoint_of_subset_right (Finset.erase_subset _ _) hd)
          refine Set.Infinite.mono ?_ hWz.2
          intro z hz
          obtain ⟨hzW, hzZ⟩ := hz
          have hzW' := mem_indSet_I9_10.1 hzW
          apply mem_indSet_I9_10.2
          refine ⟨fun y hy => hzW'.1 y hy, fun y hy hzy => ?_⟩
          by_cases hyZ : y = Z
          · subst hyZ
            exact hzZ hzy
          · exact hzW'.2 y (Finset.mem_erase.2 ⟨hyZ, hy⟩) hzy
        · have hE : ∀ y ∈ I₀, y ∈ I := by
            intro y hy
            rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
            · exact absurd (h ▸ hy) hZI₀
            · exact h
          have hJE : ∀ y ∈ J₀, y ∈ I := by
            intro y hy
            rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
            · exact absurd (h ▸ hy) hZJ₀
            · exact h
          exact hind.2 I₀ J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy)) hd
  -- maximality forces `Z ∈ I`, which the claim above forbids
  have heq := hI.2 (insert Z I) hind2 (Set.subset_insert Z I)
  have hZI : Z ∈ I := by
    rw [← heq]
    exact Set.mem_insert Z I
  have hsing : (({Z} : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
    simpa using hZI
  obtain ⟨w, hw1, hw2⟩ := (hW {Z} ∅ hsing (by simp) (Finset.disjoint_empty_right _)).2.nonempty
  exact hw2 ((mem_indSet_I9_10.1 hw1).1 Z (Finset.mem_singleton_self Z))

/-- Halbeisen 9.10. The larger of the reaping number `𝔯` and the dominating number `𝔡` is at most the
independence number `𝔦`. -/
theorem max_reapingNumber_dominatingNumber_le_independenceNumber :
    max reapingNumber dominatingNumber ≤ independenceNumber := by
  obtain ⟨J, hJ, hJeq⟩ := exists_maximal_card_eq_independenceNumber_I9_10
  rw [← hJeq]
  exact max_le (reaping_le_of_maximal_I9_10 hJ) (dominating_le_of_maximal hJ)

/-- Halbeisen 9.10 (first inequality of the proof). The reaping number `𝔯` is at most the independence number
`𝔦`. -/
theorem reapingNumber_le_independenceNumber : reapingNumber ≤ independenceNumber := by
  obtain ⟨J, hJ, hJeq⟩ := exists_maximal_card_eq_independenceNumber_I9_10
  rw [← hJeq]
  exact reaping_le_of_maximal_I9_10 hJ

/-- Halbeisen 9.10 (second inequality of the proof). The dominating number `𝔡` is at most the independence
number `𝔦`. -/
theorem dominatingNumber_le_independenceNumber : dominatingNumber ≤ independenceNumber := by
  obtain ⟨J, hJ, hJeq⟩ := exists_maximal_card_eq_independenceNumber_I9_10
  rw [← hJeq]
  exact dominating_le_of_maximal hJ

end Halbeisen

end I9_10

section I9_12

/-!
## Halbeisen 9.12: the partition number is the minimum of the splitting and bounding numbers

The item states that the partition number `𝔭𝔞𝔯` equals the minimum of the splitting number `𝔰`
and the bounding number `𝔟`. All three are the glossary's cardinal characteristics of Chapter 9
(`partitionNumber`, `splittingNumber`, `boundingNumber`), each the least cardinality of a family with
its property, so the claim is a single equality of `Cardinal.{0}` values. The statement is one theorem.

The proof has two inequalities. For the upper bounds, a splitting family gives a family of colourings
(a colouring is "inside `x`" for a member `x`), and a family of increasing majorants of an unbounded
family gives a family of colourings (a pair is coloured `0` when its smaller element `n` satisfies
`g n < m`); in each case an infinite set that is almost homogeneous for all of them would split some
member or dominate the unbounded family. For the lower bound, fewer than `min {𝔰, 𝔟}` colourings are
handled in three stages: a splitting-type argument makes each colouring eventually constant along a
thinning of `ω` (using `𝔰 > ℵ₀`, from the splitting-number lemma imported above), a domination argument
gives a single increasing majorant of all the thresholds, and a sparse subsequence of the last thinning
is then almost homogeneous for every colouring.

No degenerate-case hypothesis is added, and no claim of the item is deferred.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Helpers for the upper bounds -/

/-- The colouring of finite sets that gives colour `0` to the subsets of `x` and colour `1` to the others. -/
private noncomputable def colourIn (x : Set ℕ) : Finset ℕ → Fin 2 := by
  classical
  exact fun s => if (s : Set ℕ) ⊆ x then 0 else 1

/-- The colouring of finite sets that gives colour `0` to a set `s` when some pair `n < m` in `s` has
`g n < m`. On two-element sets `{k, m}` with `k < m` this is `0` exactly when `g k < m`. -/
private noncomputable def colourB (g : ℕ → ℕ) : Finset ℕ → Fin 2 := by
  classical
  exact fun s => if ∃ n ∈ s, ∃ m ∈ s, n < m ∧ g n < m then 0 else 1

private lemma colourB_pair (g : ℕ → ℕ) {k m : ℕ} (hkm : k < m) :
    colourB g {k, m} = 0 ↔ g k < m := by
  unfold colourB
  split_ifs with hex
  · refine iff_of_true rfl ?_
    obtain ⟨n, hn, m', hm', hlt, hg⟩ := hex
    simp only [Finset.mem_insert, Finset.mem_singleton] at hn hm'
    rcases hn with rfl | rfl <;> rcases hm' with rfl | rfl
    · omega
    · exact hg
    · omega
    · omega
  · exact iff_of_false (by decide) (fun hg => hex ⟨k, by simp, m, by simp, hkm, hg⟩)

/-- The sum `n ↦ ∑_{k ≤ n} (g k + 1)`: strictly increasing and above `g` pointwise. -/
private def sumUp (g : ℕ → ℕ) (n : ℕ) : ℕ := ∑ k ∈ Finset.range (n + 1), (g k + 1)

private lemma sumUp_strictMono (g : ℕ → ℕ) : StrictMono (sumUp g) := by
  refine strictMono_nat_of_lt_succ (fun n => ?_)
  unfold sumUp
  rw [Finset.sum_range_succ _ (n + 1)]
  omega

private lemma le_sumUp (g : ℕ → ℕ) (n : ℕ) : g n ≤ sumUp g n := by
  unfold sumUp
  have h : g n + 1 ≤ ∑ k ∈ Finset.range (n + 1), (g k + 1) :=
    Finset.single_le_sum (f := fun k => g k + 1) (fun k _ => Nat.zero_le _)
      (Finset.self_mem_range_succ n)
  omega

/-- The least element of `H` above `n` (junk value `0` when there is none). -/
private noncomputable def nextIn (H : Set ℕ) (n : ℕ) : ℕ := sInf {x | x ∈ H ∧ n < x}

private lemma nextIn_spec {H : Set ℕ} (hH : H.Infinite) (n : ℕ) :
    nextIn H n ∈ H ∧ n < nextIn H n := by
  obtain ⟨b, hb, hnb⟩ := hH.exists_gt n
  exact Nat.sInf_mem (s := {x | x ∈ H ∧ n < x}) ⟨b, hb, hnb⟩

/-- If an infinite `H` is almost homogeneous for `colourB g` with `g` monotone, then the function
`n ↦ next (next n)` (taking two steps in `H` above `n`) eventually dominates `g`. -/
private lemma eventuallyLT_of_almostHom {g : ℕ → ℕ} (hg : Monotone g) {H : Set ℕ} (hH : H.Infinite)
    (hA : IsAlmostHomogeneous (colourB g) 2 H) :
    EventuallyLT g (fun n => nextIn H (nextIn H n)) := by
  obtain ⟨-, K, hK, c, hc⟩ := hA
  obtain ⟨N0, hN0⟩ := hK.bddAbove
  have hcol : ∀ k m, k ∈ H → m ∈ H → N0 < k → k < m → colourB g {k, m} = c := by
    intro k m hk hm hNk hkm
    refine hc _ ⟨?_, Finset.card_pair (ne_of_lt hkm)⟩
    intro n hn
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
      Set.mem_singleton_iff] at hn
    rcases hn with rfl | rfl
    · exact ⟨hk, fun hkK => by have := hN0 hkK; omega⟩
    · exact ⟨hm, fun hmK => by have := hN0 hmK; omega⟩
  have hc0 : c = 0 := by
    obtain ⟨k0, hk0, hNk0⟩ := hH.exists_gt N0
    obtain ⟨m0, hm0, hlt⟩ := hH.exists_gt (max k0 (g k0))
    have hk0m0 : k0 < m0 := lt_of_le_of_lt (le_max_left _ _) hlt
    have hgm0 : g k0 < m0 := lt_of_le_of_lt (le_max_right _ _) hlt
    have h1 := hcol k0 m0 hk0 hm0 hNk0 hk0m0
    have h2 : colourB g {k0, m0} = 0 := (colourB_pair g hk0m0).2 hgm0
    exact h1.symm.trans h2
  refine ⟨N0, fun n hn => ?_⟩
  obtain ⟨hk1H, hnk1⟩ := nextIn_spec hH n
  obtain ⟨hk2H, hk1k2⟩ := nextIn_spec hH (nextIn H n)
  have hcol' := hcol (nextIn H n) (nextIn H (nextIn H n)) hk1H hk2H (by omega) hk1k2
  rw [hc0] at hcol'
  have hgk := (colourB_pair g hk1k2).1 hcol'
  exact lt_of_le_of_lt (hg hnk1.le) hgk

/-! ### Helpers for the lower bound -/

private lemma aleph0_lt_splittingNumber : Cardinal.aleph0 < splittingNumber :=
  lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one aleph_one_le_splittingNumber

/-- If fewer than `𝔰` sets are given, some infinite set is split by none of them. -/
private lemma exists_not_splitting {T : Set (Set ℕ)} (hT : #T < splittingNumber) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ x ∈ T, ¬ Splits x y := by
  by_contra hcon
  push Not at hcon
  have hsplit : IsSplittingFamily (T ∩ infSubsets (Set.univ : Set ℕ)) := by
    refine ⟨Set.inter_subset_right, fun y hy => ?_⟩
    obtain ⟨x, hxT, hs⟩ := hcon y ((mem_infSubsets_nat _ _).1 hy).2
    refine ⟨x, ⟨hxT, ?_⟩, hs⟩
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hs.1.mono Set.inter_subset_right⟩
  have h1 := splittingNumber_le_of_witness hsplit
  have h2 : #(↥(T ∩ infSubsets (Set.univ : Set ℕ))) ≤ #(↥T) :=
    Cardinal.mk_le_mk_of_subset Set.inter_subset_left
  exact lt_irrefl _ ((h1.trans h2).trans_lt hT)

/-- Fewer than `𝔰` functions `ω → 2` are all eventually constant on some infinite set. -/
private lemma exists_eventually_const (F : Set (ℕ → Fin 2)) (hF : #F < splittingNumber) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ f ∈ F, ∃ N : ℕ, ∃ c : Fin 2, ∀ m ∈ y, N ≤ m → f m = c := by
  obtain ⟨y, hy, hno⟩ := exists_not_splitting
    (T := (fun f : ℕ → Fin 2 => {m | f m = 1}) '' F)
    (lt_of_le_of_lt Cardinal.mk_image_le hF)
  refine ⟨y, hy, fun f hf => ?_⟩
  have hx : ¬ Splits {m | f m = 1} y := hno _ ⟨f, hf, rfl⟩
  unfold Splits at hx
  have key : ∀ a : Fin 2, a ≠ 1 → a = 0 := by decide
  by_cases hfin : (y ∩ {m | f m = 1}).Finite
  · obtain ⟨N, hN⟩ := hfin.bddAbove
    exact ⟨N + 1, 0, fun m hm hNm => key _ (fun h1 => by
      have := hN ⟨hm, h1⟩
      omega)⟩
  · have hinf : (y ∩ {m | f m = 1}).Infinite := hfin
    have hfin' : (y \ {m | f m = 1}).Finite := by
      by_contra hc
      exact hx ⟨hinf, hc⟩
    obtain ⟨N, hN⟩ := hfin'.bddAbove
    refine ⟨N + 1, 1, fun m hm hNm => ?_⟩
    by_contra hne
    have := hN ⟨hm, hne⟩
    omega

/-- Fewer than `𝔰` functions `ω → 2` are all eventually constant on an infinite subset of a given
infinite set `A`. The subset is obtained by transporting along the increasing enumeration of `A`. -/
private lemma exists_eventually_const_sub (A : Set ℕ) (hA : A.Infinite) (F : Set (ℕ → Fin 2))
    (hF : #F < splittingNumber) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ f ∈ F, ∃ N : ℕ, ∃ c : Fin 2, ∀ m ∈ B, N ≤ m → f m = c := by
  have hmono : StrictMono (Nat.nth (fun x => x ∈ A)) := Nat.nth_strictMono hA
  have hmem : ∀ k, Nat.nth (fun x => x ∈ A) k ∈ A := fun k => Nat.nth_mem_of_infinite hA k
  have hF' : #((fun f : ℕ → Fin 2 => f ∘ Nat.nth (fun x => x ∈ A)) '' F) < splittingNumber :=
    lt_of_le_of_lt Cardinal.mk_image_le hF
  obtain ⟨y, hy, hconst⟩ := exists_eventually_const _ hF'
  refine ⟨Nat.nth (fun x => x ∈ A) '' y, ?_, Set.Infinite.image hmono.injective.injOn hy, ?_⟩
  · rintro _ ⟨k, -, rfl⟩
    exact hmem k
  · intro f hf
    obtain ⟨N, c, hNc⟩ := hconst (f ∘ Nat.nth (fun x => x ∈ A)) ⟨f, hf, rfl⟩
    refine ⟨Nat.nth (fun x => x ∈ A) N, c, ?_⟩
    rintro _ ⟨k, hk, rfl⟩ hNk
    exact hNc k hk (hmono.le_iff_le.1 hNk)

/-- Lower bound: fewer than `min {𝔰, 𝔟}` colourings are all almost homogeneous for some infinite set. -/
private lemma exists_almostHomogeneous_of_lt {P : Set (Finset ℕ → Fin 2)}
    (hP : #P < min splittingNumber boundingNumber) :
    ∃ H ∈ infSubsets (Set.univ : Set ℕ), ∀ π ∈ P, IsAlmostHomogeneous π 2 H := by
  have hPs : #P < splittingNumber := lt_of_lt_of_le hP (min_le_left _ _)
  have hPb : #P < boundingNumber := lt_of_lt_of_le hP (min_le_right _ _)
  -- Stage 1: for each colouring and each `n`, the function `m ↦ π {n, m}` is eventually constant on `B1`.
  have hF1 : #(Set.range (fun q : ↥P × ℕ => (fun m : ℕ => q.1.1 {q.2, m} : ℕ → Fin 2)))
      < splittingNumber := by
    have hprod : #(↥P × ℕ) = #P * Cardinal.aleph0 := by
      simp [Cardinal.mk_prod]
    calc #(Set.range (fun q : ↥P × ℕ => (fun m : ℕ => q.1.1 {q.2, m} : ℕ → Fin 2)))
        ≤ #(↥P × ℕ) := Cardinal.mk_range_le
      _ = #P * Cardinal.aleph0 := hprod
      _ < splittingNumber :=
        Cardinal.mul_lt_of_lt aleph0_lt_splittingNumber.le hPs aleph0_lt_splittingNumber
  obtain ⟨B1, hB1sub, hB1inf, hB1c⟩ :=
    exists_eventually_const_sub Set.univ Set.infinite_univ _ hF1
  have step1 : ∀ (π : ↥P) (n : ℕ), ∃ N : ℕ, ∃ c : Fin 2, ∀ m ∈ B1, N ≤ m → π.1 {n, m} = c :=
    fun π n => hB1c (fun m => π.1 {n, m}) ⟨(π, n), rfl⟩
  choose g j hgj using step1
  -- Stage 2: the constants `j π n`, as functions of `n`, are eventually constant on `B2 ⊆ B1`.
  have hF2 : #(Set.range j) < splittingNumber := lt_of_le_of_lt Cardinal.mk_range_le hPs
  obtain ⟨B2, hB2sub, hB2inf, hB2c⟩ := exists_eventually_const_sub B1 hB1inf _ hF2
  have step2 : ∀ π : ↥P, ∃ M : ℕ, ∃ c : Fin 2, ∀ n ∈ B2, M ≤ n → j π n = c :=
    fun π => hB2c (j π) ⟨π, rfl⟩
  choose M i hMi using step2
  -- Stage 3: a single increasing majorant `h` of all the thresholds `g π`.
  have hdom : ∃ h0 : ℕ → ℕ, ∀ π : ↥P, EventuallyLT (g π) h0 := by
    by_contra hcon
    push Not at hcon
    have hunb : IsUnboundedFamily (Set.range g) := fun f => by
      obtain ⟨π, hπ⟩ := hcon f
      exact ⟨g π, ⟨π, rfl⟩, hπ⟩
    exact lt_irrefl _ ((boundingNumber_le_of_witness hunb).trans_lt
      (lt_of_le_of_lt Cardinal.mk_range_le hPb))
  obtain ⟨h0, hh0⟩ := hdom
  have hhmono : Monotone (sumUp h0) := (sumUp_strictMono h0).monotone
  have hhn : ∀ n, n ≤ sumUp h0 n := fun n => (sumUp_strictMono h0).id_le n
  have hgh : ∀ π : ↥P, ∃ N : ℕ, ∀ n, N ≤ n → g π n < sumUp h0 n := by
    intro π
    obtain ⟨N, hN⟩ := hh0 π
    exact ⟨N, fun n hn => lt_of_lt_of_le (hN n hn) (le_sumUp h0 n)⟩
  choose c hc using hgh
  generalize sumUp h0 = h at hhmono hhn hc
  -- Stage 4: a sparse subsequence of `B2` in which each step jumps past `h` of the previous point.
  have hnext : ∀ a : ℕ, ∃ b ∈ B2, h a < b := fun a => hB2inf.exists_gt (h a)
  choose nx hnxB hnx using hnext
  obtain ⟨x0, hx0⟩ := hB2inf.nonempty
  obtain ⟨x, hx0', hxs⟩ : ∃ x : ℕ → ℕ, x 0 = x0 ∧ ∀ k, x (k + 1) = nx (x k) :=
    ⟨fun k => Nat.rec (motive := fun _ => ℕ) x0 (fun _ a => nx a) k, rfl, fun k => rfl⟩
  have hxB : ∀ k, x k ∈ B2 := by
    intro k
    induction k with
    | zero => rw [hx0']; exact hx0
    | succ k _ => rw [hxs]; exact hnxB _
  have hxmono : StrictMono x :=
    strictMono_nat_of_lt_succ (fun k => by
      rw [hxs]
      exact lt_of_le_of_lt (hhn _) (hnx _))
  have hHinf : (Set.range x).Infinite := Set.infinite_range_of_injective hxmono.injective
  refine ⟨Set.range x, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩, fun π hπ => ?_⟩
  obtain ⟨p, rfl⟩ : ∃ p : ↥P, p.1 = π := ⟨⟨π, hπ⟩, rfl⟩
  have key : ∀ n m, n ∈ Set.range x → m ∈ Set.range x → c p ≤ n → M p ≤ n → n < m →
      p.1 {n, m} = i p := by
    rintro n m ⟨k, rfl⟩ ⟨l, rfl⟩ hcn hMn hnm
    have hkl : k < l := hxmono.lt_iff_lt.1 hnm
    have h1 : x (k + 1) ≤ x l := hxmono.monotone (Nat.succ_le_of_lt hkl)
    have h2 : h (x k) < x (k + 1) := by
      rw [hxs]
      exact hnx _
    have h3 : g p (x k) < h (x k) := hc p (x k) hcn
    have hlt : g p (x k) < x l := lt_of_lt_of_le (lt_trans h3 h2) h1
    rw [hgj p (x k) (x l) (hB2sub (hxB l)) hlt.le, hMi p (x k) (hxB k) hMn]
  refine ⟨hHinf, Set.Iio (max (c p) (M p)), Set.finite_Iio _, i p, fun s hs => ?_⟩
  obtain ⟨hsub, hcard⟩ := hs
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 hcard
  have ha := hsub (show a ∈ ((({a, b} : Finset ℕ)) : Set ℕ) by simp)
  have hb := hsub (show b ∈ ((({a, b} : Finset ℕ)) : Set ℕ) by simp)
  have ha' : max (c p) (M p) ≤ a := not_lt.1 (fun h' => ha.2 h')
  have hb' : max (c p) (M p) ≤ b := not_lt.1 (fun h' => hb.2 h')
  rcases lt_or_gt_of_ne hab with hlt | hlt
  · exact key a b ha.1 hb.1 ((le_max_left _ _).trans ha') ((le_max_right _ _).trans ha') hlt
  · rw [Finset.pair_comm]
    exact key b a hb.1 ha.1 ((le_max_left _ _).trans hb') ((le_max_right _ _).trans hb') hlt

/-! ### The theorem -/

/-- The partition number is at most the splitting number: colourings "inside `x`" for the members `x` of a
splitting family. -/
private lemma partitionNumber_le_splittingNumber : partitionNumber ≤ splittingNumber := by
  obtain ⟨S, hS, hSc⟩ := splittingNumber_exists_witness
  have hP : ∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ colourIn '' S,
      ¬ IsAlmostHomogeneous π 2 H := by
    intro H hH
    obtain ⟨x, hxS, hs⟩ := hS.2 H hH
    refine ⟨colourIn x, ⟨x, hxS, rfl⟩, ?_⟩
    rintro ⟨-, K, hK, c, hc⟩
    obtain ⟨a, ha, b, hb, hab⟩ := (hs.1.sdiff hK).nontrivial
    obtain ⟨d, hd⟩ := (hs.2.sdiff hK).nonempty
    have had : a ≠ d := by
      rintro rfl
      exact hd.1.2 ha.1.2
    have hpair : ∀ p q : ℕ, p ∈ H \ K → q ∈ H \ K → p ≠ q → ({p, q} : Finset ℕ) ∈ finSubsets (H \ K) 2 := by
      intro p q hp hq hpq
      refine ⟨?_, Finset.card_pair hpq⟩
      intro n hn
      simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
        Set.mem_singleton_iff] at hn
      rcases hn with rfl | rfl
      · exact hp
      · exact hq
    have hsub : ((({a, b} : Finset ℕ)) : Set ℕ) ⊆ x := by
      intro n hn
      simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
        Set.mem_singleton_iff] at hn
      rcases hn with rfl | rfl
      · exact ha.1.2
      · exact hb.1.2
    have hnsub : ¬ ((({a, d} : Finset ℕ)) : Set ℕ) ⊆ x := fun h' => hd.1.2 (h' (by simp))
    have h0 : colourIn x {a, b} = 0 := by
      unfold colourIn
      split_ifs
      rfl
    have h1 : colourIn x {a, d} = 1 := by
      unfold colourIn
      split_ifs
      rfl
    have e0 := hc _ (hpair a b ⟨ha.1.1, ha.2⟩ ⟨hb.1.1, hb.2⟩ hab)
    have e1 := hc _ (hpair a d ⟨ha.1.1, ha.2⟩ ⟨hd.1.1, hd.2⟩ had)
    have : (0 : Fin 2) = 1 := (h0.symm.trans e0).trans (e1.symm.trans h1)
    exact absurd this (by decide)
  have := partitionNumber_le_of_witness hP
  exact this.trans (Cardinal.mk_image_le.trans hSc.le)

/-- The partition number is at most the bounding number: colourings `colourB` of increasing majorants of
an unbounded family. -/
private lemma partitionNumber_le_boundingNumber : partitionNumber ≤ boundingNumber := by
  obtain ⟨B, hB, hBc⟩ := boundingNumber_exists_witness
  have hP : ∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ (fun g => colourB (sumUp g)) '' B,
      ¬ IsAlmostHomogeneous π 2 H := by
    intro H hH
    have hHinf : H.Infinite := ((mem_infSubsets_nat _ _).1 hH).2
    by_contra hcon
    push Not at hcon
    obtain ⟨g, hgB, hng⟩ := hB (fun n => nextIn H (nextIn H n))
    have hdom := eventuallyLT_of_almostHom (sumUp_strictMono g).monotone hHinf
      (hcon (colourB (sumUp g)) ⟨g, hgB, rfl⟩)
    obtain ⟨N, hN⟩ := hdom
    exact hng ⟨N, fun k hk => lt_of_le_of_lt (le_sumUp g k) (hN k hk)⟩
  have := partitionNumber_le_of_witness hP
  exact this.trans (Cardinal.mk_image_le.trans hBc.le)

/-- Halbeisen 9.12. The partition number is the minimum of the splitting number and the bounding number. -/
theorem partitionNumber_eq_min_splittingNumber_boundingNumber :
    partitionNumber = min splittingNumber boundingNumber := by
  apply le_antisymm
  · exact le_min partitionNumber_le_splittingNumber partitionNumber_le_boundingNumber
  · obtain ⟨P, hP, -⟩ := partitionNumber_exists_witness
    unfold partitionNumber
    refine le_csInf ⟨#P, P, hP, rfl⟩ ?_
    rintro κ ⟨Q, hQ, rfl⟩
    by_contra hlt
    obtain ⟨H, hH, hall⟩ := exists_almostHomogeneous_of_lt (not_le.1 hlt)
    obtain ⟨π, hπ, hnot⟩ := hQ H hH
    exact hnot (hall π hπ)

end Halbeisen

end I9_12

section S_shattering_families_of_size_c_exist

/-!
## Halbeisen 9.S.shattering_families_of_size_c_exist: shattering families of size the continuum

The item asserts that shattering families whose cardinality is the continuum exist. In Lean a shattering
family is a set `H : Set (Set (Set ℕ))` satisfying the glossary predicate `IsShatteringFamily`, which
requires each member to be a mad family of cardinality `𝔠` and every infinite subset of ω to be shattered
by some member; its cardinality is `#H`. The claim is therefore the existence statement below, with the
cardinality written as `Cardinal.continuum`. The statement is existential because the item asserts only
that such a family exists; no named object is given.

No claim of the item is deferred, and no hypothesis is added. The proof works in four steps. First, a
family of `𝔠` pairwise almost disjoint infinite sets is built from branches of finite sequences of natural
numbers. Second, Zorn's lemma extends any almost disjoint family to a maximal one, which is mad once it is
infinite. Third, each infinite `x` gets a mad family of size `𝔠` containing two disjoint infinite subsets
of `x`, which shatters `x`. Fourth, the family is padded to exactly `𝔠` members by mad families of size
`𝔠` that are pairwise distinct, each obtained from one branch by replacing it with a cofinite piece.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### An almost disjoint family of size the continuum -/

/-- The code of the initial segment of length `n` of `f`, as a natural number. -/
private def codeTree (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  Encodable.encode (List.ofFn (fun i : Fin n => f i))

/-- The set of codes of the initial segments of `f`. -/
private def branchSet (f : ℕ → ℕ) : Set ℕ :=
  Set.range (codeTree f)

private lemma codeTree_eq {f g : ℕ → ℕ} {n m : ℕ} (h : codeTree f n = codeTree g m) :
    n = m ∧ ∀ i < n, f i = g i := by
  unfold codeTree at h
  have hl := Encodable.encode_injective h
  have hn : n = m := by simpa using congrArg List.length hl
  subst hn
  refine ⟨rfl, fun i hi => ?_⟩
  have hf := List.ofFn_inj.1 hl
  have := congrFun hf ⟨i, hi⟩
  simpa using this

private lemma codeTree_injective (f : ℕ → ℕ) : Function.Injective (codeTree f) :=
  fun _ _ h => (codeTree_eq h).1

private lemma branchSet_infinite (f : ℕ → ℕ) : (branchSet f).Infinite :=
  Set.infinite_range_of_injective (codeTree_injective f)

private lemma branchSet_inter_finite {f g : ℕ → ℕ} (hfg : f ≠ g) :
    (branchSet f ∩ branchSet g).Finite := by
  have hex : ∃ n, f n ≠ g n := by
    by_contra h
    exact hfg (funext fun n => by_contra fun hne => h ⟨n, hne⟩)
  have hN := Nat.find_spec hex
  apply ((Set.finite_Iic (Nat.find hex)).image (codeTree f)).subset
  rintro x ⟨⟨n, hn⟩, ⟨m, hm⟩⟩
  obtain ⟨_, hagree⟩ := codeTree_eq (hn.trans hm.symm)
  refine ⟨n, ?_, hn⟩
  show n ≤ Nat.find hex
  by_contra hlt
  exact hN (hagree _ (not_le.1 hlt))

/-- The family of all branch sets, of size the continuum. -/
private def T0 : Set (Set ℕ) :=
  Set.range branchSet

private lemma branchSet_injective : Function.Injective branchSet := by
  intro f g h
  by_contra hfg
  have hfin := branchSet_inter_finite hfg
  have hself : branchSet f ∩ branchSet g = branchSet f := by
    rw [h, Set.inter_self]
  rw [hself] at hfin
  exact branchSet_infinite f hfin

private lemma T0_infinite : ∀ t ∈ T0, t.Infinite := by
  rintro _ ⟨f, rfl⟩
  exact branchSet_infinite f

private lemma T0_sub : ∀ t ∈ T0, t ∈ infSubsets (Set.univ : Set ℕ) := by
  intro t ht
  exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, T0_infinite t ht⟩

private lemma T0_ad : ∀ s ∈ T0, ∀ t ∈ T0, s ≠ t → (s ∩ t).Finite := by
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hst
  exact branchSet_inter_finite (fun h => hst (congrArg branchSet h))

private lemma T0_card : #T0 = Cardinal.continuum := by
  unfold T0
  rw [Cardinal.mk_range_eq _ branchSet_injective, mk_baire_space]

/-! ### Maximal almost disjoint families and mad families -/

private lemma exists_maximal_ad_extension {S : Set (Set ℕ)} (hS : IsAlmostDisjointFamily S) :
    ∃ M, S ⊆ M ∧ IsAlmostDisjointFamily M ∧ ∀ A', IsAlmostDisjointFamily A' → M ⊆ A' → A' = M := by
  obtain ⟨M, hSM, hmax⟩ := zorn_subset_nonempty
    {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ S ⊆ A}
    (fun c hc hchain hne => by
      obtain ⟨a0, ha0⟩ := hne
      refine ⟨⋃₀ c, ⟨⟨Set.sUnion_subset fun a ha => (hc ha).1.1, ?_⟩, ?_⟩,
        fun s hs => Set.subset_sUnion_of_mem hs⟩
      · intro x hx y hy hxy
        obtain ⟨a, ha, hxa⟩ := Set.mem_sUnion.1 hx
        obtain ⟨b, hb, hyb⟩ := Set.mem_sUnion.1 hy
        rcases hchain.total ha hb with hab | hab
        · exact (hc hb).1.2 x (hab hxa) y hyb hxy
        · exact (hc ha).1.2 x hxa y (hab hyb) hxy
      · exact (hc ha0).2.trans (Set.subset_sUnion_of_mem ha0))
    S ⟨hS, Set.Subset.refl S⟩
  refine ⟨M, hSM, hmax.1.1, fun A' hA' hMA' => ?_⟩
  exact Set.Subset.antisymm (hmax.2 ⟨hA', hSM.trans hMA'⟩ hMA') hMA'

private lemma exists_mad_superset {S : Set (Set ℕ)} (hS : IsAlmostDisjointFamily S)
    (hinf : S.Infinite) : ∃ M, S ⊆ M ∧ IsMADFamily M := by
  obtain ⟨M, hSM, hM, hmax⟩ := exists_maximal_ad_extension hS
  exact ⟨M, hSM, Set.Infinite.mono hSM hinf, hM, hmax⟩

private lemma infinite_of_continuum_le {S : Set (Set ℕ)} (h : Cardinal.continuum ≤ #S) :
    S.Infinite := by
  intro hfin
  have : Finite S := hfin.to_subtype
  have h1 : #S < Cardinal.aleph0 := Cardinal.lt_aleph0_of_finite S
  have h2 : Cardinal.continuum < Cardinal.aleph0 := lt_of_le_of_lt h h1
  exact absurd h2 (not_lt.2 Cardinal.aleph0_le_continuum)

private lemma card_le_continuum_of_ad {M : Set (Set ℕ)} (hM : M ⊆ infSubsets (Set.univ : Set ℕ)) :
    #M ≤ Cardinal.continuum :=
  (Cardinal.mk_le_mk_of_subset hM).trans mk_infSubsets_le_continuum

/-! ### Mad families shattering a given infinite set -/

private lemma exists_mad_shattering (x : Set ℕ) (hx : x.Infinite) :
    ∃ A, IsMADFamily A ∧ #A = Cardinal.continuum ∧ Shatters A x := by
  let e0 := Set.Infinite.natEmbedding x hx
  let g : ℕ → ℕ := fun n => (e0 n : ℕ)
  have hg : Function.Injective g := fun a b h => e0.injective (Subtype.ext h)
  have hgx : ∀ n, g n ∈ x := fun n => (e0 n).2
  let y : Set ℕ := Set.range (fun n => g (3 * n))
  let y' : Set ℕ := Set.range (fun n => g (3 * n + 1))
  let e : ℕ → ℕ := fun n => g (3 * n + 2)
  have he : Function.Injective e := fun a b h => by
    have := hg h
    omega
  have hyinf : y.Infinite :=
    Set.infinite_range_of_injective (fun a b h => by
      have := hg h
      omega)
  have hy'inf : y'.Infinite :=
    Set.infinite_range_of_injective (fun a b h => by
      have := hg h
      omega)
  have hysub : y ⊆ x := by
    rintro _ ⟨n, rfl⟩
    exact hgx _
  have hy'sub : y' ⊆ x := by
    rintro _ ⟨n, rfl⟩
    exact hgx _
  have hyy' : (y ∩ y').Finite := by
    apply Set.Finite.subset Set.finite_empty
    rintro z ⟨⟨n, rfl⟩, ⟨m, hm⟩⟩
    have := hg hm
    exfalso
    omega
  have hyE : ∀ t : Set ℕ, (y ∩ e '' t).Finite := by
    intro t
    apply Set.Finite.subset Set.finite_empty
    rintro z ⟨⟨n, rfl⟩, ⟨u, _, hu⟩⟩
    have := hg hu
    exfalso
    omega
  have hy'E : ∀ t : Set ℕ, (y' ∩ e '' t).Finite := by
    intro t
    apply Set.Finite.subset Set.finite_empty
    rintro z ⟨⟨n, rfl⟩, ⟨u, _, hu⟩⟩
    have := hg hu
    exfalso
    omega
  -- the family of all shifted branch sets, sitting inside `x` away from `y` and `y'`
  let S : Set (Set ℕ) := insert y (insert y' ((fun t => e '' t) '' T0))
  have hS : IsAlmostDisjointFamily S := by
    refine ⟨?_, ?_⟩
    · intro A hA
      rcases hA with rfl | rfl | ⟨t, ht, rfl⟩
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyinf⟩
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hy'inf⟩
      · exact (mem_infSubsets_nat _ _).2
          ⟨Set.subset_univ _, (T0_infinite t ht).image he.injOn⟩
    · intro A hA B hB hAB
      unfold AlmostDisjoint
      rcases hA with rfl | rfl | ⟨t, ht, rfl⟩ <;> rcases hB with rfl | rfl | ⟨s, hs, rfl⟩
      · exact absurd rfl hAB
      · exact hyy'
      · exact hyE s
      · rw [Set.inter_comm]
        exact hyy'
      · exact absurd rfl hAB
      · exact hy'E s
      · rw [Set.inter_comm]
        exact hyE t
      · rw [Set.inter_comm]
        exact hy'E t
      · have hts : t ≠ s := fun h => hAB (by rw [h])
        rw [← Set.image_inter he]
        exact (T0_ad t ht s hs hts).image e
  have hinj : Function.Injective (fun t : Set ℕ => e '' t) := Set.image_injective.2 he
  have hcardS : Cardinal.continuum ≤ #S := by
    have hsub : (fun t => e '' t) '' T0 ⊆ S := fun A hA => Or.inr (Or.inr hA)
    calc Cardinal.continuum = #T0 := T0_card.symm
      _ = #((fun t => e '' t) '' T0) :=
          (Cardinal.mk_image_eq_of_injOn _ _ hinj.injOn).symm
      _ ≤ #S := Cardinal.mk_le_mk_of_subset hsub
  obtain ⟨M, hSM, hMad⟩ := exists_mad_superset hS (infinite_of_continuum_le hcardS)
  refine ⟨M, hMad, ?_, ?_⟩
  · exact le_antisymm (card_le_continuum_of_ad hMad.2.1.1)
      (hcardS.trans (Cardinal.mk_le_mk_of_subset hSM))
  · refine ⟨y, hSM (Or.inl rfl), y', hSM (Or.inr (Or.inl rfl)), ?_, ?_, ?_⟩
    · intro h
      have h0 : g 0 ∈ y := ⟨0, rfl⟩
      rw [h] at h0
      obtain ⟨m, hm⟩ := h0
      have := hg hm
      omega
    · rw [Set.inter_eq_right.2 hysub]
      exact hyinf
    · rw [Set.inter_eq_right.2 hy'sub]
      exact hy'inf

/-! ### Mad families avoiding all but one branch -/

private lemma exists_mad_avoiding (t : Set ℕ) (ht : t ∈ T0) :
    ∃ N, IsMADFamily N ∧ #N = Cardinal.continuum ∧
      (∀ s ∈ T0, s ≠ t → s ∈ N) ∧ t ∉ N := by
  have htinf : t.Infinite := T0_infinite t ht
  obtain ⟨k, hk⟩ := htinf.nonempty
  let t1 : Set ℕ := t \ {k}
  have ht1inf : t1.Infinite := htinf.sdiff (Set.finite_singleton k)
  have ht1sub : t1 ⊆ t := Set.sdiff_subset
  let R : Set (Set ℕ) := T0 \ {t}
  have hRsub : R ⊆ T0 := Set.sdiff_subset
  let S : Set (Set ℕ) := insert t1 R
  have hS : IsAlmostDisjointFamily S := by
    refine ⟨?_, ?_⟩
    · intro A hA
      rcases hA with rfl | hA
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, ht1inf⟩
      · exact T0_sub A (hRsub hA)
    · intro A hA B hB hAB
      unfold AlmostDisjoint
      rcases hA with rfl | hA <;> rcases hB with rfl | hB
      · exact absurd rfl hAB
      · have hBt : B ≠ t := hB.2
        have hfin := T0_ad t ht B (hRsub hB) (fun h => hBt h.symm)
        exact (hfin.subset (fun z hz => ⟨ht1sub hz.1, hz.2⟩) : (t1 ∩ B).Finite)
      · have hAt : A ≠ t := hA.2
        have hfin := T0_ad t ht A (hRsub hA) (fun h => hAt h.symm)
        rw [Set.inter_comm]
        exact (hfin.subset (fun z hz => ⟨ht1sub hz.1, hz.2⟩) : (t1 ∩ A).Finite)
      · exact T0_ad A (hRsub hA) B (hRsub hB) hAB
  have hRcard : Cardinal.continuum ≤ #R := by
    have hsub : T0 ⊆ R ∪ {t} := by
      intro s hs
      by_cases h : s = t
      · exact Or.inr h
      · exact Or.inl ⟨hs, h⟩
    have h2 : #(R ∪ {t} : Set (Set ℕ)) ≤ #R + 1 := by
      calc #(R ∪ {t} : Set (Set ℕ)) ≤ #R + #({t} : Set (Set ℕ)) := Cardinal.mk_union_le _ _
        _ = #R + 1 := by rw [Cardinal.mk_singleton]
    have h3 : Cardinal.continuum ≤ #R + 1 := by
      rw [← T0_card]
      exact (Cardinal.mk_le_mk_of_subset hsub).trans h2
    rcases lt_or_ge (#R) Cardinal.aleph0 with h | h
    · have hlt : #R + 1 < Cardinal.aleph0 :=
        Cardinal.add_lt_aleph0 h Cardinal.one_lt_aleph0
      exact absurd (lt_of_le_of_lt h3 hlt) (not_lt.2 Cardinal.aleph0_le_continuum)
    · rw [Cardinal.add_one_eq h] at h3
      exact h3
  have hSinf : S.Infinite :=
    infinite_of_continuum_le (hRcard.trans (Cardinal.mk_le_mk_of_subset (Set.subset_insert _ _)))
  obtain ⟨N, hSN, hNmad⟩ := exists_mad_superset hS hSinf
  refine ⟨N, hNmad, ?_, ?_, ?_⟩
  · exact le_antisymm (card_le_continuum_of_ad hNmad.2.1.1)
      (hRcard.trans ((Cardinal.mk_le_mk_of_subset (Set.subset_insert _ _)).trans
        (Cardinal.mk_le_mk_of_subset hSN)))
  · intro s hs hst
    exact hSN (Or.inr ⟨hs, hst⟩)
  · intro htN
    have h1 : t1 ∈ N := hSN (Or.inl rfl)
    have hne : t ≠ t1 := by
      intro h
      have hk1 : k ∈ t1 := h ▸ hk
      exact hk1.2 rfl
    have hfin : (t ∩ t1).Finite := hNmad.2.1.2 t htN t1 h1 hne
    exact ht1inf (hfin.subset (fun z hz => ⟨ht1sub hz, hz⟩))

/-! ### The main theorem -/

/-- Halbeisen 9.S.shattering_families_of_size_c_exist. There is a shattering family whose cardinality is
the continuum. -/
theorem exists_shatteringFamily_card_continuum :
    ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = Cardinal.continuum := by
  have hshat : ∀ x : infSubsets (Set.univ : Set ℕ), ∃ A : Set (Set ℕ),
      IsMADFamily A ∧ #A = Cardinal.continuum ∧ Shatters A (x : Set ℕ) :=
    fun x => exists_mad_shattering x.1 ((mem_infSubsets_nat _ _).1 x.2).2
  choose F hF using hshat
  have hP : ∀ t : T0, ∃ N, IsMADFamily N ∧ #N = Cardinal.continuum ∧
      (∀ s ∈ T0, s ≠ (t : Set ℕ) → s ∈ N) ∧ (t : Set ℕ) ∉ N :=
    fun t => exists_mad_avoiding t t.2
  choose N hN using hP
  have hNinj : Function.Injective N := by
    intro a b hab
    by_contra hne
    have hne' : (b : Set ℕ) ≠ (a : Set ℕ) := fun h => hne (Subtype.ext h.symm)
    have h1 : (b : Set ℕ) ∈ N a := (hN a).2.2.1 b b.2 hne'
    rw [hab] at h1
    exact (hN b).2.2.2 h1
  refine ⟨Set.range F ∪ Set.range N, ⟨?_, ?_⟩, ?_⟩
  · rintro A (⟨x, rfl⟩ | ⟨t, rfl⟩)
    · exact ⟨(hF x).1, (hF x).2.1⟩
    · exact ⟨(hN t).1, (hN t).2.1⟩
  · intro x hx
    exact ⟨F ⟨x, hx⟩, Or.inl ⟨⟨x, hx⟩, rfl⟩, (hF ⟨x, hx⟩).2.2⟩
  · apply le_antisymm
    · calc #(Set.range F ∪ Set.range N : Set (Set (Set ℕ)))
          ≤ #(Set.range F) + #(Set.range N) := Cardinal.mk_union_le _ _
        _ ≤ Cardinal.continuum + Cardinal.continuum :=
          add_le_add (Cardinal.mk_range_le.trans mk_infSubsets_le_continuum)
            (Cardinal.mk_range_le.trans T0_card.le)
        _ = Cardinal.continuum := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
    · calc Cardinal.continuum = #(Set.range N) := by
            rw [Cardinal.mk_range_eq _ hNinj, T0_card]
        _ ≤ #(Set.range F ∪ Set.range N : Set (Set (Set ℕ))) := Cardinal.mk_le_mk_of_subset Set.subset_union_right

end Halbeisen

end S_shattering_families_of_size_c_exist

section I9_13

/-!
## Halbeisen 9.13: when a mad family fails to shatter a set

The item is an equivalence for an infinite mad family `A` of infinite subsets of `ℕ` and a set `x` of that kind:
the family does not shatter `x` exactly when some member of `A` almost contains `x`. The glossary notion
`Shatters` is defined for any family; as the book's wording requires, the statement restores the hypothesis
that the family is mad (`IsMADFamily`, which includes infiniteness of the family) and that `x` is an infinite
subset of `ℕ`, which the glossary definition does not impose. The almost containment is the glossary's
`AlmostSubset`.

The proof runs in two directions. If a member `a₀` almost contains `x`, then any two distinct members of the
family meet `x` in a finite set unless one of them is `a₀`, and `a₀` cannot be paired with a second member
meeting `x` infinitely often, so the family does not shatter `x`. Conversely, suppose the family does not
shatter `x`. If no member meets `x` infinitely, then adjoining `x` to the family would give a strictly larger
almost disjoint family, contradicting maximality. Otherwise there is a unique member `a₀` meeting `x`
infinitely, and every other member meets `x` finitely; then the difference `x \ a₀` is finite, since an
infinite difference could be adjoined to the family in the same way.
-/

namespace Halbeisen

open Set

/-- Adjoining to a mad family a set that is almost disjoint from every member, and is not already a member,
gives a strictly larger almost disjoint family, which is impossible. -/
private theorem false_of_adjoin_almostDisjoint {A : Set (Set ℕ)} (hA : IsMADFamily A) {y : Set ℕ}
    (hy : y ∈ infSubsets (Set.univ : Set ℕ)) (hdisj : ∀ a ∈ A, AlmostDisjoint y a) (hnot : y ∉ A) :
    False := by
  have hsub : A ⊆ infSubsets (Set.univ : Set ℕ) := hA.2.1.1
  have hfam : IsAlmostDisjointFamily (insert y A) := by
    refine ⟨Set.insert_subset_iff.2 ⟨hy, hsub⟩, ?_⟩
    intro u hu v hv huv
    rcases Set.mem_insert_iff.1 hu with hu' | hu <;> rcases Set.mem_insert_iff.1 hv with hv' | hv
    · exact absurd (hu'.trans hv'.symm) huv
    · rw [hu']
      exact hdisj v hv
    · rw [hv']
      show (u ∩ y).Finite
      rw [Set.inter_comm]
      exact hdisj u hu
    · exact hA.2.1.2 u hu v hv huv
  have heq : insert y A = A := hA.2.2 (insert y A) hfam (subset_insert y A)
  have hmem : y ∈ insert y A := mem_insert y A
  rw [heq] at hmem
  exact hnot hmem

/-- If two members of a mad family are distinct and one of them is `a₀`, and `x \ a₀` is finite, then `x`
meets the other member in a finite set. -/
private theorem finite_inter_of_almost_subset {A : Set (Set ℕ)} (hA : IsMADFamily A) {x a₀ a : Set ℕ}
    (ha₀ : a₀ ∈ A) (ha : a ∈ A) (hne : a ≠ a₀) (hfin : (x \ a₀).Finite) : (x ∩ a).Finite := by
  have hdis : (a ∩ a₀).Finite := hA.2.1.2 a ha a₀ ha₀ hne
  refine (hfin.union hdis).subset ?_
  intro n hn
  by_cases h : n ∈ a₀
  · exact Or.inr ⟨hn.2, h⟩
  · exact Or.inl ⟨hn.1, h⟩

/-- Halbeisen 9.13. Let `A` be an infinite mad family and `x` an infinite subset of `ℕ`. Then `A` does not
shatter `x` if and only if some member of `A` almost contains `x`. -/
theorem not_shatters_iff_exists_almostSubset {A : Set (Set ℕ)} (hA : IsMADFamily A) {x : Set ℕ}
    (hx : x ∈ infSubsets (Set.univ : Set ℕ)) :
    ¬ Shatters A x ↔ ∃ a ∈ A, AlmostSubset x a := by
  constructor
  · intro hns
    by_cases h0 : ∃ a₀ ∈ A, (x ∩ a₀).Infinite
    · obtain ⟨a₀, ha₀, hinf₀⟩ := h0
      refine ⟨a₀, ha₀, ?_⟩
      show (x \ a₀).Finite
      by_contra hnf
      have hy : x \ a₀ ∈ infSubsets (Set.univ : Set ℕ) := by
        rw [mem_infSubsets_nat]
        exact ⟨Set.subset_univ _, hnf⟩
      have hdisj : ∀ a ∈ A, AlmostDisjoint (x \ a₀) a := by
        intro a ha
        by_cases hea : a = a₀
        · show ((x \ a₀) ∩ a).Finite
          rw [hea, Set.sdiff_inter_self]
          exact Set.finite_empty
        · by_cases hinf : (x ∩ a).Infinite
          · exact absurd (show Shatters A x from ⟨a₀, ha₀, a, ha, fun h => hea h.symm, hinf₀, hinf⟩) hns
          · exact (Set.not_infinite.1 hinf).subset (fun n hn => ⟨hn.1.1, hn.2⟩)
      have hnot : x \ a₀ ∉ A := by
        intro hmem
        by_cases hea : x \ a₀ = a₀
        · have hempty : x ∩ a₀ ⊆ ∅ := fun n hn => by
            have h1 : n ∈ x \ a₀ := by
              rw [hea]
              exact hn.2
            exact h1.2 hn.2
          exact hinf₀ (Set.finite_empty.subset hempty)
        · have hxx : x ∩ (x \ a₀) = x \ a₀ :=
            Set.ext fun n => ⟨fun h => h.2, fun h => ⟨h.1, h⟩⟩
          have hinf' : (x ∩ (x \ a₀)).Infinite := by
            rw [hxx]
            exact hnf
          exact absurd (show Shatters A x from ⟨a₀, ha₀, x \ a₀, hmem, fun h => hea h.symm, hinf₀, hinf'⟩) hns
      exact false_of_adjoin_almostDisjoint hA hy hdisj hnot
    · have h0' : ∀ a ∈ A, ¬ (x ∩ a).Infinite := fun a ha hi => h0 ⟨a, ha, hi⟩
      exfalso
      have hxinf : x.Infinite := ((mem_infSubsets_nat _ _).1 hx).2
      have hnot : x ∉ A := fun hmem => h0' x hmem (by rw [Set.inter_self]; exact hxinf)
      exact false_of_adjoin_almostDisjoint hA hx
        (fun a ha => Set.not_infinite.1 (h0' a ha)) hnot
  · rintro ⟨a₀, ha₀, hsub⟩ hS
    obtain ⟨a, ha, a', ha', hne, hi, hi'⟩ := hS
    have hfin : (x \ a₀).Finite := hsub
    by_cases h : a = a₀
    · have hne' : a' ≠ a₀ := fun h' => hne (h.trans h'.symm)
      exact hi' (finite_inter_of_almost_subset hA ha₀ ha' hne' hfin)
    · exact hi (finite_inter_of_almost_subset hA ha₀ ha h hfin)

end Halbeisen

end I9_13
