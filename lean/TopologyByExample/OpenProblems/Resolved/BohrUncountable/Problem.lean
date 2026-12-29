/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Marks
public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Cyclic

/-!
# No Bohr embedding at the first uncountable cardinal

A continuous injection would produce a marked sequence after translation
of the Boolean component. Restriction to the corresponding countable
sum of order-four groups gives the impossible retraction tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

open BohrRetract BohrEmbedding Multiplicative Opit2Ch38To55 Finsupp
open Cardinal hiding univ

theorem obstruction {I G : Type} [Uncountable I] [Countable G] {f : Four I → Two I}
    (hf : Matches f) (g : Four I → G) (hi : ∀ x y, f x = f y → g x = g y → x = y) :
    False := by
  obtain ⟨B, a, t, L, hb, hh⟩ := separate four_killed hf hi vector_injective
  obtain ⟨r, s, P, hm⟩ := mark four_killed hf hh
  let u : Four ℕ →+ Four I :=
    mapDomain.addMonoidHom (fun n ↦ (s (2 * n)).val) -
    mapDomain.addMonoidHom (fun n ↦ (s (2 * n + 1)).val)
  refine impossible hm (translate hf _) u (fun n ↦ ?_)
  simp [u, vector]

/-- TBE-OP-1965. The order-four sum on ℵ₁ has no such Bohr embedding. -/
theorem op1965 : ¬ DikranjanShakhmatovBohrEmbedVOmegaOneFour := by
  intro h
  let I := (ℵ₁ : Cardinal.{0}).out
  have hI : #I = ℵ₁ := mk_out _
  have : Uncountable I := aleph0_lt_mk_iff.mp (hI.symm ▸ aleph0_lt_aleph_one)
  obtain ⟨e, he⟩ := h I hI
    (Multiplicative (Four I)) (Multiplicative (Two I)) (Multiplicative (Four ℕ))
    (cyclic I 4) (cyclic I 2) (cyclic ℕ 4)
  let : TopologicalSpace (Multiplicative (Four I)) := bohr _
  let : TopologicalSpace (Multiplicative (Two I) × Multiplicative (Four ℕ)) := bohr _
  have hf := matches_of_projection two_killed he.continuous (MonoidHom.fst _ _)
  exact obstruction hf (fun x ↦ (e (ofAdd x)).2.toAdd)
    (fun _ _ h₁ h₂ ↦ ofAdd.injective (he.injective (Prod.ext h₁ h₂)))

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
