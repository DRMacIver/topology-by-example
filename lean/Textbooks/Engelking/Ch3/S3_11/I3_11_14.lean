import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_26
import Engelking.Ch3.S3_11.I3_11_1
import Engelking.Ch3.S3_11.I3_11_4
import Engelking.Ch3.S3_11.I3_11_5
open Set Topology
namespace Engelking

universe u

/-- Private helper: realcompactness is invariant under homeomorphisms. -/
private theorem i3114_realcompact_of_homeomorph {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (hX : IsRealcompactSpace X) : IsRealcompactSpace Y := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, f ∘ e.symm, hf.comp e.symm.isEmbedding, ?_⟩
  rw [e.symm.surjective.range_comp f]
  exact hfc

/-- Private helper: a space with a closed embedding into `ι → ℝ` (with `ι` in the universe `u`) is
realcompact; the coordinates are reindexed along `ι ≃ (#ι).out`. -/
private theorem i3114_realcompact_of_closedEmbedding {Z : Type u} [TopologicalSpace Z]
    {ι : Type u} {P : Z → (ι → ℝ)} (hP : IsClosedEmbedding P) : IsRealcompactSpace Z := by
  let Q : (ι → ℝ) ≃ₜ RealPower (Cardinal.mk ι) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk ι).out => ℝ)
      (Cardinal.outMkEquiv (α := ι)).symm
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨Cardinal.mk ι, Q ∘ P, Q.isEmbedding.comp hP.isEmbedding, ?_⟩
  rw [Set.range_comp]
  exact Q.isClosed_image.2 hP.isClosed_range

/-- Private helper: the product of two realcompact spaces is realcompact. -/
private theorem i3114_realcompact_prod {X B : Type u} [TopologicalSpace X]
    [TopologicalSpace B] (hX : IsRealcompactSpace X) (hB : IsRealcompactSpace B) :
    IsRealcompactSpace (X × B) := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  obtain ⟨n, g, hg, hgc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hB
  have hP : IsClosedEmbedding (Prod.map f g) :=
    Topology.IsClosedEmbedding.prodMap ⟨hf, hfc⟩ ⟨hg, hgc⟩
  let e := (Homeomorph.sumArrowHomeomorphProdArrow (X := ℝ) (ι := m.out) (ι' := n.out)).symm
  exact i3114_realcompact_of_closedEmbedding (P := e ∘ Prod.map f g)
    (e.isClosedEmbedding.comp hP)

/-- Engelking 3.11.14. Realcompactness is preserved backwards along a perfect mapping: if a Tychonoff
space `X` admits a perfect mapping `f` onto a realcompact space `Y`, then `X` is realcompact. -/
theorem isRealcompactSpace_of_isPerfectMapping
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (f : X → Y) (hf : IsPerfectMapping f) (hY : IsRealcompactSpace Y) :
    IsRealcompactSpace X := by
  -- Realcompactness is a topological property (invariant under homeomorphisms).
  have hP : IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => IsRealcompactSpace X) := by
    intro A B _ _ g hg _ _ hA
    have hg' : IsHomeomorphism g := hg
    obtain ⟨e, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hg'
    exact i3114_realcompact_of_homeomorph e hA
  -- Realcompactness is hereditary with respect to closed subspaces (3.11.4).
  have hHered : IsHereditaryWrtClosed (fun (X : Type u) [TopologicalSpace X] => IsRealcompactSpace X) :=
    fun _ _ hX M hM => isRealcompactSpace_of_isClosed hX hM
  -- Multiplying a realcompact space by a compact space keeps it realcompact.
  have hMult : ∀ (Z : Type u) [TopologicalSpace Z], IsCompactSpace Z →
      ∀ (X : Type u) [TopologicalSpace X], IsRealcompactSpace X → IsRealcompactSpace (X × Z) := by
    intro Z _ hZ X _ hX'
    exact i3114_realcompact_prod hX'
      ((isCompactSpace_iff_isPseudocompactSpace_and_isRealcompactSpace.mp hZ).2)
  exact hasProperty_of_isPerfectMapping_to_hasProperty
    (P := fun (X : Type u) [TopologicalSpace X] => IsRealcompactSpace X) hP hHered hMult
    hX f hf hY

end Engelking
