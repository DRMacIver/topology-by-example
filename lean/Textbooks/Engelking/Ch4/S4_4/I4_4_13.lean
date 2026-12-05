import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_5.I1_5_18
import Engelking.Ch3.S3_10.I3_10_11
import Engelking.Ch4.S4_4.I4_4_1
import Engelking.Ch4.S4_4.I4_4_12
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.13. If a metrizable space `X` is mapped perfectly onto a space `Y`, then every open
cover of `Y` has an open locally finite refinement. Here a refinement is an unindexed family of sets
(D1), and each of its members lies in some member of the cover. -/
theorem exists_isOpenCoverSet_locallyFiniteSet_refinement_of_isPerfectMapping
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    (f : X → Y) (hX : IsMetrizable X) (hf : IsPerfectMapping f) (hsurj : Function.Surjective f) :
    ∀ 𝒱 : Set (Set Y), IsOpenCoverSet 𝒱 →
      ∃ 𝒲 : Set (Set Y), IsOpenCoverSet 𝒲 ∧ LocallyFiniteSet 𝒲 ∧ ∀ W ∈ 𝒲, ∃ V ∈ 𝒱, W ⊆ V := by
  classical
  intro 𝒱 h𝒱
  -- Step 1: the open cover `{f⁻¹(V)}` of `X` has a locally finite open refinement (Stone).
  have hfpre : IsOpenCover (fun V : 𝒱 => f ⁻¹' (V : Set Y)) :=
    ⟨eq_univ_of_forall fun x => by
      have hy : f x ∈ ⋃₀ 𝒱 := by rw [h𝒱.1]; exact mem_univ _
      obtain ⟨A, hA, hyA⟩ := mem_sUnion.1 hy
      exact mem_iUnion.2 ⟨⟨A, hA⟩, hyA⟩,
     fun V => (h𝒱.2 V.1 V.2).preimage hf.2.1.1⟩
  -- The cover `𝒱` of `Y` itself, indexed by its own members.
  have hYcov : IsOpenCover (fun V : 𝒱 => (V : Set Y)) :=
    ⟨eq_univ_of_forall fun y => by
      have hy : y ∈ ⋃₀ 𝒱 := by rw [h𝒱.1]; exact mem_univ _
      obtain ⟨A, hA, hyA⟩ := mem_sUnion.1 hy
      exact mem_iUnion.2 ⟨⟨A, hA⟩, hyA⟩,
     fun V => h𝒱.2 V.1 V.2⟩
  -- Step 2: every open cover of `Y` has a locally finite closed refinement.
  have hclosed : ∀ (S : Type u) (V : S → Set Y), IsOpenCover V →
      ∃ (T : Type u) (F : T → Set Y), IsClosedCover F ∧ IsRefinement F V ∧ LocallyFiniteFamily F := by
    intro S V hV
    have hU : IsOpenCover (fun s => f ⁻¹' V s) :=
      ⟨eq_univ_of_forall fun x => by
        have hy : f x ∈ ⋃ s, V s := by rw [hV.1]; exact mem_univ _
        obtain ⟨s, hs⟩ := mem_iUnion.1 hy
        exact mem_iUnion.2 ⟨s, hs⟩,
       fun s => (hV.2 s).preimage hf.2.1.1⟩
    obtain ⟨T, W, hWcov, hWref, hWlf, -⟩ := exists_openRefinement_locallyFinite_sigmaDiscrete hX _ hU
    -- `X` is normal, being metrizable.
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    have hXn : IsNormalSpace X := isNormalSpace_iff_t4Space.2 inferInstance
    -- Point-finiteness of `W` follows from local finiteness.
    have hpf : PointFinite W := fun x => by
      obtain ⟨N, hN, hfin⟩ := hWlf x
      exact hfin.subset fun t ht => ⟨x, hN.2, ht⟩
    -- Step 3: shrink `W` to an open cover `Z` with `closure (Z t) ⊆ W t` (1.5.18).
    obtain ⟨Z, hZcov', hZcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hXn W hWcov hpf
    have hZcov : ⋃ t, Z t = univ := hZcov'.1
    -- The closed sets `closure (Z t)` in `X`, and their images in `Y`.
    have hGlf : LocallyFiniteFamily (fun t => closure (Z t)) := by
      intro x
      obtain ⟨N, hN, hfin⟩ := hWlf x
      exact ⟨N, hN, hfin.subset fun t ⟨y, hyN, hyG⟩ => ⟨y, hyN, hZcl t hyG⟩⟩
    refine ⟨T, fun t => f '' closure (Z t), ⟨?_, ?_⟩, ?_, ?_⟩
    · -- covering of `Y`, using surjectivity of `f`
      refine eq_univ_of_forall fun y => ?_
      obtain ⟨x, rfl⟩ := hsurj y
      have hx : x ∈ ⋃ t, Z t := by rw [hZcov]; exact mem_univ x
      obtain ⟨t, ht⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨t, mem_image_of_mem f (subset_closure ht)⟩
    · intro t
      exact hf.2.1.2 _ isClosed_closure
    · intro t
      obtain ⟨s, hs⟩ := hWref t
      refine ⟨s, ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact hs (hZcl t hx)
    · exact locallyFiniteFamily_image_of_isPerfectMapping hf hGlf
  -- Step 4: convert the closed refinement into an open locally finite refinement (4.4.12).
  obtain ⟨T, V', hV'cov, hV'ref, hV'lf⟩ :=
    exists_locallyFiniteOpenRefinement_of_locallyFiniteClosedRefinement hclosed _ _ hYcov
  refine ⟨range V', ⟨?_, ?_⟩, ?_, ?_⟩
  · unfold IsCoverSet
    rw [sUnion_range]
    exact hV'cov.1
  · rintro _ ⟨t, rfl⟩
    exact hV'cov.2 t
  · intro x
    obtain ⟨N, hN, hfin⟩ := hV'lf x
    refine ⟨N, hN, ?_⟩
    refine (hfin.image (fun t => (⟨V' t, t, rfl⟩ : ↥(range V')))).subset ?_
    rintro ⟨_, t, rfl⟩ ⟨y, hyN, hyA⟩
    exact ⟨t, ⟨y, hyN, hyA⟩, rfl⟩
  · rintro _ ⟨t, rfl⟩
    obtain ⟨s, hs⟩ := hV'ref t
    exact ⟨s.1, s.2, hs⟩

end Engelking
