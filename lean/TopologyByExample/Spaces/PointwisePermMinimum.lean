/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermTests
public import TopologyByExample.Spaces.PointwisePermTopology

/-!
# The minimum topology with continuous conjugation

A T₁ topology making each map g ↦ g s g⁻¹ continuous for fixed s
contains the pointwise topology. This applies to transported topologies
along arbitrary group isomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem continuous_of_tests {X : Type*} [TopologicalSpace X] {f : X → d.Space}
    (h : ∀ p : d.Space × d.Space, p.1 * p.1 = 1 → p.2 * p.2 = 1 →
      IsOpen (f ⁻¹' d.test p)) : Continuous f := by
  apply d.continuous_iff.mpr
  intro x y
  apply isOpen_iff_mem_nhds.mpr
  intro a ha
  obtain ⟨S, hs, hi, hf, hforce⟩ := d.tests (f a) x
  have ho : IsOpen (⋂ p ∈ S, f ⁻¹' d.test p) := hs.isOpen_biInter
    (fun p hp ↦ h p (hi p hp).1 (hi p hp).2)
  apply mem_of_superset (ho.mem_nhds (mem_iInter₂.mpr (fun p hp ↦ hf p hp)))
  intro b hb
  exact (hforce (f b) (fun p hp ↦ mem_iInter₂.mp hb p hp)).trans ha

theorem minimum {G : Type*} [Group G] [TopologicalSpace G] [T1Space G]
    (e : G ≃* d.Space) (h : ∀ t : G, Continuous fun g : G ↦ g * t * g⁻¹) :
    Continuous e := by
  refine d.continuous_of_tests ?_
  rintro ⟨s, t⟩ - -
  have he : e ⁻¹' d.test (s, t) =
      (fun g ↦ (g * e.symm s * g⁻¹) * e.symm t * (g * e.symm s * g⁻¹)⁻¹) ⁻¹'
        {e.symm t}ᶜ := by
    ext g
    simp only [test, mem_preimage, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff,
      mul_inv_eq_iff_eq_mul]
    exact not_congr (by rw [← e.symm.injective.eq_iff]; simp)
  rw [he]
  exact isClosed_singleton.isOpen_compl.preimage ((h _).comp (h _))

theorem automatic {G : Type*} [Group G] [TopologicalSpace G] [T1Space G]
    [IsTopologicalGroup G] (e : G ≃* d.Space) : Continuous e :=
  d.minimum e (fun _ ↦ (continuous_id.mul continuous_const).mul continuous_id.inv)

/-- An algebraic isomorphism automatically preserves the topology. -/
def homeo {a b : Data} (e : a.Space ≃* b.Space) : a.Space ≃ₜ b.Space where
  toEquiv := e.toEquiv
  continuous_toFun := b.automatic e
  continuous_invFun := a.automatic e.symm

end Data

end TopologyByExample.PointwisePerm
