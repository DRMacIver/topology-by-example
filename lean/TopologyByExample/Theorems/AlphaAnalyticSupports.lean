/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSupports
public import TopologyByExample.Theorems.AlphaControl.Descriptive
public import TopologyByExample.Theorems.AlphaRamseyCodes
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# Definability on the single support where a selection is needed

Adding a first entry equal to the limit changes the code for convergent
sets by a continuous preimage. This lets the Ramsey argument use just
the given support, with no definability required at other points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

private theorem adjoin :
    let D := insert x (range f)
    let y : ↥D := ⟨x, mem_insert _ _⟩
    ∃ e : ℕ → D, Surjective e ∧ TallIdeal.codes (convergingFamily y e) =
      (fun z : ℕ → Bool ↦ fun i ↦ z (i + 1)) ⁻¹' TallIdeal.codes (convergingFamily x f) := by
  intro D y
  let e (i : ℕ) := Nat.casesOn (motive := fun _ ↦ ↥D) i y
    (fun n ↦ ⟨f n, mem_insert_of_mem _ (mem_range_self n)⟩)
  refine ⟨e, ?_, ?_⟩
  · rintro ⟨z, hz⟩
    rcases mem_insert_iff.mp hz with rfl | ⟨n, rfl⟩
    · exact ⟨0, rfl⟩
    exact ⟨n + 1, rfl⟩
  ext z
  let w (i) := z (i + 1)
  change Converges y (e '' decode z) ↔ Converges x (f '' decode w)
  rw [← converges_image_iff IsEmbedding.subtypeVal (show y.val = x from rfl)]
  constructor
  · exact fun h ↦ h.subset (by
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨_, ⟨n + 1, hn, rfl⟩, rfl⟩)
  intro h U hu
  refine (h U hu).subset ?_
  rintro _ ⟨⟨_, ⟨i, hi, rfl⟩, rfl⟩, hn⟩
  cases i with
  | zero => exact (hn (mem_of_mem_nhds hu)).elim
  | succ n => exact ⟨⟨n, hi, rfl⟩, hn⟩

/-- Analytic or coanalytic convergence suffices to upgrade α₄ to α₃ on
one support. The enumeration is allowed to repeat values or omit x. -/
theorem SelectsOn.three_of_analytic_codes (h : SelectsOn .four x (range f))
    (ha : AnalyticSet (codes (convergingFamily x f)) ∨
      AnalyticSet (codes (convergingFamily x f))ᶜ) : SelectsOn .three x (range f) := by
  let D := insert x (range f)
  let y : ↥D := ⟨x, mem_insert _ _⟩
  obtain ⟨e, he, ht⟩ := adjoin (x := x) (f := f)
  have : PolishSpace (ℕ → Bool) := {}
  have hc : Continuous (fun z : ℕ → Bool ↦ fun i ↦ z (i + 1)) :=
    continuous_pi fun i ↦ continuous_apply (i + 1)
  have hb : AnalyticSet (convergentSequences y e) ∨
      AnalyticSet (convergentSequences y e)ᶜ := by
    rw [analytic_sequences_iff, analytic_compl_sequences_iff, ht, ← preimage_compl]
    exact ha.imp (fun h ↦ h.preimage hc) fun h ↦ h.preimage hc
  exact selectsOn_iff_subspace.mpr ((selectsOn_iff_subspace.mp h).three_of_pairColor
    fun _ _ _ ↦ baireMeasurableSet_pairColor hb fun _ _ ↦ he _)

/-- A Polish family of negative tests makes convergence coanalytic. -/
theorem TestedBy.analytic_compl_codes {P : Type*} [TopologicalSpace P] [PolishSpace P]
    {B : P → Set X} (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) :
    AnalyticSet (codes (convergingFamily x f))ᶜ :=
  (analytic_compl_sequences_iff x f).mp (hb.analytic_compl_sequences ho)

end TopologyByExample.Alpha
