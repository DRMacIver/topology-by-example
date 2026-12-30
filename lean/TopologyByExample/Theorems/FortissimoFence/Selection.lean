/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FortissimoFence.Basic
public import TopologyByExample.Theorems.FunctionallyCountableGames
public import TopologyByExample.Theorems.CompactlyAnalyticCountable

/-!
# The Rothberger game and the closed endpoint subspace

Adapted from the supplied Lean argument for O007 by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FortissimoFence

noncomputable section

variable {A : Type*}

local notation "I" => Fortissimo A
local notation "X" => Space A
local notation "pivot" => (Fortissimo.point : I)

/-- The points of all arms at a fixed level. -/
def level (t : T) (i : I) : X := (i, t)

theorem horizontal (t : T) : Continuous (level (A := A) t) := by
  refine continuous_def.mpr fun U hu ↦ Fortissimo.isOpen_iff.mpr fun hx ↦ ?_
  have co : {i : I | (i, t) ∉ U}.Countable := by
    cases t with
    | none => exact mem_cocountable.mp ((op.mp hu).2.2.2.2 hx)
    | some d => exact (eventually_cofinite.mp ((op.mp hu).2.2.1 d hx)).countable
  exact co.preimage_of_injOn Fortissimo.some_injective.injOn

/-- A countable union of continuous images of the Fortissimo space. -/
theorem strategy : CoverGames.Wins .point .one .history X := by
  obtain ⟨g, hg⟩ := exists_surjective_nat T
  let q : I × ℕ → X := fun w ↦ (w.1, g w.2)
  have qc : Continuous q := continuous_prod_of_discrete_right.mpr fun n ↦ horizontal (g n)
  have qs : Function.Surjective q := by
    rintro ⟨i, t⟩
    obtain ⟨n, rfl⟩ := hg t
    exact ⟨(i, n), rfl⟩
  exact (CoverGames.prod_countable (Y := ℕ) CoverGames.fortissimo inferInstance).point_image qc qs

/-- The endpoint of an arm. -/
def tip (i : I) : X := (i, none)

theorem emb : IsClosedEmbedding (tip (A := A)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (horizontal none)
    (fun _ _ e ↦ congrArg Prod.fst e) ?_
  intro U hu
  have fin (i : I) (d : D) : (i, some d) ∉ tip '' U := by
    rintro ⟨j, _, e⟩
    have ee : (none : T) = some d := congrArg Prod.snd e
    cases ee
  refine isOpen_compl_iff.mp (op.mpr ⟨fun _ j _ ↦ fin j z, fun i _ d _ _ ↦ fin i d,
    fun d _ ↦ Eventually.of_forall fun i ↦ fin i d, fun i _ ↦ ⟨0, fun d _ ↦ fin i d⟩, ?_⟩)
  intro h
  have hp : pivot ∉ U := fun e ↦ h ⟨pivot, e, rfl⟩
  have hc := (Fortissimo.isClosed_iff.mp hu hp).image Fortissimo.some
  rw [Fortissimo.image_some_preimage_some hp] at hc
  refine mem_cocountable.mpr (hc.mono ?_)
  intro i hi
  by_contra hin
  apply hi
  rintro ⟨j, hj, e⟩
  exact hin ((show j = i from congrArg Prod.fst e) ▸ hj)

theorem not_analytic [Uncountable A] : ¬CompactlyAnalytic X := by
  have : CountableSetsClosed I := Fortissimo.countableSetsClosed
  intro h
  exact Fortissimo.not_countable (h.of_isClosedEmbedding emb).countable_of_countableSetsClosed

/-- K-analyticity detects the size of the label set exactly. -/
theorem analytic_iff : CompactlyAnalytic X ↔ Countable A := by
  refine ⟨fun h ↦ Fortissimo.countable_iff.mp ?_, fun _ ↦ ?_⟩
  · have : CountableSetsClosed I := Fortissimo.countableSetsClosed
    exact (h.of_isClosedEmbedding emb).countable_of_countableSetsClosed
  · have : Countable X := inferInstanceAs (Countable (I × T))
    have : SigmaCompactSpace X := isSigmaCompact_univ_iff.mp (by
      have h : (⋃ x : X, {x}) = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, rfl⟩
      rw [← h]
      exact isSigmaCompact_iUnion_of_isCompact (fun x : X ↦ {x}) (fun _ ↦ isCompact_singleton))
    exact CompactlyAnalytic.of_sigmaCompact

end

end TopologyByExample.FortissimoFence
