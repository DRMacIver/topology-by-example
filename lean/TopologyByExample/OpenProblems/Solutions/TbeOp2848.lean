/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Solutions.TbeOp2848.Orbitals
import TopologyByExample.OpenProblems.Solutions.TbeOp2848.Shrinking
import TopologyByExample.OpenProblems.Solutions.TbeOp2848.SingleOrbital
import TopologyByExample.OpenProblems.Solutions.TbeOp2848.TransversalConjugacy

/-!
# TBE-OP-2848: increasing fixed-point-free homeomorphisms of subgroups of `ℝ` are shifts

Buzyakova and West (*Three questions on special homeomorphisms on subgroups of `ℝ` and `ℝ^∞`*,
arXiv:1703.01716, Question 1.1 and its re-formulation) ask whether every strictly monotonic
homeomorphism `f` of a subgroup `G ⊆ ℝ` is topologically conjugate to a shift of `G`. As in the
catalogue statement `BuzyakovaWestSubgroupRealsMonotonicHomeoConjugateShift`, `f` is taken strictly
increasing and fixed-point-free (the setting of Buzyakova's earlier theorem for `σ`-compact
subgroups that motivates the question). The answer is yes, for every subgroup.

The orbitals of `f` (convex hulls of orbits) are open and partition `G`. If there is one orbital,
the intervals between consecutive iterates of a point give translation coordinates
(`TopologyByExample.OpenProblems.Solutions.TbeOp2848.SingleOrbital`). Otherwise some orbit is
bounded with limit `L ∉ G`, so `G` is dense and proper; translating late images of a clopen block
under `f^n` into any open set shows that every nonempty clopen subset of `G` is homeomorphic to `G`
(`Shrinking`, `ClopenSums`, `Absorption`), and a homeomorphism between a clopen transversal of `f`
and one of a translation conjugates `f` to that translation (`TransversalConjugacy`). The second
case reduces to the class of zero-dimensional subgroups with homeomorphic nonempty open sets, for
which Buzyakova and West record that the result holds.

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

/-- Every increasing fixed-point-free homeomorphism of a real subgroup is conjugate to a shift. -/
theorem proved : QagtPartQ2.BuzyakovaWestSubgroupRealsMonotonicHomeoConjugateShift := by
  intro S hzero hadd hneg f hm hf
  let G : AddSubgroup ℝ :=
    { carrier := S, zero_mem' := hzero, add_mem' := fun hx hy => hadd _ hx _ hy,
      neg_mem' := fun hx => hneg _ hx }
  change ∃ (t : G ≃ₜ G) (a : G), ∀ x : G, (t (f x) : ℝ) = (t x : ℝ) + (a : ℝ)
  rcases orbital_alternative G f hm hf with hall | ⟨h, u, hmono, hfree, hu, hbd⟩
  · obtain ⟨t, a, ht⟩ := conjugate_of_single_orbital G f hm hf hall
    exact ⟨t, a, fun x => congrArg Subtype.val (ht x)⟩
  · obtain ⟨hd, a, B, hB, hb, hc⟩ := shrinking_data G h hmono hfree u hu hbd
    obtain ⟨F, hF, hbij⟩ := exists_clopen_transversal G f hm hf hd
    obtain ⟨t, ht⟩ := conjugate_of_transversals G f F hF hbij a B hB hb hc
    exact ⟨t, a, fun x => congrArg Subtype.val (ht x)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2848
