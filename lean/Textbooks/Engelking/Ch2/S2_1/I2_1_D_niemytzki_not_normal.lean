import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_10
import Engelking.Ch2.S2_1.I2_1_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.niemytzki-not-normal, the derivation step. Assuming Corollary 2.1.10 (in the
form: no separable normal space contains a closed discrete subspace of cardinality continuum,
here for spaces in the base universe `Type`), the Niemytzki plane is not normal. The book calls
this immediate. -/
theorem niemytzkiPlane_not_isNormalSpace_of_corollary
    (hCor : ∀ (Y : Type) [TopologicalSpace Y], Engelking.Separable Y →
      Engelking.IsNormalSpace Y →
      ¬ ∃ A : Set Y, IsClosed A ∧ DiscreteTopology A ∧ Cardinal.mk A = Cardinal.continuum.{0}) :
    ¬ IsNormalSpace NiemytzkiPlane := by
  intro hN
  -- The Niemytzki plane is separable: its rational points with positive second coordinate are a
  -- countable dense set (from Example 1.5.10).
  have hsep : Engelking.Separable NiemytzkiPlane :=
    separable_iff.2 ⟨⟨niemytzkiRatPts, niemytzkiRatPts_countable, niemytzkiRatPts_dense⟩⟩
  -- The line `L₁ = {(a, 0)}` is a closed discrete subspace of cardinality continuum.
  refine hCor NiemytzkiPlane hsep hN ⟨niemytzkiL1, ?_, ?_, ?_⟩
  · exact niemytzki_isClosed_of_subset_line Set.Subset.rfl
  · -- Discreteness: each point of `L₁` is isolated in `L₁` by a neighbourhood meeting `L₁` only there.
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hx⟩
    have hx0 : x.1.2 = 0 := hx
    obtain ⟨W, hWo, hxW, hWline⟩ := niemytzki_open_nbhd_line hx0
    refine isOpen_induced_iff.2 ⟨W, hWo, ?_⟩
    ext ⟨y, hy⟩
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · intro hyW
      have hy0 : y.1.2 = 0 := hy
      exact hWline y hyW hy0
    · intro hyx
      rw [hyx]
      exact hxW
  · -- Cardinality: the map `a ↦ (a, 0)` is a bijection from `ℝ` onto `L₁`.
    let e : ℝ ≃ ↥niemytzkiL1 :=
      { toFun := fun a => ⟨⟨(a, 0), le_refl 0⟩, rfl⟩
        invFun := fun z => z.1.1.1
        left_inv := fun _ => rfl
        right_inv := fun z => Subtype.ext (Subtype.ext (Prod.ext rfl
          (show z.1.1.2 = 0 from z.2).symm)) }
    exact (Cardinal.mk_congr e.symm).trans Cardinal.mk_real

/-- Engelking 2.1.D.niemytzki-not-normal. The Niemytzki plane is not a normal space. The book
obtains this from Corollary 2.1.10 (a separable normal space has no closed discrete subspace of
cardinality continuum); the derivation is recorded in `niemytzkiPlane_not_isNormalSpace_of_corollary`
above. -/
theorem niemytzkiPlane_not_isNormalSpace : ¬ IsNormalSpace NiemytzkiPlane :=
  niemytzkiPlane_not_isNormalSpace_of_corollary fun _ _ hs hn =>
    not_exists_isClosed_discrete_card_eq_continuum hs hn

/-- Engelking 2.1.D.niemytzki-not-normal. The remark also says that the argument used for the
Niemytzki plane in Example 1.5.10 gives another proof of Corollary 2.1.10. This declaration records
the content of that corollary: a separable normal space has no closed discrete subspace of
cardinality continuum. The claim about the method of proof is not formalized. -/
theorem not_exists_closed_discrete_continuum_of_separable_normal_via_niemytzki
    {X : Type u} [TopologicalSpace X] (hX : Separable X) (hN : IsNormalSpace X) :
    ¬ ∃ A : Set X, IsClosed A ∧ DiscreteTopology A ∧ Cardinal.mk A = Cardinal.continuum.{u} :=
  not_exists_isClosed_discrete_card_eq_continuum hX hN

end Engelking
