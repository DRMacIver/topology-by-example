import Engelking.Glossary.Ch5
import Engelking.Ch3.S3_8.I3_8_15
import Engelking.Ch5.S5_3.I5_3_11
open Set Topology
namespace Engelking

universe u

/-- A strongly paracompact space is paracompact: a star-finite open cover is locally finite (§5.2). -/
private theorem private_isParacompact_of_isStronglyParacompact {X : Type u} [TopologicalSpace X]
    (h : IsStronglyParacompact X) : IsParacompact X := by
  obtain ⟨h2, hs⟩ := h
  refine ⟨h2, fun S A hA => ?_⟩
  obtain ⟨T, B, hB, hR, hsf⟩ := hs S A hA
  exact ⟨T, B, hB, hR, IsStarFinite.locallyFiniteFamily_of_isOpenCover hB hsf⟩

/-- Engelking 5.3.12. The Cartesian product of two strongly paracompact spaces need not be strongly paracompact:
there are strongly paracompact spaces `X` and `Y` whose product `X × Y` is not strongly paracompact. The book
obtains this from 5.3.11 (Lindelöf spaces are strongly paracompact) and Example 3.8.15. The book names no
particular pair, so the statement is existential. -/
theorem exists_isStronglyParacompact_prod_not_isStronglyParacompact :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsStronglyParacompact X ∧ IsStronglyParacompact Y ∧ ¬ IsStronglyParacompact (X × Y) := by
  -- Take two copies of the Lindelöf Sorgenfrey line, lifted to the universe `u`. Lindelöf spaces are
  -- strongly paracompact (5.3.11). If the product were strongly paracompact, it would be paracompact,
  -- hence normal, contradicting the non-normality of the Sorgenfrey plane (Example 3.8.15).
  have hL : IsLindelofSpace (ULift.{u} SorgenfreyLine) := by
    obtain ⟨hT3, hL0⟩ := isLindelofSpace_iff_mathlib.1 isLindelofSpace_sorgenfreyLine
    have := hT3
    have := hL0
    have : LindelofSpace (ULift.{u} SorgenfreyLine) :=
      Topology.IsClosedEmbedding.LindelofSpace Homeomorph.ulift.isClosedEmbedding
    exact isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  refine ⟨ULift.{u} SorgenfreyLine, ULift.{u} SorgenfreyLine, inferInstance, inferInstance,
    isStronglyParacompact_of_isLindelofSpace hL, isStronglyParacompact_of_isLindelofSpace hL, ?_⟩
  intro hP
  -- A strongly paracompact space is paracompact, and paracompact Hausdorff spaces are normal.
  obtain ⟨hT2, hpc⟩ := isParacompact_iff.1 (private_isParacompact_of_isStronglyParacompact hP)
  have := hT2
  have := hpc
  have hN : NormalSpace (ULift.{u} SorgenfreyLine × ULift.{u} SorgenfreyLine) := inferInstance
  -- Transport normality and `T₁` along the homeomorphism with the product of the two Sorgenfrey lines.
  let e : (ULift.{u} SorgenfreyLine × ULift.{u} SorgenfreyLine) ≃ₜ (SorgenfreyLine × SorgenfreyLine) :=
    Homeomorph.prodCongr Homeomorph.ulift Homeomorph.ulift
  have hN' : NormalSpace (SorgenfreyLine × SorgenfreyLine) := e.normalSpace
  have hT1 : T1Space (SorgenfreyLine × SorgenfreyLine) := e.symm.isEmbedding.t1Space
  exact sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace (isNormalSpace_iff.2 ⟨hT1, hN'⟩)

end Engelking
