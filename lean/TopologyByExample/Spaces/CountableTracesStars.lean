/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableTraces
public import TopologyByExample.Theorems.LocallyCountableStars
public import TopologyByExample.Theorems.StarClosedSets

/-!
# A star obstruction for countably supported traces

Take one added point supported on each column. The resulting closed
discrete family admits a disjoint open expansion. In a locally countable
space this rules out star-Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.CountableTraces

open KatetovExtension StarCover

theorem submaximal : SubmaximalSpace Space := by
  intro A ha
  have hc : IsClosed ((range (base : Ground → KatetovExtension Ground))ᶜ) :=
    embedding.isOpen_range.isClosed_compl
  rw [← isClosed_compl_iff]
  refine isClosed_of_subset_discrete_closed ?_
    (discrete_remainder.preimage continuous_subtypeVal.continuousOn Subtype.val_injective)
    (hc.preimage continuous_subtypeVal)
  rintro y hy ⟨x, hx⟩
  have he : old x = y := Subtype.ext hx
  exact hy (he ▸ ha.mem_of_isOpen_singleton (old_open x))

private def column (r : ℝ) (n : ℕ) : Ground := WithTopology.toTopology ⊥ (r, n)

private theorem same_column {r s : ℝ} {x : Ground} (hr : x ∈ range (column r))
    (hs : x ∈ range (column s)) : r = s := by
  obtain ⟨i, rfl⟩ := hr
  obtain ⟨j, he⟩ := hs
  exact congrArg (fun y : Ground ↦ y.ofTopology.1) he.symm

theorem not_starLindelof : ¬ StarLindelof Space := by
  intro h
  have := locallyCountable
  have hstar := h.strongly_of_locallyCountable
  have hi (r) : Injective (column r) :=
    fun _ _ he ↦ congrArg (fun y : Ground ↦ y.ofTopology.2) he
  choose p hp using fun r ↦ tip_of_injection _ (hi r)
  let f (r : ℝ) : Space := ⟨added (p r), tip_supported (hp r) (countable_range _)⟩
  have he (r s) (h : p r = p s) : r = s := by
    have hs : range (column r) ∈ (p s).sets := h ▸ hp r
    obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem
      (inter_mem ((p s).mem_iff.mp hs).2 ((p s).mem_iff.mp (hp s)).2)
    exact same_column hx hy
  have hf : Injective f := fun r s h ↦ he r s (added.inj (congrArg Subtype.val h))
  let U (r : ℝ) : Set Space := Subtype.val ⁻¹' insert (added (p r)) (base '' range (column r))
  have hu (r) : IsOpen (U r) := (open_insert (hp r)).preimage continuous_subtypeVal
  let T : Set (KatetovExtension Ground) := (range base)ᶜ
  have hc : IsClosed T := embedding.isOpen_range.isClosed_compl
  have hd : IsDiscrete T := discrete_remainder
  obtain ⟨A, ha, hit⟩ := PointStar.hit_discrete (b := .countable) hstar
    (hc.preimage continuous_subtypeVal)
    (hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective)
    hf (fun r ↦ by simp [f, T]) U hu (fun r ↦ mem_insert _ _)
  choose g hg hm using hit
  have hg' : Injective g := by
    intro r s h
    have hs : g r ∈ U s := h.symm ▸ hm s
    have hr := hm r
    cases eq : (g r).val with
    | added q =>
      have h1 : q = p r := by simpa [U, eq] using hr
      have h2 : q = p s := by simpa [U, eq] using hs
      exact he r s (h1.symm.trans h2)
    | base x =>
      exact same_column (x := x) (by simpa [U, eq] using hr) (by simpa [U, eq] using hs)
  exact not_countable (countable_univ_iff.mp (((show A.Countable from ha).preimage hg').mono
    fun r _ ↦ hg r))

end TopologyByExample.CountableTraces
