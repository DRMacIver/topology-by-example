/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalLimits
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF

/-!
# A Stonean compactum without a small diagonal

Each coordinate flip on the product probability space acts on the Stone
space of the measure algebra. The images of a fixed point are all distinct,
but only countably many of them can leave any given basic neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology MeasureTheory

namespace TopologyByExample.MeasureAlgebraTwoToC

open Classical in
private def bit (i j : Idx) (b : Bool) : Bool := if j = i then !b else b

private def flipAt (i : Idx) (ω : Ω) (j : Idx) : Bool := bit i j (ω j)

private theorem measurable_bit (i j : Idx) : Measurable (bit i j) :=
  measurable_of_countable _

private theorem preserves (i : Idx) : MeasurePreserving (flipAt i) μ μ := by
  refine ⟨measurable_pi_iff.mpr fun j ↦ (measurable_bit i j).comp (measurable_pi_apply j), ?_⟩
  unfold μ flipAt
  rw [Measure.infinitePi_map_pi _ (measurable_bit i)]
  congr 1
  funext j
  have hm := measurable_bit i j
  rw [coin, Measure.map_add _ _ hm, Measure.map_smul _ hm.aemeasurable,
    Measure.map_smul _ hm.aemeasurable, Measure.map_dirac, Measure.map_dirac]
  by_cases hj : j = i
  · simp [bit, hj, add_comm]
  simp [bit, hj]

@[instance_reducible] private def stable : MeasurableSpace Ω where
  MeasurableSet' E := {i : Idx | flipAt i ⁻¹' E ≠ E}.Countable
  measurableSet_empty := by simp
  measurableSet_compl E h := by
    apply h.mono
    intro i hi he
    apply hi
    rw [preimage_compl, he]
  measurableSet_iUnion f h := by
    refine (countable_iUnion h).mono fun i hi ↦ ?_
    by_contra hn
    apply hi
    rw [preimage_iUnion]
    exact iUnion_congr fun n ↦ by
      by_contra he
      exact hn (mem_iUnion.mpr ⟨n, he⟩)

private theorem countable_changes {E : Set Ω} (hE : MeasurableSet E) :
    {i : Idx | flipAt i ⁻¹' E ≠ E}.Countable := by
  suffices MeasurableSpace.pi (X := fun _ : Idx ↦ Bool) ≤ stable from this E hE
  refine iSup_le fun j A hA ↦ ?_
  obtain ⟨B, _, rfl⟩ := hA
  refine (countable_singleton j).mono fun i hi ↦ ?_
  by_contra hn
  apply hi
  ext ω
  simp [flipAt, bit, show j ≠ i from Ne.symm hn]

private def pull (i : Idx) : MeasureAlg → MeasureAlg :=
  Quotient.lift (fun a ↦ MeasureAlg.mk (flipAt i ⁻¹' a.val)
    (a.property.preimage (preserves i).measurable))
    fun a b hab ↦ Quotient.sound ((preserves i).quasiMeasurePreserving.ae
      (p := fun x ↦ x ∈ a.val ↔ x ∈ b.val) hab)

private def move (φ : Space) (i : Idx) : Space :=
  ⟨φ.val ∘ pull i, φ.property.1, φ.property.2.1,
    fun a b ↦ Quotient.inductionOn₂ a b fun x y ↦
      φ.property.2.2.1 (pull i (Quotient.mk aeSetoid x)) (pull i (Quotient.mk aeSetoid y)),
    fun a b ↦ Quotient.inductionOn₂ a b fun x y ↦
      φ.property.2.2.2.1 (pull i (Quotient.mk aeSetoid x)) (pull i (Quotient.mk aeSetoid y)),
    fun a ↦ Quotient.inductionOn a fun x ↦
      φ.property.2.2.2.2 (pull i (Quotient.mk aeSetoid x))⟩

private theorem move_tendsto (φ : Space) : Tendsto (move φ) cocountable (𝓝 φ) := by
  refine IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun a ↦ ?_)
  induction a using Quotient.inductionOn with
  | h a =>
    refine tendsto_const_nhds.congr' (mem_cocountable.mpr ?_)
    apply (countable_changes a.property).mono
    intro i hi he
    apply hi
    change φ.val (Quotient.mk aeSetoid a) = φ.val (pull i _)
    apply congrArg φ.val
    exact Quotient.sound (show a.val =ᵐ[μ] flipAt i ⁻¹' a.val from
      Eventually.of_forall fun ω ↦ by rw [he])

private theorem move_injective (φ : Space) : Injective (move φ) := by
  intro i j he
  by_contra hn
  let a := MeasureAlg.mk (cyl i) (measurableSet_cyl i)
  have h₁ : pull i a = MeasureAlg.compl a := Quotient.sound
    (show flipAt i ⁻¹' cyl i =ᵐ[μ] (cyl i)ᶜ from Eventually.of_forall fun ω ↦ by
      simp [flipAt, bit, cyl])
  have h₂ : pull j a = a := Quotient.sound
    (show flipAt j ⁻¹' cyl i =ᵐ[μ] cyl i from Eventually.of_forall fun ω ↦ by
      simp [flipAt, bit, cyl, hn])
  have hφ : φ.val (pull i a) = φ.val (pull j a) := congrFun (congrArg Subtype.val he) a
  rw [h₁, h₂, φ.property.2.2.2.2] at hφ
  exact Bool.not_ne_self _ hφ

/-- The coordinate flips give uncountably many points converging along
the cocountable filter. -/
theorem not_smallDiagonal : ¬ SmallDiagonal Space := by
  intro h
  obtain ⟨φ⟩ := nonempty
  have : Countable Idx := SmallDiagonal.countable_of_tendsto h (move_tendsto φ)
    (move_injective φ)
  exact not_countable (Function.Injective.countable (f := fun x : ℝ ↦ ({x} : Idx))
    fun _ _ he ↦ singleton_injective he)

end TopologyByExample.MeasureAlgebraTwoToC
