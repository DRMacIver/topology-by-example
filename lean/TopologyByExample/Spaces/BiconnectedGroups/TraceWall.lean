/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Wall

/-!
# Avoiding affine parabolas in the trace

A nonempty open piece of a trace with large projected image cannot lie in an affine copy
of the parabola. On a smaller piece the projection distinguishes points of this wall.
Wall density then gives a group element realizing a point of the trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.BiconnectedGroups

/-- If the trace avoids the subgroup and its projection has interior on every nonempty
open set, then each nonempty open set contains a point off the prescribed wall. -/
theorem trace_wall {M : Type} [TopologicalSpace M] (d : ℕ → Coordinate → ℝ × ℝ)
    (m : Coordinate → ℕ) (hw : WallDense parabola d m) (H : Space (ℝ × ℝ))
    (hd : ∀ n, d n ∈ H) (i : Coordinate) (J : Set Coordinate) (hi : i ∉ J)
    (hm : ∀ j ∈ J, m i ≤ m j) (s : ℝ) (u : M → ℝ × ℝ) (v : M → J → ℝ × ℝ)
    (hu : Continuous u)
    (hbig : ∀ U : Set M, IsOpen U → U.Nonempty →
      (interior ((fun x ↦ ((u x).1 - s * (u x).2, v x)) '' U)).Nonempty)
    (hmiss : ∀ x : M, ∀ y ∈ H, y i = u x → (∀ j : J, y j.val = v x j) → False)
    (y : H) (q : ℚ) (hq : q ≠ 0) (U : Set M) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ x ∈ U, parabola (q • u x + y.val i) ≠ 0 := by
  by_contra! hall
  let L (p : ℝ × ℝ) := p.1 - s * p.2
  have hL : Continuous L := continuous_fst.sub (continuous_const.mul continuous_snd)
  let g (x : M) := (L (u x), v x)
  obtain ⟨a, ha⟩ := local_inj_wall q hq (y.val i) s
  have hW : (Prod.fst '' interior (g '' U)).Nonempty := (hbig U ho hn).image _
  obtain ⟨_, hta, w, hw', rfl⟩ :=
    (dense_compl_singleton a).exists_mem_open (isOpenMap_fst _ isOpen_interior) hW
  obtain ⟨x, hx, rfl⟩ := interior_subset hw'
  obtain ⟨N, hN, hinj⟩ := ha (u x) hta
  obtain ⟨R, hRN, hR, hxR⟩ := mem_nhds_iff.mp hN
  let U' := U ∩ u ⁻¹' R
  obtain ⟨⟨b, z⟩, hz⟩ := hbig U' (ho.inter (hR.preimage hu)) ⟨x, hx, hxR⟩
  change (b, z) ∈ interior (g '' U') at hz
  obtain ⟨A, B, hA, hbA, hB, hzB, hAB⟩ :=
    mem_nhds_prod_iff'.mp (mem_interior_iff_mem_nhds.mp hz)
  obtain ⟨w, hw', hwz⟩ := interior_subset hz
  have hhit : ∃ p ∈ R ∩ L ⁻¹' A, parabola (q • p + y.val i) = 0 := by
    refine ⟨u w, ⟨hw'.2, ?_⟩, hall w hw'.1⟩
    rwa [mem_preimage, show L (u w) = b from congrArg Prod.fst hwz]
  obtain ⟨r, hr, ⟨hrR, hrA⟩, hrzero, hrB⟩ := wall_hits d m hw H hd i J hi hm y q hq _
    (hR.inter (hA.preimage hL)) hhit _ hB ⟨_, hzB⟩
  obtain ⟨x', hx', he⟩ := hAB (show (L (r i), fun j : J ↦ r j.val) ∈ A ×ˢ B from ⟨hrA, hrB⟩)
  exact hmiss x' r hr (hinj ⟨hRN hrR, hrzero⟩ ⟨hRN hx'.2, hall x' hx'.1⟩
    (congrArg Prod.fst he).symm) (fun j ↦ congrFun (congrArg Prod.snd he).symm j)

end TopologyByExample.BiconnectedGroups
