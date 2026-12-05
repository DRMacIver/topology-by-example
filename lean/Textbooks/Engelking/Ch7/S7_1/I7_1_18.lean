import Engelking.Glossary.Ch7
import Engelking.Ch3.S3_6.I3_6_7
import Engelking.Ch7.S7_1.I7_1_17
import Engelking.Ch7.S7_1.I7_1_D_dim_homeo
open Set Topology
namespace Engelking

universe u

/-- Private (helper): the Stone-Čech compactification is compact Hausdorff, hence Tychonoff. -/
private lemma isTychonoff_stoneCech' (Y : Type u) [TopologicalSpace Y] : IsTychonoff (StoneCech Y) :=
  isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Private (helper): the unit map `Y → βY`, viewed as a map into any subspace `T` containing its range. -/
private def liftUnit {Y : Type u} [TopologicalSpace Y] {T : Set (StoneCech Y)}
    (hT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) (y : Y) : T :=
  ⟨stoneCechUnit y, hT (Set.mem_range_self y)⟩

/-- Private (helper): `liftUnit` is the unit map followed by the inclusion. -/
private lemma liftUnit_val {Y : Type u} [TopologicalSpace Y] {T : Set (StoneCech Y)}
    (hT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) (y : Y) :
    ((liftUnit hT y : T) : StoneCech Y) = stoneCechUnit y := rfl

/-- Private (helper): `liftUnit` is an embedding, since the unit map of a Tychonoff space is one. -/
private lemma isEmbedding_liftUnit {Y : Type u} [TopologicalSpace Y] (hY : IsTychonoff Y)
    {T : Set (StoneCech Y)} (hT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) :
    IsEmbedding (liftUnit hT) := by
  have hemb : IsEmbedding (stoneCechUnit : Y → StoneCech Y) := (betaCompactification Y hY).isEmbedding
  exact (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).1 hemb

/-- Engelking 7.1.18. For a Tychonoff space `X` and a dense subspace `M` of `X` such that every continuous
map `f : M → I` extends to a continuous map `X → I`, the covering dimension of `M` equals that of `X`. -/
theorem dim_dense_subspace_eq_of_extendable {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (M : Set X) (hM : Dense M)
    (hext : ∀ f : M → unitInterval, Continuous f →
      ∃ F : X → unitInterval, Continuous F ∧ ∀ x : M, F x = f x) :
    dim (↥M) = dim X := by
  have hMT : IsTychonoff (↥M) := isTychonoff_subspace hX M
  have hext' : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f := by
    intro f hf
    obtain ⟨F, hF, hFx⟩ := hext f hf
    exact ⟨F, hF, funext hFx⟩
  -- Extending every map from `M` gives `βX = βM` over `M` (Corollary 3.6.7).
  obtain ⟨h, -⟩ := betaCompactification_eq_betaCompactification_subspace_of_dense hX M hM hext'
  have hhom : Homeomorphic (StoneCech (↥M)) (StoneCech X) :=
    homeomorphic_iff_nonempty.2 ⟨h.symm⟩
  -- Theorem 7.1.17 applied to `M` and to `X`, and the homeomorphism above.
  calc dim (↥M) = dim (StoneCech (↥M)) := (dim_stoneCech_eq_dim hMT).symm
    _ = dim (StoneCech X) :=
        dim_eq_of_homeomorphic (isTychonoff_stoneCech' _) (isTychonoff_stoneCech' _) hhom
    _ = dim X := dim_stoneCech_eq_dim hX

/-- Engelking 7.1.18 (restated). For a Tychonoff space `Y` and any subspace `T` of `βY = StoneCech Y`
that contains the image of `Y`, the covering dimension of `Y` equals that of `T`. -/
theorem dim_eq_dim_subspace_stoneCech {Y : Type u} [TopologicalSpace Y] (hY : IsTychonoff Y)
    (T : Set (StoneCech Y)) (hT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) :
    dim Y = dim (↥T) := by
  have hTT : IsTychonoff (↥T) := isTychonoff_subspace (isTychonoff_stoneCech' Y) T
  have hι : IsEmbedding (liftUnit hT) := isEmbedding_liftUnit hY hT
  have hcont : Continuous (liftUnit hT) := hι.continuous
  -- The image of `Y` is dense in `T`.
  have hdense : Dense (Set.range (liftUnit hT)) := by
    rw [dense_iff_closure_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    have himg : (Subtype.val : T → StoneCech Y) '' Set.range (liftUnit hT) =
        Set.range (stoneCechUnit : Y → StoneCech Y) := by
      ext z
      constructor
      · rintro ⟨_, ⟨y, rfl⟩, rfl⟩
        exact ⟨y, rfl⟩
      · rintro ⟨y, rfl⟩
        exact ⟨liftUnit hT y, ⟨y, rfl⟩, rfl⟩
    rw [himg, denseRange_stoneCechUnit.closure_range, Set.preimage_univ]
  -- Every continuous `f` on the image of `Y` extends to `T`: extend `f ∘ liftUnit` over `βY`
  -- by the universal property and restrict to `T`.
  have hext : ∀ f : Set.range (liftUnit hT) → unitInterval, Continuous f →
      ∃ F : T → unitInterval, Continuous F ∧ ∀ x : Set.range (liftUnit hT), F x = f x := by
    intro f hf
    have hκ : Continuous (fun y : Y => (⟨liftUnit hT y, ⟨y, rfl⟩⟩ : Set.range (liftUnit hT))) :=
      Continuous.subtype_mk hcont (fun y => ⟨y, rfl⟩)
    have hg : Continuous (fun y : Y => f ⟨liftUnit hT y, ⟨y, rfl⟩⟩) := hf.comp hκ
    refine ⟨fun t => stoneCechExtend hg t.1, ?_, ?_⟩
    · exact (continuous_stoneCechExtend hg).comp continuous_subtype_val
    · intro x
      obtain ⟨y, hy⟩ := x.2
      have hx : x = ⟨liftUnit hT y, ⟨y, rfl⟩⟩ := Subtype.ext hy.symm
      rw [hx]
      exact stoneCechExtend_stoneCechUnit hg y
  -- Theorem 7.1.18 for `T`, with `M` the image of `Y`.
  have hdimM : dim (↥(Set.range (liftUnit hT))) = dim (↥T) :=
    dim_dense_subspace_eq_of_extendable hTT (Set.range (liftUnit hT)) hdense hext
  -- `Y` is homeomorphic to the image of `Y`.
  have hhom : Homeomorphic Y (↥(Set.range (liftUnit hT))) :=
    homeomorphic_iff_nonempty.2 ⟨hι.toHomeomorph⟩
  have hrangeT : IsTychonoff (↥(Set.range (liftUnit hT))) :=
    isTychonoff_subspace hTT (Set.range (liftUnit hT))
  calc dim Y = dim (↥(Set.range (liftUnit hT))) := dim_eq_of_homeomorphic hY hrangeT hhom
    _ = dim (↥T) := hdimM

end Engelking
