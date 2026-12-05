import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_12
open Set Topology
namespace Engelking

universe u

/-- The evaluation identification of `C(TwoPoint, Y)` with `Y × Y`, through the functions
`TwoPoint → Y`: a function is determined by its values at the two points. -/
private def twoPointArrowHomeo (Y : Type*) [TopologicalSpace Y] : (TwoPoint → Y) ≃ₜ Y × Y where
  toFun f := (f false, f true)
  invFun p := fun b => Bool.rec p.1 p.2 (b : Bool)
  left_inv f := by
    funext b
    cases b <;> rfl
  right_inv p := rfl
  continuous_toFun := Continuous.prodMk (continuous_apply _) (continuous_apply _)
  continuous_invFun := continuous_pi fun b => by
    cases b
    · exact continuous_fst
    · exact continuous_snd

/-- Normality is preserved by homeomorphisms. -/
private theorem isNormalSpace_of_homeomorph {X : Type*} {Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Z] (h : X ≃ₜ Z) (hX : IsNormalSpace X) : IsNormalSpace Z := by
  rw [isNormalSpace_iff_t4Space] at hX ⊢
  exact h.t4Space

/-- Engelking 3.4.D.not-normal. The compact-open space `Y^X` need not be normal, even when `Y` is
perfectly normal and `X` is the two-point discrete space: there is a perfectly normal `Y` for which
`C(TwoPoint, Y)`, with the compact-open topology, is not normal. -/
theorem exists_perfectlyNormal_compactOpen_not_normal :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), IsPerfectlyNormal Y ∧
      ¬ IsNormalSpace C(TwoPoint, Y) := by
  refine ⟨ULift.{u, 0} SorgenfreyLine, inferInstance, ?_, ?_⟩
  · have h6 : T6Space SorgenfreyLine := by
      rw [← isPerfectlyNormal_iff_t6Space]
      exact sorgenfreyLine_isPerfectlyNormal
    rw [isPerfectlyNormal_iff_t6Space]
    exact Homeomorph.ulift.isEmbedding.t6Space
  · intro hN
    let e : C(TwoPoint, ULift.{u, 0} SorgenfreyLine) ≃ₜ (SorgenfreyLine × SorgenfreyLine) :=
      ContinuousMap.homeoFnOfDiscrete.trans
        ((twoPointArrowHomeo (ULift.{u, 0} SorgenfreyLine)).trans
          (Homeomorph.prodCongr Homeomorph.ulift Homeomorph.ulift))
    exact sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace
      (isNormalSpace_of_homeomorph e hN)

end Engelking
