/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermBasic
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Clopen
import Mathlib.Topology.WithTopology

/-!
# Finite cylinders in permutation groups

Pointwise convergence on a discrete set amounts to prescribing
finitely many values. We use both single-coordinate fibres and finite
cylinders explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

instance : T2Space d.Space := d.embedding.t2Space

/-- A single prescribed value. -/
def window (x y : d.I) := {g : d.Space | d.act g x = y}

/-- The permutations agreeing with g on a finite set. -/
def cyl (g : d.Space) (F : Finset d.I) :=
  {f : d.Space | ∀ x ∈ F, d.act f x = d.act g x}

theorem mem_cyl (g : d.Space) (F : Finset d.I) : g ∈ d.cyl g F := fun _ _ ↦ rfl

theorem window_clopen (x y : d.I) : IsClopen (d.window x y) := by
  have he : d.window x y =
      (fun f ↦ d.code f x) ⁻¹' {WithTopology.toTopology ⊥ y} := by
    ext f
    change d.act f x = y ↔ d.code f x = WithTopology.toTopology ⊥ y
    exact (WithTopology.toTopology_injective ⊥).eq_iff.symm
  rw [he]
  exact (isClopen_discrete _).preimage ((continuous_apply x).comp d.embedding.continuous)

theorem cyl_eq (g : d.Space) (F : Finset d.I) :
    d.cyl g F = ⋂ x ∈ F, d.window x (d.act g x) :=
  Set.ext fun _ ↦ by rw [mem_iInter₂]; rfl

theorem cyl_clopen (g : d.Space) (F : Finset d.I) : IsClopen (d.cyl g F) := by
  rw [cyl_eq]
  exact ⟨isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ (d.window_clopen _ _).1,
    isOpen_biInter_finset fun _ _ ↦ (d.window_clopen _ _).2⟩

theorem cyl_mem (g : d.Space) (F : Finset d.I) : d.cyl g F ∈ 𝓝 g :=
  (d.cyl_clopen g F).2.mem_nhds (d.mem_cyl _ _)

theorem refine {g : d.Space} {U : Set d.Space} (hu : U ∈ 𝓝 g) :
    ∃ F, d.cyl g F ⊆ U := by
  obtain ⟨V, hg, hv, hs⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨F, A, ha, hsub⟩ := isOpen_pi_iff.mp hw (d.code g) hs
  refine ⟨F, ?_⟩
  intro f hf
  apply hg
  apply hsub
  intro x hx
  have he : d.code f x = d.code g x := congrArg (WithTopology.toTopology ⊥) (hf x hx)
  rw [he]
  exact (ha x hx).2

end Data

end TopologyByExample.PointwisePerm
