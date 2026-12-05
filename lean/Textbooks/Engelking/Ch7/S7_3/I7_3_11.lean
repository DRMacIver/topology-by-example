import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
import Engelking.Ch7.S7_3.I7_3_7
import Engelking.Ch7.S7_3.I7_3_8
open Set Topology
namespace Engelking

universe u

/-- Helper: a subspace `S` of `Y` and its image in `X` are homeomorphic, so `Ind` agrees. -/
private theorem ind_image_val_eq {X : Type u} [TopologicalSpace X] {Y : Set X} (S : Set Y) :
    Ind ↥(Subtype.val '' S) = Ind ↥S :=
  (Ind_eq_of_homeomorphic
    (homeomorphic_iff_nonempty.2 ⟨Topology.IsEmbedding.subtypeVal.homeomorphImage S⟩)).symm

/-- Engelking 7.3.11 (separation theorem). In a metrizable space `X`, let `M` be a subspace with
`Ind M ≤ n` for some natural number `n`. Then for every closed `A ⊆ X` and open `V ⊇ A` there is an open `U`
with `A ⊆ closure U ⊆ V` such that the part of `M` on the frontier of `U` has `Ind ≤ n - 1`. -/
theorem exists_isOpen_subset_closure_subset_Ind_inter_frontier_le
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (M : Set X) (n : ℕ)
    (hM : Ind ↥M ≤ ((n : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ closure U ∧ closure U ⊆ V ∧
      Ind ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  -- Theorem 7.3.8 splits `M` as `Y ∪ Z` with `Ind Y ≤ n - 1` and `Ind Z ≤ 0`.
  have hM' : IsMetrizable ↥M := isMetrizable_subset hX M
  have key := Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hM' n
  obtain ⟨Y, Z, hYZ, hY, hZ⟩ := (key.1.trans key.2).1 hM
  have hZ' : Ind ↥(Subtype.val '' Z) ≤ ((0 : ℤ) : WithTop ℤ) := by
    rw [ind_image_val_eq]
    exact hZ
  -- Lemma 7.3.7 gives the open set `U`, missing `Z` on its frontier.
  obtain ⟨U, hUo, hAU, hcUV, hZfr⟩ :=
    exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero hX
      (Subtype.val '' Z) hZ' A V hA hV hAV
  -- Points of `M ∩ Fr U` are not in `Z`, hence lie in `Y`.
  have hsub : M ∩ frontier U ⊆ Subtype.val '' Y := by
    rintro x ⟨hxM, hxF⟩
    have hmem : (⟨x, hxM⟩ : ↥M) ∈ Y ∪ Z := by
      rw [hYZ]
      exact Set.mem_univ _
    rcases hmem with h | h
    · exact ⟨⟨x, hxM⟩, h, rfl⟩
    · have hx' : x ∈ Subtype.val '' Z ∩ frontier U := ⟨⟨⟨x, hxM⟩, h, rfl⟩, hxF⟩
      rw [hZfr] at hx'
      simp only [Set.mem_empty_iff_false] at hx'
  -- `Y` is metrizable, hence normal.
  have hYn : IsNormalSpace ↥(Subtype.val '' Y) := by
    have := isMetrizable_iff_metrizableSpace.1 (isMetrizable_subset hX (Subtype.val '' Y))
    exact isNormalSpace_iff_t4Space.2 inferInstance
  -- `M ∩ Fr U` is a closed subspace of `Y'`, the image of `Y` in `X`.
  have hW : IsClosed (Subtype.val ⁻¹' frontier U : Set ↥(Subtype.val '' Y)) :=
    isClosed_frontier.preimage continuous_subtype_val
  have hIW := Ind_closed_subspace_le hYn _ hW
  have hImg : Subtype.val '' (Subtype.val ⁻¹' frontier U : Set ↥(Subtype.val '' Y)) =
      M ∩ frontier U := by
    ext x
    constructor
    · rintro ⟨⟨w, hw⟩, hwF, rfl⟩
      have hwM : w ∈ M := by
        obtain ⟨y, -, hy⟩ := hw
        rw [← hy]
        exact y.2
      exact ⟨hwM, hwF⟩
    · rintro ⟨hxM, hxF⟩
      exact ⟨⟨x, hsub ⟨hxM, hxF⟩⟩, hxF, rfl⟩
  have hMF : Ind ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rw [← hImg, ind_image_val_eq]
    refine hIW.trans ?_
    rw [ind_image_val_eq]
    exact hY
  exact ⟨U, hUo, hAU.trans subset_closure, hcUV, hMF⟩

end Engelking
