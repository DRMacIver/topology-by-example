/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.ModelTheory.Fraisse
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen glossary, Chapter 8: finite models of the theory T and their Fraïssé limit

This file gives the vocabulary of the part of Chapter 8 that builds a countable model by a
Fraïssé construction. The signature has one binary symbol `<` and one `(n+1)`-ary symbol `R_n` for
each `n`. The theory `T` says that `<` is a linear ordering and that each `R_n` relates only
tuples of pairwise distinct elements. The finite models of `T` living on a finite set of natural
numbers form `K̄`, and `K` is a set of representatives of `K̄` modulo isomorphism.

Conventions fixed for this chapter:

* `ω` is `ℕ`. A finite subset of `ω` is a `Finset ℕ`, so `fin(ω)` is `Finset ℕ`.
* The signature is `signature : FirstOrder.Language`, a relational language with no function
  symbols. Its relation symbols are indexed by arity: `ltSym : signature.Relations 2` is `<`, and
  `rSym n : signature.Relations (n + 1)` is `R_n`.
* Structures are Mathlib's `signature.Structure M`, and "`M ⊨ T`" is Mathlib's `Theory.Model`.
  The clauses of `T` are Mathlib sentences, so `theoryT` is a `signature.Theory`.
* A finite model is a `FiniteModel`: a finite subset `dom` of `ω` with a structure on it. It is
  identified with its domain, so `↑N` is the subtype `↥N.dom`.
