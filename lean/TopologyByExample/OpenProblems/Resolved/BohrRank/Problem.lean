/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRank.Bohr
public import TopologyByExample.OpenProblems.Resolved.BohrRank.Cyclic

/-!
# The prime-power cardinal inequality for Bohr embeddings

Apply cardinal monotonicity to the subgroup of p^(k−1)-th powers.
These powers still witness all the indices in the source, while only
the second factor contributes in the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRank

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)
open BohrLocal

open Opit2Ch38To55
open Cardinal hiding univ

/-- TBE-OP-3266. The source index cardinal cannot exceed that of the
factor containing the full prime powers. -/
theorem op3266 : DikranjanShakhmatovBohrEmbedPrimePowerCardinalInequality := by
  intro I J p k hI hJ hp hk G H₁ H₂ _ _ _ hG h₁ h₂ he
  obtain ⟨e, he⟩ := he
  let N := p ^ k
  let q := p ^ (k - 1)
  have hn : 1 < N := one_lt_pow₀ hp.one_lt (by omega)
  have : NeZero N := ⟨by omega⟩
  have : Fact (1 < N) := ⟨hn⟩
  have hq : 0 < q := pow_pos hp.pos _
  have hlt : q < N := pow_lt_pow_right₀ hp.one_lt (by omega)
  have hl : #I ≤ #(multiplesOf (Additive G) q) := card_lower hG hq hlt
  have : Infinite (multiplesOf (Additive G) q) :=
    aleph0_le_mk_iff.mp ((aleph0_le_mk I).trans hl)
  have hH (x : H₁ × H₂) : x ^ N = 1 := by
    have h : x.1 ^ N = 1 := by
      rw [show N = q * p from by unfold N q; rw [← pow_succ, Nat.sub_add_cancel hk.le],
        pow_mul, bound_cyclic h₁, one_pow]
    exact Prod.ext h (bound_cyclic h₂ _)
  let : TopologicalSpace G := bohrTopology _
  let : TopologicalSpace (H₁ × H₂) := bohrTopology _
  have hf := scalar_tests hH he.continuous
  have hi : Injective (fun x : Additive G ↦ Additive.ofMul (e x.toMul)) :=
    fun _ _ h ↦ Additive.toMul.injective (he.injective (Additive.ofMul.injective h))
  have hD : ∀ x : Additive G, N • x = 0 := add_bound (bound_cyclic hG)
  exact hl.trans ((cardinal_multiples hD (add_bound hH) hf hi q).trans
    ((card_upper (H := H₂) (bound_cyclic h₁)).trans (card_cyclic h₂)))

end TopologyByExample.OpenProblems.Resolved.BohrRank
