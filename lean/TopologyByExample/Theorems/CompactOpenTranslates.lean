/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ClopenLocalHomogeneity
public import TopologyByExample.Theorems.ClopenComposition
public import TopologyByExample.Theorems.TotallySeparatedInversion
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Permuting the translates of a compact open set

Let K be a compact open neighbourhood of the identity in a topological group G.
The map sending x to xK is locally constant. Its fibres form a clopen partition,
and translations identify any two fibres. Thus each permutation of the labels lifts
to a homeomorphism of G. If all homeomorphisms have finite order, there can only be
finitely many labels. Finitely many translates of K then cover G.

A locally compact zero-dimensional group has such a neighbourhood K. Consequently a
disconnected strongly 2-homogeneous, strongly locally homogeneous space with a torsion
homeomorphism group that is a topological group in the compact-open topology is compact as
soon as it admits a topological group structure.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.HomeoGroups

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

private def tile (K : Set G) (x : G) : Set G := {z | x⁻¹ * z ∈ K}

private theorem tile_locallyConstant {K : Set G} (hk : IsCompact K) (ho : IsOpen K) :
    ∀ x : G, ∀ᶠ y in 𝓝 x, tile K y = tile K x := by
  obtain ⟨U, V, hu, _, h1, hV, hsub⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (1 : G))) hk (ho.preimage continuous_mul) (by
      rintro ⟨x, y⟩ ⟨hx, hy⟩
      change x = 1 at hx
      change x * y ∈ K
      simpa [hx] using hy)
  have hmul {a b : G} (ha : a ∈ U) (hb : b ∈ K) : a * b ∈ K :=
    hsub (show (a, b) ∈ U ×ˢ V from ⟨ha, hV hb⟩)
  intro x
  have hxy : ∀ᶠ y in 𝓝 x, x⁻¹ * y ∈ U :=
    (continuous_const.mul continuous_id).continuousAt.eventually
      (hu.mem_nhds (show x⁻¹ * id x ∈ U by simpa using h1 (mem_singleton 1)))
  have hyx : ∀ᶠ y in 𝓝 x, y⁻¹ * x ∈ U :=
    (continuous_inv.mul continuous_const).continuousAt.eventually
      (hu.mem_nhds (show x⁻¹ * x ∈ U by simpa using h1 (mem_singleton 1)))
  filter_upwards [hxy, hyx] with y hxy hyx
  ext z
  change y⁻¹ * z ∈ K ↔ x⁻¹ * z ∈ K
  constructor
  · intro hz
    simpa [mul_assoc] using hmul hxy hz
  · intro hz
    simpa [mul_assoc] using hmul hyx hz

