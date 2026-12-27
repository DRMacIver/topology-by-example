/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermRigid
public import TopologyByExample.Spaces.PointwisePermDiscrete

/-!
# Common fixed points of a rigid family

Two points fixed by every member of a family give a transposition
in its common centralizer. This rules out discreteness of the
centralizer topology for groups having small supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Data

variable (d : Data)

theorem rigid_covers {S : Set d.Space} (hr : d.Rigid S) :
    (⋃ s ∈ S, moved (d.act s))ᶜ.Subsingleton := by
  intro x hx y hy
  have he : d.transposition x y = 1 := by
    apply hr
    intro s hs
    have hf (p : d.I) (hp : p ∈ (⋃ t ∈ S, moved (d.act t))ᶜ) : d.act s p = p :=
      not_not.mp fun hn ↦ hp (mem_iUnion₂.mpr ⟨_, hs, hn⟩)
    exact (mul_inv_eq_iff_eq_mul.mp (show s * d.transposition x y * s⁻¹ = d.transposition x y by
      rw [d.conjugate_swap, hf x hx, hf y hy])).symm
  exact (congrArg (fun g ↦ d.act g x) he).symm.trans (d.transposition_apply x y)

theorem centralizer_finitary (h : d.Finitary) :
    ¬ @DiscreteTopology d.Space d.centralizerTopology := by
  intro hd
  obtain ⟨S, hs, hr⟩ := d.rigid_of_discrete hd
  have hf : (⋃ s ∈ S, moved (d.act s)).Finite := hs.biUnion (fun s _ ↦ h s)
  exact hf.infinite_compl (d.rigid_covers hr).finite

theorem centralizer_supported (h : d.Supported) (hi : ¬ Countable d.I) :
    ¬ @DiscreteTopology d.Space d.centralizerTopology := by
  intro hd
  obtain ⟨S, hs, hr⟩ := d.rigid_of_discrete hd
  have hf : (⋃ s ∈ S, moved (d.act s)).Countable := hs.countable.biUnion (fun s _ ↦ h s)
  have hc := hf.union (d.rigid_covers hr).finite.countable
  rw [union_compl_self, countable_univ_iff] at hc
  exact hi hc

end Data

end TopologyByExample.PointwisePerm
