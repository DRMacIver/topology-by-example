/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Extend

/-!
# Simultaneous extension on all prime torsion

Add the primary extensions, which vanish on one another's prime
torsion subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N : ℕ}

theorem extend_all (hn : N ≠ 0) (hD : ∀ x : D, N • x = 0)
    (f : ∀ p : N.primeFactors, killed D p.val →+ killed E p.val)
    (hf : ∀ p, Preserves p.val (f p)) :
    ∃ g : D →+ E, ∀ (p : N.primeFactors) (x : killed D p.val), g x.val = (f p x).val := by
  classical
  have h (p : N.primeFactors) := (Nat.mem_primeFactors_of_ne_zero hn).mp p.property
  have one (p : N.primeFactors) : ∃ g : D →+ E, (∀ x : killed D p.val, g x.val = (f p x).val) ∧
      ∀ q : ℕ, q.Prime → q ∣ N → q ≠ p.val → ∀ x : killed D q, g x.val = 0 := by
    obtain ⟨b, t, hp⟩ := part_exists hn (h p).1 (h p).2
    exact (hf p).extend_one hp hD
  choose g hg hz using one
  refine ⟨∑ p, g p, fun p x ↦ ?_⟩
  rw [AddMonoidHom.finsetSum_apply, Finset.sum_eq_single p]
  · exact hg p x
  · intro q _ hne
    exact hz q _ (h p).1 (h p).2 (fun e ↦ hne (Subtype.ext e.symm)) x
  simp

end TopologyByExample.OpenProblems.Resolved.BohrLayers
