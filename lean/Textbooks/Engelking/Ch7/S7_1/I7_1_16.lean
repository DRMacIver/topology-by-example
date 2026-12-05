import Engelking.Glossary.Ch7
import Engelking.Ch3.S3_6.I3_6_7
import Engelking.Ch7.S7_1.I7_1_15
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
open Set Topology
namespace Engelking

universe u

/-- Private (helper): a normal space in the book's sense is Tychonoff, so `βX` makes sense for it. -/
private lemma isTychonoff_of_isNormalSpace_16 {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    IsTychonoff X := by
  have : T4Space X := isNormalSpace_iff_t4Space.1 hX
  exact isTychonoff_iff_t35Space.2 inferInstance

/-- Private (helper): the Čech–Stone compactification of any space is compact Hausdorff, hence normal. -/
private lemma isNormalSpace_stoneCech_16 (Y : Type u) [TopologicalSpace Y] :
    IsNormalSpace (StoneCech Y) :=
  isNormalSpace_iff_t4Space.2 inferInstance

/-- Engelking 7.1.16. Corollary: if a normal space `X` has a dense normal subspace `M` such that every
continuous map `M → I` extends continuously over `X`, then `Ind M = Ind X`. -/
theorem Ind_subspace_eq_Ind_of_dense_extension {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (M : Set X) (hMd : Dense M) (hM : IsNormalSpace ↥M)
    (hext : ∀ f : ↥M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    Ind ↥M = Ind X := by
  -- Corollary 3.6.7 gives a homeomorphism `βM ≃ βX`, and `Ind` is a homeomorphism invariant.
  have hXT : IsTychonoff X := isTychonoff_of_isNormalSpace_16 hX
  obtain ⟨h, _⟩ := betaCompactification_eq_betaCompactification_subspace_of_dense hXT M hMd hext
  have hbeta : Ind (StoneCech ↥M) = Ind (StoneCech X) :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨h.symm⟩)
  -- Theorem 7.1.15 applied to `M` and to `X`.
  calc Ind ↥M = Ind (StoneCech ↥M) := (Ind_stoneCech_eq_Ind hM).symm
    _ = Ind (StoneCech X) := hbeta
    _ = Ind X := Ind_stoneCech_eq_Ind hX

/-- Engelking 7.1.16 (restatement). For every normal space `Y` and every normal subspace `T` of `βY` containing
(the image of) `Y`, the dimensions `Ind Y` and `Ind T` agree. -/
theorem Ind_eq_Ind_of_normal_stoneCech_subspace {Y : Type u} [TopologicalSpace Y]
    (hY : IsNormalSpace Y) (T : Set (StoneCech Y))
    (hT : IsNormalSpace ↥T)
    (hYT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) :
    Ind Y = Ind ↥T := by
  -- `T` is dense in `βY`, and every `f : T → I` extends over `βY`: extend `f ∘ stoneCechUnit` and
  -- compare the two maps on `T` through the density of `Y` in `T`.
  have hdense : Dense T := denseRange_stoneCechUnit.mono hYT
  have hext : ∀ f : ↥T → unitInterval, Continuous f → IsContinuouslyExtendable T f := by
    intro f hf
    set g : Y → unitInterval := fun y => f ⟨stoneCechUnit y, hYT ⟨y, rfl⟩⟩ with hgdef
    have hg : Continuous g := hf.comp (Continuous.subtype_mk continuous_stoneCechUnit _)
    refine ⟨stoneCechExtend hg, continuous_stoneCechExtend hg, ?_⟩
    have hcont1 : Continuous (fun t : ↥T => stoneCechExtend hg t.1) :=
      (continuous_stoneCechExtend hg).comp continuous_subtype_val
    have hS : Dense (Set.range (fun y : Y => (⟨stoneCechUnit y, hYT ⟨y, rfl⟩⟩ : ↥T))) := by
      intro t
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      have himg : Subtype.val '' Set.range (fun y : Y => (⟨stoneCechUnit y, hYT ⟨y, rfl⟩⟩ : ↥T)) =
          Set.range (stoneCechUnit : Y → StoneCech Y) := by
        ext z
        constructor
        · rintro ⟨_, ⟨y, rfl⟩, rfl⟩
          exact ⟨y, rfl⟩
        · rintro ⟨y, rfl⟩
          exact ⟨_, ⟨y, rfl⟩, rfl⟩
      rw [himg, denseRange_stoneCechUnit.closure_range]
      exact Set.mem_univ _
    have hEq : (fun t : ↥T => stoneCechExtend hg t.1) = f := by
      refine Continuous.ext_on hS hcont1 hf ?_
      rintro _ ⟨y, rfl⟩
      exact stoneCechExtend_stoneCechUnit hg y
    funext t
    exact congrFun hEq t
  have hN : IsNormalSpace (StoneCech Y) := isNormalSpace_stoneCech_16 Y
  rw [Ind_subspace_eq_Ind_of_dense_extension hN T hdense hT hext, Ind_stoneCech_eq_Ind hY]

end Engelking
