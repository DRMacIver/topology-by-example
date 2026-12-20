/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.BorelSelectionImages
import TopologyByExample.Theorems.MillerConsequencesTau
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.TinyBundle006

/-!
# Countable selections under Borel's conjecture

Thin open ω-covers of sets of reals to countable ω-covers to apply the Borel
selection hypothesis. Selecting a τ-cover from open ω-covers also gives an
ω-cover. Both hypotheses thus imply Rothberger's property, so Borel's conjecture
makes the space countable. Enumeration now supplies selections on subsets and
finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BorelCountableSelections

open SelectionPrinciples SpmAndArxivSurveys

private theorem enum {Z : Type} [Countable Z] {U : Set (Set Z)} (hu : IsCover U) :
    ∃ e : ℕ → Z, Function.Surjective e := by
  obtain ⟨V, hv⟩ := hu.nonempty
  obtain ⟨x, _⟩ := not_forall.mp (fun h => hu.not_univ (eq_univ_of_forall (s := V) h ▸ hv))
  have : Nonempty Z := ⟨x⟩
  exact exists_surjective_nat Z

private theorem tauCountable {X : Set ℝ} (h : BorelConjecture)
    (hs : SelectionS1 (omegaCovers X) (SpmAndArxivSurveys.tauCovers X)) : Countable X := by
  refine Rothberger.countable (rothberger_of_sOne_omega_omega ?_) h
  intro U hu
  obtain ⟨V, hv, ht⟩ := hs U hu
  exact ⟨V, hv, tauCovers_subset_omegaCovers ht⟩

private theorem countableSelection {Z : Type} [TopologicalSpace Z] [Countable Z] :
    SelectionS1On (SpmAndArxivSurveys.tauCovers Z) := by
  classical
  intro U hu
  obtain ⟨e, he⟩ := enum (hu 0).1.toIsCover
  let F (n : ℕ) := (Finset.range (n + 1)).image e
  have hcard (n : ℕ) : (F n).card ≤ n + 1 := Finset.card_image_le.trans_eq (Finset.card_range _)
  choose V hv hsub using fun n => (hu n).2.2 (F n) (hcard n)
  refine ⟨V, hv, gammaCovers_subset_tauCovers (range_mem_gammaCovers_of_eventually V
    (fun n => (hu n).1.isOpen _ (hv n)) (fun n heq => (hu n).2.1 (heq ▸ hv n)) ?_)⟩
  intro x
  obtain ⟨i, rfl⟩ := he x
  exact eventually_atTop.mpr ⟨i, fun n hn => hsub n
    (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩)⟩

/-- TBE-OP-3759 fails under Borel's conjecture by enumeration. -/
theorem onTau (h : BorelConjecture) : ¬ TsabanS1OnTauStrictlyStrongerThanS1OmegaTau := by
  rintro ⟨X, hs, hn⟩
  have := tauCountable h hs
  exact hn countableSelection

/-- TBE-OP-4789 holds under Borel's conjecture since finite powers remain countable. -/
theorem powers (h : BorelConjecture) :
    SelectionAndReals.S1OmegaTauPreservedByFinitePowers := by
  intro X k hs U hu
  have := tauCountable h hs
  exact countableSelection U fun n =>
    ⟨(hu n).1, (hu n).1.not_univ, fun F _ => (hu n).2.finite_subset F⟩

