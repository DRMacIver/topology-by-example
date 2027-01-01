/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RichTrees.Surgery
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Cardinals.OpenSetCount
import Mathlib.Topology.Instances.Nat
import Mathlib.Analysis.Real.Cardinality

/-!
# Coding paths through rich trees by real numbers

A countable product of convergent sequences embeds as a closed
subset of the real line. Countably many basic opens suffice to
encode any open set, so a real can also record a family of tests.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter OnePoint Topology Cardinal TopologicalSpace

namespace TopologyByExample.RichTrees

/-- A countable basis codes all the open sets. -/
theorem mk_opens_le_continuum {X : Type} [TopologicalSpace X] [SecondCountableTopology X] :
    #(Opens X) ≤ continuum := by
  have hn : Cardinals.networkWeight X ≤ ℵ₀ :=
    (Cardinals.networkWeight_le_iff le_rfl).mpr ⟨countableBasis X, fun _ _ ho hx ↦
      (isBasis_countableBasis X).exists_subset_of_mem_open hx ho,
      le_aleph0_iff_set_countable.mpr (countable_countableBasis X)⟩
  have h := Cardinals.openSetCount_le_two_pow_networkWeight X
  exact le_trans (le_max_right _ _) (h.trans ((power_le_power_left two_ne_zero hn).trans_eq
    two_power_aleph0))

/-- The set of points with a given value at a given coordinate is clopen. -/
theorem isClopen_value (n a : ℕ) : IsClopen {x : Point | x n = (a : Letter)} :=
  ⟨isClosed_singleton.preimage (f := fun x : Point ↦ x n) (continuous_apply n),
    (isOpen_letter a).preimage (f := fun x : Point ↦ x n) (continuous_apply n)⟩

/-- The space of sequences of letters embeds in the real line. -/
theorem exists_point_embedding : ∃ e : Point → ℝ, IsClosedEmbedding e := by
  classical
  obtain ⟨g, -, hg, hinj⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    Cardinal.not_countable_real
  let j (x : Point) (k : ℕ) : Bool := decide (x k.unpair.1 = (k.unpair.2 : Letter))
  have hj : Continuous j := by
    refine continuous_pi fun k ↦ ?_
    refine continuous_discrete_rng.mpr fun b ↦ ?_
    cases b with
    | true =>
      convert (isClopen_value k.unpair.1 k.unpair.2).isOpen using 1
      ext x
      simp only [mem_preimage, mem_singleton_iff, decide_eq_true_eq, mem_ofPred_eq, j]
    | false =>
      convert (isClopen_value k.unpair.1 k.unpair.2).compl.isOpen using 1
      ext x
      simp only [mem_preimage, mem_singleton_iff, decide_eq_false_iff_not, mem_compl_iff,
        mem_ofPred_eq, j]
  have hji : Function.Injective j := by
    intro x y h
    have key (x y : Point) (h : j x = j y) (n a : ℕ) (hx : x n = (a : Letter)) : y n = a := by
      have := congrFun h (Nat.pair n a)
      simp only [j, Nat.unpair_pair, hx, decide_true] at this
      exact of_decide_eq_true this.symm
    funext n
    induction hx : x n using OnePoint.rec with
    | coe a => exact (key x y h n a hx).symm
    | infty =>
      induction hy : y n using OnePoint.rec with
      | coe a => exact hx.symm.trans (key y x h.symm n a hy)
      | infty => rfl
  exact ⟨g ∘ j, (hg.comp hj).isClosedEmbedding (hinj.comp hji)⟩

/-- The image of a set under an embedding is parametrized by the set. -/
theorem exists_code {e : Point → ℝ} (he : IsClosedEmbedding e) (B : Set Point) :
    ∃ r : ↥(e '' B) → Point, Continuous r ∧ (∀ z, r z ∈ B) ∧ (∀ z, e (r z) = z) ∧
      ∀ x ∈ B, ∃ z, r z = x := by
  choose r hr using fun z : ↥(e '' B) ↦ z.property
  have h1 : IsInducing r := (he.isInducing.of_comp_iff).mp <| by
    rw [show e ∘ r = Subtype.val from funext fun z ↦ (hr z).2]
    exact .subtypeVal
  exact ⟨r, h1.continuous, fun z ↦ (hr z).1, fun z ↦ (hr z).2, fun x hx ↦
    ⟨⟨e x, mem_image_of_mem e hx⟩, he.injective (hr _).2⟩⟩

end TopologyByExample.RichTrees
