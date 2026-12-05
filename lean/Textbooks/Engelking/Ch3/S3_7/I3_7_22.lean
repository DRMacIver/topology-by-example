import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- The fold map from the disjoint sum of a locally finite closed cover to the space is proper.
Fibres are finite, and images of closed sets are locally finite unions of closed sets. -/
private theorem sigma_fold_isProperMap {X : Type u} [TopologicalSpace X] {S : Type u}
    (F : S → Set X) (hClosed : ∀ s, IsClosed (F s)) (hLF : LocallyFiniteFamily F) :
    IsProperMap (fun p : (Σ s, ↥(F s)) => p.2.val) := by
  have hcl : IsClosedMap (fun p : (Σ s, ↥(F s)) => p.2.val) := by
    intro C hC
    have hEq : (fun p : (Σ s, ↥(F s)) => p.2.val) '' C
        = ⋃ s, Subtype.val '' ((fun y : ↥(F s) => (⟨s, y⟩ : Σ s, ↥(F s))) ⁻¹' C) := by
      ext x
      constructor
      · rintro ⟨⟨s, y⟩, hp, rfl⟩
        exact Set.mem_iUnion.2 ⟨s, y, hp, rfl⟩
      · intro hx
        obtain ⟨s, y, hp, rfl⟩ := Set.mem_iUnion.1 hx
        exact ⟨⟨s, y⟩, hp, rfl⟩
    rw [hEq]
    have hLF' : LocallyFinite F := locallyFiniteFamily_iff.1 hLF
    refine LocallyFinite.isClosed_iUnion (hLF'.subset fun s => ?_) fun s => ?_
    · rintro _ ⟨y, _, rfl⟩
      exact y.2
    · exact (hClosed s).isClosedEmbedding_subtypeVal.isClosedMap _
        (hC.preimage continuous_sigmaMk)
  have hfib : ∀ x : X, IsCompact ((fun p : (Σ s, ↥(F s)) => p.2.val) ⁻¹' {x}) := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hLF x
    apply Set.Finite.isCompact
    refine Set.Finite.of_finite_image (f := fun p : (Σ s, ↥(F s)) => p.1) (hfin.subset ?_) ?_
    · rintro _ ⟨⟨s, y⟩, hp, rfl⟩
      have hyx : (y : X) = x := hp
      exact ⟨y.val, by rw [hyx]; exact hU.2, y.2⟩
    · rintro ⟨s, y⟩ hp ⟨t, z⟩ hq hpq
      dsimp only at hpq
      subst hpq
      have h1 : (y : X) = x := hp
      have h2 : (z : X) = x := hq
      have hyz : y = z := Subtype.ext (h1.trans h2.symm)
      subst hyz
      rfl
  exact isProperMap_iff_isClosedMap_and_compact_fibers.2
    ⟨continuous_sigma fun s => continuous_subtype_val, hcl, hfib⟩

/-- Engelking 3.7.22. Let `P` be a finitely additive topological property which is an invariant of
perfect mappings. If a space `X` is covered by finitely many closed subspaces, each Hausdorff and
having `P`, then `X` has `P`. -/
theorem finitelyAdditive_invariant_perfect_of_finite_closed_cover
    {P : SpaceProperty.{u}}
    (hTop : IsTopologicalProperty P)
    (hFin : IsFinitelyAdditive P)
    (hPerf : IsInvariantOf P perfectMappingClass)
    (X : Type u) [TopologicalSpace X]
    {S : Type u} (hS : Finite S) (F : S → Set X)
    (hClosed : ∀ s, IsClosed (F s))
    (hCover : IsCover F)
    (hT2 : ∀ s, T2Space ↥(F s))
    (hP : ∀ s, P ↥(F s)) :
    P X := by
  have _ := hTop -- not needed: finite additivity and invariance suffice
  have : ∀ s, T2Space ↥(F s) := hT2
  have : Finite S := hS
  have hLF : LocallyFiniteFamily F :=
    locallyFiniteFamily_iff.2 (locallyFinite_of_finite F)
  have hsig : P (Σ s, ↥(F s)) := hFin S (fun s => ↥(F s)) hS hP
  have hproper := sigma_fold_isProperMap F hClosed hLF
  have : T2Space (Σ s, ↥(F s)) := inferInstance
  have hsurj : Function.Surjective (fun p : (Σ s, ↥(F s)) => p.2.val) := by
    intro x
    have hx : x ∈ ⋃ s, F s := hCover ▸ Set.mem_univ x
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  exact hPerf (Σ s, ↥(F s)) X (fun p => p.2.val)
    (isPerfectMapping_iff_isProperMap.2 ⟨inferInstance, hproper⟩)
    (continuous_sigma fun s => continuous_subtype_val) hsurj hsig

/-- Engelking 3.7.22. Let `P` be an additive topological property which is an invariant of perfect
mappings. If a space `X` is covered by a locally finite family of closed subspaces, each Hausdorff
and having `P`, then `X` has `P`. -/
theorem additive_invariant_perfect_of_locallyFinite_closed_cover
    {P : SpaceProperty.{u}}
    (hTop : IsTopologicalProperty P)
    (hAdd : IsAdditive P)
    (hPerf : IsInvariantOf P perfectMappingClass)
    (X : Type u) [TopologicalSpace X]
    {S : Type u} (F : S → Set X)
    (hClosed : ∀ s, IsClosed (F s))
    (hLF : LocallyFiniteFamily F)
    (hCover : IsCover F)
    (hT2 : ∀ s, T2Space ↥(F s))
    (hP : ∀ s, P ↥(F s)) :
    P X := by
  have _ := hTop -- not needed: additivity and invariance suffice
  have : ∀ s, T2Space ↥(F s) := hT2
  have hsig : P (Σ s, ↥(F s)) := hAdd S (fun s => ↥(F s)) hP
  have hproper := sigma_fold_isProperMap F hClosed hLF
  have : T2Space (Σ s, ↥(F s)) := inferInstance
  have hsurj : Function.Surjective (fun p : (Σ s, ↥(F s)) => p.2.val) := by
    intro x
    have hx : x ∈ ⋃ s, F s := hCover ▸ Set.mem_univ x
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  exact hPerf (Σ s, ↥(F s)) X (fun p => p.2.val)
    (isPerfectMapping_iff_isProperMap.2 ⟨inferInstance, hproper⟩)
    (continuous_sigma fun s => continuous_subtype_val) hsurj hsig

end Engelking
