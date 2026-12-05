import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_3.I4_3_20

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.3.24. If `M` is a subspace of a metrizable space `X` and `M` is completely metrizable
(with the subspace topology), then `M` is a `G_δ`-set in `X`. -/
theorem isGδ_of_isCompletelyMetrizableSpace_subset (X : Type u) [TopologicalSpace X]
    (hX : IsMetrizable X) (M : Set X)
    (hM : TopologicalSpace.IsCompletelyMetrizableSpace M) :
    IsGδ M := by
  classical
  have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have : PerfectlyNormalSpace X := inferInstance
  have : T2Space X := inferInstance
  -- `A` is the set of points of `closure M` that lie in `M`; it is dense in `closure M`.
  let A : Set (closure M) := Subtype.val ⁻¹' M
  have hA : Dense A := by
    rw [dense_iff_closure_eq]
    have h1 : closure A = Subtype.val ⁻¹' closure ((Subtype.val : closure M → X) '' A) :=
      Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image A
    have h2 : (Subtype.val : closure M → X) '' A = M := by
      ext x
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ha
      · intro hx
        exact ⟨⟨x, subset_closure hx⟩, hx, rfl⟩
    have h5 : Subtype.val ⁻¹' closure M = (univ : Set (closure M)) :=
      Set.eq_univ_of_forall fun a => a.2
    rw [h1, h2, h5]
  -- The identity inclusion of `A` into `M` is continuous.
  have hf : Continuous (fun a : A => (⟨a.1.1, a.2⟩ : M)) :=
    Continuous.subtype_mk (continuous_subtype_val.comp continuous_subtype_val) (fun a => a.2)
  -- Theorem 4.3.20 gives a `G_δ` set `B` of `closure M` containing `A`, with a continuous extension `F`.
  obtain ⟨B, hBG, hAB, F, hFc, hFext⟩ :=
    exists_gdelta_extension_of_continuous_on_dense (closure M) M hM A hA
      (fun a => ⟨a.1.1, a.2⟩) hf
  -- Compare `F` with the inclusion of `B`; they agree on `A`, hence everywhere on `B`.
  have hg : Continuous (fun x : B => ((F x : M) : X)) :=
    continuous_subtype_val.comp hFc
  have h1 : Continuous (fun x : B => ((x.1 : closure M) : X)) :=
    continuous_subtype_val.comp continuous_subtype_val
  have hS : IsClosed {x : B | ((F x : M) : X) = ((x.1 : closure M) : X)} :=
    isClosed_eq hg h1
  have hD : Dense (Subtype.val ⁻¹' A : Set B) := by
    rw [dense_iff_closure_eq]
    have h3 : closure (Subtype.val ⁻¹' A : Set B) =
        Subtype.val ⁻¹' closure ((Subtype.val : B → closure M) '' (Subtype.val ⁻¹' A)) :=
      Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image _
    have h4 : (Subtype.val : B → closure M) '' (Subtype.val ⁻¹' A) = A := by
      rw [Subtype.image_preimage_coe, inter_eq_right.2 hAB]
    rw [h3, h4, hA.closure_eq, preimage_univ]
  have hDS : (Subtype.val ⁻¹' A : Set B) ⊆ {x : B | ((F x : M) : X) = ((x.1 : closure M) : X)} := by
    intro x hx
    have key := hFext ⟨x.1, hx⟩ x.2
    exact congrArg Subtype.val key
  have hall : ∀ x : B, ((F x : M) : X) = ((x.1 : closure M) : X) := by
    have hsub := closure_minimal hDS hS
    rw [hD.closure_eq] at hsub
    intro x
    exact hsub (mem_univ x)
  -- Hence `B` consists of points of `M`.
  have hB_sub : ∀ x : B, ((x.1 : closure M) : X) ∈ M := by
    intro x
    have := (F x).2
    rw [hall x] at this
    exact this
  -- Write `B` as a countable intersection of open sets of `closure M`, and then of `X`.
  obtain ⟨W, hWo, hBeq⟩ := isGδ_iff_eq_iInter_nat.1 hBG
  choose V hVo hVf using fun n => isOpen_induced_iff.1 (hWo n)
  have hMeq : M = (⋂ n, V n) ∩ closure M := by
    ext x
    constructor
    · intro hx
      have hyB : (⟨x, subset_closure hx⟩ : closure M) ∈ B := hAB hx
      rw [hBeq] at hyB
      refine ⟨mem_iInter.2 fun n => ?_, subset_closure hx⟩
      have := mem_iInter.1 hyB n
      rw [← hVf n] at this
      exact this
    · rintro ⟨hxV, hxc⟩
      have hyB : (⟨x, hxc⟩ : closure M) ∈ B := by
        rw [hBeq]
        refine mem_iInter.2 fun n => ?_
        rw [← hVf n]
        exact mem_iInter.1 hxV n
      exact hB_sub ⟨⟨x, hxc⟩, hyB⟩
  rw [hMeq]
  exact (IsGδ.iInter_of_isOpen hVo).inter isClosed_closure.isGδ

end Engelking
