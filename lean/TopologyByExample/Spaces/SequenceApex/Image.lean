/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Meet
public import TopologyByExample.Spaces.SequenceApex.Model
public import TopologyByExample.Theorems.SequenceApex.Category

/-!
# The density and category of the refined graph

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Space

theorem dense : DenseRange j :=
  (show DenseRange (j ∘ node) from e_dense.comp strip_dense e_open.continuous).of_comp

instance : Nontrivial Space := by
  obtain ⟨i, _, _⟩ := horizontal isOpen_univ univ_nonempty 0
  exact ⟨⟨apex, node (i 0), by simp⟩⟩

theorem countable_pi : CountablePiWeight Space := by
  have := second_countable
  have : CountablePiWeight Ambient := CountablePiWeight.of_second
  exact trace.pi dense

theorem separable : SeparableSpace Space := by
  have := countable_pi
  exact CountablePiWeight.separable

/-- In every nonempty ambient open set and every residual set there is
a point of the graph. -/
theorem residual_graph {V : ℕ → Set Ambient} (ho : ∀ n, IsOpen (V n))
    (hd : ∀ n, Dense (V n)) {O : Set Ambient} (hp : IsOpen O) (hn : O.Nonempty) :
    ∃ i, j (node i) ∈ O ∩ ⋂ n, V n := by
  let G := ⋂ n, e ⁻¹' V n
  have hg (n) : IsOpen (e ⁻¹' V n) := (ho n).preimage e_open.continuous
  have hd' (n) : Dense (e ⁻¹' V n) := by
    refine dense_iff_inter_open.mpr fun U hu hm ↦ ?_
    obtain ⟨_, ⟨y, hy, rfl⟩, hy'⟩ := (hd n).inter_open_nonempty _
      (e_open.isOpenMap U hu) (hm.image e)
    exact ⟨y, hy, hy'⟩
  have : PolishSpace Label := {}
  have hG : IsGδ G := IsGδ.iInter_of_isOpen hg
  have him := projection_large hG (dense_iInter_of_isOpen hg hd')
    (hp.preimage e_open.continuous) (e_dense.exists_mem_open hp hn)
  obtain ⟨i, _, hi⟩ := many ((hp.preimage e_open.continuous).isGδ.inter hG) him
  exact ⟨i 0, (hi 0).1, mem_iInter.mpr fun n ↦ mem_iInter.mp (hi 0).2 n⟩

theorem baire : BaireSpace Space := by
  refine (trace.baire_iff dense).mpr fun V ho hd ↦ dense_iff_inter_open.mpr fun O hp hn ↦ ?_
  obtain ⟨i, hi, hm⟩ := residual_graph ho hd hp hn
  exact ⟨_, hi, mem_range_self _, hm⟩

end TopologyByExample.SequenceApex
