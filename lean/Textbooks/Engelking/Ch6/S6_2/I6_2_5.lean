import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- A set that is functionally open is open: its complement is the zero set of a continuous map. -/
private lemma isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsOpen A := by
  unfold IsFunctionallyOpen IsFunctionallyClosed at hA
  obtain ⟨g, hg, hAg⟩ := hA
  have hcl : IsClosed Aᶜ := by
    rw [hAg]
    exact isClosed_singleton.preimage hg
  simpa using hcl.isOpen_compl

/-- Urysohn's lemma in the form with values in `I`: disjoint closed sets in a normal space are
separated by a continuous `f : X → I`. -/
private lemma exists_unitInterval_zero_one {X : Type u} [TopologicalSpace X] [NormalSpace X]
    {s t : Set X} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ f : X → unitInterval, Continuous f ∧ (∀ x ∈ s, f x = 0) ∧ ∀ x ∈ t, f x = 1 := by
  obtain ⟨g, hg0, hg1, hgI⟩ := exists_continuous_zero_one_of_isClosed hs ht hd
  refine ⟨fun x => ⟨g x, hgI x⟩, Continuous.subtype_mk g.continuous _, fun x hx => ?_,
    fun x hx => ?_⟩
  · exact Subtype.ext (by simpa using hg0 hx)
  · exact Subtype.ext (by simpa using hg1 hx)

/-- In a normal space, a finite open cover `U` has a functionally open cover `W` refining it
(`W i ⊆ U i`). The shrinking of `U` is obtained from Mathlib's shrinking lemma, and each shrunken
set is cut out by a Urysohn function. -/
private lemma exists_functionallyOpen_shrink {X : Type u} [TopologicalSpace X] [NormalSpace X]
    {k : ℕ} (U : Fin k → Set X) (hU : IsOpenCover U) :
    ∃ W : Fin k → Set X, IsFunctionallyOpenCover W ∧ IsRefinement W U := by
  obtain ⟨v, hvcov, hvo, hvcl⟩ :=
    exists_iUnion_eq_closure_subset (fun i => hU.2 i) (fun x => Set.toFinite _) hU.1
  have hsep : ∀ i : Fin k, ∃ f : X → unitInterval, Continuous f ∧
      (∀ x ∈ (U i)ᶜ, f x = 0) ∧ ∀ x ∈ closure (v i), f x = 1 := by
    intro i
    refine exists_unitInterval_zero_one (hU.2 i).isClosed_compl isClosed_closure ?_
    exact Set.disjoint_left.2 fun x hx hy => hx (hvcl i hy)
  choose f hfc hf0 hf1 using hsep
  have hcov : ⋃ i, {x | f i x ≠ 0} = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ i, v i := by
      rw [hvcov]
      trivial
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨i, by simp [hf1 i x (subset_closure hi)]⟩
  refine ⟨fun i => {x | f i x ≠ 0}, ?_, ?_⟩
  · unfold IsFunctionallyOpenCover IsCover
    refine ⟨hcov, fun i => ?_⟩
    unfold IsFunctionallyOpen IsFunctionallyClosed
    exact ⟨f i, hfc i, by ext y; simp⟩
  · unfold IsRefinement
    intro i
    refine ⟨i, fun x hx => ?_⟩
    by_contra hxU
    exact hx (hf0 i x hxU)

/-- Engelking 6.2.5. For a non-empty normal space `X`, strong zero-dimensionality is equivalent to the
following: every finite open cover of `X` has a finite open refinement whose distinct members are disjoint. -/
theorem isStronglyZeroDimensional_iff_finite_open_cover_refinement_disjoint
    {X : Type u} [TopologicalSpace X] (hne : Nonempty X) (hX : IsNormalSpace X) :
    IsStronglyZeroDimensional X ↔
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧
          ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅ := by
  obtain ⟨ht1, hN⟩ := isNormalSpace_iff.1 hX
  have : NormalSpace X := hN
  constructor
  · rintro ⟨-, -, hzd⟩ k U hU
    obtain ⟨W, hW, hWU⟩ := exists_functionallyOpen_shrink U hU
    obtain ⟨m, V, hVcov, hVref, hVdisj⟩ := hzd k W hW
    refine ⟨m, V, hVcov, ?_, hVdisj⟩
    unfold IsRefinement at hVref hWU ⊢
    intro t
    obtain ⟨s, hs⟩ := hVref t
    obtain ⟨s', hs'⟩ := hWU s
    exact ⟨s', hs.trans hs'⟩
  · intro H
    unfold IsStronglyZeroDimensional IsTychonoff
    refine ⟨hne, ⟨ht1, fun x F hF hxF => ?_⟩, fun k U hU => ?_⟩
    · obtain ⟨f, hfc, hs, ht⟩ :=
        exists_unitInterval_zero_one (s := {x}) (t := F) isClosed_singleton hF
          (Set.disjoint_singleton_left.2 hxF)
      exact ⟨f, hfc, hs x rfl, ht⟩
    · obtain ⟨hUc, hUf⟩ := hU
      exact H k U ⟨hUc, fun s => isOpen_of_isFunctionallyOpen (hUf s)⟩

end Engelking
