/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Extremes.Models
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.ThinSets.Universe
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.CompactPointsRule
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PerfectNormalityRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.ProfileInterpretation
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SequentialCompactnessRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.ThinSetRule
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules

/-!
# Where would a topologist want to live?

`classification` proves the restrictions on the actual topological statements, identifies
both inclusion frontiers of the restrictions, and supplies a single model of sufficient
hypotheses for each extremum. The interpretation of the hypotheses is a theorem of the
ambient theory, as in `SplitByConsistentHypotheses`. We do not interpret topology inside
an arbitrary countable transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.TopologicalExtremes

open Forcing Question

/-- The ten original laws and the thirteen with exact translations share seven questions.
Keep both W and D, which express different topological wishes. -/
@[expose] def statement : Question → Prop
  | W => TopologicalAlternatives.SmallWeightSequences
  | D => UniverseProperty.D
  | C => UniverseProperty.C
  | E => UniverseProperty.E
  | R => UniverseProperty.R
  | Z => UniverseProperty.Z
  | T => UniverseProperty.T
  | K => UniverseProperty.K
  | O => UniverseProperty.O
  | M => UniverseProperty.M
  | BN => UniverseProperty.BN
  | X => UniverseProperty.X
  | Hu => UniverseProperty.Hu
  | Me => UniverseProperty.Me
  | Co => UniverseProperty.Co
  | Pa => UniverseProperty.Pa

/-- The affirmative answers in the ambient universe. -/
noncomputable def answers : Answers := by
  classical
  exact Finset.univ.filter statement

@[simp] theorem mem_answers {q : Question} : q ∈ answers ↔ statement q := by
  classical
  simp [answers]

private theorem weight_iff :
    TopologicalAlternatives.SmallWeightSequences ↔ ¬UniverseProperty.D :=
  TopologicalAlternatives.restrictions.1

/-- All restrictions used for the upper and lower bounds are topological theorems. -/
theorem admissible_answers : Admissible answers := by
  simp only [Admissible, mem_answers, statement]
  exact ⟨weight_iff, fun w ↦
    ⟨UniverseProperty.not_D_imp_M (weight_iff.mp w),
      UniverseProperty.not_D_imp_Me (weight_iff.mp w)⟩,
    fun c ↦ ⟨weight_iff.mpr (UniverseProperty.C_imp_not_D c), UniverseProperty.C_imp_R c,
      UniverseProperty.C_imp_not_E c⟩,
    UniverseProperty.X_imp_E, UniverseProperty.Co_imp_C,
    fun r ↦ ⟨UniverseProperty.R_imp_Me r, UniverseProperty.R_imp_not_Z r⟩,
    UniverseProperty.Z_imp_Hu, UniverseProperty.K_imp_Hu, UniverseProperty.Hu_imp_Me,
    UniverseProperty.Pa_imp_not_Me,
    fun b ↦ ⟨UniverseProperty.BN_imp_Pa b, UniverseProperty.BN_imp_not_M b⟩⟩

/-- For these nine choices the bounding number decides K. The power gap or Martin's
axiom gives T, and in both remaining cases a small bounding number refutes T. -/
private theorem shapes : ∀ s ∈ nice ∪ nasty,
    (K ∈ s ↔ Hu ∈ s) ∧ (T ∈ s ↔ X ∈ s ∨ Co ∈ s) ∧
      (Hu ∈ s → T ∈ s) ∧ (Co ∈ s → BN ∉ s) := by
  intro s hs
  simp only [nice, nasty, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton] at hs
  rcases hs with (rfl | rfl | rfl | rfl | rfl | rfl | rfl) | (rfl | rfl) <;> decide

