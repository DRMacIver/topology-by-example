/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.3: Baire category theorem for the Baire space

The item has two claims. The first says that a countable intersection of open dense subsets of the
Baire space `ω^ω` is dense. We state it for a family indexed by an arbitrary countable type, since the
book's "countably many" includes finitely many; the book's proof uses a sequence indexed by `ω`, which is
the case of `ℕ`. The second claim, stated in the book as a consequence, says that the complement of a
meagre subset of `ω^ω` is dense. Both use the Chapter 22 glossary: the book's open and meagre sets
(`IsBaireOpen`, `IsBaireMeagre`) and density at `ℕ → ℕ` (`IsDenseSet`, Chapter 10). No hypothesis is
added. An empty family has the whole space as its intersection, which is dense, so no degenerate case
needs a side condition. The Mathlib counterpart of the first claim is `dense_iInter_of_isOpen`, which is
stated for arbitrary topological spaces; the proof below transfers the book's notions to Mathlib's and
applies it. The second claim is proved from Mathlib's residual sets, which are dense in a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 22.3. For a countable family of open dense subsets of the Baire space, their
intersection is dense in the Baire space. -/
theorem isDenseSet_iInter_of_isBaireOpen_of_isDenseSet {ι : Type u} [Countable ι]
    (D : ι → Set (ℕ → ℕ)) (hopen : ∀ i, IsBaireOpen (D i)) (hdense : ∀ i, IsDenseSet (D i)) :
    IsDenseSet (⋂ i, D i) := by
  have hopen' : ∀ i, IsOpen (D i) := fun i => (isBaireOpen_iff_isOpen _).1 (hopen i)
  have hdense' : ∀ i, Dense (D i) := fun i => (isDenseSet_iff _).1 (hdense i)
  exact (isDenseSet_iff _).2 (dense_iInter_of_isOpen hopen' hdense')

/-- Halbeisen 22.3 (the consequence stated with the theorem). The complement of a meagre subset of the
Baire space is dense in the Baire space. -/
theorem isDenseSet_compl_of_isBaireMeagre {A : Set (ℕ → ℕ)} (hA : IsBaireMeagre A) :
    IsDenseSet Aᶜ := by
  have hm : IsMeagre A := (isMeagreSet_iff A).1 ((isBaireMeagre_iff_isMeagreSet A).1 hA)
  exact (isDenseSet_iff _).2 (dense_of_mem_residual hm)

end Halbeisen
