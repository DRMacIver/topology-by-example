import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_5.I1_5_18
import Engelking.Ch3.S3_10.I3_10_11
import Engelking.Ch4.S4_4.I4_4_12
import Engelking.Ch4.S4_4.I4_4_13
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.14. Remark on the proof of 4.4.13: the argument there uses only that the domain
`X` is normal and that every open cover of `X` has a locally finite open refinement, not that `X`
is metrizable. Stated as a theorem: if `X` is normal, every open cover of `X` has a locally finite
open refinement, and `f : X → Y` is a perfect mapping onto `Y`, then every open cover of `Y` has a
locally finite open refinement. -/
theorem exists_locallyFiniteOpenRefinement_of_isPerfectMapping_onto
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hnormal : IsNormalSpace X)
    (hrefine : ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
      ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ LocallyFiniteFamily V)
    {f : X → Y} (hf : IsPerfectMapping f) (hsurj : Function.Surjective f) :
    ∀ (S : Type u) (V : S → Set Y), IsOpenCover V →
      ∃ (T : Type u) (W : T → Set Y), IsOpenCover W ∧ IsRefinement W V ∧ LocallyFiniteFamily W := by
  classical
  -- Step 1: every open cover of `Y` has a locally finite closed refinement. This is the
  -- argument of 4.4.13, with the Stone theorem replaced by the hypothesis `hrefine`.
  have hclosed : ∀ (S : Type u) (V : S → Set Y), IsOpenCover V →
      ∃ (T : Type u) (F : T → Set Y), IsClosedCover F ∧ IsRefinement F V ∧ LocallyFiniteFamily F := by
    intro S V hV
    -- Pull the cover back to `X`.
    have hU : IsOpenCover (fun s => f ⁻¹' V s) :=
      ⟨eq_univ_of_forall fun x => by
        have hy : f x ∈ ⋃ s, V s := by rw [hV.1]; exact mem_univ _
        obtain ⟨s, hs⟩ := mem_iUnion.1 hy
        exact mem_iUnion.2 ⟨s, hs⟩,
       fun s => (hV.2 s).preimage hf.2.1.1⟩
    -- `X` has a locally finite open refinement by hypothesis.
    obtain ⟨T, W, hWcov, hWref, hWlf⟩ := hrefine S _ hU
    -- Point-finiteness of `W` follows from local finiteness.
    have hpf : PointFinite W := fun x => by
      obtain ⟨N, hN, hfin⟩ := hWlf x
      exact hfin.subset fun t ht => ⟨x, hN.2, ht⟩
    -- Shrink `W` to an open cover `Z` with `closure (Z t) ⊆ W t` (1.5.18, using normality).
    obtain ⟨Z, hZcov', hZcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hnormal W hWcov hpf
    have hZcov : ⋃ t, Z t = univ := hZcov'.1
    -- The closures of the `Z t` form a locally finite closed family in `X`.
    have hGlf : LocallyFiniteFamily (fun t => closure (Z t)) := by
      intro x
      obtain ⟨N, hN, hfin⟩ := hWlf x
      exact ⟨N, hN, hfin.subset fun t ⟨y, hyN, hyG⟩ => ⟨y, hyN, hZcl t hyG⟩⟩
    refine ⟨T, fun t => f '' closure (Z t), ⟨?_, ?_⟩, ?_, ?_⟩
    · -- The images cover `Y`, by surjectivity of `f`.
      refine eq_univ_of_forall fun y => ?_
      obtain ⟨x, rfl⟩ := hsurj y
      have hx : x ∈ ⋃ t, Z t := by rw [hZcov]; exact mem_univ x
      obtain ⟨t, ht⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨t, mem_image_of_mem f (subset_closure ht)⟩
    · -- Each image is closed, since `f` is a closed mapping.
      intro t
      exact hf.2.1.2 _ isClosed_closure
    · -- Refinement of `V`.
      intro t
      obtain ⟨s, hs⟩ := hWref t
      refine ⟨s, ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact hs (hZcl t hx)
    · -- Local finiteness is preserved by images under the perfect mapping `f` (3.10.11).
      exact locallyFiniteFamily_image_of_isPerfectMapping hf hGlf
  -- Step 2: convert the closed refinement into an open locally finite one (4.4.12).
  exact exists_locallyFiniteOpenRefinement_of_locallyFiniteClosedRefinement hclosed

end Engelking
