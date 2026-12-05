/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch02
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 2.S.compactness_propositional: Compactness Theorem for propositional logic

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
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
