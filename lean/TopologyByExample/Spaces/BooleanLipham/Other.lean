/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Meets
public import TopologyByExample.Spaces.BooleanLipham.Free
public import TopologyByExample.Spaces.BooleanLipham.NoConstant

/-!
# Avoidance on the remaining essential coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable [IsTopologicalAddGroup X] {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}
  {C : Cut Coordinate X} {i : Coordinate}

omit [IsTopologicalAddGroup X] in
theorem other [LocallyConnectedSpace X] {j : Coordinate} (h : j ∈ rest C i)
    (hg : Dense (good (west C i) (east C i)))
    {W : Set ↥(closure (seam (west C i) (east C i)))} (ho : IsOpen W) (hn : W.Nonempty)
    (A : Set X) (ha : IsOpen A) (hd : Dense A) :
    ∃ p ∈ W, fill i (rest C i) p.val j ∈ A := by
  let k : ↥(rest C i) := ⟨j,h⟩
  let a : (↥(rest C i) → X) → X := Function.eval k
  have he : Dense (a ⁻¹' A) := by
    rw [dense_iff_inter_open]
    intro V hv hv'
    obtain ⟨_, hm, ⟨v, hv, rfl⟩⟩ := hd.exists_mem_open ((isOpenMap_eval k) V hv) (hv'.image a)
    exact ⟨v, hv, hm⟩
  obtain ⟨p,hp,hq⟩ := projection (west_open C i) (east_open C i) hg ho hn _
    (ha.preimage (continuous_apply k)) he
  exact ⟨p,hp,(fill_j p.val (not_rest C i) k).symm ▸ (show p.val.2 k ∈ A from hq)⟩

theorem dense_off (w : Wall f) (t : X) : Dense {z | f (z + t) ≠ 0} := by
  rw [dense_iff_inter_open]
  intro U hu hn
  obtain ⟨b, z, hz, he⟩ := w.off_shift t hu hn
  refine ⟨z, hz, ?_⟩
  cases b
  · exact (show f (z + t) < 0 from he).ne
  · exact (show 0 < f (z + t) from he).ne'

theorem dense_ne (w : Wall f) (t : X) : Dense {z | z ≠ t} := by
  rw [dense_iff_inter_open]
  intro U hu hn
  obtain ⟨z, hz, he⟩ := w.ne_open t U hu hn
  exact ⟨z, hz, he⟩

end TopologyByExample.BooleanLipham
