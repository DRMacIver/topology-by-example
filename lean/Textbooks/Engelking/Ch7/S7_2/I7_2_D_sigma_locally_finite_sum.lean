import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_D_dim_homeo
import Engelking.Ch7.S7_1.I7_1_D_dim_subspace
import Engelking.Ch7.S7_2.I7_2_1
import Engelking.Ch7.S7_2.I7_2_3
open Set Topology
namespace Engelking

universe u

/-- A normal space is Tychonoff. -/
private theorem sigma_normal_isTychonoff {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    IsTychonoff X := by
  obtain ⟨h1, _⟩ := isNormalSpace_iff.1 hX
  exact isTychonoff_iff.2 ⟨h1, inferInstance⟩

/-- A homeomorphism between `A` viewed as a subspace of the subspace `M`, and `A` itself, for `A ⊆ M`. -/
private def sigma_subtypeSubtypeEquiv {X : Type u} [TopologicalSpace X] (M A : Set X) (hA : A ⊆ M) :
    ↥(Subtype.val ⁻¹' A : Set ↥M) ≃ₜ ↥A where
  toFun y := ⟨y.1.1, y.2⟩
  invFun x := ⟨⟨x.1, hA x.2⟩, x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
  continuous_invFun :=
    (Continuous.subtype_mk continuous_subtype_val fun x => hA x.2).subtype_mk fun x => x.2

private theorem sigma_subtypeSubtype_homeomorphic {X : Type u} [TopologicalSpace X] (M A : Set X)
    (hA : A ⊆ M) : Homeomorphic ↥(Subtype.val ⁻¹' A : Set ↥M) ↥A :=
  ⟨⇑(sigma_subtypeSubtypeEquiv M A hA), isHomeomorphism_iff_exists_homeomorph.2 ⟨_, rfl⟩⟩

/-- Restricting a locally finite family to a subspace keeps it locally finite. -/
private theorem sigma_locallyFinite_subtype {X : Type u} [TopologicalSpace X] {S : Type u}
    (M : Set X) (A : S → Set X) (h : LocallyFiniteFamily A) :
    LocallyFiniteFamily (fun s => Subtype.val ⁻¹' A s : S → Set ↥M) := by
  rw [locallyFiniteFamily_iff] at h ⊢
  exact h.preimage_continuous continuous_subtype_val

/-- The common core of the two versions of the σ-locally finite sum theorem. Writing
`S = ⋃ₖ C k` with each `{F s}_{s ∈ C k}` locally finite, the sets `Y k = ⋃_{s ∈ C k} F s` are closed,
cover `X`, and each has dimension `≤ n` by the locally finite sum theorem applied to the subspace `Y k`.
The countable sum theorem then gives `dim X ≤ n`. -/
private theorem sigma_core {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {S : Type u} (F : S → Set X) (hF : IsClosedCover F)
    (hsig : IsSigmaLocallyFiniteFamily F) (n : ℕ)
    (hdim : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ))
    (h721 : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      ∀ (G : ℕ → Set Y), IsClosedCover G → ∀ m : ℕ,
        (∀ j, dim ↥(G j) ≤ ((m : ℤ) : WithTop ℤ)) → dim Y ≤ ((m : ℤ) : WithTop ℤ))
    (h723 : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      ∀ (T : Type u) (G : T → Set Y), IsClosedCover G → LocallyFiniteFamily G → ∀ m : ℕ,
        (∀ t, dim ↥(G t) ≤ ((m : ℤ) : WithTop ℤ)) → dim Y ≤ ((m : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  obtain ⟨C, hCloc, hCcov⟩ := hsig
  have hTX : IsTychonoff X := sigma_normal_isTychonoff hX
  have hYcl : ∀ k : ℕ, IsClosed (⋃ s : C k, F s) := fun k =>
    (locallyFiniteFamily_iff.1 (hCloc k)).isClosed_iUnion fun s => hF.2 s
  have hYcov : IsClosedCover (fun k : ℕ => ⋃ s : C k, F s) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, hYcl⟩
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hF.1 x
    obtain ⟨k, hk⟩ := hCcov s
    exact ⟨k, mem_iUnion.2 ⟨⟨s, hk⟩, hs⟩⟩
  have hYdim : ∀ k : ℕ, dim ↥(⋃ s : C k, F s) ≤ ((n : ℤ) : WithTop ℤ) := by
    intro k
    have hnY : IsNormalSpace ↥(⋃ s : C k, F s) := by
      obtain ⟨h1, h2⟩ := isNormalSpace_iff.1 hX
      exact isNormalSpace_iff.2
        ⟨inferInstance, (IsClosed.isClosedEmbedding_subtypeVal (hYcl k)).normalSpace⟩
    have hTY : IsTychonoff ↥(⋃ s : C k, F s) :=
      isTychonoff_subspace_of_isTychonoff hTX _
    have hcovG : IsClosedCover (fun s : C k => (Subtype.val ⁻¹' F s : Set ↥(⋃ t : C k, F t))) := by
      refine ⟨isCover_iff_forall_exists.2 fun y => ?_, fun s => (hF.2 s).preimage continuous_subtype_val⟩
      obtain ⟨s, hs⟩ := mem_iUnion.1 y.2
      exact ⟨s, hs⟩
    have hlfG := sigma_locallyFinite_subtype (⋃ s : C k, F s) (fun s : C k => F s) (hCloc k)
    refine h723 _ hnY (C k) _ hcovG hlfG n fun s => ?_
    have hsub : F s.1 ⊆ ⋃ t : C k, F t := Set.subset_iUnion (fun t : C k => F t) s
    exact (dim_eq_of_homeomorphic (isTychonoff_subspace_of_isTychonoff hTY (Subtype.val ⁻¹' F s.1))
      (isTychonoff_subspace_of_isTychonoff hTX (F s.1))
      (sigma_subtypeSubtype_homeomorphic _ _ hsub)).trans_le (hdim s.1)
  exact h721 X hX _ hYcov n hYdim

/-- Engelking 7.2.D.sigma-locally-finite-sum. The σ-locally finite sum theorem: if a normal space `X` has a
σ-locally finite closed cover `(F s)_{s ∈ S}` whose members all have covering dimension at most `n`, then `X` has
covering dimension at most `n`. -/
theorem dim_le_of_sigmaLocallyFinite_closed_cover {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {S : Type u} (F : S → Set X) (hF : IsClosedCover F)
    (hsig : IsSigmaLocallyFiniteFamily F) (n : ℕ)
    (hdim : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  refine sigma_core hX F hF hsig n hdim ?_ ?_
  · intro Y _ hY G hG m hm
    exact dim_le_of_countable_closed_cover_of_normal hY m G hG hm
  · intro Y _ hY T G hG hlf m hm
    exact (dim_le_iff Y m).2
      (dimLE_of_isNormalSpace_locallyFinite_closed_cover hY G hG hlf (m : ℤ)
        fun t => (dim_le_iff _ m).1 (hm t))

/-- Engelking 7.2.D.sigma-locally-finite-sum (the implication stated in the book). Theorems 7.2.1 (countable sum
theorem for closed covers of normal spaces) and 7.2.3 (locally finite sum theorem for normal spaces), taken as
hypotheses for all normal spaces, imply the σ-locally finite sum theorem. -/
theorem dim_le_of_sigmaLocallyFinite_closed_cover_of_sum_theorems
    (h721 : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      ∀ (F : ℕ → Set Y), IsClosedCover F → ∀ n : ℕ,
        (∀ j, dim ↥(F j) ≤ ((n : ℤ) : WithTop ℤ)) → dim Y ≤ ((n : ℤ) : WithTop ℤ))
    (h723 : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      ∀ (T : Type u) (F : T → Set Y), IsClosedCover F → LocallyFiniteFamily F → ∀ n : ℕ,
        (∀ t, dim ↥(F t) ≤ ((n : ℤ) : WithTop ℤ)) → dim Y ≤ ((n : ℤ) : WithTop ℤ))
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {S : Type u} (F : S → Set X)
    (hF : IsClosedCover F) (hsig : IsSigmaLocallyFiniteFamily F) (n : ℕ)
    (hdim : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) :=
  sigma_core hX F hF hsig n hdim h721 h723

end Engelking
