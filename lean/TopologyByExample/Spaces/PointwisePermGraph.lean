/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDense
public import TopologyByExample.Cardinals.Basic

/-!
# A base indexed by finite graphs

Prescribing a finite piece of the graph of a permutation gives an
open set. Such prescriptions bound the weight by the size of the set
being permuted.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals

namespace Data

variable (d : Data)

/-- The finite subsets of a graph have the same cardinal bound as the domain. -/
theorem graph_card : #(Finset (d.I × d.I)) = #d.I := by
  rw [mk_finset_of_infinite, mk_prod, lift_id, mul_eq_self (aleph0_le_mk d.I)]

/-- Permutations whose graph includes the given set. -/
def prescribe (q : Finset (d.I × d.I)) :=
  {g : d.Space | ∀ p ∈ q, d.act g p.1 = p.2}

theorem prescribe_open (q : Finset (d.I × d.I)) : IsOpen (d.prescribe q) := by
  have he : d.prescribe q = ⋂ p ∈ q, d.window p.1 p.2 := by
    ext g
    rw [mem_iInter₂]
    rfl
  rw [he]
  exact isOpen_biInter_finset fun _ _ ↦ (d.window_clopen _ _).2

theorem cyl_prescribe (g : d.Space) (F : Finset d.I) :
    ∃ q, d.prescribe q = d.cyl g F := by
  classical
  let p (x : d.I) := (x, d.act g x)
  refine ⟨F.image p, ?_⟩
  ext f
  constructor
  · exact fun h x hx ↦ h (p x) (Finset.mem_image_of_mem p hx)
  intro h z hz
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hz
  exact h x hx

theorem basis : IsTopologicalBasis (range d.prescribe) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨q, rfl⟩
    exact d.prescribe_open q
  intro g U hg hu
  obtain ⟨F, hf⟩ := d.refine (hu.mem_nhds hg)
  exact ⟨_, d.cyl_prescribe g F, d.mem_cyl _ _, hf⟩

theorem weight_le : weight d.Space ≤ #d.I :=
  (weight_le_iff (aleph0_le_mk _)).mpr ⟨_, d.basis, mk_range_le.trans d.graph_card.le⟩

end Data

end TopologyByExample.PointwisePerm
