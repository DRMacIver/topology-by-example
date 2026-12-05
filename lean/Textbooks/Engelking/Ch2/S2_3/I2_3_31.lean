import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_10

open Set Topology

namespace Engelking

/-- Engelking 2.3.31. The diagonal of the two coordinate projections of the real plane, viewed as a
mapping into the product `ℝ^2 = ∏_{s∈Fin 2} ℝ`, is the identity map of the plane, once the plane
is identified with `ℝ^2` by `Homeomorph.finTwoArrow`. -/
theorem diagonalMap_coordinate_projections_eq_id :
    Homeomorph.finTwoArrow ∘
        diagonalMap (Y := fun _ : Fin 2 => ℝ) ![Prod.fst, Prod.snd] = id := by
  funext x
  simp [diagonalMap]

/-- Engelking 2.3.31. The diagonal of the two coordinate projections of the real plane is a closed
mapping, being (under the identification above) the identity map of the plane. -/
theorem isClosedMapping_diagonal_coordinate_projections :
    IsClosedMapping (diagonalMap (Y := fun _ : Fin 2 => ℝ) ![Prod.fst, Prod.snd]) := by
  have hD : diagonalMap (Y := fun _ : Fin 2 => ℝ) ![Prod.fst, Prod.snd] =
      ⇑(Homeomorph.finTwoArrow (X := ℝ)).symm := by
    funext x
    apply Homeomorph.finTwoArrow.injective
    rw [Homeomorph.apply_symm_apply]
    exact congrFun diagonalMap_coordinate_projections_eq_id x
  rw [hD]
  exact ⟨(Homeomorph.finTwoArrow (X := ℝ)).symm.continuous,
    (Homeomorph.finTwoArrow (X := ℝ)).symm.isClosedMap⟩

/-- Engelking 2.3.31. The projection of the real plane onto the first coordinate axis is not a
closed mapping. -/
theorem not_isClosedMapping_fst_realPlane :
    ¬ IsClosedMapping (Prod.fst : ℝ × ℝ → ℝ) :=
  not_isClosedMapping_fst_real_plane

/-- Engelking 2.3.31. The projection of the real plane onto the second coordinate axis is not a
closed mapping. -/
theorem not_isClosedMapping_snd_realPlane :
    ¬ IsClosedMapping (Prod.snd : ℝ × ℝ → ℝ) := by
  -- Same idea as 2.3.10 with the roles of the coordinates swapped: the hyperbola `xy = 1` is
  -- closed, but its second coordinates accumulate at `0` without reaching it.
  intro h
  have hF : IsClosed {p : ℝ × ℝ | p.1 * p.2 = 1} :=
    isClosed_eq (continuous_fst.mul continuous_snd) continuous_const
  have himg := h.2 _ hF
  have h0 : (0 : ℝ) ∈ closure (Prod.snd '' {p : ℝ × ℝ | p.1 * p.2 = 1}) := by
    refine mem_closure_of_tendsto (f := fun n : ℕ => 1 / ((n : ℝ) + 1))
      tendsto_one_div_add_atTop_nhds_zero_nat ?_
    exact Filter.Eventually.of_forall fun n =>
      ⟨((n : ℝ) + 1, 1 / ((n : ℝ) + 1)), mul_one_div_cancel (by positivity), rfl⟩
  rw [himg.closure_eq] at h0
  obtain ⟨p, hp, hp0⟩ := h0
  have hp1 : p.1 * p.2 = 1 := hp
  rw [show p.2 = 0 from hp0, mul_zero] at hp1
  exact zero_ne_one hp1

/-- Engelking 2.3.31. For the two coordinate projections of the real plane, the closedness of their
diagonal does not imply that the projections are closed mappings. -/
theorem not_closed_factors_of_isClosedMapping_diagonal_coordinate_projections :
    ¬ (IsClosedMapping (diagonalMap (Y := fun _ : Fin 2 => ℝ) ![Prod.fst, Prod.snd]) →
        ∀ s : Fin 2, IsClosedMapping (![Prod.fst, Prod.snd] s : ℝ × ℝ → ℝ)) := by
  intro h
  exact not_isClosedMapping_fst_realPlane
    (h isClosedMapping_diagonal_coordinate_projections 0)

end Engelking
