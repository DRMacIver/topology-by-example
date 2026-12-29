/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Hulls
public import TopologyByExample.Forcing.NoNewReals.Complete
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.LadderRows.HeightModel
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Cutting submodels down to one fixed ambient set

The hull operation on subsets of an ambient set can be put into an elementary submodel as
one parameter. Its intersection with the ambient set is then closed under this operation by
finite character. This makes the required property of the intersection definable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H J K A R θ g : ZFSet.{u}}

/-- A parameter guaranteeing closure under the chosen Skolem hull operation. -/
theorem hull_parameter (ha : A ∈ V) (hr : R ∈ V) (hw : IsStrictWellOrder A R) :
    ∃ F ∈ V, ∀ θ K, Model V θ K → F ∈ K → powersetIn V A ∈ K →
      K ∩ A = skolemHull A R (K ∩ A) := by
  have hp := powersetIn_mem ha
  obtain ⟨F, hF, hf, he⟩ := exists_selector_of_definable hp hp (definable2_skolemHull ha hr)
    fun X hx ↦ ⟨_, (mem_powersetIn ha).mpr
      ⟨skolemHull_mem ha hr ((mem_powersetIn ha).mp hx).1, skolemHull_subset_ambient⟩, rfl⟩
  refine ⟨F, hF, ?_⟩
  intro θ K hm hfK hpK
  have hs : K ∩ A ⊆ A := fun _ hx ↦ (ZFSet.mem_inter.mp hx).2
  ext x
  refine ⟨fun hx ↦ skolemHull_subset_base hs hx, fun hx ↦ ZFSet.mem_inter.mpr
    ⟨?_, skolemHull_subset_ambient hx⟩⟩
  have h0 (X : ZFSet.{u}) : X ∪ ∅ = X := ZFSet.ext fun _ ↦ by simp
  rw [← h0 (K ∩ A)] at hx
  obtain ⟨s, hs', hxs⟩ := skolemHull_finite_char hs (ZFSet.empty_subset _) x hx
  rw [h0] at hxs
  have hsk : ran s ⊆ K ∩ A := by
    obtain ⟨_, _, h⟩ := mem_finSeqs.mp hs'
    intro y hy
    obtain ⟨_, h'⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (h.1 h')).2
  have hsa : ran s ⊆ A := fun _ h ↦ hs (hsk h)
  have ht := finite_ran_of_mem_finSeqs hs'
  have hK : ran s ∈ K := hm.finite_mem hfK ht fun _ h ↦ (ZFSet.mem_inter.mp (hsk h)).1
  have hV := hm.trans hK
  have hsp := (mem_powersetIn ha).mpr ⟨hV, hsa⟩
  have hfa := apply_in hm hfK hf hpK hK hsp
  rw [he _ hsp] at hfa
  exact hm.countable_subset hfa
    (isCountableIn_skolemHull ha hr hV hsa hw (isCountableIn_of_finite hV ht)) hxs

theorem Good.cut (h : Good V H J K g) (ho : aleph1In V ⊆ A) : Good V H J (K ∩ A) g := by
  have he : Model.height V (K ∩ A) = Model.height V K := by
    ext x
    simp only [Model.height, ZFSet.mem_inter]
    exact ⟨fun ⟨⟨hx, _⟩, hi⟩ ↦ ⟨hx, hi⟩, fun ⟨hx, hi⟩ ↦ ⟨⟨hx, ho hi⟩, hi⟩⟩
  intro R hr
  rw [he]
  exact h _ (ZFSet.mem_inter.mp hr).1

theorem definable2_good (hh : H ∈ V) (hj : J ∈ V) : Definable2 V (Good V H J) := by
  unfold Good Model.height
  zfdef [definable_tested hh hj]

end TopologyByExample.Forcing.SplittingLimit
