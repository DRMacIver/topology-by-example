import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_16

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.D.cantor-dense-countable. The Cantor cube `∏_{s∈S} D` over an index set `S` of
cardinality the continuum contains a dense countable subspace. This is a consequence of 2.3.16
(cited in the book without proof). -/
theorem exists_countable_dense_cantorCube_of_mk_eq_continuum {S : Type u}
    (hS : Cardinal.mk S = Cardinal.continuum.{u}) :
    ∃ A : Set (∀ _s : S, TwoPoint), A.Countable ∧ Dense A := by
  -- `TwoPoint` lives in `Type`, while 2.3.16 is stated in universe `u`, so lift each factor.
  have hcount : Countable (ULift.{u} TwoPoint) := by
    unfold TwoPoint
    infer_instance
  have hsepFactor : TopologicalSpace.SeparableSpace (ULift.{u} TwoPoint) := inferInstance
  -- 2.3.16: a product of at most `𝔠` separable spaces is separable.
  have hprod : Separable (∀ s : S, ULift.{u} TwoPoint) :=
    separable_isMMultiplicative_continuum.{u} S (fun _ => ULift.{u} TwoPoint)
      hS.le (fun _ => separable_iff.mpr hsepFactor)
  have : TopologicalSpace.SeparableSpace (∀ s : S, ULift.{u} TwoPoint) :=
    separable_iff.mp hprod
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (∀ s : S, ULift.{u} TwoPoint)
  -- Transfer the countable dense set along the homeomorphism removing the `ULift` wrappers.
  let e : (∀ s : S, ULift.{u} TwoPoint) ≃ₜ (∀ s : S, TwoPoint) :=
    Homeomorph.piCongrRight fun _ => Homeomorph.ulift
  refine ⟨e '' D, hDc.image e, ?_⟩
  rw [dense_iff_closure_eq, ← e.image_closure, hDd.closure_eq, Set.image_univ,
    e.surjective.range_eq]

end Engelking
