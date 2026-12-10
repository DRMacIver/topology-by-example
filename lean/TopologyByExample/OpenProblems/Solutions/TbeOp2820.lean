/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# TBE-OP-2820: a subgroup of a compact group maps continuously onto `ℤ^𝔠`

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
8.4.2, p. 538, asks whether there is a continuous mapping of a subgroup of a Lindelöf `Σ`-group
onto the space `ℤ^𝔠` (with `ℤ` discrete). The problem refers to Exercise 8.4.c, which states that
`ℤ^𝔠` is not a continuous *homomorphic* image of any subgroup of a Lindelöf `Σ`-group; the
problem as printed asks for a continuous mapping only, and the formalized statement follows the
printed wording, which was checked against the book.

For the question as printed the answer is yes, by an elementary construction. Let `C = ℕ → ℤˣ`
be the compact Cantor group and `G = ℝ → C`; `G` is a compact Hausdorff group, hence a Lindelöf
`Σ`-space. Let `D ≤ C` be the subgroup of sequences that are eventually `1`, and `H ≤ G` the
subgroup of points all of whose coordinates lie in `D`. On `D` the position of the first `1` is a
locally constant function onto `ℕ`; applying it in every coordinate and composing with a bijection
`ℕ ≃ ℤ` gives a continuous surjection `H → ℤ^ℝ`. The construction was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2820

/-- Sequences of signs that are eventually `1`. -/
def eventuallyOne : Subgroup (ℕ → ℤˣ) where
  carrier := {d | ∀ᶠ n in atTop, d n = 1}
  mul_mem' ha hb := (ha.and hb).mono fun n h => by simp [h.1, h.2]
  one_mem' := Eventually.of_forall fun _ => rfl
  inv_mem' ha := ha.mono fun n h => by simp [h]

/-- The subgroup of `ℝ → ℕ → ℤˣ` of points whose coordinates are all eventually `1`. -/
def coordEventuallyOne : Subgroup (ℝ → ℕ → ℤˣ) where
  carrier := {h | ∀ i, h i ∈ eventuallyOne}
  mul_mem' ha hb i := eventuallyOne.mul_mem (ha i) (hb i)
  one_mem' _ := eventuallyOne.one_mem
  inv_mem' ha i := eventuallyOne.inv_mem (ha i)

/-- An eventually-`1` sequence takes the value `1` somewhere. -/
theorem exists_eq_one {d : ℕ → ℤˣ} (hd : d ∈ eventuallyOne) : ∃ n, d n = 1 :=
  (show ∀ᶠ n in atTop, d n = 1 from hd).exists

/-- The position of the first `1` in an eventually-`1` sequence. -/
noncomputable def firstOne (d : eventuallyOne) : ℕ := Nat.find (exists_eq_one d.property)

/-- The first-`1` position depends only on the first `firstOne d + 1` coordinates. -/
theorem firstOne_eq_of_eqOn {d d' : ℕ → ℤˣ} (hd : d ∈ eventuallyOne) (hd' : d' ∈ eventuallyOne)
    (h : ∀ m ≤ firstOne ⟨d, hd⟩, d' m = d m) : firstOne ⟨d', hd'⟩ = firstOne ⟨d, hd⟩ := by
  unfold firstOne at *
  rw [Nat.find_eq_iff]
  refine ⟨(h _ le_rfl).trans (Nat.find_spec (exists_eq_one hd)), fun m hm => ?_⟩
  change ¬ d' m = 1
  rw [h m hm.le]
  exact Nat.find_min (exists_eq_one hd) hm

/-- The sign sequence with `k` initial `-1`s followed by `1`s. -/
def stair (k : ℕ) : ℕ → ℤˣ := fun m => if m < k then -1 else 1

/-- The stair sequences are eventually `1`. -/
theorem stair_mem (k : ℕ) : stair k ∈ eventuallyOne :=
  (eventually_ge_atTop k).mono fun m hm => by simp [stair, not_lt.2 hm]

/-- The first `1` of `stair k` is at position `k`. -/
theorem firstOne_stair (k : ℕ) : firstOne ⟨stair k, stair_mem k⟩ = k := by
  unfold firstOne
  rw [Nat.find_eq_iff]
  refine ⟨by simp [stair], fun m hm => ?_⟩
  simp only [stair, hm, ite_true]
  decide

/-- The coordinatewise first-`1` map, composed with a bijection `ℕ ≃ ℤ`. -/
noncomputable def toIntPow (h : coordEventuallyOne) : ℝ → ℤ := fun i =>
  Equiv.intEquivNat.symm (firstOne ⟨h.val i, h.property i⟩)

/-- The coordinatewise first-`1` map is continuous into `ℤ^ℝ` with `ℤ` discrete. -/
theorem continuous_toIntPow :
    letI : TopologicalSpace ℤ := ⊥
    Continuous toIntPow := by
  let _ : TopologicalSpace ℤ := ⊥
  have : DiscreteTopology ℤ := ⟨rfl⟩
  refine continuous_pi fun i => ?_
  refine (IsLocallyConstant.iff_eventually_eq _).2 (fun h => ?_) |>.continuous
  set N := firstOne ⟨h.val i, h.property i⟩
  have hopen : IsOpen {h' : coordEventuallyOne |
      ∀ m ∈ Finset.range (N + 1), h'.val i m = h.val i m} := by
    simp only [ofPred_forall]
    refine isOpen_biInter_finset fun m _ => ?_
    exact (isOpen_discrete {h.val i m}).preimage (f := fun h' : coordEventuallyOne => h'.val i m)
      ((continuous_apply m).comp ((continuous_apply i).comp continuous_subtypeVal))
  filter_upwards [hopen.mem_nhds fun m _ => rfl] with h' hh'
  exact congrArg _ (firstOne_eq_of_eqOn _ _ fun m hm => hh' m (Finset.mem_range_succ_iff.2 hm))

/-- The coordinatewise first-`1` map is onto `ℤ^ℝ`. -/
theorem surjective_toIntPow : Function.Surjective toIntPow := fun t => by
  refine ⟨⟨fun i => stair (Equiv.intEquivNat (t i)), fun i => stair_mem _⟩, funext fun i => ?_⟩
  simp only [toIntPow, firstOne_stair, Equiv.symm_apply_apply]

open TopologyByExample.OpenProblems

/-- TBE-OP-2820 (Arhangel'skii–Tkachenko 2008, Open Problem 8.4.2, as printed): the subgroup of
`ℝ → ℕ → ℤˣ` of coordinatewise eventually-`1` points maps continuously onto `ℤ^ℝ`,
and `ℝ → ℕ → ℤˣ` is a compact Hausdorff group, hence a Lindelöf `Σ`-group. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.SubgroupLindelofSigmaGroupMapsOntoIntPowContinuum := by
  refine ⟨ℝ, ℝ → ℕ → ℤˣ, inferInstance, inferInstance, coordEventuallyOne, toIntPow,
    mk_real, inferInstance, inferInstance, ⟨inferInstance, ?_⟩, continuous_toIntPow,
    surjective_toIntPow⟩
  refine ⟨ℝ → ℕ → ℤˣ, Unit, inferInstance, inferInstance, univ, fun p => p.val.1, inferInstance,
    inferInstance, inferInstance, inferInstance, isClosed_univ, by fun_prop, fun g =>
    ⟨⟨(g, ()), trivial⟩, rfl⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2820
