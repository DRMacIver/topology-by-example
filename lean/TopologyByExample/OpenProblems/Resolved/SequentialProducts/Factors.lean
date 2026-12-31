/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DistributivityCompactum

/-!
# Sequentially compact factors from almost disjoint families

Record the memberships of each natural number in an almost disjoint family as a
point of a Cantor cube. In the closure of these points, the part where one
specified bit is true is countable. Every sequence either visits such a part
infinitely often or tends to the zero vector.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.SequentialProducts

open CardinalCharacteristics EncyclopediaAndHandbook

/-- An infinite set of indices admits a strictly increasing subsequence. -/
theorem increasing {A : Set ℕ} (h : A.Infinite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, φ n ∈ A := by
  have hu (n : ℕ) : ∃ k ≥ n, k ∈ A := by
    by_contra! hn
    exact h ((finite_Iio n).subset fun k hk ↦ lt_of_not_ge fun he ↦ hn k he hk)
  choose f hf hmem using hu
  obtain ⟨g, hg, hfg⟩ := strictMono_subseq_of_id_le hf
  exact ⟨f ∘ g, hfg, fun n ↦ hmem (g n)⟩

variable {I : Type} {e : ℕ → I → Bool}

/-- A cylinder of the closure with one prescribed positive coordinate is countable. -/
private theorem cylinder_countable
    (h : ∀ i j : I, i ≠ j → {n | e n i = true ∧ e n j = true}.Finite) (i : I) :
    (closure (range e) ∩ {x : I → Bool | x i = true}).Countable := by
  classical
  let a (j : I) := decide (j = i)
  refine ((countable_range e).insert a).mono ?_
  rintro x ⟨hx, hi⟩
  by_cases he : x ∈ range e
  · exact Or.inr he
  left
  funext j
  by_cases hj : j = i
  · subst j
    simpa [a] using (show x i = true from hi)
  have hopen (k : I) : IsOpen {y : I → Bool | y k = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : I ↦ Bool) k)
  have hn : x j ≠ true := by
    intro hxj
    let D := {n | e n i = true ∧ e n j = true}
    have hsub : ({y : I → Bool | y i = true} ∩ {y | y j = true}) ∩ range e ⊆ e '' D := by
      rintro _ ⟨hij, n, rfl⟩
      exact ⟨n, hij, rfl⟩
    have hx' := closure_mono hsub
      (((hopen i).inter (hopen j)).inter_closure ⟨⟨hi, hxj⟩, hx⟩)
    exact he (image_subset_range _ _ (((h i j (Ne.symm hj)).image e).isClosed.closure_eq ▸ hx'))
  simpa [a, hj] using Bool.eq_false_iff.mpr hn

/-- The closure of a sequence of bit vectors in which each pair of distinct bits
is simultaneously true only finitely often is sequentially compact. -/
theorem factor_seqCompact
    (h : ∀ i j : I, i ≠ j → {n | e n i = true ∧ e n j = true}.Finite) :
    SeqCompactSpace (closure (range e)) := by
  apply isSeqCompact_iff_seqCompactSpace.mp
  intro x hx
  by_cases hs : ∃ i, {n | x n i = true}.Infinite
  · obtain ⟨i, hi⟩ := hs
    let K := closure (range e) ∩ {y : I → Bool | y i = true}
    have hc : Countable K := (cylinder_countable h i).to_subtype
    have hk : IsClosed K := isClosed_closure.inter
      (isClosed_eq (continuous_apply i) continuous_const)
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
    have hseq : IsSeqCompact K :=
      isSeqCompact_iff_seqCompactSpace.mpr seqCompactSpace_of_compactSpace_of_countable
    obtain ⟨φ, hφ, hmem⟩ := increasing hi
    obtain ⟨a, ha, ψ, hψ, he⟩ := hseq (x := x ∘ φ) fun n ↦ ⟨hx _, hmem n⟩
    exact ⟨a, ha.1, φ ∘ ψ, hφ.comp hψ, he⟩
  push Not at hs
  have hz : Tendsto x atTop (𝓝 fun _ ↦ false) := by
    apply tendsto_pi_nhds.mpr
    intro i
    refine tendsto_const_nhds.congr' ?_
    rw [← Nat.cofinite_eq_atTop, eventuallyEq_iff_exists_mem]
    exact ⟨{n | x n i = true}ᶜ, by simpa using hs i,
      fun n hn ↦ (Bool.eq_false_iff.mpr hn).symm⟩
  exact ⟨_, isClosed_closure.mem_of_tendsto hz (Eventually.of_forall hx),
    id, strictMono_id, hz⟩

end TopologyByExample.OpenProblems.Resolved.SequentialProducts
