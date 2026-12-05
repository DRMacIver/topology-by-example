import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_1
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_1.I7_1_8
import Engelking.Ch7.S7_1.I7_1_D_ind_homeo
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
import Engelking.Ch7.S7_1.I7_1_D_dim_homeo
import Engelking.Ch7.S7_1.I7_1_D_dim_subspace
import Engelking.Ch7.S7_3.I7_3_19
import Engelking.Ch7.S7_3.I7_3_20
open Set Topology
namespace Engelking

/-- Helper: the inclusion of `Iⁿ` into the Hilbert cube, padding the coordinates beyond `n` with `0`. -/
private def cubeInc (n : ℕ) (x : Fin n → unitInterval) : HilbertCube :=
  fun i => if h : i < n then x ⟨i, h⟩ else 0

/-- Helper: the projection of the Hilbert cube onto its first `n` coordinates. -/
private def cubeProj (n : ℕ) (y : HilbertCube) : Fin n → unitInterval :=
  fun j => y j

private theorem continuous_cubeInc (n : ℕ) : Continuous (cubeInc n) := by
  apply continuous_pi
  intro i
  by_cases h : i < n
  · simp [cubeInc, h]
    exact continuous_apply (⟨i, h⟩ : Fin n)
  · simp [cubeInc, h]
    exact continuous_const

private theorem continuous_cubeProj (n : ℕ) : Continuous (cubeProj n) :=
  continuous_pi fun _ => continuous_apply _

/-- Helper: the projection is a left inverse of the inclusion. -/
private theorem cubeProj_cubeInc (n : ℕ) : Function.LeftInverse (cubeProj n) (cubeInc n) := by
  intro x
  funext j
  simp [cubeProj, cubeInc]

/-- Helper: the padded inclusion is an embedding. -/
private theorem isEmbedding_cubeInc (n : ℕ) : IsEmbedding (cubeInc n) :=
  (cubeProj_cubeInc n).isEmbedding (continuous_cubeProj n) (continuous_cubeInc n)

/-- Helper: the image of the inclusion is the closed set of points vanishing beyond coordinate `n`. -/
private theorem range_cubeInc_eq (n : ℕ) :
    Set.range (cubeInc n) = ⋂ i : ℕ, ⋂ (_ : n ≤ i), {y : HilbertCube | y i = 0} := by
  ext y
  simp only [mem_range, mem_iInter]
  constructor
  · rintro ⟨x, rfl⟩ i hi
    simp [cubeInc, not_lt.2 hi]
  · intro h
    refine ⟨cubeProj n y, ?_⟩
    funext i
    by_cases hi : i < n
    · simp [cubeInc, cubeProj, hi]
    · have hy : y i = 0 := h i (not_lt.1 hi)
      simp [cubeInc, hi, hy]

private theorem isClosed_range_cubeInc (n : ℕ) : IsClosed (Set.range (cubeInc n)) := by
  rw [range_cubeInc_eq]
  exact isClosed_iInter fun i => isClosed_iInter fun _ =>
    isClosed_eq (continuous_apply i) continuous_const

/-- Helper: a sequence of lower bounds `n ≤ D` for all naturals forces `D = ⊤`. -/
private theorem eq_top_of_forall_natCast_le {D : WithTop ℤ} (h : ∀ n : ℕ, ((n : ℤ) : WithTop ℤ) ≤ D) :
    D = ⊤ := by
  by_contra hne
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hne
  have h1 := h (m.toNat + 1)
  rw [← hm] at h1
  have h2 : ((m.toNat + 1 : ℕ) : ℤ) ≤ m := WithTop.coe_le_coe.1 h1
  omega

private theorem isRegularSpace_hilbertCube : IsRegularSpace HilbertCube :=
  isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩

private theorem isNormalSpace_hilbertCube : IsNormalSpace HilbertCube :=
  isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

private theorem ind_le_hilbertCube (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ ind HilbertCube := by
  have hF : IsRegularSpace (Fin n → unitInterval) :=
    isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hhom : Homeomorphic (Fin n → unitInterval) ↥(Set.range (cubeInc n)) :=
    homeomorphic_iff_nonempty.2 ⟨(isEmbedding_cubeInc n).toHomeomorph⟩
  exact (ind_unitCube_eq n).symm.le.trans
    ((ind_eq_of_homeomorphic hF hhom).le.trans
      (ind_subspace_le_ind isRegularSpace_hilbertCube (Set.range (cubeInc n))))

private theorem Ind_le_hilbertCube (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ Ind HilbertCube := by
  have hhom : Homeomorphic (Fin n → unitInterval) ↥(Set.range (cubeInc n)) :=
    homeomorphic_iff_nonempty.2 ⟨(isEmbedding_cubeInc n).toHomeomorph⟩
  exact (Ind_unitCube_eq n).symm.le.trans
    ((Ind_eq_of_homeomorphic hhom).le.trans
      (Ind_closed_subspace_le isNormalSpace_hilbertCube (Set.range (cubeInc n))
        (isClosed_range_cubeInc n)))

private theorem dim_le_hilbertCube (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ dim HilbertCube := by
  have hTF : IsTychonoff (Fin n → unitInterval) :=
    isTychonoff_iff_t35Space.2 inferInstance
  have hTHC : IsTychonoff HilbertCube :=
    isTychonoff_iff_t35Space.2 inferInstance
  have hhom : Homeomorphic (Fin n → unitInterval) ↥(Set.range (cubeInc n)) :=
    homeomorphic_iff_nonempty.2 ⟨(isEmbedding_cubeInc n).toHomeomorph⟩
  exact (dim_unitCube_eq n).symm.le.trans
    ((dim_eq_of_homeomorphic hTF (isTychonoff_subspace_of_isTychonoff hTHC _) hhom).le.trans
      (dim_closedSubspace_le_dim_of_isNormalSpace isNormalSpace_hilbertCube (Set.range (cubeInc n))
        (isClosed_range_cubeInc n)))

/-- Engelking 7.3.21. The Menger-Urysohn dimension `ind` of the Hilbert cube `I^{ℵ₀}` is infinite. -/
theorem ind_hilbertCube_eq_top : ind HilbertCube = ⊤ :=
  eq_top_of_forall_natCast_le ind_le_hilbertCube

/-- Engelking 7.3.21. The Brouwer-Čech dimension `Ind` of the Hilbert cube `I^{ℵ₀}` is infinite. -/
theorem Ind_hilbertCube_eq_top : Ind HilbertCube = ⊤ :=
  eq_top_of_forall_natCast_le Ind_le_hilbertCube

/-- Engelking 7.3.21. The covering dimension `dim` of the Hilbert cube `I^{ℵ₀}` is infinite. -/
theorem dim_hilbertCube_eq_top : dim HilbertCube = ⊤ :=
  eq_top_of_forall_natCast_le dim_le_hilbertCube

end Engelking
