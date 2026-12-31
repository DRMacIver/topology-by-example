/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Axioms.Independence.SmallPrecaliber
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Precaliber.MartinAxiom

/-!
# Martin's axiom at `ℵ₁` and precaliber `ℵ₁`

The theorem of S. Todorčević and B. Veličković, *Martin's axiom and partitions*, Compositio
Math. 63 (1987), 391–408: Martin's axiom at `ℵ₁` holds if and only if every ccc poset has
precaliber `ℵ₁`, that is, every uncountable set of its conditions has an uncountable centred
subset (`martinsAxiomKappa_aleph_one_iff_precaliber`). It is enough to consider posets of size
at most `ℵ₁` (`martinsAxiomKappa_aleph_one_iff_precaliber_small`). In terms of families of finite
sets, Martin's axiom at `ℵ₁` holds if and only if there is no ccc complex on an uncountable set
(`martinsAxiomKappa_aleph_one_iff_not_existsCccComplex`).

These statements are the case of the universe of the equivalence in transitive models proved in
`TopologyByExample.Forcing.Precaliber.MartinAxiom`. The equivalence in countable transitive models
shows that every model in which Martin's axiom at `ℵ₁` fails satisfies the sentence
`.not smallPrecaliberSentence`, which says `ExistsCccComplex` in the universe
(`satisfies_not_smallPrecaliberSentence_iff`, `consistentAndExistsCccComplex`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) updated the sentence references under the
direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.CccPrecaliber

open Forcing CorsonCcc SetTheory Cardinal

/-- **Todorčević–Veličković.** Martin's axiom at `ℵ₁` holds if and only if there is no ccc complex
on an uncountable set. -/
theorem martinsAxiomKappa_aleph_one_iff_not_existsCccComplex :
    MartinsAxiomKappa (aleph 1) ↔ ¬ ExistsCccComplex := by
  rw [← martinAxiomAleph1In_univ_iff, martinAxiomAleph1In_iff_smallPrecaliberIn,
    ← not_smallPrecaliberIn_univ_iff, not_not]

/-- There is a ccc complex on an uncountable set if and only if Martin's axiom at `ℵ₁` fails. -/
theorem existsCccComplex_iff_not_martinsAxiomKappa_aleph_one :
    ExistsCccComplex ↔ ¬ MartinsAxiomKappa (aleph 1) := by
  rw [martinsAxiomKappa_aleph_one_iff_not_existsCccComplex, not_not]

/-- In the universe, the relativised statement that there is a ccc complex has its usual
meaning. -/
theorem existsCccComplexIn_univ_iff :
    ExistsCccComplexIn (Set.univ : Set ZFSet.{0}) ↔ ExistsCccComplex := by
  rw [existsCccComplex_iff_not_martinsAxiomKappa_aleph_one, ← martinAxiomAleph1In_univ_iff,
    martinAxiomAleph1In_iff_not_existsCccComplexIn, not_not]

