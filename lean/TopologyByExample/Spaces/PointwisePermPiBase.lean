/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermReserve
public import TopologyByExample.Theorems.SigmaGroupRefine

/-!
# A σ-disjoint π-base without any support bound

Every group containing the finitary permutations has a point-countable
π-base, even if it contains permutations moving uncountably many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinals

namespace Data

variable (d : Data)

theorem sigmaDisjointPiBase :
    ∃ B : ℕ → Set (Set d.Space), IsPiBase (⋃ k, B k) ∧ ∀ k, (B k).PairwiseDisjoint id := by
  obtain ⟨a, n, b, hb, hf⟩ := d.reserve
  let R (q) := d.prescribe q ∩ d.window (a (n q)) (b q)
  let B (k : ℕ) := {W : Set d.Space | W.Nonempty ∧ ∃ q, n q = k ∧ R q = W}
  refine ⟨B, ⟨?_, ?_⟩, ?_⟩
  · intro W hw
    obtain ⟨k, hn, q, -, rfl⟩ := mem_iUnion.mp hw
    exact ⟨(d.prescribe_open q).inter (d.window_clopen _ _).2, hn⟩
  · rintro V ho ⟨g, hg⟩
    obtain ⟨F, hF⟩ := d.refine (ho.mem_nhds hg)
    obtain ⟨q, hq⟩ := d.cyl_prescribe g F
    have hn : (R q).Nonempty := hf q ⟨g, hq.symm ▸ d.mem_cyl g F⟩
    exact ⟨R q, mem_iUnion.mpr ⟨_, hn, q, rfl, rfl⟩,
      inter_subset_left.trans (hq.subset.trans hF)⟩
  intro k
  rintro W ⟨-, q, hq, rfl⟩ V ⟨-, r, hr, rfl⟩ hne
  apply disjoint_left.mpr
  rintro g ⟨-, hg⟩ ⟨-, hg'⟩
  change d.act g (a (n q)) = b q at hg
  change d.act g (a (n r)) = b r at hg'
  rw [hq] at hg
  rw [hr] at hg'
  exact hne (congrArg R (hb (hg.symm.trans hg')))

theorem pointCountablePiBase : SigmaGroup.PointCountablePiBase d.Space := by
  obtain ⟨B, hb, hd⟩ := d.sigmaDisjointPiBase
  refine ⟨_, hb, ?_⟩
  intro x
  have hs (n) : {U ∈ B n | x ∈ U}.Subsingleton := by
    intro U hu V hv
    by_contra hne
    exact disjoint_left.mp (hd n hu.1 hv.1 hne) hu.2 hv.2
  refine (countable_iUnion (fun n ↦ (hs n).countable)).mono ?_
  rintro U ⟨hu, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, hn, hx⟩

end Data

end TopologyByExample.PointwisePerm
