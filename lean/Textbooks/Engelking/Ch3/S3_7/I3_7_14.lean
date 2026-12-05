import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_27
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.7.14, implication (i) ⇒ (ii). If a continuous map `f` from a Hausdorff space `X` is
perfect, then for every Hausdorff space `Y` the product map `f × id_Y` is perfect. -/
theorem isPerfectMapping_prodMap_id_of_isPerfectMapping {X : Type u} {Z : Type v}
    [TopologicalSpace X] [TopologicalSpace Z] (hX : T2Space X) {f : X → Z} (hf : Continuous f)
    (h : IsPerfectMapping f) :
    ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y], IsPerfectMapping (Prod.map f (id : Y → Y)) := by
  -- continuity of `f` is not needed here: properness of `f` is taken from `h`
  have _hf' := hf
  intro Y _ _
  have hp : IsProperMap f := (isPerfectMapping_iff_isProperMap.1 h).2
  exact isPerfectMapping_iff_isProperMap.2 ⟨inferInstance, hp.prodMap isProperMap_id⟩

/-- Engelking 3.7.14, implication (ii) ⇒ (iii). If `f × id_Y` is perfect for every Hausdorff space `Y`,
then `f × id_Y` is closed for every Hausdorff space `Y`. -/
theorem isClosedMapping_prodMap_id_of_forall_isPerfectMapping {X : Type u} {Z : Type v}
    [TopologicalSpace X] [TopologicalSpace Z] (hX : T2Space X) {f : X → Z} (hf : Continuous f)
    (h : ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y], IsPerfectMapping (Prod.map f (id : Y → Y))) :
    ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y], IsClosedMapping (Prod.map f (id : Y → Y)) := by
  -- the hypotheses `hX` and `hf` are not needed for this implication
  have _hX' := hX
  have _hf' := hf
  intro Y _ _
  exact (h Y).isAlmostPerfectMapping.1

/-- Engelking 3.7.14, implication (iii) ⇒ (i). If `f × id_Y` is closed for every Hausdorff space `Y`,
then the continuous map `f` from the Hausdorff space `X` is perfect: its fibres are compact, by the
Kuratowski theorem applied to the restricted projections. -/
theorem isPerfectMapping_of_forall_isClosedMapping_prodMap_id {X : Type u} {Z : Type v}
    [TopologicalSpace X] [TopologicalSpace Z] (hX : T2Space X) {f : X → Z} (hf : Continuous f)
    (h : ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y], IsClosedMapping (Prod.map f (id : Y → Y))) :
    IsPerfectMapping f := by
  have hp : IsProperMap f := by
    rw [isProperMap_iff_isClosedMap_ultrafilter]
    exact ⟨hf, (h (Ultrafilter X)).2⟩
  exact isPerfectMapping_iff_isProperMap.2 ⟨hX, hp⟩

end Engelking
