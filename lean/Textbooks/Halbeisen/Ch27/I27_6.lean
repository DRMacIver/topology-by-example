/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27
import Halbeisen.Glossary.Ch26

/-!
# Halbeisen 27.6: Mathias forcing for a Ramsey ultrafilter and restricted Laver forcing are equivalent

The item asserts that, for a Ramsey ultrafilter `U`, the Mathias poset `M_U` and the restricted Laver
poset `L_U` are equivalent forcing notions. Equivalence is proved through a dense embedding `h` from
`M_U` to `L_U`, which the book defines by sending a Mathias condition `(s̃, x)` to the Laver condition with
stem the increasing enumeration of `s̃` and with the tree built from `x`. The book leaves that tree
implicit; `laverTreeOf` is the tree whose nodes are fixed by the book's clauses. The formalisation states
the existence of such a map, and that every map with these values is a dense embedding (the two clauses
of Chapter 15's `IsDenseEmbedding`). The claim that `L_U` and `M_U` are equivalent in the sense of
Chapter 15 is not formalized: that notion is defined through generic models and is a deferred meta-level
notion (class `DEFERRED_META`), reached from the dense embedding via the book's Fact 15.3.

Conventions: the Mathias poset is `MathiasPoset` of the family of sets in `U`, the restricted Laver poset
is `LaverRestricted` of `U` viewed as a filter. The hypothesis that `U` is a free filter is the restoration
that Chapter 27 requires for `L_F`; it follows from `IsRamseyUltrafilter U`. The forcing-notion hypotheses
of Chapter 15 are added to the dense-embedding statement, as the book speaks of forcing notions there. The
book's `max(∅)` is not fixed; for the empty stem the tree clause is read as vacuous, as in Chapter 26.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The family of sets in the ultrafilter `U`, the family `E` over which the Mathias poset `M_U` is built. -/
def ultrafilterFamily (U : Ultrafilter ℕ) : Set (Set ℕ) :=
  {x | x ∈ U}

-- LOCAL DEF
/-- The tree `T(x)` of the book's map for a stem `s` (a strictly increasing list) and a set `x`. Its nodes are
the strictly increasing lists that are initial segments of `s`, together with the lists extending `s` whose
entries after `s` all lie in `x`. For a node `t` extending `s`, the next set is `x` above `max t`, which is the
book's `x \ (max t + 1)`. -/
def laverTreeOf (s : List ℕ) (x : Set ℕ) : Set (List ℕ) :=
  {t | t ∈ seqLT ∧ (InitSeg t s ∨ (InitSeg s t ∧ ∀ n ∈ t.drop s.length, n ∈ x))}

/-- Halbeisen 27.6. For a Ramsey ultrafilter `U`, there is a map from the Mathias poset `M_U` to the
restricted Laver poset `L_U` sending each Mathias condition `(s̃, x)` to a Laver condition with stem the
increasing enumeration of `s̃` and with tree `T(x)`. -/
theorem exists_mathias_to_laver_map (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    (hF : IsFreeFilter (U : Filter ℕ)) :
    ∃ h : MathiasPoset (ultrafilterFamily U) → LaverRestricted (U : Filter ℕ),
      ∀ p : MathiasPoset (ultrafilterFamily U),
        (h p).1.stem = p.1.1.sort (· ≤ ·) ∧ (h p).1.tree = laverTreeOf (p.1.1.sort (· ≤ ·)) p.1.2 := by
  sorry

/-- Halbeisen 27.6. For a Ramsey ultrafilter `U`, every map from `M_U` to `L_U` with the book's values
(stem the increasing enumeration of `s̃`, tree `T(x)`) is a dense embedding, provided both posets are forcing
notions. -/
theorem laverRestricted_dense_embedding_of_mathias (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    (hF : IsFreeFilter (U : Filter ℕ))
    (hP : IsForcingNotion (MathiasPoset (ultrafilterFamily U)))
    (hQ : IsForcingNotion (LaverRestricted (U : Filter ℕ)))
    (h : MathiasPoset (ultrafilterFamily U) → LaverRestricted (U : Filter ℕ))
    (hh : ∀ p : MathiasPoset (ultrafilterFamily U),
      (h p).1.stem = p.1.1.sort (· ≤ ·) ∧ (h p).1.tree = laverTreeOf (p.1.1.sort (· ≤ ·)) p.1.2) :
    IsDenseEmbedding h := by
  sorry

end Halbeisen
