import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_1.I1_1_11
import Engelking.Ch1.S1_1.I1_1_13
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.6. Let `X` be a regular space in which every open cover has a locally finite
refinement (the refinement's members are arbitrary sets). Then every open cover `{U_s}_{s ∈ S}` of
`X` has a closed, locally finite cover `{F_s}_{s ∈ S}` with `F_s ⊆ U_s` for every `s`. -/
theorem exists_closed_locallyFinite_cover_shrinking {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X)
    (href : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B A) :
    ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
      ∃ F : S → Set X, IsClosedCover F ∧ LocallyFiniteFamily F ∧ ∀ s, F s ⊆ U s := by
  intro S U hU
  have : RegularSpace X := (isRegularSpace_iff.1 hX).2
  -- Regularity: every point has an open neighbourhood whose closure lies in some member of `U`.
  have hpt : ∀ x : X, ∃ s : S, ∃ V : Set X, x ∈ V ∧ IsOpen V ∧ closure V ⊆ U s := by
    intro x
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hU.1 x
    obtain ⟨V, ⟨hxV, hVo⟩, hcl⟩ := (hasBasis_opens_closure x).mem_iff.1 ((hU.2 s).mem_nhds hs)
    exact ⟨s, V, hxV, hVo, hcl⟩
  choose s V hxV hVo hcl using hpt
  have hVcov : IsOpenCover V := by
    unfold IsOpenCover IsCover
    exact ⟨isCover_iff_forall_exists.2 fun x => ⟨x, hxV x⟩, hVo⟩
  -- Take a locally finite refinement `{B t}` of the open cover `{V x}_{x ∈ X}`.
  obtain ⟨T, B, hBcov, hBlf, hBref⟩ := href X V hVcov
  unfold IsRefinement at hBref
  choose r hr using hBref
  -- Each `closure (B t)` lies in `U (s (r t))`.
  have hBcl : ∀ t, closure (B t) ⊆ U (s (r t)) := fun t =>
    (closure_mono (hr t)).trans (hcl (r t))
  have hG : LocallyFiniteFamily (fun t => closure (B t)) := locallyFiniteFamily_closure hBlf
  -- `F s'` is the union of the closures `closure (B t)` over the `t` assigned to `s'`.
  refine ⟨fun s' => ⋃ t : {t // s (r t) = s'}, closure (B t.1), ?_, ?_, ?_⟩
  · unfold IsClosedCover IsCover
    refine ⟨?_, fun s' => ?_⟩
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hBcov x
      exact mem_iUnion.2 ⟨s (r t), mem_iUnion.2 ⟨⟨t, rfl⟩, subset_closure ht⟩⟩
    · -- A union over a subfamily of a locally finite family is closed.
      have hsub : LocallyFiniteFamily (fun t : {t // s (r t) = s'} => closure (B t.1)) := by
        intro x
        obtain ⟨N, hN, hfin⟩ := hG x
        exact ⟨N, hN, Set.Finite.preimage Subtype.val_injective.injOn hfin⟩
      have h1 := closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily _ hsub
      simp only [closure_closure] at h1
      exact closure_eq_iff_isClosed.1 h1
  · -- Local finiteness: only the `s'` coming from the finitely many relevant `t` can meet a neighbourhood.
    intro x
    obtain ⟨N, hN, hfin⟩ := hG x
    refine ⟨N, hN, (hfin.image (fun t => s (r t))).subset ?_⟩
    rintro s' ⟨y, hyN, hy⟩
    obtain ⟨⟨t, ht⟩, hyt⟩ := mem_iUnion.1 hy
    exact ⟨t, ⟨y, hyN, hyt⟩, ht⟩
  · intro s' y hy
    obtain ⟨⟨t, ht⟩, hyt⟩ := mem_iUnion.1 hy
    subst ht
    exact hBcl t hyt

end Engelking
