/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermFresh
public import TopologyByExample.Spaces.PointwisePermTopology

/-!
# Open centralizers and finite supports

A permutation commutes with the pointwise stabilizer of a finite set
exactly when it moves only points of that set. Thus having finite
support can be recognized from the topology and the group operations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- The centralizer of one permutation. -/
def central (g : d.Space) := {s : d.Space | s * g = g * s}

theorem central_iff (g : d.Space) (F : Finset d.I) :
    d.cyl 1 F ⊆ d.central g ↔ moved (d.act g) ⊆ (F : Set d.I) := by
  classical
  constructor
  · intro h x hx
    by_contra hn
    obtain ⟨y, hy⟩ := ((F.finite_toSet.insert x).insert (d.act g x)).exists_notMem
    have hy1 : d.act g x ≠ y := fun he ↦ hy (Or.inl he.symm)
    have hy2 : x ≠ y := fun he ↦ hy (Or.inr (Or.inl he.symm))
    have hf : y ∉ F := fun hf ↦ hy (Or.inr (Or.inr hf))
    have he := h (d.swap_mem hn hf (1 : d.Space))
    change (1 : d.Space) * d.transposition x y * g =
      g * (1 * d.transposition x y) at he
    rw [one_mul] at he
    exact swap_detects hx hy1 hy2 (congrArg d.act he.symm)
  intro h s hs
  apply d.act_injective
  exact commutes (disjoint_left.mpr fun x hx hg ↦ hx (hs x (h hg)))

theorem central_open_iff (g : d.Space) :
    IsOpen (d.central g) ↔ (moved (d.act g)).Finite := by
  constructor
  · intro ho
    have h1 : (1 : d.Space) ∈ d.central g := (one_mul _).trans (mul_one _).symm
    obtain ⟨F, hF⟩ := d.refine (ho.mem_nhds h1)
    exact F.finite_toSet.subset ((d.central_iff g F).mp hF)
  intro h
  have hs : d.cyl 1 h.toFinset ⊆ d.central g :=
    (d.central_iff _ _).mpr (by rw [Set.Finite.coe_toFinset])
  apply isOpen_iff_mem_nhds.mpr
  intro f hf
  have ho := isOpenMap_mul_left f _ (d.cyl_clopen 1 h.toFinset).2
  apply mem_of_superset (ho.mem_nhds (show f ∈ _ from ⟨1, d.mem_cyl _ _, mul_one _⟩))
  rintro _ ⟨s, hw, rfl⟩
  have he : s * g = g * s := hs hw
  change f * g = g * f at hf
  change f * s * g = g * (f * s)
  rw [mul_assoc, he, ← mul_assoc, hf, mul_assoc]

end Data

end TopologyByExample.PointwisePerm
