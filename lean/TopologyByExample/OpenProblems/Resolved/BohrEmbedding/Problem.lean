/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Recover
public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Cyclic

/-!
# A prime-power Bohr embedding fails for a sufficiently large index set

Take the prime two and exponent two. The partition argument supplies
the index set. No continuous injection into the product in the question
can exist, even without imposing continuity of the inverse on the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrEmbedding

open Opit2Ch38To55 Multiplicative Finsupp BohrRetract

theorem obstruction {I : Type} [Infinite I] (h : Rich I (Four ℕ))
    {e : Multiplicative (Four I) → Multiplicative (Two I) × Multiplicative (Four ℕ)}
    (he : @Continuous _ _ (bohr _) (bohr _) e) : ¬ Injective e := by
  intro hi
  have hf := matches_of_projection two_killed he (MonoidHom.fst _ _)
  have hg := matches_of_projection four_killed he (MonoidHom.snd _ _)
  obtain ⟨a, b, t, L, hm⟩ := markers h four_killed hf hg
    (fun x h₁ h₂ ↦ ofAdd.injective (hi (Prod.ext h₁ h₂))) vector_injective
  let u : Four ℕ →+ Four I := mapDomain.addMonoidHom a - mapDomain.addMonoidHom b
  refine impossible hm hf u (fun n ↦ ?_)
  simp [u, vector]

/-- TBE-OP-2836. The two direct sums need not be weakly Bohr-homeomorphic. -/
theorem op2836 : ¬ DikranjanShakhmatovWeaklyBohrHomeoPrimePowerDirectSums := by
  intro h
  obtain ⟨I, hi, hr⟩ := rich (Four ℕ)
  obtain ⟨⟨e, he⟩, -⟩ := h I 2 2 hi Nat.prime_two (by decide)
    (Multiplicative (Four I)) (Multiplicative (Two I)) (Multiplicative (Four ℕ))
    (cyclic I 4) (cyclic I 2) (cyclic ℕ 4)
  let : TopologicalSpace (Multiplicative (Four I)) := bohr _
  let : TopologicalSpace (Multiplicative (Two I) × Multiplicative (Four ℕ)) := bohr _
  exact obstruction hr he.continuous he.injective

end TopologyByExample.OpenProblems.Resolved.BohrEmbedding
