import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_15
import Engelking.Ch3.S3_4.I3_4_12
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.4.19. Let `Y` be a regular space and `X` an arbitrary space. If a set `F` of
continuous maps `X → Y`, with the topology of pointwise convergence, is compact, and the restriction
of the evaluation mapping to `F × X` is continuous, then `F` is an evenly continuous family of
mappings. -/
theorem isEvenlyContinuous_image_of_isCompact_pointwise_of_continuousOn_evaluation
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsRegularSpace Y) (F : Set C(X, Y))
    (hF : @IsCompact C(X, Y) (pointwiseTopology X Y) F)
    (hΩ : @ContinuousOn (C(X, Y) × X) Y
      (@instTopologicalSpaceProd C(X, Y) X (pointwiseTopology X Y) _) _
      (evaluationMap X Y) (F ×ˢ univ)) :
    IsEvenlyContinuous ((fun g : C(X, Y) => (g : X → Y)) '' F) := by
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  have _ : RegularSpace Y := (isRegularSpace_iff.1 hY).2
  intro x y V hV
  obtain ⟨hVo, hyV⟩ := hV
  -- Regularity gives a closed neighbourhood inside `V`; its interior `W` has closure inside `V`.
  obtain ⟨t, htn, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hyV)
  have hWo : IsOpen (interior t) := isOpen_interior
  have hyW : y ∈ interior t := mem_interior_iff_mem_nhds.2 htn
  have hclW : closure (interior t) ⊆ V := (closure_minimal interior_subset htc).trans htV
  -- `F₀ = F ∩ M({x}, closure W)` is compact, by Lemma 3.4.12.
  have hF0 : @IsCompact C(X, Y) (pointwiseTopology X Y)
      (F ∩ Mset ({x} : Set X) (closure (interior t))) :=
    @IsCompact.inter_right _ (pointwiseTopology X Y) F _ hF
      (isClosed_Mset_pointwiseTopology ({x} : Set X) isClosed_closure)
  -- Continuity of the evaluation on `F × X` gives an open set `u` with `Ω⁻¹(V) ∩ (F × X) = u ∩ (F × X)`.
  obtain ⟨u, hu, huEq⟩ := continuousOn_iff'.1 hΩ V hVo
  have hsub : (F ∩ Mset ({x} : Set X) (closure (interior t))) ×ˢ ({x} : Set X) ⊆ u := by
    rintro ⟨f, z⟩ ⟨⟨hfF, hfM⟩, hz⟩
    have hzx : z = x := Set.mem_singleton_iff.1 hz
    have hfV : f x ∈ V := hclW (mem_Mset_iff.1 hfM x (Set.mem_singleton x))
    have hmem : (f, z) ∈ evaluationMap X Y ⁻¹' V ∩ (F ×ˢ univ) := by
      refine ⟨?_, Set.mk_mem_prod hfF (Set.mem_univ z)⟩
      show f z ∈ V
      rw [hzx]
      exact hfV
    rw [huEq] at hmem
    exact hmem.1
  -- Lemma 3.1.15 gives a box `U × Vx` around `F₀ × {x}` inside `u`.
  obtain ⟨U, Vx, hUo, hVxo, hsubU, hUV⟩ :=
    exists_open_prod_between_isCompact_prod_singleton hF0 x hu hsub
  have main : ∀ g ∈ F, g x ∈ interior t → ∀ z ∈ Vx, g z ∈ V := by
    intro g hgF hgW z hz
    have hgM : g ∈ Mset ({x} : Set X) (closure (interior t)) := mem_Mset_iff.2 fun a ha => by
      rw [Set.mem_singleton_iff.1 ha]
      exact subset_closure hgW
    have hgx : (g, x) ∈ (F ∩ Mset ({x} : Set X) (closure (interior t))) ×ˢ ({x} : Set X) :=
      Set.mk_mem_prod ⟨hgF, hgM⟩ (Set.mem_singleton x)
    have hgU : g ∈ U := (hsubU hgx).1
    have hmem : (g, z) ∈ u := hUV (Set.mk_mem_prod hgU hz)
    have h3 : (g, z) ∈ evaluationMap X Y ⁻¹' V ∩ (F ×ˢ univ) := by
      rw [huEq]
      exact ⟨hmem, Set.mk_mem_prod hgF (Set.mem_univ z)⟩
    exact h3.1
  by_cases hx : x ∈ Vx
  · refine ⟨Vx, interior t, ⟨hVxo, hx⟩, ⟨hWo, hyW⟩, ?_⟩
    rintro _ ⟨g, hgF, rfl⟩ hgW z hz
    exact main g hgF hgW z hz
  · -- Then no member of `F` sends `x` into `W`, since such a member would force `x ∈ Vx`.
    refine ⟨univ, interior t, ⟨isOpen_univ, Set.mem_univ x⟩, ⟨hWo, hyW⟩, ?_⟩
    rintro _ ⟨g, hgF, rfl⟩ hgW
    exfalso
    apply hx
    have hgM : g ∈ Mset ({x} : Set X) (closure (interior t)) := mem_Mset_iff.2 fun a ha => by
      rw [Set.mem_singleton_iff.1 ha]
      exact subset_closure hgW
    exact (hsubU (Set.mk_mem_prod ⟨hgF, hgM⟩ (Set.mem_singleton x))).2

end Engelking
