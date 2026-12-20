/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Theorems.BorelSelectionImages
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.TinyBundle006

/-!
# Selections from ω-covers in the Borel model

In a set of reals every open ω-cover has a countable ω-subcover. Thus even
a selection yielding an ordinary cover from countable open ω-covers implies
Rothberger's property by grouping covers into blocks. Borel's conjecture now
makes all finite powers countable, so we can select sets covering longer
and longer initial segments of an enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CountableSelectionPowers

open SelectionPrinciples SpmAndArxivSurveys OmegaRothberger

private theorem small {X : Set ℝ} (h : BorelConjecture)
    (hs : ∀ U : ℕ → Set (Set X), (∀ n, U n ∈ omegaCovers X) →
      (∀ n, (U n).Countable) → ∃ V : ℕ → Set X, (∀ n, V n ∈ U n) ∧ IsCover (range V)) :
    Countable X := by
  classical
  refine Rothberger.countable ?_ h
  intro U hu
  by_cases hf : ∃ n, univ ∈ blockFamily U n
  · obtain ⟨_, hf⟩ := hf
    exact exists_selection_of_univ_block hu hf
  have hω := fun n => block_isOmega hu n (fun hn => hf ⟨n, hn⟩)
  have hw : CoverGames.CountableSubcover .omega X :=
    CoverGames.countableSubcover_omega_iff_lindelof_fin.mpr fun _ => inferInstance
  have thin (n : ℕ) : ∃ A ⊆ blockFamily U n, A ∈ omegaCovers X ∧ A.Countable := by
    obtain ⟨I, hi, hsub⟩ := hw.thin_omega (fun u : blockFamily U n => u.val)
      (fun u => (hω n).1.isOpen _ u.property) (by
        intro s hs'
        obtain ⟨u, hv, hsu⟩ := (hω n).2.finite_subset hs'.toFinset
        exact ⟨⟨u, hv⟩, by simpa only [Finite.coe_toFinset] using hsu⟩)
    have hm := Subtype.coe_image_subset (blockFamily U n) I
    refine ⟨_, hm, mem_omegaCovers_of_forall_finset_subset
      (fun u ha => (hω n).1.isOpen u (hm ha)) (fun ha => (hω n).1.not_univ (hm ha)) ?_,
      hi.image _⟩
    intro F
    obtain ⟨u, hmem, hsu⟩ := hsub F F.finite_toSet
    exact ⟨u.val, mem_image_of_mem _ hmem, hsu⟩
  choose A ha hA hc using thin
  obtain ⟨V, hv, hV⟩ := hs A hA hc
  choose W hw F hF using fun n => ha n (hv n)
  apply exists_selection_of_blocks hu W hw
  intro x
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hV.covers x
  rw [hF n] at hx
  obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hx
  exact ⟨n, k, hxk⟩

private theorem selectGamma {Z : Type} [Countable Z] {U : ℕ → Set (Set Z)}
    (hu : ∀ n, IsOmegaCover (U n)) :
    ∃ V : ℕ → Set Z, (∀ n, V n ∈ U n) ∧ IsGammaCover (range V) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset Z)
  choose V hv hsub using fun n => (hu n).finite_subset
    ((Finset.range (n + 1)).biUnion e)
  refine ⟨V, hv, isGammaCover_range_of_eventually V
    (fun n heq => (hu n).not_univ (heq ▸ hv n)) ?_⟩
  intro z
  obtain ⟨k, hk⟩ := he {z}
  filter_upwards [eventually_ge_atTop k] with n hn
  exact hsub n (Finset.mem_biUnion.mpr
    ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), by simp [hk]⟩)

private theorem smallBorel {X : Set ℝ} (h : BorelConjecture)
    (hs : SelectionS1 (borelOmegaCovers X) (borelOmegaCovers X)) : Countable X := by
  apply small h
  intro U hu hc
  obtain ⟨V, hv, hV⟩ := hs U (fun n => ⟨(hu n).2, hc n,
    fun u hm _ ho _ _ => ho _ ((hu n).1.isOpen _ hm)⟩)
  exact ⟨V, hv, hV.1.toIsCover⟩

/-- TBE-OP-2627 holds under Borel's conjecture. -/
theorem omegaPowers (h : BorelConjecture) :
    SelectionAndReals.S1BorelOmegaOmegaPreservedByFinitePowers := by
  intro X k hs U hu
  have := smallBorel (X := X) h hs
  obtain ⟨V, hv, hV⟩ := selectGamma (U := U) fun n => (hu n).1
  refine ⟨V, hv, hV.isOmegaCover, countable_range _, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (hu n).2.2 _ (hv n)

/-- TBE-OP-1004 holds under Borel's conjecture. -/
theorem gammaPowers (h : BorelConjecture) :
    SelectionAndReals.S1BorelOmegaGammaPreservedByFinitePowers := by
  intro X k hs U hu
  have : Countable X := by
    apply smallBorel h
    intro W hw
    obtain ⟨V, hv, hV⟩ := hs W hw
    exact ⟨V, hv, hV.1.isOmegaCover, hV.2⟩
  obtain ⟨V, hv, hV⟩ := selectGamma (U := U) fun n => (hu n).1
  refine ⟨V, hv, hV, countable_range _, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (hu n).2.2 _ (hv n)

/-- TBE-OP-2164 holds under Borel's conjecture by using singleton blocks. -/
theorem groupable (h : BorelConjecture) :
    Opit2Ch01To17.TsabanS1OmegaOmegaEqualsS1OmegaOmegaGroupable := by
  classical
  intro X
  constructor
  · intro hs U hu
    obtain ⟨V, hv, hV⟩ := hs U hu
    have : Countable (range V) := (countable_range V).to_subtype
    have : Infinite (range V) := hV.2.infinite.to_subtype
    obtain ⟨e⟩ : Nonempty (ℕ ≃ range V) := nonempty_equiv_of_countable
    have he : range (fun n => (e n).val) = range V := by
      rw [show (fun n => (e n).val) = Subtype.val ∘ e from rfl,
        range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe]
    refine ⟨V, hv, hV.1, fun n => {(e n).val}, ?_, ?_, ?_, Or.inr ?_⟩
    · intro n U hu
      exact (Finset.mem_singleton.mp hu).symm ▸ (e n).property
    · intro m n hmn
      exact Finset.disjoint_singleton.mpr fun heq => hmn (e.injective (Subtype.ext heq))
    · simpa only [Finset.coe_singleton, ← Set.range_eq_iUnion] using he
    · simpa [he] using hV
  · intro hs U hu
    have : Countable X := by
      apply small h
      intro W hw _
      obtain ⟨V, hv, hV⟩ := hs W hw
      exact ⟨V, hv, hV.1.toIsCover⟩
    obtain ⟨V, hv, hV⟩ := selectGamma (U := U) fun n => (hu n).2
    refine ⟨V, hv, ⟨hV.toIsCover, ?_⟩, hV.isOmegaCover⟩
    rintro _ ⟨n, rfl⟩
    exact (hu n).1.isOpen _ (hv n)

end TopologyByExample.OpenProblems.Resolved.CountableSelectionPowers
