import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_11.I3_11_4
import Engelking.Ch3.S3_11.I3_11_5

open Set Topology

namespace Engelking

universe u

/-- Private helper: realcompactness is invariant under homeomorphisms. -/
private theorem i3118_realcompact_of_homeomorph {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (hX : IsRealcompactSpace X) : IsRealcompactSpace Y := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, f ∘ e.symm, hf.comp e.symm.isEmbedding, ?_⟩
  rw [e.symm.surjective.range_comp f]
  exact hfc

/-- Private helper: a space admitting a closed embedding into `ι → ℝ`, for a type `ι` in the universe
`u`, is realcompact. The coordinates are reindexed along `ι ≃ (#ι).out`. -/
private theorem i3118_isRealcompactSpace_of_closedEmbedding {Z : Type u} [TopologicalSpace Z]
    {ι : Type u} {P : Z → (ι → ℝ)} (hP : IsClosedEmbedding P) : IsRealcompactSpace Z := by
  let Q : (ι → ℝ) ≃ₜ RealPower (Cardinal.mk ι) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk ι).out => ℝ)
      (Cardinal.outMkEquiv (α := ι)).symm
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨Cardinal.mk ι, Q ∘ P, Q.isEmbedding.comp hP.isEmbedding, ?_⟩
  rw [Set.range_comp]
  exact Q.isClosed_image.2 hP.isClosed_range

/-- Private helper: the product of two realcompact spaces is realcompact. The product embeds as a
closed subspace of `RealPower m × RealPower n`, which is homeomorphic to a power of `ℝ` indexed by the
disjoint union of the two index types. -/
private theorem i3118_isRealcompactSpace_prod {X B : Type u} [TopologicalSpace X]
    [TopologicalSpace B] (hX : IsRealcompactSpace X) (hB : IsRealcompactSpace B) :
    IsRealcompactSpace (X × B) := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  obtain ⟨n, g, hg, hgc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hB
  -- the product of the two closed embeddings is a closed embedding
  have hP : IsClosedEmbedding (Prod.map f g) :=
    Topology.IsClosedEmbedding.prodMap ⟨hf, hfc⟩ ⟨hg, hgc⟩
  -- reindex the two coordinate blocks as one power of `ℝ`
  let e := (Homeomorph.sumArrowHomeomorphProdArrow (X := ℝ) (ι := m.out) (ι' := n.out)).symm
  exact i3118_isRealcompactSpace_of_closedEmbedding (P := e ∘ Prod.map f g)
    (e.isClosedEmbedding.comp hP)

/-- Engelking 3.11.8. If `f : X → Y` is continuous, `X` is realcompact and `Y` is Hausdorff, then for
every realcompact subspace `B` of `Y` the preimage `f⁻¹(B)` is realcompact (with the subspace topology). -/
theorem isRealcompactSpace_preimage_of_continuous {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] (hX : IsRealcompactSpace X) {f : X → Y} (hf : Continuous f) {B : Set Y}
    (hB : IsRealcompactSpace B) :
    IsRealcompactSpace (f ⁻¹' B) := by
  -- the product `X × B` is realcompact
  have hprod : IsRealcompactSpace (X × B) := i3118_isRealcompactSpace_prod hX hB
  -- the graph of `f` restricted to `B` is closed in `X × B`, since `Y` is Hausdorff
  have hGc : IsClosed {p : X × B | ((p.2 : B) : Y) = f p.1} :=
    isClosed_eq (continuous_subtype_val.comp continuous_snd) (hf.comp continuous_fst)
  -- so the graph is realcompact by 3.11.4
  have hG : IsRealcompactSpace {p : X × B | ((p.2 : B) : Y) = f p.1} :=
    isRealcompactSpace_of_isClosed hprod hGc
  -- a point of the graph has its first coordinate in `f⁻¹(B)`
  have hmem : ∀ p : {p : X × B | ((p.2 : B) : Y) = f p.1}, p.1.1 ∈ f ⁻¹' B := by
    intro p
    have h2 : ((p.1.2 : B) : Y) = f p.1.1 := p.2
    show f p.1.1 ∈ B
    rw [← h2]
    exact p.1.2.2
  -- `f⁻¹(B)` is homeomorphic to this graph, via `x ↦ (x, f x)`
  let e : (f ⁻¹' B) ≃ₜ {p : X × B | ((p.2 : B) : Y) = f p.1} :=
    { toFun := fun x => ⟨(x.1, ⟨f x.1, x.2⟩), rfl⟩
      invFun := fun p => ⟨p.1.1, hmem p⟩
      left_inv := fun x => rfl
      right_inv := by
        rintro ⟨⟨x, b⟩, hxb⟩
        dsimp only
        exact Subtype.ext (Prod.ext rfl (Subtype.ext hxb.symm))
      continuous_toFun := Continuous.subtype_mk
        (continuous_subtype_val.prodMk
          (Continuous.subtype_mk (hf.comp continuous_subtype_val) fun x => x.2))
        fun _ => rfl
      continuous_invFun := Continuous.subtype_mk
        (continuous_fst.comp continuous_subtype_val) hmem }
  exact i3118_realcompact_of_homeomorph e.symm hG

end Engelking
