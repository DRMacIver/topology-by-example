/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.TinyBundle006

/-!
# Single selections from Borel covers

Group countable Borel covers into infinite blocks, and within each block
take all finite unions using at most one set from any given cover. Unless
one such union already covers the space, the block families are countable
Borel ω-covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.BorelPowers

open SpmAndArxivSurveys OmegaRothberger

variable {X : Type} [TopologicalSpace X]

/-- The Borel sets defined by the closure clauses form the Borel σ-algebra. -/
public theorem borel_iff {U : Set X} : IsBorelSet U ↔ @MeasurableSet X (borel X) U := by
  constructor
  · intro h
    let := borel X
    have : BorelSpace X := ⟨rfl⟩
    exact h {V | MeasurableSet V} (fun _ ho ↦ ho.measurableSet) (fun A (hc : MeasurableSet A) ↦
      hc.compl)
      (fun g hu ↦ MeasurableSet.iUnion (f := g) hu)
  intro h S ho hc hu
  let M : MeasurableSpace X := {
    MeasurableSet' := fun V ↦ V ∈ S
    measurableSet_empty := ho _ isOpen_empty
    measurableSet_compl := hc
    measurableSet_iUnion := hu }
  have hle : borel X ≤ M := MeasurableSpace.generateFrom_le fun V hv ↦ ho V hv
  exact hle U h

omit [TopologicalSpace X] in
private theorem block_countable {A : ℕ → Set (Set X)} (ha : ∀ n, (A n).Countable) (n : ℕ) :
    (blockFamily A n).Countable := by
  have h := countable_ofPred_finite_subset (countable_iUnion ha)
  apply (h.image (fun S ↦ ⋃₀ S)).mono
  rintro _ ⟨U, hu, F, rfl⟩
  refine ⟨U '' (F : Set ℕ), ⟨F.finite_toSet.image _, ?_⟩, ?_⟩
  · rintro _ ⟨j, _, rfl⟩
    exact mem_iUnion.mpr ⟨_, hu j⟩
  ext x
  simp

private theorem block_borel {A : ℕ → Set (Set X)} (ha : ∀ n, A n ∈ borelCovers X)
    {n : ℕ} {W : Set X} (hw : W ∈ blockFamily A n) : IsBorelSet W := by
  obtain ⟨U, hu, F, rfl⟩ := hw
  let := borel X
  exact borel_iff.mpr (MeasurableSet.biUnion F.countable_toSet
    fun j _ ↦ borel_iff.mp ((ha _).2.2 _ (hu j)))

private theorem select_blocks {Y : Type} {A : ℕ → Set (Set Y)} (ha : ∀ n, IsCover (A n))
    (h : (∀ n, IsOmegaCover (blockFamily A n)) →
      ∃ W : ℕ → Set Y, (∀ n, W n ∈ blockFamily A n) ∧ IsCover (range W)) :
    ∃ V : ℕ → Set Y, (∀ n, V n ∈ A n) ∧ IsCover (range V) := by
  let : TopologicalSpace Y := ⊥
  have aux (n) : IsOpenCover (A n) := ⟨ha n, fun _ _ ↦ trivial⟩
  by_cases hfull : ∃ n, univ ∈ blockFamily A n
  · obtain ⟨n, hn⟩ := hfull
    obtain ⟨V, hv, hc⟩ := exists_selection_of_univ_block aux hn
    exact ⟨V, hv, hc.toIsCover⟩
  obtain ⟨W, hw, hc⟩ := h fun n ↦ (block_isOmega aux n (fun hn ↦ hfull ⟨n, hn⟩)).2
  choose U hu F hf using hw
  have hall (x) : ∃ n j, x ∈ U n j := by
    obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hc.covers x
    rw [hf n] at hx
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp hx
    exact ⟨n, j, hj⟩
  obtain ⟨V, hv, hc'⟩ := exists_selection_of_blocks aux U hu hall
  exact ⟨V, hv, hc'.toIsCover⟩

/-- A sequence of countable Borel ω-covers suffices for the ordinary Borel
selection principle. -/
public theorem ordinary_of_omega (h : SelectionS1 (borelOmegaCovers X) (borelOmegaCovers X)) :
    SelectionS1 (borelCovers X) (borelCovers X) := by
  intro A ha
  have step : ∃ V : ℕ → Set X, (∀ n, V n ∈ A n) ∧ IsCover (range V) := by
    apply select_blocks fun n ↦ (ha n).1
    intro hb
    have hall (n) : blockFamily A n ∈ borelOmegaCovers X :=
      ⟨hb n, block_countable (fun i ↦ (ha i).2.1) n, fun _ hw ↦ block_borel ha hw⟩
    obtain ⟨W, hw, hc⟩ := h _ hall
    exact ⟨W, hw, hc.1.toIsCover⟩
  obtain ⟨V, hv, hc⟩ := step
  refine ⟨V, hv, hc, countable_range _, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (ha n).2.2 _ (hv n)

end TopologyByExample.OpenProblems.Resolved.BorelPowers
