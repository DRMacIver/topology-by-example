/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen, Related Result 153: the pseudo-intersection number and the additivity of the meagre ideal

This file records the claims of the Related Result that compare the pseudo-intersection number `𝔭` with the
additivity `add(𝓜)` of the meagre ideal of the Baire space. The additivity is a local definition here: the
glossary has the covering number `cov(𝓜)` (Chapter 14's `covMeagre`) but not the additivity, and only this
Related Result uses it. The claims are stated without proof. Those are the inequality `𝔭 ≤ add(𝓜)`, the
remark that `add(𝓜) ≤ cov(𝓜)`, and the identity `add(𝓜) = min{cov(𝓜), 𝔟}` that the book cites for the
inequality. The consistency results that the book points to for further relations are not stated, and
Related Result 161 is not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 153 (local notion). The additivity `add(𝓜)` of the meagre ideal of the Baire
space `ℕ → ℕ`: the least cardinality of a family of meagre sets whose union is not meagre. The glossary does
not define it; only this Related Result uses it. -/
noncomputable def meagreAdditivity : Cardinal.{0} :=
  sInf {κ | ∃ 𝓜 : Set (Set (ℕ → ℕ)), (∀ A ∈ 𝓜, IsMeagreSet A) ∧ ¬ IsMeagreSet (⋃₀ 𝓜) ∧ #𝓜 = κ}

/-- Halbeisen, Related Result 153. The pseudo-intersection number `𝔭` is at most the additivity of the meagre
ideal. The book attributes this to Piotrowski and Szymański; it is stated here as a claim, without proof. -/
def RelatedResult.pseudoIntersectionNumber_le_meagreAdditivity : Prop :=
  pseudoIntersectionNumber ≤ meagreAdditivity

/-- Halbeisen, Related Result 153. The additivity of the meagre ideal is at most its covering number. The book
calls this obvious; it is stated as a claim, without proof. -/
def RelatedResult.meagreAdditivity_le_covMeagre : Prop :=
  meagreAdditivity ≤ covMeagre

/-- Halbeisen, Related Result 153 (cited from Miller and Truss, and from Bartoszyński and Judah). The additivity
of the meagre ideal is the minimum of its covering number and the bounding number `𝔟`. The book cites this
identity and does not prove it. -/
def RelatedResult.meagreAdditivity_eq_min_covMeagre_boundingNumber : Prop :=
  meagreAdditivity = min covMeagre boundingNumber

end Halbeisen
