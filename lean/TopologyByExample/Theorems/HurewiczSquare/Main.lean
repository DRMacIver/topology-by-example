/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ContinuousSelections
public import TopologyByExample.Operators.ConsolidatedPart01
public import Mathlib.Topology.Instances.CantorSet
public import TopologyByExample.Theorems.HurewiczSquare.Covers
public import TopologyByExample.Theorems.HurewiczSquare.Targets
public import TopologyByExample.Theorems.HurewiczSquare.Haar

/-!
# A Hurewicz set whose square is Menger and fails the Hurewicz property

Under CH choose two tagged sets of binary sequences. Their union meets each Borel null
set countably and its square is Menger. Their sums include a family whose gap lengths
are unbounded in Baire space, so the square fails the Hurewicz property. Encoding the
tag as the first Cantor coordinate gives a set of reals.

## Main results

* `TopologyByExample.HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz`: under CH
  there is a Hurewicz set of reals whose square is Menger but not Hurewicz.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.SelectionPrinciples TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.HurewiczSquare

/-- Embed the tagged space into the real Cantor set and transfer the three covering properties. -/
theorem exists_real_witness (X : Set (Bool × (ℕ → Bool)))
    (hB : ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f))
    (hM : Menger (X × X)) (hn : ¬ Hurewicz (X × X)) :
    ∃ S : Set ℝ, Hurewicz S ∧ Menger (S × S) ∧ ¬ Hurewicz (S × S) := by
  classical
  let enc (y : Bool × (ℕ → Bool)) : ℕ → Bool := Nat.rec y.1 (fun n _ ↦ y.2 n)
  have hec : Continuous enc := by
    apply continuous_pi
    rintro (_|i)
    · exact continuous_fst
    · exact (continuous_apply i).comp continuous_snd
  have hei : Function.Injective enc := by
    intro p q hpq
    exact Prod.ext (congrFun hpq 0) (funext fun n ↦ congrFun hpq (n+1))
  let b := (hec.isClosedEmbedding hei).isEmbedding.comp
    (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ X))
  let j : X → ℝ := ((↑) : cantorSet → ℝ) ∘ cantorSetHomeomorphNatToBool.symm ∘ enc ∘ Subtype.val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp
    (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp b)
  let S := range j
  let e : X ≃ₜ S := hj.toHomeomorph
  let p := e.prodCongr e
  let : ZeroDimensionalSpace (ℕ → Bool) :=
    (zeroDimensionalSpace_pi_nat_iff (X := Bool)).mpr inferInstance
  let : ZeroDimensionalSpace X := zeroDimensionalSpace_of_isInducing b.isInducing
  let : ZeroDimensionalSpace S := zeroDimensionalSpace_of_isInducing
    (b.isInducing.comp e.symm.isInducing)
  refine ⟨S, ?_, ?_, fun hs ↦ hn ?_⟩
  · apply hurewicz_of_continuous_images_bounded
    intro f hf
    simpa only [e.surjective.range_comp] using hB (f ∘ e) (hf.comp e.continuous)
  · apply menger_of_continuous_images_not_dominating
    intro f hf
    have h := hM.not_isDominating_range (hf.comp p.continuous)
    rwa [p.surjective.range_comp] at h
  · apply hurewicz_of_continuous_images_bounded
    intro f hf
    have h := hs.isEventuallyBounded_range (hf.comp p.symm.continuous)
    rwa [p.symm.surjective.range_comp] at h

end TopologyByExample.HurewiczSquare

open Set Filter MeasureTheory Topology Function Cardinal
open scoped Cardinal
namespace TopologyByExample.HurewiczSquare

open SelectionPrinciples CardinalCharacteristics ScaleSets
private theorem finish_of_laws
    (law : ∀ S : Set BinarySeq, S ⊆ infiniteSupport →
      ∃ (μ : Measure TaggedSeq) (ν : Measure BinarySeq), IsFiniteMeasure μ ∧
        IsFiniteMeasure ν ∧ NeZero ν ∧ FullPairs μ ν (drawPair S) allowedPairs ∧
        (∀ d, Tendsto (fun z ↦ (drawPair S d z).1) (ae ν) (ae μ)) ∧
        (∀ d, Tendsto (fun z ↦ (drawPair S d z).2) (ae ν) (ae μ))) :
    continuum.{0} = aleph 1 →
      ∃ S : Set ℝ, Hurewicz S ∧ Menger (S × S) ∧ ¬ Hurewicz (S × S) := by
  classical
  intro hCH
  obtain ⟨S, hs, hM, hu⟩ := exists_menger_unbounded_gap
  have hne : S.Nonempty := by
    by_contra! he
    exact hu ⟨fun _ ↦ 0, by simp [he]⟩
  let : Nonempty S := hne.to_subtype
  have hcard : #S ≤ 𝔠 := calc
    #S ≤ #(ℕ → Bool) := mk_le_of_injective (Subtype.val_injective (p := fun x ↦ x ∈ S))
    _ = 𝔠 := by simp
  obtain ⟨μ, ν, hμ, hν, hn, hlarge, hfst, hsnd⟩ := law S hs
  let := hμ
  let := hν
  let := hn
  have hedge : Continuous (Function.uncurry (drawPair S)) := by
    apply Continuous.prodMk
    · exact continuous_const.prodMk continuous_snd
    · refine continuous_const.prodMk (continuous_pi fun n ↦ ?_)
      have hp : Continuous (fun x : S × BinarySeq ↦ (x.2 n, x.1.val n)) :=
        ((continuous_apply n).comp continuous_snd).prodMk
          (((continuous_apply n).comp continuous_subtypeVal).comp continuous_fst)
      exact (continuous_of_discreteTopology (f := fun p : Bool × Bool ↦ Bool.xor p.1 p.2)).comp hp
  obtain ⟨X, hb, hM', hreal, hbase⟩ :=
    construct hCH hcard allowedPairs hlarge hM hedge hfst hsnd
  apply exists_real_witness X hb hM'
  apply not_hurewicz_square_of_target_sums hu
  · intro a b ha hb
    exact (hbase _ ha _ hb).resolve_left Bool.false_ne_true
  · intro d hd
    obtain ⟨z, h1, h2⟩ := hreal ⟨d, hd⟩
    exact ⟨z, fun n ↦ Bool.xor (z n) (d n), h1, h2, by funext n; simp⟩

/-- Under CH there is a Hurewicz set of reals whose square is Menger but not Hurewicz. -/
theorem exists_hurewicz_set_menger_square_not_hurewicz (hCH : continuum.{0} = aleph 1) :
    ∃ S : Set ℝ, Hurewicz S ∧ Menger (S × S) ∧ ¬ Hurewicz (S × S) :=
  finish_of_laws exists_sampling_laws hCH

end TopologyByExample.HurewiczSquare