/-- If there is no ccc complex, every uncountable set of conditions in a ccc poset has an
uncountable centred subset. -/
theorem exists_isCentred_of_not_existsCccComplex (h : ¬ ExistsCccComplex) {P : Type}
    [Preorder P] (hP : CCC P) {A : Set P} (hA : ¬ A.Countable) :
    ∃ X ⊆ A, ¬ X.Countable ∧ IsCentred X := by
  classical
  by_contra! hno
  have hAu : Uncountable A := ⟨fun hc ↦ hA (Set.countable_coe_iff.mp hc)⟩
  refine h ⟨A, {F | ∃ p : P, ∀ a ∈ F, a.val ≤ p}, hAu, fun F G ⟨p, hp⟩ hFG ↦
    ⟨p, fun a ha ↦ hp a (hFG ha)⟩, fun a ↦ ⟨a, by simp⟩, fun 𝒜 h𝒜 h𝒜u ↦ ?_, fun B hB ↦ ?_⟩
  · have : Nonempty P := by
      by_contra h0
      exact hA (Set.countable_empty.mono fun a _ ↦ h0 ⟨a⟩)
    by_contra! hinc
    choose! v hv using fun F (hF : F ∈ 𝒜) ↦ h𝒜 hF
    have hne : ∀ F ∈ 𝒜, ∀ G ∈ 𝒜, F ≠ G → ¬ Compatible (v F) (v G) := by
      rintro F hF G hG hne ⟨r, h1, h2⟩
      refine hinc F hF G hG hne (F ∪ G) ⟨r, fun a ha ↦ ?_⟩ Finset.subset_union_left
        Finset.subset_union_right
      exact (Finset.mem_union.mp ha).elim (fun h ↦ (hv F hF a h).trans h1)
        fun h ↦ (hv G hG a h).trans h2
    refine h𝒜u (Set.countable_of_injective_of_countable_image (f := v) (fun F hF G hG he ↦ ?_)
      (hP (v '' 𝒜) ?_))
    · by_contra hFG
      exact hne F hF G hG hFG ⟨v F, le_rfl, he.ge⟩
    · rintro _ ⟨F, hF, rfl⟩ _ ⟨G, hG, rfl⟩ hvne
      exact hne F hF G hG fun h ↦ hvne (by rw [h])
  · by_contra hBu
    refine hno (Subtype.val '' B) (by rintro _ ⟨a, -, rfl⟩; exact a.property)
      (fun hc ↦ hBu (Set.countable_of_injective_of_countable_image
        Subtype.val_injective.injOn hc)) fun F hF ↦ ?_
    obtain ⟨p, hp⟩ := hB (F.subtype (· ∈ A)) (by
      intro a ha
      obtain ⟨b, hb, he⟩ := hF (Finset.mem_subtype.mp ha)
      exact Subtype.ext he ▸ hb)
    refine ⟨p, fun q hq ↦ ?_⟩
    obtain ⟨b, -, rfl⟩ := hF hq
    exact hp b (Finset.mem_subtype.mpr hq)

