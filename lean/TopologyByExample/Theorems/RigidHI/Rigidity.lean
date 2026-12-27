/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Permutation

/-!
# Rigidity from a pattern of exceptional fibres

Preserving sizes fixes every group of fibres setwise. Each open
patch contains some whole group, so no point can move.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Condensation

variable {B C : Type*} [MetricSpace B] [TopologicalSpace C] (D : Condensation Index B C)

variable [Nontrivial B] [ConnectedSpace B] [CompactSpace B]
  [CompactSpace C] [ConnectedSpace C]

theorem group_size_le (ha : Pattern D.a) {h : D.Space ≃ₜ D.Space} {g : Index → Index}
    (hg : D.Shifts h g) (hi : Injective g) (i : Index) : i.1 ≤ (g i).1 := by
  have hm (j : Index) (hj : j ∈ group i.1) : g j ∈ group (g i).1 :=
    mem_group.mpr (D.same_composant ha hg (mem_group.mp hj))
  have e := ncard_le_ncard_of_injOn g hm hi.injOn (finite_group _)
  rw [size_group, size_group] at e
  exact Nat.le_of_succ_le_succ e

theorem fixed_groups (ha : Pattern D.a) (hb : CoveringDimLe B 1) (hc : Pure C)
    (h : D.Space ≃ₜ D.Space) : ∃ g, D.Shifts h g ∧ ∀ i, (g i).1 = i.1 := by
  obtain ⟨g, hg⟩ := D.shifts ha hb hc h
  obtain ⟨f, hf⟩ := D.shifts ha hb hc h.symm
  have he := D.inverse_shifts hg hf
  have he' := D.inverse_shifts (h := h.symm) hf hg
  refine ⟨g, hg, fun i ↦ le_antisymm ?_ (D.group_size_le ha hg he.injective i)⟩
  have e := D.group_size_le ha hf he'.injective (g i)
  rwa [he i] at e

theorem rigid (ha : Pattern D.a) (hb : CoveringDimLe B 1) (hc : Pure C)
    (h : D.Space ≃ₜ D.Space) (x : D.Space) : h x = x := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hx', hd⟩ := t2_separation (Ne.symm hn)
  obtain ⟨W, hw, hw', hs⟩ := D.open_below (hu.inter (hv.preimage h.continuous))
    ⟨x, hx, hx'⟩
  obtain ⟨n, hm⟩ := ha.wide W hw hw'
  obtain ⟨g, hg, he⟩ := D.fixed_groups ha hb hc h
  let i : Index := ⟨n, 0⟩
  obtain ⟨z, hz⟩ := D.surjective (D.a i)
  have hz' : h z ∈ V := (hs (show D.p z ∈ W from hz.symm ▸ hm i rfl)).2
  have hy : D.p (h z) ∈ W := (hg i z hz).symm ▸ hm (g i) (he i)
  exact disjoint_left.mp hd (hs hy).1 hz'

end Condensation

end TopologyByExample.RigidHI
