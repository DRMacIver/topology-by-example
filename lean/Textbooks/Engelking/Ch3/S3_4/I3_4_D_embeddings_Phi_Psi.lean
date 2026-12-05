import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Helper: `Ψ_h` pulls back `M(K, U)` to `M(h(K), U)`. -/
private theorem preimage_Psi_Mset {X Y T : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace T] (h : C(T, X)) (K : Set T) (U : Set Y) :
    Psi (Y := Y) h ⁻¹' Mset K U = Mset (h '' K) U := by
  ext f
  simp only [Set.mem_preimage, Mset, Set.mem_ofPred_eq, Psi, ContinuousMap.coe_comp,
    Set.image_comp, Set.image_image]

/-- Helper: the compact subspaces `C'` of the lifting hypothesis are `IsCompactSpace` in the
Engelking sense, and their Mathlib compactness is the `CompactSpace` part. -/
private theorem isCompact_of_isCompactSpace {X : Type u} [TopologicalSpace X] {C : Set X}
    (hC : IsCompactSpace ↥C) : IsCompact C :=
  isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hC).2

/-- Helper: a compact subset of a compact space `T` pulled back along a continuous map to a
Hausdorff space is again compact (in the Engelking sense) when it is a preimage of a compact set. -/
private theorem preimage_compact_lift {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]
    [T2Space X] [T2Space T] [CompactSpace T] (h : T → X) (hh : Continuous h)
    (hsurj : Function.Surjective h) :
    ∀ C : Set X, IsCompact C → ∃ C' : Set T, IsCompactSpace ↥C' ∧ h '' C' = C := by
  intro C hC
  have hclosed : IsClosed (h ⁻¹' C) := hC.isClosed.preimage hh
  have hcpt : IsCompact (h ⁻¹' C) := hclosed.isCompact
  refine ⟨h ⁻¹' C, ?_, Set.image_preimage_eq C hsurj⟩
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcpt⟩

/-- Engelking 3.4.D.embeddings-Phi-Psi. Under the standing hypotheses of the item (a homeomorphic
embedding `i : Y → Z`; a continuous `h : T → X` into a Hausdorff space `X` such that every compact
subset of `X` is the image of a compact subspace of `T`, i.e. a Hausdorff quasi-compact subset), the map `Φ_i : Y^X → Z^X` is a homeomorphic
embedding with respect to the compact-open topologies. -/
theorem isEmbedding_Phi_of_compact_lifting {X Y Z T : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace T]
    (i : Y → Z) (hi : Topology.IsEmbedding i)
    (h : T → X) (hh : Continuous h) [T2Space X]
    (hlift : ∀ C : Set X, IsCompact C → ∃ C' : Set T, IsCompactSpace ↥C' ∧ h '' C' = C) :
    Topology.IsEmbedding (Phi (X := X) (⟨i, hi.continuous⟩ : C(Y, Z))) := by
  -- Postcomposition with an embedding is an embedding for the compact-open topology; this
  -- needs no compactness, so the lifting hypotheses are not used.
  have _hh := hh
  have _hlift := hlift
  exact ContinuousMap.isEmbedding_postcomp (⟨i, hi.continuous⟩ : C(Y, Z)) hi

/-- Engelking 3.4.D.embeddings-Phi-Psi. Under the same standing hypotheses (a homeomorphic embedding
`i : Y → Z`; a continuous `h : T → X` into a Hausdorff space `X` with the compact-lifting property as above), the
map `Ψ_h : Y^X → Y^T` is a homeomorphic embedding with respect to the compact-open topologies. -/
theorem isEmbedding_Psi_of_compact_lifting {X Y Z T : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace T]
    (i : Y → Z) (hi : Topology.IsEmbedding i)
    (h : T → X) (hh : Continuous h) [T2Space X]
    (hlift : ∀ C : Set X, IsCompact C → ∃ C' : Set T, IsCompactSpace ↥C' ∧ h '' C' = C) :
    Topology.IsEmbedding (Psi (Y := Y) (⟨h, hh⟩ : C(T, X))) := by
  -- `Ψ_h` does not involve `i`, so the embedding hypothesis on `i` is not needed here.
  have _hi := hi
  -- Injectivity: `h` hits every point (lift the compact set `{x}`).
  have hinj : Function.Injective (Psi (Y := Y) (⟨h, hh⟩ : C(T, X))) := by
    intro f g hfg
    ext x
    obtain ⟨C', -, hC'⟩ := hlift {x} isCompact_singleton
    have hx : x ∈ h '' C' := by rw [hC']; exact Set.mem_singleton x
    obtain ⟨t, -, rfl⟩ := hx
    exact DFunLike.congr_fun hfg t
  refine ⟨⟨le_antisymm ?_ ?_⟩, hinj⟩
  · -- `Ψ_h` is continuous: it pulls back the subbasic sets `M(K, U)` to the open sets `M(h(K), U)`.
    rw [compactOpen_eq_generateFrom_Mset (X := T) (Y := Y), induced_generateFrom_eq,
      TopologicalSpace.le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨_, ⟨K, U, hK, hU, rfl⟩, rfl⟩
    rw [preimage_Psi_Mset]
    exact isOpen_Mset_of_compact (hK.image hh) hU
  · -- Conversely, each subbasic set `M(C, U)` is the preimage of `M(C', U)` where `h(C') = C`.
    rw [compactOpen_eq_generateFrom_Mset (X := X) (Y := Y)]
    refine le_generateFrom ?_
    rintro _ ⟨C, U, hC, hU, rfl⟩
    obtain ⟨C', hC'cpt, hC'⟩ := hlift C hC
    refine isOpen_induced_iff.2 ⟨Mset C' U, isOpen_Mset_of_compact
      (isCompact_of_isCompactSpace hC'cpt) hU, ?_⟩
    rw [preimage_Psi_Mset, ContinuousMap.coe_mk, hC']

/-- Engelking 3.4.D.embeddings-Phi-Psi, the "in particular" clause. If `T` is a compact space and
`h : T → X` is a continuous surjection onto a Hausdorff space `X`, and `i : Y → Z` is a homeomorphic
embedding, then `Φ_i : Y^X → Z^X` is a homeomorphic embedding with respect to the compact-open
topologies. -/
theorem isEmbedding_Phi_of_compact_surjection {X Y Z T : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace T]
    (i : Y → Z) (hi : Topology.IsEmbedding i)
    (h : T → X) (hh : Continuous h) [T2Space X]
    (hT : Engelking.IsCompactSpace T) (hsurj : Function.Surjective h) :
    Topology.IsEmbedding (Phi (X := X) (⟨i, hi.continuous⟩ : C(Y, Z))) := by
  have : T2Space T := (isCompactSpace_iff.1 hT).1
  have : CompactSpace T := (isCompactSpace_iff.1 hT).2
  exact isEmbedding_Phi_of_compact_lifting i hi h hh (preimage_compact_lift h hh hsurj)

/-- Engelking 3.4.D.embeddings-Phi-Psi, the "in particular" clause. If `T` is a compact space and
`h : T → X` is a continuous surjection onto a Hausdorff space `X`, and `i : Y → Z` is a homeomorphic
embedding, then `Ψ_h : Y^X → Y^T` is a homeomorphic embedding with respect to the compact-open
topologies. -/
theorem isEmbedding_Psi_of_compact_surjection {X Y Z T : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace T]
    (i : Y → Z) (hi : Topology.IsEmbedding i)
    (h : T → X) (hh : Continuous h) [T2Space X]
    (hT : Engelking.IsCompactSpace T) (hsurj : Function.Surjective h) :
    Topology.IsEmbedding (Psi (Y := Y) (⟨h, hh⟩ : C(T, X))) := by
  have : T2Space T := (isCompactSpace_iff.1 hT).1
  have : CompactSpace T := (isCompactSpace_iff.1 hT).2
  exact isEmbedding_Psi_of_compact_lifting i hi h hh (preimage_compact_lift h hh hsurj)

end Engelking
