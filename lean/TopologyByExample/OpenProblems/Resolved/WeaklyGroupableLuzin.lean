/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import all TopologyByExample.OpenProblems.Resolved.GroupableCovers
import TopologyByExample.OpenProblems.Resolved.SumLuzinSelections
import TopologyByExample.Theorems.WeakGrouping

/-!
# Weak groupings of single selections under the continuum hypothesis

The Luzin set with controlled sums is Rothberger and ω-Menger under CH. Thus one
can select a large cover and then group it into finite intervals whose unions cover
each finite set arbitrarily late. The interval lemmas from the solution of TBE-OP-2609
normalize this grouping. The Luzin set fails ω-Rothberger, so the two selection
principles in TBE-OP-2164 are distinct under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.SumLuzinSelections

open SelectionPrinciples Opit2Ch01To17

private theorem uFinite {X : Type} [TopologicalSpace X]
    (h : SelectionUfin (openCovers X) (omegaCovers X)) :
    UFinite (openCovers X) (omegaCovers X) := by
  intro U hu hn
  obtain ⟨F, hf, hc⟩ := h U fun n ↦ ⟨hu n, hn n⟩
  refine ⟨fun n ↦ (hf n).1.toFinset, fun n ↦ ?_, ?_⟩
  · simpa only [Finite.coe_toFinset] using (hf n).2
  simpa only [Finite.coe_toFinset] using hc

/-- TBE-OP-2164 fails under the continuum hypothesis: the sum Luzin set satisfies
`S₁(Ω, 𝒪_{ω-gp})` but not `S₁(Ω, Ω)`. -/
theorem not_op2164_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬TsabanS1OmegaOmegaEqualsS1OmegaOmegaGroupable := by
  classical
  intro h
  apply SumLuzinSpace.not_omegaRothberger hCH
  apply omegaRothberger_of_selectionS1
  apply (h sumLuzinSet).mpr
  intro U hu
  have hr : Rothberger SumLuzinSpace := isRothbergerSpace (SumLuzinSpace.rothberger hCH)
  have hm := SumLuzinSpace.omegaMenger hCH
  obtain ⟨f, hf, hc, hl⟩ := hr.exists_large_selection hm.countable U hu
  refine ⟨f, hf, hc, ?_⟩
  have : Countable (range f) := (countable_range f).to_subtype
  have : Infinite (range f) :=
    ((hl (SumLuzinSpace.nonempty hCH).some).mono (sep_subset _ _)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ range f) := nonempty_equiv_of_countable
  let v : ℕ → Set SumLuzinSpace := Subtype.val ∘ e
  have hinj : Function.Injective v := Subtype.val_injective.comp e.injective
  have he : range v = range f := e.surjective.range_comp _ |>.trans Subtype.range_val
  have ho (n) : IsOpen (v n) := hc.isOpen _ (e n).property
  have hp (n) : v n ≠ univ := fun h ↦ hc.not_univ (h ▸ (show v n ∈ range f from (e n).property))
  have ht (x : SumLuzinSpace) (m : ℕ) : ∃ i ≥ m, x ∈ v i := by
    obtain ⟨w, ⟨hw, hx⟩, hn⟩ := (hl x).exists_notMem_finite ((finite_Iio m).image v)
    obtain ⟨i, rfl⟩ := he.symm.subset hw
    exact ⟨i, not_lt.mp fun hi ↦ hn ⟨i, hi, rfl⟩, hx⟩
  obtain ⟨a, ha, hits⟩ := (uFinite (selectionUfin hm)).exists_large_intervals v ho hp ht
  obtain ⟨b, hb, hb0, hcases⟩ := GroupableCovers.exists_regrouping ha hp
  obtain ⟨F, hF, hd, heq, hun⟩ := GroupableCovers.grouping hinj hb hb0
  refine ⟨F, fun n w hw ↦ he.subset (hF n w hw), hd, heq.trans he, ?_⟩
  simp only [hun]
  refine hcases.imp_right fun ⟨hne, N, hN⟩ ↦
    mem_omegaCovers_of_forall_finset_subset (forall_mem_range.mpr fun _ ↦
      isOpen_biUnion fun i _ ↦ ho i) (fun ⟨i, hi⟩ ↦ hne i hi) fun s ↦ ?_
  obtain ⟨i, hi, hs⟩ := hits s N
  obtain ⟨j, hj, hj'⟩ := hN i hi
  exact ⟨_, ⟨j, rfl⟩, by simpa only [hj, hj'] using hs⟩

end TopologyByExample.OpenProblems.Resolved.SumLuzinSelections
