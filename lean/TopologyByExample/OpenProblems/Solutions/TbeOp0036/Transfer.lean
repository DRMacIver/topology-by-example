/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# From Borel reductions to continuous families of distinct orbits

A Borel map from an uncountable Polish space to a second-countable space becomes continuous
for a finer Polish topology on the domain. A Cantor set in this finer topology gives a
continuous restriction of the original map. Applied to a Borel reduction of equality, this
produces a continuous family of pairwise inequivalent points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
  (TopologicalVaughtConjecture HasPerfectlyManyClasses)

namespace TopologyByExample.TierS.Op0036

/-- Every Borel map on an uncountable Polish space with second-countable target
is continuous on some continuously embedded copy of Cantor space. -/
theorem exists_continuous_cantor_restriction {X Y : Type*} [TopologicalSpace X] [PolishSpace X]
    [Uncountable X] [TopologicalSpace Y] [SecondCountableTopology Y] {f : X → Y}
    (hf : IsBorelMap f) :
    ∃ e : (ℕ → Bool) → X, Continuous e ∧ Injective e ∧ Continuous (f ∘ e) := by
  let : MeasurableSpace X := borel X
  let : MeasurableSpace Y := borel Y
  have : BorelSpace X := ⟨rfl⟩
  have : BorelSpace Y := ⟨rfl⟩
  have hm : Measurable f := by
    refine measurable_of_isOpen fun s hs => hf s hs {u | MeasurableSet u} ?_ ?_ ?_
    · exact fun _ hu => hu.measurableSet
    · exact fun u hu => MeasurableSet.compl (s := u) hu
    · exact fun u hu => MeasurableSet.iUnion (f := u) hu
  obtain ⟨t, ht, hc, hp⟩ := hm.exists_continuous
  obtain ⟨e, -, he, hi⟩ :=
    isClosed_univ.exists_nat_bool_injection_of_not_countable (α := X) not_countable_univ
  exact ⟨e, continuous_le_rng ht he, hi, hc.comp he⟩

/-- A Borel reduction of Cantor equality yields perfectly many classes. -/
theorem hasPerfectlyManyClasses_of_borelReduction {X : Type} [TopologicalSpace X]
    [SecondCountableTopology X] {E : X → X → Prop}
    (h : IsBorelReducible (fun a b : ℕ → Bool => a = b) E) : HasPerfectlyManyClasses E := by
  have : PolishSpace (ℕ → Bool) := {}
  have : Uncountable (ℕ → Bool) := by
    rw [uncountable_iff_forall_not_surjective]
    intro g hg
    obtain ⟨b, hb⟩ := exists_fixed_point_of_surjective g hg Bool.not
    simp at hb
  obtain ⟨f, hf, hE⟩ := h
  obtain ⟨e, -, hi, hc⟩ := exists_continuous_cantor_restriction hf
  exact ⟨f ∘ e, hc, fun a b hab hrel => hab (hi ((hE (e a) (e b)).mpr hrel))⟩

/-- Solecki's Borel dichotomy implies the topological Vaught conjecture. -/
theorem vaught_of_solecki (h : SoleckiTopologicalVaughtConjecture) :
    TopologicalVaughtConjecture := by
  intro G X _ _ _ act hG hpG hpX ha
  rcases h G X act hG hpG hpX ha with ⟨S, hS, hmeet⟩ | hred
  · refine Or.inl ⟨S, hS, fun x => ?_⟩
    obtain ⟨s, hs, g, rfl⟩ := hmeet x
    exact ⟨s, hs, g⁻¹, by rw [← ha.2.2, inv_mul_cancel, ha.2.1]⟩
  · exact Or.inr (hasPerfectlyManyClasses_of_borelReduction hred)

end TopologyByExample.TierS.Op0036
