import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_19
import Engelking.Ch7.S7_2.I7_2_10
import Engelking.Ch7.S7_2.I7_2_11
import Engelking.Ch7.S7_3.I7_3_3
import Engelking.Ch7.S7_3.I7_3_9
open Set Topology
namespace Engelking

/-- Helper: if `X` is metrizable and separable and `dim X ≤ n`, then `Ind X ≤ n`, by 7.3.3. -/
private theorem Ind_le_of_dim_le_of_metrizable_separable {X : Type} [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] {n : ℕ}
    (h : dim X ≤ ((n : ℤ) : WithTop ℤ)) : Ind X ≤ ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable X := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hS : Separable X := separable_iff.2 inferInstance
  rw [(ind_eq_Ind_eq_dim_of_separable_metrizable hM hS).2]
  exact h

/-- Engelking 7.3.13. The sets `Q_m^n` (for `m = 0, …, n`) cover Euclidean `n`-space: every point of `ℝⁿ`
has some number `m ≤ n` of irrational coordinates, so it lies in `Q_m^n`. This is the decomposition used in the
proof of 7.3.13, obtained from Example 7.2.11. -/
theorem iUnion_QmnSet_range_eq_univ (n : ℕ) :
    (⋃ m ∈ Finset.range (n + 1), QmnSet m n) = univ := by
  ext x
  simp only [mem_iUnion, Finset.mem_range, mem_univ, iff_true, exists_prop]
  refine ⟨{i : Fin n | Irrational (x i)}.ncard, ?_, mem_QmnSet_iff.2 rfl⟩
  have hle : {i : Fin n | Irrational (x i)}.ncard ≤ n := by
    have := Set.ncard_le_ncard (Set.subset_univ {i : Fin n | Irrational (x i)}) (Set.toFinite _)
    rwa [Set.ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at this
  omega

/-- Engelking 7.3.13. The large inductive dimension of Euclidean `n`-space `ℝⁿ` is at most `n`. -/
theorem Ind_euclidean_le (n : ℕ) : Ind (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) :=
  Ind_le_of_dim_le_of_metrizable_separable (dim_euclidean_space_le n)

/-- Engelking 7.3.13. The large inductive dimension of the unit `n`-sphere `Sⁿ` is at most `n`. -/
theorem Ind_unitSphere_le (n : ℕ) : Ind ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) :=
  Ind_le_of_dim_le_of_metrizable_separable (dim_unitSphere_le n)

/-- Engelking 7.3.13. The large inductive dimension of the unit `n`-cube `Iⁿ` is at most `n`. -/
theorem Ind_unitCube_le (n : ℕ) : Ind (Fin n → unitInterval) ≤ ((n : ℤ) : WithTop ℤ) :=
  Ind_le_of_dim_le_of_metrizable_separable (dim_unitCube_le n)

end Engelking
