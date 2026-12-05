import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_20

open Set Topology

namespace Engelking

universe u

open scoped Classical in
/-- Engelking 2.3.D.indicator-map (LOCAL DEF): the indicator map of a set `U` into the Alexandroff
space `F`. It sends points of `U` to `alexZero` and points outside `U` to `alexOne`. -/
noncomputable def indicatorMap {X : Type*} (U : Set X) : X → AlexandroffF :=
  fun x => if x ∈ U then alexZero else alexOne

/-- The two points of `F` are different. -/
private theorem alexZero_ne_alexOne' : alexZero ≠ alexOne := by
  unfold alexZero alexOne
  exact Bool.false_ne_true

/-- `{1}` is closed in `F`, since its complement `{0}` is open. -/
private theorem isClosed_singleton_alexOne' : IsClosed ({alexOne} : Set AlexandroffF) := by
  rw [← isOpen_compl_iff]
  have h : ({alexOne} : Set AlexandroffF)ᶜ = {alexZero} := by
    ext z
    cases z
    · exact ⟨fun _ => rfl, fun _ => fun h => Bool.noConfusion h⟩
    · exact ⟨fun h => (h rfl).elim, fun h => Bool.noConfusion h⟩
  rw [h]
  exact isOpen_alexandroffF_iff.2 (Or.inr (Or.inl rfl))

/-- The indicator map of `U` sends a point in `U` and a point outside `U` to different values. -/
private theorem indicatorMap_ne_of_mem_of_not_mem {X : Type*} {U : Set X} {a b : X}
    (ha : a ∈ U) (hb : b ∉ U) : indicatorMap U a ≠ indicatorMap U b := by
  simp only [indicatorMap, ha, hb, ↓reduceIte, ne_eq]
  exact alexZero_ne_alexOne'

/-- Engelking 2.3.D.indicator-map: for an open set `U` of a `T_0`-space, the indicator map of `U`
into `F` is continuous. -/
theorem continuous_indicatorMap_of_isOpen {X : Type*} [TopologicalSpace X] [T0Space X]
    (U : Set X) (hU : IsOpen U) : Continuous (indicatorMap U) := by
  refine continuous_def.2 fun S hS => ?_
  rcases isOpen_alexandroffF_iff.1 hS with rfl | rfl | rfl
  · rw [preimage_empty]
    exact isOpen_empty
  · have h : indicatorMap U ⁻¹' {alexZero} = U := by
      ext y
      by_cases hy : y ∈ U
      · have hval : indicatorMap U y = alexZero := by
          simp [indicatorMap, hy]
        rw [Set.mem_preimage, hval, Set.mem_singleton_iff]
        exact iff_of_true rfl hy
      · have hval : indicatorMap U y = alexOne := by
          simp [indicatorMap, hy]
        rw [Set.mem_preimage, hval, Set.mem_singleton_iff]
        exact iff_of_false alexZero_ne_alexOne'.symm hy
    rw [h]
    exact hU
  · rw [preimage_univ]
    exact isOpen_univ

/-- Engelking 2.3.D.indicator-map: in a `T_0`-space the indicator maps of all open sets separate
points. -/
theorem familySeparatesPoints_indicatorMap_isOpen {X : Type*} [TopologicalSpace X] [T0Space X] :
    FamilySeparatesPoints (Y := fun _ : {U : Set X // IsOpen U} => AlexandroffF)
      (fun U => indicatorMap U.1) := by
  intro x y hxy
  -- In a `T_0`-space two distinct points are not topologically indistinguishable, so some open
  -- set contains exactly one of them.
  have hni : ¬ Inseparable x y := fun h => hxy h.eq
  obtain ⟨U, hU, hne⟩ : ∃ U : Set X, IsOpen U ∧ ¬(x ∈ U ↔ y ∈ U) := by
    by_contra hcon
    exact hni (inseparable_iff_forall_isOpen.2 fun U hU => by
      by_contra h
      exact hcon ⟨U, hU, h⟩)
  refine ⟨⟨U, hU⟩, ?_⟩
  by_cases hx : x ∈ U
  · have hy : y ∉ U := fun hy => hne ⟨fun _ => hy, fun _ => hx⟩
    exact indicatorMap_ne_of_mem_of_not_mem hx hy
  · have hy : y ∈ U := by
      by_contra hy
      exact hne (iff_of_false hx hy)
    exact (indicatorMap_ne_of_mem_of_not_mem hy hx).symm

/-- Engelking 2.3.D.indicator-map: in a `T_0`-space the indicator maps of all open sets separate
points and closed sets. -/
theorem familySeparatesPointsAndClosedSets_indicatorMap_isOpen {X : Type*} [TopologicalSpace X]
    [T0Space X] :
    FamilySeparatesPointsAndClosedSets (Y := fun _ : {U : Set X // IsOpen U} => AlexandroffF)
      (fun U => indicatorMap U.1) := by
  intro x F hF hxF
  -- The open set `X \ F` contains `x` and its indicator map takes the value `1` on `F`; since
  -- `{1}` is closed, the closure of the image of `F` stays inside `{1}`, missing the value at `x`.
  have hU : IsOpen Fᶜ := hF.isOpen_compl
  refine ⟨⟨Fᶜ, hU⟩, ?_⟩
  have hx0 : indicatorMap Fᶜ x = alexZero := by
    simp [indicatorMap, hxF]
  have himg : indicatorMap Fᶜ '' F ⊆ {alexOne} := by
    rintro _ ⟨z, hz, rfl⟩
    have hzF : z ∉ Fᶜ := fun h => h hz
    simp [indicatorMap, hzF]
  have hcl : closure (indicatorMap Fᶜ '' F) ⊆ {alexOne} :=
    closure_minimal himg isClosed_singleton_alexOne'
  show indicatorMap Fᶜ x ∉ closure (indicatorMap Fᶜ '' F)
  rw [hx0]
  intro h
  exact alexZero_ne_alexOne' (Set.mem_singleton_iff.1 (hcl h))

/-- Engelking 2.3.D.indicator-map: applying the diagonal theorem to the indicator maps of all open
sets, a `T_0`-space embeds, via their diagonal, into a Cartesian power of `F`. -/
theorem isEmbedding_diagonalMap_indicatorMap_isOpen {X : Type*} [TopologicalSpace X] [T0Space X] :
    Topology.IsEmbedding
      (diagonalMap (Y := fun _ : {U : Set X // IsOpen U} => AlexandroffF)
        (fun U => indicatorMap U.1)) :=
  isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
    (fun U : {U : Set X // IsOpen U} => indicatorMap U.1)
    (fun U => continuous_indicatorMap_of_isOpen U.1 U.2)
    familySeparatesPoints_indicatorMap_isOpen
    familySeparatesPointsAndClosedSets_indicatorMap_isOpen

end Engelking
