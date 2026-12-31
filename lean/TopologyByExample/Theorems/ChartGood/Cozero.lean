/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartGood.Stability
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroMore

/-!
# Cozero complementation from a dense long product

Suppose the horizontal coordinate extends to the ambient normal
space and the vertical coordinate extends into a metrizable space.
A cozero set is constant horizontally far enough out. Its cozero
complement there is found in the vertical coordinate. Separable
initial regions cover the rest of the argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open TopologicalSpace

variable {X L Y T : Type*} [TopologicalSpace X] [NormalSpace X] [T1Space X]
  [ConditionallyCompleteLinearOrder L] [TopologicalSpace L] [OrderTopology L]
  [Nonempty L] [NoMaxOrder L] [TopologicalSpace Y] [SeparableSpace Y]
  [TopologicalSpace T] [MetrizableSpace T]

/-- A normal T₁ space with a dense long product has cozero
complements if the two coordinates extend and the bounded parts are
contained in separable subspaces. -/
theorem cozero_of_dense_product (bound : ∀ S : Set L, S.Countable → BddAbove S)
    {i : L × Y → X} {p : X → L} {j : Y → T} {q : X → T}
    (hi : Continuous i) (hd : DenseRange i) (hp : Continuous p)
    (hj : IsEmbedding j) (hq : Continuous q)
    (left : ∀ x, p (i x) = x.1) (right : ∀ x, q (i x) = j x.2)
    (small : ∀ b, ∃ D : Set X, D.Countable ∧ p ⁻¹' Iic b ⊆ closure D) :
    CozeroComplementedSpace X := by
  constructor
  intro U hu
  obtain ⟨f, hf⟩ := cozero_repr hu
  obtain ⟨a, ha⟩ := stable_prod bound (f.continuous.comp hi) isClosed_diagonal.isGδ
  let A := {y | i (a, y) ∈ U}
  have eq (x : L) (hx : a ≤ x) (y : Y) : i (x, y) ∈ U ↔ y ∈ A := by
    change i (x, y) ∈ U ↔ i (a, y) ∈ U
    rw [← hf]
    change (f ∘ i) (x, y) ≠ 0 ↔ (f ∘ i) (a, y) ≠ 0
    rw [ha x a hx le_rfl y]
  obtain ⟨W, hw, he⟩ := hj.isInducing.isOpen_iff.mp
    (isClosed_closure (s := A)).isOpen_compl
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨g, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_Iic.preimage hp) (isClosed_Ici.preimage hp)
    (disjoint_left.mpr fun x (hx : p x ≤ a) (hy : b ≤ p x) ↦ hb.not_ge (hy.trans hx))
  let V := {x | g x ≠ 0 ∧ q x ∈ W}
  have hv : IsCozero V := by
    have hc : IsCozero (({0}ᶜ : Set ℝ) ×ˢ W) :=
      isZeroSet_of_closed_perfectlyNormal (isClosed_singleton.isOpen_compl.prod hw).isClosed_compl
    exact hc.preimage (g.continuous.prodMk hq)
  have hdis : Disjoint U V := by
    refine disjoint_left.mpr fun x hx hv' ↦ ?_
    obtain ⟨_, ⟨h, hne, hy⟩, ⟨⟨z, y⟩, rfl⟩⟩ := dense_iff_inter_open.mp hd _
      (hu.isOpen.inter hv.isOpen) ⟨x, hx, hv'⟩
    have haz : a ≤ z := le_of_not_gt fun hn ↦
      hne (h0 (show p (i (z, y)) ≤ a from (left _).trans_le hn.le))
    rw [right] at hy
    exact he.subset (show y ∈ j ⁻¹' W from hy) (subset_closure ((eq z haz y).mp h))
  obtain ⟨D, hc, hs⟩ := small b
  refine CozeroMore.finish hv hdis hc fun x ↦ ?_
  refine closure_minimal (range_subset_iff.mpr fun z ↦ ?_) isClosed_closure (hd x)
  rcases le_total z.1 b with hz | hz
  · exact closure_mono subset_union_right (hs ((left z).trans_le hz))
  have hm : g (i z) = 1 := h1 (show b ≤ p (i z) from hz.trans_eq (left z).symm)
  by_cases hy : z.2 ∈ closure A
  · have ht := image_closure_subset_closure_image
      (hi.comp (continuous_const (y := z.1) |>.prodMk continuous_id)) (s := A) ⟨z.2, hy, rfl⟩
    refine closure_mono (image_subset_iff.mpr fun y h ↦ ?_) ht
    exact Or.inl (Or.inl ((eq z.1 (hb.le.trans hz) y).mpr h))
  exact subset_closure (Or.inl (Or.inr
    ⟨hm.trans_ne one_ne_zero, (right z).symm ▸ (he.symm.subset hy)⟩))

end TopologyByExample.ChartGood
