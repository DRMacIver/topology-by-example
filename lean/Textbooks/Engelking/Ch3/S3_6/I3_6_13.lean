import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_3.I1_3_6
import Engelking.Ch3.S3_6.I3_6_5
open Set Topology
namespace Engelking

universe u

/-- A discrete space is Tychonoff: it is `T1`, and completely regular since it is discrete. -/
private theorem isTychonoff_discreteSpace (m : Cardinal.{u}) : IsTychonoff (DiscreteSpace m) := by
  rw [isTychonoff_iff]
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.6.13. For an infinite cardinal `m`, the space `βD(m)` (the Čech–Stone compactification of the
discrete space `D(m)`) has a base consisting of open-and-closed sets. -/
theorem isTopologicalBasis_isClopen_stoneCech_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    TopologicalSpace.IsTopologicalBasis {U : Set (StoneCech (DiscreteSpace m)) | IsClopen U} := by
  have _hm := hm
  have hX : IsTychonoff (DiscreteSpace m) := isTychonoff_discreteSpace m
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hU
    exact hU.isOpen
  · intro a u ha hu
    -- Regularity of the compact Hausdorff space `βD(m)` gives an open `W` with `a ∈ W` and `cl W ⊆ u`.
    obtain ⟨t, ht, htc, htu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds ha)
    set W := interior t with hW_def
    have hWo : IsOpen W := isOpen_interior
    have haW : a ∈ W := mem_interior_iff_mem_nhds.2 ht
    have hcl : closure W ⊆ u := (closure_minimal interior_subset htc).trans htu
    -- `A` is the trace of `W` on `D(m)`; every subset of a discrete space is clopen, so by 3.6.5 its closure
    -- in `βD(m)` is clopen.
    set A : Set (DiscreteSpace m) := stoneCechUnit ⁻¹' W with hA_def
    have hAclopen : IsClopen A := isClopen_discrete A
    have hcl3 := isClopen_closure_image_betaCompactification_of_isClopen hX A hAclopen
    -- By 1.3.6 (density of `D(m)`), `cl W = cl (W ∩ D(m))`.
    have hdense : closure W = closure (stoneCechUnit '' A) := by
      rw [hA_def, Set.image_preimage_eq_inter_range]
      exact closure_eq_closure_inter_of_dense denseRange_stoneCechUnit hWo
    refine ⟨closure (stoneCechUnit '' A), hcl3, ?_, ?_⟩
    · have haC : a ∈ closure W := subset_closure haW
      rw [hdense] at haC
      exact haC
    · rw [← hdense]
      exact hcl

/-- Engelking 3.6.13, literal reading. For an infinite cardinal `m`, the Čech–Stone compactification of the space
`βD(m)` has a base consisting of open-and-closed sets. The hypothesis `hX` records that `βD(m)` is Tychonoff
(it is compact Hausdorff), which is needed to form the compactification `betaCompactification` of §3.6. -/
theorem isTopologicalBasis_isClopen_betaCompactification_stoneCech_discreteSpace (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) (hX : IsTychonoff (StoneCech (DiscreteSpace m))) :
    TopologicalSpace.IsTopologicalBasis
      {U : Set (betaCompactification (StoneCech (DiscreteSpace m)) hX).Y | IsClopen U} := by
  -- `βD(m)` is compact Hausdorff, so its own unit map into `β(βD(m))` is a homeomorphism.
  have hemb : Topology.IsEmbedding
      (stoneCechUnit : StoneCech (DiscreteSpace m) → StoneCech (StoneCech (DiscreteSpace m))) :=
    (betaCompactification (StoneCech (DiscreteSpace m)) hX).isEmbedding
  have hsurj : Function.Surjective
      (stoneCechUnit : StoneCech (DiscreteSpace m) → StoneCech (StoneCech (DiscreteSpace m))) := by
    have hcl : IsClosed (range
        (stoneCechUnit : StoneCech (DiscreteSpace m) → StoneCech (StoneCech (DiscreteSpace m)))) :=
      (isCompact_range continuous_stoneCechUnit).isClosed
    have hy : ∀ y, y ∈ closure (range
        (stoneCechUnit : StoneCech (DiscreteSpace m) → StoneCech (StoneCech (DiscreteSpace m)))) := by
      intro y
      rw [denseRange_stoneCechUnit.closure_range]
      exact mem_univ y
    intro y
    rw [hcl.closure_eq] at hy
    exact Set.mem_range.1 (hy y)
  let e : StoneCech (DiscreteSpace m) ≃ₜ StoneCech (StoneCech (DiscreteSpace m)) :=
    hemb.toHomeomorphOfSurjective hsurj
  have hbase := isTopologicalBasis_isClopen_stoneCech_discreteSpace m hm
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hU
    exact hU.isOpen
  · intro a u ha hu
    obtain ⟨x, rfl⟩ := e.surjective a
    have hpre : IsOpen (e ⁻¹' u) := hu.preimage e.continuous
    obtain ⟨v, hv, hxv, hvu⟩ := hbase.exists_subset_of_mem_open (show x ∈ e ⁻¹' u from ha) hpre
    have hvc : IsClopen v := hv
    refine ⟨e '' v, ⟨e.isClosed_image.2 hvc.isClosed, e.isOpen_image.2 hvc.isOpen⟩, ⟨x, hxv, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hvu hy

end Engelking
