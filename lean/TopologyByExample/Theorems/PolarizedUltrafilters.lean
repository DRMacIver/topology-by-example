/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedBasic
import Mathlib.Order.Filter.Ultrafilter.Basic
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Two iterated limits of a coloring

Choose large row and column families on which each finite set of constraints
from the opposite family still leaves an ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X] {U V : Set (Set X)} {k : ℕ}

private theorem cones (hu : Covers .omega U) :
    ∃ p : Ultrafilter (Set X), (∀ᶠ u in p, u ∈ U) ∧
      ∀ F : Set X, F.Finite → ∀ᶠ u in p, F ⊆ u := by
  classical
  choose f hf hs using fun F : Finset X ↦ hu _ F.finite_toSet
  refine ⟨(Ultrafilter.of atTop).map f, ?_, ?_⟩
  · change ∀ᶠ G in Ultrafilter.of (atTop : Filter (Finset X)), f G ∈ U
    exact Eventually.of_forall hf
  · intro F hF
    change ∀ᶠ G in Ultrafilter.of (atTop : Filter (Finset X)), F ⊆ f G
    apply Eventually.filter_mono (Ultrafilter.of_le atTop)
    filter_upwards [eventually_ge_atTop hF.toFinset] with G hG
    exact fun _ hx ↦ hs G (hG (hF.mem_toFinset.mpr hx))

omit [TopologicalSpace X] in
private theorem iterated (p q : Ultrafilter (Set X)) (c : Set X → Set X → Fin k) :
    ∃ a, ∀ᶠ u in p, ∀ᶠ v in q, c u v = a := by
  apply Ultrafilter.eventually_exists_iff.mp
  refine Eventually.of_forall fun u ↦ Ultrafilter.eventually_exists_iff.mp ?_
  exact Eventually.of_forall fun v ↦ ⟨_, rfl⟩

/-- Pick colors and subfamilies such that the admissible moves against any
finite part of the opposite subfamily form an ω-cover. -/
theorem retain (hu : Covers .omega U) (hv : Covers .omega V) (c : Set X → Set X → Fin k) :
    ∃ (A B : Set (Set X)) (a b : Fin k), A ⊆ U ∧ B ⊆ V ∧
      (∀ S ⊆ B, S.Finite → Covers .omega {u ∈ A | ∀ v ∈ S, c u v = b}) ∧
      (∀ S ⊆ A, S.Finite → Covers .omega {v ∈ B | ∀ u ∈ S, c u v = a}) := by
  obtain ⟨p, hp, hpc⟩ := cones hu
  obtain ⟨q, hq, hqc⟩ := cones hv
  obtain ⟨a, ha⟩ := iterated p q c
  obtain ⟨b, hb⟩ := iterated q p (fun v u ↦ c u v)
  let A := {u ∈ U | ∀ᶠ v in q, c u v = a}
  let B := {v ∈ V | ∀ᶠ u in p, c u v = b}
  refine ⟨A, B, a, b, fun _ h ↦ h.1, fun _ h ↦ h.1, ?_, ?_⟩
  · intro S hs hf F hF
    have hc : ∀ᶠ u in p, ∀ v ∈ S, c u v = b :=
      hf.eventually_all.mpr fun _ hv' ↦ (hs hv').2
    obtain ⟨u, hm, h⟩ := (((hp.and ha).and hc).and (hpc F hF)).exists
    exact ⟨u, hm, h⟩
  · intro S hs hf F hF
    have hc : ∀ᶠ v in q, ∀ u ∈ S, c u v = a :=
      hf.eventually_all.mpr fun _ hu' ↦ (hs hu').2
    obtain ⟨v, hm, h⟩ := (((hq.and hb).and hc).and (hqc F hF)).exists
    exact ⟨v, hm, h⟩

end TopologyByExample.PolarizedCovers