private theorem thin {X : Set ℝ} {U : Set (Set X)} (hu : U ∈ omegaCovers X) :
    ∃ V ⊆ U, V ∈ SpmAndArxivSurveys.borelOmegaCovers X := by
  have hw : CoverGames.CountableSubcover .omega X :=
    CoverGames.countableSubcover_omega_iff_lindelof_fin.mpr fun _ => inferInstance
  obtain ⟨I, hi, hsub⟩ := hw.thin_omega (fun u : U => u.val)
    (fun u => hu.1.isOpen _ u.property) (by
      intro s hs
      obtain ⟨u, hv, hsu⟩ := hu.2.finite_subset hs.toFinset
      exact ⟨⟨u, hv⟩, by simpa only [Finite.coe_toFinset] using hsu⟩)
  let V := Subtype.val '' I
  have hv : V ⊆ U := Subtype.coe_image_subset U I
  refine ⟨V, hv, ?_, hi.image _, fun u hmem _ ho _ _ => ho _ (hu.1.isOpen _ (hv hmem))⟩
  refine (mem_omegaCovers_of_forall_finset_subset (fun u hu' => hu.1.isOpen u (hv hu'))
    (fun hm => hu.1.not_univ (hv hm)) ?_).2
  intro F
  obtain ⟨u, hmem, hsu⟩ := hsub F F.finite_toSet
  exact ⟨u.val, mem_image_of_mem _ hmem, hsu⟩

private theorem borelCountable {X : Set ℝ} (h : BorelConjecture)
    (hs : SelectionS1 (SpmAndArxivSurveys.borelOmegaCovers X)
      (SpmAndArxivSurveys.borelOmegaCovers X)) : Countable X := by
  refine Rothberger.countable (rothberger_of_sOne_omega_omega ?_) h
  intro U hu
  choose V hv hV using fun n => thin (hu n)
  obtain ⟨W, hw, hW⟩ := hs V hV
  refine ⟨W, fun n => hv n (hw n), ⟨hW.1.toIsCover, ?_⟩, hW.1⟩
  rintro _ ⟨n, rfl⟩
  exact (hu n).1.isOpen _ (hv n (hw n))

private theorem borelSelection {Z : Type} [TopologicalSpace Z] [Countable Z] :
    SelectionS1 (SpmAndArxivSurveys.borelOmegaCovers Z)
      (SpmAndArxivSurveys.borelOmegaCovers Z) := by
  intro U hu
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset Z)
  choose V hv hsub using fun n => (hu n).1.finite_subset (e n)
  have finiteSub (F : Finset Z) : ∃ u ∈ range V, (F : Set Z) ⊆ u := by
    obtain ⟨n, rfl⟩ := he F
    exact ⟨_, mem_range_self n, hsub n⟩
  refine ⟨V, hv, ⟨⟨range_nonempty _, ?_, ?_⟩, finiteSub⟩, countable_range _, ?_⟩
  · intro z
    obtain ⟨u, hu', hzu⟩ := finiteSub {z}
    exact ⟨u, hu', hzu (Finset.mem_singleton_self _)⟩
  · rintro ⟨n, heq⟩
    exact (hu n).1.not_univ (heq ▸ hv n)
  · rintro _ ⟨n, rfl⟩
    exact (hu n).2.2 _ (hv n)

/-- TBE-OP-3031 holds under Borel's conjecture since subsets remain countable. -/
theorem hereditary (h : BorelConjecture) :
    SelectionAndReals.S1BorelOmegaOmegaHereditary := by
  intro X Y hy hs
  have hc := borelCountable (X := X) h hs
  have : Countable Y := (Set.countable_coe_iff.mp hc).mono hy |>.to_subtype
  exact borelSelection

/-- TBE-OP-3034 holds under Borel's conjecture by covering each point in turn. -/
theorem borelPowers (h : BorelConjecture) : TsabanS1BorelOmegaImpliesFinitePowersS1Borel := by
  intro X hs k U hu
  have := borelCountable h hs
  obtain ⟨e, he⟩ := enum (hu 0).1
  choose V hv hmem using fun n => (hu n).1.covers (e n)
  refine ⟨V, hv, ⟨range_nonempty _, ?_, ?_⟩, countable_range _, ?_⟩
  · intro z
    obtain ⟨n, rfl⟩ := he z
    exact ⟨_, mem_range_self n, hmem n⟩
  · rintro ⟨n, heq⟩
    exact (hu n).1.not_univ (heq ▸ hv n)
  · rintro _ ⟨n, rfl⟩
    exact (hu n).2.2 _ (hv n)

end TopologyByExample.OpenProblems.Resolved.BorelCountableSelections
