/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Homeomorphism
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.TorusRigidity.Fundamental
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact group actions on aspherical CW complexes

A connected compact aspherical CW complex is a torus if a compact Hausdorff group acts
continuously and transitively on it. In particular, admitting a topological group law and
being homeomorphic to a torus are equivalent for these spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X] [CWComplexSpace X] [ConnectedSpace X]
    [CompactSpace X] [AsphericalSpace X]

/-- A compact connected aspherical CW complex with a continuous transitive
action of a compact Hausdorff group is a finite torus. -/
theorem torus_of_compact_transitive (G : Type*) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [T2Space G] [MulAction G X]
    [ContinuousSMul G X] [MulAction.IsPretransitive G X] :
    ∃ n : ℕ, Nonempty (X ≃ₜ (Fin n → Circle)) := by
  have : HomogeneousSpace X := by
    constructor
    intro x y
    obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G x y
    exact ⟨_root_.Homeomorph.smul g, hg⟩
  have : T2Space X := cw_t2
  have : AbelianFundamentalGroupSpace X := abelian_of_compact_transitive G
  obtain ⟨n, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  obtain ⟨e, -⟩ := TorusRigidity.equivariant_homeomorph G
    (cw_compact_homogeneous_manifold (X := X)).1 f
  exact ⟨n, ⟨e⟩⟩

/-- A connected compact aspherical CW complex admits a topological group law precisely
when it is homeomorphic to a finite torus. -/
theorem group_iff_torus : AdmitsTopologicalGroupStructure X ↔
    ∃ n : ℕ, Nonempty (X ≃ₜ (Fin n → Circle)) := by
  constructor
  · intro h
    obtain ⟨G, hG⟩ := h.out
    have : T2Space X := cw_t2
    exact torus_of_compact_transitive X
  · rintro ⟨n, ⟨e⟩⟩
    exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr
      ⟨⟨inferInstance, inferInstance⟩⟩

/-- Existence of a continuous transitive action of a compact Hausdorff group. -/
@[expose] def CompactTransitive (Y : Type u) [TopologicalSpace Y] : Prop :=
  ∃ (G : Type u) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧
    CompactSpace G ∧ T2Space G ∧ ∃ _ : MulAction G Y, ContinuousSMul G Y ∧
      MulAction.IsPretransitive G Y

/-- For compact connected aspherical CW complexes, a continuous transitive action by a
compact Hausdorff group is equivalent to a group law on the space itself. -/
theorem compactTransitive_iff_group : CompactTransitive X ↔ AdmitsTopologicalGroupStructure X := by
  constructor
  · rintro ⟨G, _, _, _, _, _, _, _, _⟩
    exact group_iff_torus.mpr (torus_of_compact_transitive G)
  · intro h
    obtain ⟨G, hG⟩ := h.out
    exact ⟨X, G, inferInstance, hG, inferInstance, cw_t2, inferInstance, inferInstance,
      inferInstance⟩

assert_standard_axioms centre_finite_index_of_compact_transitive
assert_standard_axioms abelian_of_compact_transitive
assert_standard_axioms TorusRigidity.exists_exp_lift
assert_standard_axioms TorusRigidity.exists_equivariant
assert_standard_axioms LocalModels.surjective_of_homotopic_id
assert_standard_axioms TorusRigidity.equivariant_homeomorph
assert_standard_axioms torus_of_compact_transitive
assert_standard_axioms group_iff_torus
assert_standard_axioms compactTransitive_iff_group

end TopologyByExample.CWComplexes