/-- Read all sixteen signs from the joint hypotheses, including the three questions
outside the exact thirteen. -/
theorem answers_of_hypotheses {s : Answers} (hs : s ∈ nice ∪ nasty)
    (h : Hypotheses s Set.univ) : answers = s := by
  obtain ⟨hp, hc, hpoints⟩ := h
  have hex := (UniverseProperty.holds_univ_iff _).mp hp
  simp only [profile, decide_eq_true_eq] at hex
  obtain ⟨bn, x, d, c, hu, me, r, m, e, z, co, o, pa⟩ := hex
  obtain ⟨kh, tx, ht, cb⟩ := shapes s hs
  have w := (admissible_of_mem s hs).1.trans ((not_congr d).trans weight_iff.symm)
  have k : K ∈ s ↔ UniverseProperty.K := by
    rw [kh]
    refine ⟨fun hb ↦ ?_, fun hk ↦ hu.mpr (UniverseProperty.K_imp_Hu hk)⟩
    by_cases hm : Co ∈ s
    · exact UniverseProperty.Co_imp_K (co.mp hm)
    obtain ⟨hf, hq, hi⟩ := hpoints hb hm
    exact UniverseRules.A_and_Hu_and_TI_imp_K (UniversePrinciple.A_of_freeSequencesIn hq hf)
      (hu.mp hb) (ThinSetPrincipleIn.univ_iff.mp hi)
  have t : T ∈ s ↔ UniverseProperty.T := by
    refine ⟨fun ht' ↦ ?_, fun hT ↦ ?_⟩
    · rcases tx.mp ht' with hx | hm
      · exact UniverseProperty.X_imp_T (x.mp hx)
      have ma := UniverseProperty.Co_imp_MA1 (co.mp hm)
      have h₂ := continuumEqAleph2In_univ_iff.mp (hc (cb hm))
      exact UniverseProperty.T_iff_library.mpr
        (TopologicalAlternatives.of_maAlephOne_continuum ma h₂).2.2.2.2.2.2
    · by_contra hn
      have hx := UniverseProperty.T_and_not_Hu_imp_X hT (fun hb ↦ hn (ht (hu.mpr hb)))
      exact hn (tx.mpr (.inl (x.mpr hx)))
  symm
  ext q
  rw [mem_answers]
  cases q <;> unfold statement <;> assumption

/-- Sharp classification. The bounds apply to the actual sixteen laws. Every extremal
set has a countable transitive model of its hypotheses and an ambient deduction of
exactly its answers. Thus the classification also holds for any intermediate family
containing the examples, by `maximal_iff` and `minimal_iff`. -/
theorem classification :
    Admissible answers ∧
    (∀ s, Maximal Admissible s ↔ s ∈ nice) ∧
    (∀ s, Minimal Admissible s ↔ s ∈ nasty) ∧
    ∀ s ∈ nice ∪ nasty, Witnessed s ∧ Nonempty (ConsistentWithZFC (Hypotheses s Set.univ)) ∧
      (Hypotheses s Set.univ → answers = s) :=
  ⟨admissible_answers,
    fun _ ↦ maximal_iff (fun _ h ↦ h) fun a h ↦ admissible_of_mem a (Finset.mem_union_left _ h),
    fun _ ↦ minimal_iff (fun _ h ↦ h) fun a h ↦ admissible_of_mem a (Finset.mem_union_right _ h),
    fun _ h ↦ ⟨witnessed h, ⟨(witnessed h).consistent⟩, answers_of_hypotheses h⟩⟩

/-- An optimiser for any monotone preference comes with a model on each side and
proofs relating both scores to the score of the actual topological laws. -/
theorem optimal_models {α : Type*} [LinearOrder α] {f : Answers → α} (hf : Monotone f) :
    ∃ lo ∈ nasty, ∃ hi ∈ nice,
      Witnessed lo ∧ Witnessed hi ∧ f lo ≤ f answers ∧ f answers ≤ f hi ∧
      (Hypotheses lo Set.univ → answers = lo) ∧ (Hypotheses hi Set.univ → answers = hi) := by
  obtain ⟨lo, hl, hi, hh, h⟩ := optimise hf
  obtain ⟨wl, -, al⟩ := classification.2.2.2 lo (Finset.mem_union_right _ hl)
  obtain ⟨wh, -, ah⟩ := classification.2.2.2 hi (Finset.mem_union_left _ hh)
  obtain ⟨l, u⟩ := h answers admissible_answers
  exact ⟨lo, hl, hi, hh, wl, wh, l, u, al, ah⟩

/-- The two numerical extremes are attained with both powers fixed at ℵ₂. -/
theorem same_powers : ∀ s ∈ ({martin, {D}} : Finset Answers), ∃ N : CTM.{0},
    Hypotheses s N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  intro s hs
  have cond : s ∈ nice ∪ nasty ∧ BN ∉ s ∧ X ∉ s := by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hs
    rcases hs with rfl | rfl
    · exact ⟨Finset.mem_union_left _ (by decide), by decide, by decide⟩
    · exact ⟨Finset.mem_union_right _ (by decide), by decide, by decide⟩
  obtain ⟨h, hb, hx⟩ := cond
  obtain ⟨N, hp⟩ := witnessed h
  refine ⟨N, hp, hp.2.1 hb, by_contra fun hn ↦ hx ?_⟩
  exact of_decide_eq_true (hp.1.largePower.mpr hn)

assert_standard_axioms classification
assert_standard_axioms optimal_models
assert_standard_axioms same_powers
assert_standard_axioms optimise
assert_standard_axioms score_bounds

end TopologyByExample.TopologicalExtremes