* `K̄` is `Kbar`. Two finite models are equivalent (`≃`) when they are isomorphic, which is
  Mathlib's `Nonempty (N ≃[signature] N')`. `IsKRepresentatives K` says that `K` is a set of
  representatives of `K̄` modulo `≃`.
* "Fraïssé limit" is Mathlib's `FirstOrder.Language.IsFraisseLimit`: a countable, ultrahomogeneous
  structure whose age is the given class. The class is `finiteModelClass`, the finite models of `T`
  as bundled structures. By the identification of finite models with their domains this class is
  `K̄` up to isomorphism.
* Mathlib's `Countable` includes the finite case. The book's `|M| = ω` is a property of the model
  built in Lemma 8.30, not part of the notion, and it follows from the age condition.
* Clause (α) of `T` is a strict linear ordering: irreflexive, transitive and total. This follows
  the Basic glossary's `IsLinearOrderingOn`, which adds the transitivity the book's definition of a
  linear ordering plainly intends; exclusivity of the three cases follows from the other clauses.
* A submodel of a structure `M` is Mathlib's `signature.Substructure M`; since the signature has
  no function symbols, every subset of `M` carries one. A submodel isomorphic to `N` is a
  substructure `S` with `Nonempty (S ≃[signature] N)`, and "infinitely many such submodels" is the
  infiniteness of the set of these substructures. An automorphism of `M` is `M ≃[signature] M`,
  and it is non-trivial when it differs from `FirstOrder.Language.Equiv.refl`. Finite submodels of
  `M` are substructures, not `FiniteModel`s: only the members of `K̄` have domains in `ω`.
* Every object is a `Type` (universe 0), as the objects on `ω` are throughout the book.
* The Fraïssé-limit notion is Mathlib's standard one, and the book uses it without restating it.

`finiteModelClass` drops the requirement that the domain of a model lie in `ω`; the bridge
`finiteModelClass_iso_kbar` restores `K̄` up to isomorphism.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

namespace Ch8

open FirstOrder FirstOrder.Language FirstOrder.Language.Structure
open scoped FirstOrder

/-- Halbeisen 8.D.signature_t. The relation symbols of the signature, indexed by arity: the binary
symbol `<` and, for each natural number `n`, the `(n+1)`-ary symbol `R_n`. new: Mathlib has no
counterpart for this particular signature. -/
inductive Rel : ℕ → Type
  /-- The binary symbol `<`. -/
  | lt : Rel 2
  /-- The symbol `R_n`, of arity `n + 1`. -/
  | R (n : ℕ) : Rel (n + 1)

/-- Halbeisen 8.D.signature_t. The signature `𝓛 = {<} ∪ {R_n : n ∈ ω}`: a relational language with
no function symbols. new. -/
def signature : Language := ⟨fun _ => Empty, Rel⟩

/-- Halbeisen 8.D.signature_t. The signature has no function symbols. new. -/
instance : signature.IsRelational := fun _ => (inferInstance : IsEmpty Empty)

/-- Halbeisen 8.D.signature_t. The symbol `<` of `𝓛`, as a relation symbol of arity two. new. -/
def ltSym : signature.Relations 2 := Rel.lt

/-- Halbeisen 8.D.signature_t. The symbol `R_n` of `𝓛`, which has arity `n + 1`. new. -/
def rSym (n : ℕ) : signature.Relations (n + 1) := Rel.R n

/-- Halbeisen 8.D.signature_t. The formula `t₁ < t₂` in the variables `α ⊕ Fin n`. new. -/
def ltF {α : Type} {n : ℕ} (t₁ t₂ : signature.Term (α ⊕ Fin n)) : signature.BoundedFormula α n :=
  ltSym.boundedFormula₂ t₁ t₂

/-- Halbeisen 8.D.signature_t, clause (α) of `T`, irreflexivity of `<`: `∀x ¬(x < x)`. new. -/
def irreflSentence : signature.Sentence :=
  ∀' ∼ (ltF (&0) (&0))

/-- Halbeisen 8.D.signature_t, clause (α) of `T`, transitivity of `<`. new. -/
def transSentence : signature.Sentence :=
  ∀' ∀' ∀' (ltF (&0) (&1) ⟹ ltF (&1) (&2) ⟹ ltF (&0) (&2))

/-- Halbeisen 8.D.signature_t, clause (α) of `T`, totality of `<`: any two elements are related or
equal. Together with irreflexivity and transitivity this says that `<` is a linear ordering. new. -/
def totalSentence : signature.Sentence :=
  ∀' ∀' (ltF (&0) (&1) ⊔ Term.bdEqual (&0) (&1) ⊔ ltF (&1) (&0))

/-- Halbeisen 8.D.signature_t, clause (β) of `T` for a fixed `n`: for all `z_0, …, z_n`, if
`R_n(z_0, …, z_n)` holds then the `z_l` are pairwise distinct. new. -/
noncomputable def distinctSentence (n : ℕ) : signature.Sentence :=
  Formula.iAlls (Fin (n + 1))
    ((rSym n).formula (fun i => Term.var (Sum.inr i)) ⟹
      Formula.iInf (fun p : {p : Fin (n + 1) × Fin (n + 1) // p.1 ≠ p.2} =>
        ∼ (Term.equal (Term.var (Sum.inr p.1.1)) (Term.var (Sum.inr p.1.2)))))

/-- Halbeisen 8.D.signature_t. The `𝓛`-theory `T`: clauses (α) and, for every `n ∈ ω`, clause (β).
new. -/
noncomputable def theoryT : signature.Theory :=
  {irreflSentence, transSentence, totalSentence} ∪ Set.range distinctSentence

/-- Halbeisen 8.D.identify_finite_model, 8.D.kbar. A finite model of `𝓛` with domain a finite subset
of `ω`: the domain `dom : Finset ℕ` and an `𝓛`-structure on it. new. -/
structure FiniteModel where
  /-- The domain, a finite subset of `ω`. -/
  dom : Finset ℕ
  /-- The `𝓛`-structure on the domain. -/
  str : signature.Structure dom

/-- Halbeisen 8.D.identify_finite_model. A finite model is identified with its domain: the carrier
of `N` is the subtype `↥N.dom`. new. -/
instance : CoeSort FiniteModel Type := ⟨fun N => ↥N.dom⟩

/-- Halbeisen 8.D.identify_finite_model. The `𝓛`-structure of a finite model. new. -/
instance (N : FiniteModel) : signature.Structure N := N.str

/-- Halbeisen 8.D.kbar. The collection `K̄` of every model of `T` whose underlying set is a finite
member of `fin(ω)`. new: Mathlib has no counterpart. -/
def Kbar : Set FiniteModel := {N | N ⊨ theoryT}

/-- Halbeisen 8.D.kbar. Membership in `K̄` is the statement that `N` is a model of `T`. new. -/
theorem mem_Kbar_iff (N : FiniteModel) : N ∈ Kbar ↔ N ⊨ theoryT := Iff.rfl

/-- Halbeisen 8.D.equivalence_k. `K` is a set of representatives of `K̄` modulo `≃`: it is contained
in `K̄`, and every model in `K̄` is isomorphic to exactly one member of `K`. The isomorphism is
Mathlib's `Nonempty (N' ≃[signature] N)`. new: the book's quotient is over finite models, which
Mathlib has no counterpart for; the relation itself is Mathlib's. -/
def IsKRepresentatives (K : Set FiniteModel) : Prop :=
  K ⊆ Kbar ∧ ∀ N ∈ Kbar, ∃! N', N' ∈ K ∧ Nonempty (N' ≃[signature] N)

/-- Halbeisen 8.D.fraisse_limit. The class of finite models of `T`, as bundled `𝓛`-structures. It is
the book's `K̄` up to isomorphism: every finite model of `T` is isomorphic to a member of `K̄`, and
every member of `K̄` is a finite model of `T` (see `finiteModelClass_iso_kbar`). new. -/
def finiteModelClass : Set (CategoryTheory.Bundled.{0} signature.Structure) :=
  {B | Finite B ∧ B ⊨ theoryT}

/-- Halbeisen 8.D.fraisse_limit. Membership in the class of finite models of `T`. new. -/
theorem mem_finiteModelClass_iff (B : CategoryTheory.Bundled.{0} signature.Structure) :
    B ∈ finiteModelClass ↔ Finite B ∧ B ⊨ theoryT := Iff.rfl

/-- Halbeisen 8.D.signature_t, clause (α) of `T`, irreflexivity: the sentence says that no element is
below itself. Realised, it says `∀ x, ¬ x < x`. variant: a bridge to the relation `RelMap`. -/
theorem realize_irreflSentence (M : Type) [signature.Structure M] :
    M ⊨ irreflSentence ↔ ∀ x : M, ¬ RelMap ltSym ![x, x] := by
  simp [irreflSentence, Sentence.Realize, Formula.Realize, ltF, Fin.snoc]

/-- Halbeisen 8.D.signature_t, clause (α) of `T`, transitivity of `<`. variant: a bridge to the
relation `RelMap`. -/
theorem realize_transSentence (M : Type) [signature.Structure M] :
    M ⊨ transSentence ↔
      ∀ x y z : M, RelMap ltSym ![x, y] → RelMap ltSym ![y, z] → RelMap ltSym ![x, z] := by
  simp [transSentence, Sentence.Realize, Formula.Realize, ltF, Fin.snoc]

/-- Halbeisen 8.D.signature_t, clause (α) of `T`, totality of `<`. variant: a bridge to the relation
`RelMap`. -/
theorem realize_totalSentence (M : Type) [signature.Structure M] :
    M ⊨ totalSentence ↔ ∀ x y : M, RelMap ltSym ![x, y] ∨ x = y ∨ RelMap ltSym ![y, x] := by
  simp [totalSentence, Sentence.Realize, Formula.Realize, ltF, Fin.snoc, or_assoc]

/-- Halbeisen 8.D.signature_t, clause (β) of `T` for a fixed `n`. variant: a bridge to the relation
`RelMap` of `R_n`. -/
theorem realize_distinctSentence (M : Type) [signature.Structure M] (n : ℕ) :
    M ⊨ distinctSentence n ↔
      ∀ z : Fin (n + 1) → M, RelMap (rSym n) z →
        ∀ l m : Fin (n + 1), l ≠ m → z l ≠ z m := by
  simp only [distinctSentence, Sentence.Realize, Formula.realize_iAlls, Formula.realize_imp,
    Formula.realize_iInf, Formula.realize_not, Formula.realize_equal,
    Term.realize_var, Sum.elim_inr, Subtype.forall, Prod.forall, ne_eq, rSym]
  constructor
  · intro h z hz l m hlm
    exact h z hz l m hlm
  · intro h x hx l m hlm
    exact h x hx l m hlm

/-- Halbeisen 8.D.signature_t. A structure is a model of `T` exactly when the symbol `<` is a linear
ordering and each `R_n` relates only tuples of pairwise distinct elements. Bridge from the sentences
of `T` to these clauses. variant: the book states `T` by its clauses; this unfolds the sentences. -/
theorem model_theoryT_iff (M : Type) [signature.Structure M] :
    M ⊨ theoryT ↔
      (∀ x : M, ¬ RelMap ltSym ![x, x]) ∧
      (∀ x y z : M, RelMap ltSym ![x, y] → RelMap ltSym ![y, z] → RelMap ltSym ![x, z]) ∧
      (∀ x y : M, RelMap ltSym ![x, y] ∨ x = y ∨ RelMap ltSym ![y, x]) ∧
      (∀ (n : ℕ) (z : Fin (n + 1) → M), RelMap (rSym n) z →
        ∀ l m : Fin (n + 1), l ≠ m → z l ≠ z m) := by
  rw [Theory.model_iff]
  constructor
  · intro h
    exact ⟨(realize_irreflSentence M).1 (h _ (Or.inl (Or.inl rfl))),
      (realize_transSentence M).1 (h _ (Or.inl (Or.inr (Or.inl rfl)))),
      (realize_totalSentence M).1 (h _ (Or.inl (Or.inr (Or.inr rfl)))),
      fun n => (realize_distinctSentence M n).1 (h _ (Or.inr ⟨n, rfl⟩))⟩
  · rintro ⟨h1, h2, h3, h4⟩ φ hφ
    simp only [theoryT, Set.mem_union, Set.mem_insert_iff, Set.mem_singleton_iff,
      Set.mem_range] at hφ
    rcases hφ with (rfl | rfl | rfl) | ⟨n, rfl⟩
    · exact (realize_irreflSentence M).2 h1
    · exact (realize_transSentence M).2 h2
    · exact (realize_totalSentence M).2 h3
    · exact (realize_distinctSentence M n).2 (h4 n)

/-- Halbeisen 8.D.kbar, 8.D.fraisse_limit. Every model in `K̄` is a finite model of `T` in the class
`finiteModelClass`. variant: the bridge from `K̄` into the class of finite models. -/
theorem kbar_mem_finiteModelClass {N : FiniteModel} (hN : N ∈ Kbar) :
    (CategoryTheory.Bundled.of (c := signature.Structure) N) ∈ finiteModelClass :=
  ⟨(inferInstance : Finite N.dom), hN⟩

/-- Halbeisen 8.D.fraisse_limit, 8.D.identify_finite_model. Every finite model of `T` is isomorphic
to a member of `K̄`, whose domain is an initial segment `{0, …, n-1}` of `ω`. So the class
`finiteModelClass` is `K̄` up to isomorphism, which is why the class drops the requirement that
the domain lie in `ω`. variant: the bridge from the class to `K̄`. -/
theorem finiteModelClass_iso_kbar {B : CategoryTheory.Bundled.{0} signature.Structure}
    (hB : B ∈ finiteModelClass) : ∃ N ∈ Kbar, Nonempty (B ≃[signature] N) := by
  obtain ⟨_, hmod⟩ := hB
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin B
  let e' : B ≃ ↥(Finset.range n) :=
    e.trans (Fin.equivSubtype.trans (Equiv.subtypeEquivRight fun x => Finset.mem_range.symm))
  let N : FiniteModel := ⟨Finset.range n, Equiv.inducedStructure (L := signature) e'⟩
  refine ⟨N, ?_, ⟨Equiv.inducedStructureEquiv (L := signature) e'⟩⟩
  let _ : signature.Structure ↥(Finset.range n) := Equiv.inducedStructure (L := signature) e'
  exact StrongHomClass.theory_model (Equiv.inducedStructureEquiv (L := signature) e')

/-- Halbeisen 8.D.fraisse_limit. A structure is a Fraïssé limit of the class `finiteModelClass` when
it is countable, ultrahomogeneous and has that class as its age. Bridge from Mathlib's structure to
its two clauses. mathlib: the notion is `FirstOrder.Language.IsFraisseLimit`. -/
theorem isFraisseLimit_iff (M : Type) [signature.Structure M] [Countable M] :
    IsFraisseLimit finiteModelClass M ↔
      signature.IsUltrahomogeneous M ∧ signature.age M = finiteModelClass :=
  ⟨fun h => ⟨h.ultrahomogeneous, h.age⟩, fun h => ⟨h.1, h.2⟩⟩

/-- Halbeisen 8.D.equivalence_k. The isomorphism relation on `K̄`, as a setoid on the subtype `↥Kbar`.
new: the setoid whose classes are the book's `K̄/≃`. -/
def kbarSetoid : Setoid Kbar :=
  ⟨fun a b => Nonempty (a.1 ≃[signature] b.1),
    ⟨fun a => ⟨FirstOrder.Language.Equiv.refl (L := signature) (M := a.1)⟩,
      fun ⟨e⟩ => ⟨e.symm⟩,
      fun ⟨e⟩ ⟨f⟩ => ⟨f.comp e⟩⟩⟩

/-- Halbeisen 8.D.equivalence_k. A set of representatives of `K̄/≃` exists: choose one member from
each isomorphism class. The book takes such a set `K` for granted; statements can take it as a
parameter with the predicate `IsKRepresentatives`. new. -/
theorem exists_isKRepresentatives : ∃ K : Set FiniteModel, IsKRepresentatives K := by
  refine ⟨{N | ∃ c : Quotient kbarSetoid, (Quotient.out c).1 = N}, ?_⟩
  unfold IsKRepresentatives
  refine ⟨?_, ?_⟩
  · rintro N ⟨c, rfl⟩
    exact (Quotient.out c).2
  · intro N hN
    refine ⟨(Quotient.out (Quotient.mk'' (⟨N, hN⟩ : Kbar))).1,
      ⟨⟨Quotient.mk'' ⟨N, hN⟩, rfl⟩, ?_⟩, ?_⟩
    · exact @Quotient.mk_out' _ kbarSetoid (⟨N, hN⟩ : Kbar)
    · rintro N' ⟨⟨c, hc⟩, hiso⟩
      have hcx : c = Quotient.mk'' (⟨N, hN⟩ : Kbar) := by
        rw [← Quotient.out_eq' c]
        apply Quotient.sound'
        show Nonempty ((Quotient.out c).1 ≃[signature] N)
        rw [hc]
        exact hiso
      rw [← hc, hcx]

end Ch8

end Halbeisen
