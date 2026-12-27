/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermAlgebraic
public import Mathlib.Topology.Bases

/-!
# Discreteness via finite centralizers

The centralizer topology is discrete exactly when a finite family
has trivial common centralizer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- Only the identity commutes with all members of the family. -/
def Rigid (S : Set d.Space) : Prop :=
  ∀ g : d.Space, (∀ s ∈ S, g * s = s * g) → g = 1

theorem rigid_of_discrete (hd : @DiscreteTopology d.Space d.centralizerTopology) :
    ∃ S : Set d.Space, S.Finite ∧ d.Rigid S := by
  classical
  let : TopologicalSpace d.Space := d.centralizerTopology
  have hb := isTopologicalBasis_of_subbasis
    (show d.centralizerTopology = generateFrom {U | ∃ s t, U = d.fibre s t} from rfl)
  obtain ⟨_, ⟨F, ⟨hf, hs⟩, rfl⟩, h1, he⟩ := hb.mem_nhds_iff.mp
    ((discreteTopology_iff_isOpen_singleton.mp hd 1).mem_nhds rfl)
  have hv (U : Set d.Space) (hu : U ∈ F) : ∃ s, U = d.central s := by
    obtain ⟨s, t, rfl⟩ := hs hu
    have h : (1 : d.Space) * s * 1⁻¹ = t := mem_sInter.mp h1 _ hu
    rw [one_mul, inv_one, mul_one] at h
    rw [← h]
    exact ⟨s, (d.central_fibre s).symm⟩
  choose! s hh using hv
  refine ⟨s '' F, hf.image _, ?_⟩
  intro g hg
  apply he
  apply mem_sInter.mpr
  intro U hu
  rw [hh U hu]
  exact hg _ (mem_image_of_mem s hu)

theorem discrete_of_rigid {S : Set d.Space} (hs : S.Finite) (h : d.Rigid S) :
    @DiscreteTopology d.Space d.centralizerTopology := by
  let : TopologicalSpace d.Space := d.centralizerTopology
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro g
  let U (s : d.Space) := d.fibre s (g * s * g⁻¹)
  have he : (⋂ s ∈ S, U s) = {g} := by
    apply eq_singleton_iff_unique_mem.mpr
    refine ⟨mem_iInter₂.mpr (fun _ _ ↦ rfl), ?_⟩
    intro f hf
    suffices g⁻¹ * f = 1 from (inv_mul_eq_one.mp this).symm
    apply h
    intro s hs
    have ht : f * s * f⁻¹ = g * s * g⁻¹ := mem_iInter₂.mp hf s hs
    rw [mul_assoc, mul_inv_eq_iff_eq_mul.mp ht, mul_assoc g s, mul_assoc g,
      inv_mul_cancel_left, mul_assoc]
  rw [← he]
  exact hs.isOpen_biInter (fun _ _ ↦ isOpen_generateFrom_of_mem ⟨_, _, rfl⟩)

theorem centralizer_discrete_iff :
    @DiscreteTopology d.Space d.centralizerTopology ↔ ∃ S : Set d.Space, S.Finite ∧ d.Rigid S :=
  ⟨d.rigid_of_discrete, fun ⟨_, hs, h⟩ ↦ d.discrete_of_rigid hs h⟩

end Data

end TopologyByExample.PointwisePerm
