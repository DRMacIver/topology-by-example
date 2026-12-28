/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArrayCubeTests

/-!
# Boolean arrays with finite prefix restrictions

At level n there is at most one exception per length-n prefix in each
block. Thus exception sets are finite and one per level cannot cover
the uncountable set of columns. At the zeroth level, any two distinct
exception tests on the same block are disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixCube

open ArrayCube

/-- The prefix of a binary string of length n. -/
def initial (n : ℕ) (a : Bits) : Fin n → Bool := fun j ↦ a j

theorem eventually_injOn {F : Set Bits} (hf : F.Finite) :
    ∀ᶠ n in atTop, InjOn (initial n) F := by
  have ht (a b : Bits) : ∀ᶠ n in atTop, initial n a = initial n b → a = b := by
    by_cases he : a = b
    · exact Eventually.of_forall fun _ _ ↦ he
    obtain ⟨i, hi⟩ := Function.ne_iff.mp he
    exact (eventually_gt_atTop i).mono fun _ hn h ↦ (hi (congrFun h ⟨i, hn⟩)).elim
  exact hf.eventually_all.mpr fun a _ ↦ hf.eventually_all.mpr fun b _ ↦ ht a b

theorem closed_block (n : ℕ) (b : Bits) :
    IsClosed {x : Grid | InjOn (initial n) (exceptions n x b)} := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)
  intro x hx
  change ¬ InjOn (initial n) (exceptions n x b) at hx
  unfold InjOn at hx
  push Not at hx
  obtain ⟨a, ha, c, hc, he, hne⟩ := hx
  let W (p : Bits) := {y : Grid | y (b, p) ≠ b n}
  have hw (p) : IsOpen (W p) := isOpen_ne_fun (continuous_apply _) continuous_const
  refine ⟨_, ?_, (hw a).inter (hw c), ha, hc⟩
  exact fun _ hy hy' ↦ hne (hy' hy.1 hy.2 he)

/-- Distinct exceptions have distinct prefixes. -/
def rules : Rules where
  allows n A := InjOn (initial n) A
  singleton _ _ := Set.injOn_singleton _ _
  mono h hs := h.mono hs
  closed := closed_block
  eventual := eventually_injOn
  misses A h := by
    have hc : (⋃ n, A n).Countable := countable_iUnion fun n ↦
      (Set.Finite.of_finite_image (Set.toFinite _) (h n)).countable
    have := uncountable_bits
    obtain ⟨a, -, ha⟩ := not_subset.mp
      (show ¬ univ ⊆ _ from fun hs ↦ not_countable_univ (hc.mono hs))
    exact ⟨a, fun n hn ↦ ha (mem_iUnion.mpr ⟨n, hn⟩)⟩

/-- The Boolean cube with prefix restrictions. -/
abbrev Space := ArrayCube.Space rules

private theorem test_unique {a b : Bits} {x : Space}
    (ha : x ∈ test rules a) (hb : x ∈ test rules b) : a = b := by
  have h (u) (hu : x ∈ test rules u) : u ∈ exceptions 0 x.val.2 zero := by
    change x.val.2 (zero, u) ≠ false
    rw [hu.2]
    decide
  exact x.property 0 ha.1 zero (h _ ha) (h _ hb) (funext fun j ↦ Fin.elim0 j)

theorem not_ccc : ¬ (∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hc := h (range (test rules)) (forall_mem_range.mpr fun a ↦
    ⟨(test_clopen rules a).isOpen, test_nonempty rules a⟩) (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
      exact disjoint_left.mpr fun _ ha hb ↦ h (congrArg (test rules) (test_unique ha hb)))
  exact not_countable_iff.mpr uncountable_bits
    (countable_univ_iff.mp (by simpa using hc.preimage (test_injective rules)))

theorem sequentiallyPseudocompact : SequentiallyPseudocompactSpace Space :=
  ArrayCube.sequentiallyPseudocompact rules

theorem not_selectivelySequentiallyPseudocompact :
    ¬ SelectivelySequentiallyPseudocompactSpace Space :=
  ArrayCube.not_selectivelySequentiallyPseudocompact rules

theorem containsCantor : ContainsCantorSet Space := ArrayCube.containsCantor rules

theorem not_almostP : ¬ AlmostPSpace Space := ArrayCube.not_almostP rules

theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := ArrayCube.not_hasIsolatedPoint rules

theorem not_countablePiCharacter : ¬ CountablePiCharacter Space :=
  ArrayCube.not_countablePiCharacter rules

theorem not_countablyManyClopenSets : ¬ CountablyManyClopenSets Space :=
  ArrayCube.not_countablyManyClopenSets rules

theorem not_countablyTight : ¬ CountablyTightSpace Space := ArrayCube.not_countablyTight rules

end TopologyByExample.PrefixCube
