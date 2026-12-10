/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Expansiveness for a subgage does not pass to the full gage

Problem TBE-OP-4340 (Borges, Pearl's H15) asks: if `f : X → X` is `(θ, ξ)`-expansive for a subgage
`θ` of a uniform space, that is `p x y < ξ → p x y ≤ p (f x) (f y)` for every `p ∈ θ`, is `f`
also `(θ^{**}, ξ)`-expansive, with the same `ξ`, for every uniformly continuous pseudometric?

The answer is no. On the two-point discrete uniform space take for `θ` the single `0`–`1` metric
and `ξ = 1/2`: the hypothesis then only concerns pairs at distance `0`, so every map is
`(θ, 1/2)`-expansive, including a constant map. The uniformly continuous pseudometric equal to
`1/4` at distinct points is not preserved by a constant map. The space is separated and `θ` is
separating, as in Borges's standing assumptions. The only point is that `ξ` is kept fixed while
the full gage is closed under multiplication by positive constants, so the answer is elementary
for the question as printed, with the same `ξ` on both sides.

## References and sources

* C. R. Borges, *Topology Proc.* 12 (1987), Proposition 7, Definition 8(a) and the question on
  p. 52 (read).
* E. Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas, 2003, Contributed
  Problems H15 (read).

The example is the agents' own, a smaller variant of an example (a cyclic permutation of three
points) proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Uniformity

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4340

/-- The `0`–`1` metric on `Bool`. -/
def d (x y : Bool) : ℝ := if x = y then 0 else 1

/-- The answer to Borges's question is negative. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlH15ExpansiveGageExtendsToFullGage := by
  intro h
  let _ : UniformSpace Bool := ⊥
  have hU : ∀ E : Set (Bool × Bool), E ∈ uniformity Bool ↔ ∀ x, (x, x) ∈ E := fun E => by
    change E ∈ 𝓟 SetRel.id ↔ _
    rw [mem_principal]
    refine ⟨fun hE x => hE rfl, ?_⟩
    rintro hE ⟨a, b⟩ hab
    obtain rfl : a = b := hab
    exact hE a
  have key := h Bool {d} (fun _ => false) (1 / 2) (by norm_num) ?_ ?_ ?_ (fun a b => d a b / 4)
    (by simp [d]) (by intro a b; unfold d; split_ifs <;> norm_num)
    (by intro a b; unfold d; split_ifs <;> simp_all [eq_comm])
    (by intro a b c; unfold d; split_ifs <;> simp_all)
    (fun ε hε => (hU _).2 fun x => by simp [d, hε])
    true false (by norm_num [d])
  · norm_num [d] at key
  · rintro p rfl
    refine ⟨by simp [d], fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩ <;> unfold d <;>
      split_ifs <;> simp_all [eq_comm]
  · intro E
    rw [hU]
    constructor
    · intro hE
      refine ⟨{d}, 1 / 2, by norm_num, by simp, fun q hq => ?_⟩
      have := hq d (by simp)
      obtain ⟨a, b⟩ := q
      by_cases hab : a = b
      · subst hab; exact hE a
      · simp [d, hab] at this; norm_num at this
    · rintro ⟨F, ε, hε, hF, hsub⟩ x
      refine hsub fun p hp => ?_
      have := hF p hp
      rw [mem_singleton_iff] at this
      subst this
      simp [d, hε]
  · intro p hp x y hxy
    rw [mem_singleton_iff] at hp
    subst hp
    by_cases hxy' : x = y
    · subst hxy'; simp [d]
    · simp [d, hxy'] at hxy; norm_num at hxy

end TopologyByExample.OpenProblems.Solutions.TbeOp4340
