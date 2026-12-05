import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_4.I1_4_13
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a continuous closed map with compact fibres whose codomain is paracompact has a
paracompact domain (the locally finite part of the book's argument). -/
private theorem paracompactSpace_of_perfect {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hcm : IsClosedMapping f)
    (hfib : ∀ y : Y, IsCompact (f ⁻¹' {y})) (hY : ParacompactSpace Y) : ParacompactSpace X := by
  refine ⟨fun ι s hs hcov => ?_⟩
  -- each fibre is covered by finitely many of the sets `s i`
  have hS : ∀ y : Y, ∃ F : Finset ι, f ⁻¹' {y} ⊆ ⋃ i ∈ F, s i := fun y =>
    (hfib y).elim_finite_subcover s hs (fun x _ => by rw [hcov]; exact mem_univ x)
  choose S hS using hS
  -- by 1.4.13, a neighbourhood of `y` whose preimage lies in the finite union over `S y`
  have hV : ∀ y : Y, ∃ V : Set Y, IsNbhd y V ∧ f ⁻¹' V ⊆ ⋃ i ∈ S y, s i := fun y =>
    (isClosedMapping_iff_forall_nbhd_preimage_subset hf).1 hcm y _
      (isOpen_biUnion fun i _ => hs i) (hS y)
  choose V hV using hV
  have hVo : ∀ y, IsOpen (V y) := fun y => (hV y).1.1
  have hVcov : ⋃ y, V y = univ := eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, (hV y).1.2⟩
  -- a locally finite open refinement of `{V y}` in `Y`
  obtain ⟨β, W, hWo, hWcov, hWf, hWV⟩ := hY.locallyFinite_refinement Y V hVo hVcov
  choose yb hyb using hWV
  refine ⟨Σ b : β, ↥(S (yb b)), fun p => f ⁻¹' (W p.1) ∩ s p.2.1, ?_, ?_, ?_, ?_⟩
  · exact fun p => ((hWo p.1).preimage hf).inter (hs _)
  · refine eq_univ_of_forall fun x => ?_
    have hx : f x ∈ ⋃ b, W b := by rw [hWcov]; exact mem_univ _
    obtain ⟨b, hb⟩ := mem_iUnion.1 hx
    have hxS : x ∈ ⋃ i ∈ S (yb b), s i := (hV (yb b)).2 (hyb b hb)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 hxS
    exact mem_iUnion.2 ⟨⟨b, ⟨i, hi⟩⟩, ⟨hb, hxi⟩⟩
  · intro x
    obtain ⟨N, hN, hNf⟩ := hWf (f x)
    refine ⟨f ⁻¹' N, hf.continuousAt.preimage_mem_nhds hN, ?_⟩
    refine (hNf.biUnion fun b _ => Set.finite_range (Sigma.mk b)).subset ?_
    rintro ⟨b, i⟩ ⟨z, ⟨⟨hzW, _⟩, hzN⟩⟩
    exact mem_iUnion₂.2 ⟨b, ⟨f z, hzW, hzN⟩, ⟨i, rfl⟩⟩
  · exact fun p => ⟨p.2.1, Set.inter_subset_right⟩

/-- Engelking 5.1.35. Paracompactness is an inverse invariant of perfect mappings: if `f` is a perfect
mapping of `X` onto a paracompact space `Y`, then `X` is paracompact. -/
theorem isInverseInvariantOf_isParacompact_perfectMappingClass :
    IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsParacompact X) perfectMappingClass := by
  intro X Y _ _ f hf hcont _ hY
  obtain ⟨hT2, hcm, hfib⟩ := hf
  exact isParacompact_iff.2 ⟨hT2, paracompactSpace_of_perfect hcont hcm hfib (isParacompact_iff.1 hY).2⟩

end Engelking
