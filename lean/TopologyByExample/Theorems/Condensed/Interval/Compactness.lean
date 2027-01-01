/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Interval.Realisation
public import TopologyByExample.Theorems.Condensed.QcqsSubobjects
public import TopologyByExample.Theorems.Condensed.QuasiseparatedSpaces
public import TopologyByExample.Theorems.Condensed.EpiPoints
public import TopologyByExample.Theorems.Condensed.FiniteCovers

/-!
# Compactness of condensed intervals

Every compactology on the interval yields a quasiseparated condensed set. Quasicompactness
forces a single compact Hausdorff probe to cover every point, and hence forces the family
to contain the full interval. In this case the condensed set is also finitely presentable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Opposite Set unitInterval

namespace TopologyByExample.CondensedTopology.Interval

namespace Compactology

variable (F : Compactology)

/-- The inclusion into the ordinary condensed interval implies quasiseparatedness. -/
theorem quasiseparated : Ordinary.Quasiseparated F.condensed :=
  (Ordinary.quasiseparated_obj I).of_mono F.inclusion

/-- A compact Hausdorff cover supplies an admissible probe hitting every point. -/
theorem exists_surjective_admissible_of_epi {K : CompHaus.{0}}
    (e : Ordinary.obj K ⟶ F.condensed) [Epi e] :
    ∃ f : K → I, F.Admissible f ∧ Function.Surjective f := by
  let s := Ordinary.sectionEquiv K K (ContinuousMap.id K)
  let f := (F.sectionEquiv K).symm (e.hom.app (op K) s)
  refine ⟨f.val, f.property, fun x ↦ ?_⟩
  obtain ⟨p, hp⟩ := Ordinary.surjective_of_epi e (F.pointEquiv x)
  obtain ⟨k, rfl⟩ := (Ordinary.pointEquiv K).surjective p
  refine ⟨k, ?_⟩
  exact congrArg F.pointEquiv.symm
    ((e.hom.naturality_apply ((CompHaus.of PUnit.{1}).const k).op s).symm.trans hp)

/-- The only quasicompact condensed interval is the one admitting all compact subsets. -/
theorem quasicompact_iff :
    Ordinary.Quasicompact F.condensed ↔ F = allCompacts := by
  constructor
  · intro h
    obtain ⟨K, e, he⟩ := h.exists_epi
    obtain ⟨f, hf, hsurj⟩ := F.exists_surjective_admissible_of_epi e
    have hm := (F.admissible_iff.mp hf).2
    rw [hsurj.range_eq] at hm
    exact eq_allCompacts_of_univ_mem hm
  · rintro rfl
    exact (Ordinary.quasicompact_obj I).of_iso allCompactsIso.symm

/-- Categorical compactness gives the same classification. -/
theorem isFinitelyPresentable_iff :
    IsFinitelyPresentable.{1} F.condensed ↔ F = allCompacts := by
  constructor
  · intro _
    exact F.quasicompact_iff.mp Ordinary.quasicompact_of_isFinitelyPresentable
  · rintro rfl
    have := Ordinary.isFinitelyPresentable_obj I
    exact isCardinalPresentable_of_iso allCompactsIso.symm _

end Compactology

/-- The condensed interval of countable compact subsets is not quasicompact. -/
theorem not_quasicompact_countableCompacts :
    ¬Ordinary.Quasicompact countableCompacts.condensed := by
  intro h
  exact countable_not_iso_all_condensed
    ⟨eqToIso (congrArg Compactology.condensed (countableCompacts.quasicompact_iff.mp h))⟩

/-- The condensed interval of nowhere dense compact subsets is not quasicompact. -/
theorem not_quasicompact_nowhereDenseCompacts :
    ¬Ordinary.Quasicompact nowhereDenseCompacts.condensed := by
  intro h
  exact nowhereDense_not_iso_all_condensed
    ⟨eqToIso (congrArg Compactology.condensed (nowhereDenseCompacts.quasicompact_iff.mp h))⟩

end TopologyByExample.CondensedTopology.Interval