/-- If every homeomorphism of a topological group has finite order, the existence of
a compact open neighbourhood of the identity implies compactness of the whole group. -/
theorem compact_of_torsion_compact_open [TorsionHomeomorphismGroup G]
    {K : Set G} (hk : IsCompact K) (ho : IsOpen K) (h1 : 1 ∈ K) : CompactSpace G := by
  classical
  let I := range (tile K)
  let q : G → I := rangeFactorization (tile K)
  let r : I → G := rangeSplitting (tile K)
  have hr (i : I) : tile K (r i) = i.val := apply_rangeSplitting _ _
  have hq (x : G) : ∀ᶠ y in 𝓝 x, q y = q x :=
    (tile_locallyConstant hk ho x).mono
      fun _ hy ↦ Subtype.ext hy
  let F (σ : Equiv.Perm I) (x : G) := r (σ (q x)) * (r (q x))⁻¹ * x
  have proj (σ : Equiv.Perm I) (x : G) : q (F σ x) = σ (q x) := by
    apply Subtype.ext
    change tile K (F σ x) = _
    rw [← hr (σ (q x))]
    have he : tile K x = tile K (r (q x)) := (hr (q x)).symm
    ext z
    have eq := Set.ext_iff.mp he (r (q x) * (r (σ (q x)))⁻¹ * z)
    simpa [tile, F, mul_assoc] using eq
  have inv (σ : Equiv.Perm I) (x : G) : F σ.symm (F σ x) = x := by
    change r (σ.symm (q (F σ x))) * (r (q (F σ x)))⁻¹ * F σ x = x
    simp only [proj, Equiv.symm_apply_apply]
    simp [F, mul_assoc]
  have cont (σ : Equiv.Perm I) : Continuous (F σ) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    refine (Homeomorph.mulLeft (r (σ (q x)) * (r (q x))⁻¹)).continuous.continuousAt.congr ?_
    filter_upwards [hq x] with y hy
    simp [F, hy]
  let : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  have : TorsionHomeomorphismGroup I := by
    refine ⟨fun σ ↦ ?_⟩
    let f : G ≃ₜ G := ⟨⟨F σ.toEquiv, F σ.toEquiv.symm, inv σ.toEquiv, inv σ.toEquiv.symm⟩,
      cont _, cont _⟩
    obtain ⟨n, hn, hf⟩ := TorsionHomeomorphismGroup.out f
    have hpow (x : G) (m : ℕ) : q (f^[m] x) = σ^[m] (q x) := by
      induction m with
      | zero => rfl
      | succ m ih =>
        rw [iterate_succ_apply', iterate_succ_apply']
        exact (proj σ.toEquiv (f^[m] x)).trans (congrArg σ ih)
    refine ⟨n, hn, ?_⟩
    funext i
    obtain ⟨x, rfl⟩ : ∃ x, q x = i := rangeFactorization_surjective i
    rw [← hpow, hf]
    rfl
  have : Finite I := discrete_torsionHomeo_finite
  have cover : (⋃ i : I, (fun y ↦ r i * y) '' K) = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ tile K (r (q x)) := by
      rw [hr]
      change x⁻¹ * x ∈ K
      simpa using h1
    exact mem_iUnion.mpr ⟨q x, (r (q x))⁻¹ * x, hx, mul_inv_cancel_left _ _⟩
  exact ⟨cover ▸ isCompact_iUnion fun i ↦ hk.image (continuous_const.mul continuous_id)⟩

end TopologyByExample.HomeoGroups

namespace TopologyByExample.HomeoGroups

/-- A locally compact zero-dimensional topological group whose homeomorphisms all have finite
order is compact. -/
theorem compactSpace_of_locallyCompact_zeroDimensional_torsion {G : Type*} [TopologicalSpace G]
    [Group G] [IsTopologicalGroup G] [LocallyCompactSpace G] [ZeroDimensionalSpace G]
    [TorsionHomeomorphismGroup G] : CompactSpace G := by
  obtain ⟨K, hK, hk, _⟩ := exists_compact_subset isOpen_univ (mem_univ (1 : G))
  have hb := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := G)).mp ‹_›
  obtain ⟨U, hU, hu, hsub⟩ := hb.exists_subset_of_mem_open hk isOpen_interior
  exact compact_of_torsion_compact_open
    (hK.of_isClosed_subset hU.1 (hsub.trans interior_subset)) hU.2 hu

variable {X : Type*} [TopologicalSpace X]

/-- A locally compact zero-dimensional space that admits a topological group structure and whose
homeomorphisms all have finite order is compact. -/
theorem compactSpace_of_admitsTopologicalGroupStructure_locallyCompact_zeroDimensional_torsion
    [AdmitsTopologicalGroupStructure X] [LocallyCompactSpace X] [ZeroDimensionalSpace X]
    [TorsionHomeomorphismGroup X] : CompactSpace X := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact compactSpace_of_locallyCompact_zeroDimensional_torsion

/-- A disconnected strongly 2-homogeneous, strongly locally homogeneous space that admits a
topological group structure, whose homeomorphism group is torsion and is a topological group in
the compact-open topology, is compact. -/
theorem compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup
    [StronglyTwoHomogeneousSpace X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X] [AdmitsTopologicalGroupStructure X]
    (hd : ¬ PreconnectedSpace X) : CompactSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : ZeroDimensionalSpace X := slh_totallySeparated_zeroDimensional
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : LocallyCompactSpace X :=
    locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  exact compactSpace_of_admitsTopologicalGroupStructure_locallyCompact_zeroDimensional_torsion

end TopologyByExample.HomeoGroups