/-- If every uncountable set of conditions in a ccc poset of size at most `ℵ₁` has an uncountable
centred subset, there is no ccc complex. -/
theorem not_existsCccComplex_of_precaliber
    (h : ∀ (P : Type) [Preorder P], CCC P → #P ≤ aleph 1 → ∀ A : Set P, ¬ A.Countable →
      ∃ X ⊆ A, ¬ X.Countable ∧ IsCentred X) : ¬ ExistsCccComplex := by
  intro hC
  obtain ⟨P, _, bot, A, hP, hA⟩ := exists_precaliberCounterexample_of_existsCccComplex hC
  obtain ⟨X, hXA, hXu, hXc⟩ := h P hA.ccc hP A hA.not_countable
  let H : Set P := {p | ∃ m : P, ∃ F : Finset P, (F : Set P) ⊆ X ∧ (∀ q ∈ F, q ≤ m) ∧
    (∀ s : P, (∀ q ∈ F, q ≤ s) → m ≤ s) ∧ p ≤ m}
  classical
  have hw (F : Finset P) (hF : (F : Set P) ⊆ X) :
      ∃ m : P, (∀ q ∈ F, q ≤ m) ∧ ∀ s : P, (∀ q ∈ F, q ≤ s) → m ≤ s :=
    hA.exists_weakest_finset id F (hXc F hF)
  refine hXu (hA.countable_of_filter H ?_ ?_ ?_ X hXA ?_)
  · obtain ⟨m, hm, hm'⟩ := hw ∅ (by simp)
    exact ⟨m, ∅, by simp, hm, hm', hA.bot_le m⟩
  · rintro p q hqp ⟨m, F, hF, hm, hm', hpm⟩
    exact ⟨m, F, hF, hm, hm', hqp.trans hpm⟩
  · rintro p ⟨m, F, hF, hm, hm', hpm⟩ q ⟨n, G, hG, hn, hn', hqn⟩
    have hFG : ((F ∪ G : Finset P) : Set P) ⊆ X := by
      rw [Finset.coe_union]
      exact Set.union_subset hF hG
    obtain ⟨l, hl, hl'⟩ := hw (F ∪ G) hFG
    exact ⟨l, ⟨l, F ∪ G, hFG, hl, hl', le_rfl⟩,
      hpm.trans (hm' l fun q hq ↦ hl q (Finset.mem_union_left _ hq)),
      hqn.trans (hn' l fun q hq ↦ hl q (Finset.mem_union_right _ hq))⟩
  · intro x hx
    have hs : (({x} : Finset P) : Set P) ⊆ X := by simpa using hx
    obtain ⟨m, hm, hm'⟩ := hw {x} hs
    exact ⟨m, {x}, hs, hm, hm', hm x (Finset.mem_singleton_self x)⟩

/-- **Todorčević–Veličković.** Martin's axiom at `ℵ₁` holds if and only if every ccc poset has
precaliber `ℵ₁`: every uncountable set of conditions has an uncountable centred subset. -/
theorem martinsAxiomKappa_aleph_one_iff_precaliber :
    MartinsAxiomKappa (aleph 1) ↔ ∀ (P : Type) [Preorder P], CCC P → ∀ A : Set P,
      ¬ A.Countable → ∃ X ⊆ A, ¬ X.Countable ∧ IsCentred X := by
  rw [martinsAxiomKappa_aleph_one_iff_not_existsCccComplex]
  exact ⟨fun h P _ hP A hA ↦ exists_isCentred_of_not_existsCccComplex h hP hA,
    fun h ↦ not_existsCccComplex_of_precaliber fun P _ hP _ ↦ h P hP⟩

/-- Martin's axiom at `ℵ₁` holds if and only if every ccc poset of size at most `ℵ₁` has precaliber
`ℵ₁`. -/
theorem martinsAxiomKappa_aleph_one_iff_precaliber_small :
    MartinsAxiomKappa (aleph 1) ↔ ∀ (P : Type) [Preorder P], CCC P → #P ≤ aleph 1 →
      ∀ A : Set P, ¬ A.Countable → ∃ X ⊆ A, ¬ X.Countable ∧ IsCentred X := by
  rw [martinsAxiomKappa_aleph_one_iff_not_existsCccComplex]
  exact ⟨fun h P _ hP _ A hA ↦ exists_isCentred_of_not_existsCccComplex h hP hA,
    not_existsCccComplex_of_precaliber⟩

/-! ### Sentences and certificates -/

/-- The sentences for Martin's axiom at `ℵ₁` and for the small precaliber principle hold in the
same transitive models. -/
theorem satisfies_martinAxiomAleph1Sentence_iff_smallPrecaliber {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M martinAxiomAleph1Sentence ↔
      Satisfies M SmallPrecaliberIn.exists_sentence.{u}.choose := by
  rw [satisfies_martinAxiomAleph1Sentence_iff, satisfies_smallPrecaliberSentence_iff,
    martinAxiomAleph1In_iff_smallPrecaliberIn]

/-- A transitive model satisfies the sentence saying that there is a ccc complex if and only if
Martin's axiom at `ℵ₁` fails in it. -/
theorem satisfies_not_smallPrecaliberSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M (.not SmallPrecaliberIn.exists_sentence.{u}.choose) ↔
      ¬ MartinAxiomAleph1In M := by
  rw [martinAxiomAleph1In_iff_smallPrecaliberIn, ← satisfies_smallPrecaliberSentence_iff]
  exact Iff.rfl

/-- If a countable transitive model of a certified hypothesis `H` refutes Martin's axiom at `ℵ₁`,
then `H` is consistent together with a ccc complex. -/
noncomputable def consistentAndExistsCccComplex {H : Prop} (h : ConsistentWithZFC H)
    (hM : ∃ M : CTM.{0}, Satisfies M.carrier h.sentence ∧ ¬ MartinAxiomAleph1In M.carrier) :
    ConsistentWithZFC (H ∧ ExistsCccComplex) :=
  h.and existsCccComplexIndependentOfZFC.toConsistentWithZFC
    (let ⟨M, h1, h2⟩ := hM
    ⟨M, h1, satisfies_not_smallPrecaliberSentence_iff.mpr h2⟩)

assert_standard_axioms martinsAxiomKappa_aleph_one_iff_not_existsCccComplex
assert_standard_axioms martinsAxiomKappa_aleph_one_iff_precaliber
assert_standard_axioms martinAxiomAleph1In_iff_smallPrecaliberIn
assert_standard_axioms martinAxiomAleph1In_iff_not_existsCccComplexIn

end TopologyByExample.CccPrecaliber
