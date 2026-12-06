/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15
import Halbeisen.Glossary.Ch21
import Halbeisen.Ch14

/-!
# `Halbeisen.Ch15`

This module consolidates 15 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch15.S_no_maximal_element`: Halbeisen 15.S.no_maximal_element: a forcing notion has no maximal condition
* `Halbeisen.Ch15.S_cohen_forcing_is_forcing_notion`: Halbeisen 15.S.cohen_forcing_is_forcing_notion: the Cohen posets are forcing notions
* `Halbeisen.Ch15.S_ultrafilter_forcing_notion`: Halbeisen 15.S.ultrafilter_forcing_notion: the ultrafilter forcing is a forcing notion
* `Halbeisen.Ch15.S_dense_above_upward`: Halbeisen 15.S.dense_above_upward: density above a condition persists upwards
* `Halbeisen.Ch15.S_dense_embedding_not_surjective`: Halbeisen 15.S.dense_embedding_not_surjective: dense embeddings need not be surjective
* `Halbeisen.Ch15.I15_5`: Halbeisen 15.5: the antisymmetric quotient of a forcing notion
* `Halbeisen.Ch15.I15_14`: Halbeisen 15.14: the ultrafilter forcing is σ-closed
* `Halbeisen.Ch15.S_cohen_kappa_ccc`: Halbeisen 15.S.cohen_kappa_ccc: the Cohen posets satisfy the countable chain condition
* `Halbeisen.Ch15.S_omega1_cc_iff_ccc`: Halbeisen 15.S.omega1_cc_iff_ccc: the ℵ₁-chain condition is the ccc
* `Halbeisen.Ch15.S_kappa_omega_from_continuum`: Halbeisen 15.S.kappa_omega_from_continuum: the power condition for a continuum of size kappa
* `Halbeisen.Ch15.I15_23`: Halbeisen 15.23: countable powers of cardinals of uncountable cofinality
* `Halbeisen.Ch15.S_k_alpha_closed`: Halbeisen 15.S.k_alpha_closed: the posets K_α are ω_{α+1}-closed
* `Halbeisen.Ch15.S_omega1_closed_iff_sigma_closed`: Halbeisen 15.S.omega1_closed_iff_sigma_closed: the ω₁-closed forcing notions are the σ-closed ones
* `Halbeisen.Ch15.RR113`: Halbeisen, Related Result 113: the consistency of `2^{ω_α} > ω_{α+1}`
* `Halbeisen.Ch15.RR114`: Halbeisen, Related Result 114: Separative forcing notions

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_no_maximal_element

/-!
## Halbeisen 15.S.no_maximal_element: a forcing notion has no maximal condition

The remark notes that the forcing-notion property implies that a forcing notion has no maximal element: every
condition `p` admits a condition `q` strictly stronger than it. The statement is about an arbitrary forcing
notion `P`, in the glossary sense `Halbeisen.IsForcingNotion P` (a preorder with a smallest element in which
every condition has two incompatible extensions). The forcing-notion property is restored explicitly as the
hypothesis, since the claim is a consequence of it; the book's "p < q" is Mathlib's strict order on a preorder,
and the formula is stated with the book's quantifiers. The item is stated for an arbitrary preorder in
universe `u`.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 15.S.no_maximal_element. In a forcing notion, every condition is strictly weaker than some
other condition, so there is no maximal condition. -/
theorem forcing_notion_no_maximal_element {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    ∀ p : P, ∃ q : P, p < q := by
  intro p
  -- Take two incompatible extensions `q₁`, `q₂` of `p`. If `p` is strictly below `q₁`, then `q₁`
  -- is the required condition. Otherwise `q₁ ≤ p`, so `q₁ ≤ q₂`, and then `q₁` and `q₂` have the
  -- common extension `q₂`, which contradicts their incompatibility.
  obtain ⟨q₁, q₂, h₁, h₂, hinc⟩ := hP.2 p
  by_cases h : p < q₁
  · exact ⟨q₁, h⟩
  · have hq : q₁ ≤ p := by
      by_contra hc
      exact h (lt_of_le_not_ge h₁ hc)
    exact absurd ⟨q₂, hq.trans h₂, le_rfl⟩ hinc

end Halbeisen

end S_no_maximal_element

section S_cohen_forcing_is_forcing_notion

/-!
## Halbeisen 15.S.cohen_forcing_is_forcing_notion: the Cohen posets are forcing notions

The item concludes the discussion of the Cohen posets `C_κ`, the posets of finite partial functions
from `κ × ω` to `2`, by asserting that each of them is a forcing notion in the sense of the chapter
glossary: it has a least element, and every condition has two incompatible extensions. The statement
is made for every positive cardinal `κ`, the standing condition under which the book defines `C_κ`,
restored here from the dropped-conditions list of the glossary. The positivity hypothesis is also
what makes the second clause true, since `κ × ω` must be non-empty to provide a new point. The Lean
definition `CohenPoset κ` is the glossary's variant of `FnPoset`, and the theorem is stated about that
named poset.

No part of the item is deferred.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

open Classical in
/-- Private helper: the extension of a finite partial function `p` that takes the value `v` at a
point `i` outside its domain. The domain grows by at most `i`, so the result is still finite. -/
private noncomputable def extendAt {I : Type u} (p : FnPoset I (Fin 2)) (i : I) (v : Fin 2)
    (_hi : p.1 i = none) : FnPoset I (Fin 2) :=
  ⟨fun j => if j = i then some v else p.1 j, by
    refine (p.2.union (Set.finite_singleton i)).subset ?_
    intro j hj
    by_cases h : j = i
    · exact Or.inr (Set.mem_singleton_iff.mpr h)
    · left
      have hj' : (p.1 j).isSome = true := by
        simpa [h] using hj
      exact hj'⟩

/-- Private helper: the extension takes the value `v` at the new point. -/
private theorem extendAt_self {I : Type u} (p : FnPoset I (Fin 2)) (i : I) (v : Fin 2)
    (hi : p.1 i = none) : (extendAt p i v hi).1 i = some v := by
  simp [extendAt]

/-- Private helper: the extension agrees with `p` away from the new point. -/
private theorem extendAt_ne {I : Type u} (p : FnPoset I (Fin 2)) (i j : I) (v : Fin 2)
    (hi : p.1 i = none) (hji : j ≠ i) : (extendAt p i v hi).1 j = p.1 j := by
  simp [extendAt, hji]

/-- Private helper: for an infinite index type, the finite partial functions to `Fin 2` form a
forcing notion. The least element is the empty function; a finite function misses some point, and
the two one-point extensions at that point are incompatible. -/
private theorem fnPoset_fin_two_isForcingNotion (I : Type u) [Infinite I] :
    IsForcingNotion (FnPoset I (Fin 2)) := by
  refine ⟨⟨(⟨fun _ => none, by simp⟩ : FnPoset I (Fin 2)), ?_⟩, ?_⟩
  · intro q j hj
    exact absurd rfl hj
  · intro p
    have hex : ∃ i : I, p.1 i = none := by
      by_contra hcon
      simp only [not_exists] at hcon
      have huniv : ({i | (p.1 i).isSome} : Set I) = Set.univ := by
        ext i
        simp only [Set.mem_ofPred_eq, Set.mem_univ, iff_true]
        exact Option.isSome_iff_ne_none.mpr (hcon i)
      have hfin : (Set.univ : Set I).Finite := by
        rw [← huniv]
        exact p.2
      exact (Set.finite_univ_iff.mp hfin).not_infinite inferInstance
    obtain ⟨i, hi⟩ := hex
    refine ⟨extendAt p i 1 hi, extendAt p i 0 hi, ?_, ?_, ?_⟩
    · intro j hj
      have hji : j ≠ i := fun h => by
        subst h
        exact hj hi
      rw [extendAt_ne p i j 1 hi hji]
    · intro j hj
      have hji : j ≠ i := fun h => by
        subst h
        exact hj hi
      rw [extendAt_ne p i j 0 hi hji]
    · rintro ⟨r, h1, h2⟩
      have a := h1 i (by rw [extendAt_self]; exact Option.some_ne_none _)
      have b := h2 i (by rw [extendAt_self]; exact Option.some_ne_none _)
      rw [extendAt_self] at a b
      rw [a] at b
      exact absurd (Option.some.inj b) (by decide)

/-- Halbeisen 15.S.cohen_forcing_is_forcing_notion. For every positive cardinal `κ`, the Cohen
poset `C_κ` is a forcing notion: it has a least element, and every condition has two incompatible
extensions. -/
theorem cohenPoset_isForcingNotion (κ : Cardinal.{u}) (hκ : 0 < κ) :
    IsForcingNotion (CohenPoset κ) := by
  have : Nonempty κ.out := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]
    exact hκ.ne'
  exact fnPoset_fin_two_isForcingNotion (κ.out × ℕ)

end Halbeisen

end S_cohen_forcing_is_forcing_notion

section S_ultrafilter_forcing_notion

/-!
## Halbeisen 15.S.ultrafilter_forcing_notion: the ultrafilter forcing is a forcing notion

The item introduces the poset `U` of infinite subsets of `ω`, ordered by `x ≤ y` when `y \ x` is finite,
and asserts two things about it: that it is a partially ordered set, and that it is a forcing notion in
the sense of the chapter glossary. The Lean object is the glossary's `UltrafilterForcing`, with the order
`UltrafilterForcing.instPreorder`, and both claims are stated about that named poset.

In the book's terminology (Chapter 14) a partially ordered set is a set with a reflexive and transitive
relation, antisymmetry not being required; this is Mathlib's `Preorder`. The order of `U` is indeed not
antisymmetric: two infinite sets that differ by a finite set lie below each other without being equal.
The first theorem states that the order is reflexive and transitive. The book names `ω` as the weakest
element of `U`; this is stated about the local definition `ultrafilterOmega`. The last theorem is the
forcing-notion clause, stated with the glossary's `IsForcingNotion`.

No part of the item is deferred.
-/

namespace Halbeisen

open Set

/-- If `y ⊆ x` then `x ≤ y` in `U`: the difference `y \ x` is empty. -/
private lemma ultrafilter_le_of_subset (x y : UltrafilterForcing) (h : y.1 ⊆ x.1) : x ≤ y := by
  rw [UltrafilterForcing.le_iff, Set.sdiff_eq_empty.mpr h]
  exact Set.finite_empty

/-- Every infinite set `x` of naturals has two disjoint infinite subsets, given by the even and odd
positions of its enumeration. -/
private lemma exists_disjoint_infinite_subsets (x : Set ℕ) (hx : x.Infinite) :
    ∃ y₁ y₂ : Set ℕ, y₁ ⊆ x ∧ y₂ ⊆ x ∧ y₁.Infinite ∧ y₂.Infinite ∧ Disjoint y₁ y₂ := by
  let f : ℕ ↪ x := hx.natEmbedding
  let g : ℕ → ℕ := fun n => (f n : ℕ)
  have hg : Function.Injective g := fun a b hab => f.injective (Subtype.ext hab)
  have hg2 : Function.Injective (fun n : ℕ => g (2 * n)) := by
    intro a b hab
    have h := hg (show g (2 * a) = g (2 * b) from hab)
    omega
  have hg3 : Function.Injective (fun n : ℕ => g (2 * n + 1)) := by
    intro a b hab
    have h := hg (show g (2 * a + 1) = g (2 * b + 1) from hab)
    omega
  refine ⟨Set.range (fun n : ℕ => g (2 * n)), Set.range (fun n : ℕ => g (2 * n + 1)), ?_, ?_,
    Set.infinite_range_of_injective hg2, Set.infinite_range_of_injective hg3, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (f _).2
  · rintro _ ⟨n, rfl⟩
    exact (f _).2
  · rw [Set.disjoint_left]
    rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
    have h := hg hn
    omega

/-- Two elements of `U` with disjoint underlying sets have no common extension, so they are
incompatible. -/
private lemma incompatible_of_disjoint (x y : UltrafilterForcing) (hd : Disjoint x.1 y.1) :
    Incompatible (· ≤ ·) x y := by
  intro hex
  obtain ⟨z, hz1, hz2⟩ := hex
  have hf1 : (z.1 \ x.1).Finite := (UltrafilterForcing.le_iff x z).mp hz1
  have hf2 : (z.1 \ y.1).Finite := (UltrafilterForcing.le_iff y z).mp hz2
  apply z.2
  refine (hf1.union hf2).subset ?_
  intro a ha
  by_cases h : a ∈ x.1
  · exact Or.inr ⟨ha, fun h' => Set.disjoint_left.mp hd h h'⟩
  · exact Or.inl ⟨ha, h⟩

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The ultrafilter forcing `U` is a preordered set: its
order is reflexive and transitive. -/
theorem ultrafilterForcing_le_refl_trans :
    (∀ x : UltrafilterForcing, x ≤ x) ∧
      ∀ x y z : UltrafilterForcing, x ≤ y → y ≤ z → x ≤ z :=
  ⟨fun x => le_refl x, fun _ _ _ hxy hyz => le_trans hxy hyz⟩

/-- Halbeisen 15.S.ultrafilter_forcing_notion. Local definition: the condition `ω` of `U`, the infinite
set of all natural numbers. -/
def ultrafilterOmega : UltrafilterForcing :=
  (⟨Set.univ, Set.infinite_univ⟩ : {x : Set ℕ // x.Infinite})

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The book's weakest element of `U` is `ω`: the set `ω`
lies below every condition of `U`, so it is the smallest element. -/
theorem ultrafilterOmega_le (q : UltrafilterForcing) : ultrafilterOmega ≤ q :=
  ultrafilter_le_of_subset ultrafilterOmega q (fun _ _ => Set.mem_univ _)

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The ultrafilter forcing `U` is a forcing notion: it has a
least element, and every condition has two incompatible extensions. The least element is the local
definition `ultrafilterOmega`, and its existence is derived from `ultrafilterOmega_le`. -/
theorem ultrafilterForcing_isForcingNotion : IsForcingNotion UltrafilterForcing := by
  refine ⟨⟨ultrafilterOmega, fun q => ultrafilterOmega_le q⟩, fun p => ?_⟩
  obtain ⟨y₁, y₂, hy₁, hy₂, hi₁, hi₂, hd⟩ := exists_disjoint_infinite_subsets p.1 p.2
  exact ⟨⟨y₁, hi₁⟩, ⟨y₂, hi₂⟩, ultrafilter_le_of_subset p _ hy₁,
    ultrafilter_le_of_subset p _ hy₂,
    incompatible_of_disjoint (⟨y₁, hi₁⟩ : UltrafilterForcing) ⟨y₂, hi₂⟩ hd⟩

end Halbeisen

end S_ultrafilter_forcing_notion

section S_dense_above_upward

/-!
## Halbeisen 15.S.dense_above_upward: density above a condition persists upwards

The item observes that if a set of conditions is dense above some condition `p`, and `q` is a
condition at least `p`, then the same set is dense above `q`. The Lean statement takes the
forcing notion `P` as a standing hypothesis, as the chapter does, and uses the glossary's
`IsDenseAbove`, in which `p ≤ q` says that `q` is stronger than `p`. The claim holds for any preorder,
so the hypothesis `IsForcingNotion P` is not used in the proof.

The argument is immediate from the definition: a condition at least `q` is also at least `p`, so it
has an extension in the set.

Deferred parts: none.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.dense_above_upward. If a set of conditions `D` of a forcing notion `P` is dense
above `p`, and `p ≤ q`, then `D` is dense above `q`. -/
theorem isDenseAbove_of_le {P : Type u} [Preorder P] (hP : IsForcingNotion P)
    {p q : P} {D : Set P} (hD : IsDenseAbove p D) (hpq : p ≤ q) :
    IsDenseAbove q D := by
  -- The forcing-notion hypothesis plays no role in the argument; it is named here only so that the
  -- unused-variable linter does not flag the signature.
  have _forcingNotion := hP
  intro p' hqp'
  exact hD p' (le_trans hpq hqp')

end Halbeisen

end S_dense_above_upward

section S_dense_embedding_not_surjective

/-!
## Halbeisen 15.S.dense_embedding_not_surjective: dense embeddings need not be surjective

The item is a remark after the definition of a dense embedding between forcing notions. It says that
the map of a dense embedding need not be surjective, and so in general it is not an isomorphism. We
render this as an existence statement: there are forcing notions `P` and `Q`, and a dense embedding
`h : P → Q`, such that `h` is not surjective and no order isomorphism `P ≃o Q` agrees with `h`. The
definitions of forcing notion and dense embedding are the glossary's `IsForcingNotion` and
`IsDenseEmbedding`, and the forcing notions are taken in universe 0 as the book's posets are.

The book exhibits no object, so the witness is chosen here. Its forcing notion `P` is the tree of finite
binary strings ordered by extension, and `Q` adds a new least condition below it. The map `h` sends
each string to itself and misses the new least condition. The item is not formalized as a statement
about one particular dense embedding.
-/

namespace Halbeisen

open Set

/-- A finite binary string, ordered by extension: `a ≤ b` when `a` is a prefix of `b`. Its least
element is the empty string, and each string has two extensions by one more bit which have no common
extension. -/
private structure BinStr where
  bits : List Bool

private instance : Preorder BinStr where
  le a b := a.bits <+: b.bits
  le_refl a := List.prefix_refl a.bits
  le_trans a b c hab hbc := hab.trans hbc

/-- Two one-bit extensions of the same string have no common extension, since the bit at the
position after the common prefix would have to be both `false` and `true`. -/
private lemma binStr_not_compatible (l : List Bool) :
    ¬ Compatible (· ≤ ·) (⟨l ++ [false]⟩ : BinStr) ⟨l ++ [true]⟩ := by
  rintro ⟨c, ⟨t₁, ht₁⟩, ⟨t₂, ht₂⟩⟩
  have h : l ++ ([false] ++ t₁) = l ++ ([true] ++ t₂) := by
    simpa [List.append_assoc] using ht₁.trans ht₂.symm
  simp at h

/-- The forcing notion of finite binary strings. -/
private lemma binStr_isForcingNotion : IsForcingNotion BinStr := by
  refine ⟨⟨⟨[]⟩, fun q => List.nil_prefix⟩, fun p => ?_⟩
  exact ⟨⟨p.bits ++ [false]⟩, ⟨p.bits ++ [true]⟩, List.prefix_append _ _,
    List.prefix_append _ _, binStr_not_compatible p.bits⟩

/-- In `WithBot BinStr`, the two one-bit extensions of a string are incompatible, since a common
extension cannot be the new least element. -/
private lemma withBot_not_compatible (l : List Bool) :
    Incompatible (· ≤ ·) ((⟨l ++ [false]⟩ : BinStr) : WithBot BinStr)
      ((⟨l ++ [true]⟩ : BinStr) : WithBot BinStr) := by
  rintro ⟨c, hc₁, hc₂⟩
  induction c using WithBot.recBotCoe with
  | bot => exact absurd hc₁ (by simp)
  | coe c' =>
    exact binStr_not_compatible l ⟨c', WithBot.coe_le_coe.mp hc₁, WithBot.coe_le_coe.mp hc₂⟩

/-- The forcing notion `P` with a new least condition added below it, realised as `WithBot`. -/
private lemma withBot_binStr_isForcingNotion : IsForcingNotion (WithBot BinStr) := by
  refine ⟨⟨⊥, fun q => bot_le⟩, fun p => ?_⟩
  induction p using WithBot.recBotCoe with
  | bot =>
    exact ⟨((⟨[false]⟩ : BinStr) : WithBot BinStr), ((⟨[true]⟩ : BinStr) : WithBot BinStr),
      bot_le, bot_le, withBot_not_compatible []⟩
  | coe a =>
    exact ⟨((⟨a.bits ++ [false]⟩ : BinStr) : WithBot BinStr),
      ((⟨a.bits ++ [true]⟩ : BinStr) : WithBot BinStr),
      WithBot.coe_le_coe.mpr (List.prefix_append _ _),
      WithBot.coe_le_coe.mpr (List.prefix_append _ _), withBot_not_compatible a.bits⟩

/-- The map embedding `BinStr` into `WithBot BinStr`, which misses the new least element. -/
private lemma withBot_coe_isDenseEmbedding :
    IsDenseEmbedding (fun a : BinStr => ((a : BinStr) : WithBot BinStr)) := by
  refine ⟨fun p₀ p₁ => WithBot.coe_le_coe.symm, fun q => ?_⟩
  induction q using WithBot.recBotCoe with
  | bot => exact ⟨⟨[]⟩, bot_le⟩
  | coe a => exact ⟨a, le_rfl⟩

private lemma withBot_coe_not_surjective :
    ¬ Function.Surjective (fun a : BinStr => ((a : BinStr) : WithBot BinStr)) := by
  intro hs
  obtain ⟨p, hp⟩ := hs ⊥
  exact WithBot.coe_ne_bot hp

/-- Halbeisen 15.S.dense_embedding_not_surjective. A dense embedding between forcing notions need not
be surjective, and it need not be an order isomorphism: there are forcing notions `P` and `Q` and a
dense embedding `h : P → Q` which is not surjective and which is not the underlying map of any order
isomorphism `P ≃o Q`. -/
theorem exists_dense_embedding_not_surjective :
    ∃ (P Q : Type) (_ : Preorder P) (_ : Preorder Q) (h : P → Q),
      IsForcingNotion P ∧ IsForcingNotion Q ∧ IsDenseEmbedding h ∧
        ¬ Function.Surjective h ∧ ¬ ∃ e : P ≃o Q, ⇑e = h := by
  refine ⟨BinStr, WithBot BinStr, inferInstance, inferInstance,
    fun a => ((a : BinStr) : WithBot BinStr), binStr_isForcingNotion,
    withBot_binStr_isForcingNotion, withBot_coe_isDenseEmbedding, withBot_coe_not_surjective, ?_⟩
  rintro ⟨e, he⟩
  exact withBot_coe_not_surjective (by rw [← he]; exact e.surjective)

end Halbeisen

end S_dense_embedding_not_surjective

section I15_5

/-!
## Halbeisen 15.5: the antisymmetric quotient of a forcing notion

The item passes from a forcing notion `P` to the quotient `P̃` by the equivalence relation
"`p ≤ q` and `q ≤ p`", ordered by the order induced from `P`. The Lean quotient is Mathlib's
`Antisymmetrization P (· ≤ ·)`, whose elements are `toAntisymmetrization (· ≤ ·) p`, and whose
partial order satisfies `toAntisymmetrization (· ≤ ·) p ≤ toAntisymmetrization (· ≤ ·) q` exactly when
`p ≤ q`, so the book's `≼` is Mathlib's order on the quotient. The three claims formalised are:
the quotient order is anti-symmetric; the quotient is a forcing notion when `P` is one; and the map
`p ↦ [p]` is a dense embedding from `P` to `P̃`, in the sense of the glossary's `IsDenseEmbedding`.
The standing hypothesis that `P` is a forcing notion is `IsForcingNotion P`, since the book opens the
item with "let `P` be a forcing notion"; it is not needed for anti-symmetry, but it is kept because the
item is stated for forcing notions. The book's further claim that `P̃` is equivalent to `P` is not
formalised: equivalence of forcing notions is defined through generic extensions of a ground model,
so it is a deferred meta-mathematical claim (class `DEFERRED_META`).
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.5. In the quotient of a forcing notion `P` by the relation "`p ≤ q` and `q ≤ p`",
the induced order is anti-symmetric: if `[p] ≼ [q]` and `[q] ≼ [p]` then `[p] = [q]`. The hypothesis
that `P` is a forcing notion is the standing one of the item. -/
theorem antisymmetrization_le_antisymm {P : Type u} [Preorder P] (_hP : IsForcingNotion P)
    (p q : P)
    (hpq : toAntisymmetrization (· ≤ ·) p ≤ toAntisymmetrization (· ≤ ·) q)
    (hqp : toAntisymmetrization (· ≤ ·) q ≤ toAntisymmetrization (· ≤ ·) p) :
    toAntisymmetrization (· ≤ ·) p = toAntisymmetrization (· ≤ ·) q :=
  le_antisymm hpq hqp

/-- Halbeisen 15.5. If `P` is a forcing notion, so is its quotient `P̃` by the relation
"`p ≤ q` and `q ≤ p`", with the induced order. -/
theorem isForcingNotion_antisymmetrization {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsForcingNotion (Antisymmetrization P (· ≤ ·)) := by
  obtain ⟨⟨p₀, hp₀⟩, hext⟩ := hP
  refine ⟨⟨toAntisymmetrization (· ≤ ·) p₀, ?_⟩, ?_⟩
  · intro x
    obtain ⟨a, rfl⟩ : ∃ a, toAntisymmetrization (· ≤ ·) a = x :=
      ⟨ofAntisymmetrization (· ≤ ·) x, toAntisymmetrization_ofAntisymmetrization (· ≤ ·) x⟩
    exact toAntisymmetrization_le_toAntisymmetrization_iff.mpr (hp₀ a)
  · intro x
    obtain ⟨a, rfl⟩ : ∃ a, toAntisymmetrization (· ≤ ·) a = x :=
      ⟨ofAntisymmetrization (· ≤ ·) x, toAntisymmetrization_ofAntisymmetrization (· ≤ ·) x⟩
    obtain ⟨q₁, q₂, h₁, h₂, hinc⟩ := hext a
    refine ⟨toAntisymmetrization (· ≤ ·) q₁, toAntisymmetrization (· ≤ ·) q₂,
      toAntisymmetrization_le_toAntisymmetrization_iff.mpr h₁,
      toAntisymmetrization_le_toAntisymmetrization_iff.mpr h₂, ?_⟩
    rintro ⟨z, hz₁, hz₂⟩
    obtain ⟨r, rfl⟩ : ∃ r, toAntisymmetrization (· ≤ ·) r = z :=
      ⟨ofAntisymmetrization (· ≤ ·) z, toAntisymmetrization_ofAntisymmetrization (· ≤ ·) z⟩
    exact hinc ⟨r, toAntisymmetrization_le_toAntisymmetrization_iff.mp hz₁,
      toAntisymmetrization_le_toAntisymmetrization_iff.mp hz₂⟩

/-- Halbeisen 15.5. For a forcing notion `P`, the map `p ↦ [p]` from `P` to its quotient `P̃` is a
dense embedding: it preserves and reflects the order, and every element of the quotient lies above
the class of some condition. -/
theorem isDenseEmbedding_toAntisymmetrization {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsDenseEmbedding (toAntisymmetrization (α := P) (· ≤ ·)) := by
  have _standing : IsForcingNotion P := hP
  exact ⟨fun _ _ => toAntisymmetrization_le_toAntisymmetrization_iff.symm, fun q =>
    ⟨ofAntisymmetrization (· ≤ ·) q,
      le_of_eq (toAntisymmetrization_ofAntisymmetrization (· ≤ ·) q).symm⟩⟩

end Halbeisen

end I15_5

section I15_14

/-!
## Halbeisen 15.14: the ultrafilter forcing is σ-closed

The item states that the ultrafilter forcing `U` is σ-closed, in the sense of the glossary notion
`Halbeisen.IsSigmaClosed`: every increasing ω-sequence of conditions has an upper bound. The conditions
of `U` are the infinite subsets of ω, ordered by almost inclusion in reverse. That `U` is a forcing
notion is a separate item (`Halbeisen.ultrafilterForcing_isForcingNotion`, from where `U` is
introduced); here the book only refers to it by that description, so it is not restated.

The proof is a diagonal construction. Given a decreasing (modulo finite sets) sequence of infinite
sets, each term is shrunk to the intersection of the terms up to it, which stays infinite. One
element is then picked from each of these intersections, at least as large as its index. The picked
elements form an infinite set that is almost contained in every term of the sequence.

Nothing in this item is deferred; the item has a single claim.
-/

namespace Halbeisen

open Set

/-- A decreasing (modulo finite sets) sequence of infinite sets has an infinite set almost contained
in each of them. The witness picks one element from each finite intersection of initial terms, at
least as large as its index. -/
private lemma exists_infinite_almost_subset (s : ℕ → Set ℕ) (hinf : ∀ n, (s n).Infinite)
    (hfin : ∀ m k : ℕ, m < k → (s k \ s m).Finite) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ n : ℕ, (y \ s n).Finite := by
  -- The intersection of the terms up to `n` is infinite: it misses only finitely many elements
  -- of `s n`.
  have hBinf : ∀ n : ℕ, {x : ℕ | ∀ i ≤ n, x ∈ s i}.Infinite := by
    intro n
    have hF : (⋃ i ∈ Set.Iic n, (s n \ s i)).Finite := by
      refine (Set.finite_Iic n).biUnion fun i hi => ?_
      rcases (Set.mem_Iic.mp hi).eq_or_lt with h | h
      · subst h
        simp
      · exact hfin i n h
    refine Set.Infinite.mono ?_ ((hinf n).sdiff hF)
    intro x hx
    show ∀ i ≤ n, x ∈ s i
    intro i hi
    by_contra hxi
    exact hx.2 (Set.mem_iUnion₂.mpr ⟨i, hi, hx.1, hxi⟩)
  -- Choose `a n` in the intersection of the terms up to `n`, with `n ≤ a n`.
  have hex : ∀ n : ℕ, ∃ x : ℕ, (∀ i ≤ n, x ∈ s i) ∧ n ≤ x := by
    intro n
    obtain ⟨x, hx, hnx⟩ := (hBinf n).exists_gt n
    exact ⟨x, hx, hnx.le⟩
  choose a ha hna using hex
  refine ⟨Set.range a, ?_, ?_⟩
  · apply Set.infinite_of_not_bddAbove
    rintro ⟨M, hM⟩
    have h1 : a (M + 1) ≤ M := hM (Set.mem_range_self (M + 1))
    have h2 := hna (M + 1)
    omega
  · intro n
    refine ((Set.finite_Iio n).image a).subset ?_
    rintro x ⟨⟨k, rfl⟩, hxn⟩
    by_cases hkn : k < n
    · exact ⟨k, Set.mem_Iio.mpr hkn, rfl⟩
    · exact absurd (ha k n (by omega)) hxn

/-- Halbeisen 15.14. The ultrafilter forcing `U` is σ-closed: every increasing sequence of
conditions of `U` has an upper bound in `U`. -/
theorem ultrafilterForcing_isSigmaClosed : IsSigmaClosed UltrafilterForcing := by
  intro p hp
  obtain ⟨y, hyinf, hy⟩ := exists_infinite_almost_subset (fun n => (p n).1) (fun n => (p n).2)
    (fun m k h => (UltrafilterForcing.le_iff _ _).mp (hp m k h))
  exact ⟨⟨y, hyinf⟩, fun n => (UltrafilterForcing.le_iff _ _).mpr (hy n)⟩

end Halbeisen

end I15_14

section S_cohen_kappa_ccc

/-!
## Halbeisen 15.S.cohen_kappa_ccc: the Cohen posets satisfy the countable chain condition

The item is an unnumbered remark: for a cardinal `κ`, the Cohen poset `C_κ` satisfies the countable
chain condition, which the book obtains from its corollary on finite partial functions with countable
range (Corollary 14.3). The Lean statement is `CCC (CohenPoset κ)`, using the glossary notions
`CohenPoset` and `CCC`.

The book defines `C_κ` only for `κ > 0`, so the statement carries the hypothesis `0 < κ`. This is the
standing domain of the definition, which the glossary's `CohenPoset` drops; it is not an extra
assumption. The claim is therefore stated exactly for the posets the book defines. The proof applies
the chain condition for finite partial functions with countable codomain (Halbeisen 14.3, the Lean
`fnPoset_ccc`) with codomain `Fin 2`, which is countable. The positivity hypothesis is not needed for
this argument and is carried only to match the book's domain of definition.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.cohen_kappa_ccc. For every positive cardinal `κ`, the Cohen poset `C_κ` satisfies
the countable chain condition. -/
theorem cohenPoset_ccc (κ : Cardinal.{u}) (hκ : 0 < κ) : CCC (CohenPoset κ) := by
  have _hpos := hκ
  exact fnPoset_ccc

end Halbeisen

end S_cohen_kappa_ccc

section S_omega1_cc_iff_ccc

/-!
## Halbeisen 15.S.omega1_cc_iff_ccc: the ℵ₁-chain condition is the ccc

The item observes that the κ-chain condition at κ = ω₁ is the countable chain condition: an antichain has
cardinality below ℵ₁ exactly when it is countable. The Lean `IsKappaCC (Cardinal.aleph 1) P` is the glossary
κ-cc notion at ℵ₁, and `CCC P` is the glossary ccc notion. The claim is stated for a forcing notion `P`,
as the book's standing context for κ-cc requires, by adding the hypothesis `IsForcingNotion P`. The book
takes κ regular; the cardinal ℵ₁ is regular, so the standing regularity holds for the instance stated and
no hypothesis is added for it. The proof is the glossary bridge `isKappaCC_aleph_one_iff`, which does not
use the forcing hypothesis; that hypothesis is referenced only so that it is not reported as unused. Mathlib's
`IsAntichain` is not used.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.omega1_cc_iff_ccc. For a forcing notion `P`, the ℵ₁-chain condition holds exactly
when `P` satisfies the countable chain condition. -/
theorem omega1_cc_iff_ccc {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsKappaCC (Cardinal.aleph 1) P ↔ CCC P :=
  (fun _ => isKappaCC_aleph_one_iff P) hP

end Halbeisen

end S_omega1_cc_iff_ccc

section S_kappa_omega_from_continuum

/-!
## Halbeisen 15.S.kappa_omega_from_continuum: the power condition for a continuum of size kappa

An unnumbered remark in the text, made after the forcing constructions of the chapter: if the continuum is
a given cardinal `κ`, then `κ` must satisfy `κ ^ ℵ₀ = κ`, because the continuum absorbs countable powers
(`𝔠 ^ ℵ₀ = 𝔠`). The remark adds that this power condition is the only requirement on `κ` for forcing
the continuum to have size `κ`. Here `ω` as an exponent is `Cardinal.aleph0`, and `𝔠` is
`Cardinal.continuum`; both are cardinals in `Cardinal.{0}`. Mathlib's `Cardinal.continuum_power_aleph0`
is the counterpart of the absorption identity.

Formalized: the absorption identity `𝔠 ^ ℵ₀ = 𝔠`, and the necessity of the power condition, that
`𝔠 = κ` implies `κ ^ ℵ₀ = κ`. Not formalized (class DEFERRED_META): the sufficiency of the power
condition, namely that `κ ^ ℵ₀ = κ` makes it possible to force `𝔠 = κ`. That statement concerns a
forcing extension `V[G]` and is the content of Theorem 15.22, which is not part of this file. No
hypothesis is added to either statement.
-/

namespace Halbeisen

open Set

/-- Halbeisen 15.S.kappa_omega_from_continuum. The continuum absorbs countable powers: the power of
`𝔠` to the countable cardinal `ℵ₀` is `𝔠` again. The book uses this as its reason for the remark
that follows. -/
theorem continuum_power_aleph0_eq :
    Cardinal.continuum.{0} ^ Cardinal.aleph0.{0} = Cardinal.continuum.{0} :=
  Cardinal.continuum_power_aleph0

/-- Halbeisen 15.S.kappa_omega_from_continuum. If the continuum is the cardinal `κ`, then `κ` satisfies
`κ ^ ℵ₀ = κ`. This is the necessary condition on `κ` recorded by the remark; its sufficiency is not
formalized here. -/
theorem power_aleph0_eq_of_continuum_eq (κ : Cardinal.{0}) (h : Cardinal.continuum.{0} = κ) :
    κ ^ Cardinal.aleph0.{0} = κ := by
  subst h
  exact Cardinal.continuum_power_aleph0

end Halbeisen

end S_kappa_omega_from_continuum

section I15_23

/-!
## Halbeisen 15.23: countable powers of cardinals of uncountable cofinality

The item has two parts, both about countable powers of cardinals. Part (a) says that a cardinal `κ`
of cofinality above ω, such that every cardinal below `κ` has countable power at most `κ`, satisfies
`κ^ω = κ`. Part (b) says that if `ω_{α+1} = 2^{ω_α}` for some ordinal `α`, then `ω_{α+1}^ω = ω_{α+1}`.
Cardinals are the `Cardinal.{0}` values of the glossary, `cf(κ)` is `Ordinal.cof κ.ord`, and `ω_α` is
`Cardinal.aleph α`, as in the glossary's standing notation.

The book writes `cf(κ) > ω` for a cardinal `κ`, where `cf` is defined only for infinite cardinals. The
statement therefore assumes `ℵ₀ ≤ κ`. This hypothesis follows from the cofinality condition, since the
cofinality of a finite ordinal is below `ℵ₀`, so it adds nothing. In part (b) the book's phrase "for some
ordinal `α`" is read as a universal statement: for every ordinal `α` with `ω_{α+1} = 2^{ω_α}`, the power
`ω_{α+1}^ω` equals `ω_{α+1}`. The existential reading "some `α` satisfies both the equation and the
conclusion" is weaker and is not the book's claim, since the book's proof uses only the equation.

Both parts are proved here along the book's argument. Part (a) writes the countable powers of `κ` as a
union over the initial segments of `κ`, each of which has cardinality below `κ`, and bounds the union by
`κ · κ = κ`. Part (b) uses the power rule `(2^λ)^ω = 2^(λ · ω)` and the absorption `λ · ω = λ`.
-/

open scoped Ordinal

/-- Auxiliary form of 15.23(a) for a linear order of well-founded type: the countable power of the
cardinality of `α` equals that cardinality. Every countable sequence in `α` is bounded, because the
cofinality of `α` exceeds `ω`, so `α^ω` is covered by the sets of sequences below a fixed element of `α`. -/
private theorem pow_aleph0_eq_self_of_cof_gt {α : Type} [LinearOrder α] [WellFoundedLT α]
    (hα : Cardinal.ord (Cardinal.mk α) = typeLT α) (hcf : Cardinal.aleph0 < Order.cof α)
    (hpow : ∀ lam : Cardinal.{0}, lam < Cardinal.mk α → lam ^ Cardinal.aleph0 ≤ Cardinal.mk α) :
    Cardinal.mk α ^ Cardinal.aleph0 = Cardinal.mk α := by
  have hcof : Order.cof α ≤ Cardinal.mk α := Order.cof_le_cardinalMk α
  have hℵ : Cardinal.aleph0 ≤ Cardinal.mk α := hcf.le.trans hcof
  -- every sequence in `α` is bounded, since a cofinal range would have cardinality at most ω
  have hbdd : ∀ f : ℕ → α, ∃ a : α, ∀ n, f n < a := by
    intro f
    by_contra hne
    have hne' : ∀ a : α, ∃ n, a ≤ f n := fun a => by
      by_contra h
      exact hne ⟨a, fun n => not_le.1 (fun hn => h ⟨n, hn⟩)⟩
    have hcof' : IsCofinal (Set.range f) := fun a => by
      obtain ⟨n, hn⟩ := hne' a
      exact ⟨f n, ⟨n, rfl⟩, hn⟩
    have h1 := Order.cof_le hcof'
    have h2 : Cardinal.mk (Set.range f) ≤ Cardinal.aleph0 :=
      Cardinal.mk_range_le.trans (le_of_eq Cardinal.mk_nat)
    exact absurd (h1.trans h2) (not_le.2 hcf)
  have hcover : (Set.univ : Set (ℕ → α)) = ⋃ a : α, Set.pi Set.univ fun _ : ℕ => Set.Iio a := by
    ext f
    simp only [Set.mem_univ, Set.mem_iUnion, Set.mem_pi, Set.mem_Iio, true_implies, true_iff]
    exact hbdd f
  -- the sequences below a fixed `a` have cardinality at most `α^ω`, which is at most `κ`
  have hfib : ∀ a : α, Cardinal.mk (Set.pi Set.univ fun _ : ℕ => Set.Iio a) ≤ Cardinal.mk α := by
    intro a
    have hlt : Cardinal.mk (Set.Iio a) < Cardinal.mk α := Cardinal.mk_Iio_lt a hα
    have h1 : Cardinal.mk (Set.pi Set.univ fun _ : ℕ => Set.Iio a)
        = Cardinal.mk (Set.Iio a) ^ Cardinal.aleph0 := by
      rw [← Cardinal.mk_nat, Cardinal.power_def]
      exact Cardinal.mk_congr (Equiv.Set.univPi _)
    rw [h1]
    exact hpow _ hlt
  have hbound : Cardinal.mk (Set.univ : Set (ℕ → α)) ≤ Cardinal.mk α := by
    rw [hcover]
    refine (Cardinal.mk_iUnion_le _).trans ?_
    calc Cardinal.mk α * ⨆ a : α, Cardinal.mk (Set.pi Set.univ fun _ : ℕ => Set.Iio a)
        ≤ Cardinal.mk α * Cardinal.mk α := by
          gcongr
          exact ciSup_le' hfib
      _ = Cardinal.mk α := Cardinal.mul_eq_self hℵ
  have hsize : Cardinal.mk (Set.univ : Set (ℕ → α)) = Cardinal.mk α ^ Cardinal.aleph0 := by
    rw [Cardinal.mk_univ, ← Cardinal.mk_nat, Cardinal.power_def]
  apply le_antisymm
  · rw [← hsize]
    exact hbound
  · calc Cardinal.mk α = Cardinal.mk α ^ (1 : Cardinal.{0}) := (pow_one _).symm
      _ ≤ Cardinal.mk α ^ Cardinal.aleph0 :=
        Cardinal.power_le_power_left (Cardinal.aleph0_pos.trans_le hℵ).ne' Cardinal.one_le_aleph0

namespace Halbeisen

/-- Halbeisen 15.23(a). If `κ` is a cardinal of cofinality above `ω` and every cardinal `λ < κ`
satisfies `λ^ω ≤ κ`, then `κ^ω = κ`. -/
theorem cardinal_pow_aleph0_eq_self_of_cof_gt_aleph0 (κ : Cardinal.{0})
    (hκ : Cardinal.aleph0 ≤ κ) (hcf : Cardinal.aleph0 < Ordinal.cof κ.ord)
    (hpow : ∀ lam : Cardinal.{0}, lam < κ → lam ^ Cardinal.aleph0 ≤ κ) :
    κ ^ Cardinal.aleph0 = κ := by
  -- `ℵ₀ ≤ κ` already follows from `hcf`, so the argument below does not use `hκ`.
  have _ := hκ
  obtain ⟨_, _, hα⟩ := Cardinal.exists_ord_eq_type_lt κ.out
  rw [Cardinal.mk_out] at hα
  have hcf' : Cardinal.aleph0 < Order.cof κ.out := by
    rw [hα, Ordinal.cof_type] at hcf
    exact hcf
  have key := pow_aleph0_eq_self_of_cof_gt (α := κ.out) (by rw [Cardinal.mk_out]; exact hα) hcf'
    (by rw [Cardinal.mk_out]; exact hpow)
  rw [Cardinal.mk_out] at key
  exact key

/-- Halbeisen 15.23(b). For every ordinal `α` with `ω_{α+1} = 2^{ω_α}`, the countable power of
`ω_{α+1}` equals `ω_{α+1}`. -/
theorem aleph_succ_pow_aleph0_eq_aleph_succ (α : Ordinal.{0})
    (h : Cardinal.aleph (α + 1) = (2 : Cardinal.{0}) ^ Cardinal.aleph α) :
    Cardinal.aleph (α + 1) ^ Cardinal.aleph0 = Cardinal.aleph (α + 1) := by
  rw [h, ← Cardinal.power_mul, mul_comm, Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph α)
    (Cardinal.aleph0_le_aleph α) Cardinal.aleph0_ne_zero]

end Halbeisen

end I15_23

section S_k_alpha_closed

/-!
## Halbeisen 15.S.k_alpha_closed: the posets K_α are ω_{α+1}-closed

An unnumbered remark after the definition of the posets `K_α`, which refers to Fact 15.24 for the
closure property. The remark has two parts: the successor cardinal `ω_{α+1}` is an infinite successor
cardinal and therefore regular, and so the poset `K_α` is `ω_{α+1}`-closed in the sense of the glossary
notion `Halbeisen.IsKappaClosed`. Both parts are formalized, as two theorems. The regularity is stated for
the specific cardinal `ℵ_{α+1}`, in the glossary notion `Halbeisen.IsRegularCardinal`, and the closure is
stated for `Halbeisen.KPoset α`.

The remark's "and therefore" is read as an inference from regularity. The closure theorem is stated
without a regularity hypothesis: regularity of `ℵ_{α+1}` is a theorem of this formalization, and the proof
of closure uses it. The same holds for the requirement that κ be infinite in `κ`-closed:
`ℵ_{α+1}` is infinite, so no hypothesis is added for it.

Nothing in this item is deferred; both claims are stated.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.k_alpha_closed. For every ordinal `α`, the cardinal `ω_{α+1}` is an infinite
successor cardinal, and so it is regular. -/
theorem aleph_add_one_isRegularCardinal (α : Ordinal.{u}) :
    IsRegularCardinal (Cardinal.aleph (α + 1)) :=
  (isRegularCardinal_iff _).2 (Cardinal.isRegular_aleph_add_one α)

/-- Two defined values of a chain of conditions agree: if `ξ₀` and `ξ` are below `γ` and both
conditions are defined at a point `x`, then they take the same value there. -/
private theorem chain_values_agree {α γ : Ordinal.{u}} (p : Ordinal.{u} → KPoset α)
    (hp : ∀ ξ η : Ordinal.{u}, ξ < γ → η < γ → ξ < η → p ξ ≤ p η)
    (x : (Cardinal.aleph (α + 1)).ord.ToType) (ξ₀ ξ : Ordinal.{u}) (h₀ : ξ₀ < γ) (h : ξ < γ)
    (hx₀ : (p ξ₀).1 x ≠ none) (hx : (p ξ).1 x ≠ none) : (p ξ).1 x = (p ξ₀).1 x := by
  rcases lt_trichotomy ξ ξ₀ with hlt | rfl | hgt
  · exact ((KPoset.le_iff _ _).1 (hp ξ ξ₀ h h₀ hlt) x hx).symm
  · rfl
  · exact (KPoset.le_iff _ _).1 (hp ξ₀ ξ h₀ h hgt) x hx₀

/-- Halbeisen 15.S.k_alpha_closed. For every ordinal `α`, the poset `K_α` is `ω_{α+1}`-closed: every
increasing family of conditions of `K_α` indexed by an ordinal below `ω_{α+1}` has a common upper bound
in `K_α`. -/
theorem kPoset_isKappaClosed (α : Ordinal.{u}) :
    IsKappaClosed (Cardinal.aleph (α + 1)) (KPoset α) := by
  classical
  intro γ hγ p hp
  -- The candidate upper bound: at each point, the value of any condition of the chain defined there.
  obtain ⟨f, hf⟩ : ∃ f : (Cardinal.aleph (α + 1)).ord.ToType →
      Option (Set (Cardinal.aleph α).ord.ToType),
      ∀ x, f x = if h : ∃ ξ, ξ < γ ∧ ((p ξ).1 x).isSome then (p (Classical.choose h)).1 x
        else none :=
    ⟨_, fun _ => rfl⟩
  have hval : ∀ x ξ, ξ < γ → (p ξ).1 x ≠ none → f x = (p ξ).1 x := by
    intro x ξ hξ hx
    have hex : ∃ ξ, ξ < γ ∧ ((p ξ).1 x).isSome := ⟨ξ, hξ, Option.isSome_iff_ne_none.2 hx⟩
    rw [hf x]
    simp only [hex, ↓reduceDIte]
    obtain ⟨h₀, hs₀⟩ := Classical.choose_spec hex
    exact (chain_values_agree p hp x _ ξ h₀ hξ (Option.isSome_iff_ne_none.1 hs₀) hx).symm
  have hdom : ∀ x, (f x).isSome → ∃ ξ, ξ < γ ∧ ((p ξ).1 x).isSome := by
    intro x hx
    by_contra hne
    rw [hf x] at hx
    simp [hne] at hx
  -- The domain of the candidate lies in a union of fewer than `ω_{α+1}` domains.
  have hsub : {x | (f x).isSome} ⊆
      ⋃ i : γ.ToType, {x | ((p (i : Ordinal)).1 x).isSome} := by
    intro x hx
    obtain ⟨ξ, hξ, hs⟩ := hdom x hx
    simp only [Set.mem_iUnion]
    refine ⟨Ordinal.ToType.mk ⟨ξ, hξ⟩, ?_⟩
    have hcoe : ((Ordinal.ToType.mk ⟨ξ, hξ⟩ : γ.ToType) : Ordinal) = ξ := by simp
    rw [hcoe]
    exact hs
  have hι : Cardinal.mk γ.ToType < Cardinal.aleph (α + 1) := by
    rw [Cardinal.mk_toType]
    exact Cardinal.lt_ord.1 hγ
  have hunion : Cardinal.mk (⋃ i : γ.ToType, {x | ((p (i : Ordinal)).1 x).isSome}) <
      Cardinal.aleph (α + 1) :=
    (Cardinal.card_iUnion_lt_iff_forall_of_isRegular (Cardinal.isRegular_aleph_add_one α) hι).2
      fun i => (p (i : Ordinal)).2
  have hcard : Cardinal.mk {ξ // (f ξ).isSome} < Cardinal.aleph (α + 1) :=
    lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset hsub) hunion
  refine ⟨⟨f, hcard⟩, fun ξ hξ => (KPoset.le_iff _ _).2 fun x hx => ?_⟩
  exact hval x ξ hξ hx

end Halbeisen

end S_k_alpha_closed

section S_omega1_closed_iff_sigma_closed

/-!
## Halbeisen 15.S.omega1_closed_iff_sigma_closed: the ω₁-closed forcing notions are the σ-closed ones

The item observes that, for a forcing notion, closure under increasing sequences of countable length
is the same as closure under increasing ω-sequences. The Lean `IsKappaClosed (Cardinal.aleph 1) P` is
the glossary κ-closed notion at κ = ℵ₁, which is an infinite cardinal, so the book's standing
infinitude of κ holds and no hypothesis is added for it. `IsSigmaClosed P` is the glossary σ-closed
notion. The statement is made for a forcing notion `P`, as the book's standing context for κ-closed
requires, by the hypothesis `IsForcingNotion P`. That hypothesis is not needed for the equivalence
(for an empty `P` both sides hold, and for a non-empty `P` the length-zero case is witnessed by any
condition), but it is kept as the book's standing context. The ω₁ of the book is the cardinal
`Cardinal.aleph 1`.

The proof has two directions. Given ℵ₁-closure, a sequence indexed by ℕ is extended to a family
indexed by the ordinals below ω, which is countable, so an upper bound for the whole family bounds
the sequence. Given σ-closure, a family indexed by a countable ordinal `γ` is reduced to a monotone
ℕ-indexed sequence of ordinals below `γ` that is cofinal in `γ`; its upper bound bounds the family.
The length-zero case uses that `P` has a least element.
-/

namespace Halbeisen

universe u

/-- A countable ordinal `γ`, nonzero, admits a monotone sequence of ordinals below `γ` that is
cofinal in `γ`. The sequence is obtained from a surjection of `ℕ` onto the ordinals below `γ` by
taking, at stage `n`, the supremum of the first `n + 1` values. -/
private theorem exists_monotone_cofinal_seq {γ : Ordinal.{u}} (hγ : 0 < γ)
    (hc : γ < Cardinal.ord (Cardinal.aleph 1)) :
    ∃ s : ℕ → Ordinal.{u}, (∀ n, s n < γ) ∧ (∀ m k : ℕ, m ≤ k → s m ≤ s k) ∧
      ∀ ξ : Ordinal.{u}, ξ < γ → ∃ n : ℕ, ξ ≤ s n := by
  rw [Cardinal.ord_aleph] at hc
  have hcount : (Set.Iio γ).Countable := Cardinal.countable_Iio_of_lt_omega_one hc
  have : Countable (Set.Iio γ) := hcount.to_subtype
  have : Nonempty (Set.Iio γ) := ⟨⟨0, hγ⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set.Iio γ)
  refine ⟨fun n => (Finset.range (n + 1)).sup (fun k => ((f k : Set.Iio γ) : Ordinal.{u})), ?_, ?_, ?_⟩
  · intro n
    dsimp only
    rw [Finset.sup_lt_iff (by rw [bot_eq_zero]; exact hγ)]
    intro b _
    exact Set.mem_Iio.mp (f b).2
  · intro m k hmk
    dsimp only
    exact Finset.sup_mono (Finset.range_subset_range.mpr (by omega))
  · intro ξ hξ
    obtain ⟨n, hn⟩ := hf ⟨ξ, hξ⟩
    refine ⟨n, ?_⟩
    have h1 : ((f n : Set.Iio γ) : Ordinal.{u}) = ξ := congrArg Subtype.val hn
    rw [← h1]
    dsimp only
    exact Finset.le_sup (f := fun k => ((f k : Set.Iio γ) : Ordinal.{u}))
      (Finset.mem_range.mpr (Nat.lt_succ_self n))

/-- Halbeisen 15.S.omega1_closed_iff_sigma_closed. For a forcing notion `P`, the poset is ℵ₁-closed
exactly when it is σ-closed. -/
theorem omega1_closed_iff_sigma_closed {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsKappaClosed (Cardinal.aleph 1) P ↔ IsSigmaClosed P := by
  have hω : Ordinal.omega0.{u} < Cardinal.ord (Cardinal.aleph 1) := by
    rw [Cardinal.ord_aleph, ← Ordinal.omega_zero]
    exact Ordinal.omega_lt_omega.mpr zero_lt_one
  constructor
  · intro h p hp
    have hex : ∀ ξ : Ordinal.{u}, ∃ n : ℕ, ξ < Ordinal.omega0 → ξ = (n : Ordinal.{u}) := by
      intro ξ
      by_cases hξ : ξ < Ordinal.omega0
      · obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hξ
        exact ⟨n, fun _ => hn⟩
      · exact ⟨0, fun h' => absurd h' hξ⟩
    choose ν hν using hex
    obtain ⟨q, hq⟩ := h Ordinal.omega0 hω (fun ξ => p (ν ξ)) (by
      intro ξ η hξ hη hξη
      have hlt : (ν ξ : Ordinal.{u}) < (ν η : Ordinal.{u}) := by
        rw [← hν ξ hξ, ← hν η hη]
        exact hξη
      exact hp (ν ξ) (ν η) (Nat.cast_lt.mp hlt))
    refine ⟨q, fun n => ?_⟩
    have hn : (n : Ordinal.{u}) < Ordinal.omega0 := Ordinal.natCast_lt_omega0 n
    have hνn : ν n = n := Nat.cast_injective (hν n hn).symm
    have h1 : p (ν (n : Ordinal.{u})) ≤ q := hq _ hn
    rw [hνn] at h1
    exact h1
  · intro h
    obtain ⟨p₀, -⟩ := hP.1
    intro γ hγ p hp
    rcases eq_zero_or_pos γ with h0 | hpos
    · subst h0
      exact ⟨p₀, fun ξ hξ => absurd hξ (not_lt.mpr zero_le)⟩
    · obtain ⟨s, hs_lt, hs_mono, hs_cof⟩ := exists_monotone_cofinal_seq hpos hγ
      obtain ⟨q, hq⟩ := h (fun n => p (s n)) (by
        intro m k hmk
        rcases (hs_mono m k hmk.le).lt_or_eq with hlt | heq
        · exact hp (s m) (s k) (hs_lt m) (hs_lt k) hlt
        · show p (s m) ≤ p (s k)
          rw [heq])
      refine ⟨q, fun ξ hξ => ?_⟩
      obtain ⟨n, hn⟩ := hs_cof ξ hξ
      rcases hn.lt_or_eq with hlt | heq
      · exact (hp ξ (s n) hξ (hs_lt n) hlt).trans (hq n)
      · rw [heq]
        exact hq n

end Halbeisen

end S_omega1_closed_iff_sigma_closed

section RR113

/-!
## Halbeisen, Related Result 113: the consistency of `2^{ω_α} > ω_{α+1}`

This file records the claims of the Related Result on which values of `2^{ω_α}` can be forced for an
ordinal `α`. The book states two claims. The first is a relative-consistency claim, obtained by
adapting the forcing of Theorem 15.22: a poset with the `ω_{α+1}` chain condition, in place of the
countable chain condition, is used to realise any value `κ` of the continuum at `ω_α` whose cofinality
exceeds `ω_α`. The second is a remark that the condition `cf(κ) > ω_α` cannot be dropped, which the
book attributes to its Proposition 3.27. The remark is a statement about ZFC alone, so it is stated
here as a Lean proposition, with `ω_α` the cardinal `Cardinal.aleph α` and `cf(κ)` the cardinal
`κ.ord.cof` (the glossary's convention for an infinite cardinal). The hypothesis that `κ` is an infinite
cardinal needs no separate clause: `κ` is `2^{ℵ_α}`, which is infinite.

The consistency claim, and the generalisation by Easton's forcing that the book cites, are statements
about models of ZFC. The glossary has no notion of consistency and Lean has no model theory of ZFC here,
so they are not stated. They are recorded as deferred parts of this item.

Nothing in this file is proved. The Related Result is a cited claim of the book.
-/

namespace Halbeisen

universe u

/-- Halbeisen, Related Result 113 (necessity of the cofinality condition). For every ordinal `α` and every
cardinal `κ` with `2^{ℵ_α} = κ`, the cofinality of `κ` is greater than `ℵ_α`. This is König's theorem
in the form the book quotes as Proposition 3.27. -/
def RelatedResult.cof_gt_aleph_of_two_pow_aleph_eq : Prop :=
  ∀ (α : Ordinal.{u}) (κ : Cardinal.{u}), (2 : Cardinal.{u}) ^ Cardinal.aleph α = κ →
    Cardinal.aleph α < κ.ord.cof

end Halbeisen

end RR113

section RR114

/-!
## Halbeisen, Related Result 114: Separative forcing notions

This file states the claim of Related Result 114 that the modified order `≤*` on a forcing notion `P`
yields a forcing notion `P*` that is separative. Separativity is Chapter 21's glossary notion `IsSeparative`
(imported), stated for the forcing order of Chapter 14 on (`p ≤ q` when `q` is the stronger condition), which is
also the order used here. The poset `P*` is a type synonym for `P` with the order `p ≤* q`, which holds when every
`r` above `q` is compatible with `p`. The statement that `P*` is equivalent to `P` is a statement about
generic extensions and is not stated here (deferred). The claim is an unproved proposition, and no proof is
given.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 114 (local definition). The order `p ≤* q` on a preorder `P`: every element
`r` above `q` is compatible with `p`. -/
def starLE {P : Type u} [Preorder P] (p q : P) : Prop :=
  ∀ r : P, q ≤ r → Compatible (· ≤ ·) p r

private theorem starLE_refl {P : Type u} [Preorder P] (p : P) : starLE p p := by
  unfold starLE
  intro r hr
  unfold Compatible
  exact ⟨r, hr, le_rfl⟩

private theorem starLE_trans {P : Type u} [Preorder P] {p q s : P} (hpq : starLE p q)
    (hqs : starLE q s) : starLE p s := by
  unfold starLE at *
  intro r hr
  obtain ⟨t, hqt, hrt⟩ := hqs r hr
  obtain ⟨w, hpw, htw⟩ := hpq t hqt
  unfold Compatible
  exact ⟨w, hpw, le_trans hrt htw⟩

-- LOCAL DEF
/-- Halbeisen, Related Result 114 (local construction). The poset `P*`: a type synonym for `P`, carrying
the order `≤*`. -/
def StarPoset (P : Type u) : Type u := P

-- LOCAL DEF
/-- Halbeisen, Related Result 114 (local construction). The order `≤*` on `P` is a preorder: it is
reflexive, and transitive by passing a common upper bound through the two hypotheses. -/
instance StarPoset.instPreorder (P : Type u) [Preorder P] : Preorder (StarPoset P) where
  le p q := starLE (P := P) p q
  le_refl p := starLE_refl (P := P) p
  le_trans p q s hpq hqs := starLE_trans (P := P) hpq hqs

/-- Halbeisen, Related Result 114. For every forcing notion `P`, the poset `P*` (with the order `≤*`) is
a forcing notion, and it is separative. The claim that `P*` is equivalent to `P` is deferred, see the
module docstring. -/
def RelatedResult.star_poset_separative : Prop :=
  ∀ (P : Type u) [Preorder P], IsForcingNotion P →
    IsForcingNotion (StarPoset P) ∧ IsSeparative (StarPoset P)

end Halbeisen

end RR114
