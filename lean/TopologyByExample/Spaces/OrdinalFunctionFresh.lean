/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionJumps

/-!
# Fresh pairs for jumps

Adding an open jump requirement at almost any label preserves
nonemptiness, because the two new coordinates can be chosen freely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open _root_.OnePoint Order

variable {α : Ordinal.{0}} {G : Type} [MetricSpace G] {ε : ℝ} {y z : G}

theorem jump_nonempty (hε : ε < dist y z) (i : Index α) :
    (jump (G := G) ε i).Nonempty := by
  classical
  let q : Domain α := ↑(succ i)
  have hne : (i : Domain α) ≠ q := OnePoint.coe_injective.ne (lt_succ i).ne
  obtain ⟨f, hf⟩ := interpolate ((finite_singleton q).insert (↑i))
    (fun x ↦ if x = (i : Domain α) then y else z)
  refine ⟨f, show ε < dist (f.toFun i) (f.toFun q) from ?_⟩
  rw [hf (mem_insert _ _), hf (mem_insert_of_mem _ (mem_singleton q))]
  simpa only [ite_true, ite_eq_right hne.symm] using hε

/-- A nonempty open set meets the jump condition at all but finitely
many labels. -/
theorem jump_often (hε : ε < dist y z) {U : Set (Space α G)}
    (ho : IsOpen U) (hu : U.Nonempty) :
    {i | ¬ (U ∩ jump ε i).Nonempty}.Finite := by
  classical
  obtain ⟨p, hp⟩ := hu
  obtain ⟨D, hd, hs⟩ := finite_agreement
    PointwiseFunctionSpace.isEmbedding_toFun.isInducing (ho.mem_nhds hp)
  let E := ((↑) : Index α → Domain α) ⁻¹' D
  have he : E.Finite := hd.preimage OnePoint.coe_injective.injOn
  refine (he.union (he.preimage succ_injective.injOn)).subset ?_
  intro i hi
  by_contra hn
  obtain ⟨hiD, hqD⟩ := not_or.mp hn
  let q : Domain α := ↑(succ i)
  have hne : (i : Domain α) ≠ q := OnePoint.coe_injective.ne (lt_succ i).ne
  obtain ⟨f, hf⟩ := interpolate ((hd.insert q).insert (↑i))
    (fun x ↦ if x ∈ D then p.toFun x else if x = (i : Domain α) then y else z)
  apply hi
  refine ⟨f, hs f (fun x hx ↦ (hf (Or.inr (Or.inr hx))).trans (ite_eq_left hx)),
    show ε < dist (f.toFun i) (f.toFun q) from ?_⟩
  rw [hf (mem_insert _ _), hf (mem_insert_of_mem _ (mem_insert _ _))]
  change (↑i : Domain α) ∉ D at hiD
  change q ∉ D at hqD
  simpa only [ite_eq_right hiD, ite_eq_right hqD, ite_true,
    ite_eq_right hne.symm] using hε

/-- Choose a fixed positive scale realised by two values in the target. -/
theorem scale (G : Type) [MetricSpace G] [Nontrivial G] :
    ∃ ε : ℝ, 0 < ε ∧ ∃ y z : G, ε < dist y z := by
  obtain ⟨y, z, h⟩ := exists_pair_ne G
  obtain ⟨ε, hε, ht⟩ := exists_between (dist_pos.mpr h)
  exact ⟨ε, hε, y, z, ht⟩

end TopologyByExample.OrdinalFunction
