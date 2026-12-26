/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homeomorphisms.CubeTurn
import TopologyByExample.Theorems.PolishSpacesKeller

/-!
# Topological simplicity of the homeomorphism group of the Hilbert cube

A nontrivial normal subgroup displaces an open cylinder in a suitable
product decomposition. By homogeneity and localization of commutators,
its elements can realize any prescribed homeomorphism on a full cube
factor. Conjugating to move that factor onto arbitrarily long initial
segments proves density for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Banach.HomeomorphismGroup

attribute [local instance] homeomorphTopology

variable {N : Subgroup (Cube ≃ₜ Cube)} [hN : N.Normal]

/-- Every nonidentity homeomorphism moves some open cylinder off itself
in a suitable splitting of the Hilbert cube. -/
theorem exists_displaced_cylinder {h : Cube ≃ₜ Cube} (hne : h ≠ 1) :
    ∃ (e : Cube ≃ₜ Cube × Triple) (V : Set Cube), IsOpen V ∧ V.Nonempty ∧
      Disjoint (Prod.fst ⁻¹' V) (transport e h '' (Prod.fst ⁻¹' V)) := by
  obtain ⟨x, hx⟩ : ∃ x, x ≠ h x := by
    by_contra! he
    exact hne (Homeomorph.ext fun x ↦ (he x).symm)
  obtain ⟨A, B, ha, hb, hxa, hxb, hab⟩ := t2_separation hx
  obtain ⟨e, V, ho, hv, hsub⟩ := exists_split_cylinder
    (ha.inter (hb.preimage h.continuous)) ⟨x, hxa, hxb⟩
  refine ⟨e, V, ho, hv, disjoint_left.mpr ?_⟩
  rintro _ hy ⟨z, hz, rfl⟩
  obtain ⟨y, ⟨hya, _⟩, he⟩ := hsub hy
  obtain ⟨a, ⟨_, hba⟩, rfl⟩ := hsub hz
  have hya' : y = h a := by simpa [transport] using he
  exact disjoint_left.mp hab hya (hya'.symm ▸ hba)

/-- Normality allows the same homeomorphism to be realized in any
other product coordinates. -/
theorem transport_mem {e : Cube ≃ₜ Cube × Triple}
    {k : Cube × Triple ≃ₜ Cube × Triple} (hk : transport e.symm k ∈ N)
    (d : Cube ≃ₜ Cube × Triple) : transport d.symm k ∈ N := by
  let a := e.trans d.symm
  have he : a * transport e.symm k * a⁻¹ = transport d.symm k := by
    apply Homeomorph.ext
    intro x
    simp [a, transport]
  exact he ▸ hN.conj_mem _ hk a

/-- Every nontrivial normal subgroup of the homeomorphism group of the
Hilbert cube is dense in the compact-open topology. -/
theorem dense_normal_subgroup {h : Cube ≃ₜ Cube} (hm : h ∈ N) (hne : h ≠ 1) :
    Dense (N : Set (Cube ≃ₜ Cube)) := by
  obtain ⟨e, U, ho, hu, hd⟩ := exists_displaced_cylinder hne
  let M := N.comap (transport e.symm)
  have : M.Normal := hN.comap _
  have hh : transport e h ∈ M := by
    change transport e.symm (transport e h) ∈ N
    have he : transport e.symm (transport e h) = h := Homeomorph.ext fun x ↦ by
      simp [transport]
    rwa [he]
  intro g
  obtain ⟨k, hk, he⟩ := exists_mem_with_factor
    PolishSpaces.hilbertCube_homogeneous.out ho hu hh hd g
  let d (n : ℕ) := (split n).trans exchange
  let u (n : ℕ) := transport (d n).symm k
  have ht : Tendsto u atTop (𝓝 g) := by
    refine tendsto_of_initial_segments fun n x ↦
      ⟨(d n x).2.1, fun i hi ↦ ⟨(split_apply hi x).symm, ?_⟩⟩
    have hs : (d n (u n x)).2.1 = g (d n x).2.1 := by
      change (d n ((d n).symm (k (d n x)))).2.1 = _
      rw [(d n).apply_symm_apply, he]
    exact (split_apply hi (u n x)).symm.trans (congrFun hs i)
  exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦
    transport_mem (e := e) hk (d n))

/-- **Topological simplicity of Homeo(Q).** A nontrivial closed normal subgroup
of the homeomorphism group of the Hilbert cube is the whole group. -/
theorem eq_top_of_closed_normal (hc : IsClosed (N : Set (Cube ≃ₜ Cube)))
    {h : Cube ≃ₜ Cube} (hm : h ∈ N) (hne : h ≠ 1) : N = ⊤ := by
  exact top_unique fun g _ ↦ hc.closure_subset (dense_normal_subgroup hm hne g)

end TopologyByExample.Banach.HomeomorphismGroup
