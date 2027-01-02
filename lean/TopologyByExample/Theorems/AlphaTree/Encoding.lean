/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Selection
public import TopologyByExample.Theorems.AlphaTree.Analytic
public import TopologyByExample.Theorems.AlphaControl.Bits

/-!
# Embedding analytic tests in a tree of bits

Record the graph of the input sequence at the first level and put the
analytic tree test on the remaining levels. This retains all the topology
of the input. Altering the first level will have no effect on convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology MeasureTheory

namespace TopologyByExample.Alpha.Obstruction

open Games

variable {Y : Type*} [TopologicalSpace Y] [DiscreteTopology Y]

private theorem reads_graph {g : (ℕ → Y) → Edge → Bool} {r : ℕ → Y → Edge} (hc : Continuous g)
    (hr : ∀ z n a, g z (r n a) = true ↔ z n = a) : IsEmbedding g := by
  refine IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun y ↦
    le_antisymm (hc.tendsto y).le_comap ?_)
  apply tendsto_id'.mp
  apply tendsto_pi_nhds.mpr
  intro n
  have ho : IsOpen {z : Edge → Bool | z (r n (y n)) = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      (continuous_apply (r n (y n)) : Continuous (fun z : Edge → Bool ↦ z (r n (y n))))
  have h : ∀ᶠ z in 𝓝 (g y), z (r n (y n)) = true := ho.mem_nhds ((hr y n _).mpr rfl)
  have ht : Tendsto g (comap g (𝓝 (g y))) (𝓝 (g y)) := tendsto_comap
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [ht.eventually h] with z hz
  exact ((hr z _ _).mp hz).symm

/-- Replacing the first level by graph bits gives an embedding with a
specified output away from this level. -/
theorem encode [Countable Y] {A : Set (ℕ → Y)} (ha : AnalyticSet A) :
    ∃ (g : (ℕ → Y) → Edge → Bool) (H : (ℕ → Y) → List ℕ → Prop),
      IsEmbedding g ∧ (∀ z n v, H z (n :: v) → H z v) ∧
      (∀ z, z ∈ A ↔ ∃ a : ℕ → ℕ, ∀ n, H z (past a n)) ∧
      ∀ z e, e.1 ≠ [] → (g z e = true ↔ e ∈ active (H z)) := by
  classical
  obtain ⟨W, hw, hA⟩ := pair_tree ha
  obtain ⟨b, hb⟩ := Countable.exists_injective_nat (ℕ × Y)
  let H (z : ℕ → Y) (v : List ℕ) := (v, past z v.length) ∈ W
  let graph (z : ℕ → Y) (p : ℕ × Y) := decide (z p.1 = p.2)
  have hg : Continuous graph := by
    refine continuous_pi fun p ↦ ?_
    exact (continuous_of_discreteTopology (f := fun a ↦ decide (a = p.2))).comp
      (continuous_apply p.1)
  let bit (z : ℕ → Y) (e : Edge) :=
    if e.1 = [] then bitImage b (graph z) e.2 else decide (e ∈ active (H z))
  have hc : Continuous bit := by
    refine continuous_pi fun e ↦ ?_
    by_cases he : e.1 = []
    · simp only [bit, he, ↓reduceIte]
      exact (continuous_apply e.2).comp ((continuous_bitImage hb).comp hg)
    simp only [bit, he, ↓reduceIte]
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    apply (continuousAt_const (x := z) (y := decide (e ∈ active (H z)))).congr_of_eventuallyEq
    filter_upwards [locally_past z (e.2 :: e.1).length] with w hw
    apply Bool.eq_iff_iff.mpr
    simp only [decide_eq_true_eq, active, mem_ofPred_eq, H, hw]
    exact decide_eq_true_iff.symm
  have hi' : IsEmbedding bit := by
    refine reads_graph (r := fun n a ↦ ([], b (n, a))) hc fun z n a ↦ ?_
    simp only [bit, ↓reduceIte, bitImage_true_iff, hb.eq_iff, exists_eq_left, graph,
      decide_eq_true_eq]
  refine ⟨bit, H, hi', ?_, ?_, ?_⟩
  · intro z n v h
    exact hw n (z v.length) v (past z v.length) h
  · intro z
    simp only [hA, H, past_length]
  intro z e he
  simp only [bit, he, ↓reduceIte, decide_eq_true_eq]

end TopologyByExample.Alpha.Obstruction
