/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.VanMillEberlein.Basic
public import TopologyByExample.Theorems.CountablyCompactGDelta

/-!
# Van Mill's space is not ccc, not perfectly normal and not metrizable

For each point `a` of the Cantor space, the set `slab a` of sequences `t` with `t 0 = a` and
`t 1 ≠ zero` is open and nonempty, and these sets are pairwise disjoint. There are uncountably many
of them, so van Mill's space does not satisfy the countable chain condition. A compact space with
an uncountable family of pairwise disjoint nonempty open sets is not perfectly normal (the
repository lemma `countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace`), and hence
not metrizable.

## Main declarations

* `VanMillEberlein.not_countableChainCondition`: the negated countable chain condition, in the
  form used by the catalogue.
* `VanMillEberlein.not_perfectlyNormalSpace`, `VanMillEberlein.not_metrizableSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VanMillEberlein

/-- The Cantor space is uncountable. -/
theorem not_countable_cantor : ¬ Countable Cantor := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
  obtain ⟨n, hn⟩ := hf fun m => !(f m m)
  have := congrFun hn n
  cases h' : f n n <;> simp [h'] at this

/-- The open set of sequences `t` with `t 0 = a` and `t 1 ≠ zero`. -/
def slab (a : Cantor) : Set Space := {t | t 0 = a ∧ t 1 ≠ zero}

/-- The clopen set of points whose `k`-th coordinate is `true` misses `zero`. -/
theorem punctured_coord (k : ℕ) : Punctured {c : Cantor | c k = true} := by
  refine ⟨?_, by simp [zero]⟩
  exact (isClopen_discrete {true}).preimage (continuous_apply k)

/-- `slab a` is a union of generators. -/
theorem slab_eq (a : Cantor) : slab a = ⋃ k, gen 1 (fun _ => a) {c | c k = true} := by
  ext t
  simp only [slab, mem_ofPred_eq, mem_iUnion, mem_gen, Nat.lt_one_iff, forall_eq]
  constructor
  · rintro ⟨h0, h1⟩
    obtain ⟨k, hk⟩ : ∃ k, t 1 k ≠ zero k := by
      by_contra h
      push Not at h
      exact h1 (funext h)
    exact ⟨k, h0, by simpa [zero] using hk⟩
  · rintro ⟨k, h0, hk⟩
    exact ⟨h0, fun h => by simp [h, zero] at hk⟩

theorem isOpen_slab (a : Cantor) : IsOpen (slab a) := by
  rw [slab_eq]
  exact isOpen_iUnion fun k => isOpen_gen (punctured_coord k)

theorem slab_nonempty (a : Cantor) : (slab a).Nonempty := by
  refine ⟨fun i => if i = 0 then a else fun _ => true, by simp, fun h => ?_⟩
  have := congrFun h 0
  simp [zero] at this

theorem slab_injective : Function.Injective slab := fun a b h => by
  obtain ⟨t, ht0, _⟩ := slab_nonempty a
  have : t ∈ slab b := h ▸ ⟨ht0, ‹_›⟩
  exact ht0.symm.trans this.1

/-- Van Mill's space does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬ ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hc := h (range slab) (by rintro _ ⟨a, rfl⟩; exact ⟨isOpen_slab a, slab_nonempty a⟩) (by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    refine Set.disjoint_left.2 fun t hta htb => hab ?_
    exact congrArg slab (hta.1.symm.trans htb.1))
  have : (univ : Set Cantor).Countable := by
    have := hc.preimage slab_injective
    simpa using this
  exact not_countable_cantor (countable_univ_iff.1 this)

/-- Van Mill's space is not perfectly normal: a perfectly normal countably compact space
satisfies the countable chain condition. -/
theorem not_perfectlyNormalSpace : ¬ PerfectlyNormalSpace Space := fun _ =>
  not_countableChainCondition fun _ hS hd =>
    countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace hS hd

/-- Van Mill's space is not metrizable. -/
theorem not_metrizableSpace : ¬ MetrizableSpace Space := fun _ =>
  not_perfectlyNormalSpace inferInstance

end TopologyByExample.VanMillEberlein
