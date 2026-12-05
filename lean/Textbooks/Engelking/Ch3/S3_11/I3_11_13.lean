import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_12
import Engelking.Ch3.S3_8.I3_8_14
import Engelking.Ch3.S3_11.I3_11_4
import Engelking.Ch3.S3_11.I3_11_5
import Engelking.Ch3.S3_11.I3_11_12

open Set Topology

namespace Engelking

universe u

/-- Realcompactness is invariant under homeomorphisms: a homeomorphic copy of a realcompact space
embeds in the same power of the real line, with closed range, as the original does. -/
private theorem isRealcompactSpace_of_homeomorph {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (hX : IsRealcompactSpace X) : IsRealcompactSpace Y := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, f ∘ e.symm, hf.comp e.symm.isEmbedding, ?_⟩
  rw [e.symm.surjective.range_comp f]
  exact hfc

/-- Engelking 3.11.13. The Sorgenfrey line is a Lindelöf space, hence realcompact. -/
theorem isRealcompactSpace_sorgenfreyLine :
    IsRealcompactSpace SorgenfreyLine :=
  isRealcompactSpace_of_isLindelofSpace isLindelofSpace_sorgenfreyLine

/-- Engelking 3.11.13. The product of the Sorgenfrey line with itself is realcompact. -/
theorem isRealcompactSpace_sorgenfreyLine_prod :
    IsRealcompactSpace (SorgenfreyLine × SorgenfreyLine) := by
  have hpi : IsRealcompactSpace (∀ _ : Fin 2, SorgenfreyLine) :=
    (isRealcompactSpace_pi_iff (X := fun _ : Fin 2 => SorgenfreyLine)
      (fun _ => ⟨(0 : ℝ)⟩)).2 fun _ => isRealcompactSpace_sorgenfreyLine
  exact isRealcompactSpace_of_homeomorph (Homeomorph.piFinTwo fun _ : Fin 2 => SorgenfreyLine) hpi

/-- Engelking 3.11.13. The product of the Sorgenfrey line with itself is not normal, so it is a
non-normal realcompact space. -/
theorem not_isNormalSpace_sorgenfreyLine_prod :
    ¬ IsNormalSpace (SorgenfreyLine × SorgenfreyLine) :=
  sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace

/-- Engelking 3.11.13. The product of the Sorgenfrey line with itself contains a closed copy of the
discrete space `D(𝔠)` of cardinality the continuum. -/
theorem exists_isClosedEmbedding_discreteSpace_continuum_sorgenfreyLine_prod :
    ∃ f : DiscreteSpace (Cardinal.continuum.{0}) → SorgenfreyLine × SorgenfreyLine,
      IsClosedEmbedding f := by
  -- the antidiagonal is closed, discrete and of cardinality continuum (Example 2.3.12)
  have H1 := sorgenfreyAntidiagonal_homeomorphic_discreteContinuum
  rw [homeomorphic_iff_nonempty] at H1
  obtain ⟨H0⟩ := H1
  -- `D(𝔠)` and the discrete model of the continuum have the same cardinality
  have hcard : Cardinal.mk (DiscreteSpace (Cardinal.continuum.{0})) =
      Cardinal.mk DiscreteContinuum := by
    rw [mk_discreteSpace]
    unfold DiscreteContinuum
    rw [Cardinal.mk_out]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  let E : DiscreteSpace (Cardinal.continuum.{0}) ≃ₜ DiscreteContinuum :=
    { toEquiv := e
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  let T := E.trans H0.symm
  exact ⟨Subtype.val ∘ T,
    (IsClosed.isClosedEmbedding_subtypeVal sorgenfreyAntidiagonal_isClosed).comp
      T.isClosedEmbedding⟩

/-- Engelking 3.11.13. The discrete space `D(𝔠)` is realcompact, being a closed subspace of a
realcompact space. -/
theorem isRealcompactSpace_discreteSpace_continuum :
    IsRealcompactSpace (DiscreteSpace (Cardinal.continuum.{0})) := by
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_discreteSpace_continuum_sorgenfreyLine_prod
  obtain ⟨m, g, hg, hgc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp
      isRealcompactSpace_sorgenfreyLine_prod
  have hgf : IsClosedEmbedding (g ∘ f) :=
    (show IsClosedEmbedding g from ⟨hg, hgc⟩).comp hf
  exact (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, g ∘ f, hgf.isEmbedding, hgf.isClosed_range⟩

end Engelking
