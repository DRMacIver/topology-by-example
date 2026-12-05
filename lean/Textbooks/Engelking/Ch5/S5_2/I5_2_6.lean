import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_5.I1_5_18
import Engelking.Ch5.S5_2.I5_2_3
import Engelking.Ch5.S5_2.I5_2_4
open Set Topology
namespace Engelking

universe u

/-- From the point-finite hypothesis (iii) to a closed cover indexed by `ℕ`. Group a point-finite
refinement of a `ℕ`-indexed open cover according to the member of the cover it sits in; the grouped
family is still point-finite, open, and indexed by `ℕ`. Shrinking it by 1.5.18 gives the closed cover. -/
private lemma closedCover_of_pointFinite {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (h : ∀ (S : Type u), Countable S → ∀ A : S → Set X, IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ PointFinite B)
    (U : ℕ → Set X) (hU : IsOpenCover U) :
    ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i := by
  have hcov : IsOpenCover (fun n : ULift.{u} ℕ => U n.down) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => hU.2 n.down⟩
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hU.1 x
    exact ⟨ULift.up i, hi⟩
  obtain ⟨T, B, hB, href, hpf⟩ := h (ULift.{u} ℕ) inferInstance _ hcov
  have hr : ∀ t, ∃ n : ULift.{u} ℕ, B t ⊆ U n.down := href
  choose s hs using hr
  obtain ⟨G, hG⟩ : ∃ G : ℕ → Set X, ∀ i x, x ∈ G i ↔ ∃ t, (s t).down = i ∧ x ∈ B t :=
    ⟨fun i => {x | ∃ t, (s t).down = i ∧ x ∈ B t}, fun i x => Iff.rfl⟩
  have hGeq : ∀ i, G i = ⋃ t, ⋃ (_ : (s t).down = i), B t := fun i => by
    ext x
    simp only [hG, mem_iUnion, exists_prop]
  have hGopen : ∀ i, IsOpen (G i) := fun i => by
    rw [hGeq i]
    exact isOpen_iUnion fun t => isOpen_iUnion fun _ => hB.2 t
  have hGcov : IsCover G := isCover_iff_forall_exists.2 fun x => by
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hB.1 x
    exact ⟨(s t).down, (hG _ _).2 ⟨t, rfl, ht⟩⟩
  have hGsub : ∀ i, G i ⊆ U i := fun i x hx => by
    obtain ⟨t, h', hxt⟩ := (hG i x).1 hx
    have := hs t hxt
    rw [h'] at this
    exact this
  have hGpf : PointFinite G := fun x => by
    refine ((hpf x).image fun t => (s t).down).subset ?_
    intro i hi
    obtain ⟨t, h', hxt⟩ := (hG i x).1 hi
    exact ⟨t, hxt, h'⟩
  obtain ⟨V, hV, hVG⟩ :=
    exists_isOpenCover_closure_subset_of_pointFinite hX G ⟨hGcov, hGopen⟩ hGpf
  refine ⟨fun i => closure (V i), ⟨?_, fun i => isClosed_closure⟩,
    fun i => (hVG i).trans (hGsub i)⟩
  refine isCover_iff_forall_exists.2 fun x => ?_
  obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV.1 x
  exact ⟨i, subset_closure hi⟩

/-- Condition (i) gives (ii) for a countable open cover indexed by an arbitrary countable type. We
reindex the cover by `ℕ`, take a locally finite closure-shrinking (5.2.3), a Urysohn function for each
member, and then the functionally open star-finite refinement of 5.2.4. -/
private lemma starFinite_refinement_of_cp {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (hcp : IsCountablyParacompact X) (S : Type u) [Countable S] (A : S → Set X)
    (hA : IsOpenCover A) :
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarFinite B := by
  have : T1Space X := hX.1
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  rcases isEmpty_or_nonempty S with hS | hS
  · exact ⟨S, A, hA, fun t => isEmptyElim t, fun s => isEmptyElim s⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat S
  have hUcov : IsOpenCover (fun n => A (f n)) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => hA.2 (f n)⟩
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA.1 x
    obtain ⟨n, rfl⟩ := hf s
    exact ⟨n, hs⟩
  obtain ⟨V, hV, -, hVU⟩ :=
    ((isNormalSpace_and_isCountablyParacompact_iff_locallyFinite_closure_subset X).1 ⟨hX, hcp⟩)
      _ hUcov
  -- Urysohn functions: `0` off `A (f i)`, `1` on the closure of `V i`.
  have hurs : ∀ i, ∃ p : C(X, ℝ), EqOn p 0 (A (f i))ᶜ ∧ EqOn p 1 (closure (V i)) := fun i => by
    obtain ⟨p, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (hUcov.2 i).isClosed_compl isClosed_closure
      (Set.disjoint_left.2 fun x hx hcl => hx (hVU i hcl))
    exact ⟨p, h0, h1⟩
  choose p hp0 hp1 using hurs
  have hsub : ∀ i, {x | p i x ≠ 0} ⊆ A (f i) := fun i x hx => by
    by_contra h
    exact hx (hp0 i h)
  have hfo : ∀ i, IsFunctionallyOpen {x | p i x ≠ 0} := fun i => by
    rw [isFunctionallyOpen_iff_exists_real]
    refine ⟨p i, (p i).continuous, ?_⟩
    ext x
    simp
  have hGcov : IsCover (fun i => {x | p i x ≠ 0}) := isCover_iff_forall_exists.2 fun x => by
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV.1 x
    refine ⟨i, ?_⟩
    have h1 : p i x = 1 := hp1 i (subset_closure hi)
    show p i x ≠ 0
    rw [h1]
    exact one_ne_zero
  obtain ⟨T, B, -, hBcov, hBref, hBsf, hBfo⟩ :=
    exists_countable_starFinite_functionallyOpen_refinement (fun i => {x | p i x ≠ 0}) hGcov hfo
  refine ⟨T, B, ⟨hBcov, fun t => ?_⟩, fun t => ?_, hBsf⟩
  · obtain ⟨g, hg, hgB⟩ := isFunctionallyOpen_iff_exists_real.1 (hBfo t)
    rw [hgB]
    exact isOpen_compl_singleton.preimage hg
  · obtain ⟨i, hi⟩ := hBref t
    exact ⟨f i, hi.trans (hsub i)⟩

/-- Engelking 5.2.6. For a normal space `X`, the following are equivalent: (i) `X` is countably
paracompact; (ii) every countable open cover of `X` has a star-finite open refinement; (iii) every
countable open cover of `X` has a point-finite open refinement. The countable covers are indexed by a
countable type `S` and the refinements by a type `T` in `Type u` (decision D1, D6). -/
theorem countablyParacompact_tfae_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    List.TFAE
      [ IsCountablyParacompact X,
        ∀ (S : Type u), Countable S → ∀ A : S → Set X, IsOpenCover A →
          ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarFinite B,
        ∀ (S : Type u), Countable S → ∀ A : S → Set X, IsOpenCover A →
          ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ PointFinite B ] := by
  tfae_have 1 → 2 := by
    intro hcp S hS A hA
    exact starFinite_refinement_of_cp hX hcp S A hA
  tfae_have 2 → 3 := by
    intro h S hS A hA
    obtain ⟨T, B, hB, hr, hsf⟩ := h S hS A hA
    exact ⟨T, B, hB, hr, hsf.pointFinite⟩
  tfae_have 3 → 1 := by
    intro h
    have : T1Space X := hX.1
    have hii := (locallyFinite_closure_subset_iff_closedCover_subset X).2
      (closedCover_of_pointFinite hX h)
    exact ((isNormalSpace_and_isCountablyParacompact_iff_locallyFinite_closure_subset X).2 hii).2
  tfae_finish

end Engelking
