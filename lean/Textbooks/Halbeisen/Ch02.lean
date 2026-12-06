/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch02

/-!
# `Halbeisen.Ch02`

This module consolidates 6 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch02.S_substitution_vacuous`: Halbeisen 2.S.substitution_vacuous: substitution for a variable that does not occur free
* `Halbeisen.Ch02.S_s7_model_of_gt`: Halbeisen 2.S.s7_model_of_gt: the permutations of seven items as a model of GT
* `Halbeisen.Ch02.S_gt_implication_example`: Halbeisen 2.S.gt_implication_example: a left-inverse equation implies the right-inverse equation
* `Halbeisen.Ch02.S_neutral_element_exercise`: Halbeisen 2.S.neutral_element_exercise: neutral elements of a group
* `Halbeisen.Ch02.S_commutativity_independent_of_gt`: Halbeisen 2.S.commutativity_independent_of_gt: commutativity is not decided by the group axioms
* `Halbeisen.Ch02.S_compactness_propositional`: Halbeisen 2.S.compactness_propositional: Compactness Theorem for propositional logic

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_substitution_vacuous

/-!
## Halbeisen 2.S.substitution_vacuous: substitution for a variable that does not occur free

Halbeisen 2.S.substitution_vacuous (an example in the chapter on syntax). Two claims about the
substitution `φ(ν/τ)`, for a formula `φ`, a variable `ν` and a term `τ`, under the hypothesis that
`ν` does not occur free in `φ`: the substitution is admissible, and it returns `φ` itself (the
book's identity `φ ≡ φ(x/τ)`). Both claims are stated for the glossary notions
`Halbeisen.Formula.subst` and `Halbeisen.Formula.IsAdmissibleSubst`, over an arbitrary type of
variables with decidable equality. The proofs are the glossary's lemmas for vacuous substitution,
which go by induction on the formula.

No claim of the item is deferred, and no hypothesis is added beyond the book's own.
-/

universe u v w

namespace Halbeisen

/-- Halbeisen 2.S.substitution_vacuous. If `ν` does not occur free in `φ`, then the substitution of
any term `τ` for `ν` in `φ` is admissible. -/
theorem substitution_vacuous_isAdmissible {L : FirstOrder.Language.{u, v}} {V : Type w}
    [DecidableEq V] (φ : Formula L V) (ν : V) (τ : L.Term V) (h : ν ∉ Formula.free φ) :
    Formula.IsAdmissibleSubst φ ν τ :=
  Formula.isAdmissibleSubst_of_notMem_free ν τ φ h

/-- Halbeisen 2.S.substitution_vacuous. If `ν` does not occur free in `φ`, then the substitution of
any term `τ` for `ν` in `φ` returns `φ` itself. -/
theorem substitution_vacuous_eq {L : FirstOrder.Language.{u, v}} {V : Type w}
    [DecidableEq V] (φ : Formula L V) (ν : V) (τ : L.Term V) (h : ν ∉ Formula.free φ) :
    Formula.subst φ ν τ = φ :=
  Formula.subst_eq_self_of_notMem_free ν τ φ h

end Halbeisen

end S_substitution_vacuous

section S_s7_model_of_gt

/-!
## Halbeisen 2.S.s7_model_of_gt: the permutations of seven items as a model of GT

Halbeisen 2.S.s7_model_of_gt. The group of permutations of a seven-element set, with the product
read as composition and the identity permutation as the neutral element, is a model of the group
theory GT. The formalisation states this for the three sentences of GT through the glossary notion
`Halbeisen.IsGTModel`, which reads the sentences of `Halbeisen.gtTheory` in a structure; the general
satisfaction relation of the book is not defined in the glossary, so it is not formalised here. The
product is `*` on `Equiv.Perm (Fin 7)`, which is composition (`Equiv.Perm.mul_def`); the other
order of composition gives the opposite structure, which is also a group and hence also a model.

The book also counts the permutations of seven bells, of which a peal of Stedman Triples runs through
all 5040; this counting claim is stated as `Halbeisen.perm_seven_card`. The remarks on bells, peals
and the physical reality of models are motivation and are not formalised.
-/

namespace Halbeisen

/-- Halbeisen 2.S.s7_model_of_gt. The permutations of seven items, with composition as the binary
operation and the identity permutation as the neutral element, satisfy the sentences of GT. -/
theorem perm_seven_isGTModel : IsGTModel (fun x y : Equiv.Perm (Fin 7) => x * y) 1 :=
  isGTModel_of_group (Equiv.Perm (Fin 7))

/-- Halbeisen 2.S.s7_model_of_gt (the count of the permutations of seven items). There are 5040
permutations of a seven-element set. -/
theorem perm_seven_card : Fintype.card (Equiv.Perm (Fin 7)) = 5040 := by
  rw [Fintype.card_perm, Fintype.card_fin]
  rfl

end Halbeisen

end S_s7_model_of_gt

section S_gt_implication_example

/-!
## Halbeisen 2.S.gt_implication_example: a left-inverse equation implies the right-inverse equation

This item is an example worked out in the text. It shows that, in the group-theory language, the
implication from `y ∘ x = e` to `x ∘ y = e` is a consequence of the three sentences GT₀, GT₁ and GT₂.
The book's proof works in an arbitrary model of GT, so the formalization states the claim in that
form: for every structure `(α, op, e)` satisfying the glossary predicate `Halbeisen.IsGTModel op e`,
and for all elements `x` and `y`, the equation `op y x = e` implies `op x y = e`. The glossary
predicate reads the three sentences in the structure, and the proof uses only those three clauses.

Deferred (not formalized): the formal provability statement `GT ⊢ (y ∘ x = e) → (x ∘ y = e)` (class
DEFERRED_META). The book reduces it to the model-theoretic statement above through its Completeness
Theorem, Theorem 2.3, which is not formalized here.
-/

namespace Halbeisen

universe u

/-- Halbeisen 2.S.gt_implication_example. In every model of GT, if `y ∘ x = e` then `x ∘ y = e`,
for all elements `x` and `y`. -/
theorem gt_right_inverse_of_left_inverse_eq {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) : ∀ x y : α, op y x = e → op x y = e := by
  obtain ⟨hassoc, hneut, hinv⟩ := h
  intro x y hxy
  -- take a left-inverse `ȳ` of `y`, then rewrite `x ∘ y` as `ȳ ∘ (y ∘ x) ∘ y`
  obtain ⟨z, hz⟩ := hinv y
  calc op x y = op (op z y) (op x y) := by rw [hz, hneut]
    _ = op z (op y (op x y)) := (hassoc z y (op x y)).symm
    _ = op z (op (op y x) y) := by rw [hassoc y x y]
    _ = op z (op e y) := by rw [hxy]
    _ = op z y := by rw [hneut y]
    _ = e := hz

end Halbeisen

end S_gt_implication_example

section S_neutral_element_exercise

/-!
## Halbeisen 2.S.neutral_element_exercise: neutral elements of a group

The item states two facts about groups, which the book leaves as an exercise: a left-neutral
element of a group is also right-neutral, so it is a neutral element in the two-sided sense, and a
group has exactly one neutral element. The group is rendered as a structure satisfying the three
sentences of GT (`Halbeisen.IsGTModel`), and "neutral" is the glossary's two-sided `IsNeutral`.

Not formalized: the remark that the corresponding formal proof exists in the deduction system
(class DEFERRED_META, a claim about formal provability).
-/

universe u

namespace Halbeisen

/-- The unit `e` of a model of GT is right-neutral. Given `x`, pick `y` with `y · x = e` and `z`
with `z · y = e`; then `(x · e)` is cancelled from both sides by the two inverses, giving
`x · e = x`. -/
private theorem isRightNeutral_unit {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) : IsRightNeutral op e := by
  intro x
  obtain ⟨y, hy⟩ := h.2.2 x
  obtain ⟨z, hz⟩ := h.2.2 y
  have h1 : op y (op x e) = op y x := by
    rw [h.1 y x e, hy]
    exact h.2.1 e
  calc op x e = op e (op x e) := (h.2.1 _).symm
    _ = op (op z y) (op x e) := by rw [hz]
    _ = op z (op y (op x e)) := (h.1 z y (op x e)).symm
    _ = op z (op y x) := by rw [h1]
    _ = op (op z y) x := h.1 z y x
    _ = op e x := by rw [hz]
    _ = x := h.2.1 x

/-- A left-neutral element of a model of GT is the unit `e`. Since `a · a = a`, an inverse `y` of
`a` satisfies `e = y · a = y · (a · a) = (y · a) · a = e · a = a`. -/
private theorem eq_unit_of_isLeftNeutral {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) (a : α) (ha : IsLeftNeutral op a) : a = e := by
  obtain ⟨y, hy⟩ := h.2.2 a
  calc a = op e a := (h.2.1 a).symm
    _ = op (op y a) a := by rw [hy]
    _ = op y (op a a) := (h.1 y a a).symm
    _ = op y a := by rw [ha a]
    _ = e := hy

/-- Halbeisen 2.S.neutral_element_exercise (left-neutral implies neutral). In a group, given as a
model of GT with operation `op` and unit `e`, every element that is left-neutral is also
right-neutral, and hence is a neutral element. -/
theorem isRightNeutral_of_isLeftNeutral {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) (a : α) (ha : IsLeftNeutral op a) : IsRightNeutral op a := by
  rw [eq_unit_of_isLeftNeutral op e h a ha]
  exact isRightNeutral_unit op e h

/-- Halbeisen 2.S.neutral_element_exercise (uniqueness of the neutral element). In a group, given
as a model of GT with operation `op` and unit `e`, there is exactly one neutral element. -/
theorem exists_unique_isNeutral {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) : ∃! a, IsNeutral op a := by
  refine ⟨e, ⟨h.2.1, isRightNeutral_unit op e h⟩, ?_⟩
  rintro b ⟨hbl, -⟩
  exact eq_unit_of_isLeftNeutral op e h b hbl

end Halbeisen

end S_neutral_element_exercise

section S_commutativity_independent_of_gt

/-!
## Halbeisen 2.S.commutativity_independent_of_gt: commutativity is not decided by the group axioms

The book offers the commutativity sentence `∀x ∀y (x ∘ y = y ∘ x)` (the glossary object `gtCommutative`)
as a typical sentence independent of the group theory axioms GT, and remarks that there are both abelian
and non-abelian groups. The Lean statements take a model of GT to be a structure in the sense of the
glossary (`IsGTModel`, which reads GT₀–GT₂ directly in the operation and the constant), and the
commutativity sentence to hold in such a structure exactly when the operation is commutative. The
existence of abelian and of non-abelian models is formalized as two theorems, each with the existential
over types in universe `0`.

Not formalized (deferred): the claim that the commutativity sentence is independent of GT, meaning that
GT proves neither it nor its negation. This is a provability claim about the formal system, a deferred
meta claim, and it is not stated here.
-/

namespace Halbeisen

/-- Halbeisen 2.S.commutativity_independent_of_gt. There is a model of GT in which the operation is
commutative, that is, a structure satisfying the three group axioms and the commutativity sentence. -/
theorem exists_abelian_gtModel :
    ∃ (α : Type) (op : α → α → α) (e : α), IsGTModel op e ∧ ∀ x y, op x y = op y x := by
  -- The integers under addition, written multiplicatively, form a group that is commutative.
  exact ⟨Multiplicative ℤ, fun x y => x * y, 1, isGTModel_of_group (Multiplicative ℤ),
    fun x y => mul_comm x y⟩

/-- Halbeisen 2.S.commutativity_independent_of_gt. There is a model of GT in which the operation is
not commutative, so the commutativity sentence fails in that model. -/
theorem exists_nonabelian_gtModel :
    ∃ (α : Type) (op : α → α → α) (e : α), IsGTModel op e ∧ ¬ ∀ x y, op x y = op y x := by
  -- The permutations of a three-element set form a group, and the transpositions (0 1) and (1 2)
  -- do not commute.
  refine ⟨Equiv.Perm (Fin 3), fun x y => x * y, 1, isGTModel_of_group (Equiv.Perm (Fin 3)),
    fun h => ?_⟩
  have h2 := h (Equiv.swap 0 1) (Equiv.swap 1 2)
  revert h2
  decide

end Halbeisen

end S_commutativity_independent_of_gt

section S_compactness_propositional

/-!
## Halbeisen 2.S.compactness_propositional: Compactness Theorem for propositional logic

The item states the compactness theorem for propositional logic: a set of propositional formulae is
satisfiable exactly when each of its finite subsets is satisfiable. The formulae and the notion of
satisfiability are the Chapter 6 glossary's `PropFormula` and `Satisfiable`, which the Chapter 2
glossary defers to. The propositional variables form an arbitrary type `Λ` in universe `u`, and a
realisation is a map from the variables to `Bool`.

The proof is topological. A realisation is a point of the product space `Λ → Bool`, which is compact
because `Bool` is finite and discrete. For each formula, the set of realisations satisfying it is
clopen, by induction on the formula. Satisfiability of `S` says that the intersection of these sets
is non-empty, and the finite intersection property of compact spaces turns the failure of this into
the failure of some finite subfamily, which is a finite subset of `S` that is not satisfiable.
-/

namespace Halbeisen

universe u

/-- The set of realisations satisfying a formula is clopen in the product topology on
`Λ → Bool`. Proved by induction on the formula: variables give preimages of a point of the discrete
space `Bool`, and negation, conjunction and disjunction preserve clopen sets. -/
private theorem isClopen_setOf_satisfies {Λ : Type u} (φ : PropFormula Λ) :
    IsClopen {f : Λ → Bool | PropFormula.Satisfies f φ} := by
  induction φ with
  | var l =>
    have h : {f : Λ → Bool | PropFormula.Satisfies f (PropFormula.var l)} =
        (fun f : Λ → Bool => f l) ⁻¹' {true} := by
      ext f
      simp [PropFormula.Satisfies, PropFormula.realise]
    rw [h]
    exact (isClopen_discrete ({true} : Set Bool)).preimage (continuous_apply l)
  | neg φ ih =>
    have h : {f : Λ → Bool | PropFormula.Satisfies f (PropFormula.neg φ)} =
        {f : Λ → Bool | PropFormula.Satisfies f φ}ᶜ := by
      ext f
      simp [PropFormula.Satisfies, PropFormula.realise]
    rw [h]
    exact ih.compl
  | conj φ ψ ihφ ihψ =>
    have h : {f : Λ → Bool | PropFormula.Satisfies f (PropFormula.conj φ ψ)} =
        {f : Λ → Bool | PropFormula.Satisfies f φ} ∩ {f : Λ → Bool | PropFormula.Satisfies f ψ} := by
      ext f
      simp [PropFormula.Satisfies, PropFormula.realise]
    rw [h]
    exact ihφ.inter ihψ
  | disj φ ψ ihφ ihψ =>
    have h : {f : Λ → Bool | PropFormula.Satisfies f (PropFormula.disj φ ψ)} =
        {f : Λ → Bool | PropFormula.Satisfies f φ} ∪ {f : Λ → Bool | PropFormula.Satisfies f ψ} := by
      ext f
      simp [PropFormula.Satisfies, PropFormula.realise]
    rw [h]
    exact ihφ.union ihψ

/-- Halbeisen 2.S.compactness_propositional. Satisfiability of a set of propositional formulae is
equivalent to satisfiability of each of its finite subsets. -/
theorem propositional_compactness {Λ : Type u} (S : Set (PropFormula Λ)) :
    Satisfiable S ↔ ∀ T ⊆ S, T.Finite → Satisfiable T := by
  constructor
  · rintro ⟨f, hf⟩ T hT _
    exact ⟨f, fun φ hφ => hf φ (hT hφ)⟩
  · intro h
    by_contra hns
    -- The cover by the satisfying sets of members of `S` has no common point, so by compactness
    -- of `Λ → Bool` some finite subfamily already has none.
    have hdisj : Disjoint (Set.univ : Set (Λ → Bool))
        (⋂ φ : S, {f : Λ → Bool | PropFormula.Satisfies f φ.1}) := by
      refine Set.disjoint_left.mpr fun f _ hf => hns ⟨f, fun φ hφ => ?_⟩
      exact Set.mem_iInter.mp hf ⟨φ, hφ⟩
    obtain ⟨u, hu⟩ := isCompact_univ.elim_finite_subfamily_closed
      (fun φ : S => {f : Λ → Bool | PropFormula.Satisfies f φ.1})
      (fun φ => (isClopen_setOf_satisfies φ.1).isClosed) hdisj
    -- The finitely many formulae indexed by `u` form a finite subset of `S`, which is satisfiable.
    have hsub : ((fun φ : S => φ.1) '' (u : Set S)) ⊆ S := by
      rintro _ ⟨φ, _, rfl⟩
      exact φ.2
    obtain ⟨f, hf⟩ := h _ hsub (u.finite_toSet.image _)
    have hmem : f ∈ ⋂ φ ∈ u, {f : Λ → Bool | PropFormula.Satisfies f φ.1} :=
      Set.mem_iInter₂.mpr fun φ hφ => hf φ.1 ⟨φ, hφ, rfl⟩
    exact Set.disjoint_left.mp hu (Set.mem_univ f) hmem

end Halbeisen

end S_compactness_propositional
