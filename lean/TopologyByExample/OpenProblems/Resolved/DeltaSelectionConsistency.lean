/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.BorelSelection
import TopologyByExample.Theorems.DeltaReal
import TopologyByExample.Theorems.MillerConsequencesTau
import TopologyByExample.Theorems.TinyBundle006

/-!
# The δ property and γ subcovers of sets of reals

The two descriptions of a lower limit, by offsets and by tail subtypes, agree.
Borel's conjecture gives equivalence of δ and γ, while under CH the δ-set of
Bardyla, Šupina and Zdomskyy separates them. The same two hypotheses give
bounds on the size of sets satisfying other selection principles.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DeltaSelectionConsistency

open SelectionPrinciples SelectionAndReals

private theorem tails {X : Type} (f : ℕ → Set X) :
    (⋃ m : ℕ, ⋂ n : ℕ, f (m + n)) = ⋃ m : ℕ, ⋂ k : {n : ℕ // m ≤ n}, f k.val := by
  apply iUnion_congr
  intro m
  ext x
  simp only [mem_iInter]
  constructor
  · intro h k
    simpa only [Nat.add_sub_of_le k.property] using h (k.val - m)
  · intro h n
    exact h ⟨m + n, Nat.le_add_right m n⟩

private theorem delta_iff :
    DeltaPropertyEquivOmegaGamma ↔ ∀ X : Set ℝ, GerlitsNagyDelta X ↔ OmegaGamma X := by
  unfold DeltaPropertyEquivOmegaGamma GerlitsNagyDelta OmegaGamma
  simp_rw [tails]

/-- TBE-OP-3751 holds under Borel's conjecture. -/
theorem equivalence (h : BorelConjecture) : DeltaPropertyEquivOmegaGamma := by
  refine delta_iff.mpr fun X => ⟨fun hd => ?_, OmegaGamma.delta⟩
  exact omegaGamma_of_selectionS1 (hd.gerlitsNagy_of_borelConjecture h)

/-- TBE-OP-3751 fails under CH by the δ-set without the γ property. -/
theorem separation (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ DeltaPropertyEquivOmegaGamma := by
  obtain ⟨X, hd, hn⟩ := DeltaExample.exists_real h
  exact fun he => hn (selectionS1_of_omegaGamma ((delta_iff.mp he X).mp hd))

/-- TBE-OP-2176 holds since Borel's conjecture gives countability. -/
theorem hurewicz (h : BorelConjecture) : S1OmegaTauImpliesHurewicz := by
  intro X _ hs
  have hr : Rothberger X := by
    apply rothberger_of_sOne_omega_omega
    intro U hu
    obtain ⟨V, hv, ht⟩ := hs U hu
    exact ⟨V, hv, tauCovers_subset_omegaCovers ht⟩
  have := hr.countable h
  have : SigmaCompactSpace X := by
    refine SigmaCompactSpace.of_countable (range (fun x : X => ({x} : Set X)))
      (countable_range _) (forall_mem_range.mpr fun _ => isCompact_singleton) ?_
    exact eq_univ_of_forall fun x => mem_sUnion.mpr ⟨_, mem_range_self x, rfl⟩
  intro U hu
  obtain ⟨F, hf, hg⟩ := hurewicz_of_sigmaCompact U (fun n => (hu n).1) (fun n => (hu n).2)
  exact ⟨fun n => ↑(F n), fun n => ⟨(F n).finite_toSet, hf n⟩, hg⟩

/-- TBE-OP-2264 fails under CH via an uncountable second-countable γ-space. -/
theorem weight (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ RecentProgress3Part2.ScheepersT1RothbergerCardLeWeightConsistent := by
  obtain ⟨S, hs, hc⟩ := GammaPair.exists_gerlitsNagy_cardinal_p h
  intro hp
  have hw : topWeight S ≤ ℵ₀ :=
    (show topWeight S ≤ #(countableBasis S) from
      csInf_le' ⟨_, isBasis_countableBasis S, rfl⟩).trans
      (Cardinal.mk_le_aleph0_iff.mpr (countable_countableBasis S).to_subtype)
  have hle := (hp S inferInstance hs.rothberger).trans hw
  rw [hc] at hle
  exact (Cardinal.aleph_one_le_iff.mp
    CardinalCharacteristics.aleph_one_le_pseudoIntersectionNumber).not_ge hle

end TopologyByExample.OpenProblems.Resolved.DeltaSelectionConsistency
