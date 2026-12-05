import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_12
import Engelking.Ch2.S2_6.I2_6_3
open Set Topology
namespace Engelking

/-- Engelking 2.6.7. The Sorgenfrey line is perfectly normal (cited from Section 1.5). -/
theorem isPerfectlyNormal_sorgenfreyLine : IsPerfectlyNormal SorgenfreyLine :=
  sorgenfreyLine_isPerfectlyNormal

/-- The point of the two-point discrete space `D` given by a Boolean value. -/
private def twoPointPt (b : Bool) : TwoPoint := b

/-- The evaluation map `f ↦ (f(0), f(1))` on maps `D → K`. Since `D` is discrete, every such map is
continuous, and the pair determines the map. -/
private def pointEval (f : C(TwoPoint, SorgenfreyLine)) : SorgenfreyLine × SorgenfreyLine :=
  (f (twoPointPt true), f (twoPointPt false))

/-- The inverse direction: a pair `(x, y)` gives the map sending `true ↦ x` and `false ↦ y`. -/
private def pointFun (p : SorgenfreyLine × SorgenfreyLine) : TwoPoint → SorgenfreyLine :=
  fun t => cond (t : Bool) p.1 p.2

private theorem continuous_pointFun (p : SorgenfreyLine × SorgenfreyLine) :
    Continuous (pointFun p) :=
  continuous_of_discreteTopology

/-- Bijection between maps `D → K` and pairs of points of `K`. -/
private def pointEquiv : C(TwoPoint, SorgenfreyLine) ≃ SorgenfreyLine × SorgenfreyLine where
  toFun := pointEval
  invFun p := ⟨pointFun p, continuous_pointFun p⟩
  left_inv f := by
    apply ContinuousMap.ext
    intro t
    obtain ⟨b, rfl⟩ : ∃ b : Bool, twoPointPt b = t := ⟨(t : Bool), rfl⟩
    cases b <;> rfl
  right_inv p := by
    simp [pointEval, pointFun, twoPointPt]

/-- Evaluation at a point of `D` is continuous for the topology of pointwise convergence. -/
private theorem continuous_eval_pointwise (b : Bool) :
    @Continuous C(TwoPoint, SorgenfreyLine) SorgenfreyLine (pointwiseTopology TwoPoint SorgenfreyLine)
      _ (fun f => f (twoPointPt b)) := by
  let : TopologicalSpace C(TwoPoint, SorgenfreyLine) := pointwiseTopology TwoPoint SorgenfreyLine
  exact (continuous_apply (twoPointPt b)).comp continuous_induced_dom

/-- The bijection `pointEquiv` is a homeomorphism when `C(D, K)` carries the topology of pointwise
convergence. This is the product topology on `K × K`, as in Proposition 2.6.3. -/
private def pointHomeomorph :
    @Homeomorph C(TwoPoint, SorgenfreyLine) (SorgenfreyLine × SorgenfreyLine)
      (pointwiseTopology TwoPoint SorgenfreyLine) _ :=
  letI : TopologicalSpace C(TwoPoint, SorgenfreyLine) := pointwiseTopology TwoPoint SorgenfreyLine
  { toEquiv := pointEquiv
    continuous_toFun := by
      exact (continuous_eval_pointwise true).prodMk (continuous_eval_pointwise false)
    continuous_invFun := by
      refine continuous_induced_rng.2 ?_
      refine continuous_pi fun t => ?_
      obtain ⟨b, rfl⟩ : ∃ b : Bool, twoPointPt b = t := ⟨(t : Bool), rfl⟩
      cases b
      · exact continuous_snd
      · exact continuous_fst }

/-- Engelking 2.6.7. For the two-point discrete space `D` and the Sorgenfrey line `K`, the space
`K^D` of continuous maps with the topology of pointwise convergence is not normal. This uses that
the pointwise topology agrees with the product topology (Proposition 2.6.3) and that `K × K` is not
normal (Example 2.3.12). -/
theorem not_isNormalSpace_pointwiseTopology_twoPoint_sorgenfreyLine :
    ¬ @IsNormalSpace C(TwoPoint, SorgenfreyLine)
      (pointwiseTopology TwoPoint SorgenfreyLine) := by
  intro hN
  apply sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace
  obtain ⟨hT1, hNorm⟩ := (@isNormalSpace_iff C(TwoPoint, SorgenfreyLine)
    (pointwiseTopology TwoPoint SorgenfreyLine)).1 hN
  let : TopologicalSpace C(TwoPoint, SorgenfreyLine) := pointwiseTopology TwoPoint SorgenfreyLine
  exact (isNormalSpace_iff).2 ⟨pointHomeomorph.symm.isEmbedding.t1Space, pointHomeomorph.normalSpace⟩

end Engelking
