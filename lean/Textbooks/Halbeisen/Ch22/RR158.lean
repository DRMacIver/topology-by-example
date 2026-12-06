/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen, Related Result 158: partitions of the Baire space into ω₁ disjoint closed sets

The related result has two halves. Its first claim, which the book gives without argument, is that under the
Continuum Hypothesis the singletons of the Baire space form a partition of that space into ω₁ pairwise
disjoint closed sets. This file states that claim. The remaining claims concern independence from ZFC and
generic extensions (after Stern); they are statements about provability and models, and they are not stated here.
The notion of a partition into disjoint closed sets is local to this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 158 (local notion). A family `F` of subsets of the Baire space is a
partition of that space into disjoint closed sets when every member is nonempty and closed in the Baire space,
distinct members are disjoint, and the members together cover the whole space. -/
def IsClosedPartitionOfBaireSpace (F : Set (Set (ℕ → ℕ))) : Prop :=
  (∀ P ∈ F, P.Nonempty) ∧ (∀ P ∈ F, IsBaireClosed P) ∧ (∀ P ∈ F, ∀ Q ∈ F, P ≠ Q → Disjoint P Q) ∧
    ⋃₀ F = univ

-- LOCAL DEF
/-- Halbeisen, Related Result 158 (local notion). The family of all singletons of points of the Baire
space: one singleton `{x}` for each point `x`. -/
def baireSingletons : Set (Set (ℕ → ℕ)) :=
  Set.range fun x : ℕ → ℕ => ({x} : Set (ℕ → ℕ))

/-- Halbeisen, Related Result 158. Under the Continuum Hypothesis, the family of singletons of the Baire
space is a partition of that space into disjoint closed sets, and this family has ω₁ members. The
book's remaining claims of this related result (independence from ZFC, Stern's generic extensions) are
not stated here. -/
def RelatedResult.baire_singletons_partition_under_CH : Prop :=
  CH → IsClosedPartitionOfBaireSpace baireSingletons ∧ Cardinal.mk ↥baireSingletons = Cardinal.aleph 1

end Halbeisen
