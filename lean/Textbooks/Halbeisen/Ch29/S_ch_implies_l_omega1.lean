/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.ch_implies_l_omega1: the continuum hypothesis gives `𝔩 = ω₁`

The item says that, assuming the continuum hypothesis, some subfamily of the Baire space of size `𝔠` has
`λ`-value `ω₁`, and that this gives `𝔩 = ω₁`. Both claims are stated with the glossary notions `lambdaF` (the book's `λ`),
`lCardinal` (the book's `𝔩`) and `CH`, and the hypothesis `CH` is taken explicitly. The second claim is stated as
its own theorem; the book introduces it with "hence".

The construction. Under CH the Baire space is in bijection with a well-ordered set `W` of size `ℵ₁` in which
every proper initial segment is countable. Transport the order to the Baire space. For each `x` the set
`P x` of its predecessors is countable, so it admits an injection into `ℕ`. Let `f x` be the function that
takes the value `y n + 1` at the code `n` of each predecessor `y`, and `0` elsewhere. Then `f x` is not
pointwise below any of its predecessors, and the family `F` of all the `f x` has the two properties of
`λ`: below any function `g` lie only countably many members of `F` (the indices are predecessors of `g`
or `g` itself), and `F` is uncountable, which gives `ω₁ ≤ λ(F)` by the glossary bridge. Since `F` has size
`𝔠`, the value `λ(F)` is `ω₁`, and `𝔩 ≤ λ(F) = ω₁ ≤ 𝔩` gives the second claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The well-ordered index set of size `ℵ₁`: the ordinal `ω₁` as a type. -/
private noncomputable abbrev OmegaOne : Type := (Cardinal.aleph.{0} 1).ord.ToType

private lemma mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph.{0} 1 :=
  Cardinal.mk_ord_toType _

/-- Every proper initial segment of `ω₁` is countable. -/
private lemma countable_Iio_omegaOne (w : OmegaOne) : (Set.Iio w).Countable := by
  have hT : @Ordinal.type OmegaOne (· < ·) inferInstance = (Cardinal.aleph.{0} 1).ord := Ordinal.type_toType _
  have hO : Cardinal.ord (Cardinal.mk OmegaOne) = @Ordinal.type OmegaOne (· < ·) inferInstance := by
    rw [mk_omegaOne, hT]
  have h1 : Cardinal.mk (Set.Iio w) < Cardinal.mk OmegaOne := Cardinal.mk_Iio_lt w hO
  rw [mk_omegaOne] at h1
  exact Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 h1)

/-- The predecessors of `x` for the order on the Baire space transported from `ω₁` along `e`. -/
private noncomputable def predSet (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : Set (ℕ → ℕ) :=
  e ⁻¹' Set.Iio (e x)

private lemma predSet_countable (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : (predSet e x).Countable :=
  (countable_Iio_omegaOne (e x)).preimage e.injective

/-- An injection of the predecessors of `x` into `ℕ`. -/
private noncomputable def predIdx (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : predSet e x → ℕ :=
  have : Countable (predSet e x) := (predSet_countable e x).to_subtype
  (Countable.exists_injective_nat (predSet e x)).choose

private lemma predIdx_injective (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) :
    Function.Injective (predIdx e x) := by
  have : Countable (predSet e x) := (predSet_countable e x).to_subtype
  exact (Countable.exists_injective_nat (predSet e x)).choose_spec

open Classical in
/-- The member `fam e x` of the family: at the code `n` of a predecessor `y` of `x` it takes the value
`y n + 1`, and it is `0` at the other codes. -/
private noncomputable def fam (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : ℕ → ℕ :=
  fun n => if h : ∃ y : predSet e x, predIdx e x y = n then (h.choose).1 n + 1 else 0

/-- `fam e x` is not pointwise below any predecessor of `x`. -/
private lemma fam_not_le (e : (ℕ → ℕ) ≃ OmegaOne) {x y : ℕ → ℕ} (hy : y ∈ predSet e x) :
    ¬ fam e x ≤ y := by
  intro hle
  have hex : ∃ z : predSet e x, predIdx e x z = predIdx e x ⟨y, hy⟩ := ⟨⟨y, hy⟩, rfl⟩
  have hn : fam e x (predIdx e x ⟨y, hy⟩) ≤ y (predIdx e x ⟨y, hy⟩) := hle _
  dsimp only [fam] at hn
  rw [dite_eq_left hex] at hn
  have hz : hex.choose = ⟨y, hy⟩ := predIdx_injective e x hex.choose_spec
  have hval : ((hex.choose : predSet e x) : ℕ → ℕ) = y := congrArg Subtype.val hz
  rw [hval] at hn
  omega

/-- The index of `fam e x` is never strictly above its own value. -/
private lemma le_fam (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : e x ≤ e (fam e x) := by
  by_contra h
  exact fam_not_le e (x := x) (y := fam e x) (not_le.1 h) le_rfl

private lemma mem_of_le (e : (ℕ → ℕ) ≃ OmegaOne) {x g : ℕ → ℕ} (h : e x ≤ e g) :
    x ∈ predSet e g ∪ {g} := by
  rcases h.lt_or_eq with h' | h'
  · exact Or.inl h'
  · exact Or.inr (e.injective h')

/-- Only countably many members of the family lie pointwise below any `g`. -/
private lemma below_countable (e : (ℕ → ℕ) ≃ OmegaOne) (g : ℕ → ℕ) :
    ({f ∈ Set.range (fam e) | f ≤ g}).Countable := by
  have hsub : {f ∈ Set.range (fam e) | f ≤ g} ⊆
      fam e '' (predSet e g ∪ {g}) := by
    rintro f ⟨⟨x, rfl⟩, hle⟩
    refine ⟨x, mem_of_le e ?_, rfl⟩
    by_contra h
    exact fam_not_le e (x := x) (y := g) (not_le.1 h) hle
  exact Set.Countable.mono hsub
    (((predSet_countable e g).union (Set.countable_singleton g)).image (fam e))

/-- The family is uncountable. -/
private lemma range_uncountable (e : (ℕ → ℕ) ≃ OmegaOne) : ¬ (Set.range (fam e)).Countable := by
  intro hF
  have hsub : (Set.univ : Set (ℕ → ℕ)) ⊆ ⋃ f ∈ Set.range (fam e), (predSet e f ∪ {f}) := by
    intro x _
    exact Set.mem_biUnion ⟨x, rfl⟩ (mem_of_le e (le_fam e x))
  have hcount : (Set.univ : Set (ℕ → ℕ)).Countable :=
    Set.Countable.mono hsub
      (hF.biUnion fun f _ => (predSet_countable e f).union (Set.countable_singleton f))
  rw [Set.countable_univ_iff] at hcount
  have h1 : Cardinal.mk (ℕ → ℕ) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hcount
  rw [mk_baire_space] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)

/-- Halbeisen 29.S.ch_implies_l_omega1. Under the continuum hypothesis there is a family of functions in
`ω^ω`, of cardinality `𝔠`, whose value `λ(F)` is `ω₁`. -/
theorem exists_family_lambdaF_eq_aleph_one_of_ch (hCH : CH) :
    ∃ F : Set (ℕ → ℕ), Cardinal.mk ↥F = Cardinal.continuum ∧ lambdaF F = Cardinal.aleph 1 := by
  unfold CH at hCH
  have hCH' : Cardinal.continuum = Cardinal.aleph 1 := hCH.symm
  have hc : Cardinal.mk (ℕ → ℕ) = Cardinal.mk OmegaOne := by
    rw [mk_baire_space, mk_omegaOne, hCH']
  obtain ⟨e⟩ := Cardinal.eq.1 hc
  have hle : Cardinal.mk ↥(Set.range (fam e)) ≤ Cardinal.aleph 1 := by
    rw [← hCH', ← mk_baire_space]
    exact Cardinal.mk_set_le _
  have hge : Cardinal.aleph 1 ≤ Cardinal.mk ↥(Set.range (fam e)) := by
    by_contra h
    exact range_uncountable e
      (Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 (not_le.1 h)))
  refine ⟨Set.range (fam e), ?_, ?_⟩
  · rw [hCH']
    exact le_antisymm hle hge
  · apply le_antisymm
    · have hmem : Cardinal.aleph 1 ∈ lambdaSet (Set.range (fam e)) := fun g =>
        Cardinal.lt_aleph_one_iff.2 (Cardinal.le_aleph0_iff_set_countable.2 (below_countable e g))
      exact csInf_le' hmem
    · exact aleph_one_le_lambdaF (range_uncountable e)

/-- Halbeisen 29.S.ch_implies_l_omega1 (the consequence stated with "hence"). Under the continuum
hypothesis, the cardinal `𝔩` equals `ω₁`. -/
theorem lCardinal_eq_aleph_one_of_ch (hCH : CH) : lCardinal = Cardinal.aleph 1 := by
  obtain ⟨F, hF, hlam⟩ := exists_family_lambdaF_eq_aleph_one_of_ch hCH
  have h1 := lCardinal_le_lambdaF hF
  rw [hlam] at h1
  exact le_antisymm h1 aleph_one_le_lCardinal

end Halbeisen
