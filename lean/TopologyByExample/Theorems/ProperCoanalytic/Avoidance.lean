/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProperCoanalytic.Stage
public import TopologyByExample.Theorems.PolishBiconnectedVL.CoanalyticInduction

/-!
# Simultaneous omission of points from coanalytic sections

Coanalytic induction gives a coanalytic set projecting continuously onto Cantor space
and omitting a point from every section. Restricting its projection to one non-Borel
section gives a coanalytic non-Borel set which still omits all those points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ProperCoanalytic

open DescriptiveSetTheory MeasureTheory

private theorem not_countable_cantor : ¬Countable Cantor := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
  obtain ⟨n, hn⟩ := hf fun i ↦ !f i i
  exact Bool.not_ne_self _ (congrFun hn n).symm

private theorem comparison_ne {A : History} {p u v : Cantor}
    (hu : (A, p, u) ∈ comparison) (hv : ∃ n, A n = (true, v)) :
    reserve u ≠ v ∧ u ≠ reserve v := by
  obtain ⟨n, hn⟩ := hv
  have he := hu.2.2 n
  change (A n).1 = true → reserve u ≠ (A n).2 ∧ u ≠ reserve (A n).2 at he
  rw [hn] at he
  exact he rfl

/-- Coanalytic induction gives a coanalytic set that maps continuously onto
Cantor space and omits some point from each section of the given relation. -/
theorem avoidance (hV : VidnyanszkyCoanalyticInduction) {U : Set (Cantor × Cantor)}
    (hU : AnalyticSet Uᶜ) (h : ∀ p, ¬(row U p).Countable) :
    ∃ S : Set Cantor, AnalyticSet Sᶜ ∧ read '' S = univ ∧ ∀ p, ∃ b ∈ row U p, b ∉ S := by
  have : PolishSpace Cantor := {}
  obtain ⟨S, ι, lo, p, a, hS, hp, rfl, hstep⟩ :=
    hV Cantor not_countable_cantor (step U) (coanalytic_step hU) (step_rich h)
  refine ⟨_, hS, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := hp x
    obtain ⟨A, _, _, hi⟩ := hstep i
    exact ⟨a i, mem_range_self i, hi.1.1⟩
  · obtain ⟨i, rfl⟩ := hp x
    obtain ⟨A, hA, _, hi⟩ := hstep i
    refine ⟨reserve (a i), hi.2, ?_⟩
    rintro ⟨j, he⟩
    rcases lt_trichotomy j i with hji | rfl | hij
    · exact (comparison_ne hi.1 (hA j hji)).1 he.symm
    · exact hi.1.2.1 he
    · obtain ⟨B, hB, _, hj⟩ := hstep j
      exact (comparison_ne hj.1 (hB i hij)).2 he

/-- If the sections of a coanalytic relation are non-Borel, some non-Borel
coanalytic set contains none of these sections as a subset. -/
theorem proper_omission (hV : VidnyanszkyCoanalyticInduction) {U : Set (Cantor × Cantor)}
    (hU : AnalyticSet Uᶜ) (h : ∀ p, ¬MeasurableSet (row U p)) :
    ∃ B : Set Cantor, AnalyticSet Bᶜ ∧ ¬MeasurableSet B ∧ ∀ p, ∃ b ∈ row U p, b ∉ B := by
  have : PolishSpace Cantor := {}
  have : PolishSpace (Cantor × Cantor) := {}
  obtain ⟨S, hS, hr, hmiss⟩ := avoidance hV hU fun p hc ↦ h p hc.measurableSet
  let p : Cantor := fun _ ↦ false
  have hT : AnalyticSet (row U p)ᶜ :=
    coanalytic_preimage_of_continuous (continuous_const.prodMk continuous_id) hU
  refine ⟨S ∩ read ⁻¹' row U p,
    coanalytic_inter hS (coanalytic_preimage_of_continuous continuous_read hT), ?_, ?_⟩
  · intro hm
    have ha := hm.analyticSet.image_of_continuous continuous_read
    rw [image_inter_preimage, hr, univ_inter] at ha
    exact h p (ha.measurableSet_of_compl hT)
  · intro x
    obtain ⟨b, hb, he⟩ := hmiss x
    exact ⟨b, hb, fun hz ↦ he hz.1⟩

end TopologyByExample.ProperCoanalytic
