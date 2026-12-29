/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Homology.Characters
public import TopologyByExample.Spaces.PolygonCover.Homology.RankOne
public import TopologyByExample.Spaces.PolygonCover.Homology.RankTwo
import TopologyByExample.Spaces.SmallCover.CubeSpectrum

/-!
# Rational homology of the small cover

Transfer from the cubical space and the character reductions leave
only the exceptional eigenspace. Its projections give the required
rank bound and vanishing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

open CubeManifold (Iso Vanish equiv_of_reduce vanish_of_subsingleton)

private theorem table_vanish {n : ℕ} (hn : 1 ≤ n) (s : Finset V) (h : s ∈ table.map Prod.fst) :
    Vanish graph Set.univ (s : Set V) n := by
  obtain ⟨⟨s, l⟩, hs, rfl⟩ := List.mem_map.mp h
  obtain ⟨hc, hr⟩ := table_reduce _ hs
  obtain ⟨e⟩ := equiv_of_reduce (n := n) s (rest s l) _ Finset.univ hr
  rw [Finset.coe_univ] at e
  have ht : (↑(rest s l) : Set V).Subsingleton := fun a ha b hb ↦
    Finset.card_le_one.mp hc a ha b hb
  have hz : Subsingleton (Iso graph (↑(rest s l)) (↑s) n) := by
    rw [CubeManifold.iso_eq_bot (vanish_of_subsingleton ht hn)]
    infer_instance
  have := e.toEquiv.subsingleton
  intro z hp hq
  let v : Iso graph Set.univ (↑s) n := ⟨z, fun i hi ↦ ⟨hp i hi, hq i hi⟩⟩
  exact congrArg Subtype.val (Subsingleton.elim v 0)

private theorem core_support : Core.T ⊆ (support : Set V) := Set.subset_def.mpr (by decide +kernel)

/-- Description in every positive degree by the exceptional support. -/
theorem spectrum {n : ℕ} (hn : 1 ≤ n) :
    Nonempty (SingularHomology ℚ Space n ≃ₗ[ℚ] Iso graph Core.T (support : Set V) n) := by
  have h (s : Finset V) (hs : s ≠ support) :
      (∃ g ∈ group, ∏ i ∈ s, g i = -1) ∨ Vanish graph Set.univ (s : Set V) n :=
    (detect s hs).imp_right (table_vanish hn s)
  obtain ⟨e⟩ := CubeManifold.base_homology free support support_trivial h
  obtain ⟨d⟩ := equiv_of_reduce (n := n) support reduced _ Finset.univ support_reduce
  rw [Finset.coe_univ, show (reduced : Set V) = Core.T from Set.ext (by decide +kernel)] at d
  exact ⟨e.symm.trans d⟩

theorem rational_one : Subsingleton (SingularHomology ℚ Space 1) := by
  have := Core.degree_one core_support
  exact (spectrum le_rfl).some.toEquiv.subsingleton

theorem rational_two : Module.finrank ℚ (SingularHomology ℚ Space 2) ≤ 2 :=
  (spectrum one_le_two).some.finrank_eq.trans_le (Core.degree_two core_support)

theorem rational_high (n : ℕ) (hn : 2 < n) : Subsingleton (SingularHomology ℚ Space n) := by
  have := Core.higher n hn
  exact (spectrum (show 1 ≤ n by omega)).some.toEquiv.subsingleton

end TopologyByExample.PolygonCover
