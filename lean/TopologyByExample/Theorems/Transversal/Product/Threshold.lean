/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.AllRows
public import TopologyByExample.Theorems.Transversal.Product.Small
import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaJoins.Refinements

/-!
# The exact product threshold for capture on every row

Once the full hypothesis gives a cofinite part of every row, the
bounding number alone controls products. There is no need to choose
a common infinite subsequence of the rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

open Cardinal hiding univ
open CardinalCharacteristics

variable {I : Type} {X : Type*} [TopologicalSpace X] {x : X} {T : I → TopologicalSpace X}

/-- Below the bounding number one can capture every row simultaneously. -/
theorem allRowsAt_joint (h : JointConvergence x T) (hi : #I < boundingNumber)
    (ha : ∀ i, @AllRowsAt X (T i) x) : AllRowsAt x := by
  intro s hs ht
  suffices univ ∈ rowIdeal .cofinite x s by
    obtain ⟨A, hu, he⟩ := this
    exact ⟨A, hu, fun i ↦ he i (mem_univ i)⟩
  rw [h.cofinite hi (fun n ↦ (hs n).1)]
  refine mem_iInter.mpr fun i ↦ ?_
  have hr := h.rows hs i
  have hh := h.hasFull ht i
  let := T i
  obtain ⟨A, hu, he⟩ := ha i s hr hh
  exact ⟨A, hu, fun n _ ↦ he n⟩

private theorem in_coordinate {Z : Type*} [t : TopologicalSpace Z] {p : X → Z}
    {s : ℕ → Set X} (h : AllRowsAt (p x))
    (hp : Continuous p) (hs : Rows x s) (ht : HasFull x s) :
    ∃ A, (∀ U ∈ 𝓝 (p x), (A \ p ⁻¹' U).Finite) ∧ Captures s A .one := by
  have hi : @IsInducing X Z (.induced p t) t p := .induced _
  have hr : @Rows X (.induced p t) x s := fun i ↦
    ⟨(hs i).1, (hs i).2.1, (hs i).2.2.induced_of_continuous hp⟩
  have hm : @HasFull X (.induced p t) x s := by
    intro v hsub hin
    obtain ⟨A, ha, he⟩ := ht v hsub hin
    exact ⟨A, ha.induced_of_continuous hp, he⟩
  let := induced p t
  obtain ⟨A, ha, hc⟩ := h.of_inducing hi s hr hm
  exact ⟨A, fun _ hu ↦ ha _ (hi.continuous.continuousAt hu), hc⟩

theorem AllRowsAt.prod {Z : Type*} [TopologicalSpace Z] {z : Z}
    (hx : AllRowsAt x) (hz : AllRowsAt z) : AllRowsAt (x, z) := by
  intro s hs ht
  obtain ⟨A, ha, hA⟩ := in_coordinate (x := (x, z)) hx continuous_fst hs ht
  obtain ⟨B, hb, hB⟩ := in_coordinate (x := (x, z)) hz continuous_snd hs ht
  refine ⟨_, converges_prod_inter ha hb, fun i ↦ ?_⟩
  rw [Set.sdiff_inter]
  exact (hA i).union (hB i)

variable {Y : I → Type*} [t : ∀ i, TopologicalSpace (Y i)]

/-- Only the non-indiscrete factors need to be counted. -/
theorem allRowsAt_pi (x : ∀ i, Y i)
    (hi : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (ha : ∀ i, AllRowsAt (x i)) : AllRowsAt x := by
  let R := {i : I | NontrivialTopology (Y i)}
  let S (i : I) := induced (eval i : (∀ j, Y j) → Y i) (t i)
  have hj : JointConvergence x S := jointConvergence_iInf x S
  have he (i : I) : @IsInducing (∀ j, Y j) (Y i) (S i) (t i) (eval i) := .induced _
  have h : JointConvergence x (fun i : R ↦ S i) := by
    intro A
    refine ⟨fun h i ↦ (hj _).mp h i, fun h ↦ converges_pi ?_⟩
    intro i U hu
    rcases TopologicalSpace.indiscrete_or_nontrivial (Y i) with ht | ht
    · rw [IndiscreteTopology.nhds_eq, mem_top] at hu
      subst U
      simp
    let := S i
    exact h ⟨i, ht⟩ _ ((he i).continuous.continuousAt hu)
  refine allRowsAt_joint h hi fun i ↦ ?_
  let := S i
  exact (ha i).of_inducing (he i)

/-- In nonempty products of spaces with cofinite capture in every row,
even the ordinary full dichotomy detects the precise threshold. -/
theorem full_pi_iff_of_allRows [Nonempty (∀ i, Y i)]
    (ha : ∀ i, ∀ y : Y i, AllRowsAt y) :
    FullTransversalDichotomy (∀ i, Y i) ↔
      #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  ⟨fun h ↦ lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).1 h,
    fun hi ↦ ⟨fun x ↦ (allRowsAt_pi x hi (fun i ↦ ha i _)).unrestricted.fullAt⟩⟩

/-- In this class the full hypothesis captures every row in the product
as soon as the ordinary full dichotomy holds there. -/
theorem allRows_pi_iff [Nonempty (∀ i, Y i)] :
    (∀ x : ∀ i, Y i, AllRowsAt x) ↔
      (∀ i, ∀ y : Y i, AllRowsAt y) ∧ #{i : I | NontrivialTopology (Y i)} < boundingNumber := by
  refine ⟨fun h ↦ ⟨fun i y ↦ ?_, lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).1
      ⟨fun x ↦ (h x).unrestricted.fullAt⟩⟩,
    fun h x ↦ allRowsAt_pi x h.2 fun i ↦ h.1 i _⟩
  classical
  let e := Homeomorph.piSplitAt i Y
  obtain ⟨z⟩ := ‹Nonempty (∀ i, Y i)›
  exact (h _).of_inducing (e.symm.isEmbedding.comp (isEmbedding_prodMkLeft (e z).2)).isInducing

end TopologyByExample.Alpha.Transversal
